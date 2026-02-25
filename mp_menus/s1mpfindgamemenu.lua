local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = false
CATEGORYCLASS_PRACTICE = 6
CATEGORYCLASS_SURVIVAL = 7
CATEGORYCLASS_DIRECTDISPLAY = 8
CATEGORYCLASS_ZOMBIES = 9
LOBBY_THROTTLED = 1
LOBBY_UNAVAILABLE = 2
function PlaylistHasClanModifiers( f1_arg0, f1_arg1, f1_arg2 )
	if not Clan.IsEnabled() then
		return false
	else
		local f1_local0 = Clan.GetModifierForPlaylist( f1_arg0, f1_arg1, f1_arg2 )
		return f1_local0 and #f1_local0 > 0
	end
end

function CreateModifierMark()
	local f2_local0 = CoD.CreateState( -8, 4, -4, -4, CoD.AnchorTypes.TopBottomRight )
	f2_local0.color = Colors.yellow
	return LUI.UIImage.new( f2_local0 )
end

function CreateTargetMark()
	local f3_local0 = CoD.CreateState( -12, 4, -8, -4, CoD.AnchorTypes.TopBottomRight )
	f3_local0.color = Colors.red
	return LUI.UIImage.new( f3_local0 )
end

f0_local1 = nil
function OpenLobby( f4_arg0, f4_arg1 )
	local f4_local0 = Lobby.EnteringLobby()
	local f4_local1 = {}
	f4_local1.isMissingPack, f4_local1.missingPackName, f4_local1.playerNameWithoutPack = Playlist.GetPartyMissingMapPacks( f4_arg0.category, f4_arg0.index )
	if f4_local0 == LOBBY_UNAVAILABLE then
		LUI.FlowManager.RequestAddMenu( nil, "throttle_error_popmenu", false, controller, false, {} )
	elseif f4_local0 == LOBBY_THROTTLED then
		f0_local1 = f4_arg0
		LUI.FlowManager.RequestAddMenu( f4_arg0, "popup_throttling", true, f4_arg1.controller, false )
	elseif not f0_local0 and Engine.AnyoneHasBadReputation() then
		f0_local0 = true
		LUI.FlowManager.RequestAddMenu( f4_arg0, "mp_reputation_warning_popup", true, f4_arg1.controller, false )
	elseif not f4_local1.isMissingPack and Playlist.DoAction( f4_arg0.category, f4_arg0.index, false, false ) then
		if Engine.GetDvarBool( "squad_match" ) then
			Squad.StartMatch( f4_arg1.controller )
			Engine.SetDvarBool( "squad_find_match", true )
		end
		OpenNextMenu( f4_arg0, f4_arg1 )
	end
end

function OpenRankedPlay( f5_arg0, f5_arg1 )
	local f5_local0 = ""
	if Lobby.IsRankedPlaylistLocked( f5_arg1.controller ) then
		f5_local0 = "@LUA_MENU_RANKEDPLAY_LOCKED_MESSAGE"
	elseif Lobby.IsRankedPlaylistLockedForAnyLocalPlayer() then
		f5_local0 = "@LUA_MENU_RANKEDPLAY_MEMBER_LOCKED_MESSAGE"
	end
	if f5_local0 ~= "" then
		local f5_local1 = Engine.GetLuiRoot()
		LUI.UIRoot.BlockButtonInput( f5_local1, true, "" )
		f5_arg0:addElement( LUI.UITimer.new( 100, "show_rp_blocked_popup", nil, true ) )
		f5_arg0:registerEventHandler( "show_rp_blocked_popup", function ( element, event )
			LUI.UIRoot.BlockButtonInput( f5_local1, false, "" )
			LUI.FlowManager.RequestPopupMenu( element, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@LUA_MENU_RANKEDPLAY_LOCKED_TITLE" ),
				message_text = Engine.Localize( f5_local0 )
			} )
		end )
		return 
	else
		OpenLobby( f5_arg0, f5_arg1 )
	end
end

function OpenPendingLobby( f7_arg0, f7_arg1 )
	if f0_local1 then
		OpenLobby( f0_local1, f7_arg1 )
		f0_local1 = nil
	end
