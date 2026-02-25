CoD.CardCarousel = {}
CoD.CardCarousel.ItemWidth = 170
CoD.CardCarousel.ItemHeight = 170
CoD.CardCarousel.HighlighedItemWidth = 250
CoD.CardCarousel.HighlighedItemHeight = 230
CoD.CardCarousel.Spacing = 10
CoD.CardCarousel.ScrollTime = 170
CoD.CardCarousel.CardGrowShrinkTime = 170
CoD.CardCarousel.TitleSize = CoD.TextSettings.TitleFont.Height
CoD.CardCarousel.SpaceBetweenTitleAndCarousel = 10
CoD.CardCarousel.SpaceBetweenCarouselAndTitleList = 10
CoD.CardCarousel.TopOffset = 15
CoD.CardCarousel.EdgeBounceOffset = 20
CoD.CardCarousel.MiniCarouselItemHeight = 10
CoD.CardCarousel.MiniCarouselItemWidth = 10
CoD.CardCarousel.CardBigEvent = {
	name = "card_big"
}
CoD.CardCarousel.CardSmallEvent = {
	name = "card_small"
}
CoD.CardCarousel.HintTextLeft = 0
CoD.CardCarousel.HintTextWidth = 250
CoD.CardCarousel.HintTextHeight = 50
CoD.CardCarousel.HintFadeInTime = 500
CoD.CardCarousel.MouseDragDistance = 80
if CoD.isPC then
	CoD.CardCarousel.FadeTime = 50
else
	CoD.CardCarousel.FadeTime = 200
end
CoD.CardCarousel.GetCurrentCarouselInfo = function ( f1_arg0 )
	return {
		carouselIndex = f1_arg0.cardCarousel.cardCarouselList.m_currentCardCarouselIndex,
		carouselID = f1_arg0.cardCarousel.id,
		cardIndex = f1_arg0.cardIndex
	}
end

CoD.CardCarousel.HorizontalListGainFocus = function ( f2_arg0, f2_arg1 )
	if f2_arg1.focusType == FocusType.MouseOver then
		return 
	end
	f2_arg0.m_scrollTime = 0
	f2_arg0.cardCarousel.m_cardGrowShrinkTime = 0
	f2_arg0.cardCarousel:animateToState( "fade_in", 0 )
	f2_arg0:dispatchEventToChildren( {
		name = "enableGrowShrink"
	} )
	f2_arg0.cardCarousel.m_isActive = true
	if f2_arg0.m_currentCardIndex and f2_arg0.cards[f2_arg0.m_currentCardIndex] then
		f2_arg0.cards[f2_arg0.m_currentCardIndex]:processEvent( {
			name = "gain_focus",
			controller = f2_arg1.controller
		} )
	elseif f2_arg0.cards[1] ~= nil then
		f2_arg0.cards[1]:processEvent( {
			name = "gain_focus",
			controller = f2_arg1.controller
		} )
	end
end

CoD.CardCarousel.HorizontalListLoseFocus = function ( f3_arg0, f3_arg1 )
	if f3_arg1.focusType == FocusType.MouseOver then
		return 
	else
		f3_arg0.cardCarousel.m_isActive = false
		f3_arg0:dispatchEventToChildren( {
			name = "disableGrowShrink"
		} )
		f3_arg0.cardCarousel:registerAnimationState( "fade_out", {
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = -30,
			topAnchor = true,
			bottomAnchor = false,
			top = -20 * f3_arg0.cardCarousel.cardCarouselList.m_lastScrollDirection,
			bottom = f3_arg0.cardCarousel.cardCarouselList.cardCarouselSize,
			alpha = 0
		} )
		f3_arg0:dispatchEventToChildren( f3_arg1 )
	end
end

local f0_local0 = function ( f4_arg0, f4_arg1 )
	f4_arg0.hintTextContainer:setAlpha( 0 )
end

local f0_local1 = function ( f5_arg0, f5_arg1 )
	f5_arg0.hintTextContainer.hintText:setText( f5_arg1.hintText )
	f5_arg0.hintTextContainer:setAlpha( 1 )
end

local f0_local2 = function ( f6_arg0, f6_arg1 )
	f6_arg0:animateToState( "default", 0 )
	CoD.CardCarouselList.UpdateCurrentCarousel( f6_arg0.cardCarouselList )
end

