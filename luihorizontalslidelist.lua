LUI.UIHorizontalSlideList = {}
LUI.UIHorizontalSlideList.AnimTime = 150
LUI.UIHorizontalSlideList.build = function ( menu, controller )
	local self = LUI.UIHorizontalSlideList.new( {} )
	LUI.UIHorizontalSlideList.SetNoWrap( self, controller.noWrap )
	return self
end

LUI.UIHorizontalSlideList.new = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3 )
	local self = LUI.UIElement.new( f2_arg0 )
	self:disableTreeFocus()
	self:registerEventHandler( "gain_focus", function ( element, event )
		HorizSlideListInitSelected( element, true )
	end )
	self:registerEventHandler( "restore_focus", function ( element, event )
		HorizSlideListInitSelected( element, true )
	end )
	local f2_local1 = 0
	if f2_arg0.width then
		f2_local1 = f2_arg0.width
	elseif f2_arg0.right and f2_arg0.left then
		f2_local1 = f2_arg0.right - f2_arg0.left
	end
	self.listData = {
		visibleItems = f2_arg1,
		listWidth = f2_local1
	}
	local f2_local2 = {}
	for f2_local3 = 1, f2_arg1 + 1, 1 do
		local f2_local6 = f2_arg2( f2_local3 )
		LUI.UIElement.initNavTables( f2_local6.button )
		f2_local6.button.isOnScreen = true
		f2_local6.button:addEventHandler( "button_over", function ( f5_arg0, f5_arg1 )
			if f5_arg1.focusType == FocusType.MouseOver then
				return 
			else
				HorizSlideListTrySelectItem( self, f2_local6 )
			end
		end )
		self:addElement( f2_local6 )
		f2_local2[f2_local3] = f2_local6
	end
	self.listElems = f2_local2
	self.navArrows = LUI.NavArrows.new( function ( f6_arg0, f6_arg1 )
		HorizSlideListOnArrow( self, -1 )
	end, function ( f7_arg0, f7_arg1 )
		HorizSlideListOnArrow( self, 1 )
	end, f2_arg3 )
	self:addElement( self.navArrows )
	LUI.NavArrows.SetVisibility( self.navArrows, LUI.NavArrows.Left, 0 )
	LUI.NavArrows.SetVisibility( self.navArrows, LUI.NavArrows.Right, 0 )
	return self
end

function HorizSlideListTrySelectItem( f8_arg0, f8_arg1 )
	local f8_local0 = f8_arg1.listItemData
	if f8_local0 ~= nil then
		HorizSlideListSelectItem( f8_arg0, f8_local0.listDataIndex )
	end
end

function HorizSlideListUnselectPrev( f9_arg0, f9_arg1 )
	local f9_local0 = f9_arg0.listData
	local f9_local1 = f9_arg0.loopedElems
	local f9_local2 = f9_local0.focusedIdx
	local f9_local3 = false
	if f9_local2 > 0 and f9_local2 <= #f9_local1 then
		local f9_local4 = f9_local1[f9_local2]
		f9_local3 = f9_local4.button:isInFocus()
		f9_local4:processEvent( {
			name = "lose_focus",
			duration = f9_arg1
		} )
		f9_local4:processEvent( {
			name = "list_unselect",
			duration = f9_arg1
		} )
	end
	return f9_local3
end

