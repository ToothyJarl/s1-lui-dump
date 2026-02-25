local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.ComScore.EnableComScore()
ZombiesCheckPopup = false
function OnSystemLinkNetwork( f1_arg0, f1_arg1 )
	f1_arg0:processEvent( {
		name = "button_action",
		controller = f1_arg1.controller
	} )
end

function OnStoreNetwork( f2_arg0, f2_arg1 )
	f2_arg0:processEvent( {
		name = "button_action",
		controller = f2_arg1.controller
	} )
end

function GavelMessagesProcessed( f3_arg0, f3_arg1 )
	if f3_arg0.menu.requestingPracticeRound == f3_arg0.practiceRound then
		f3_arg0:processEvent( {
			name = "button_action",
			controller = f3_arg1.controller
		} )
	end
end

function OnOnlineDataFetched( f4_arg0, f4_arg1 )
	local f4_local0 = Engine.GetDvarBool( "useonlinestats" )
	Engine.SetDvarBool( "useonlinestats", true )
	CheckGavelMessages( f4_arg1.controller )
	Engine.SetDvarBool( "useonlinestats", f4_local0 )
	if f4_arg0.menu.requestingPracticeRound == f4_arg0.practiceRound then
		f4_arg0:processEvent( {
			name = "button_action",
			controller = f4_arg1.controller
		} )
	end
end

function ClearWaitingForOtherType( f5_arg0 )
	if GetWaitingForNetworkType() ~= f5_arg0 then
		SetWaitingForNetworkType( WaitingForNetworkType.None )
	end
end

function OnZombiesDlcPopupAction( f6_arg0, f6_arg1 )
	if f6_arg0.disabled then
		return 
	else
		f6_arg0:processEvent( {
			name = "button_action",
			controller = f6_arg1.controller
		} )
	end
end

function CheckShowZombiesPopup( f7_arg0, f7_arg1, f7_arg2 )
	if not Engine.IsZombiesMode() then
		return false
	elseif not MenuHasSignedInController() then
		LUI.FlowManager.RequestPopupMenu( f7_arg0, "generic_confirmation_popup", false, f7_arg1.controller, false, {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@ZOMBIES_MUST_LOGIN" ),
			confirmation_action = function ( f8_arg0, f8_arg1 )
				Engine.Exec( "xsignin " .. f8_arg1.controller .. ";", f8_arg1.controller )
			end
		} )
		return true
	elseif not Engine.Content_IsEnumerationDone() then
		MenuWaitForContent( f7_arg0.menu, false, false, function ()
			f7_arg2( f7_arg0, f7_arg1 )
		end )
		return true
	elseif not Engine.HasZombieDlc() then
		LUI.MOTD.ShowZombiesPopup( f7_arg1.controller )
		return true
	else
		return false
	end
end

function OnZombiesStoryAction( f10_arg0, f10_arg1 )
	LUI.FlowManager.RequestAddMenu( f10_arg0, "ZombiesMoviesMenu", true, f10_arg1.controller, false )
end

function FindPracticeRoundPlaylistCategory()
	local f11_local0 = Playlist.GetCategoryCount( 0 )
	local f11_local1 = nil
	for f11_local2 = 0, f11_local0 - 1, 1 do
		if Playlist.GetItemCategoryClass( 0, f11_local2 ) == 6 then
			return Playlist.GetCategory( 0, f11_local2 )
		end
	end
	return 0
end