local f0_local3 = function ( f7_arg0, f7_arg1, f7_arg2 )
	if f7_arg0.horizontalList.m_currentCardIndex == f7_arg1 then
		f7_arg2 = 0
	end
	f7_arg0.horizontalList.m_currentCardIndex = f7_arg1
	local f7_local0 = true
	local f7_local1 = 1
	if f7_arg0.m_alignToCenter then
		f7_local0 = false
		f7_local1 = 0
	end
	f7_arg0.horizontalList:registerAnimationState( "move_carousel", {
		leftAnchor = f7_local0,
		rightAnchor = false,
		left = -((f7_arg0.m_itemWidth + f7_arg0.m_spacing) * (f7_arg0.horizontalList.m_currentCardIndex - f7_local1)),
		right = 0
	} )
	f7_arg0.horizontalList:animateToState( "move_carousel", f7_arg2, false, false )
end

local f0_local4 = function ( f8_arg0, f8_arg1 )
	f0_local3( f8_arg0.cardCarousel, f8_arg0.cardCarousel.horizontalList.m_currentCardIndex, f8_arg0.cardCarousel.m_scrollTime / 2 )
end

function CoD_CardCarousel_PerformEdgeBounce( f9_arg0, f9_arg1, f9_arg2 )
	if f9_arg1 == "left" and f9_arg0.horizontalList.m_currentCardIndex == 1 then
		if f9_arg0:getNumCards() > 1 and not f9_arg2 then
			local f9_local0 = true
			local f9_local1 = 1
			if f9_arg0.m_alignToCenter then
				f9_local0 = false
				f9_local1 = 0
			end
			f9_arg0.horizontalList:registerAnimationState( "edge_bounce", {
				leftAnchor = f9_local0,
				rightAnchor = false,
				left = -((f9_arg0.m_itemWidth + f9_arg0.m_spacing) * (f9_arg0.horizontalList.m_currentCardIndex - f9_local1)) + CoD.CardCarousel.EdgeBounceOffset,
				right = 0
			} )
			f9_arg0.horizontalList:animateToState( "edge_bounce", f9_arg0.m_scrollTime / 2, false, false )
			f9_arg0.horizontalList:registerEventHandler( "transition_complete_edge_bounce", f0_local4 )
		end
		return true
	elseif f9_arg1 == "right" and f9_arg0.horizontalList.m_currentCardIndex == #f9_arg0.horizontalList.cards then
		if f9_arg0:getNumCards() > 1 and not f9_arg2 then
			local f9_local0 = true
			local f9_local1 = 1
			if f9_arg0.m_alignToCenter then
				f9_local0 = false
				f9_local1 = 0
			end
			f9_arg0.horizontalList:registerAnimationState( "edge_bounce", {
				leftAnchor = f9_local0,
				rightAnchor = false,
				left = -((f9_arg0.m_itemWidth + f9_arg0.m_spacing) * (f9_arg0.horizontalList.m_currentCardIndex - f9_local1)) - CoD.CardCarousel.EdgeBounceOffset,
				right = 0
			} )
			f9_arg0.horizontalList:animateToState( "edge_bounce", f9_arg0.m_scrollTime / 2, false, false )
			f9_arg0.horizontalList:registerEventHandler( "transition_complete_edge_bounce", f0_local4 )
		end
		return true
	else
		return false
	end
end

