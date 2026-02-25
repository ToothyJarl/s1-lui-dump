local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbySplitscreen = InheritFrom( LUI.MenuTemplate )
LUI.MPLobbySplitscreen.NumPlayerCards = 2
LUI.MPLobbySplitscreen.OnStartGame = function ( f1_arg0, f1_arg1 )
	if Engine.GetDvarString( "ui_gametype" ) == "horde" then
		Lobby.SetBotsConnectType( 0 )
	else
		Lobby.SetBotsConnectType( 1 )
	end
	f1_arg0.menu.startingServer = true
	Lobby.StartServer( f1_arg1.controller )
end

LUI.MPLobbySplitscreen.OnGameSetup = function ( f2_arg0, f2_arg1 )
	LUI.FlowManager.RequestAddMenu( f2_arg0, "gamesetup_menu_main", true, f2_arg1.controller, false )
end

LUI.MPLobbySplitscreen.OnCAC = function ( f3_arg0, f3_arg1 )
	Cac.SetSelectedControllerIndex( f3_arg1.controller )
	LUI.FlowManager.RequestAddMenu( f3_arg0, "CacMenu", true, f3_arg1.controller )
end

LUI.MPLobbySplitscreen.OnBack = function ( f4_arg0, f4_arg1, f4_arg2 )
	if Lobby.GetBotsConnectType() > 0 then
		Lobby.SetBotsConnectType( 0 )
	end
	LUI.FlowManager.RequestLeaveMenu( f4_arg0 )
end

LUI.MPLobbySplitscreen.AddPlayerCards = function ( f5_arg0 )
	local f5_local0 = LUI.Playercard.Layouts.Lobby
	local f5_local1 = "Lobby"
	local self = LUI.UIVerticalList.new( CoD.CreateState( -f5_local0.width, LUI.MenuTemplate.ListTop, 0, 0, CoD.AnchorTypes.TopBottomRight ) )
	f5_arg0.playerCardList = self
	f5_arg0:addElement( self )
	local f5_local3 = CoD.CreateState( 0, 0, f5_local0.width, f5_local0.height, CoD.AnchorTypes.TopLeft )
	f5_local3.alpha = 1
	local f5_local4 = nil
	for f5_local5 = 1, LUI.MPLobbySplitscreen.NumPlayerCards, 1 do
		f5_local4 = LUI.Playercard.new( nil, {
			layoutName = f5_local1
		} )
		f5_local4.id = "playercard_" .. f5_local5
		f5_local4:registerAnimationState( "default", f5_local3 )
		f5_local4:registerAnimationState( "hidden", {
			alpha = 0
		} )
		f5_local4:animateToState( "hidden" )
		self:addElement( f5_local4 )
	end
	f5_arg0:UpdatePlayerCards()
	f5_arg0:registerEventHandler( "updatePlayerCards", LUI.MPLobbySplitscreen.UpdatePlayerCards )
	local f5_local5 = LUI.UITimer.new( 500, "updatePlayerCards" )
	f5_local5.id = "MPLobbySplitscreen_updatePlayerCards_timer"
	f5_arg0:addElement( f5_local5 )
end

LUI.MPLobbySplitscreen.UpdatePlayerCards = function ( f6_arg0, f6_arg1 )
	local f6_local0 = nil
	for f6_local1 = 1, LUI.MPLobbySplitscreen.NumPlayerCards, 1 do
		f6_local0 = f6_arg0.playerCardList:getChildById( "playercard_" .. f6_local1 )
		if f6_local0 ~= nil then
			local f6_local4 = Lobby.GetControllerForSplitScreenSlot( f6_local1 - 1 )
			if f6_local4 then
				local f6_local5 = {
					gamertag = Engine.GetUsernameByController( f6_local4 )
				}
				if Engine.HasSaveDevice( f6_local4 ) then
					f6_local5.clantag = Engine.GetCustomClanTag( f6_local4 ) or ""
					f6_local5.rank = Lobby.GetRankForXP( Engine.GetPlayerDataMPXP( f6_local4 ) )
					f6_local5.prestige = Engine.GetPlayerDataEx( f6_local4, CoD.StatsGroup.Ranked, "prestige" )
					f6_local5.background = Lobby.GetMemberPatch( Lobby.MemberListStates.Prelobby, 0, 0, f6_local4 ) or "0"
					f6_local5.patchEmblem = Lobby.GetMemberPatchbacking( Lobby.MemberListStates.Prelobby, 0, 0, f6_local4 ) or "0"
					f6_local5.patchShape = Lobby.GetMemberBackground( Lobby.MemberListStates.Prelobby, 0, 0, f6_local4 ) or "0"
				end
				f6_local0:feedContent( f6_local5 )
			end
			if f6_local1 <= Engine.SplitscreenPlayerCount() then
				f6_local0:animateToState( "default" )
			else
				f6_local0:animateToState( "hidden" )
			end
		end
	end
