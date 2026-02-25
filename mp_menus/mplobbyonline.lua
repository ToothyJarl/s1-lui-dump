local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyOnline = InheritFrom( LUI.MPLobbyBase )
function disableCreateGameButtons()
	local f1_local0 = Lobby.IsInPrivateParty()
	local f1_local1 = Lobby.IsPrivatePartyHost()
	local f1_local2 = Lobby.IsPartyHostWaitingOnMembers()
	local f1_local3
	if not f1_local0 or f1_local1 then
		f1_local3 = f1_local2
	else
		f1_local3 = true
	end
	return f1_local3
end

function disablePublicMatchButton()
	return disableCreateGameButtons()
end

function disablePrivateMatchButton()
	return disableCreateGameButtons() or GameX.IsPracticeRound()
end

f0_local0 = function ()
	return Lobby.IsInPrivateParty() and not Lobby.IsAloneInPrivateParty()
end

f0_local1 = function ( f5_arg0 )
	LUI.MarketingPanel.ClearViewedMessages( {
		LUI.MarketingLocation.CaC,
		LUI.MarketingLocation.PlayOnline,
		LUI.MarketingLocation.CaO
	} )
	LeaveXboxLive()
	LUI.FlowManager.RequestLeaveMenuByName( "menu_xboxlive", nil, true )
end

LUI.MPLobbyOnline.HandleBack = function ( f6_arg0, f6_arg1 )
	if f0_local0() then
		LUI.FlowManager.RequestPopupMenu( f6_arg0, "leaveprelobbywarning", true, f6_arg1.controller, false, {} )
	else
		f0_local1( f6_arg0 )
	end
end

function OnPublicMatch( f7_arg0, f7_arg1 )
	if not Engine.IsZombiesMode() and Engine.GetDvarInt( "ca_show_signup_request" ) == 1 and tonumber( Engine.GetPlayerDataEx( f7_arg1.controller, CoD.StatsGroup.Common, "cod_anywhere_signup_request" ) ) == 0 and CoDAnywhere.ServiceAvailable( f7_arg1.controller ) and not CoDAnywhere.HasUCDAccount( f7_arg1.controller ) then
		LUI.FlowManager.RequestPopupMenu( f7_arg0, "cod_anywhere_popup_menu", true, f7_arg1.controller )
	else
		Engine.Exec( "xcheckezpatch" )
		Engine.ExecNow( "xblive_privatematch 0" )
		LUI.FlowManager.RequestAddMenu( f7_arg0, "FindGameMenu", true, nil, false, {
			clanWarsController = f7_arg1.controller
		} )
	end
end

function OnPrivateMatch( f8_arg0, f8_arg1 )
	Engine.Exec( "xcheckezpatch", f8_arg1.controller )
	Engine.Exec( MPConfig.default_xboxlive, f8_arg1.controller )
	Engine.Exec( "ui_enumeratesaved", f8_arg1.controller )
	Engine.SetDvarBool( "xblive_privatematch", true )
	Engine.ExecNow( "xstartprivatematch" )
	LUI.FlowManager.RequestAddMenu( f8_arg0, "menu_xboxlive_privatelobby", true )
end

LUI.MPLobbyOnline.OnGainFocus = function ( f9_arg0, f9_arg1 )
	LUI.MPLobbyBase.OnGainFocus( f9_arg0, f9_arg1 )
	LUI.InventoryUtils.ProcessLootExpiration()
	if not Engine.IsSurvivalMode() then
		f9_arg0:dispatchEventToRoot( {
			name = "open_motd",
			immediate = true
		} )
	end
end

function ZombiesOnContentLoaded( f10_arg0 )
	if not Engine.HasZombieDlc() then
		f10_arg0:setAlpha( 0 )
		LUI.mp_menus.s1MPMainMenu.ZombiesCheckPopup = true
		local f10_local0 = LUI.FlowManager.CloseAllModalMenus
		local f10_local1 = Engine.GetLuiRoot()
		f10_local0( f10_local1.flowManager )
		f0_local1()
	end
end