CoD.CardCarousel.Card_GainFocus = function ( f10_arg0, f10_arg1 )
	if f10_arg1.focusType == FocusType.MouseOver then
		Engine.PlaySound( CoD.SFX.MouseOver )
		return 
	elseif f10_arg1.focusType == FocusType.MenuFlow and not f10_arg0.cardCarousel.m_isActive then
		f10_arg0.cardCarousel:processEvent( {
			name = "gain_focus"
		} )
		return 
	elseif f10_arg0.disableGrowShrink ~= true then
		f10_arg0:animateToState( "big", f10_arg0.cardCarousel.m_cardGrowShrinkTime )
		if f10_arg0.centerImageContainer then
			f10_arg0.centerImageContainer:animateToState( "big", f10_arg0.cardCarousel.m_cardGrowShrinkTime )
		end
		f10_arg0:processEvent( CoD.CardCarousel.CardBigEvent )
	end
	if not f10_arg0.cardCarousel.disablePip then
		f10_arg0.miniCard.backGround:animateToState( "fade_in", f10_arg0.cardCarousel.m_cardGrowShrinkTime )
	end
	f0_local3( f10_arg0.cardCarousel, f10_arg0.cardIndex, f10_arg0.cardCarousel.m_scrollTime )
	f10_arg0.cardCarousel.m_scrollTime = CoD.CardCarousel.ScrollTime
	f10_arg0.cardCarousel.m_cardGrowShrinkTime = CoD.CardCarousel.CardGrowShrinkTime
	local f10_local0 = Colors.generic_button_text_focus_color
	if f10_arg0.border then
		f10_arg0.border:setRGB( f10_local0.r, f10_local0.g, f10_local0.b )
	end
	if f10_arg0.highlight then
		if f10_arg0.isLocked == true then
			f10_arg0.highlight:setRGB( 1, 1, 1 )
		else
			f10_arg0.highlight:setRGB( f10_local0.r, f10_local0.g, f10_local0.b )
		end
	end
	f10_arg0:dispatchEventToParent( {
		name = "card_gain_focus",
		card = f10_arg0,
		hintText = f10_arg1.hintText,
		hintImage = f10_arg1.hintImage,
		controller = f10_arg1.controller,
		focusType = f10_arg1.focusType
	} )
	LUI.UIButton.gainFocus( f10_arg0, f10_arg1 )
end

CoD.CardCarousel.Card_LoseFocus = function ( f11_arg0, f11_arg1 )
	if f11_arg1.focusType == FocusType.MouseOver then
		return 
	end
	LUI.UIButton.loseFocus( f11_arg0, f11_arg1 )
	if f11_arg0.disableGrowShrink ~= true then
		f11_arg0:animateToState( "small", f11_arg0.cardCarousel.m_cardGrowShrinkTime )
		if f11_arg0.centerImageContainer then
			f11_arg0.centerImageContainer:animateToState( "default", f11_arg0.cardCarousel.m_cardGrowShrinkTime )
		end
		f11_arg0:processEvent( CoD.CardCarousel.CardSmallEvent )
	end
	if f11_arg0.border then
		f11_arg0.border:setRGB( 1, 1, 1 )
	end
	if f11_arg0.highlight then
		f11_arg0.highlight:hide()
	end
	if f11_arg0.title then
		f11_arg0.title:setRGB( 1, 1, 1 )
	end
	if not f11_arg0.cardCarousel.disablePip then
		f11_arg0.miniCard.backGround:animateToState( "default", f11_arg0.cardCarousel.m_cardGrowShrinkTime )
	end
	f11_arg0:dispatchEventToParent( {
		name = "card_lose_focus",
		controller = f11_arg1.controller,
		card = f11_arg0
	} )
end

local f0_local5 = function ( f12_arg0 )
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = CoD.CardCarousel.MiniCarouselItemWidth,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	} )
	if not f12_arg0.cardCarousel.disablePip then
		self.backGround = LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 0,
			material = RegisterMaterial( "menu_vis_carousel_pip_fill" )
		} )
		self:addElement( self.backGround )
		self.backGround:setPriority( 10 )
		local f12_local1 = LUI.UIImage.new()
		f12_local1:setLeftRight( true, true, 0, 0 )
		f12_local1:setTopBottom( true, true, 0, 0 )
		f12_local1:setImage( RegisterMaterial( "menu_vis_carousel_pip" ) )
		self:addElement( f12_local1 )
		self.backGround:registerAnimationState( "fade_in", {
			alpha = 1
		} )
	end
	f12_arg0.miniCard = self
	f12_arg0.cardCarousel.miniCarousel:addElement( self )
end

function CoD_CardCarousel_Card_EnableGrowShrink( f13_arg0, f13_arg1 )
	f13_arg0.disableGrowShrink = false
end

function CoD_CardCarousel_Card_DisableGrowShrink( f14_arg0, f14_arg1 )
	f14_arg0.disableGrowShrink = true
end

