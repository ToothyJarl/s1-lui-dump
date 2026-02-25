LUI.UIHorizontalNetworkedFixedRendererList = {}
LUI.UIVerticalNetworkedFixedRendererList = {}
LUI.UINetworkedFixedRendererList = {}
LUI.UIHorizontalNetworkedFixedRendererList.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self.properties = controller or {}
	self.id = "LUIHorizontalNetworkedFixedRendererList"
	self.focusable = true
	self:setupUIHorizontalList()
	self.building = true
	self.properties.maxListChildrenCount = self.properties.listChildrenCount
	self.directions = {}
	if self.properties.horizontalAlignment == LUI.HorizontalAlignment.Right then
		self.directions.before = "right"
		self.directions.after = "left"
	else
		self.directions.before = "left"
		self.directions.after = "right"
	end
	self.directions.side = "up"
	self.directions.side2 = "down"
	self.directions.axis = "x"
	self.allowPagedScrolling = false
	self.childrenFeeder = LUI.UINetworkedFixedRendererList.childrenFeeder
	self.handleGamepadButton = LUI.UINetworkedFixedRendererList.handleGamepadButton
	self:registerEventHandler( "gain_focus", LUI.UINetworkedFixedRendererList.gainFocus )
	self:registerEventHandler( "lose_focus", LUI.UINetworkedPane.loseFocus )
	self:registerEventHandler( "hide", LUI.UINetworkedPane.hide )
	self:registerEventHandler( "unhide", LUI.UINetworkedPane.unhide )
	self:registerEventHandler( "update_navigation", LUI.UINetworkedFixedRendererList.UpdateNavigation )
	self:registerEventHandler( "data_provider_refresh", LUI.UINetworkedFixedRendererList.dataProviderRefresh )
	return self
end

LUI.UIHorizontalNetworkedFixedRendererList.build = function ( f2_arg0, f2_arg1 )
	return LUI.UIHorizontalNetworkedFixedRendererList.new( nil, f2_arg1 )
end

LUI.UIVerticalNetworkedFixedRendererList.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self.properties = controller or {}
	self.id = "LUIVerticalNetworkedFixedRendererList"
	self.focusable = true
	self:setupUIVerticalList()
	self.building = true
	self.properties.maxListChildrenCount = self.properties.listChildrenCount
	self.directions = {}
	if self.properties.verticalAlignment == LUI.VerticalAlignment.Bottom then
		self.directions.before = "down"
		self.directions.after = "up"
	else
		self.directions.before = "up"
		self.directions.after = "down"
	end
	self.directions.side = "left"
	self.directions.side2 = "right"
	self.directions.axis = "y"
	local f3_local1 = controller.allowPagedScrolling
	if f3_local1 then
		f3_local1 = controller.autoScroll == LUI.AutoScroll.AnchoredEdges
	end
	self.allowPagedScrolling = f3_local1
	self.childrenFeeder = LUI.UINetworkedFixedRendererList.childrenFeeder
	self.handleGamepadButton = LUI.UINetworkedFixedRendererList.handleGamepadButton
	self:registerEventHandler( "gain_focus", LUI.UINetworkedFixedRendererList.gainFocus )
	self:registerEventHandler( "lose_focus", LUI.UINetworkedPane.loseFocus )
	self:registerEventHandler( "hide", LUI.UINetworkedPane.hide )
	self:registerEventHandler( "unhide", LUI.UINetworkedPane.unhide )
	self:registerEventHandler( "update_navigation", LUI.UINetworkedFixedRendererList.UpdateNavigation )
	self:registerEventHandler( "data_provider_refresh", LUI.UINetworkedFixedRendererList.dataProviderRefresh )
	return self
end

LUI.UIVerticalNetworkedFixedRendererList.build = function ( f4_arg0, f4_arg1 )
	return LUI.UIVerticalNetworkedFixedRendererList.new( nil, f4_arg1 )
