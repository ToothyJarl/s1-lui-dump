local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPNewItemsMenu = InheritFrom( LUI.MenuTemplate )
function goBack( f1_arg0 )
	if f1_arg0 and f1_arg0:IsRevealingItem() then
		return 
	elseif Engine.IsCurrentGen() then
		Engine.StopMenuVideo()
	end
	LUI.FlowManager.RequestLeaveMenuByName( "MPNewItemsMenu" )
end

LUI.MPNewItemsMenu.new = function ( f2_arg0, f2_arg1 )
	local f2_local0 = LUI.MenuTemplate.new( f2_arg0, {
		menu_title = "@LUA_MENU_NEW_ITEMS_INVENTORY",
		uppercase_title = true
	} )
	f2_local0:setClass( LUI.MPNewItemsMenu )
	
	local newItems = LUI.MPNewItemsList.new( f2_arg1.exclusiveController )
	f2_local0:addElement( newItems )
	f2_local0.newItems = newItems
	
	f2_local0:registerEventHandler( "supply_drop_open_canceled", function ( element, event )
		goBack( element.newItems )
	end )
	LUI.ButtonHelperText.AddHelperTextObject( f2_local0.help, LUI.ButtonHelperText.CommonEvents.addBackButton, function ( f4_arg0, f4_arg1 )
		goBack( newItems )
	end )
	return f2_local0
end

LUI.MPNewItemsMenu.enterMenu = function ()
	Cac.NotifyVirtualLobby( "classpreview", -1 )
	Cac.NotifyVirtualLobby( "cao", -1 )
end

LUI.MenuBuilder.registerType( "MPNewItemsMenu", LUI.MPNewItemsMenu.new )
VLobby.InitMenuMode( "MPNewItemsMenu", VirtualLobbyModes.LUI_MODE_OBSCURED, PersistentBackground.StackFunc( PersistentBackground.Variants.MPNewItemBackground, nil, LUI.MPNewItemsMenu.enterMenu ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "MPNewItemsMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.MPNewItemBackground, nil, LUI.MPNewItemsMenu.enterMenu ) )
LockTable( _M )