CoD.CardCarousel.Card_SetupCenterImage = function ( f15_arg0, f15_arg1, f15_arg2, f15_arg3, f15_arg4, f15_arg5 )
	local f15_local0 = false
	local f15_local1 = -f15_arg3 / 2
	local f15_local2 = f15_arg3 / 2
	local f15_local3 = 1
	if f15_arg4 then
		f15_local3 = f15_arg4
	end
	local f15_local4 = f15_arg2 * f15_local3
	local f15_local5 = f15_arg3 * f15_local3
	local f15_local6 = CoD.textSize.Default / 2
	local self = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		left = -f15_arg2 / 2,
		right = f15_arg2 / 2,
		topAnchor = false,
		bottomAnchor = false,
		top = -f15_local6 - f15_arg3 / 2,
		bottom = -f15_local6 + f15_arg3 / 2
	} )
	self:registerAnimationState( "big", {
		leftAnchor = false,
		rightAnchor = false,
		left = -f15_local4 / 2,
		right = f15_local4 / 2,
		topAnchor = false,
		bottomAnchor = false,
		top = -f15_local6 - f15_local5 / 2,
		bottom = -f15_local6 + f15_local5 / 2
	} )
	local centerImage = nil
	if f15_arg5 then
		centerImage = LUI.UIStreamedImage.new( nil, nil, true )
	else
		centerImage = LUI.UIImage.new()
	end
	centerImage:setLeftRight( true, true, 0, 0 )
	centerImage:setTopBottom( true, true, 0, 0 )
	self.centerImage = centerImage
	if f15_arg1 then
		centerImage:setImage( RegisterMaterial( f15_arg1 ) )
	end
	self:addElement( centerImage )
	self.centerImage = centerImage
	
	f15_arg0.centerImageContainer = self
	f15_arg0:addElement( self )
end

CoD.CardCarousel.AddNewCard = function ( menu, controller )
	local self = LUI.UIButton.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = menu.m_itemWidth,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	} )
	self.cardCarousel = menu
	self:makeFocusable()
	f0_local5( self )
	local f16_local1 = CoD.CardCarousel.TopOffset
	self:registerAnimationState( "default", {
		zoom = 0
	} )
	self:registerAnimationState( "small", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = menu.m_itemWidth,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0
	} )
	self:registerAnimationState( "big", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = menu.m_highlightedItemWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = -f16_local1,
		bottom = -f16_local1 + menu.m_highlightedItemHeight
	} )
	self:registerEventHandler( "gain_focus", CoD.CardCarousel.Card_GainFocus )
	self:registerEventHandler( "lose_focus", CoD.CardCarousel.Card_LoseFocus )
	self:registerEventHandler( "enableGrowShrink", CoD_CardCarousel_Card_EnableGrowShrink )
	self:registerEventHandler( "disableGrowShrink", CoD_CardCarousel_Card_DisableGrowShrink )
	self:registerEventHandler( "button_action", MBh.EmitEventToRoot( {
		name = "card_carousel_action_pressed"
	} ) )
	self:registerEventHandler( "button_over", function ( element, event )
		if event.isMouseEnter then
			return 
		else
			element:dispatchEventToParent( {
				name = "card_button_over",
				card = element,
				controller = event.controller
			} )
			LUI.UIButton.Over( element, event )
		end
	end )
	self.setupCenterImage = CoD.CardCarousel.Card_SetupCenterImage
	if not Engine.IsConsoleGame() then
		self:registerEventHandler( "leftmousedown", CoD.NullFunction )
		self:registerEventHandler( "leftmouseup", CoD.CardCarousel.CardLeftMouseUp )
	end
	local f16_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f16_local2.borderThickness = 2
	f16_local2.color = Colors.white
	f16_local2.depth = CoD.Depths.Default
	f16_local2.alpha = 1
	self.border = LUI.UIBorder.new( f16_local2 )
	self:addElement( self.border )
	if menu.cardGainFocusSFX ~= nil then
		self:setGainFocusSFX( menu.cardGainFocusSFX )
	end
	if menu.cardActionSFX ~= nil then
		self:setActionSFX( menu.cardActionSFX )
	end
	if controller ~= nil and controller ~= "" then
		self.id = controller
	end
	menu.horizontalList:addElement( self )
	table.insert( menu.horizontalList.cards, self )
	self.cardIndex = #menu.horizontalList.cards
	if self.cardIndex == 2 then
		menu.miniCarouselContainer:close()
		menu:addElement( menu.miniCarouselContainer )
	end
	return self
end

CoD.CardCarousel.GetNumCards = function ( f18_arg0 )
	return #f18_arg0.horizontalList.cards
end