end

function OpenNextMenu( f8_arg0, f8_arg1 )
	LUI.FlowManager.RequestAddMenu( f8_arg0, f8_arg0.nextMenu, false, f8_arg1.controller, false, {
		category = f8_arg0.category,
		index = f8_arg0.index,
		categoryClass = f8_arg0.categoryClass
	} )
end

function UpdateClanWarInfo( f9_arg0, f9_arg1, f9_arg2, f9_arg3 )
	local f9_local0 = Clan.GetModifierForPlaylist( f9_arg1, f9_arg2, f9_arg3 )
	f9_arg0:processEvent( {
		name = "update_clan_playlist_info",
		shouldShow = f9_local0 and #f9_local0 > 0,
		clanName = Clan.GetName( f9_arg1 ),
		activeTarget = Clan.GetActiveTarget( f9_arg1 ),
		modifierList = f9_local0
	} )
end

function DailyChallengeWidget()
	local f10_local0 = GetActiveDailyChallenge( Cac.GetSelectedControllerIndex() )
	if f10_local0 ~= nil then
		local f10_local1 = GetChallengeData( Cac.GetSelectedControllerIndex(), f10_local0 )
		if f10_local1.Status ~= ChallengeStatus.Complete then
			local f10_local2 = 8
			local f10_local3, f10_local4 = nil
			local f10_local5 = GetChallengeReward( f10_local0, f10_local1.ActiveTier )
			if f10_local5 and f10_local5 ~= "" then
				local self = LUI.InventoryUtils.GetLootData( f10_local5 )
				if self and self.image then
					f10_local3 = self.image
					f10_local4 = self.name
					Engine.CacheMaterial( f10_local3 )
				end
			else
				f10_local4 = f10_local1.RewardName
			end
			local self = LUI.UIElement.new( {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = LUI.MenuTemplate.ListTop,
				height = 460,
				left = CoD.DesignGridHelper( 20, 1 ),
				width = CoD.DesignGridHelper( 8 )
			} )
			local f10_local7 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
			f10_local7.alpha = 0.15
			local f10_local8 = LUI.UIBackgroundPanel.new( f10_local7 )
			f10_local8.id = "ch_daily_background"
			self:addElement( f10_local8 )
			local f10_local9 = CoD.TextSettings.TitleFontSmall
			local f10_local10 = CoD.TextSettings.TitleFontMedium
			local f10_local11 = f10_local2
			local f10_local12 = LUI.UIText.new( {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				top = f10_local11,
				height = f10_local10.Height,
				alignment = LUI.Alignment.Center,
				font = f10_local10.Font
			} )
			f10_local12.id = "ch_daily_title"
			f10_local12:setText( f10_local1.Name )
			self:addElement( f10_local12 )
			f10_local11 = f10_local11 + f10_local10.Height * 2 + f10_local2 * 2
			local f10_local13 = f10_local3 or f10_local1.RewardImage
			if f10_local13 == nil then
				f10_local13 = RegisterMaterial( "s1_supply_drop" )
			end
			local f10_local14, f10_local15 = GetMaterialDimensions( f10_local13 )
			local f10_local16 = f10_local14 / f10_local15
			local f10_local17 = LUI.UIImage.new( {
				leftAnchor = false,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = -64 * f10_local16,
				top = f10_local11,
				height = 128,
				width = 128 * f10_local16,
				material = f10_local13
			} )
			f10_local17.id = "ch_daily_image"
			self:addElement( f10_local17 )
			f10_local11 = f10_local11 + 128
			local f10_local18 = CoD.CreateState( -48 / f10_local16, -8, 48 / f10_local16, 8, CoD.AnchorTypes.All )
			f10_local18.alpha = 0.65
			f10_local18.color = {
				r = 0.65,
				g = 0.65,
				b = 0.65
			}
			f10_local18.material = RegisterMaterial( "s1_9slice_border" )
			local f10_local19 = LUI.UIImage.new( f10_local18 )
			f10_local19:setup9SliceImage()
			f10_local17:addElement( f10_local19 )
			f10_local11 = f10_local11 + 16
			if f10_local4 ~= nil then
				local f10_local20 = LUI.UIText.new( {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					top = f10_local11,
					height = f10_local9.Height,
					alignment = LUI.Alignment.Center,
					font = f10_local9.Font
				} )
				f10_local20.id = "ch_daily_reward_desc"
				f10_local20:setText( f10_local4 )
				self:addElement( f10_local20 )
				f10_local11 = f10_local11 + f10_local9.Height + f10_local2
			end
			local f10_local20 = LUI.UIText.new( {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				top = f10_local11,
				height = f10_local9.Height,
				alignment = LUI.Alignment.Center,
				font = f10_local9.Font
			} )
			f10_local20.id = "ch_daily_desc"
			f10_local20:setText( f10_local1.Desc )
			self:addElement( f10_local20 )
			f10_local11 = f10_local11 + f10_local9.Height + f10_local2
			local f10_local21 = -f10_local2 * 2 - 10 - CoD.TextSettings.BodyFontSmall.Height
			local f10_local22 = 200
			local f10_local23 = 8
			local f10_local24 = GetChallengeTarget( f10_local0, 1 )
			f10_local7 = CoD.CreateState( -f10_local22 / 2, f10_local21, f10_local22 / 2, f10_local21 + 10, CoD.AnchorTypes.Bottom )
			f10_local7.alpha = 1
			local f10_local25 = LUI.UIBorder.new( f10_local7 )
			f10_local25.id = "challenge_progress_container"
			self:addElement( f10_local25 )
			f10_local7 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
			f10_local7.borderThickness = 1
			f10_local7.color = Colors.white
			f10_local7.alpha = 0.3
			local f10_local26 = LUI.UIBorder.new( f10_local7 )
			f10_local26.id = "challenge_progress_bg"
			f10_local25:addElement( f10_local26 )
			f10_local7 = CoD.CreateState( 1, 1, f10_local1.Progress / f10_local24 * f10_local22, -1, CoD.AnchorTypes.TopBottomLeft )
			f10_local7.material = RegisterMaterial( "white" )
			f10_local7.color = Colors.grey_5
			f10_local7.alpha = 1
			local f10_local27 = LUI.UIImage.new( f10_local7 )
			f10_local27.id = "challenge_progress_fill"
			f10_local25:addElement( f10_local27 )
			local f10_local28 = LUI.UIText.new( {
				leftAnchor = false,
				topAnchor = false,
				rightAnchor = false,
				bottomAnchor = true,
				top = f10_local23,
				width = f10_local22 - f10_local23 * 2,
				height = CoD.TextSettings.BodyFontSmall.Height,
				font = CoD.TextSettings.BodyFontSmall.Font,
				alignment = LUI.Alignment.Right,
				alpha = 1
			} )
			f10_local28.id = "challenge_xp_text_id"
			f10_local28:setText( Engine.Localize( "MENU_N_OF_N", f10_local1.Progress, f10_local24 ) )
			f10_local25:addElement( f10_local28 )
			return self
		end
	end
	return nil
