local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyPublic = InheritFrom( LUI.MPLobbyBase )
LUI.MPLobbyPublic.CheckAddMapAndMarketingPanels = function ( f1_arg0, f1_arg1 )
	if f1_arg0.addedDeferredContent then
		return true
	elseif Lobby.GetPartyStatus() ~= "" then
		if Engine.IsZombiesMode() then
			f1_arg0:AddZombiesStats()
			ZombiesApplyNewMapBkg()
		else
			f1_arg0:AddMapDisplay( LUI.MPLobbyMapVote.new )
		end
		if not (not AAR or not AAR.HasPlayedAMatch or f1_arg1) or Engine.GetDvarBool( "marketing_autorefresh" ) then
			f1_arg0:AddMarketingPanel( LUI.MarketingLocation.Lobby )
		end
		local f1_local0 = Engine.GetDvarString( "playlist_name" )
		if f1_local0 then
			f1_arg0.title:setText( f1_local0 )
			f1_arg0.title:setTextStyle( CoD.TextStyle.ForceUpperCase )
		end
		if f1_arg0.mapTimer ~= nil then
			LUI.UITimer.Stop( f1_arg0.mapTimer )
			f1_arg0:removeElement( f1_arg0.mapTimer )
			f1_arg0.mapTimer = nil
		end
		f1_arg0.addedDeferredContent = true
		return true
	else
		return false
	end
end

function ReadyUpAction( f2_arg0, f2_arg1 )
	if Lobby.UsingReadyUpFeature() and not Lobby.GetLocalReadyUpFlag() then
		Lobby.SetLocalReadyUpFlag()
		UpdateReadyUpText( f2_arg0, f2_arg1 )
	end
end

function GetReadyUpDisableValue()
	if not Lobby.UsingReadyUpFeature() then
		return true
	elseif not Lobby.GetLocalReadyUpFlag() then
		return false
	else
		return true
	end
end

function GetReadyUpDisplayString( f4_arg0, f4_arg1 )
	if Lobby.UsingReadyUpFeature() then
		if not Lobby.GetLocalReadyUpFlag() then
			return Engine.Localize( "@LUA_MENU_READY_UP_CAPS" )
		end
		local f4_local0 = Engine.GetDvarInt( "party_minplayers" )
		local f4_local1 = Lobby.GetCurrentMemberCount( Lobby.MemberListStates.Lobby )
		local f4_local2 = 0
		for f4_local3 = 1, f4_local1, 1 do
			if Lobby.IsActiveMemberSlot( f4_local3 - 1 ) then
				f4_local2 = f4_local2 + 1
			end
		end
		if f4_local2 < 1 then
			return Engine.Localize( "@MENU_WAITING" )
		end
		local f4_local3 = f4_local0 - f4_local2
		if f4_local3 == 1 then
			return Engine.Localize( "@LUA_MENU_WAITING_FOR_1_MORE_PLAYER_CAPS" )
		elseif f4_local3 > 1 then
			return Engine.Localize( "@LUA_MENU_WAITING_FOR_MORE_PLAYERS_CAPS" )
		elseif not Lobby.GetPartyReadyUpStatus() then
			return Engine.Localize( "@LUA_MENU_WAITING_FOR_OTHER_PLAYERS_CAPS" )
		end
		return Engine.Localize( "@LUA_MENU_WAITING_FOR_GAME_TO_START_CAPS" )
	else
		return Engine.Localize( "@MENU_WAITING" )
	end
end

function UpdateReadyUpText( f5_arg0, f5_arg1 )
	f5_arg0:processEvent( {
		name = "refresh_disabled"
	} )
	f5_arg0:setText( GetReadyUpDisplayString( f5_arg0, f5_arg1 ) )
end

function OnLeaveLobby( f6_arg0 )
	LUI.MarketingPanel.ClearViewedMessages( {
		LUI.MarketingLocation.Lobby
	} )
	LUI.FlowManager.RequestLeaveMenu( f6_arg0 )
end

function menu_xboxlive_lobby( f7_arg0, f7_arg1 )
	local f7_local0 = false
	if not Engine.IsZombiesMode() and Engine.GetDvarBool( "ui_opensummary" ) then
		f7_local0 = true
	end
	if Engine.IsZombiesMode() then
		ZombiesUpdateMapBkg()
	end
	local f7_local1 = LUI.MPLobbyBase.new( f7_arg0, {
		menu_title = "@PLATFORM_UI_HEADER_PLAY_MP_CAPS",
		has_match_summary = true,
		has_new_item_usage_widget = true
	}, true )
	f7_local1:setClass( LUI.MPLobbyPublic )
	if LUI.MPLobbyBase.UseReadyUp then
		f7_local1:AddReadyUpButton( "pt_AliensReadyUpPublicInUse", ReadyUpAction, GetReadyUpDisableValue, UpdateReadyUpText )
	end
	if Engine.IsCoreMode() then
		f7_local1:AddNewItemsWidget()
		f7_local1:AddCACButton()
		f7_local1:AddCAOButton()
		f7_local1:AddArmoryButton()
	end
	f7_local1:AddOptionsButton()
	if not f7_local1:CheckAddMapAndMarketingPanels( f7_local0 ) then
		f7_local1:registerEventHandler( "CheckAddMapAndMarketingPanels", function ( element, event )
			LUI.MPLobbyPublic.CheckAddMapAndMarketingPanels( element, f7_local0 )
		end )
		local self = LUI.UITimer.new( 100, "CheckAddMapAndMarketingPanels" )
		self.id = "MPLobbyPublic_add_map_timer"
		f7_local1.mapTimer = self
		f7_local1:addElement( self )
	end
	f7_local1:registerEventHandler( "exit_public_lobby", OnLeaveLobby )
	f7_local1:registerEventHandler( "player_joined", Cac.PlayerJoinedEvent )
	f7_local1:registerEventHandler( "loadout_request", Cac.PlayerJoinedEvent )
	Lobby.EnteredLobby()
	if f7_local0 then
		LUI.InventoryUtils.ProcessLootExpiration()
	end
	return f7_local1
end

LUI.MenuBuilder.registerType( "menu_xboxlive_lobby", menu_xboxlive_lobby )
LUI.FlowManager.RegisterMenuStack( "menu_xboxlive_lobby", function ()
	if Engine.IsCoreMode() and Playlist.GetPreselectedCategoryClass() ~= 8 then
		return {
			"mp_main_menu",
			"menu_xboxlive",
			"FindGameMenu",
			"FindGameSubMenu"
		}
	else
		return {
			"mp_main_menu",
			"menu_xboxlive",
			"FindGameMenu"
		}
	end
end )
VLobby.InitMenuMode( "menu_xboxlive_lobby", VirtualLobbyModes.LUI_MODE_LOBBY, function ()
	if LUI.MPLobbyBase.UseReadyUp then
		Lobby.ClearLocalReadyUpFlag()
	end
	local f10_local0 = PersistentBackground.StackFunc( nil )
	f10_local0()
end, LUI.MPLobbyBase.CollectGarbage )
LUI.FlowManager.RegisterStackResumeBehaviour( "menu_xboxlive_lobby", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