CoD.CardCarousel.SetCardGainFocusSFX = function ( f19_arg0, f19_arg1 )
	f19_arg0.cardGainFocusSFX = f19_arg1
end

CoD.CardCarousel.SetCardActionSFX = function ( f20_arg0, f20_arg1 )
	f20_arg0.cardActionSFX = f20_arg1
end

CoD.CardCarousel.ClearAllItems = function ( f21_arg0 )
	f21_arg0.horizontalList:removeAllChildren()
	f21_arg0.miniCarousel:removeAllChildren()
	for f21_local0 = 1, #f21_arg0.horizontalList.cards, 1 do
		f21_arg0.horizontalList.cards[f21_local0]:close()
		f21_arg0.horizontalList.cards[f21_local0] = nil
	end
	f21_arg0.horizontalList.cards = {}
end

CoD.CardCarousel.SetupHintTextContainer = function ( f22_arg0, f22_arg1 )
	local f22_local0 = CoD.CardCarousel.HintTextLeft
	if f22_arg0.m_hintTextParams and f22_arg0.m_hintTextParams.hintTextLeft then
		f22_local0 = f22_arg0.m_hintTextParams.hintTextLeft
	end
	local f22_local1 = CoD.CardCarousel.HintTextWidth
	if f22_arg0.m_hintTextParams and f22_arg0.m_hintTextParams.hintTextWidth then
		f22_local1 = f22_arg0.m_hintTextParams.hintTextWidth
	end
	local f22_local2 = f22_arg1
	if f22_arg0.m_hintTextParams and f22_arg0.m_hintTextParams.hintTextTop then
		f22_local2 = f22_arg1 + f22_arg0.m_hintTextParams.hintTextTop
	end
	local f22_local3 = CoD.CardCarousel.HintTextHeight
	if f22_arg0.m_hintTextParams and f22_arg0.m_hintTextParams.hintTextHeight then
		f22_local3 = f22_arg0.m_hintTextParams.hintTextHeight
	end
	f22_arg0.hintTextContainer = LUI.UIElement.new()
	f22_arg0.hintTextContainer:setLeftRight( true, false, f22_local0, f22_local0 + f22_local1 )
	f22_arg0.hintTextContainer:setTopBottom( true, false, f22_local2, f22_local2 + f22_local3 )
	f22_arg0.hintTextContainer.hintText = LUI.UIText.new()
	f22_arg0.hintTextContainer.hintText:setLeftRight( true, true, 0, 0 )
	f22_arg0.hintTextContainer.hintText:setTopBottom( true, false, 0, CoD.TextSettings.BodyFont.Height )
	f22_arg0.hintTextContainer.hintText:setAlpha( 0.6 )
	f22_arg0.hintTextContainer:addElement( f22_arg0.hintTextContainer.hintText )
	f22_arg0:addElement( f22_arg0.hintTextContainer )
end

CoD.CardCarousel.SetupDefaultParams = function ( f23_arg0, f23_arg1, f23_arg2, f23_arg3, f23_arg4, f23_arg5, f23_arg6 )
	f23_arg0.id = "CardCarousel"
	f23_arg0.m_spacing = CoD.CardCarousel.Spacing
	f23_arg0.m_itemWidth = CoD.CardCarousel.ItemWidth
	f23_arg0.m_itemHeight = CoD.CardCarousel.ItemHeight
	f23_arg0.m_highlightedItemWidth = CoD.CardCarousel.HighlighedItemWidth
	f23_arg0.m_highlightedItemHeight = CoD.CardCarousel.HighlighedItemHeight
	f23_arg0.m_hintTextParams = f23_arg5
	f23_arg0.m_scrollTime = 0
	f23_arg0.m_cardGrowShrinkTime = CoD.CardCarousel.CardGrowShrinkTime
	f23_arg0.m_fadeTime = CoD.CardCarousel.FadeTime
	f23_arg0.m_alignToCenter = f23_arg6
	if f23_arg1 ~= nil then
		f23_arg0.m_itemWidth = f23_arg1
	end
	if f23_arg2 ~= nil then
		f23_arg0.m_itemHeight = f23_arg2
	end
	if f23_arg3 ~= nil then
		f23_arg0.m_highlightedItemWidth = f23_arg3
	end
	if f23_arg4 ~= nil then
		f23_arg0.m_highlightedItemHeight = f23_arg4
	end
	f23_arg0.m_mouseDragDistance = CoD.CardCarousel.MouseDragDistance
