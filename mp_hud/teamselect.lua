local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function OnAllies( f1_arg0, f1_arg1 )
	Engine.NotifyServer( "team_select", 1 )
	local f1_local0 = Engine.GetDvarString( "g_gametype" )
end

function OnAxis( f2_arg0, f2_arg1 )
	Engine.NotifyServer( "team_select", 0 )
	local f2_local0 = Engine.GetDvarString( "g_gametype" )
end

function OnRandom( f3_arg0, f3_arg1 )
	Engine.NotifyServer( "team_select", 2 )
	local f3_local0 = Engine.GetDvarString( "g_gametype" )
end

function OnSpectate( f4_arg0, f4_arg1 )
	Engine.NotifyServer( "team_select", 3 )
	local f4_local0 = MBh.EmitEventToRoot( "toggle_pause_off" )
	f4_local0( f4_arg0 )
	LUI.FlowManager.RequestCloseAllMenus( f4_arg0 )
end

LUI.MenuBuilder.registerType( "team_select_main", function ( f5_arg0, f5_arg1 )
	local f5_local0 = LUI.inGameBase.new( f5_arg0, {
		menu_title = "@LUA_MENU_CHANGE_TEAM_CAPS"
	} )
	local f5_local1 = Game.GetPlayerTeam()
	local f5_local2 = nil
	local f5_local3 = {
		text_default_color = Colors.yellow
	}
	local f5_local4 = nil
	f5_local0:AddButton( "@LUA_MENU_AUTOASSIGN", OnRandom )
	if f5_local1 == Teams.allies then
		local f5_local5 = f5_local3
	end
	f5_local4 = f5_local5 or nil
	f5_local2 = f5_local0:AddButton( "@LUA_MENU_ALLIES", OnAllies, nil, nil, nil, f5_local4 )
	f5_local2.listDefaultFocus = f5_local4 ~= nil
	if f5_local1 == Teams.axis then
		local f5_local6 = f5_local3
	end
	f5_local4 = f5_local6 or nil
	f5_local2 = f5_local0:AddButton( "@LUA_MENU_AXIS", OnAxis, nil, nil, nil, f5_local4 )
	f5_local2.listDefaultFocus = f5_local4 ~= nil
	if GetPrivateMatchSpectateAllowedLevel() == 2 then
		if Game.GetOmnvar( "ui_spectator_selected" ) == 1 then
			local f5_local7 = f5_local3
		end
		f5_local4 = f5_local7 or nil
		f5_local2 = f5_local0:AddButton( "@LUA_MENU_SPECTATOR", OnSpectate, nil, nil, nil, f5_local4 )
		f5_local2.listDefaultFocus = f5_local4 ~= nil
	end
	local f5_local8 = Engine.GetDvarInt( "lui_priv_lobby_team" )
	if f5_local8 == Teams.allies or f5_local8 == Teams.axis then
		Engine.SetDvarInt( "lui_priv_lobby_team", Teams.free )
		if Engine.GetSystemLink() or Engine.GetDvarBool( "xblive_privatematch" ) then
			f5_local0:setAlpha( 0 )
			if f5_local8 == Teams.allies then
				OnAllies()
			else
				OnAxis()
			end
		end
	end
	return f5_local0
end )
LockTable( _M )
