ListPaging = {}
local f0_local0 = {
	AnimTime = 150
}
local f0_local1 = function ( f1_arg0 )
	f1_arg0.pagingData = {
		TopRow = 0,
		PageRows = 0,
		PageCols = 0,
		TotalRows = 0,
		OrigListTop = 0,
		Stride = 0,
		TotalItems = 0,
		TotalFocusableItems = 0,
		UseVisualFocused = false,
		IsVirtualized = false
	}
end

local f0_local2 = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3 )
	f2_arg0:dispatchEventToRoot( {
		name = LUI.UIScrollIndicator.UpdateEvent,
		currentFocusIndex = getCurrentFocusableIndex( f2_arg0, f2_arg1, f2_arg2, f2_arg3 ),
		totalItemCount = f2_arg0.pagingData.UseVisualFocused and f2_arg0.pagingData.TotalItems or f2_arg0.pagingData.TotalFocusableItems,
		canScrollUp = f2_arg0.pagingData.TopRow > 1,
		canScrollDown = math.min( f2_arg0.pagingData.TotalItems, (f2_arg0.pagingData.TopRow + f2_arg0.pagingData.PageRows - 1) * f2_arg0.pagingData.PageCols ) < f2_arg0.pagingData.TotalItems
	} )
	if f2_arg0.listPagerScrollBar then
		f2_arg0.listPagerScrollBar:manualUpdate( f2_arg0.pagingData.TopRow - 1, f2_arg0.pagingData.PageRows, f2_arg0.pagingData.TotalRows, f2_arg0.pagingData.Stride )
	end
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = nil
	if f3_arg0.pagingItemData then
		f3_local0 = f3_arg0.pagingItemData
	elseif f3_arg0.currentListData then
		f3_local0 = f3_arg0.currentListData.pagingItemData
	end
	if f3_local0 then
		local f3_local1 = f3_local0.listRoot
		if f3_arg1.focusType ~= FocusType.MouseOver then
			local f3_local2 = math.max( 1, math.min( f3_local0.pagerRow - math.floor( (f3_local1.pagingData.PageRows - 1) / 2 ), math.min( f3_local1.pagingData.TotalItems, f3_local1.pagingData.TotalRows ) - f3_local1.pagingData.PageRows + 1 ) )
			if f3_local2 ~= f3_local1.pagingData.TopRow then
				local f3_local3 = f3_arg1.duration
				if not f3_local3 then
					f3_local3 = f0_local0.AnimTime
				end
				local f3_local4 = f3_local2 + f3_local1.pagingData.PageRows - 1
				local f3_local5 = f3_local0.vlist
				local f3_local6 = 0
				local f3_local7 = f3_local5:getFirstChild()
				while f3_local7 ~= nil do
					f3_local6 = f3_local6 + 1
					local f3_local8 = 1
					if f3_local6 < f3_local2 or f3_local4 < f3_local6 then
						f3_local8 = 0
					end
					f3_local7:registerAnimationState( "page_alpha", {
						alpha = f3_local8
					} )
					f3_local7:animateToState( "page_alpha", f3_local3 )
					f3_local7.m_focusLockedByScrolling = f3_local8 == 0
					f3_local7 = f3_local7:getNextSibling()
				end
				f3_local1.pagingData.TopRow = f3_local2
				f3_local1:registerAnimationState( "page_move", {
					topAnchor = true,
					bottomAnchor = false,
					top = f3_local1.pagingData.OrigListTop + -f3_local1.pagingData.Stride * (f3_local2 - 1)
				} )
				f3_local1:animateToState( "page_move", f3_local3, false, false )
			end
		end
		f0_local2( f3_local1, f3_local0.vlist, f3_local0.pagerRow, f3_local0.pagerCol )
	end
end