end

function FindGameBase( f11_arg0, f11_arg1, f11_arg2, f11_arg3, f11_arg4 )
	local f11_local0 = nil
	if f11_arg3 and f11_arg4 then
		f11_local0 = Engine.MarkLocalized( Playlist.GetItemName( f11_arg3, f11_arg4 ) )
	else
		f11_local0 = "@PLATFORM_FIND_GAME_CAPS"
	end
	local f11_local1 = LUI.MenuTemplate.new( f11_arg0, {
		menu_title = f11_local0,
		menu_width = CoD.DesignGridHelper( 6, 1 ),
		uppercase_title = true
	} )
	local f11_local2 = Playlist.GetCategoryCount( f11_arg2 )
	local f11_local3, f11_local4 = nil
	local f11_local5 = LUI.PlaylistDetailsPanel.new()
	f11_local1:addElement( f11_local5 )
	local f11_local6 = Engine.IsSurvivalMode()
	local f11_local7 = Engine.IsZombiesMode()
	local f11_local8 = nil
	local f11_local9 = f11_arg1.clanWarsController or 0
	local f11_local10 = Clan.IsEnabled()
	if f11_local10 then
		f11_local10 = Clan.AlreadyMember( f11_local9 )
		if f11_local10 then
			f11_local10 = not Engine.IsCoopMPMode()
		end
	end
	if f11_local10 then
		f11_local8 = LUI.ClanPlaylistInfoWidget.new()
		f11_local1:addElement( f11_local8 )
	end
	if Engine.IsCoreMode() then
		local f11_local11 = DailyChallengeWidget()
		if f11_local11 ~= nil then
			f11_local1:addElement( f11_local11 )
		end
	end
	for f11_local11 = 0, f11_local2 - 1, 1 do
		local f11_local14 = f11_local11
		f11_local3 = Playlist.GetItemCategoryClass( f11_arg2, f11_local14 )
		local f11_local15 = true
		if not f11_local6 and f11_local3 == CATEGORYCLASS_SURVIVAL then
			f11_local15 = false
		elseif not f11_local7 and f11_local3 == CATEGORYCLASS_ZOMBIES then
			f11_local15 = false
		end
		if f11_local3 ~= CATEGORYCLASS_PRACTICE and f11_local15 then
			if f11_local3 == CATEGORYCLASS_DIRECTDISPLAY then
				local f11_local16 = Playlist.GetCategory( f11_arg2, f11_local14 )
				local f11_local17 = Playlist.GetCategoryCount( f11_local16 )
				for f11_local18 = 0, f11_local17 - 1, 1 do
					local f11_local21 = f11_local18
					f11_local4 = f11_local1:AddButton( Engine.MarkLocalized( Playlist.GetItemName( f11_local16, f11_local21 ) ), nil, function ()
						return not Playlist.GetItemEnabled( f11_local16, f11_local21 )
					end )
					f11_local4.index = f11_local21
					f11_local4.category = f11_local16
					f11_local4.categoryClass = f11_local3
					f11_local4:setDisabledRefreshRate( 100 )
					assert( Playlist.IsItemACategory( f11_local16, f11_local21 ) == false )
					f11_local4:addEventHandler( "button_over", function ( f13_arg0, f13_arg1 )
						f11_local5:processEvent( {
							name = "update_playlist_panel",
							category = f11_local16,
							index = f11_local21
						} )
						if f11_local10 then
							UpdateClanWarInfo( f11_local8, f11_local9, f11_local16, f11_local21 )
						end
					end )
					f11_local4:addEventHandler( "button_over_disable", function ( f14_arg0, f14_arg1 )
						f11_local5:processEvent( {
							name = "update_playlist_panel",
							category = f11_local16,
							index = f11_local21
						} )
						if f11_local10 then
							UpdateClanWarInfo( f11_local8, f11_local9, f11_local16, f11_local21 )
						end
					end )
					f11_local4.nextMenu = "menu_xboxlive_lobby"
					if f11_local16 == 8 then
						f11_local4:addEventHandler( "button_action", OpenRankedPlay )
					else
						f11_local4:addEventHandler( "button_action", OpenLobby )
					end
					if f11_local10 and PlaylistHasClanModifiers( f11_local9, f11_local16, f11_local21 ) then
						f11_local4:addElement( CreateModifierMark() )
					end
					if f11_local10 and Clan.DoesPlaylistContainTarget( f11_local9, f11_local16, f11_local21 ) then
						f11_local4:addElement( CreateTargetMark() )
					end
				end
			else
				f11_local4 = f11_local1:AddButton( Engine.MarkLocalized( Playlist.GetItemName( f11_arg2, f11_local14 ) ), nil, function ()
					return not Playlist.GetItemEnabled( f11_arg2, f11_local14 )
				end )
				f11_local4.index = f11_local14
				f11_local4.category = f11_arg2
				f11_local4.categoryClass = f11_local3
				f11_local4:setDisabledRefreshRate( 100 )
				f11_local4:addEventHandler( "button_over", function ( f16_arg0, f16_arg1 )
					f11_local5:processEvent( {
						name = "update_playlist_panel",
						category = f11_arg2,
						index = f11_local14
					} )
					if f11_local10 then
						UpdateClanWarInfo( f11_local8, f11_local9, f11_arg2, f11_local14 )
					end
				end )
				f11_local4:addEventHandler( "button_over_disable", function ( f17_arg0, f17_arg1 )
					f11_local5:processEvent( {
						name = "update_playlist_panel",
						category = f11_arg2,
						index = f11_local14
					} )
					if f11_local10 then
						UpdateClanWarInfo( f11_local8, f11_local9, f11_arg2, f11_local14 )
					end
				end )
				if Playlist.IsItemACategory( f11_arg2, f11_local14 ) then
					f11_local4.nextMenu = "FindGameSubMenu"
					f11_local4:addEventHandler( "button_action", OpenNextMenu )
				else
					f11_local4.nextMenu = "menu_xboxlive_lobby"
					f11_local4:addEventHandler( "button_action", OpenLobby )
				end
				if f11_local10 and PlaylistHasClanModifiers( f11_local9, f11_arg2, f11_local14 ) then
					f11_local4:addElement( CreateModifierMark() )
				end
				if f11_local10 and Clan.DoesPlaylistContainTarget( f11_local9, f11_arg2, f11_local14 ) then
					f11_local4:addElement( CreateTargetMark() )
				end
			end
		end
	end
	f11_local1:addEventHandler( "find_match_after_throttle", OpenPendingLobby )
	f11_local1:AddBackButton()
	return f11_local1
