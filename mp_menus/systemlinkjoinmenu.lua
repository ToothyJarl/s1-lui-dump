local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
GameDataColumn = {
	Host = 0,
	Map = 1,
	Clients = 2,
	Game = 3
}
function OnJoinGame( f1_arg0, f1_arg1 )
	local f1_local0 = Lobby.JoinServer
	local f1_local1 = f1_arg1.controller
	if not f1_local1 then
		f1_local1 = Engine.GetFirstActiveController()
	end
	f1_local0( f1_local1, f1_arg0.index )
end

function UpdateGameList( f2_arg0, f2_arg1 )
	local f2_local0
	if f2_arg1 ~= nil then
		f2_local0 = f2_arg1.controller
		if not f2_local0 then
		
		else
			Lobby.UpdateServerDisplayList( f2_local0 )
			local f2_local1 = Lobby.GetServerCount( f2_local0 )
			if f2_local1 ~= f2_arg0.serverCount then
				f2_arg0.serverCount = f2_local1
				BuildList( f2_arg0, f2_local0 )
				f2_arg0.list:processEvent( {
					name = "gain_focus",
					immediate = true
				} )
			end
		end
	end
	f2_local0 = Engine.GetFirstActiveController()
end

function RefreshServers( f3_arg0, f3_arg1, f3_arg2 )
	local f3_local0
	if f3_arg1 ~= nil then
		f3_local0 = f3_arg1.controller
		if not f3_local0 then
		
		else
			f3_arg2.serverCount = 0
			if f3_arg2.list then
				Lobby.RefreshServerList( f3_local0 )
				f3_arg2.list:processEvent( {
					name = "lose_focus",
					immediate = true
				} )
				f3_arg2.list:clearSavedState()
				BuildList( f3_arg2, f3_local0 )
			end
		end
	end
	f3_local0 = Engine.GetFirstActiveController()
end

function MakeText( f4_arg0, f4_arg1, f4_arg2 )
	local f4_local0 = CoD.TextSettings.TitleFontSmall
	local f4_local1 = 6
	local f4_local2 = CoD.CreateState( f4_arg1, f4_local1, f4_arg1 + 200, f4_local1 + f4_local0.Height, CoD.AnchorTypes.TopLeft )
	f4_local2.font = f4_local0.Font
	f4_local2.alignment = LUI.Alignment.Left
	local self = LUI.UIText.new( f4_local2 )
	self:setText( f4_arg2 )
	f4_arg0:addElement( self )
end

function AddServerButton( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = {
		10,
		400,
		600,
		800
	}
	local f5_local1 = {
		"@MENU_HOST_NAME",
		"@MENU_MAP",
		"@MENU_NUMPLAYERS",
		"@MENU_TYPE1"
	}
	local f5_local2 = nil
	local f5_local3 = f5_arg0:AddButton( "", OnJoinGame )
	if f5_arg2 == nil then
		f5_local3:makeNotFocusable()
		f5_local2 = function ( f6_arg0 )
			return Engine.Localize( f5_local1[f6_arg0] )
		end
		
	else
		f5_local3:makeFocusable()
		f5_local3.index = f5_arg2
		f5_local2 = function ( f7_arg0 )
			return Lobby.GetServerData( f5_arg1, f5_arg2, f7_arg0 - 1 )
		end
		
	end
	for f5_local4 = 1, 4, 1 do
		MakeText( f5_local3, f5_local0[f5_local4], f5_local2( f5_local4 ) )
	end
	return f5_local3
end

function BuildList( f8_arg0, f8_arg1 )
	f8_arg0.list:closeChildren()
	AddServerButton( f8_arg0, f8_arg1 )
	for f8_local0 = 0, f8_arg0.serverCount - 1, 1 do
		AddServerButton( f8_arg0, f8_arg1, f8_local0 )
	end
end

function menu_systemlink_join( f9_arg0, f9_arg1 )
	local f9_local0 = LUI.MenuTemplate.new( f9_arg0, {
		menu_title = "@PLATFORM_SYSTEM_LINK_TITLE",
		menu_width = CoD.DesignGridHelper( 28 )
	} )
	Lobby.BuildServerList( Engine.GetFirstActiveController() )
	UpdateGameList( f9_local0 )
	f9_local0:registerEventHandler( "updateGameList", UpdateGameList )
	f9_local0:addElement( LUI.UITimer.new( 250, "updateGameList" ) )
	f9_local0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@MENU_SB_TOOLTIP_BTN_REFRESH" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f10_arg0, f10_arg1 )
		RefreshServers( f10_arg0, f10_arg1, f9_local0 )
	end )
	f9_local0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@MENU_JOIN_GAME1" ),
		side = "right",
		clickable = false,
		priority = -1000
	} )
	f9_local0:AddBackButton()
	return f9_local0
end

LUI.MenuBuilder.registerType( "menu_systemlink_join", menu_systemlink_join )
LUI.FlowManager.RegisterStackPushBehaviour( "menu_systemlink_join", PersistentBackground.StackFunc( nil ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "menu_systemlink_join", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
