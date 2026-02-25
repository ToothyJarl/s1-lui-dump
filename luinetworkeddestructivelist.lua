LUI.UIHorizontalNetworkedDestructiveList = {}
LUI.UIVerticalNetworkedDestructiveList = {}
LUI.UINetworkedDestructiveList = {}
require( "LUI.LUIElement" )
LUI.UIHorizontalNetworkedDestructiveList.build = function ( f1_arg0, f1_arg1 )
	return LUI.UIHorizontalNetworkedDestructiveList.new( nil, f1_arg1.horizontalAlignment )
end

LUI.UIHorizontalNetworkedDestructiveList.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self.id = "LUIHorizontalNetworkedDestructiveList"
	self.focusable = true
	self:setupUIHorizontalList()
	self.building = true
	self.directions = {}
	if controller == LUI.HorizontalAlignment.Right then
		self.directions.before = "right"
		self.directions.after = "left"
	else
		self.directions.before = "left"
		self.directions.after = "right"
	end
	self.directions.side = "up"
	self.directions.side2 = "down"
	self.directions.axis = "x"
	self.childrenFeeder = LUI.UINetworkedDestructiveList.childrenFeeder
	self.handleGamepadButton = LUI.UINetworkedDestructiveList.handleGamepadButton
	self.saveState = LUI.UINetworkedDestructiveList.saveState
	self:registerEventHandler( "gain_focus", LUI.UINetworkedDestructiveList.gainFocus )
	self:registerEventHandler( "lose_focus", LUI.UINetworkedPane.loseFocus )
	self:registerEventHandler( "hide", LUI.UINetworkedPane.hide )
	self:registerEventHandler( "unhide", LUI.UINetworkedPane.unhide )
	self:registerEventHandler( "update_navigation", LUI.UINetworkedDestructiveList.UpdateNavigation )
	return self
end

LUI.UIVerticalNetworkedDestructiveList.build = function ( f3_arg0, f3_arg1 )
	return LUI.UIVerticalNetworkedDestructiveList.new( nil, f3_arg1.verticalAlignment )
end

LUI.UIVerticalNetworkedDestructiveList.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self.id = "LUIVerticalNetworkedDestructiveList"
	self.focusable = true
	self:setupUIVerticalList()
	self.building = true
	self.directions = {}
	if controller == LUI.VerticalAlignment.Bottom then
		self.directions.before = "down"
		self.directions.after = "up"
	else
		self.directions.before = "up"
		self.directions.after = "down"
	end
	self.directions.side = "left"
	self.directions.side2 = "right"
	self.directions.axis = "y"
	self.childrenFeeder = LUI.UINetworkedDestructiveList.childrenFeeder
	self.handleGamepadButton = LUI.UINetworkedDestructiveList.handleGamepadButton
	self:registerEventHandler( "gain_focus", LUI.UINetworkedDestructiveList.gainFocus )
	self:registerEventHandler( "lose_focus", LUI.UINetworkedPane.loseFocus )
	self:registerEventHandler( "hide", LUI.UINetworkedPane.hide )
	self:registerEventHandler( "unhide", LUI.UINetworkedPane.unhide )
	self:registerEventHandler( "update_navigation", LUI.UINetworkedDestructiveList.UpdateNavigation )
	return self
end

LUI.UINetworkedDestructiveList.postbuild = function ( f5_arg0, f5_arg1, f5_arg2 )
	assert( f5_arg0.childrenFeeder == LUI.UINetworkedDestructiveList.childrenFeeder )
	assert( f5_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocusNoWrap )
	local f5_local0 = assert
	local f5_local1 = f5_arg0.properties.beforeFocusCount
	if f5_local1 then
		f5_local1 = f5_arg0.properties.beforeFocusCount > 0
	end
	f5_local0( f5_local1 )
	f5_local0 = assert
	f5_local1 = f5_arg0.properties.afterFocusCount
	if f5_local1 then
		f5_local1 = f5_arg0.properties.afterFocusCount > 0
	end
	f5_local0( f5_local1 )
	f5_local0 = f5_arg0:getFirstChild()
	f5_local0:processEvent( {
		name = "hide",
		duration = 0,
		dispatchChildren = false
	} )
	f5_local0 = f5_arg0:getLastChild()
	f5_local0:processEvent( {
		name = "hide",
		duration = 0,
		dispatchChildren = false
	} )
	LUI.UINetworkedPane.postbuild( f5_arg0, f5_arg1, f5_arg2 )