function OnPlayButton( f12_arg0, f12_arg1 )
	if CheckShowZombiesPopup( f12_arg0, f12_arg1, OnPlayButton ) then
		return 
	end
	f12_arg0.menu.requestingPracticeRound = f12_arg0.practiceRound
	ClearWaitingForOtherType( WaitingForNetworkType.Online )
	Engine.ExecNow( "forcenosplitscreencontrol main_XBOXLIVE_1", f12_arg1.controller )
	if Engine.IsXbox360() and Engine.AnyContentDamaged and Engine.AnyContentDamaged() then
		LUI.FlowManager.RequestPopupMenu( f12_arg0, "mp_damaged_content_popup", false, f12_arg1.controller )
		return 
	end
	local f12_local0, f12_local1 = Engine.UserCanAccessMPLiveMenu( f12_arg1.controller )
	if not f12_local0 and f12_local1 == CoD.PlayOnlineFailure.OPFR_XBOXLIVE_MPNOTALLOWED and Engine.IsXB3() then
		f12_local0 = Engine.ShowXB3GoldUpsell( f12_arg1.controller )
	end
	if not f12_local0 then
		Engine.Exec( "xrequirelivesignin", f12_arg1.controller )
		if WaitingForNetworkType.Online ~= GetWaitingForNetworkType() and f12_local1 ~= CoD.PlayOnlineFailure.OPFR_PLATFORM_PSPLUS_REQUIRED then
			SetWaitingForNetworkType( WaitingForNetworkType.Online, f12_arg1.controller )
		end
	elseif #Lobby.GavelMessagesToShow > 0 then
		f12_arg0:processEvent( {
			name = "lose_focus"
		} )
		ShowGavelMessage( f12_arg0 )
	else
		if Engine.UsingStreamingInstall() then
			Engine.ForceUpdateArenas()
		end
		Engine.ExecNow( "resetSplitscreenSignIn", f12_arg1.controller )
		Engine.ExecNow( "forcenosplitscreencontrol main_XBOXLIVE_3", f12_arg1.controller )
		Engine.SetOnlineGame( true )
		if f12_arg0.practiceRound and IsPracticeRoundLocked( f12_arg1.controller ) then
			Engine.SetOnlineGame( false )
			local f12_local2 = Engine.GetLuiRoot()
			LUI.UIRoot.BlockButtonInput( f12_local2, true, "ShowPracticeRoundBlockedPopup" )
			f12_arg0:addElement( LUI.UITimer.new( 100, "show_pr_blocked_popup", nil, true ) )
			f12_arg0:registerEventHandler( "show_pr_blocked_popup", function ( element, event )
				LUI.UIRoot.BlockButtonInput( f12_local2, false, "ShowPracticeRoundBlockedPopup" )
				LUI.FlowManager.RequestPopupMenu( element, "generic_confirmation_popup", false, false, false, {
					popup_title = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_LOCKED_TITLE" ),
					message_text = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_LOCKED_MESSAGE" )
				} )
			end )
			return 
		end
		Engine.SetSystemLink( false )
		Engine.SetSplitScreen( false )
		Engine.SetDvarBool( "practiceroundgame", f12_arg0.practiceRound )
		Engine.SetDvarBool( "xblive_privatematch", false )
		AAR.ClearAAR()
		Engine.SetDvarBool( "squad_match", false )
		Engine.ExecNow( MPConfig.default_xboxlive, f12_arg1.controller )
		Engine.SetDvarInt( "party_maxplayers", Engine.IsAliensMode() and 4 or 9 )
		Engine.ExecNow( "xstartprivateparty", f12_arg1.controller )
		Engine.Exec( "startentitlements", f12_arg1.controller )
		Engine.ExecNow( "upload_playercard", f12_arg1.controller )
		Cac.SetSelectedControllerIndex( f12_arg1.controller )
		Engine.CacheUserDataForController( f12_arg1.controller )
		if f12_arg0.practiceRound then
			Engine.Exec( "xcheckezpatch" )
			f12_arg0.properties.category = FindPracticeRoundPlaylistCategory()
			f12_arg0.properties.index = 0
			Playlist.DoAction( f12_arg0.properties.category, f12_arg0.properties.index, false, false )
			LUI.FlowManager.RequestAddMenu( f12_arg0, "menu_practiceround", true, f12_arg1.controller, false )
		else
			LUI.FlowManager.RequestAddMenu( f12_arg0, "menu_xboxlive", false, f12_arg1.controller, false )
		end
	end
end