end

local f0_local0 = function ( f5_arg0, f5_arg1, f5_arg2 )
	f5_arg0.currentListDataIndex = f5_arg2
	f5_arg0.currentListData = f5_arg1[f5_arg2]
	if f5_arg0.currentListData == nil then
		f5_arg0:processEvent( {
			name = "hide_renderer"
		} )
		f5_arg0:makeNotFocusable()
	else
		f5_arg0:processEvent( {
			name = "unhide_renderer"
		} )
		f5_arg0:makeFocusable()
	end
end

LUI.UINetworkedFixedRendererList.postbuild = function ( f6_arg0, f6_arg1, f6_arg2 )
	assert( f6_arg0.childrenFeeder == LUI.UINetworkedFixedRendererList.childrenFeeder )
	local f6_local0 = assert
	local f6_local1
	if f6_arg0.properties.autoScroll ~= LUI.AutoScroll.FixedFocus and f6_arg0.properties.autoScroll ~= LUI.AutoScroll.AnchoredEdges then
		f6_local1 = false
	else
		f6_local1 = true
	end
	f6_local0( f6_local1, "UINetworkedFixedRendererList: currently only supports LUI.AutoScroll.FixedFocus and LUI.AutoScroll.AnchoredEdges." )
	assert( f6_arg0.properties.maxListChildrenCount > 0 )
	if not f6_arg2.childrenDataList or #f6_arg2.childrenDataList == 0 then
		f6_arg0:makeNotFocusable()
	end
	f6_local0 = f6_arg0:getFirstChild()
	while f6_local0 do
		f0_local0( f6_local0, f6_arg2.childrenDataList, f6_local0.properties._listIndex )
		f6_local0 = f6_local0:getNextSibling()
	end
	LUI.UINetworkedPane.postbuild( f6_arg0, f6_arg1, f6_arg2 )
end

LUI.UINetworkedFixedRendererList.childBuilder = function ( f7_arg0, f7_arg1, f7_arg2 )
	local f7_local0 = f7_arg0( f7_arg1, f7_arg2, f7_arg1.childrenDataList[f7_arg2] )
	if not f7_local0.properties then
		f7_local0.properties = {}
	end
	f7_local0.properties._listIndex = f7_arg2
	return f7_local0
end