function HorizSlideListSelectItem( f10_arg0, f10_arg1 )
	if f10_arg0.lock then
		return 
	end
	local f10_local0 = f10_arg0.listData
	if f10_local0.selectedIdx == f10_arg1 then
		return 
	end
	f10_local0.selectedIdx = f10_arg1
	local f10_local1 = f10_arg0.loopedElems
	local f10_local2 = LUI.UIHorizontalSlideList.AnimTime
	local f10_local3 = false
	local f10_local4 = false
	if f10_arg1 == f10_local0.focusedIdx then
		f10_local2 = 0
	else
		HorizSlideListUnselectPrev( f10_arg0, f10_local2 )
		if f10_local0.focusedIdx < f10_arg1 then
			f10_local3 = true
		else
			f10_local4 = true
		end
		f10_local0.focusedIdx = f10_arg1
	end
	f10_local1[f10_arg1]:processEvent( {
		name = "list_select",
		duration = f10_local2
	} )
	local f10_local5 = f10_local0.listWidth / 2
	local f10_local6 = f10_local0.listWidth
	local f10_local7 = math.floor( f10_local0.visibleItems / 2 )
	local f10_local8 = (f10_local6 - f10_local5) / f10_local7
	local f10_local9 = f10_local5
	local f10_local10 = f10_local5
	if f10_local7 > 1 then
		local f10_local11 = f10_local8 * 0.33
		f10_local9 = f10_local9 + f10_local11
		f10_local10 = f10_local10 - f10_local11
		f10_local8 = (f10_local6 - f10_local9) / f10_local7
	end
	local f10_local11 = f10_arg1 - f10_local7
	local f10_local12 = f10_local11
	if f10_local3 then
		f10_local11 = f10_local11 - 1
	end
	f10_local11 = math.max( f10_local11, 1 )
	local f10_local13 = math.min( f10_local11 + #f10_arg0.listElems - 1, #f10_local1 )
	local f10_local14 = f10_arg1 + f10_local7
	for f10_local15 = f10_local11, f10_local13, 1 do
		local f10_local18 = f10_local1[f10_local15]
		local f10_local19 = f10_local15 - f10_arg1
		local f10_local20 = nil
		if f10_local19 > 0 then
			f10_local20 = f10_local9
		elseif f10_local19 < 0 then
			f10_local20 = f10_local10
		else
			f10_local20 = f10_local5
		end
		f10_local20 = f10_local20 + f10_local8 * f10_local19
		local f10_local21 = 1
		local f10_local22 = 1
		if f10_local7 < math.abs( f10_local19 ) then
			f10_local21 = 0
		end
		local f10_local23
		if f10_local15 == f10_local14 then
			f10_local23 = f10_local3
		else
			f10_local23 = false
		end
		local f10_local24
		if f10_local15 == f10_local12 then
			f10_local24 = f10_local4
		else
			f10_local24 = false
		end
		if f10_local23 or f10_local24 then
			f10_local22 = 0
			local f10_local25 = f10_local20 + f10_local8
			if f10_local24 then
				f10_local25 = f10_local20 - f10_local8
			end
			f10_local18:registerAnimationState( "snap", {
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false,
				left = f10_local25,
				right = f10_local25,
				alpha = f10_local22
			} )
			f10_local18:animateToState( "snap", f10_local2 )
		end
		f10_local18:registerAnimationState( "move", {
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false,
			left = f10_local20,
			right = f10_local20,
			alpha = f10_local21
		} )
		f10_local18:animateToState( "move", f10_local2 )
		local f10_local25 = f10_local0.dataArray[f10_local15]
		local f10_local26 = f10_local22 > 0
		local f10_local27 = f10_local21 > 0
		if f10_local26 ~= f10_local27 then
			f10_local18:processEvent( {
				name = "vis_change",
				visible = f10_local27,
				duration = f10_local2
			} )
		end
		if f10_local18.button.isOnScreen ~= f10_local27 then
			f10_local18.button.isOnScreen = f10_local27
			f10_local18.button:processEvent( {
				name = "on_off_screen",
				itemData = f10_local25
			} )
		end
		if f10_local18.listItemData ~= f10_local25 then
			HorizSlideListSetItemData( f10_arg0, f10_local18, f10_local25 )
		end
		local f10_local28 = nil
		if f10_local15 > 1 then
			f10_local28 = f10_local1[f10_local15 - 1].button
		end
		local f10_local29 = nil
		if f10_local15 < #f10_local1 then
			f10_local29 = f10_local1[f10_local15 + 1].button
		end
		local f10_local30 = f10_local18.button.navigation
		f10_local30.left = f10_local28
		f10_local30.right = f10_local29
	end
	local f10_local15 = 0
	if f10_arg1 < #f10_local1 then
		f10_local15 = 1
	end
	local f10_local16 = 0
	if f10_arg1 > 1 then
		f10_local16 = 1
	end
	LUI.NavArrows.SetVisibility( f10_arg0.navArrows, LUI.NavArrows.Left, f10_local16 )
	LUI.NavArrows.SetVisibility( f10_arg0.navArrows, LUI.NavArrows.Right, f10_local15 )
	f10_arg0:dispatchEventToRoot( {
		name = "list_focus",
		itemData = f10_local0.dataArray[f10_arg1]
	} )
end

function HorizSlideListSetItemData( f11_arg0, f11_arg1, f11_arg2 )
	f11_arg1.listItemData = f11_arg2
	f11_arg0.listData.listItemUpdateFunc( f11_arg1, f11_arg2 )
end

function HorizSlideListSetData( f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4 )
	local f12_local0 = f12_arg0.listData
	f12_local0.listItemUpdateFunc = f12_arg2
	f12_local0.dataArray = f12_arg1
	f12_local0.selectedIdx = nil
	if f12_arg3 then
		f12_local0.focusedIdx = math.ceil( math.min( f12_local0.visibleItems, #f12_arg1 ) / 2 )
	elseif f12_arg4 ~= nil then
		f12_local0.focusedIdx = f12_arg4
	else
		f12_local0.focusedIdx = math.min( 1, #f12_arg1 )
	end
	local f12_local1 = f12_arg0.listElems
	local f12_local2 = 1
	f12_arg0.loopedElems = {}
	for f12_local3 = 1, #f12_arg1, 1 do
		f12_arg0.loopedElems[f12_local3] = f12_local1[f12_local2]
		f12_arg1[f12_local3].listDataIndex = f12_local3
		f12_local2 = f12_local2 + 1
		if #f12_local1 < f12_local2 then
			f12_local2 = 1
		end
	end
	for f12_local3 = 1, #f12_local1, 1 do
		HorizSlideListSetItemData( f12_arg0, f12_local1[f12_local3], nil )
	end
	local f12_local3 = f12_arg0.loopedElems[f12_local0.focusedIdx]
	if f12_local3 ~= nil then
		HorizSlideListSetItemData( f12_arg0, f12_local3, f12_arg1[f12_local0.focusedIdx] )
	end
end

function HorizSlideListUpdateData( f13_arg0, f13_arg1, f13_arg2, f13_arg3 )
	local f13_local0 = HorizSlideListUnselectPrev( f13_arg0, 0 )
	HorizSlideListSetData( f13_arg0, f13_arg1, f13_arg0.listData.listItemUpdateFunc, f13_arg2, f13_arg3 )
	HorizSlideListInitSelected( f13_arg0, f13_local0 )
end

function HorizSlideListInitSelected( f14_arg0, f14_arg1 )
	local f14_local0 = f14_arg0.loopedElems
	local f14_local1 = f14_arg0.listData.focusedIdx
	if f14_local1 == 0 or #f14_local0 < f14_local1 then
		return 
	end
	local f14_local2 = f14_local0[f14_local1]
	HorizSlideListTrySelectItem( f14_arg0, f14_local2 )
	if f14_arg1 then
		f14_local2:processEvent( {
			name = "gain_focus"
		} )
	end
end

function HorizSlideListOnArrow( f15_arg0, f15_arg1 )
	local f15_local0 = f15_arg0.listData.focusedIdx + f15_arg1
	if f15_local0 < 1 or #f15_arg0.loopedElems < f15_local0 then
		return 
	else
		f15_arg0.loopedElems[f15_local0]:processEvent( {
			name = "gain_focus"
		} )
	end
end

