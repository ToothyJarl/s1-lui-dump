LUI.UIVerticalList = {}
LUI.UIVerticalNavigator = {}
LUI.UIVerticalNetworkedList = {}
LUI.UIVerticalList.AddSpacer = function ( f1_arg0, f1_arg1, f1_arg2 )
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = f1_arg1
	} )
	self:setPriority( f1_arg2 )
	f1_arg0:addElement( self )
	return self
end

LUI.UIVerticalList.build = function ( menu, controller )
	local self = LUI.UIVerticalList.new( nil, controller.scrollByChildHeight, controller.disableOutsideChildren, controller.sendScrollEvents )
	LUI.UIVerticalList.SetNoWrap( self, controller.noWrap )
	if controller.useStencil then
		self:setUseStencil( true )
	end
	return self
end

LUI.UIVerticalList.new = function ( f3_arg0, f3_arg1, f3_arg2, f3_arg3 )
	local self = LUI.UIElement.new( f3_arg0 )
	self.id = "LUIVerticalList"
	self:setupUIVerticalList( f3_arg1, f3_arg2, f3_arg3 )
	self.addSpacer = LUI.UIVerticalList.AddSpacer
	self.addElement = LUI.UIVerticalList.AddElement
	self.insertElement = LUI.UIVerticalList.InsertElement
	self.removeElement = LUI.UIVerticalList.RemoveElement
	self.updateNavigation = LUI.UIVerticalList.UpdateNavigation
	self:registerEventHandler( "gain_focus", LUI.UIVerticalList.gainFocus )
	self:registerEventHandler( "update_navigation", function ( element, event )
		element:updateNavigation()
	end )
	return self
end

LUI.UIVerticalList.SetNoWrap = function ( f5_arg0, f5_arg1 )
	f5_arg0.noWrap = f5_arg1
end

LUI.UIVerticalNavigator.build = function ( f6_arg0, f6_arg1 )
	return LUI.UIVerticalNavigator.new()
end

LUI.UIVerticalNavigator.new = function ( f7_arg0 )
	local self = LUI.UIElement.new( f7_arg0 )
	self.id = "LUIVerticalNavigator"
	self.addSpacer = LUI.UIVerticalList.AddSpacer
	self.addElement = LUI.UIVerticalList.AddElement
	self.insertElement = LUI.UIVerticalList.InsertElement
	self.removeElement = LUI.UIVerticalList.RemoveElement
	self.updateNavigation = LUI.UIVerticalList.UpdateNavigation
	self:registerEventHandler( "gain_focus", LUI.UIVerticalList.gainFocus )
	self:registerEventHandler( "update_navigation", function ( element, event )
		element:updateNavigation()
	end )
	return self
end

LUI.UIVerticalNetworkedList.build = function ( menu, controller )
	local self = LUI.UIVerticalNetworkedList.new( nil, controller.verticalAlignment, controller.autoScroll == LUI.AutoScroll.AnchoredEdges )
	if controller.autoScroll == LUI.AutoScroll.AnchoredEdges then
		LUI.UINetworkedPane.addVerticalArrows( self, controller )
	end
	return self
end

LUI.UIVerticalNetworkedList.new = function ( f10_arg0, f10_arg1, f10_arg2 )
	local self = LUI.UIElement.new( f10_arg0 )
	self.id = "LUIVerticalNetworkedList"
	self.focusable = true
	self:setupUIVerticalList()
	self.building = true
	if f10_arg2 then
		self:setUseStencil( true )
	end
	self.directions = {}
	if f10_arg1 == LUI.VerticalAlignment.Bottom then
		self.directions.before = "down"
		self.directions.after = "up"
	else
		self.directions.before = "up"
		self.directions.after = "down"
	end
	self.directions.side = "left"
	self.directions.side2 = "right"
	self.directions.axis = "y"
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

LUI.UIVerticalList.AddElement = function ( f11_arg0, f11_arg1 )
	LUI.UIElement.addElement( f11_arg0, f11_arg1 )
	f11_arg1:initNavTables()
	f11_arg0:setLayoutCached( false )
	f11_arg0:updateNavigation()
end

LUI.UIVerticalList.InsertElement = function ( f12_arg0, f12_arg1, f12_arg2 )
	LUI.UIElement.insertElement( f12_arg0, f12_arg1, f12_arg2 )
	f12_arg1:initNavTables()
	f12_arg0:setLayoutCached( false )
	f12_arg0:updateNavigation()
end