function getCurrentFocusableIndex( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	local f4_local0 = 0
	local f4_local1 = (f4_arg2 - 1) * f4_arg0.pagingData.PageCols + f4_arg3
	local f4_local2 = f4_arg0 ~= f4_arg1
	local f4_local3 = f4_arg1:getFirstChild()
	local f4_local4 = 0
	if f4_arg0.pagingData.IsVirtualized and f4_local3 then
		local f4_local5 = f4_local3
		if f4_local2 then
			f4_local5 = f4_local3:getFirstChild()
		end
		if f4_local5 and f4_local5.currentListData and f4_local5.currentListData.pagingItemData then
			f4_local4 = f4_local5.currentListData.pagingItemData.index - 1
			while f4_local3 ~= nil do
				local f4_local5 = f4_local3
				if f4_local2 then
					f4_local5 = f4_local5:getFirstChild()
					while f4_local5 ~= nil do
						f4_local4 = f4_local4 + 1
						if f4_local1 < f4_local4 then
							break
						end
						if f4_local5.m_focusable or f4_arg0.pagingData.UseVisualFocused then
						
						elseif f4_local2 then
							f4_local5 = f4_local5:getNextSibling()
						end
						if f4_arg0.pagingData.IsVirtualized then
							if f4_local5.currentListData and f4_local5.currentListData.pagingItemData then
								f4_local0 = f4_local5.currentListData.pagingItemData.index
							end
							elseif f4_local2 then
								f4_local5 = f4_local5:getNextSibling()
						end
						f4_local0 = f4_local0 + 1
					end
					if f4_local1 < f4_local4 then
						
					end
					f4_local3 = f4_local3:getNextSibling()
				end
			end
			return math.max( 1, f4_local0 )
		end
	end
end

ListPaging.BaseInit = function ( f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5, f5_arg6, f5_arg7 )
	f5_arg0.pagingData.TopRow = 1
	f5_arg0.pagingData.PageRows = f5_arg2
	f5_arg0.pagingData.TotalRows = 0
	f5_arg0.pagingData.TotalItems = 0
	f5_arg0.pagingData.TotalFocusableItems = 0
	f5_arg0.pagingData.UseVisualFocused = f5_arg4
	local f5_local0, f5_local1, f5_local2, f5_local3 = f5_arg0:getLocalRect()
	f5_arg0.pagingData.OrigListTop = f5_local1
	local f5_local4 = true
	f5_arg0.pagingData.Stride = 0
	local f5_local5 = 0
	if f5_arg1.properties == nil then
		f5_arg1.properties = {}
	end
	f5_arg1.properties.autoScrollTime = f0_local0.AnimTime
	local f5_local6 = f5_arg0 ~= f5_arg1
	local f5_local7 = f5_arg1:getFirstChild()
	local f5_local8 = 0
	while f5_local7 ~= nil do
		f5_local8 = f5_local8 + 1
		f5_arg0.pagingData.TotalRows = math.max( f5_arg0.pagingData.TotalRows, f5_local8 )
		local f5_local9 = true
		if f5_arg2 < f5_local8 then
			f5_local7:registerAnimationState( "page_hidden", {
				alpha = 0
			} )
			f5_local7:animateToState( "page_hidden", 0 )
			f5_local9 = false
		end
		f5_local7.m_focusLockedByScrolling = not f5_local9
		local f5_local10 = f5_local7
		if f5_local6 then
			f5_local10 = f5_local10:getFirstChild()
		end
		local f5_local11 = 0
		while f5_local10 ~= nil do
			f5_local11 = f5_local11 + 1
			local listPagerScrollIndicator = "gain_focus"
			if f5_arg4 then
				listPagerScrollIndicator = "visual_focused"
			end
			if not f5_local10.hasListPagerHandler then
				f5_local10:addEventHandler( listPagerScrollIndicator, f0_local3 )
				f5_local10.hasListPagerHandler = true
			end
			if f5_local4 then
				f5_local4 = false
				local f5_local13, f5_local14, f5_local15, f5_local16 = f5_local10:getLocalRect()
				f5_arg0.pagingData.Stride = f5_local16
				f5_local5 = f5_local15 * f5_arg0.pagingData.PageCols
			end
			if not f5_arg0.pagingData.IsVirtualized then
			
			elseif f5_local6 then
				f5_local10 = f5_local10:getNextSibling()
			end
			f5_local10.pagingItemData = {
				pagerRow = f5_local8,
				pagerCol = f5_local11,
				vlist = f5_arg1,
				listRoot = f5_arg0
			}
			if f5_local10.m_focusable then
				f5_arg0.pagingData.TotalFocusableItems = f5_arg0.pagingData.TotalFocusableItems + 1
			end
			f5_arg0.pagingData.TotalItems = f5_arg0.pagingData.TotalItems + 1
		end
		f5_local7 = f5_local7:getNextSibling()
	end
	if not f5_arg6 then
		f5_arg6 = {}
	end
	local f5_local9 = f5_arg6.containerWidth
	if not f5_local9 then
		f5_local9 = f5_local5
	end
	f5_arg6.containerWidth = f5_local9
	f5_local9 = f5_arg6.containerHeight
	if not f5_local9 then
		f5_local9 = 32
	end
	f5_arg6.containerHeight = f5_local9
	f5_local9 = f5_local1 + f5_arg0.pagingData.Stride * f5_arg2 - 8
	if f5_arg3 ~= nil then
		f5_local9 = f5_local9 + f5_arg3
	end
	local f5_local10 = f5_local0
	if f5_arg6.left_offset then
		f5_local10 = f5_local10 + f5_arg6.left_offset
	end
	local f5_local11 = nil
	if not f5_arg5 then
		f5_local11 = {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			top = f5_local9,
			left = f5_local10,
			width = f5_arg6.containerWidth,
			height = f5_arg6.containerHeight
		}
	end
	local listPagerScrollIndicator = LUI.UIScrollIndicator.new( f5_local11, f5_arg6 )
	if not f5_arg5 then
		f5_arg5 = f5_arg0:getParent()
	end
	if f5_arg0.listPagerScrollIndicator then
		f5_arg5:removeElement( f5_arg0.listPagerScrollIndicator )
	end
	f5_arg5:addElement( listPagerScrollIndicator )
	f5_arg0.listPagerScrollIndicator = listPagerScrollIndicator
	
	if f5_arg7 then
		if f5_arg0.pagingData.TotalItems <= f5_arg0.pagingData.PageCols * f5_arg0.pagingData.PageRows then
			f5_arg7:close()
		else
			f5_arg0.listPagerScrollBar = f5_arg7
		end
	end
	f0_local2( f5_arg0, f5_arg1, 1, 1 )
end

ListPaging.InitGrid = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5, f6_arg6 )
	f0_local1( f6_arg0 )
	f6_arg0.pagingData.IsVirtualized = false
	f6_arg0.pagingData.PageCols = f6_arg0.width
	ListPaging.BaseInit( f6_arg0, f6_arg0.vlist, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5, f6_arg6 )
end

ListPaging.InitList = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
	f0_local1( f7_arg0 )
	f7_arg0.pagingData.IsVirtualized = false
	f7_arg0.pagingData.PageCols = 1
	ListPaging.BaseInit( f7_arg0, f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
end

ListPaging.InitVirtualizedList = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6 )
	f8_arg0:registerEventHandler( "virtualized_list_populated", function ( element, event )
		if event.ListData then
			if not element.listPagerScrollIndicator then
				f0_local1( element )
				element.pagingData.IsVirtualized = true
				element.pagingData.PageCols = 1
				ListPaging.BaseInit( element, element, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6 )
			end
			element.pagingData.TotalItems = #event.ListData
			element.pagingData.TotalFocusableItems = element.pagingData.TotalItems
			for f9_local0 = 1, element.pagingData.TotalItems, 1 do
				event.ListData[f9_local0].pagingItemData = {
					index = f9_local0,
					pagerRow = f9_local0,
					pagerCol = 1,
					vlist = element,
					listRoot = element
				}
			end
			f0_local2( element, element, event.focusedRow or 1, event.focusedCol or 1 )
		end
	end )
end

