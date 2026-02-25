LUI.UIScrollIndicator = InheritFrom( LUI.UIElement )
LUI.UIScrollIndicator.UpdateEvent = "scroll_indicator_label_update"
LUI.UIScrollIndicator.HideEvent = "scroll_indicator_label_hide"
local f0_local0 = function ( f1_arg0, f1_arg1 )
	f1_arg0:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f1_arg0:animateToState( "hidden", 0 )
end

local f0_local1 = function ( f2_arg0, f2_arg1 )
	assert( f2_arg1.currentFocusIndex ~= nil )
	assert( f2_arg1.totalItemCount ~= nil )
	assert( f2_arg1.canScrollUp ~= nil )
	assert( f2_arg1.canScrollDown ~= nil )
	if not f2_arg1.canScrollUp and not f2_arg1.canScrollDown then
		f0_local0( f2_arg0, {} )
		return 
	end
	f2_arg0:registerAnimationState( "visible", {
		alpha = 1
	} )
	f2_arg0:animateToState( "visible", 0 )
	local f2_local0 = f2_arg0:getChildById( "UIScrollIndicatorText" )
	local f2_local1 = f2_arg0:getChildById( "UIScrollIndicatorUpArrow" )
	local f2_local2 = f2_arg0:getChildById( "UIScrollIndicatorDownArrow" )
	local f2_local3 = f2_arg1.currentFocusIndex .. "/" .. f2_arg1.totalItemCount
	local f2_local4, f2_local5, f2_local6, f2_local7 = GetTextDimensions( f2_arg1.totalItemCount .. "/" .. f2_arg1.totalItemCount, f2_arg0.labelConfig.labelFont.Font, f2_arg0.labelConfig.labelFont.Height )
	local f2_local8 = f2_local6 - f2_local4
	if f2_arg1.canScrollUp or f2_arg1.canScrollDown then
		f2_local8 = f2_local8 + f2_arg0.labelConfig.arrowIconSize
	end
	local f2_local9 = (f2_arg0.labelConfig.containerWidth - f2_local8) * 0.5 - 5
	local f2_local10 = f2_local9
	if f2_arg1.canScrollUp or f2_arg1.canScrollDown then
		f2_local10 = f2_local10 + f2_arg0.labelConfig.arrowIconSize
	end
	f2_local0:setText( f2_local3 )
	local f2_local11 = 0
	if f2_arg1.canScrollUp then
		f2_local11 = 1
	end
	local f2_local12 = 0
	if f2_arg1.canScrollUp and f2_arg1.canScrollDown then
		f2_local12 = -f2_arg0.labelConfig.arrowIconSize / 6
	end
	f2_local1:registerAnimationState( "updated", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = f2_arg0.labelConfig.arrowIconSize,
		height = f2_arg0.labelConfig.arrowIconSize,
		left = f2_local9,
		top = f2_local12,
		alpha = f2_local11
	} )
	f2_local1:animateToState( "updated", 100 )
	local f2_local13 = 0
	if f2_arg1.canScrollDown then
		f2_local13 = 1
	end
	local f2_local14 = 0
	if f2_arg1.canScrollUp and f2_arg1.canScrollDown then
		f2_local14 = f2_arg0.labelConfig.arrowIconSize / 6
	end
	f2_local2:registerAnimationState( "updated", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = f2_arg0.labelConfig.arrowIconSize,
		height = f2_arg0.labelConfig.arrowIconSize,
		left = f2_local9,
		top = f2_local14,
		alpha = f2_local13
	} )
	f2_local2:animateToState( "updated", 100 )
	f2_local0:registerAnimationState( "updated", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		font = f2_arg0.labelConfig.labelFont.Font,
		height = f2_arg0.labelConfig.labelFont.Height,
		width = f2_local6 - f2_local4,
		alignment = LUI.Alignment.Right,
		top = -f2_arg0.labelConfig.labelFont.Height * 0.5,
		left = f2_local10
	} )
	f2_local0:animateToState( "updated", 0 )
end

LUI.UIScrollIndicator.build = function ( f3_arg0, f3_arg1 )
	local f3_local0 = nil
	if f3_arg0 and f3_arg0.states and f3_arg0.states.default then
		f3_local0 = f3_arg0.states.default
	end
	return LUI.UIScrollIndicator.new( f3_local0, f3_arg1 )
end

LUI.UIScrollIndicator.new = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg1.containerWidth or 100
	local f4_local1 = f4_arg1.containerHeight or 32
	local f4_local2 = f4_local1
	local f4_local3 = f4_arg1.labelFont
	if not f4_local3 then
		f4_local3 = CoD.TextSettings.TitleFontSmallBold
	end
	local self = LUI.UIElement.new( f4_arg0 or {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true
	} )
	self:setClass( LUI.UIScrollIndicator )
	self.id = "UIScrollIndicatorContainer"
	self.labelConfig = {
		containerHeight = f4_local1,
		containerWidth = f4_local0,
		arrowIconSize = f4_local1,
		labelFont = f4_local3
	}
	local f4_local5 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = f4_local2,
		height = f4_local2,
		left = 0,
		top = 0,
		material = RegisterMaterial( "s1_icon_up" ),
		alpha = 0
	} )
	f4_local5.id = "UIScrollIndicatorUpArrow"
	self:addElement( f4_local5 )
	local f4_local6 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = f4_local2,
		height = f4_local2,
		left = 0,
		top = 0,
		material = RegisterMaterial( "s1_icon_down" ),
		alpha = 0
	} )
	f4_local6.id = "UIScrollIndicatorDownArrow"
	self:addElement( f4_local6 )
	local f4_local7 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		font = f4_local3.Font,
		height = f4_local3.Height,
		alignment = LUI.Alignment.Left,
		top = -f4_local3.Height * 0.5,
		color = {
			r = 1,
			g = 1,
			b = 1
		},
		alpha = 1
	} )
	f4_local7.id = "UIScrollIndicatorText"
	self:addElement( f4_local7 )
	self:registerEventHandler( LUI.UIScrollIndicator.UpdateEvent, f0_local1 )
	self:registerEventHandler( LUI.UIScrollIndicator.HideEvent, f0_local0 )
	return self
end

LUI.UIScrollIndicator.id = "LUIScrollIndicator"