end

CoD.CardCarousel.SetupMiniCarousel = function ( f24_arg0, f24_arg1 )
	local f24_local0 = true
	local f24_local1 = 0
	if f24_arg0.m_alignToCenter then
		f24_local0 = false
		f24_local1 = -f24_arg0.m_highlightedItemWidth / 2 - f24_arg0.m_spacing
	end
	f24_arg0.miniCarouselContainer = LUI.UIElement.new( {
		leftAnchor = f24_local0,
		rightAnchor = false,
		left = f24_local1,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f24_arg1,
		bottom = f24_arg1 + CoD.CardCarousel.MiniCarouselItemHeight
	} )
	f24_arg0.miniCarousel = LUI.UIHorizontalList.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		spacing = 2
	} )
	f24_arg0.miniCarouselContainer:addElement( f24_arg0.miniCarousel )
end

CoD.CardCarousel.SetupTitleAndHorizontalList = function ( f25_arg0, f25_arg1, f25_arg2 )
	f25_arg0.horizontalListContainer = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = f25_arg0.m_highlightedItemHeight
	} )
	f25_arg0.horizontalList = LUI.UIHorizontalList.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f25_arg1,
		bottom = f25_arg1 + f25_arg0.m_itemHeight,
		spacing = f25_arg0.m_spacing
	} )
	f25_arg0.horizontalListContainer:addElement( f25_arg0.horizontalList )
	f25_arg0.horizontalList.cardCarousel = f25_arg0
	f25_arg0.horizontalList.cards = {}
	f25_arg0.horizontalList:registerEventHandler( "gain_focus", CoD.CardCarousel.HorizontalListGainFocus )
	f25_arg0.horizontalList:registerEventHandler( "lose_focus", CoD.CardCarousel.HorizontalListLoseFocus )
	f25_arg0.horizontalList:registerEventHandler( "transition_complete_move_carousel", CoD_CardCarousel_TransitionComplete_MoveCarousel )
	f25_arg0.title = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f25_arg2,
		bottom = f25_arg2 + CoD.CardCarousel.TitleSize,
		red = Colors.orange.r,
		green = Colors.orange.g,
		blue = Colors.orange.b,
		font = CoD.TextSettings.TitleFont.Font
	} )
	f25_arg0:addElement( f25_arg0.title )
	f25_arg0:addElement( f25_arg0.horizontalListContainer )
end

CoD.CardCarousel.SetupDefaultFunctions = function ( f26_arg0 )
	f26_arg0.addNewCard = CoD.CardCarousel.AddNewCard
	f26_arg0.getNumCards = CoD.CardCarousel.GetNumCards
	f26_arg0.setCardGainFocusSFX = CoD.CardCarousel.SetCardGainFocusSFX
	f26_arg0.setCardActionSFX = CoD.CardCarousel.SetCardActionSFX
	f26_arg0.clearAllItems = CoD.CardCarousel.ClearAllItems
end

CoD.CardCarousel.RegisterEventHandlers = function ( f27_arg0, f27_arg1 )
	if not f27_arg1 then
		f27_arg0:registerEventHandler( "hint_text_fade_out", f0_local0 )
		f27_arg0:registerEventHandler( "hint_text_fade_in", f0_local1 )
	end
	f27_arg0:registerEventHandler( "card_gain_focus", CoD.CardCarousel.CardGainFocus )
	f27_arg0:registerEventHandler( "card_lose_focus", CoD.CardCarousel.CardLoseFocus )
	f27_arg0:registerEventHandler( "transition_complete_fade_out", f0_local2 )
	if not Engine.IsConsoleGame() then
		f27_arg0:setHandleMouse( true )
		f27_arg0:registerEventHandler( "leftmouseup", CoD.CardCarousel.LeftMouseUp )
		f27_arg0:registerEventHandler( "leftmousedown", CoD.CardCarousel.LeftMouseDown )
		f27_arg0:registerEventHandler( "card_mouse_click", CoD.CardCarousel.CardMouseClick )
	end
end

