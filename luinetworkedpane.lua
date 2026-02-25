LUI.UIHorizontalNetworkedPane = {}
LUI.UIVerticalNetworkedPane = {}
LUI.UINetworkedPane = {}
LUI.UIHorizontalNetworkedPane.build = function ( f1_arg0, f1_arg1 )
	return LUI.UIHorizontalNetworkedPane.new( nil, f1_arg1.horizontalAlignment, f1_arg1.autoScroll == LUI.AutoScroll.AnchoredEdges )
end

LUI.UIHorizontalNetworkedPane.new = function ( f2_arg0, f2_arg1, f2_arg2 )
	local self = LUI.UIElement.new( f2_arg0 )
	self.id = "LUIHorizontalNetworkedPane"
	self.focusable = true
	self.building = true
	if f2_arg2 then
		self:setUseStencil( true )
	end
	self.directions = {}
	if f2_arg1 == LUI.HorizontalAlignment.Right then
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

LUI.UIVerticalNetworkedPane.build = function ( f3_arg0, f3_arg1 )
	return LUI.UIVerticalNetworkedPane.new( nil, f3_arg1.verticalAlignment, f3_arg1.autoScroll == LUI.AutoScroll.AnchoredEdges )
end

LUI.UIVerticalNetworkedPane.new = function ( f4_arg0, f4_arg1, f4_arg2 )
	local self = LUI.UIElement.new( f4_arg0 )
	self.id = "LUIVerticalNetworkedPane"
	self.focusable = true
	self.building = true
	if f4_arg2 then
		self:setUseStencil( true )
	end
	self.directions = {}
	if f4_arg1 == LUI.VerticalAlignment.Bottom then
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

LUI.UINetworkedPane.postbuild = function ( f5_arg0, f5_arg1, f5_arg2 )
	f5_arg0.building = nil
end

local f0_local0 = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4 )
	local f6_local0 = nil
	if f6_arg2 then
		f6_local0 = {
			leftAnchor = false,
			rightAnchor = true,
			right = 0,
			width = 32,
			topAnchor = true,
			bottomAnchor = false,
			top = 0,
			bottom = 32,
			alpha = 1,
			zRot = 90
		}
	else
		f6_local0 = {
			leftAnchor = false,
			rightAnchor = true,
			right = 0,
			width = 32,
			topAnchor = false,
			bottomAnchor = true,
			top = -32,
			bottom = 0,
			alpha = 1,
			zRot = -90
		}
	end
	local self = LUI.UIButton.new( f6_local0 )
	self.id = f6_arg0
	self.m_requireFocusType = FocusType.MouseOver
	self:setInvisibleToList( true )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:animateToState( "hidden" )
	self:addEventHandler( "button_action", function ( f7_arg0, f7_arg1 )
		f7_arg0:dispatchEventToRoot( {
			name = f6_arg3,
			dispatchChildren = true
		} )
	end )
	self:addEventHandler( "list_scroll", f6_arg4 )
	local f6_local2 = LUI.UIImage.new()
	f6_local2.id = f6_arg0 .. "_image"
	f6_local2:registerAnimationState( "default", {
		material = RegisterMaterial( "widg_lobby_arrow" ),
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		color = Engine.IsAliensMode() and Colors.alien_frontend_hilite or Colors.frontend_hilite
	} )
	f6_local2:animateToState( "default" )
	self:addElement( f6_local2 )
	return self
end

LUI.UINetworkedPane.addVerticalArrows = function ( f8_arg0, f8_arg1 )
	f8_arg0:addElement( f0_local0( "scroll_list_up_arrow", scrollingList, true, "scroll_up", function ( f9_arg0, f9_arg1 )
		if f9_arg1.show_up_arrow then
			f9_arg0:animateToState( "default", 0 )
		else
			f9_arg0:animateToState( "hidden", 0 )
		end
	end ) )
	f8_arg0:addElement( f0_local0( "scroll_list_down_arrow", scrollingList, false, "scroll_down", function ( f10_arg0, f10_arg1 )
		if f10_arg1.show_down_arrow then
			f10_arg0:animateToState( "default", 0 )
		else
			f10_arg0:animateToState( "hidden", 0 )
		end
	end ) )
end

LUI.UINetworkedPane.AddElement = function ( f11_arg0, f11_arg1 )
	LUI.UIElement.addElement( f11_arg0, f11_arg1 )
	f11_arg0:setLayoutCached( false )
	if not f11_arg0.building then
		LUI.UINetworkedPane.UpdateNavigation( f11_arg0 )
	end
end

LUI.UINetworkedPane.InsertElement = function ( f12_arg0, f12_arg1, f12_arg2 )
	LUI.UIElement.insertElement( f12_arg0, f12_arg1, f12_arg2 )
	f12_arg0:setLayoutCached( false )
	if not f12_arg0.building then
		LUI.UINetworkedPane.UpdateNavigation( f12_arg0 )
	end
end

LUI.UINetworkedPane.RemoveElement = function ( f13_arg0, f13_arg1 )
	LUI.UIElement.removeElement( f13_arg0, f13_arg1 )
	f13_arg0:setLayoutCached( false )
	LUI.UINetworkedPane.UpdateNavigation( f13_arg0 )
end