function OnSplitscreenButton( f14_arg0, f14_arg1 )
	if CheckShowZombiesPopup( f14_arg0, f14_arg1, OnSplitscreenButton ) then
		return 
	elseif Engine.IsXbox360() and Engine.AnyContentDamaged and Engine.AnyContentDamaged() then
		LUI.FlowManager.RequestPopupMenu( f14_arg0, "mp_damaged_content_popup", false, f14_arg1.controller )
		return 
	elseif Engine.IsZombiesMode() and Engine.UsingStreamingInstall() then
		Engine.ForceUpdateArenas()
	end
	SetWaitingForNetworkType( WaitingForNetworkType.None )
	Engine.Exec( "xstopprivateparty" )
	Engine.Exec( "resetSplitscreenSignIn" )
	Engine.Exec( "forcesplitscreencontrol main_SPLITSCREEN" )
	Engine.SetSystemLink( false )
	Engine.SetSplitScreen( true )
	Engine.SetOnlineGame( false )
	Engine.SetDvarBool( "practiceroundgame", false )
	Engine.SetDvarBool( "xblive_privatematch", false )
	AAR.ClearAAR()
	Engine.Exec( MPConfig.default_splitscreen )
	Engine.CacheUserDataForController( f14_arg1.controller )
	if Engine.GetDvarBool( "lui_splitscreensignin_menu" ) then
		LUI.FlowManager.RequestAddMenu( f14_arg0, "menu_splitscreensignin", false, f14_arg1.controller, false )
	else
		assert( not Engine.IsAliensMode(), "Splitscreen sign in UI not supported by .menu." )
		LUI.FlowManager.RequestOldMenu( f14_arg0, "menu_splitscreensignin", false )
	end
end

function OnReturnToMainMenu( f15_arg0, f15_arg1 )
	if Engine.IsZombiesMode() and LUI.FlowManager.IsTopMenuModal() then
		return 
	else
		LUI.FlowManager.RequestPopupMenu( f15_arg0, "main_choose_exe_popup_menu", true, f15_arg1.controller )
		Engine.Exec( "forcenosplitscreencontrol openChooseExe " .. tostring( f15_arg1.controller ) )
	end
end

function OnSystemLinkButton( f16_arg0, f16_arg1 )
	if CheckShowZombiesPopup( f16_arg0, f16_arg1, OnSystemLinkButton ) then
		return 
	end
	ClearWaitingForOtherType( WaitingForNetworkType.SystemLink )
	Engine.ExecNow( "forcenosplitscreencontrol main_SYSTEMLINK_1", f16_arg1.controller )
	local f16_local0, f16_local1 = Engine.UserCanAccessSystemLinkMenu( f16_arg1.controller )
	if not f16_local0 then
		if WaitingForNetworkType.SystemLink ~= GetWaitingForNetworkType() then
			SetWaitingForNetworkType( WaitingForNetworkType.SystemLink, f16_arg1.controller )
			LUI.FlowManager.RequestPopupMenu( f16_arg0, "popup_connecting", false, f16_arg1.controller, false )
		end
		Engine.Exec( "xrequiresignin", f16_arg1.controller )
		Engine.Exec( "forcesplitscreencontrol main_SYSTEMLINK_2", f16_arg1.controller )
	else
		if Engine.UsingStreamingInstall() then
			Engine.ForceUpdateArenas()
		end
		LUI.FlowManager.RequestLeaveMenuByName( "popup_connecting", nil )
		Engine.Exec( "forcenosplitscreencontrol main_SYSTEMLINK_3", f16_arg1.controller )
		Engine.SetSystemLink( true )
		Engine.SetSplitScreen( false )
		Engine.Exec( "clearcontrollermap" )
		Engine.SetOnlineGame( false )
		Engine.SetDvarBool( "practiceroundgame", false )
		AAR.ClearAAR()
		if Lobby.UsingSystemLinkParty() then
			Engine.SetDvarBool( "xblive_privatematch", true )
		else
			Engine.SetDvarBool( "xblive_privatematch", false )
		end
		Engine.SetDvarBool( "ui_opensummary", false )
		Engine.Exec( MPConfig.default_systemlink, f16_arg1.controller )
		Engine.CacheUserDataForController( f16_arg1.controller )
		Cac.SetSelectedControllerIndex( f16_arg1.controller )
		if Engine.GetDvarBool( "lui_systemlink_menu" ) then
			LUI.FlowManager.RequestAddMenu( f16_arg0, "menu_systemlink", false, f16_arg1.controller, false )
		else
			assert( not Engine.IsAliensMode(), "SystemLink UI not supported by .menu." )
			LUI.FlowManager.RequestOldMenu( f16_arg0, "menu_systemlink", false )
		end
	end
