LUI.UIHorizontalList = {}
LUI.UIHorizontalNavigator = {}
LUI.UIHorizontalNetworkedList = {}
LUI.UIHorizontalAlignGroup = {}
local f0_local0 = function ( f1_arg0, f1_arg1, f1_arg2 )
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = f1_arg1,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	} )
	self:setPriority( f1_arg2 )
	f1_arg0:addElement( self )
	return self
end

LUI.UIHorizontalList.build = function ( menu, controller )
	local self = LUI.UIHorizontalList.new( {} )
	LUI.UIHorizontalList.SetNoWrap( self, controller.noWrap )
	self.useMouseWheel = controller.useMouseWheel
	return self
end

LUI.UIHorizontalList.new = function ( f3_arg0 )
	local self = LUI.UIElement.new( f3_arg0 )
	self.id = "LUIHorizontalList"
	self:setupUIHorizontalList()
	self.addSpacer = f0_local0
	self.addElement = LUI.UIHorizontalList.AddElement
	self.removeElement = LUI.UIHorizontalList.RemoveElement
	self.updateNavigation = LUI.UIHorizontalList.UpdateNavigation
	self:registerEventHandler( "gain_focus", LUI.UIHorizontalList.gainFocus )
	self:registerEventHandler( "update_navigation", function ( element, event )
		element:updateNavigation()
	end )
	return self
end

LUI.UIHorizontalNavigator.build = function ( menu, controller )
	local self = LUI.UIHorizontalNavigator.new( {}, controller.noWrap )
	LUI.UIHorizontalList.SetNoWrap( self, controller.noWrap )
	return self
end

LUI.UIHorizontalNavigator.new = function ( f6_arg0 )
	local self = LUI.UIElement.new( f6_arg0 )
	self.id = "LUIHorizontalList"
	self.addSpacer = f0_local0
	self.addElement = LUI.UIHorizontalList.AddElement
	self.removeElement = LUI.UIHorizontalList.RemoveElement
	self.updateNavigation = LUI.UIHorizontalList.UpdateNavigation
	self:registerEventHandler( "gain_focus", LUI.UIHorizontalList.gainFocus )
	self:registerEventHandler( "update_navigation", function ( element, event )
		element:updateNavigation()
	end )
	return self
end

LUI.UIHorizontalList.SetNoWrap = function ( f8_arg0, f8_arg1 )
	f8_arg0.noWrap = f8_arg1
end

LUI.UIHorizontalNetworkedList.build = function ( f9_arg0, f9_arg1 )
	return LUI.UIHorizontalNetworkedList.new( nil, f9_arg1.horizontalAlignment, f9_arg1.autoScroll == LUI.AutoScroll.AnchoredEdges )
end

LUI.UIHorizontalNetworkedList.new = function ( f10_arg0, f10_arg1, f10_arg2 )
	local self = LUI.UIElement.new( f10_arg0 )
	self.id = "LUIHorizontalNetworkedList"
	self.focusable = true
	self:setupUIHorizontalList()
	self.building = true
	if f10_arg2 then
		self:setUseStencil( true )
	end
	self.directions = {}
	if f10_arg1 == LUI.HorizontalAlignment.Right then
		self.directions.before = "right"
		self.directions.after = "left"
	else
		self.directions.before = "left"
		self.directions.after = "right"
	end
	self.directions.side = "up"
	self.directions.side2 = "down"
	self.directions.axis = "x"
	self.addElement = LUI.UINetworkedPane.AddElement
	self.insertElement = LUI.UINetworkedPane.InsertElement
	self.removeElement = LUI.UINetworkedPane.RemoveElement
	self:registerEventHandler( "gain_focus", LUI.UINetworkedPane.gainFocus )
	self:registerEventHandler( "lose_focus", LUI.UINetworkedPane.loseFocus )
	self:registerEventHandler( "hide", LUI.UINetworkedPane.hide )
	self:registerEventHandler( "unhide", LUI.UINetworkedPane.unhide )
	self:registerEventHandler( "update_navigation", LUI.UINetworkedPane.UpdateNavigation )
	return self
end

LUI.UIHorizontalAlignGroup.build = function ( f11_arg0, f11_arg1 )
	return LUI.UIHorizontalAlignGroup.new( nil )
