local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
function OnStartGame( f1_arg0, f1_arg1 )
	Engine.NotifyServer( "class_select", 0 )
	local f1_local0 = MBh.EmitEventToRoot( "toggle_pause_off" )
	f1_local0( f1_arg0 )
	LUI.FlowManager.RequestCloseAllMenus( f1_arg0 )
end

function generic_match_start_main( f2_arg0, f2_arg1 )
	local f2_local0 = LUI.inGameBase.new( f2_arg0, {
		menu_title = Engine.Localize( "@LUA_MENU_PAUSE_CAPS" ),
		disableBack = true
	} )
	f2_local0:AddButton( Engine.Localize( "@LUA_MENU_ENTER_COMBAT" ), OnStartGame )
	return f2_local0
end

LUI.MenuBuilder.registerType( "generic_match_start_main", generic_match_start_main )
LockTable( _M )