end

function AddStreamingInstallWidget( f17_arg0 )
	if IsStreamingInstall() then
		local f17_local0 = LUI.StreamingInstallWidget.new()
		f17_arg0:AddSpacing( 13 )
		f17_arg0.list:addElement( f17_local0 )
		f17_arg0.streamingInstall = f17_local0
	end
end

function ResolveStoreButtonAction( f18_arg0 )
	if not Engine.UserCanAccessStore( f18_arg0 ) then
		Engine.ExecNow( "forcenosplitscreencontrol main_XBOXLIVE_STORE_1", f18_arg0 )
		Engine.ExecWithResolve( "xrequirelivesigninforstore", ResolveStoreButtonAction, f18_arg0 )
		Engine.Exec( "forcesplitscreencontrol main_XBOXLIVE_STORE_2", f18_arg0 )
		SetWaitingForNetworkType( WaitingForNetworkType.Store, f18_arg0 )
	else
		SetWaitingForNetworkType( WaitingForNetworkType.None )
		Engine.SetDvarBool( "ui_onlineRequired", true )
		if not Sns.OpenStoreMenu( f18_arg0 ) then
			Engine.SetDvarBool( "ui_onlineRequired", false )
		end
	end
end

function StoreButtonAction( f19_arg0, f19_arg1 )
	Engine.SetDvarBool( "systemlink", false )
	ResolveStoreButtonAction( f19_arg1.controller )
end

function ResolveCRPClickThroughAction( f20_arg0 )
	local f20_local0, f20_local1 = Engine.UserCanAccessMPLiveMenu( f20_arg0 )
	if not f20_local0 and f20_local1 ~= CoD.PlayOnlineFailure.OPFR_PLATFORM_PSPLUS_REQUIRED then
		SetWaitingForNetworkType( WaitingForNetworkType.Online, f20_arg0 )
		Engine.ExecNow( "forcenosplitscreencontrol main_XBOXLIVE_1", f20_arg0 )
		Engine.ExecWithResolve( "xrequirelivesignin", ResolveCRPClickThroughAction, f20_arg0 )
	else
		local f20_local2 = LUI.FlowManager.GetMenuScopedDataByMenuName( "mp_main_menu" )
		OnPlayButton( f20_local2.crpButton, {
			name = "button_action",
			controller = f20_arg0
		} )
	end
end

function CRPClickThroughAction( f21_arg0, f21_arg1 )
	if not IsStreamingInstall() then
		local f21_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "mp_main_menu" )
		f21_arg0.menu.requestingPracticeRound = f21_arg0.practiceRound
		ResolveCRPClickThroughAction( f21_local0.crpController )
	end
end

function ZombiesOnContentLoaded( f22_arg0, f22_arg1, f22_arg2 )
	if f22_arg2 then
		return 
	elseif not Engine.HasZombieDlc() and f22_arg1 then
		LUI.MOTD.ShowZombiesPopup()
	end
end