CoD.CardCarousel.new = function ( f28_arg0, f28_arg1, f28_arg2, f28_arg3, f28_arg4, f28_arg5, f28_arg6 )
	local self = LUI.UIElement.new( f28_arg0 )
	local f28_local1 = CoD.CardCarousel.SpaceBetweenTitleAndCarousel
	local f28_local2 = CoD.CardCarousel.TopOffset
	CoD.CardCarousel.SetupDefaultParams( self, f28_arg1, f28_arg2, f28_arg3, f28_arg4, f28_arg5, f28_arg6 )
	local f28_local3 = f28_local1 + self.m_highlightedItemHeight
	local f28_local4 = f28_local3 + CoD.CardCarousel.MiniCarouselItemHeight + f28_local1
	CoD.CardCarousel.SetupMiniCarousel( self, f28_local3 )
	CoD.CardCarousel.SetupTitleAndHorizontalList( self, f28_local2, f28_local4 )
	if f28_arg5 then
		CoD.CardCarousel.SetupHintTextContainer( self, f28_local4 )
	end
	CoD.CardCarousel.SetupDefaultFunctions( self )
	CoD.CardCarousel.RegisterEventHandlers( self, not f28_arg5 )
	self:registerAnimationState( "fade_in", {
		alphaMultiplier = 1
	} )
	return self
end

CoD.CardCarousel.CardGainFocus = function ( f29_arg0, f29_arg1 )
	f29_arg0:processEvent( {
		name = "hint_text_fade_in",
		hintText = f29_arg1.card.hintText
	} )
	f29_arg0:dispatchEventToParent( f29_arg1 )
end

CoD.CardCarousel.CardLoseFocus = function ( f30_arg0, f30_arg1 )
	f30_arg0:processEvent( {
		name = "hint_text_fade_out"
	} )
	f30_arg0:dispatchEventToParent( f30_arg1 )
end

CoD.CardCarousel.GetCardByIndex = function ( f31_arg0, f31_arg1 )
	if f31_arg0 then
		return f31_arg0.horizontalList.cards[f31_arg1]
	else
		return nil
	end
end

CoD.CardCarousel.GetSelectedCardIndex = function ( f32_arg0 )
	return f32_arg0.horizontalList.m_currentCardIndex
end

CoD.CardCarousel.LeftMouseUp = function ( f33_arg0, f33_arg1 )
	f33_arg0.m_curX = nil
	f33_arg0.m_curY = nil
	if f33_arg0.m_mouseDrag then
		f33_arg0.m_mouseDrag = nil
		return true
	else
		
	end
end

CoD.CardCarousel.LeftMouseDown = function ( f34_arg0, f34_arg1 )
	f34_arg0.m_curX = f34_arg1.x
	f34_arg0.m_curY = f34_arg1.y
end

CoD.CardCarousel.CardLeftMouseUp = function ( f35_arg0, f35_arg1 )
	if f35_arg1.inside then
		f35_arg0:dispatchEventToParent( {
			name = "card_mouse_click",
			controller = f35_arg1.controller,
			cardIndex = f35_arg0.cardIndex
		} )
	end
end

CoD.CardCarousel.CardMouseClick = function ( f36_arg0, f36_arg1 )
	if not f36_arg0.m_isActive then
		return 
	end
	local f36_local0 = f36_arg0.horizontalList.cards
	local f36_local1 = f36_arg0.horizontalList.m_currentCardIndex
	local f36_local2 = f36_arg1.cardIndex
	local f36_local3 = f36_local0[f36_local1]
	local f36_local4 = f36_local0[f36_local2]
	if f36_local2 ~= f36_local1 then
		if f36_local3 ~= nil then
			f36_local3:processEvent( {
				name = "lose_focus",
				controller = f36_arg1.controller
			} )
		end
		if f36_local4 ~= nil then
			Engine.PlaySound( CoD.SFX.MouseClick )
			f36_local4:processEvent( {
				name = "gain_focus",
				controller = f36_arg1.controller
			} )
		end
	elseif f36_local3 ~= nil and f36_local3:isInFocus() then
		Engine.PlaySound( CoD.SFX.MouseClick )
		if f36_local3.m_eventHandlers.button_action then
			f36_local3:processEvent( {
				name = "button_action",
				controller = f36_arg1.controller
			} )
		elseif f36_local3.actionEventName then
			f36_local3:dispatchEventToParent( {
				name = f36_local3.actionEventName,
				controller = f36_arg1.controller,
				button = f36_local3
			} )
		end
	end
end

