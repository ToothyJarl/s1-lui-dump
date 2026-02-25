local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function OnJoinGame( f1_arg0, f1_arg1 )
	if Engine.IsConsoleGame() then
		if Engine.OfflineProfileCanSave( f1_arg1.controller ) then
			if Engine.IsPS3() and not Engine.OfflineProfileIsSelected( f1_arg1.controller ) then
				LUI.FlowManager.RequestPopupMenu( f1_arg0, "no_profile_ps3_error_systemlink", true, f1_arg1.controller, false, {
					nextmenu = "menu_systemlink_join"
				} )
			else
				LUI.FlowManager.RequestAddMenu( f1_arg0, "menu_systemlink_join", true, f1_arg1.controller, false )
			end
		else
			LUI.FlowManager.RequestPopupMenu( f1_arg0, "savegame_error_systemlink", true, f1_arg1.controller, false, {
				nextmenu = "menu_systemlink_join"
			} )
		end
	end
end

function OnCreateGame( f2_arg0, f2_arg1 )
	local f2_local0 = Engine.OfflineProfileCanSave( f2_arg1.controller )
	if Lobby.UsingSystemLinkParty() then
		Engine.SetDvarBool( "xblive_privatematch", true )
		Engine.ExecNow( "xstartlocalprivateparty" )
		Engine.ExecNow( "xstartlobby" )
	end
	if f2_local0 then
		if Engine.IsPS3() and not Engine.OfflineProfileIsSelected( f2_arg1.controller ) then
			LUI.FlowManager.RequestPopupMenu( f2_arg0, "no_profile_ps3_error_systemlink", true, f2_arg1.controller, false, {
				nextmenu = "menu_gamesetup_systemlink"
			} )
		else
			LUI.FlowManager.RequestAddMenu( f2_arg0, "menu_gamesetup_systemlink", false, f2_arg1.controller, false, {} )
		end
	else
		LUI.FlowManager.RequestPopupMenu( f2_arg0, "savegame_error_systemlink", true, f2_arg1.controller, false, {
			nextmenu = "menu_gamesetup_systemlink"
		} )
	end
end

function OnBack( f3_arg0, f3_arg1 )
	if Engine.IsCoreMode() and not Engine.GetDvarBool( "virtualLobbyReady" ) then
		return 
	else
		clearMatchData()
		Engine.SetSystemLink( false )
		Engine.Exec( "forcesplitscreencontrol systemLinkExit" )
		LeaveLobby( f3_arg1.controller )
		LUI.FlowManager.RequestLeaveMenu( f3_arg0 )
		local f3_local0 = Engine.GetFirstActiveController()
		Engine.ExecNow( "xstopprivateparty", f3_local0 )
		Cac.NotifyVirtualLobby( "leave_lobby", Engine.GetXUIDByController( f3_local0 ) )
	end
end

function menu_systemlink( f4_arg0, f4_arg1 )
	local f4_local0 = LUI.MenuTemplate.new( f4_arg0, {
		menu_title = "@PLATFORM_SYSTEM_LINK_TITLE",
		menu_width = CoD.DesignGridHelper( 6, 1 )
	} )
	local f4_local1 = f4_arg1.exclusiveController
	if not f4_local1 then
		f4_local1 = Engine.GetFirstActiveController()
	end
	Cac.SetSelectedControllerIndex( f4_local1 )
	f4_local0:AddButton( "@MENU_JOIN_GAME", OnJoinGame )
	f4_local0:AddButton( "@MENU_CREATE_GAME", OnCreateGame )
	if Engine.IsCoreMode() then
		LUI.MPLobbyBase.AddCACButton( f4_local0, true )
	end
	f4_local0:AddBackButton( OnBack, "show_back_button" )
	if Engine.IsCoreMode() and not Engine.GetDvarBool( "virtualLobbyReady" ) then
		f4_local0:registerDvarHandler( "virtualLobbyReady", LUI.MPLobbyBase.OnVirtualLobbyReady )
		f4_local0:dispatchEventToRoot( {
			name = "show_back_button",
			immediate = false,
			dispatchChildren = true,
			hide = true
		} )
	end
	if Engine.IsSurvivalMode() and not Survival.IsMapUnlocked( Engine.GetDvarString( "ui_mapname" ) ) then
		Engine.SetDvarString( "ui_mapname", "mp_lab2" )
	end
	if Lobby.UsingSystemLinkParty() then
		Engine.SetDvarBool( "xblive_privatematch", true )
	else
		Engine.SetDvarBool( "xblive_privatematch", false )
	end
	Engine.Exec( "xstartlocalprivateparty" )
	SetupTheLobby( f4_local0 )
	return f4_local0
end

LUI.MenuBuilder.registerType( "menu_systemlink", menu_systemlink )
LUI.FlowManager.RegisterMenuStack( "menu_systemlink", {
	"mp_main_menu"
} )
VLobby.InitMenuMode( "menu_systemlink", VirtualLobbyModes.LUI_MODE_LOBBY, PersistentBackground.StackFunc( nil ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "menu_systemlink", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