LUI.UINetworkedFixedRendererList.childrenFeeder = function ( f8_arg0 )
	f8_arg0.childrenDataList = f8_arg0:dataProvider( nil ) or {}
	f8_arg0.listChildrenCount = math.min( f8_arg0.maxListChildrenCount, #f8_arg0.childrenDataList )
	local f8_local0 = {}
	for f8_local1 = 1, f8_arg0.maxListChildrenCount, 1 do
		f8_local0[#f8_local0 + 1] = LUI.UINetworkedFixedRendererList.childBuilder( f8_arg0.childBuilder, f8_arg0, f8_local1 )
	end
	return f8_local0
end

LUI.UINetworkedFixedRendererList.dataProviderRefresh = function ( f9_arg0, f9_arg1 )
	f9_arg0.properties.childrenDataList = f9_arg0.properties:dataProvider( f9_arg1 ) or {}
	f9_arg0.properties.listChildrenCount = math.min( f9_arg0.properties.maxListChildrenCount, #f9_arg0.properties.childrenDataList )
	local f9_local0 = 0
	local f9_local1 = 0
	if #f9_arg0.properties.childrenDataList > 0 then
		f9_arg0:makeFocusable()
		for f9_local2 = 1, #f9_arg0.properties.childrenDataList, 1 do
			if f9_arg0.properties.childrenDataList[f9_local2].listDefaultFocus then
				local f9_local5 = f9_arg0.properties.listChildrenCount
				local f9_local6 = -math.floor( f9_local5 / 2 )
				local f9_local7 = 1
				f9_local0 = LUI.clamp( f9_local2 + f9_local6, f9_local7, math.max( f9_local7, #f9_arg0.properties.childrenDataList - f9_local5 - 1 ) ) - 1
				f9_local1 = f9_local2
			end
		end
	else
		f9_arg0:makeNotFocusable()
	end
	local f9_local2 = f9_arg0:getFirstChild()
	while f9_local2 do
		local f9_local3 = f9_local0 + f9_local2.properties._listIndex
		f0_local0( f9_local2, f9_arg0.properties.childrenDataList, f9_local3 )
		if f9_local2.currentListData then
			f9_local2:processEvent( {
				name = "refresh_list_data"
			} )
		end
		if f9_local1 > 0 then
			if f9_local3 == f9_local1 then
				f9_local2:processEvent( {
					name = "gain_focus",
					controller = f9_arg1.controller,
					isRefresh = true
				} )
			else
				f9_local2:processEvent( {
					name = "lose_focus",
					controller = f9_arg1.controller
				} )
			end
		end
		f9_local2 = f9_local2:getNextSibling()
	end
	LUI.UINetworkedFixedRendererList.UpdateNavigation( f9_arg0 )
	f9_arg0:processEvent( {
		name = "virtualized_list_populated",
		ListData = f9_arg0.properties.childrenDataList,
		focusedRow = f9_local1 or 1
	} )
end

LUI.UINetworkedFixedRendererList.scroll = function ( f10_arg0, f10_arg1, f10_arg2 )
	local f10_local0 = nil
	local f10_local1 = f10_arg0:getFirstChild()
	local f10_local2 = f10_local1.currentListDataIndex + f10_arg2
	local f10_local3 = nil
	while f10_local1 and f10_local1.currentListData do
		f10_local0 = (f10_local2 + f10_local1.properties._listIndex - 1 - 1) % #f10_arg0.properties.childrenDataList + 1
		if f10_local1.currentListDataIndex ~= f10_local0 then
			f0_local0( f10_local1, f10_arg0.properties.childrenDataList, f10_local0 )
			f10_local1:processEvent( {
				name = "refresh_list_data"
			} )
			if f10_local1:isInFocus() then
				f10_local3 = f10_local1
				f10_local3:processEvent( {
					name = "lose_focus",
					controller = f10_arg1.controller
				} )
			end
		end
		f10_local1 = f10_local1:getNextSibling()
	end
	if f10_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocus then
		local f10_local4 = f10_arg0:getFirstChild()
		f10_local4:processEvent( {
			name = "gain_focus",
			controller = f10_arg1.controller,
			isRefresh = true
		} )
	elseif f10_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		local f10_local4 = nil
		if f10_local3 then
			f10_local4 = f10_local3
		else
			f10_local4 = f10_arg0.firstFocusableChild
			if f10_arg2 > 0 then
				f10_local4 = f10_arg0.lastFocusableChild
			end
		end
		f10_local4:processEvent( {
			name = "gain_focus",
			controller = f10_arg1.controller,
			isRefresh = true
		} )
	end
end

LUI.UINetworkedFixedRendererList.canScrollBack = function ( f11_arg0 )
	local f11_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f11_arg0 )
	if f11_local0 then
		local f11_local1 = #f11_arg0.properties.childrenDataList
		local f11_local2 = f11_local0.currentListDataIndex
		local f11_local3 = f11_arg0.properties.listChildrenCount
		if f11_local2 - f11_local0.properties._listIndex + 1 > 1 then
			return true
		end
	end
	return false
end

LUI.UINetworkedFixedRendererList.canScrollForward = function ( f12_arg0 )
	local f12_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f12_arg0 )
	if f12_local0 and f12_local0.currentListDataIndex - f12_local0.properties._listIndex + f12_arg0.properties.listChildrenCount < #f12_arg0.properties.childrenDataList then
		return true
	else
		return false
	end
end

LUI.UINetworkedFixedRendererList.scrollBack = function ( f13_arg0, f13_arg1 )
	local f13_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f13_arg0 )
	local f13_local1 = 0
	if f13_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocus then
		if f13_arg0.properties.listChildrenCount > 1 then
			local f13_local2 = -1
		end
		f13_local1 = f13_local2 or 0
	elseif f13_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		if not f13_local0 then
			return false
		end
		local f13_local3 = #f13_arg0.properties.childrenDataList
		local f13_local4 = f13_local0.currentListDataIndex
		local f13_local5 = f13_arg0.properties.listChildrenCount
		local f13_local6 = f13_local0.properties._listIndex
		if f13_local6 <= 1 + math.floor( f13_local5 / 4 + 0.5 ) and f13_local4 - f13_local6 + 1 > 1 then
			f13_local1 = -1
		end
		if f13_local6 == 1 and f13_local4 == 1 then
			f13_local1 = f13_local3 - f13_local5
			f13_local0:processEvent( {
				name = "lose_focus",
				controller = f13_arg1.controller
			} )
			if f13_local1 == 0 then
				f13_arg0.lastFocusableChild:processEvent( {
					name = "gain_focus",
					controller = f13_arg1.controller,
					isRefresh = true
				} )
				return true
			end
		end
	end
	if f13_local1 ~= 0 then
		LUI.UINetworkedFixedRendererList.scroll( f13_arg0, f13_arg1, f13_local1 )
		return true
	end
	return false
end

LUI.UINetworkedFixedRendererList.scrollForward = function ( f14_arg0, f14_arg1 )
	local f14_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f14_arg0 )
	local f14_local1 = 0
	if f14_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocus then
		if f14_arg0.properties.listChildrenCount > 1 then
			local f14_local2 = 1
		end
		f14_local1 = f14_local2 or 0
	elseif f14_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		if not f14_local0 then
			return false
		end
		local f14_local3 = #f14_arg0.properties.childrenDataList
		local f14_local4 = f14_local0.currentListDataIndex
		local f14_local5 = f14_arg0.properties.listChildrenCount
		local f14_local6 = f14_local0.properties._listIndex
		if f14_local5 - math.floor( f14_local5 / 4 + 0.5 ) <= f14_local6 and f14_local4 - f14_local6 + f14_local5 < f14_local3 then
			f14_local1 = 1
		end
		if f14_local6 == f14_local5 and f14_local4 == f14_local3 then
			f14_local1 = -(f14_local3 - f14_local5)
			f14_local0:processEvent( {
				name = "lose_focus",
				controller = f14_arg1.controller
			} )
			if f14_local1 == 0 then
				f14_arg0.firstFocusableChild:processEvent( {
					name = "gain_focus",
					controller = f14_arg1.controller,
					isRefresh = true
				} )
				return true
			end
		end
	end
	if f14_local1 ~= 0 then
		LUI.UINetworkedFixedRendererList.scroll( f14_arg0, f14_arg1, f14_local1 )
		return true
	end
	return false
end

LUI.UINetworkedFixedRendererList.scrollPageBack = function ( f15_arg0, f15_arg1 )
	local f15_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f15_arg0 )
	local f15_local1 = f15_arg0.properties.listChildrenCount
	if f15_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		if not f15_local0 then
			return false
		end
		local f15_local2 = #f15_arg0.properties.childrenDataList
		f15_local1 = LUI.clamp( f15_local0.currentListDataIndex - f15_local0.properties._listIndex, 0, f15_arg0.properties.listChildrenCount )
	end
	if f15_local1 > 0 then
		LUI.UINetworkedFixedRendererList.scroll( f15_arg0, f15_arg1, -f15_local1 )
	elseif f15_local1 == 0 then
		f15_local0:processEvent( {
			name = "lose_focus",
			controller = f15_arg1.controller
		} )
		f15_arg0.firstFocusableChild:processEvent( {
			name = "gain_focus",
			controller = f15_arg1.controller,
			isRefresh = true
		} )
	end
	return true