function MainMenu( f23_arg0, f23_arg1 )
	local f23_local0 = nil
	if Engine.GetDvarBool( "practiceroundgame" ) then
		LeaveXboxLive()
	end
	local f23_local1 = nil
	local f23_local2 = "@MENU_MULTIPLAYER_CAPS"
	local f23_local3 = nil
	Engine.SetDvarBool( "party_playersCoop", false )
	if Engine.IsSurvivalMode() then
		f23_local2 = "@LUA_MENU_EXO_SURVIVAL_CAPS"
		Engine.SetDvarString( "ui_mapname", "mp_lab2" )
		Engine.SetDvarString( "ui_gametype", "horde" )
	elseif Engine.IsZombiesMode() then
		f23_local2 = "@LUA_MENU_ZOMBIE"
		f23_local3 = true
		Engine.SetDvarString( "ui_mapname", "mp_zombie_lab" )
		Engine.SetDvarString( "ui_gametype", "zombies" )
	end
	f23_local0 = LUI.MenuTemplate.new( f23_arg0, {
		menu_title = f23_local2,
		menu_width = CoD.DesignGridHelper( 6, 1 ),
		uppercase_title = f23_local3
	} )
	if Engine.IsZombiesMode() and not Engine.GetDvarBool( "ui_zm_skip_intro" ) then
		Engine.SetDvarBool( "ui_zm_skip_intro", true )
		ZombiesCheckPopup = true
		f23_local0:setAlpha( 0 )
		local f23_local4 = Zombies.IntroForRelease[CoD.ZombiesDlcRelease]
		local f23_local5 = true
		local f23_local6 = nil
		if not Engine.AllLocalClientsInactive() then
			f23_local6 = Engine.GetFirstActiveController()
			f23_local5 = Engine.GetIntroMovieViewed( f23_local6, f23_local4 )
		end
		LUI.FlowManager.RequestAddMenu( f23_local0, "zombies_intro", false, false, false, {
			movieIndex = f23_local4,
			disableSkip = false
		} )
		if not f23_local5 then
			Engine.SetIntroMovieViewed( f23_local6, f23_local4, true )
		end
		return f23_local0
	end
	f23_local0:AddBuildNumber()
	f23_local1 = f23_local0:AddButton( "@PLATFORM_PLAY_ONLINE", OnPlayButton, IsStreamingInstall )
	f23_local1:setDisabledRefreshRate( 1000 )
	f23_local1:rename( "mp_main_menu_play_online" )
	f23_local1.practiceRound = false
	f23_local1:registerEventHandler( "onOnlineDataFetched", OnOnlineDataFetched )
	f23_local1:registerEventHandler( "gavelMessagesProcessed", GavelMessagesProcessed )
	if Engine.IsConsoleGame() then
		local f23_local7 = Engine.IsZombiesMode() and IsStreamingInstall or nil
		f23_local1 = f23_local0:AddButton( "@LUA_MENU_SPLITSCREEN", OnSplitscreenButton, f23_local7 )
		if f23_local7 then
			f23_local1:setDisabledRefreshRate( 1000 )
		end
		f23_local1:rename( "MainMenu_Splitscreen" )
		f23_local1 = f23_local0:AddButton( "@PLATFORM_SYSTEM_LINK", OnSystemLinkButton, IsStreamingInstall )
		f23_local1:setDisabledRefreshRate( 1000 )
		f23_local1:rename( "MainMenu_SystemLink" )
		f23_local1:registerEventHandler( "onSystemLinkNetwork", OnSystemLinkNetwork )
	end
	if Engine.IsCoreMode() then
		f23_local1 = f23_local0:AddButton( "@LUA_MENU_PRACTICE_ROUND", OnPlayButton, IsStreamingInstall )
		f23_local1:setDisabledRefreshRate( 1000 )
		f23_local1.practiceRound = true
		f23_local1:registerEventHandler( "onOnlineDataFetched", OnOnlineDataFetched )
		f23_local1:registerEventHandler( "gavelMessagesProcessed", GavelMessagesProcessed )
		for f23_local7 = 0, Engine.GetMaxControllerCount() - 1, 1 do
			if Engine.HasActiveLocalClient( f23_local7 ) and Engine.GetProfileData( "mp_StartCRPLobby", f23_local7 ) then
				Engine.Exec( "profile_ClearStartCRPLobby", f23_local7 )
				Engine.Exec( "updategamerprofile" )
				f23_local1.listDefaultFocus = true
				local f23_local8 = LUI.FlowManager.GetMenuScopedDataByMenuName( "mp_main_menu" )
				f23_local8.crpButton = f23_local1
				f23_local8.crpController = f23_local7
				f23_local1:registerEventHandler( "StartCRPLobby", CRPClickThroughAction )
				f23_local1:dispatchEventToRoot( {
					name = "StartCRPLobby",
					target = f23_local1
				} )
				break
			end
		end
	end
	if Engine.IsZombiesMode() then
		f23_local0:AddButton( "@ZOMBIES_MENU_MOVIES", OnZombiesStoryAction )
	end
	Engine.SetDvarBool( "ui_onlineRequired", false )
	local f23_local7 = f23_local0:AddStoreButton( StoreButtonAction, IsStreamingInstall, false )
	f23_local7:registerEventHandler( "onStoreNetwork", OnStoreNetwork )
	if f23_local7 then
		f23_local7:setDisabledRefreshRate( 1000 )
	end
	f23_local0:AddOptionsButton()
	if Engine.IsXB3() then
		f23_local0:AddHelpButton()
		LUI.ButtonHelperText.AddSignInAndSwitchUserHelp( f23_local0 )
	end
	f23_local0:AddBackButton( OnReturnToMainMenu )
	if PersistentBackground.UseCoopBkg then
		PersistentBackground.Set( PersistentBackground.Variants.CoopBackground )
		PersistentBackground.SetupStackedBackground( {
			CoD.CoopBackground.MainMenu
		} )
	elseif not Engine.GetDvarBool( "virtualLobbyActive" ) then
		PersistentBackground.Set( PersistentBackground.Variants.MPBackground )
	end
	AddStreamingInstallWidget( f23_local0 )
	PersistentBackground.OnBackToMPMainMenu()
	if Lobby.pendingPracticeRoundLockoutMessage then
		Lobby.pendingPracticeRoundLockoutMessage = nil
		LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
			popup_title = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_LOCKED_TITLE" ),
			message_text = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_LOCKED_MESSAGE" )
		} )
	end
	Engine.ExecNow( "set xblive_competitionmatch 0" )
	Lobby.ClearLocalPlayLoadouts()
	f23_local0:registerEventHandler( "refresh_button_helper", refreshHelpButtons )
	if Engine.IsZombiesMode() then
		f23_local7:registerEventHandler( "zombies_dlc_popup_action", OnZombiesDlcPopupAction )
		local f23_local4 = ZombiesCheckPopup
		MenuWaitForContent( f23_local0, true, true, function ( f24_arg0 )
			ZombiesOnContentLoaded( f23_local0, f23_local4, f24_arg0 )
		end )
	end
	ZombiesCheckPopup = false
	return f23_local0