function menu_xboxlive_handleGamepadButton( f11_arg0, f11_arg1 )
	if LUI.FlowManager.IsTopMenuModal() then
		return 
	elseif f11_arg0.m_ownerController ~= nil and f11_arg0.m_ownerController ~= f11_arg1.controller then
		DebugPrint( "Item Exclusive to controller " .. f11_arg1.controller )
		return false
	elseif f11_arg1.button ~= "up" and f11_arg1.button ~= "down" and f11_arg1.button ~= "left" and f11_arg1.button ~= "right" and not Engine.UserIsGuest( f11_arg1.controller ) and not Engine.UserOnlineDataFetched( f11_arg1.controller ) then
		DebugPrint( "Controller does not have Online Data Fetched " .. f11_arg1.controller )
		return true
	else
		
	end
end

function menu_xboxlive( f12_arg0, f12_arg1 )
	Engine.SetDvarBool( "ui_opensummary", false )
	local f12_local0 = LUI.MPLobbyBase.new( f12_arg0, {
		menu_title = "@PLATFORM_UI_HEADER_PLAY_MP_CAPS",
		memberListState = Lobby.MemberListStates.Prelobby,
		has_new_item_usage_widget = true
	} )
	f12_local0:setClass( LUI.MPLobbyOnline )
	f12_local0.handleGamepadButton = menu_xboxlive_handleGamepadButton
	if Engine.IsCoreMode() then
		f12_local0:AddNewItemsWidget()
	end
	local f12_local1 = f12_local0:AddButton( "@PLATFORM_FIND_GAME", OnPublicMatch, disablePublicMatchButton )
	f12_local1:setDisabledRefreshRate( 500 )
	f12_local1:rename( "menu_xboxlive_find_game" )
	if Engine.IsCoreMode() then
		f12_local0:AddCACButton()
		f12_local0:AddCAOButton()
		f12_local0:AddArmoryButton()
	end
	f12_local1 = f12_local0:AddButton( "@MENU_PRIVATE_MATCH", OnPrivateMatch, disablePrivateMatchButton )
	f12_local1:rename( "menu_xboxlive_private_match" )
	f12_local1:setDisabledRefreshRate( 500 )
	if not Engine.IsCoreMode() then
		local f12_local2 = f12_local0:AddButton( "@LUA_MENU_LEADERBOARD", "OpLeaderboardMain" )
		f12_local2:rename( "OperatorMenu_leaderboard" )
	end
	if Engine.IsZombiesMode() then
		f12_local0:AddButton( "@ZOMBIES_MENU_MOVIES", "ZombiesMoviesMenu" )
	end
	f12_local1 = f12_local0:AddStoreButton( nil, nil, true )
	if f12_local1 then
		f12_local1:setDisabledRefreshRate( 500 )
	end
	f12_local0:AddOptionsButton()
	local f12_local2 = Lobby.GetNATType()
	if f12_local2 then
		f12_local0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "nat",
			helper_text = Engine.Localize( "NETWORK_YOURNATTYPE", f12_local2 ),
			side = "left",
			clickable = false
		} )
	end
	if Engine.IsZombiesMode() then
		f12_local0:AddZombiesStats( true )
	end
	f12_local0:AddMarketingPanel( LUI.MarketingLocation.PlayOnline )
	f12_local0.isSignInMenu = true
	f12_local0:registerEventHandler( "gain_focus", LUI.MPLobbyOnline.OnGainFocus )
	f12_local0:registerEventHandler( "player_joined", Cac.PlayerJoinedEvent )
	f12_local0:registerEventHandler( "exit_live_lobby", f0_local1 )
	if PersistentBackground.IsCurrent( PersistentBackground.Variants.AARBackground ) then
		PersistentBackground.Hide( PersistentBackground.Duration )
	end
	if Engine.IsCoreMode() then
		Engine.ExecNow( "eliteclan_refresh", Engine.GetFirstActiveController() )
	end
	if Engine.IsZombiesMode() then
		MenuWaitForContent( f12_local0, true, false, function ()
			ZombiesOnContentLoaded( f12_local0 )
		end )
	end
	return f12_local0
end

LUI.MenuBuilder.registerType( "menu_xboxlive", menu_xboxlive )
LUI.FlowManager.RegisterMenuStack( "menu_xboxlive", {
	"mp_main_menu"
} )
VLobby.InitMenuMode( "menu_xboxlive", VirtualLobbyModes.LUI_MODE_LOBBY, PersistentBackground.StackFunc( nil ), LUI.MPLobbyBase.CollectGarbage )
LUI.FlowManager.RegisterStackResumeBehaviour( "menu_xboxlive", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