end

LUI.UINetworkedFixedRendererList.scrollPageForward = function ( f16_arg0, f16_arg1 )
	local f16_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f16_arg0 )
	local f16_local1 = f16_arg0.properties.listChildrenCount
	if f16_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		if not f16_local0 then
			return false
		end
		local f16_local2 = #f16_arg0.properties.childrenDataList
		local f16_local3 = f16_local0.currentListDataIndex
		local f16_local4 = f16_arg0.properties.listChildrenCount
		f16_local1 = LUI.clamp( f16_local2 - f16_local3 - f16_local4 - f16_local0.properties._listIndex, 0, f16_local4 )
	end
	if f16_local1 > 0 then
		LUI.UINetworkedFixedRendererList.scroll( f16_arg0, f16_arg1, f16_local1 )
	elseif f16_local1 == 0 then
		f16_local0:processEvent( {
			name = "lose_focus",
			controller = f16_arg1.controller
		} )
		f16_arg0.lastFocusableChild:processEvent( {
			name = "gain_focus",
			controller = f16_arg1.controller,
			isRefresh = true
		} )
	end
	return true
end

LUI.UINetworkedFixedRendererList.handleGamepadButton = function ( f17_arg0, f17_arg1 )
	local f17_local0 = false
	if f17_arg1.down and (f17_arg0:isChainInFocus() or f17_arg1.handleEvenIfNotInFocus and f17_arg1.handleEvenIfNotInFocus > 0) then
		if f17_arg1.button == f17_arg0.directions.before then
			f17_local0 = LUI.UINetworkedFixedRendererList.scrollBack( f17_arg0, f17_arg1 )
		elseif f17_arg1.button == f17_arg0.directions.after then
			f17_local0 = LUI.UINetworkedFixedRendererList.scrollForward( f17_arg0, f17_arg1 )
		elseif f17_arg0.allowPagedScrolling and f17_arg0.directions.axis == "y" then
			if f17_arg1.button == f17_arg0.directions.side then
				f17_local0 = LUI.UINetworkedFixedRendererList.scrollPageBack( f17_arg0, f17_arg1 )
			elseif f17_arg1.button == f17_arg0.directions.side2 then
				f17_local0 = LUI.UINetworkedFixedRendererList.scrollPageForward( f17_arg0, f17_arg1 )
			end
		end
	end
	if not f17_local0 then
		f17_local0 = LUI.UIElement.handleGamepadButton( f17_arg0, f17_arg1 )
	end
	return f17_local0