end

function refreshHelpButtons( f25_arg0, f25_arg1 )
	f25_arg0:AddOptionsButton()
	f25_arg0:AddBackButton( OnReturnToMainMenu )
end

function StartMenuMusic()
	if Engine.IsZombiesMode() then
		Engine.PlayMusic( CoD.Music.MainMPZombiesMusic )
		if CoD.Music.MainMPZombiesAmbientID ~= nil then
			Engine.StopSound( CoD.Music.MainMPZombiesAmbientID )
			CoD.Music.MainMPZombiesAmbientID = nil
		end
		CoD.Music.MainMPZombiesAmbientID = Engine.PlaySound( CoD.Music.MainMPZombiesAmbient )
	else
		Engine.PlayMusic( CoD.Music.MainMPMusicList[math.random( 1, #CoD.Music.MainMPMusicList )] )
	end
end

LUI.MenuBuilder.registerType( "mp_main_menu", MainMenu )
LUI.FlowManager.RegisterStackPushBehaviour( "mp_main_menu", function ()
	Engine.SetDvarInt( "virtualLobbyMode", VirtualLobbyModes.LUI_MODE_PRELOBBY )
	StartMenuMusic()
end )
LUI.FlowManager.RegisterStackResumeBehaviour( "mp_main_menu", function ()
	if Engine.IsZombiesMode() then
		Engine.SetDvarBool( "ui_zm_skip_intro", true )
	end
end )
LockTable( _M )