end

LUI.MPLobbySplitscreen.new = function ( f7_arg0, f7_arg1 )
	local f7_local0 = LUI.MenuTemplate.new( f7_arg0, {
		menu_title = "@LUA_MENU_SPLITSCREEN_CAPS",
		menu_width = CoD.DesignGridHelper( 6, 1 )
	} )
	f7_local0:setClass( LUI.MPLobbySplitscreen )
	local f7_local1 = f7_arg1.exclusiveController
	if not f7_local1 then
		f7_local1 = Engine.GetFirstActiveController()
	end
	Cac.SetSelectedControllerIndex( f7_local1 )
	if Engine.UsingStreamingInstall() then
		Engine.ForceUpdateArenas()
	end
	f7_local0:AddButton( "@LUA_MENU_START_GAME", LUI.MPLobbySplitscreen.OnStartGame )
	f7_local0:AddButton( "@LUA_MENU_GAME_SETUP", LUI.MPLobbySplitscreen.OnGameSetup )
	if Engine.IsCoreMode() then
		LUI.MPLobbyBase.AddCACButton( f7_local0, true )
		LUI.MPLobbyBase.AddCAOButton( f7_local0 )
	end
	f7_local0:AddOptionsButton()
	if Engine.IsZombiesMode() then
		ZombiesSetDefaultMap()
		ZombiesUpdateMapBkg()
	else
		if not Engine.PartyEveryoneHasMap( Engine.GetDvarString( "ui_mapname" ) ) then
			Engine.SetDvarString( "ui_mapname", "mp_venus" )
		end
		f7_local0:AddMapDisplay( LUI.MPLobbyMap.new )
	end
	f7_local0:AddBackButton( function ( f8_arg0, f8_arg1 )
		if f7_local0.startingServer or Engine.IsCoreMode() and not Engine.GetDvarBool( "virtualLobbyReady" ) then
			return 
		end
		PersistentBackground.OnBackToMPMainMenu()
		Engine.ExecNow( "xstopprivateparty", Engine.GetFirstActiveController() )
		Cac.NotifyVirtualLobby( "leave_lobby", "0" )
		Lobby.ClearLocalPlayLoadouts()
		LUI.MPLobbySplitscreen.OnBack( f8_arg0, f8_arg1, f7_local0 )
		if Engine.IsSurvivalMode() then
			MatchRules.SetData( "hordeData", "supportDropsOff", false )
		end
	end, "show_back_button" )
	if Engine.IsCoreMode() and not Engine.GetDvarBool( "virtualLobbyReady" ) then
		f7_local0:registerDvarHandler( "virtualLobbyReady", LUI.MPLobbyBase.OnVirtualLobbyReady )
		f7_local0:dispatchEventToRoot( {
			name = "show_back_button",
			immediate = false,
			dispatchChildren = true,
			hide = true
		} )
	end
	MatchRules.SetUsingMatchRulesData( 1 )
	Engine.Exec( MPConfig.default_dvars, Engine.GetFirstActiveController() )
	f7_local0:AddPlayerCards()
	Engine.SetLobbyPresence()
	SetupTheLobby( f7_local0, true )
	LobbyInitAAR( f7_local0, Engine.GetSplitScreen() and Lobby.AARTypes.Splitscreen or Lobby.AARTypes.Normal )
	if Engine.IsXbox360() and Engine.AnyContentDamaged and Engine.AnyContentDamaged() then
		LUI.FlowManager.RequestPopupMenu( self, "mp_damaged_content_popup", false, Engine.GetFirstActiveController() )
	end
	if Engine.SplitscreenPlayerCount() < 2 then
		Engine.ExecNow( "forcenosplitscreencontrol menu_gamesetup_splitscreen" )
	end
	return f7_local0
end

function MPLobbySplitScreenExit( f9_arg0 )
	Engine.Exec( "forcesplitscreencontrol menu_gamesetup_splitscreen_EXIT" )
end

LUI.MenuBuilder.registerType( "menu_gamesetup_splitscreen", LUI.MPLobbySplitscreen.new )
LUI.FlowManager.RegisterMenuStack( "menu_gamesetup_splitscreen", {
	"mp_main_menu",
	"menu_splitscreensignin"
} )
VLobby.InitMenuMode( "menu_gamesetup_splitscreen", VirtualLobbyModes.LUI_MODE_LOBBY, nil, MPLobbySplitScreenExit )
LockTable( _M )