LUI.UINetworkedPane.UpdateNavigation = function ( f14_arg0 )
	local f14_local0, f14_local1 = nil
	local f14_local2 = f14_arg0:getFirstChild()
	while f14_local2 ~= nil do
		f14_local2:initNavTables()
		if f14_local0 == nil then
			f14_local0 = f14_local2
		end
		if f14_local1 ~= nil then
			f14_local1.navigation[f14_arg0.directions.after] = f14_local2
			f14_local2.navigation[f14_arg0.directions.before] = f14_local1
		end
		f14_local2.navigationByParent[f14_arg0.directions.side] = true
		f14_local2.navigationByParent[f14_arg0.directions.side2] = true
		f14_local1 = f14_local2
		f14_local2 = f14_local2:getNextSibling()
	end
	if f14_local0 ~= nil then
		if f14_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocus then
			f14_local0.navigation[f14_arg0.directions.before] = f14_local1
			f14_local1.navigation[f14_arg0.directions.after] = f14_local0
		else
			f14_local0.navigationByParent[f14_arg0.directions.before] = true
			f14_local0.navigationPostParent[f14_arg0.directions.before] = f14_local1
			f14_local1.navigationByParent[f14_arg0.directions.after] = true
			f14_local1.navigationPostParent[f14_arg0.directions.after] = f14_local0
		end
	end
end

LUI.UINetworkedPane.gainFocus = function ( f15_arg0, f15_arg1 )
	local f15_local0 = nil
	local f15_local1 = false
	local f15_local2 = 0
	f15_arg0:processEvent( {
		name = "visual_focused",
		duration = f15_arg1.duration,
		dispatchChildren = false
	} )
	f15_arg0.focused = true
	if f15_arg1.button == nil then
		f15_local0, f15_local2 = f15_arg0:restoreState()
	end
	if f15_local2 == 0 and not f15_arg0:isChainInFocus() then
		local f15_local3 = nil
		if LUI.floatingFocus[f15_arg0.directions.axis] then
			local f15_local4 = {}
			f15_local4.left, f15_local4.up, f15_local4.right, f15_local4.down = LUI.floatingFocus[f15_arg0.directions.axis]:getRectInLUASpace()
			f15_local3 = (f15_local4[f15_arg0.directions.after] + f15_local4[f15_arg0.directions.before]) / 2
		end
		local f15_local4, f15_local5 = nil
		while f15_local1 == false do
			local f15_local6 = f15_arg0:getFirstChild()
			while f15_local6 ~= nil do
				if f15_local6.m_focusable and not f15_local6.temporary_unfocusable_flag then
					if f15_arg1.button == f15_arg0.directions.before then
						f15_local5 = f15_local6
					else
						if f15_arg1.button == f15_arg0.directions.side or f15_arg1.button == f15_arg0.directions.side2 then
						
						else
							f15_local5 = f15_local6
							break
						end
						local f15_local7, f15_local8, f15_local9, f15_local10 = f15_local6:getRectInLUASpace()
						local f15_local11, f15_local12 = nil
						if f15_arg0.directions.axis == "x" then
							f15_local11 = f15_local7
							f15_local12 = f15_local9
						else
							f15_local11 = f15_local8
							f15_local12 = f15_local10
						end
						if f15_local11 < f15_local3 and f15_local3 < f15_local12 then
							f15_local5 = f15_local6
							break
						end
						local f15_local13 = nil
						if f15_local11 < f15_local3 then
							f15_local13 = f15_local3 - f15_local12
						else
							f15_local13 = f15_local11 - f15_local3
						end
						if f15_local4 == nil or f15_local13 < f15_local4 then
							f15_local5 = f15_local6
							f15_local4 = f15_local13
						end
					end
				end
				f15_local6 = f15_local6:getNextSibling()
			end
			if f15_local5 ~= nil then
				f15_local1 = f15_local5:processEvent( f15_arg1 )
				if f15_local1 ~= false then
					local f15_local7 = f15_arg0:getFirstChild()
					while f15_local7 ~= nil do
						f15_local7.temporary_unfocusable_flag = nil
						f15_local7 = f15_local7:getNextSibling()
					end
					return f15_local1
				else
					f15_local5.temporary_unfocusable_flag = true
					f15_local5 = nil
					f15_local4 = nil
				end
			else
				return false
			end
		end
	else
		return true
	end
end

LUI.UINetworkedPane.loseFocus = function ( f16_arg0, f16_arg1 )
	f16_arg0:dispatchEventToChildren( f16_arg1 )
	f16_arg0.focused = nil
	f16_arg0:processEvent( {
		name = "visual_unfocused",
		duration = f16_arg1.duration,
		dispatchChildren = false
	} )
end

LUI.UINetworkedPane.hide = function ( f17_arg0, f17_arg1 )
	f17_arg0:processEvent( {
		name = "visual_hidden",
		duration = f17_arg1.duration,
		dispatchChildren = false
	} )
end

LUI.UINetworkedPane.unhide = function ( f18_arg0, f18_arg1 )
	if f18_arg0.focused then
		f18_arg0:processEvent( {
			name = "visual_focused",
			duration = f18_arg1.duration,
			dispatchChildren = false
		} )
	else
		f18_arg0:processEvent( {
			name = "visual_unfocused",
			duration = f18_arg1.duration,
			dispatchChildren = false
		} )
	end
end

