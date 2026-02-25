local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
PushAndPopsTable = {}
function new()
	local f1_local0 = {}
	setmetatable( f1_local0, {
		__index = _M
	} )
	f1_local0.menuInfoStack = {}
	f1_local0.debug = true
	f1_local0.flowEvents = {}
	f1_local0.menuInfoData = {}
	setmetatable( f1_local0.menuInfoData, {
		__mode = "k"
	} )
	return f1_local0
end

function RegisterStackPushBehaviour( f2_arg0, f2_arg1 )
	PushAndPopsTable[f2_arg0] = PushAndPopsTable[f2_arg0] or {}
	PushAndPopsTable[f2_arg0].pushFunc = f2_arg1 or PushAndPopsTable[f2_arg0].pushFunc
end

function RegisterStackPushOverBehaviour( f3_arg0, f3_arg1 )
	PushAndPopsTable[f3_arg0] = PushAndPopsTable[f3_arg0] or {}
	PushAndPopsTable[f3_arg0].pushOverFunc = f3_arg1 or PushAndPopsTable[f3_arg0].pushOverFunc
end

function RegisterStackPopBehaviour( f4_arg0, f4_arg1 )
	PushAndPopsTable[f4_arg0] = PushAndPopsTable[f4_arg0] or {}
	PushAndPopsTable[f4_arg0].popFunc = f4_arg1 or PushAndPopsTable[f4_arg0].popFunc
end

function RegisterStackResumeBehaviour( f5_arg0, f5_arg1 )
	PushAndPopsTable[f5_arg0] = PushAndPopsTable[f5_arg0] or {}
	PushAndPopsTable[f5_arg0].resumeFunc = f5_arg1 or PushAndPopsTable[f5_arg0].resumeFunc
end

function RegisterMenuStack( f6_arg0, f6_arg1 )
	PushAndPopsTable[f6_arg0] = PushAndPopsTable[f6_arg0] or {}
	PushAndPopsTable[f6_arg0].stackMenuList = f6_arg1 or PushAndPopsTable[f6_arg0].stackMenuList
end

function tryAddMouseCursor( f7_arg0 )
	if Engine.UsesMouseCursor() and not f7_arg0:getChildById( "mouse_cursor" ) then
		f7_arg0:addElement( LUI.UIMouseCursor.new( {
			material = RegisterMaterial( "ui_cursor" )
		} ) )
	end
end

function GetMenuBuildProps( f8_arg0, f8_arg1 )
	local f8_local0 = {}
	if f8_arg0.menuInfoData[f8_arg1] and f8_arg0.menuInfoData[f8_arg1].buildData then
		f8_local0 = f8_arg0.menuInfoData[f8_arg1].buildData
	end
	f8_local0.exclusiveController = f8_arg1.exclusiveControllerIndex
	return f8_local0
end

function SetMenuBuildProps( f9_arg0, f9_arg1, f9_arg2 )
	f9_arg0.menuInfoData[f9_arg1] = f9_arg0.menuInfoData[f9_arg1] or {}
	f9_arg0.menuInfoData[f9_arg1].buildData = f9_arg2
end

function GetMenuScopedData( f10_arg0, f10_arg1 )
	if not f10_arg0.menuInfoData[f10_arg1] then
		f10_arg0.menuInfoData[f10_arg1] = {}
	end
	if not f10_arg0.menuInfoData[f10_arg1].scopedData then
		f10_arg0.menuInfoData[f10_arg1].scopedData = {}
	end
	return f10_arg0.menuInfoData[f10_arg1].scopedData
end

function GetMenuScopedDataFromElement( f11_arg0 )
	if f11_arg0._scoped then
		return f11_arg0._scoped
	else
		local f11_local0 = f11_arg0:getParent()
		if f11_local0 then
			return GetMenuScopedDataFromElement( f11_local0 )
		else
			DebugPrint( "WARNING: could not find scoped data for supplied menu element. This is expected if you've just hit LUI Reload, otherwise not so much." )
			return {}
		end
	end
end

function GetMenuScopedDataByMenuName( f12_arg0 )
	local f12_local0 = Engine.GetLuiRoot()
	f12_local0 = f12_local0.flowManager
	for f12_local1 = #f12_local0.menuInfoStack, 1, -1 do
		local f12_local4 = f12_local0.menuInfoStack[f12_local1]
		if f12_local4.name == f12_arg0 then
			return f12_local0:GetMenuScopedData( f12_local4 )
		end
	end
	if f12_arg0 then
		DebugPrint( "WARNING: could not find scoped data for menu named " .. f12_arg0 .. ". This is expected if you've just hit LUI Reload, otherwise not so much." )
	end
	return {}
end