end

function FindExoSurvivalPlaylistCategory()
	local f18_local0 = Playlist.GetCategoryCount( 0 )
	local f18_local1 = nil
	for f18_local2 = 0, f18_local0 - 1, 1 do
		if Playlist.GetItemCategoryClass( 0, f18_local2 ) == CATEGORYCLASS_SURVIVAL then
			return Playlist.GetCategory( 0, f18_local2 )
		end
	end
	return 0
end

function FindZombiePlaylistCategory()
	local f19_local0 = Playlist.GetCategoryCount( 0 )
	local f19_local1 = nil
	for f19_local2 = 0, f19_local0 - 1, 1 do
		if Playlist.GetItemCategoryClass( 0, f19_local2 ) == CATEGORYCLASS_ZOMBIES then
			return Playlist.GetCategory( 0, f19_local2 )
		end
	end
	return 0
end

function FindGameMenu( f20_arg0, f20_arg1 )
	local f20_local0 = 0
	local f20_local1 = 0
	if Engine.IsSurvivalMode() then
		f20_local0 = FindExoSurvivalPlaylistCategory()
	elseif Engine.IsZombiesMode() then
		f20_local0 = FindZombiePlaylistCategory()
	end
	if PersistentBackground.UseCoopBkg then
		PersistentBackground.PushStackedBackground( CoD.CoopBackground.FindGame )
	end
	return FindGameBase( f20_arg0, f20_arg1, f20_local0 )