end

LUI.UINetworkedDestructiveList.childBuilder = function ( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = f6_arg0( f6_arg1, (f6_arg2 - 1) % f6_arg1:childCounter() + 1 )
	if not f6_local0.properties then
		f6_local0.properties = {}
	end
	f6_local0.properties._listIndex = f6_arg2
	f6_local0.id = f6_local0.id .. f6_arg2
	return f6_local0
end

LUI.UINetworkedDestructiveList.childrenFeeder = function ( f7_arg0, f7_arg1 )
	local f7_local0 = 1
	local f7_local1 = nil
	if f7_arg0.initialFocusIndexGenerator then
		f7_local1 = f7_arg0:initialFocusIndexGenerator()
	end
	if f7_local1 then
		f7_local0 = f7_local1
	else
		local f7_local2 = LUI.UIElement.getSavedStateFocusId( f7_arg1 )
		if f7_local2 then
			f7_local0 = f7_local2
		end
	end
	local f7_local2 = {}
	for f7_local3 = f7_local0 - f7_arg0.beforeFocusCount, f7_local0 + f7_arg0.afterFocusCount, 1 do
		local f7_local6 = LUI.UINetworkedDestructiveList.childBuilder( f7_arg0.childBuilder, f7_arg0, f7_local3 )
		local f7_local7 = false
		for f7_local8 = 3, #f7_local2, 1 do
			if f7_local2[f7_local8] and f7_local2[f7_local8].properties.lootName and f7_local2[f7_local8].properties.lootName == f7_local6.properties.lootName then
				f7_local7 = true
				break
			end
		end
		if f7_local7 == false then
			f7_local2[#f7_local2 + 1] = f7_local6
		end
	end
	return f7_local2
end

LUI.UINetworkedDestructiveList.scrollBack = function ( f8_arg0, f8_arg1, f8_arg2 )
	local f8_local0 = f8_arg0:getFirstChild()
	local f8_local1 = f8_arg2:getPreviousSibling()
	local f8_local2 = LUI.UINetworkedDestructiveList.childBuilder( f8_arg0.properties.childBuilder, f8_arg0.properties, f8_local0.properties._listIndex - 1 )
	local f8_local3 = LUI.MenuBuilder.buildItemsForceNew( f8_local2, f8_arg0.properties, f8_arg0, f8_local2.properties._listIndex, false )
	f8_local3:close()
	f8_local3:processEvent( {
		name = "hide",
		duration = 0,
		dispatchChildren = false
	} )
	f8_local3:addElementBefore( f8_local0 )
	LUI.UINetworkedDestructiveList.UpdateNavigation( f8_arg0 )
	if f8_arg1 and f8_arg1.oldFocus then
		LUI.UIElement.processNavigationEvent( f8_arg1.oldFocus, f8_arg1, f8_local1 )
	else
		LUI.UIElement.processNavigationEvent( f8_arg2, f8_arg1, f8_local1 )
	end
	f8_local0:processEvent( {
		name = "unhide",
		dispatchChildren = false
	} )
	local f8_local4 = f8_arg0:getLastChild()
	f8_local4:close()
	f8_local4 = f8_arg0:getLastChild()
	f8_local4:processEvent( {
		name = "hide",
		dispatchChildren = false
	} )
end

LUI.UINetworkedDestructiveList.scrollForward = function ( f9_arg0, f9_arg1, f9_arg2 )
	local f9_local0 = f9_arg0:getLastChild()
	local f9_local1 = f9_arg2:getNextSibling()
	local f9_local2 = LUI.UINetworkedDestructiveList.childBuilder( f9_arg0.properties.childBuilder, f9_arg0.properties, f9_local0.properties._listIndex + 1 )
	local f9_local3 = LUI.MenuBuilder.buildItemsForceNew( f9_local2, f9_arg0.properties, f9_arg0, f9_local2.properties._listIndex, false )
	f9_local3:close()
	f9_local3:processEvent( {
		name = "hide",
		duration = 0,
		dispatchChildren = false
	} )
	f9_local3:addElementAfter( f9_local0 )
	LUI.UINetworkedDestructiveList.UpdateNavigation( f9_arg0 )
	if f9_arg1 and f9_arg1.oldFocus then
		LUI.UIElement.processNavigationEvent( f9_arg1.oldFocus, f9_arg1, f9_local1 )
	else
		LUI.UIElement.processNavigationEvent( f9_arg2, f9_arg1, f9_local1 )
	end
	f9_local0:processEvent( {
		name = "unhide",
		dispatchChildren = false
	} )
	local f9_local4 = f9_arg0:getFirstChild()
	f9_local4:close()
	f9_local4 = f9_arg0:getFirstChild()
	f9_local4:processEvent( {
		name = "hide",
		dispatchChildren = false
	} )
end

LUI.UINetworkedDestructiveList.getFocusedChild = function ( f10_arg0 )
	local f10_local0 = f10_arg0:getLastFocusedChild()
	local f10_local1 = f10_arg0:getFirstChild()
	for f10_local2 = 1, f10_arg0.properties.beforeFocusCount, 1 do
		local f10_local5 = f10_local2
		f10_local1 = f10_local1:getNextSibling()
	end
	if f10_local0 then
		assert( f10_local0 == f10_local1, "You set focus to a child of a destructive list improperly!  Doing this causes the destructive list to function incorrectly!  Please have the destructive list handle assigning focus to its children." )
	end
	return f10_local1
end

LUI.UINetworkedDestructiveList.handleGamepadButton = function ( f11_arg0, f11_arg1 )
	local f11_local0 = false
	local f11_local1 = LUI.UINetworkedDestructiveList.getFocusedChild( f11_arg0 )
	if (f11_local1:isInFocus() or f11_arg1.handleEvenIfNotInFocus and f11_arg1.handleEvenIfNotInFocus > 0) and f11_arg1.down == true and (f11_arg1.button == f11_arg0.directions.before or f11_arg1.button == f11_arg0.directions.after) then
		if f11_arg0.properties:childCounter() == 1 then
			f11_local0 = true
		elseif f11_arg1.button == f11_arg0.directions.before then
			LUI.UINetworkedDestructiveList.scrollBack( f11_arg0, f11_arg1, f11_local1 )
			f11_local0 = true
		else
			LUI.UINetworkedDestructiveList.scrollForward( f11_arg0, f11_arg1, f11_local1 )
			f11_local0 = true
		end
	end
	if not f11_local0 then
		f11_local0 = LUI.UIElement.handleGamepadButton( f11_arg0, f11_arg1 )
	end
	return f11_local0
end

LUI.UINetworkedDestructiveList.UpdateNavigation = function ( f12_arg0 )
	local f12_local0, f12_local1 = nil
	local f12_local2 = f12_arg0:getFirstChild()
	while f12_local2 ~= nil do
		f12_local2:initNavTables()
		f12_local2.navigationByParent[f12_arg0.directions.side] = true
		f12_local2.navigationByParent[f12_arg0.directions.side2] = true
		f12_local2.navigationByParent[f12_arg0.directions.before] = true
		f12_local2.navigationByParent[f12_arg0.directions.after] = true
		f12_local2 = f12_local2:getNextSibling()
	end
end

LUI.UINetworkedDestructiveList.gainFocus = function ( f13_arg0, f13_arg1 )
	local f13_local0 = nil
	local f13_local1 = false
	local f13_local2 = 0
	f13_arg0:processEvent( {
		name = "visual_focused",
		dispatchChildren = false
	} )
	if not f13_arg0:isChainInFocus() then
		local f13_local3 = LUI.UINetworkedDestructiveList.getFocusedChild( f13_arg0 )
		return f13_local3:processEvent( f13_arg1 )
	else
		return true
	end
end

LUI.UINetworkedDestructiveList.saveState = function ( f14_arg0 )
	local f14_local0 = f14_arg0:getFirstChild()
	while f14_local0 do
		if f14_local0:saveState() then
			if not f14_local0:isIDNamed() then
				error( "LUI Error: Tried to save menu state, but focused element has no name: " .. f14_local0:getFullID() )
				return false
			else
				LUI.savedMenuStates[f14_arg0.id] = {
					id = f14_local0.properties._listIndex
				}
				return true
			end
		end
		f14_local0 = f14_local0:getNextSibling()
	end
	return false
end