LUI.UIVerticalList.RemoveElement = function ( f13_arg0, f13_arg1 )
	LUI.UIElement.removeElement( f13_arg0, f13_arg1 )
	f13_arg0:setLayoutCached( false )
	f13_arg0:updateNavigation()
end

LUI.UIVerticalList.UpdateNavigation = function ( f14_arg0 )
	local f14_local0, f14_local1 = nil
	local f14_local2 = f14_arg0:getFirstChild()
	while f14_local2 ~= nil do
		if f14_local2:canFocus( FocusType.ListSelection ) then
			if f14_local0 == nil then
				f14_local0 = f14_local2
			end
			if f14_local1 ~= nil then
				f14_local1.navigation.down = f14_local2
				f14_local2.navigation.up = f14_local1
			else
				f14_local2.navigation.up = nil
			end
			if f14_local2.navigation ~= nil and f14_arg0.navigation ~= nil then
				f14_local2.navigation.left = f14_arg0.navigation.left
				f14_local2.navigation.right = f14_arg0.navigation.right
			end
			f14_local1 = f14_local2
		end
		f14_local2 = f14_local2:getNextSibling()
	end
	if f14_local1 ~= nil then
		if f14_arg0.navigation ~= nil and f14_arg0.navigation.down ~= nil and f14_arg0.navigation.down:canFocus( FocusType.ListSelection ) == true then
			f14_local1.navigation.down = f14_arg0.navigation.down
			f14_arg0.navigation.down.navigation.up = f14_local1
		elseif f14_local1 ~= f14_local0 and not f14_arg0.noWrap then
			f14_local1.navigation.down = f14_local0
			f14_local1.navigation.wrapTarget = {
				down = f14_local0
			}
		else
			f14_local1.navigation.down = nil
		end
		if f14_arg0.navigation ~= nil and f14_arg0.navigation.up ~= nil and f14_arg0.navigation.up:canFocus( FocusType.ListSelection ) == true then
			f14_local0.navigation.up = f14_arg0.navigation.up
			f14_arg0.navigation.up.navigation.down = f14_local0
		elseif f14_local1 ~= f14_local0 and not f14_arg0.noWrap then
			f14_local0.navigation.up = f14_local1
			f14_local0.navigation.wrapTarget = {
				up = f14_local1
			}
		else
			f14_local0.navigation.up = nil
		end
	end
end

LUI.UIVerticalList.gainFocus = function ( f15_arg0, f15_arg1 )
	local f15_local0, f15_local1 = f15_arg0:restoreState( nil, nil, f15_arg1 )
	if f15_local1 == 0 then
		local f15_local2, f15_local3 = nil
		local f15_local4 = f15_arg0:getFirstChild()
		while f15_local4 ~= nil do
			if f15_local4:canFocus( FocusType.ListSelection ) then
				if f15_local2 == nil then
					f15_local2 = f15_local4
				end
				if f15_local3 == nil and f15_local4.listDefaultFocus then
					f15_local3 = f15_local4
				end
			end
		end
		if f15_local3 ~= nil then
			f15_local3:processEvent( f15_arg1 )
		elseif f15_local2 ~= nil then
			f15_local2:processEvent( f15_arg1 )
		else
			
		end
		f15_local4 = f15_local4:getNextSibling()
	end
end

LUI.UIVerticalList.getHeightOfChildren = function ( f16_arg0, f16_arg1 )
	local f16_local0 = f16_arg0:getRect()
	local f16_local1 = f16_arg1 or 0
	if f16_local0 then
		local f16_local2 = f16_arg0:getFirstChild()
		local f16_local3
		if f16_local2 then
			f16_local3 = -f16_local1
			if not f16_local3 then
				f16_local3 = 0
				while f16_local2 do
					local f16_local4 = nil
					if f16_local2.getText and f16_local2:getText() then
						local f16_local5 = nil
						f16_local5, f16_local4 = f16_local2:getElementTextDims()
					else
						f16_local4 = f16_local2:getHeight()
					end
					f16_local3 = f16_local3 + f16_local1 + f16_local4
					f16_local2 = f16_local2:getNextSibling()
				end
				return f16_local3
			end
		else
			f16_local3 = 0
			while f16_local2 do
				local f16_local4 = nil
				if f16_local2.getText and f16_local2:getText() then
					local f16_local5 = nil
					f16_local5, f16_local4 = f16_local2:getElementTextDims()
				else
					f16_local4 = f16_local2:getHeight()
				end
				f16_local3 = f16_local3 + f16_local1 + f16_local4
				f16_local2 = f16_local2:getNextSibling()
			end
			return f16_local3
		end
	else
		
	end
end