end

LUI.UINetworkedFixedRendererList.UpdateNavigation = function ( f18_arg0 )
	if f18_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocus then
		local f18_local0 = f18_arg0:getFirstChild()
		while f18_local0 ~= nil do
			f18_local0:initNavTables()
			f18_local0.navigationByParent[f18_arg0.directions.side] = true
			f18_local0.navigationByParent[f18_arg0.directions.side2] = true
			f18_local0.navigationByParent[f18_arg0.directions.before] = true
			f18_local0.navigationByParent[f18_arg0.directions.after] = true
			f18_local0 = f18_local0:getNextSibling()
		end
	elseif f18_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		f18_arg0.firstFocusableChild = nil
		f18_arg0.lastFocusableChild = nil
		local f18_local0, f18_local1 = nil
		local f18_local2 = f18_arg0:getFirstChild()
		while f18_local2 ~= nil do
			f18_local2:initNavTables()
			if f18_local2.currentListData and f18_local2:canFocus( FocusType.ListSelection ) then
				if f18_local0 == nil then
					f18_arg0.firstFocusableChild = f18_local2
				end
				if f18_local1 ~= nil then
					f18_local1.navigation[f18_arg0.directions.after] = f18_local2
					f18_local2.navigation[f18_arg0.directions.before] = f18_local1
				else
					f18_local2.navigation[f18_arg0.directions.before] = nil
				end
				if f18_local2.navigation ~= nil and f18_arg0.navigation ~= nil then
					f18_local2.navigation[f18_arg0.directions.side] = f18_arg0.navigation[f18_arg0.directions.side]
					f18_local2.navigation[f18_arg0.directions.side2] = f18_arg0.navigation[f18_arg0.directions.side2]
				end
				f18_local1 = f18_local2
				f18_arg0.lastFocusableChild = f18_local1
			end
		end
		if f18_local1 ~= nil then
			if f18_arg0.navigation ~= nil and f18_arg0.navigation[f18_arg0.directions.after] ~= nil and f18_arg0.navigation[f18_arg0.directions.after]:canFocus( FocusType.ListSelection ) == true then
				f18_local1.navigation[f18_arg0.directions.after] = f18_arg0.navigation[f18_arg0.directions.after]
				f18_arg0.navigation[f18_arg0.directions.after].navigation[f18_arg0.directions.before] = f18_local1
			elseif f18_local1 ~= f18_local0 and not f18_arg0.noWrap then
				f18_local1.navigation[f18_arg0.directions.after] = f18_local0
				f18_local1.navigation.wrapTarget = {
					down = f18_local0
				}
			else
				f18_local1.navigation[f18_arg0.directions.after] = nil
			end
			if f18_arg0.navigation ~= nil and f18_arg0.navigation[f18_arg0.directions.before] ~= nil and f18_arg0.navigation[f18_arg0.directions.before]:canFocus( FocusType.ListSelection ) == true then
				f18_local0.navigation[f18_arg0.directions.before] = f18_arg0.navigation[f18_arg0.directions.before]
				f18_arg0.navigation[f18_arg0.directions.before].navigation[f18_arg0.directions.after] = f18_local0
			elseif f18_local1 ~= f18_local0 and not f18_arg0.noWrap then
				f18_local0.navigation[f18_arg0.directions.before] = f18_local1
				f18_local0.navigation.wrapTarget = {
					up = f18_local1
				}
			else
				f18_local0.navigation[f18_arg0.directions.before] = nil
			end
		else
			
		end
		f18_local2.navigationByParent[f18_arg0.directions.side] = f18_local2.navigation[f18_arg0.directions.side] == nil
		f18_local2.navigationByParent[f18_arg0.directions.side2] = f18_local2.navigation[f18_arg0.directions.side2] == nil
		f18_local2 = f18_local2:getNextSibling()
	end