function IsTopSignInMenu( f13_arg0 )
	local f13_local0 = false
	local f13_local1 = f13_arg0.flowManager
	if f13_local1.menuInfoStack then
		local f13_local2 = f13_local1.menuInfoStack[#f13_local1.menuInfoStack]
		if f13_local2 and f13_local2.menu and f13_local2.menu.isSignInMenu then
			f13_local0 = true
		end
	end
	return f13_local0
end

function PushMenuInfo( f14_arg0, f14_arg1, f14_arg2 )
	local f14_local0
	if #f14_arg0.menuInfoStack > 0 then
		f14_local0 = f14_arg0.menuInfoStack[#f14_arg0.menuInfoStack]
	else
		f14_local0 = false
	end
	if Engine.IsDevelopmentBuild then
		Engine.OnPushMenuInfoName( f14_arg1.name )
	end
	if f14_arg1.isModal or #f14_arg0.menuInfoStack == 0 then
		table.insert( f14_arg0.menuInfoStack, f14_arg1 )
	else
		local f14_local1 = #f14_arg0.menuInfoStack + 1
		while f14_local1 > 1 and f14_arg0.menuInfoStack[f14_local1 - 1].isModal do
			f14_local1 = f14_local1 - 1
		end
		if f14_arg2 then
			f14_local1 = math.max( 1, f14_local1 - 1 )
		end
		table.insert( f14_arg0.menuInfoStack, f14_local1, f14_arg1 )
	end
	if not f14_arg2 and PushAndPopsTable[f14_arg1.name] and PushAndPopsTable[f14_arg1.name].stackMenuList then
		local f14_local1 = Engine.GetLuiRoot()
		local f14_local2 = {
			stackData = {}
		}
		local f14_local3 = PushAndPopsTable[f14_arg1.name].stackMenuList
		if type( f14_local3 ) == "function" then
			f14_local3 = f14_local3()
		end
		if f14_local3 then
			for f14_local4 = 1, #f14_local3, 1 do
				f14_local2.stackData[f14_local4] = {
					name = f14_local3[f14_local4]
				}
			end
			f14_arg0:setStack( f14_local1, f14_local2 )
		end
	end
	if f14_local0 and PushAndPopsTable[f14_local0.name] and PushAndPopsTable[f14_local0.name].pushOverFunc then
		PushAndPopsTable[f14_local0.name].pushOverFunc( f14_arg1.name )
	end
	if PushAndPopsTable[f14_arg1.name] and PushAndPopsTable[f14_arg1.name].pushFunc then
		PushAndPopsTable[f14_arg1.name].pushFunc()
	end
	if #f14_arg0.menuInfoStack == 1 then
		local f14_local1 = Engine.GetLuiRoot()
		f14_local1:processEvent( {
			name = "non_empty_menu_stack"
		} )
	end
end

function PopMenuInfo( f15_arg0, f15_arg1 )
	local f15_local0 = nil
	local f15_local1 = #f15_arg0.menuInfoStack
	while f15_local1 >= 1 and (not (f15_arg1 or not f15_arg0.menuInfoStack[f15_local1].isModal) or f15_arg1 and f15_arg0.menuInfoStack[f15_local1] ~= f15_arg1) do
		f15_local1 = f15_local1 - 1
	end
	if f15_local1 >= 1 then
		f15_local0 = f15_arg0.menuInfoStack[f15_local1]
		if f15_local0 then
			if PushAndPopsTable[f15_local0.name] and PushAndPopsTable[f15_local0.name].popFunc then
				PushAndPopsTable[f15_local0.name].popFunc()
			end
			table.remove( f15_arg0.menuInfoStack, f15_local1 )
		end
	end
	if f15_local0 and #f15_arg0.menuInfoStack == 0 then
		local f15_local2 = Engine.GetLuiRoot()
		f15_local2:processEvent( {
			name = "empty_menu_stack"
		} )
	else
		local f15_local2 = f15_arg0.menuInfoStack[#f15_arg0.menuInfoStack]
		if f15_local2 then
			if Engine.IsDevelopmentBuild then
				Engine.OnPushMenuInfoName( f15_local2.name )
			end
			if PushAndPopsTable[f15_local2.name] and PushAndPopsTable[f15_local2.name].resumeFunc then
				PushAndPopsTable[f15_local2.name].resumeFunc()
			end
		end
	end
	return f15_local0
end

function GetTopMenuInfo( f16_arg0, f16_arg1 )
	local f16_local0 = nil
	local f16_local1 = #f16_arg0
	if not f16_arg1 then
	
	else
		if 1 <= f16_local1 then
			f16_local0 = f16_arg0[f16_local1]
		end
		return f16_local0
	end
	while 1 <= f16_local1 and f16_arg0[f16_local1].isModal do
		f16_local1 = f16_local1 - 1
	end
	if 1 <= f16_local1 then
		f16_local0 = f16_arg0[f16_local1]
	end
	return f16_local0
end

f0_local0 = function ( f17_arg0 )
	local f17_local0 = false
	local f17_local1 = f17_arg0[#f17_arg0]
	if f17_local1 and f17_local1.isModal then
		f17_local0 = true
	end
	return f17_local0
end

function IsTopMenuModal()
	local f18_local0 = Engine.GetLuiRoot()
	if not f18_local0 then
		return false
	else
		return f0_local0( f18_local0.flowManager.menuInfoStack )
	end
end

function IsElementAChildOf( f19_arg0, f19_arg1 )
	if not f19_arg0 or not f19_arg1 then
		return false
	end
	while f19_arg0 do
		if f19_arg0 == f19_arg1 then
			return true
		end
		f19_arg0 = f19_arg0:getParent()
	end
	return false
end

function CloseMenuInfo( f20_arg0, f20_arg1, f20_arg2 )
	if f20_arg1.menu then
		if not f20_arg2 then
			f20_arg1.menu:processEvent( {
				name = "lose_focus"
			} )
		end
		if not f20_arg2 or f20_arg1.menu.alwaysSendMenuClose then
			f20_arg1.menu:processEvent( {
				name = "menu_close",
				dispatchChildren = true,
				controller = f20_arg1.exclusiveControllerIndex
			} )
		end
		f20_arg1.menu:clearSavedState()
		f20_arg1.menu:closeTree()
		f20_arg1.menu:close()
		f20_arg1.menu = nil
	end
end

function RestoreMenuInfo( f21_arg0, f21_arg1, f21_arg2, f21_arg3, f21_arg4 )
	local f21_local0 = false
	if not f21_arg1.menu then
		LUI.ActiveScoped = f21_arg0:GetMenuScopedData( f21_arg1 )
		f21_arg1.menu = LUI.MenuBuilder.buildMenu( f21_arg1.name, f21_arg0:GetMenuBuildProps( f21_arg1 ) )
		tryAddMouseCursor( f21_arg2 )
		f21_arg0.menuRoot:addElement( f21_arg1.menu )
		local f21_local1 = {
			name = "menu_create",
			dispatchChildren = true,
			controller = f21_arg1.exclusiveControllerIndex
		}
		if f21_arg4 ~= nil then
			f21_local1.userData = f21_arg4.userData
		end
		f21_arg1.menu:processEvent( f21_local1 )
		LUI.ActiveScoped = nil
		f21_local0 = true
	end
	if GetTopMenuInfo( f21_arg0.menuInfoStack, true ) == f21_arg1 then
		if f21_arg3 then
			f21_arg1.menu:processEvent( {
				name = "popup_inactive",
				dispatchChildren = true
			} )
		end
		local f21_local1, f21_local2 = f21_arg1.menu:restoreState( nil, nil, f21_arg4 )
		if not f21_local1 or f21_local2 == 0 then
			DebugPrint( "LUI Warning: no saved state found for menu " .. f21_arg1.name )
			f21_arg1.menu:processEvent( {
				name = "gain_focus",
				controller = f21_arg4 and f21_arg4.controller
			} )
		end
	elseif f21_local0 then
		f21_arg1.menu:processEvent( {
			name = "popup_active",
			dispatchChildren = true
		} )
	end
	return f21_arg1.menu
end

function CloseAllModalMenus( f22_arg0 )
	for f22_local0 = #f22_arg0.menuInfoStack, 1, -1 do
		local f22_local3 = f22_arg0.menuInfoStack[f22_local0]
		if f22_local3.menu and f22_local3.isModal then
			f22_arg0:CloseMenuInfo( f22_local3 )
			f22_arg0:PopMenuInfo( f22_local3 )
		end
	end
end

function CloseVisibleInStack( f23_arg0, f23_arg1 )
	local f23_local0 = true
	for f23_local1 = #f23_arg0.menuInfoStack, 1, -1 do
		local f23_local4 = f23_arg0.menuInfoStack[f23_local1]
		if f23_local4.menu and not f23_local4.isModal then
			if f23_local0 then
				if f23_arg1 then
					f23_local4.menu:clearSavedState()
				else
					f23_local4.menu:saveState()
				end
				f23_local4.menu:processEvent( {
					name = "lose_focus"
				} )
			end
			f23_local4.menu:processEvent( {
				name = "menu_close",
				dispatchChildren = true,
				controller = f23_local4.exclusiveControllerIndex
			} )
			f23_local4.menu:close()
			f23_local4.menu = nil
			f23_local0 = false
		end
	end
end

f0_local1 = function ( f24_arg0, f24_arg1, f24_arg2 )
	local f24_local0 = {
		name = f24_arg0,
		menu = f24_arg1,
		isOldMenu = f24_arg2
	}
	setmetatable( f24_local0, {
		__mode = "v"
	} )
	return f24_local0
end

function printStack( f25_arg0 )
	DebugPrint( "Menu Stack:" )
	DebugPrint( "Top" )
	for f25_local0 = #f25_arg0.menuInfoStack, 1, -1 do
		local f25_local3 = f25_arg0.menuInfoStack[f25_local0]
		local f25_local4 = "Not Visible"
		local f25_local5 = ""
		if f25_local3.menu ~= nil then
			f25_local4 = "Visible"
		end
		if f25_local3.isOldMenuthen then
			f25_local5 = " Old Menu"
		end
		DebugPrint( f25_local0 .. ") " .. f25_local3.name .. " " .. f25_local4 .. f25_local5 )
	end
	DebugPrint( "Bottom" )
end

function setupRoot( f26_arg0, f26_arg1 )
	f26_arg0.menuRoot = f26_arg1
	f26_arg0.menuRoot = LUI.UIElement.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		left = 0,
		top = 0,
		right = 0,
		bottom = 0
	} )
	if not Engine.UsingSplitscreenUpscaling() then
		f26_arg0.menuRoot:setupLetterboxElement()
	end
	f26_arg0.menuRoot:setPriority( LUI.UIRoot.childPriorities.menuRoot )
	f26_arg1:addElement( f26_arg0.menuRoot )
	for f26_local3, f26_local4 in pairs( m_flowEvents ) do
		f26_arg1:registerEventHandler( f26_local3, f26_local4 )
	end
end

function RequestOldMenu( f27_arg0, f27_arg1, f27_arg2, f27_arg3 )
	local f27_local0 = {
		name = "openOldMenu",
		menu = f27_arg1,
		replaceTop = f27_arg2,
		controller = f27_arg3
	}
	local f27_local1 = Engine.GetLuiRoot()
	LUI.UIRoot.BlockButtonInput( f27_local1, true, "RequestOldMenu" )
	LUI.UIRoot.ProcessEvent( f27_local1, f27_local0 )
end

function RequestAddMenu( f28_arg0, f28_arg1, f28_arg2, f28_arg3, f28_arg4, f28_arg5 )
	local f28_local0 = {
		name = "addmenu",
		menu = f28_arg1,
		exclusiveController = f28_arg2,
		controller = f28_arg3,
		replaceTop = f28_arg4,
		data = f28_arg5
	}
	local f28_local1 = LUI.MenuBuilder.getPopupData( f28_arg1 )
	if f28_local1 then
		f28_local0.immediate = f28_local1.immediateProcessing
	end
	local f28_local2 = Engine.GetLuiRoot()
	LUI.UIRoot.BlockButtonInput( f28_local2, true, "RequestAddMenu" )
	LUI.UIRoot.ProcessEvent( f28_local2, f28_local0 )
end

function RequestPopupMenu( f29_arg0, f29_arg1, f29_arg2, f29_arg3, f29_arg4, f29_arg5 )
	local f29_local0 = {
		name = "popupmenu",
		menu = f29_arg1,
		exclusiveController = f29_arg2,
		controller = f29_arg3,
		replaceTop = f29_arg4,
		data = f29_arg5,
		immediate = true
	}
	local f29_local1 = Engine.GetLuiRoot()
	LUI.UIRoot.BlockButtonInput( f29_local1, true, "RequestPopupMenu " .. f29_arg1 )
	LUI.UIRoot.ProcessEvent( f29_local1, f29_local0 )
end

function RequestLeaveMenu( f30_arg0, f30_arg1, f30_arg2, f30_arg3 )
	local f30_local0 = {
		name = "leavemenu",
		element = f30_arg0,
		userData = f30_arg1,
		immediate = f30_arg2,
		controller = f30_arg3
	}
	local f30_local1 = Engine.GetLuiRoot()
	LUI.UIRoot.BlockButtonInput( f30_local1, true, "RequestLeaveMenu" )
	LUI.UIRoot.ProcessEvent( f30_local1, f30_local0 )
end

function RequestLeaveMenuByName( f31_arg0, f31_arg1, f31_arg2 )
	local f31_local0 = {
		name = "leavemenu",
		menu = f31_arg0,
		userData = f31_arg1,
		immediate = f31_arg2
	}
	LUI.UIRoot.BlockButtonInput( Engine.GetLuiRoot(), true, "RequestLeaveMenuByName" )
	local f31_local1 = Engine.GetLuiRoot()
	f31_local1:processEvent( f31_local0 )
end

function RequestRestoreMenu( f32_arg0, f32_arg1, f32_arg2, f32_arg3, f32_arg4, f32_arg5 )
	local f32_local0 = {
		name = "restoreMenu",
		menu = f32_arg1,
		immediate = true,
		replaceTop = f32_arg4,
		exclusiveController = f32_arg2,
		controller = f32_arg3,
		userData = f32_arg5
	}
	local f32_local1 = Engine.GetLuiRoot()
	LUI.UIRoot.BlockButtonInput( f32_local1, true, "RequestRestoreMenu" )
	LUI.UIRoot.ProcessEvent( f32_local1, f32_local0 )
end

function RequestLeaveTopMenuImmediately( f33_arg0, f33_arg1, f33_arg2, f33_arg3 )
	LUI.UIRoot.ProcessEvent( Engine.GetLuiRoot(), {
		name = "leavemenu",
		menu = f33_arg1,
		toOldMenu = f33_arg2,
		userData = f33_arg3,
		immediate = true
	} )
end

function RequestCloseAllMenus( f34_arg0, f34_arg1 )
	DebugPrint( "FlowManager: RequestCloseAllMenus" )
	LUI.UIRoot.ProcessEvent( Engine.GetLuiRoot(), {
		name = "closeallmenus",
		menu = f34_arg1
	} )
end

function RequestSetStack( f35_arg0, f35_arg1, f35_arg2 )
	if f35_arg2 == nil then
		f35_arg2 = true
	end
	LUI.UIRoot.ProcessEvent( Engine.GetLuiRoot(), {
		name = "setStack",
		stackData = f35_arg1,
		immediate = f35_arg2
	} )
end

function RequestAddMenuAndSetStack( f36_arg0, f36_arg1, f36_arg2, f36_arg3, f36_arg4, f36_arg5, f36_arg6 )
	local f36_local0 = {
		name = "addmenu_setstack",
		menu = f36_arg1,
		exclusiveController = f36_arg2,
		controller = f36_arg3,
		replaceTop = f36_arg4,
		data = f36_arg5,
		stackData = f36_arg6
	}
	local f36_local1 = Engine.GetLuiRoot()
	LUI.UIRoot.BlockButtonInput( f36_local1, true, "RequestAddMenuAndSetStack" )
	LUI.UIRoot.ProcessEvent( f36_local1, f36_local0 )
end

function openOldMenuHandler( f37_arg0, f37_arg1 )
	f37_arg0.flowManager:openOldMenu( f37_arg1, f37_arg0 )
	LUI.UIRoot.BlockButtonInput( f37_arg0, false, "openOldMenu" )
end

function openOldMenu( f38_arg0, f38_arg1, f38_arg2 )
	local f38_local0 = f38_arg1.menu
	f38_arg0:CloseAllModalMenus()
	local f38_local1 = GetTopMenuInfo( f38_arg0.menuInfoStack )
	local self = LUI.UIElement.new()
	local f38_local3 = f0_local1( f38_local0, self, true )
	f38_arg0:CloseVisibleInStack( f38_arg1.replaceTop )
	local f38_local4 = f38_arg2:getChildById( "mouse_cursor" )
	if f38_local4 then
		f38_local4:close()
	end
	f38_arg0.menuRoot:addElement( self )
	if f38_arg1.replaceTop then
		f38_arg0:PopMenuInfo()
	end
	f38_arg0:PushMenuInfo( f38_local3 )
	if f38_arg0.debug then
		f38_arg0:printStack()
	end
	Engine.SetLuiInUse( false )
	Engine.OpenOldMenu( f38_local0, f38_arg1.controller, f38_arg1.ignorePriority )
	return f38_local3.menu
end

function closeAllMenusHandler( f39_arg0, f39_arg1 )
	DebugPrint( "FlowManager: handling close all menus" )
	f39_arg0.flowManager:closeAllMenus( f39_arg0, f39_arg1 )
end

function closeAllMenus( f40_arg0, f40_arg1, f40_arg2 )
	Engine.SetLuiInUse( false )
	for f40_local0 = #f40_arg0.menuInfoStack, 1, -1 do
		local f40_local3 = f40_arg0.menuInfoStack[f40_local0]
		f40_arg0:CloseMenuInfo( f40_local3, true )
		f40_arg0:PopMenuInfo( f40_local3 )
	end
	local f40_local0 = f40_arg1:getChildById( "mouse_cursor" )
	if f40_local0 then
		f40_local0:close()
	end
	f40_arg0.menuInfoStack = {}
end

function IsInStack( f41_arg0, f41_arg1 )
	local f41_local0 = false
	for f41_local4, f41_local5 in ipairs( f41_arg0.menuInfoStack ) do
		if f41_local5.name == f41_arg1 and not f41_local5.isOldMenu then
			f41_local0 = true
			break
		end
	end
	return f41_local0
end

function IsInStackRoot( f42_arg0 )
	local f42_local0 = Engine.GetLuiRoot()
	assert( f42_local0 )
	return IsInStack( f42_local0.flowManager, f42_arg0 )
end

function AnyActiveMenusInStack( f43_arg0 )
	local f43_local0 = f43_arg0.flowManager
	if f43_local0.menuInfoStack then
		for f43_local4, f43_local5 in ipairs( f43_local0.menuInfoStack ) do
			if f43_local5.menu ~= nil then
				return true
			end
		end
	end
	return false
end

function IsMenuOpenAndVisible( f44_arg0, f44_arg1 )
	local f44_local0 = f44_arg0.flowManager
	if f44_local0.menuInfoStack then
		for f44_local4, f44_local5 in ipairs( f44_local0.menuInfoStack ) do
			if f44_local5.name == f44_arg1 and f44_local5.menu ~= nil then
				return f44_local5.menu
			end
		end
	end
	return false
end

function IsMenuInStack( f45_arg0, f45_arg1 )
	local f45_local0 = f45_arg0.flowManager
	if f45_local0.menuInfoStack then
		for f45_local4, f45_local5 in ipairs( f45_local0.menuInfoStack ) do
			if f45_local5.name == f45_arg1 then
				return true
			end
		end
	end
	return false
end

function IsMenuTopmost( f46_arg0, f46_arg1 )
	local f46_local0 = f46_arg0.flowManager
	if f46_local0.menuInfoStack then
		local f46_local1 = f46_local0.menuInfoStack[#f46_local0.menuInfoStack]
		if f46_local1 ~= nil and f46_local1.name == f46_arg1 then
			return true
		end
	end
	return false
end

function GetTopOpenAndVisibleMenuName()
	local f47_local0 = nil
	local f47_local1 = Engine.GetLuiRoot()
	if f47_local1 then
		local f47_local2 = f47_local1.flowManager
		if f47_local2.menuInfoStack then
			for f47_local6, f47_local7 in ipairs( f47_local2.menuInfoStack ) do
				if f47_local7.name and f47_local7.menu and not f47_local7.isModal then
					f47_local0 = f47_local7.name
				end
			end
		end
	end
	return f47_local0
end

function restoreMenuHandler( f48_arg0, f48_arg1 )
	f48_arg0.flowManager:restoreMenu( f48_arg1, f48_arg0 )
	LUI.UIRoot.BlockButtonInput( f48_arg0, false, "restoreMenu" )
end

function restoreMenu( f49_arg0, f49_arg1, f49_arg2 )
	local f49_local0 = f49_arg1.menu
	Engine.SetLuiInUse( true )
	if not IsInStack( f49_arg0, f49_local0 ) then
		return addMenu( f49_arg0, f49_arg1, f49_arg2 )
	end
	local f49_local1 = GetTopMenuInfo( f49_arg0.menuInfoStack, true )
	if f49_local1.name == f49_local0 then
		return f49_local1.menu
	end
	local f49_local2 = nil
	local f49_local3 = false
	for f49_local4 = #f49_arg0.menuInfoStack, 1, -1 do
		local f49_local7 = f49_arg0.menuInfoStack[f49_local4]
		if f49_local7.name ~= f49_local0 then
		
		else
			f49_local2 = f49_local7
			break
		end
		if f49_local7.isPopup then
			f49_local3 = true
		end
		f49_arg0:CloseMenuInfo( f49_local7 )
		f49_arg0:PopMenuInfo( f49_arg0.menuInfoStack[f49_local4] )
	end
	assert( f49_local2 )
	return f49_arg0:RestoreMenuInfo( f49_local2, f49_arg2, f49_local3 )
end

f0_local2 = function ( f50_arg0, f50_arg1, f50_arg2, f50_arg3 )
	local f50_local0 = f50_arg2.menu
	f50_local0:processEvent( {
		name = "update_navigation",
		dispatchChildren = true
	} )
	f50_local0:processEvent( {
		name = "menu_create",
		dispatchChildren = true,
		controller = f50_arg1
	} )
	if f50_arg2 == f50_arg0.menuInfoStack[#f50_arg0.menuInfoStack] then
		f50_local0:processEvent( {
			name = "gain_focus",
			controller = f50_arg1,
			focusType = FocusType.MenuFlow
		} )
	else
		assert( f0_local0( f50_arg0.menuInfoStack ), "Unexpected case: newly opened menu didn't end up on top of stack even though the top menu is not modal." )
		if not f50_arg2.isModal then
			f50_local0:processEvent( {
				name = "popup_active",
				dispatchChildren = true
			} )
		end
	end
end

local f0_local3 = function ( f51_arg0, f51_arg1, f51_arg2 )
	local f51_local0 = f51_arg0.menuInfoStack[#f51_arg0.menuInfoStack]
	if f51_local0 then
		assert( f51_local0 ~= f51_arg1 )
		local f51_local1 = f51_local0.isModal
		if f51_local1 then
			f51_local1 = not f51_arg1.isModal
		end
		if f51_local0.menu and not f51_local1 then
			f51_local0.menu:saveState()
			f51_local0.menu:processEvent( {
				name = "lose_focus",
				immediate = true
			} )
			f51_local0.menu:processEvent( {
				name = "popup_active",
				dispatchChildren = true,
				popup_name = f51_arg2
			} )
		else
			for f51_local2 = #f51_arg0.menuInfoStack, 1, -1 do
				if f51_arg0.menuInfoStack[f51_local2].menu and not f51_arg0.menuInfoStack[f51_local2].isPopup then
					f51_arg0.menuInfoStack[f51_local2].menu:processEvent( {
						name = "popup_active",
						dispatchChildren = true,
						popup_name = f51_arg2
					} )
					break
				end
			end
		end
	end
end

function addMenuHandler( f52_arg0, f52_arg1 )
	f52_arg0.flowManager:addMenu( f52_arg1, f52_arg0 )
	LUI.UIRoot.BlockButtonInput( f52_arg0, false, "addMenu" )
end

function addMenuAndSetStackHandler( f53_arg0, f53_arg1 )
	f53_arg0.flowManager:addMenu( f53_arg1, f53_arg0 )
	f53_arg0.flowManager:setStack( f53_arg0, f53_arg1 )
	LUI.UIRoot.BlockButtonInput( f53_arg0, false, "addMenu_setStack" )
end

function addMenu( f54_arg0, f54_arg1, f54_arg2 )
	local f54_local0 = f54_arg1.menu
	local f54_local1 = IsMenuOpenAndVisible( f54_arg2, f54_local0 )
	local f54_local2 = LUI.MenuBuilder.getPopupData( f54_local0 )
	if Engine.IsMultiplayer() and f54_arg1.exclusiveController and f54_arg1.controller and not Engine.HasActiveLocalClient( f54_arg1.controller ) then
		DebugPrint( "FlowManager addMenu unable to add: " .. f54_local0 .. " controller index is not active local client: " .. f54_arg1.controller )
		return 
	end
	Engine.SetLuiInUse( true )
	local f54_local3 = nil
	if f54_arg1.exclusiveController then
		DebugPrint( "Setting exclusiveControllerIndex to " .. tostring( f54_arg1.controller ) )
		f54_local3 = f54_arg1.controller
	end
	if f54_local1 then
		return 
	end
	local f54_local4 = Engine.GetBytesFree()
	if not f54_local2 then
		f54_arg0:CloseVisibleInStack( f54_arg1.replaceTop )
	end
	local f54_local5 = f0_local1( f54_local0 )
	f54_arg0:SetMenuBuildProps( f54_local5, f54_arg1.data )
	f54_local5.exclusiveControllerIndex = f54_local3
	if f54_local2 then
		f54_local5.isPopup = true
		f54_local5.isModal = true
		if f54_arg1.replaceTop == true then
			DebugPrint( "Replacing top with a modal dialog is not supported!" )
		end
	elseif f54_arg1.replaceTop then
		f54_arg0:PopMenuInfo()
	end
	local f54_local6 = f54_arg0:GetMenuScopedData( f54_local5 )
	local f54_local7 = f54_arg0:GetMenuBuildProps( f54_local5 )
	if f54_local3 then
		f54_local6.exclusiveControllerIndex = f54_local3
	end
	for f54_local11, f54_local12 in pairs( f54_local7 ) do
		f54_local6[f54_local11] = f54_local12
	end
	LUI.ActiveScoped = f54_local6
	if f54_local5.isPopup then
		f0_local3( f54_arg0, f54_local5, f54_local0 )
	end
	f54_arg0:PushMenuInfo( f54_local5 )
	f54_local8 = LUI.MenuBuilder.buildMenu( f54_local0, f54_local7 )
	assert( f54_local8, "Could not build " .. f54_local0 )
	if f54_local2 then
		f54_local8:setPriority( f54_local2.priority )
	end
	f54_local5.menu = f54_local8
	f54_arg0.menuRoot:addElement( f54_local8 )
	tryAddMouseCursor( f54_arg2 )
	f0_local2( f54_arg0, f54_local3, f54_local5, f54_local0 )
	if f54_arg0.debug then
		f54_arg0:printStack()
	end
	f54_local9 = Engine.GetBytesFree()
	if not Engine.BBPrint( "lua_menu_info", "menu_name %s memory_delta_bytes %d init_free_bytes %d post_free_bytes %d in_game %d completed_menu %d", f54_local0, f54_local9 - f54_local4, f54_local4, f54_local9, Engine.InFrontend(), true ) then
		DebugPrint( "Failed to write to blackbox" )
	end
	LUI.ActiveScoped = nil
	return f54_local5.menu
end

function popupMenuHandler( f55_arg0, f55_arg1 )
	assert( f55_arg1.menu )
	if not LUI.MenuBuilder.m_popups[f55_arg1.menu] then
		LUI.MenuBuilder.m_popups[f55_arg1.menu] = {
			priority = LUI.UIRoot.childPriorities.modal
		}
	end
	f55_arg0.flowManager:addMenu( f55_arg1, f55_arg0 )
	LUI.UIRoot.BlockButtonInput( f55_arg0, false, "popupMenu " .. f55_arg1.menu )
end

function leaveMenuHandler( f56_arg0, f56_arg1 )
	f56_arg0.flowManager:leaveMenu( f56_arg0, f56_arg1 )
	LUI.UIRoot.BlockButtonInput( f56_arg0, false, "leaveMenu" )
end

function leaveMenuByNameHandler( f57_arg0, f57_arg1 )
	RequestLeaveMenuByName( f57_arg1.menu )
	LUI.UIRoot.BlockButtonInput( f57_arg0, false, "leaveMenuByName" )
end

function leaveMenu( f58_arg0, f58_arg1, f58_arg2 )
	local f58_local0 = nil
	if f58_arg2.element then
		for f58_local1 = #f58_arg0.menuInfoStack, 1, -1 do
			local f58_local4 = f58_arg0.menuInfoStack[f58_local1]
			if f58_local4.menu and IsElementAChildOf( f58_arg2.element, f58_local4.menu ) then
				f58_local0 = f58_local4
				break
			end
		end
		if not f58_local0 then
			DebugPrint( "Warning: LeaveMenu was called with an element ref, but that element was not found, it is likely the menu was already closed." )
			return nil
		end
	end
	if not f58_local0 and f58_arg2.menu then
		for f58_local1 = #f58_arg0.menuInfoStack, 1, -1 do
			local f58_local4 = f58_arg0.menuInfoStack[f58_local1]
			if f58_local4.name == f58_arg2.menu then
				f58_local0 = f58_local4
				break
			end
		end
		if not f58_local0 then
			DebugPrint( "Warning: LeaveMenu was called with a menu name, but that menu was not found in the stack, it is likely the menu was already closed: " .. f58_arg2.menu )
			return nil
		end
	end
	if not f58_local0 and not f58_arg2.menu and not f58_arg2.element then
		f58_local0 = GetTopMenuInfo( f58_arg0.menuInfoStack, true )
	end
	if not f58_local0 then
		DebugPrint( "WARNING: LeaveMenu failed because the requested menu could not be found or the menu stack is empty." )
		return 
	elseif f58_local0.menu then
		f58_arg0:CloseMenuInfo( f58_local0 )
	end
	f58_arg0:PopMenuInfo( f58_local0 )
	if not f58_local0.isModal then
		Engine.PlaySound( CoD.SFX.SelectBack )
	end
	local f58_local1 = GetTopMenuInfo( f58_arg0.menuInfoStack, f58_local0.isModal )
	if Engine.InFrontend and Engine.InFrontend() then
		assert( f58_local1, "LUI Error: No menu to back out to, stack is empty" )
	end
	local f58_local2 = Engine.SetLuiInUse
	local f58_local3
	if f58_local1 ~= nil then
		f58_local3 = not f58_local1.isOldMenu
	else
		f58_local3 = false
	end
	f58_local2( f58_local3 )
	if f58_local1 then
		if f58_local1.isOldMenu then
			f58_local2 = f58_arg1:getChildById( "mouse_cursor" )
			if f58_local2 then
				f58_local2:close()
			end
		else
			return f58_arg0:RestoreMenuInfo( f58_local1, f58_arg1, f58_local0.isPopup, f58_arg2 )
		end
	end
	f58_local2 = f58_arg1:getChildById( "mouse_cursor" )
	if f58_local2 then
		f58_local2:close()
	end
	return nil
end

function setStackHandler( f59_arg0, f59_arg1 )
	f59_arg0.flowManager:setStack( f59_arg0, f59_arg1 )
end

function setStack( f60_arg0, f60_arg1, f60_arg2 )
	DebugPrint( "FlowManager: Rewriting menu stack " )
	local f60_local0 = GetTopMenuInfo( f60_arg0.menuInfoStack )
	if f60_arg0.debug then
		local f60_local1 = ""
		for f60_local6, f60_local7 in ipairs( f60_arg0.menuInfoStack ) do
			local f60_local8 = f60_local1
			local f60_local5
			if f60_local6 > 1 then
				f60_local5 = " > "
				if not f60_local5 then
				
				else
					f60_local1 = f60_local8 .. f60_local5 .. f60_local7.name
				end
			end
			f60_local5 = ""
		end
		DebugPrint( "    Current stack: " .. f60_local1 )
		f60_local2 = ""
		for f60_local7, f60_local8 in ipairs( f60_arg2.stackData ) do
			local f60_local5 = f60_local2
			local f60_local9
			if f60_local7 > 1 then
				f60_local9 = " > "
				if not f60_local9 then
				
				else
					f60_local2 = f60_local5 .. f60_local9 .. f60_local8.name
				end
			end
			f60_local9 = ""
		end
		DebugPrint( "    Requesting: " .. f60_local2 .. " > " .. f60_local0.name )
	end
	local f60_local1 = 0
	for f60_local6, f60_local7 in ipairs( f60_arg0.menuInfoStack ) do
		if not (not f60_arg2.stackData[f60_local6] or f60_arg2.stackData[f60_local6].name ~= f60_local7.name) or f60_local6 == #f60_arg2.stackData + 1 and f60_local0.name == f60_local7.name then
			f60_local1 = f60_local6
		end
	end
	for f60_local2 = #f60_arg0.menuInfoStack - 1, f60_local1 + 1, -1 do
		if not f60_arg0.menuInfoStack[f60_local2 + 1] or not f60_arg0.menuInfoStack[f60_local2 + 1].isModal then
			f60_arg0:CloseMenuInfo( f60_arg0.menuInfoStack[f60_local2] )
			f60_arg0:PopMenuInfo( f60_arg0.menuInfoStack[f60_local2] )
		end
	end
	for f60_local2 = f60_local1 + 1, #f60_arg2.stackData, 1 do
		f60_local7 = f0_local1( f60_arg2.stackData[f60_local2].name )
		f60_arg0:SetMenuBuildProps( f60_local7, f60_arg2.stackData[f60_local2].data )
		f60_arg0:PushMenuInfo( f60_local7, true )
	end
end

function CheckRestoreFocus( f61_arg0 )
	if f61_arg0.menuInfoStack[#f61_arg0.menuInfoStack] and f61_arg0.menuInfoStack[#f61_arg0.menuInfoStack].menu and not f61_arg0.menuInfoStack[#f61_arg0.menuInfoStack].menu:getFirstInFocus() then
		DebugPrint( "FLowManager: No child in focus, trying to restore focus.  This should probably only happen when using a mouse" )
		f61_arg0.menuInfoStack[#f61_arg0.menuInfoStack].menu:processEvent( {
			name = "gain_focus"
		} )
	end
end

function SaveMenuStack( f62_arg0 )
	local f62_local0 = f62_arg0.flowManager
	local f62_local1 = {}
	if f62_local0.menuInfoStack then
		for f62_local8, f62_local9 in ipairs( f62_local0.menuInfoStack ) do
			local f62_local10 = {}
			for f62_local5, f62_local6 in pairs( f62_local9 ) do
				if f62_local5 == "menu" then
					if f62_local6 then
						f62_local10.menu = true
					else
						f62_local10.menu = false
						goto basicblock_9:
					end
				end
				f62_local10[f62_local5] = f62_local6
			end
			if f62_local0.menuInfoData[f62_local9] and f62_local0.menuInfoData[f62_local9].scopedData then
				DebugPrint( "WARNING: Menu scoped data lost during the debug luiReload process, UI may act inconsistent" )
			end
			f62_local1[#f62_local1 + 1] = f62_local10
		end
	end
	return serialize.persist( {}, f62_local1 )
end

function RestoreMenuStack( f63_arg0, f63_arg1 )
	if f63_arg1 then
		local f63_local0 = f63_arg0.flowManager
		for f63_local7, f63_local8 in ipairs( serialize.unpersist( {}, f63_arg1 ) ) do
			local f63_local9 = f0_local1()
			for f63_local4, f63_local5 in pairs( f63_local8 ) do
				if f63_local4 ~= "menu" then
					f63_local9[f63_local4] = f63_local5
				end
			end
			f63_local0:PushMenuInfo( f63_local9, false )
			if f63_local8.menu then
				if not f63_local8.isOldMenu then
					LUI.ActiveScoped = f63_local0:GetMenuScopedData( f63_local9 )
					f63_local9.menu = LUI.MenuBuilder.buildMenu( f63_local8.name, f63_local0:GetMenuBuildProps( f63_local9 ) )
					f63_local0.menuRoot:addElement( f63_local9.menu )
					f63_local9.menu:processEvent( {
						name = "update_navigation",
						dispatchChildren = true
					} )
					f63_local9.menu:processEvent( {
						name = "menu_create",
						dispatchChildren = true,
						stackRestore = true,
						controller = f63_local9.exclusiveControllerIndex
					} )
					LUI.ActiveScoped = nil
				else
					Engine.SetLuiInUse( false )
					Engine.OpenOldMenu( f63_local8.name )
				end
			end
		end
		f63_local1 = f63_local0.menuInfoStack[#f63_local0.menuInfoStack]
		if f63_local1 and f63_local1.menu then
			Engine.SetLuiInUse( true )
			f63_local1.menu:processEvent( {
				name = "gain_focus"
			} )
			tryAddMouseCursor( f63_arg0 )
		end
	end
end

m_flowEvents = {
	addmenu = addMenuHandler,
	addmenu_setstack = addMenuAndSetStackHandler,
	openOldMenu = openOldMenuHandler,
	popupmenu = popupMenuHandler,
	leavemenu = leaveMenuHandler,
	leavemenubyname = leaveMenuByNameHandler,
	restoreMenu = restoreMenuHandler,
	closeallmenus = closeAllMenusHandler,
	setStack = setStackHandler
}
LockTable( _M )