end

function FindGameSubMenu( f21_arg0, f21_arg1 )
	local f21_local0 = f21_arg1.category
	local f21_local1 = f21_arg1.index
	local f21_local2 = f21_arg1.categoryClass
	if f21_local0 == nil then
		f21_local0, f21_local1 = Playlist.GetCategoryParent( Playlist.GetPreselectedCategory() )
	end
	if f21_local2 == CATEGORYCLASS_DIRECTDISPLAY then
		f21_local0, f21_local1 = Playlist.GetCategoryParent( currentCategory )
	end
	LUI.ComScore.SetPlaylist( f21_local1 )
	return FindGameBase( f21_arg0, f21_arg1, Playlist.GetCategory( f21_local0, f21_local1 ), f21_local0, f21_local1 )
end

LUI.MenuBuilder.registerType( "FindGameMenu", FindGameMenu )
LUI.MenuBuilder.registerType( "FindGameSubMenu", FindGameSubMenu )
VLobby.InitMenuMode( "FindGameMenu", VirtualLobbyModes.LUI_MODE_OBSCURED, PersistentBackground.StackFunc( PersistentBackground.Variants.FindGameBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "FindGameMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.FindGameBackground ) )
LUI.FlowManager.RegisterStackPushBehaviour( "FindGameSubMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.FindGameSubBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "FindGameSubMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.FindGameSubBackground ) )
LockTable( _M )