end

LUI.UINetworkedFixedRendererList.getFocusedChild = function ( f19_arg0 )
	local f19_local0 = nil
	if f19_arg0.properties.autoScroll == LUI.AutoScroll.FixedFocus then
		f19_local0 = f19_arg0:getFirstChild()
	elseif f19_arg0.properties.autoScroll == LUI.AutoScroll.AnchoredEdges then
		local f19_local1 = f19_arg0:getFirstChild()
		while f19_local1 do
			if f19_local1:isInFocus() then
				f19_local0 = f19_local1
				break
			end
			f19_local1 = f19_local1:getNextSibling()
		end
		if not f19_local0 then
			f19_local0 = f19_arg0.firstFocusableChild
		end
	end
	return f19_local0
end

LUI.UINetworkedFixedRendererList.gainFocus = function ( f20_arg0, f20_arg1 )
	if not f20_arg0:canFocus( f20_arg1.focusType ) then
		return false
	else
		f20_arg0:processEvent( {
			name = "visual_focused",
			duration = f20_arg1.duration,
			dispatchChildren = false
		} )
		if not f20_arg0:isChainInFocus() then
			local f20_local0 = LUI.UINetworkedFixedRendererList.getFocusedChild( f20_arg0 )
			if f20_local0 then
				return f20_local0:processEvent( f20_arg1 )
			else
				return true
			end
		else
			return true
		end
	end
end