end

LUI.UIHorizontalAlignGroup.new = function ( f12_arg0 )
	local self = LUI.UIElement.new( f12_arg0 )
	self.id = "LUIHorizontalAlignGroup"
	self.focusable = true
	self:setupUIHorizontalList()
	self.building = true
	return self
end

LUI.UIHorizontalList.AddElement = function ( f13_arg0, f13_arg1 )
	LUI.UIElement.addElement( f13_arg0, f13_arg1 )
	f13_arg1:initNavTables()
	f13_arg0:setLayoutCached( false )
	f13_arg0:updateNavigation()
end

LUI.UIHorizontalList.RemoveElement = function ( f14_arg0, f14_arg1 )
	LUI.UIElement.removeElement( f14_arg0, f14_arg1 )
	f14_arg0:setLayoutCached( false )
	f14_arg0:updateNavigation()
end

LUI.UIHorizontalList.UpdateNavigation = function ( f15_arg0 )
	local f15_local0, f15_local1 = nil
	local f15_local2
	if Engine.IsConsoleGame() or f15_arg0.properties == nil or f15_arg0.properties.useMouseWheel ~= true then
		f15_local2 = false
	else
		f15_local2 = true
	end
	local f15_local3 = f15_arg0:getFirstChild()
	while f15_local3 ~= nil do
		if f15_local3:canFocus( FocusType.ListSelection ) then
			if f15_local0 == nil then
				f15_local0 = f15_local3
			end
			if f15_local1 ~= nil then
				f15_local1.navigation.right = f15_local3
				f15_local3.navigation.left = f15_local1
			else
				f15_local3.navigation.left = nil
			end
			if f15_local3.navigation ~= nil and f15_arg0.navigation ~= nil and not f15_local2 then
				f15_local3.navigation.down = f15_arg0.navigation.down
				f15_local3.navigation.up = f15_arg0.navigation.up
			end
			f15_local1 = f15_local3
		end
		f15_local3 = f15_local3:getNextSibling()
	end
	if f15_local1 ~= nil then
		if f15_arg0.navigation ~= nil and f15_arg0.navigation.right ~= nil and f15_arg0.navigation.right:canFocus( FocusType.ListSelection ) == true then
			f15_local1.navigation.right = f15_arg0.navigation.right
			f15_arg0.navigation.right.navigation.left = f15_local1
		elseif f15_local1 ~= f15_local0 and not f15_arg0.noWrap then
			f15_local1.navigation.right = f15_local0
		else
			f15_local1.navigation.right = nil
		end
		if f15_arg0.navigation ~= nil and f15_arg0.navigation.left ~= nil and f15_arg0.navigation.left:canFocus( FocusType.ListSelection ) == true then
			f15_local0.navigation.left = f15_arg0.navigation.left
			f15_arg0.navigation.left.navigation.right = f15_local0
		elseif f15_local1 ~= f15_local0 and not f15_arg0.noWrap then
			f15_local0.navigation.left = f15_local1
		else
			f15_local0.navigation.left = nil
		end
	end
	if f15_local2 then
		local f15_local4 = f15_arg0:getFirstChild()
		while f15_local4 ~= nil do
			f15_local4.navigation.up = f15_local4.navigation.left
			f15_local4.navigation.down = f15_local4.navigation.right
			f15_local4 = f15_local4:getNextSibling()
		end
	end
end

LUI.UIHorizontalList.gainFocus = function ( f16_arg0, f16_arg1 )
	local f16_local0, f16_local1 = f16_arg0:restoreState()
	if f16_local1 == 0 then
		local f16_local2, f16_local3 = nil
		local f16_local4 = f16_arg0:getFirstChild()
		while f16_local4 ~= nil do
			if f16_local4:canFocus( FocusType.ListSelection ) then
				if f16_local2 == nil then
					f16_local2 = f16_local4
				end
				if f16_local3 == nil and f16_local4.listDefaultFocus then
					f16_local3 = f16_local4
				end
			end
		end
		if f16_local3 ~= nil then
			f16_local3:processEvent( f16_arg1 )
		elseif f16_local2 ~= nil then
			f16_local2:processEvent( f16_arg1 )
		else
			
		end
		f16_local4 = f16_local4:getNextSibling()
	end
end

