local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
CoD.EmblemEditor = {}
CoD.EmblemEditor.EMBLEMS_INVALID_ICON_ID = -1
CoD.EmblemEditor.EmblemWidth = 280
CoD.EmblemEditor.TotalLayers = 32
CoD.EmblemEditor.ItemWidth = 120
CoD.EmblemEditor.ItemHeight = 100
CoD.EmblemEditor.HighlightedItemWidth = CoD.EmblemEditor.ItemWidth * 1.2
CoD.EmblemEditor.HighlightedItemHeight = CoD.EmblemEditor.ItemHeight * 1.2
CoD.EmblemEditor.ClipboardWidgetWidth = 130
CoD.EmblemEditor.IsEditorModeActive = false
CoD.EmblemEditor.EmblemPaneY = 120
CoD.EmblemEditor.EmblemPaneX = GenericMenuDims.MenuStartX
CoD.EmblemEditor.EmblemWarningMsgMargin = 150
CoD.EmblemEditor.EmblemWarningMsgX = CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth + CoD.EmblemEditor.EmblemWarningMsgMargin
CoD.EmblemEditor.EmblemWarningMsgY = CoD.EmblemEditor.EmblemPaneY + 0.25 * CoD.EmblemEditor.EmblemWidth
CoD.EmblemEditor.MaximumGridLines = 7
CoD.EmblemEditor.GridLinesVisible = true
CoD.EmblemEditor.ArrowSize = 30
CoD.EmblemEditor.ArrowDisplayTime = 500
CoD.EmblemEditor.ArrowFadeTime = 200
CoD.EmblemEditor.BorderWidth = 4
CoD.EmblemEditor.GridLineWidth = 2
CoD.EmblemEditor.GridLineSpacing = (CoD.EmblemEditor.EmblemWidth - 2 * CoD.EmblemEditor.BorderWidth) / (CoD.EmblemEditor.MaximumGridLines + 1)
CoD.EmblemEditor.PulseColorTransitionTime = 200
CoD.EmblemEditor.EMBLEM_FIXED_SCALE = 0
CoD.EmblemEditor.EMBLEM_FREE_SCALE = 1
CoD.EmblemEditor.ActionButtonHandler = nil
f0_local0 = function ( f1_arg0, f1_arg1 )
	if CoD.EmblemEditor.ActionButtonHandler then
		CoD.EmblemEditor.ActionButtonHandler( f1_arg0, f1_arg1 )
	end
end

f0_local1 = function ( f2_arg0 )
	f2_arg0:registerEventHandler( "button_secondary", nil )
	f2_arg0:registerEventHandler( "button_alt1", nil )
	f2_arg0:registerEventHandler( "button_alt2", nil )
	f2_arg0:registerEventHandler( "button_select", nil )
	f2_arg0:registerEventHandler( "button_left", nil )
	f2_arg0:registerEventHandler( "button_right", nil )
	f2_arg0:registerEventHandler( "button_shoulderl", nil )
	f2_arg0:registerEventHandler( "button_shoulderr", nil )
	f2_arg0:registerEventHandler( "button_dpad_up", nil )
	f2_arg0:registerEventHandler( "button_dpad_down", nil )
end

CoD.EmblemEditor.ClearAllInput = function ( f3_arg0 )
	f3_arg0.buttonPromptList:removeAllChildren()
	f0_local1( f3_arg0.bindButton )
	CoD.EmblemEditor.ActionButtonHandler = nil
	f3_arg0:processEvent( {
		name = "clear_button_helper_text",
		side = "all",
		dispatchChildren = true
	} )
end

CoD.EmblemEditor.addButtonPrompt = function ( f4_arg0, f4_arg1 )
	f4_arg0.buttonPromptList:addElement( f4_arg1 )
end

CoD.EmblemEditor.addRightButtonPrompt = function ( f5_arg0, f5_arg1, f5_arg2, f5_arg3 )
	f5_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = f5_arg1,
		helper_text = Engine.Localize( f5_arg2 ),
		side = "right",
		clickable = true,
		showMouseHelp = true
	} )
	if f5_arg1 == "button_primary" or f5_arg1 == "button_action" then
		CoD.EmblemEditor.ActionButtonHandler = f5_arg3
	else
		f5_arg0.bindButton:registerEventHandler( f5_arg1, function ( element, event )
			if f5_arg3 then
				f5_arg3( f5_arg0, event )
			end
		end )
	end
end

CoD.EmblemEditor.NewButtonPrompt = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6, f7_arg7 )
	local f7_local0 = {
		emblem_move = {
			ButtonMap.button_left_stick.string
		},
		emblem_scale = {
			ButtonMap.button_right_stick.string
		},
		rotate_layer = {
			ButtonMap.button_left_trigger.string,
			ButtonMap.button_right_trigger.string
		},
		dpad_lr = {
			ButtonMap.button_dpad_left.string,
			ButtonMap.button_dpad_right.string
		},
		opacity_button_prompt = {
			ButtonMap.button_shoulderl.string,
			ButtonMap.button_shoulderr.string
		}
	}
	local f7_local1 = f7_arg0
	local f7_local2 = CoD.TextSettings.TitleFontSmall
	if not f7_arg6 then
		f7_arg6 = 120
	end
	local f7_local3 = ""
	if f7_local0[f7_arg0] then
		local f7_local4 = f7_local0[f7_arg0]
		for self = 1, #f7_local4, 1 do
			f7_local3 = f7_local3 .. Engine.Localize( f7_local4[self] )
		end
		if not CoD.UsingController() and f7_arg0 == "opacity_button_prompt" then
			f7_local3 = Engine.Localize( "PLATFORM_EMBLEM_OPACITY_KBM" )
		end
	elseif ButtonMap[f7_arg0] then
		if CoD.UsingController() then
			f7_local3 = Engine.Localize( ButtonMap[f7_arg0].string )
		else
			f7_local3 = Engine.Localize( ButtonMap[f7_arg0].keyboard_string )
			if f7_arg7 ~= nil then
				f7_arg6 = f7_arg7
			end
		end
		f7_local1 = ButtonMap[f7_arg0].raw_button
	end
	if not CoD.UsingController() and f7_local3 == "" and f7_arg5 ~= nil then
		f7_local3 = f7_arg5
	end
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 900, f7_local2.Height, CoD.AnchorTypes.TopLeft ) )
	local f7_local4 = CoD.CreateState( 0, 0, f7_arg6, 0, CoD.AnchorTypes.TopBottomLeft )
	f7_local4.font = f7_local2.Font
	f7_local4.alignment = LUI.Alignment.Center
	f7_local4.color = Colors.frontend_hilite
	local f7_local6 = LUI.UIText.new( f7_local4 )
	f7_local6:setText( f7_local3 )
	self:addElement( f7_local6 )
	f7_local4 = CoD.CreateState( f7_arg6, 0, 0, 0, CoD.AnchorTypes.All )
	f7_local4.font = f7_local2.Font
	f7_local4.alignment = LUI.Alignment.Left
	f7_local4.color = Colors.generic_button_text_default_color
	local f7_local7 = LUI.UIText.new( f7_local4 )
	f7_local7:setText( f7_arg1 or "" )
	self.textElement = f7_local7
	self:addElement( f7_local7 )
	if f7_arg4 then
		f7_arg2.qualifier = f7_arg4
	end
	if f7_arg2 ~= nil and f7_arg3 ~= nil then
		self:registerEventHandler( "gamepad_button", function ( element, event )
			if not element.popupActive and not element.disabled and event.down == true and event.button == f7_local1 and (f7_arg4 == nil or event.qualifier == f7_arg4) then
				f7_arg2:processEvent( {
					name = f7_arg3,
					controller = event.controller
				} )
				return true
			else
				
			end
		end )
		self:registerEventHandler( "popup_active", function ( element, event )
			element.popupActive = true
		end )
		self:registerEventHandler( "popup_inactive", function ( element, event )
			element.popupActive = nil
		end )
	end
	return self
end

CoD.EmblemEditor.ToggleEmblemMenuButtonsLayout = function ( f11_arg0, f11_arg1 )
	CoD.EmblemEditor.ClearAllInput( f11_arg0.popup )
	if f11_arg1 == true then
		CoD.EmblemEditor.AddEmblemMenuButtons( f11_arg0.popup )
	else
		CoD.EmblemEditor.AddEmblemMenuNewLayerButtons( f11_arg0.popup )
	end
end

CoD.EmblemEditor.SetScaleMode = function ( f12_arg0, f12_arg1, f12_arg2 )
	Engine.ExecNow( "emblemSetScaleMode " .. f12_arg2 )
	CoD.EmblemEditor.SetScaleButtonPromptText( f12_arg0, f12_arg1 )
end

CoD.EmblemEditor.ToggleScaleMode = function ( f13_arg0, f13_arg1 )
	if not Engine.EmblemIsLayerLinked( CoD.EmblemEditor.GetSelectedCardIndex( f13_arg0 ) - 1 ) then
		if Engine.GetEmblemScaleMode( f13_arg1.controller ) == CoD.EmblemEditor.EMBLEM_FIXED_SCALE then
			CoD.EmblemEditor.SetScaleMode( f13_arg0, controller, CoD.EmblemEditor.EMBLEM_FREE_SCALE )
		else
			CoD.EmblemEditor.SetScaleMode( f13_arg0, controller, CoD.EmblemEditor.EMBLEM_FIXED_SCALE )
		end
	end
end

CoD.EmblemEditor.SetScaleButtonPromptText = function ( f14_arg0, f14_arg1 )
	if Engine.GetEmblemScaleMode( f14_arg1 ) == CoD.EmblemEditor.EMBLEM_FIXED_SCALE then
		f14_arg0.scaleImage.textElement:setText( Engine.Localize( "MENU_EMBLEM_FIXED_SCALE" ) )
	else
		f14_arg0.scaleImage.textElement:setText( Engine.Localize( "MENU_EMBLEM_FREE_SCALE" ) )
	end
end

CoD.EmblemEditor.PulseSelectedEmblem = function ( f15_arg0, f15_arg1, f15_arg2 )
	local f15_local0 = Engine.GetSelectedLayerIconID( f15_arg1, f15_arg2 )
	if f15_local0 ~= CoD.EmblemEditor.EMBLEMS_INVALID_ICON_ID then
		f15_arg0.pulseEmblemLayer:setupEmblemHiddenLayer( f15_local0, f15_arg2 )
		local f15_local1 = MBh.AnimateSequence( {
			{
				"show",
				CoD.EmblemEditor.PulseColorTransitionTime
			},
			{
				"hide",
				CoD.EmblemEditor.PulseColorTransitionTime
			}
		} )
		f15_local1( f15_arg0.pulseEmblemLayer )
		f15_local1 = MBh.AnimateSequence( {
			{
				"faded",
				0.2
			},
			{
				"faded",
				2 * CoD.EmblemEditor.PulseColorTransitionTime - 0.4
			},
			{
				"show",
				0.2
			}
		} )
		f15_local1( f15_arg0.emblemPane )
	end
end

CoD.EmblemEditor.CardGainFocus = function ( f16_arg0, f16_arg1 )
	Engine.ExecNow( "emblemSelect " .. f16_arg1.card.cardIndex - 1 )
	CoD.EmblemEditor.UpdateOpacityText( f16_arg1.card )
	if CoD.EmblemEditor.IsEditorModeActive == false then
		CoD.EmblemEditor.UpdateLayerButtons( f16_arg1.card, f16_arg1.card.controller )
	else
		CoD.EmblemEditor.UpdateLayers( f16_arg1.card, f16_arg1.card.controller )
		f16_arg0.cardCarouselList:dispatchEventToChildren( {
			name = "fade_card",
			controller = f16_arg1.card.controller,
			selectedCardIndex = f16_arg1.card.cardIndex
		} )
		if CoD.EmblemEditor.LayerMovementDirection == "left" then
			f16_arg0.cardCarouselList:processEvent( {
				name = "show_arrows",
				controller = f16_arg1.card.controller,
				selectedCardIndex = f16_arg1.card.cardIndex,
				direction = "left"
			} )
		else
			f16_arg0.cardCarouselList:processEvent( {
				name = "show_arrows",
				controller = f16_arg1.card.controller,
				selectedCardIndex = f16_arg1.card.cardIndex,
				direction = "right"
			} )
		end
	end
end

CoD.EmblemEditor.CardButtonOver = function ( f17_arg0, f17_arg1 )
	CoD.EmblemEditor.PulseSelectedEmblem( f17_arg0, f17_arg1.card.controller, f17_arg1.card.cardIndex - 1 )
end

CoD.EmblemEditor.UpdateLayerButtons = function ( f18_arg0, f18_arg1 )
	local f18_local0 = Engine.GetSelectedLayerIconID( f18_arg1, f18_arg0.cardIndex - 1 )
	local f18_local1 = Engine.GetUsedLayerCount( f18_arg1 )
	local f18_local2 = false
	if f18_local0 == CoD.EmblemEditor.EMBLEMS_INVALID_ICON_ID then
		f18_arg0.actionEventName = "chooseLayerImage"
		CoD.EmblemEditor.ToggleEmblemMenuButtonsLayout( f18_arg0, false )
		f18_arg0.emptyLayerImage:animateToState( "default" )
	else
		f18_arg0.actionEventName = "editLayerIcon"
		CoD.EmblemEditor.ToggleEmblemMenuButtonsLayout( f18_arg0, true )
		f18_arg0.emptyLayerImage:animateToState( "hidden" )
		f18_local2 = Engine.EmblemIsLayerLinked( f18_arg0.cardIndex - 1 )
	end
	local f18_local3 = f18_arg0.linkedIcon
	local f18_local4 = f18_local3
	f18_local3 = f18_local3.animateToState
	local f18_local5
	if f18_local2 then
		f18_local5 = "linked"
		if not f18_local5 then
		
		else
			f18_local3( f18_local4, f18_local5 )
			f18_arg0.layerImage:setupEmblemSelector( f18_local0, f18_arg0.cardIndex - 1 )
		end
	end
	f18_local5 = "default"
end

CoD.EmblemEditor.UpdateLayers = function ( f19_arg0, f19_arg1 )
	local f19_local0 = Engine.GetSelectedLayerIconID( f19_arg1, f19_arg0.cardIndex - 1 )
	local f19_local1 = Engine.GetUsedLayerCount( f19_arg1 )
	local f19_local2 = false
	if f19_local0 == CoD.EmblemEditor.EMBLEMS_INVALID_ICON_ID then
		f19_arg0.emptyLayerImage:animateToState( "default" )
	else
		f19_arg0.emptyLayerImage:animateToState( "hidden" )
		f19_local2 = Engine.EmblemIsLayerLinked( f19_arg0.cardIndex - 1 )
	end
	local f19_local3 = f19_arg0.linkedIcon
	local f19_local4 = f19_local3
	f19_local3 = f19_local3.animateToState
	local f19_local5
	if f19_local2 then
		f19_local5 = "linked"
		if not f19_local5 then
		
		else
			f19_local3( f19_local4, f19_local5 )
			f19_arg0.layerImage:setupEmblemSelector( f19_local0, f19_arg0.cardIndex - 1 )
		end
	end
	f19_local5 = "default"
end

CoD.EmblemEditor.EmblemPaneSelected = function ( f20_arg0, f20_arg1 )
	local f20_local0 = CoD.EmblemEditor.GetSelectedCard( f20_arg0 )
	if f20_arg1 == false then
		f20_arg0.border:setRGB( 1, 1, 1 )
		f20_arg0.border:setAlpha( 0.1 )
	else
		f20_arg0.border:setRGB( Colors.generic_button_text_focus_color.r, Colors.generic_button_text_focus_color.g, Colors.generic_button_text_focus_color.b )
		f20_arg0.border:setAlpha( 1 )
	end
	if CoD.isPC then
		f20_arg0.m_layerMoveMode = f20_arg1
	end
end

CoD.EmblemEditor.SetupButton = function ( f21_arg0 )
	if f21_arg0.grid then
		f21_arg0.grid:close()
	end
	local f21_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f21_local0.borderThickness = 2
	f21_local0.color = Colors.white
	f21_local0.depth = CoD.Depths.Default
	f21_local0.alpha = 0.1
	f21_arg0.outline = LUI.UIBorder.new( f21_local0 )
	f21_arg0.outline:setPriority( -100 )
	f21_arg0:addElement( f21_arg0.outline )
	f21_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f21_local0.borderThickness = 2
	f21_local0.color = Colors.orange
	f21_local0.depth = CoD.Depths.Default
	f21_local0.alpha = 0
	f21_arg0.highlight = LUI.UIBorder.new( f21_local0 )
	f21_arg0.highlight:setPriority( 100 )
	f21_arg0.highlight:registerAnimationState( "button_over", {
		alpha = 1
	} )
	LUI.UIButton.SetupElement( f21_arg0.highlight )
	f21_arg0.highlight.id = "highlightID"
	f21_arg0:addElement( f21_arg0.highlight )
end

CoD.EmblemEditor.SetupCarouselCard = function ( f22_arg0, f22_arg1, f22_arg2, f22_arg3, f22_arg4, f22_arg5 )
	if f22_arg5 == nil then
		f22_arg5 = 0
	end
	if f22_arg2 then
		f22_arg0.iconMaterial = RegisterMaterial( f22_arg2 )
		f22_arg0.icon = LUI.UIImage.new()
		f22_arg0.icon:setLeftRight( false, false, -f22_arg3 / 2, f22_arg3 / 2 )
		f22_arg0.icon:setTopBottom( false, false, -f22_arg4 / 2 + f22_arg5, f22_arg4 / 2 + f22_arg5 )
		f22_arg0.icon:setImage( f22_arg0.iconMaterial )
		f22_arg0:addElement( f22_arg0.icon )
	end
	local f22_local0 = CoD.CreateState( 0, 4, 0, 4 + CoD.TextSettings.BodyFont24.Height, CoD.AnchorTypes.BottomLeftRight )
	f22_local0.font = CoD.TextSettings.BodyFont24.Font
	f22_local0.alignment = LUI.Alignment.Center
	f22_local0.alpha = 0
	f22_arg0.title = LUI.UIText.new( f22_local0 )
	f22_arg0.titleText = f22_arg1
	f22_arg0.title:setText( f22_arg0.titleText )
	f22_arg0.title:registerAnimationState( "button_over", {
		color = Colors.generic_button_text_focus_color,
		alpha = 1
	} )
	f22_arg0.title:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
	f22_local0 = CoD.CreateState( 5, -CoD.TextSettings.BodyFontSmall.Height - 4, 0, -4, CoD.AnchorTypes.TopLeftRight )
	f22_local0.font = CoD.TextSettings.BodyFontSmall.Font
	f22_local0.alignment = LUI.Alignment.Center
	f22_local0.alpha = 0
	f22_arg0.opacityText = LUI.UIText.new( f22_local0 )
	f22_arg0.opacityText:registerAnimationState( "button_over", {
		color = Colors.generic_button_text_focus_color,
		alpha = 1
	} )
	f22_arg0.opacityText:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
	LUI.UIButton.SetupElement( f22_arg0.title )
	LUI.UIButton.SetupElement( f22_arg0.opacityText )
	f22_arg0:addElement( f22_arg0.title )
	f22_arg0:addElement( f22_arg0.opacityText )
	if f22_arg0.border then
		f22_arg0.border:close()
	end
	if f22_arg0.highlightedborder then
		f22_arg0.highlightedborder:close()
	end
	CoD.EmblemEditor.SetupButton( f22_arg0 )
	f22_arg0.rightArrow = LUI.UIImage.new()
	f22_arg0.rightArrow:setLeftRight( false, true, -10, CoD.EmblemEditor.ArrowSize - 10 )
	f22_arg0.rightArrow:setTopBottom( false, false, -CoD.EmblemEditor.ArrowSize / 2, CoD.EmblemEditor.ArrowSize / 2 )
	f22_arg0.rightArrow:setRGB( Colors.orange.r, Colors.orange.g, Colors.orange.b )
	f22_arg0.rightArrow:setImage( RegisterMaterial( "ui_arrow_right" ) )
	f22_arg0:addElement( f22_arg0.rightArrow )
	f22_arg0.rightArrow:hide()
	f22_arg0.leftArrow = LUI.UIImage.new()
	f22_arg0.leftArrow:setLeftRight( true, false, -CoD.EmblemEditor.ArrowSize + 10, 10 )
	f22_arg0.leftArrow:setTopBottom( false, false, -CoD.EmblemEditor.ArrowSize / 2, CoD.EmblemEditor.ArrowSize / 2 )
	f22_arg0.leftArrow:setRGB( Colors.orange.r, Colors.orange.g, Colors.orange.b )
	f22_arg0.leftArrow:setImage( RegisterMaterial( "ui_arrow_left" ) )
	f22_arg0:addElement( f22_arg0.leftArrow )
	f22_arg0.leftArrow:hide()
end

CoD.EmblemEditor.LayerCard_Gamepad_Button = function ( f23_arg0, f23_arg1 )
	
end

CoD.EmblemEditor.EmblemEditorCarouselCardGainFocus = function ( f24_arg0, f24_arg1 )
	CoD.CardCarousel.CardGainFocus( f24_arg0, f24_arg1 )
end

CoD.EmblemEditor.AddCarousels = function ( f25_arg0, f25_arg1 )
	local f25_local0 = f25_arg0:addCardCarousel( "", true )
	f25_local0:registerEventHandler( "card_gain_focus", CoD.EmblemEditor.EmblemEditorCarouselCardGainFocus )
	for f25_local1 = 1, CoD.EmblemEditor.TotalLayers, 1 do
		local f25_local4 = f25_local1
		local f25_local5 = f25_local0:addNewCard( "layerCardID" .. f25_local4 )
		f25_local5:registerEventHandler( "fade_card", CoD.EmblemEditor.FadeCard )
		f25_local5:registerEventHandler( "undo_fade_card", CoD.EmblemEditor.UndoFadeCard )
		f25_local5:registerEventHandler( "show_arrows", CoD.EmblemEditor.ShowArrows )
		f25_local5:registerEventHandler( "hide_arrows", CoD.EmblemEditor.HideArrows )
		f25_local5:registerEventHandler( "fade_out_arrows", CoD.EmblemEditor.FadeOutArrows )
		CoD.EmblemEditor.SetupCarouselCard( f25_local5, Engine.Localize( "MENU_EMBLEM_LAYER_NUMBER", f25_local4, CoD.EmblemEditor.TotalLayers ) )
		f25_local5.popup = f25_arg0.popup
		f25_local5.controller = f25_arg1
		local f25_local6 = CoD.CreateState( -10, -20, 30, 20, CoD.AnchorTypes.None )
		f25_local6.material = RegisterMaterial( "s1_cac_bg_plus_tileable" )
		f25_local6.alpha = 1
		f25_local6.alignment = LUI.Alignment.Center
		f25_local5.emptyLayerImage = LUI.UIElement.new( f25_local6 )
		f25_local5.emptyLayerImage:registerAnimationState( "hidden", {
			alpha = 0
		} )
		f25_local5.emptyLayerImage:setupTiles( 300 )
		f25_local5.emptyLayerImage:setTileVertically( true )
		f25_local5.emptyLayerImage:setTileHorizontally( true )
		f25_local5.layerImage = LUI.UIElement.new()
		f25_local5.layerImage:setLeftRight( false, false, -45, 45 )
		f25_local5.layerImage:setTopBottom( false, false, -45, 45 )
		f25_local5.layerImage.alignment = LUI.Alignment.Center
		f25_local6 = CoD.CreateState( -22, -22, -2, -2, CoD.AnchorTypes.BottomRight )
		f25_local6.material = RegisterMaterial( "link_icon" )
		f25_local6.alpha = 0
		f25_local5.linkedIcon = LUI.UIImage.new( f25_local6 )
		f25_local5.linkedIcon:registerAnimationState( "linked", {
			alpha = 1
		} )
		local f25_local7 = function ( f26_arg0, f26_arg1 )
			local f26_local0 = Engine.EmblemIsLayerLinked( f25_local4 - 1 )
			local f26_local1 = f26_arg0
			local f26_local2 = f26_arg0.animateToState
			local f26_local3
			if f26_local0 then
				f26_local3 = "linked"
				if not f26_local3 then
				
				else
					f26_local2( f26_local1, f26_local3 )
				end
			end
			f26_local3 = "default"
		end
		
		f25_local5.linkedIcon:registerEventHandler( "update_link_icons", f25_local7 )
		f25_local7( f25_local5.linkedIcon, {} )
		local f25_local8 = Engine.GetSelectedLayerIconID( f25_arg1, f25_local4 - 1 )
		if f25_local8 ~= CoD.EmblemEditor.EMBLEMS_INVALID_ICON_ID then
			f25_local5.layerImage:setupEmblemSelector( f25_local8, f25_local4 - 1 )
			f25_local5.emptyLayerImage:animateToState( "hidden", 0 )
		end
		f25_local5:addElement( f25_local5.layerImage )
		f25_local5:addElement( f25_local5.emptyLayerImage )
		f25_local5:addElement( f25_local5.linkedIcon )
	end
end

CoD.EmblemEditor.FadeCard = function ( f27_arg0, f27_arg1 )
	f27_arg0.highlight:hide()
	f27_arg0.highlight:registerAnimationState( "button_over", {
		alpha = 0
	} )
	if f27_arg0.cardIndex == f27_arg1.selectedCardIndex then
		f27_arg0:setAlpha( 1 )
	else
		f27_arg0:setAlpha( 0.15 )
	end
end

CoD.EmblemEditor.UndoFadeCard = function ( f28_arg0, f28_arg1 )
	f28_arg0:show()
	f28_arg0.highlight:registerAnimationState( "button_over", {
		alpha = 1
	} )
	if f28_arg0.cardIndex == f28_arg1.selectedCardIndex then
		f28_arg0.highlight:show()
	end
end

CoD.EmblemEditor.ShowArrows = function ( f29_arg0, f29_arg1 )
	if f29_arg0.cardIndex == f29_arg1.selectedCardIndex then
		if f29_arg1.direction == "left" then
			f29_arg0.leftArrow:show()
		else
			f29_arg0.rightArrow:show()
		end
		if f29_arg0.cardIndex == 1 then
			f29_arg0.leftArrow:hide()
		elseif f29_arg0.cardIndex == CoD.EmblemEditor.TotalLayers then
			f29_arg0.rightArrow:hide()
		end
		local f29_local0 = f29_arg0:getChildById( "LUITimer" )
		if f29_local0 ~= nil then
			LUI.UITimer.Reset( f29_local0 )
		else
			f29_arg0:addElement( LUI.UITimer.new( CoD.EmblemEditor.ArrowDisplayTime, {
				name = "fade_out_arrows",
				controller = f29_arg1.controller
			}, nil, false ) )
		end
	else
		f29_arg0.rightArrow:hide()
		f29_arg0.leftArrow:hide()
	end
end

CoD.EmblemEditor.HideArrows = function ( f30_arg0, f30_arg1 )
	f30_arg0.rightArrow:hide()
	f30_arg0.leftArrow:hide()
end

CoD.EmblemEditor.FadeOutArrows = function ( f31_arg0, f31_arg1 )
	f31_arg0.leftArrow:hide()
	f31_arg0.rightArrow:hide()
end

CoD.EmblemEditor.AddLayersCarousel = function ( f32_arg0, f32_arg1 )
	local f32_local0 = CoD.CardCarouselList.new( nil, f32_arg1, CoD.EmblemEditor.ItemWidth, CoD.EmblemEditor.ItemHeight, CoD.EmblemEditor.HighlightedItemWidth, CoD.EmblemEditor.HighlightedItemHeight )
	f32_local0.cardCarouselSize = CoD.EmblemEditor.HighlightedItemHeight
	f32_arg0.cardCarouselList = f32_local0
	f32_local0:setLeftRight( true, true, GenericMenuDims.MenuStartX, 0 )
	f32_local0:setTopBottom( false, true, -230, -110 )
	f32_arg0:addElement( f32_local0 )
	f32_local0.popup = f32_arg0
	f32_local0:registerEventHandler( "gamepad_button", CoD.EmblemEditor.EditorHandleGamepadLayerSelection )
	f32_local0:registerEventHandler( "popup_active", CoD.EmblemEditor.EditorPopupActive )
	f32_local0:registerEventHandler( "popup_inactive", CoD.EmblemEditor.EditorPopupInactive )
	CoD.EmblemEditor.AddCarousels( f32_local0, f32_arg1 )
	if CoD.EmblemEditor.CurrentCarouselInfo then
		f32_local0:setInitialCarousel( CoD.EmblemEditor.CurrentCarouselInfo.carouselIndex, CoD.EmblemEditor.CurrentCarouselInfo.cardIndex )
	end
	f32_local0:focusCurrentCardCarousel( f32_arg1 )
end

CoD.EmblemEditor.EditorHandleDpadLeftRight = function ( f33_arg0, f33_arg1 )
	if f33_arg1.qualifier ~= "dpad" then
		return 
	elseif CoD.isPC and not Engine.IsGamepadEnabled() and not f33_arg1.dummy then
		return 
	else
		CoD.CardCarouselList.Gamepad_Button( f33_arg0, f33_arg1 )
	end
end

CoD.EmblemEditor.EditorHandleGamepadLayerSelection = function ( f34_arg0, f34_arg1 )
	if f34_arg0.popupActive then
		return 
	end
	local f34_local0 = f34_arg0.cardCarousels[1].m_isActive
	local f34_local1
	if f34_arg1.qualifier ~= "dpad" and f34_arg1.qualifier ~= "keyboard" then
		f34_local1 = false
	else
		f34_local1 = true
	end
	if f34_arg1.down and f34_local1 and f34_arg1.button == "up" and f34_local0 then
		CoD.EmblemEditor.ToggleLayerLink( f34_arg0:getParent(), f34_arg1 )
	elseif f34_arg1.down and f34_local1 and f34_arg1.button == "down" and f34_local0 then
		CoD.EmblemEditor.UnlinkAllLayers( f34_arg0:getParent(), f34_arg1 )
	else
		CoD.CardCarouselList.Gamepad_Button( f34_arg0, f34_arg1 )
	end
end

CoD.EmblemEditor.EditorPopupActive = function ( f35_arg0, f35_arg1 )
	f35_arg0.popupActive = true
end

CoD.EmblemEditor.EditorPopupInactive = function ( f36_arg0, f36_arg1 )
	f36_arg0.popupActive = nil
end

CoD.EmblemEditor.EditLayerIcon = function ( f37_arg0, f37_arg1 )
	CoD.EmblemEditor.IsEditorModeActive = true
	if f37_arg0.cardCarouselList.leftButtonRepeater then
		f37_arg0.cardCarouselList.leftButtonRepeater:cancelRepetition()
	end
	if f37_arg0.cardCarouselList.rightButtonRepeater then
		f37_arg0.cardCarouselList.rightButtonRepeater:cancelRepetition()
	end
	f37_arg0.cardCarouselList:registerEventHandler( "gamepad_button", CoD.EmblemEditor.EditorHandleDpadLeftRight )
	f37_arg0.emblemPane:processEvent( {
		name = "gain_focus"
	} )
	local f37_local0 = CoD.EmblemEditor.GetSelectedCardIndex( f37_arg0 )
	Engine.ExecNow( "emblemCopyLayer " .. f37_local0 - 1 )
	CoD.EmblemEditor.PulseSelectedEmblem( f37_arg0, f37_arg1.controller, f37_local0 - 1 )
	Engine.ExecNow( "emblemBeginEdit" )
	CoD.EmblemEditor.EmblemPaneSelected( f37_arg0, true )
	CoD.EmblemEditor.ClearAllInput( f37_arg0 )
	CoD.EmblemEditor.AddEmblemEditorButtons( f37_arg0, f37_arg1.controller )
	CoD.EmblemEditor.ClipboardWidgetVisibility( f37_arg0, 0 )
	f37_arg0.clipboardWidgetButtonPromptList:removeAllChildren()
	f37_arg0.offensiveEmblemText:hide()
	if CoD.EmblemEditor.GridLinesVisible then
		f37_arg0.emblemEditorGrid:show()
	end
	CoD.EmblemEditor.SetScaleMode( f37_arg0, f37_arg1.controller, CoD.EmblemEditor.EMBLEM_FIXED_SCALE )
	f37_arg0.cardCarouselList:dispatchEventToChildren( {
		name = "fade_card",
		controller = f37_arg1.controller,
		selectedCardIndex = f37_local0
	} )
	if not Engine.IsConsoleGame() then
		f37_arg0.m_editLayerMode = true
		f37_arg0.cardCarouselList:setHandleMouse( false )
		f37_arg0.cardCarouselList.cardCarousels[1].m_isActive = false
		f37_arg0.emblemPane.m_editMode = true
	end
end

CoD.EmblemEditor.FinishEditLayerIcon = function ( f38_arg0, f38_arg1 )
	CoD.EmblemEditor.IsEditorModeActive = false
	f38_arg0.cardCarouselList:registerEventHandler( "gamepad_button", CoD.EmblemEditor.EditorHandleGamepadLayerSelection )
	f38_arg0.cardCarouselList:registerEventHandler( "popup_active", CoD.EmblemEditor.EditorPopupActive )
	f38_arg0.cardCarouselList:registerEventHandler( "popup_inactive", CoD.EmblemEditor.EditorPopupInactive )
	f38_arg0.emblemPane:processEvent( {
		name = "lose_focus"
	} )
	Engine.ExecNow( "emblemEndEdit" )
	CoD.EmblemEditor.EmblemPaneSelected( f38_arg0, false )
	f38_arg0.buttonPromptList:removeAllChildren()
	CoD.EmblemEditor.ClearAllInput( f38_arg0 )
	CoD.EmblemEditor.AddEmblemMenuButtons( f38_arg0 )
	f38_arg0.emblemEditorGrid:hide()
	f38_arg0.offensiveEmblemText:show()
	CoD.EmblemEditor.SetScaleMode( f38_arg0, f38_arg1.controller, CoD.EmblemEditor.EMBLEM_FIXED_SCALE )
	local f38_local0 = CoD.EmblemEditor.GetSelectedCardIndex( f38_arg0 )
	f38_arg0.cardCarouselList:dispatchEventToChildren( {
		name = "undo_fade_card",
		controller = f38_arg1.controller,
		selectedCardIndex = f38_local0
	} )
	f38_arg0.cardCarouselList:dispatchEventToChildren( {
		name = "hide_arrows",
		controller = f38_arg1.controller,
		selectedCardIndex = f38_local0
	} )
	local f38_local1 = CoD.EmblemEditor.GetSelectedCardIndex( f38_arg0 )
	if not Engine.IsConsoleGame() then
		f38_arg0.m_editLayerMode = false
		f38_arg0.cardCarouselList:setHandleMouse( true )
		f38_arg0.cardCarouselList.cardCarousels[1].m_isActive = true
		f38_arg0.emblemPane.m_editMode = false
	end
end

CoD.EmblemEditor.ChooseLayerIcon = function ( f39_arg0, f39_arg1 )
	local f39_local0 = CoD.CardCarouselList.GetSelectedCarousel( f39_arg0.cardCarouselList )
	CoD.EmblemEditor.CurrentCarouselInfo = CoD.CardCarousel.GetCurrentCarouselInfo( CoD.CardCarousel.GetCardByIndex( f39_arg0.cardCarouselList.cardCarousels[f39_local0], CoD.CardCarousel.GetSelectedCardIndex( f39_arg0.cardCarouselList.cardCarousels[f39_local0] ) ) )
	LUI.FlowManager.RequestAddMenu( f39_arg0, "emblem_editor_icon_selector", f39_arg1.controller, f39_arg1.controller )
end

CoD.EmblemEditor.ClearLayer = function ( f40_arg0, f40_arg1 )
	Engine.ExecNow( "emblemClear" )
	local f40_local0 = CoD.CardCarouselList.GetSelectedCarousel( f40_arg0.cardCarouselList )
	local f40_local1 = CoD.CardCarousel.GetSelectedCardIndex( f40_arg0.cardCarouselList.cardCarousels[f40_local0] )
	local f40_local2 = CoD.CardCarousel.GetCardByIndex( f40_arg0.cardCarouselList.cardCarousels[f40_local0], f40_local1 )
	Engine.ExecNow( "emblemUnlinkLayer " .. f40_local1 - 1 )
	CoD.EmblemEditor.UpdateLayerButtons( f40_local2, f40_arg1.controller )
end

CoD.EmblemEditor.ToggleLayerLink = function ( f41_arg0, f41_arg1 )
	local f41_local0 = CoD.EmblemEditor.GetSelectedCardIndex( f41_arg0 ) - 1
	if Engine.EmblemIsLayerLinked( f41_local0 ) then
		Engine.ExecNow( "emblemUnlinkLayer " .. f41_local0 )
	else
		Engine.ExecNow( "emblemLinkLayer " .. f41_local0 )
	end
	Engine.PlaySound( CoD.SFX.MouseClick )
	CoD.EmblemEditor.UpdateLayerButtons( CoD.EmblemEditor.GetSelectedCard( f41_arg0 ), f41_arg1.controller )
	f41_arg0:processEvent( {
		name = "update_link_icons",
		immediate = true
	} )
end

CoD.EmblemEditor.UnlinkAllLayers = function ( f42_arg0, f42_arg1 )
	Engine.ExecNow( "emblemUnlinkAllLayers" )
	Engine.PlaySound( CoD.SFX.MouseClick )
	local f42_local0 = CoD.EmblemEditor.GetSelectedCard( f42_arg0 )
	CoD.EmblemEditor.UpdateLayerButtons( f42_local0, f42_local0.controller )
	f42_arg0:processEvent( {
		name = "update_link_icons",
		immediate = true
	} )
end

CoD.EmblemEditor.AddEmblemEditorButtons = function ( f43_arg0, f43_arg1 )
	local f43_local0 = CoD.EmblemEditor.GetSelectedCardIndex( f43_arg0 ) - 1
	CoD.EmblemEditor.SetScaleButtonPromptText( f43_arg0, f43_arg1 )
	CoD.EmblemEditor.addRightButtonPrompt( f43_arg0, "button_secondary", "MENU_BACK", CoD.EmblemEditor.EditorCommitChanges )
	CoD.EmblemEditor.addRightButtonPrompt( f43_arg0, "button_alt1", "MENU_EMBLEM_LAYER_OPTIONS", CoD.EmblemEditor.OpenLayerOptionsPopup )
	if not CoD.isPC or Engine.IsGamepadEnabled() then
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.moveImage )
		local f43_local1 = Engine.EmblemIsLayerLinked( f43_local0 )
		if not f43_local1 then
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.scaleImage )
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.rotateLayer )
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.flipImage )
		end
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.toggleOutline )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.changeLayerOrder )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.editLayerColor )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.opacityButtonPrompt )
		if not f43_local1 then
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.toggleScaleMode )
		end
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.layerleft )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.layerright )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.increaseOpacity )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.decreaseOpacity )
	elseif CoD.isPC then
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.moveImage_kbm )
		if not Engine.EmblemIsLayerLinked( f43_local0 ) then
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.fixedScaleImage_kbm )
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.scaleImage_kbm )
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.rotateImage_kbm )
			CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.flipImage )
		end
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.toggleOutline )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.layerdown_kbm )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.layerup_kbm )
		CoD.EmblemEditor.addButtonPrompt( f43_arg0, f43_arg0.editLayerColor )
	end
end

CoD.EmblemEditor.AddEmblemMenuButtons = function ( f44_arg0 )
	CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_secondary", "MENU_BACK", CoD.EmblemEditor.SaveEmblemConfirmation )
	CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_action", "MENU_EMBLEM_EDIT_LAYER", CoD.EmblemEditor.EditLayerIcon )
	if not Engine.EmblemIsLayerLinked( CoD.EmblemEditor.GetSelectedCardIndex( f44_arg0 ) - 1 ) then
		CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_alt2", "MENU_EMBLEM_CHANGE_EMBLEM", CoD.EmblemEditor.ChooseLayerIcon )
	end
	CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_alt1", "MENU_EMBLEM_CLEAR_LAYER", CoD.EmblemEditor.OpenClearLayerPopup )
	CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_select", "MENU_EMBLEM_LAYER_COPY", CoD.EmblemEditor.CopySelectedLayer )
	CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_dpad_up", "LUA_MP_FRONTEND_LINK_UNLINK_LAYER", CoD.EmblemEditor.ToggleLayerLink )
	CoD.EmblemEditor.addRightButtonPrompt( f44_arg0, "button_dpad_down", "LUA_MP_FRONTEND_UNLINK_ALL_LAYERS", CoD.EmblemEditor.UnlinkAllLayers )
end

CoD.EmblemEditor.AddEmblemMenuNewLayerButtons = function ( f45_arg0 )
	CoD.EmblemEditor.addRightButtonPrompt( f45_arg0, "button_secondary", "MENU_BACK", CoD.EmblemEditor.SaveEmblemConfirmation )
	CoD.EmblemEditor.addRightButtonPrompt( f45_arg0, "button_action", "MENU_EMBLEM_CHOOSE_EMBLEM", CoD.EmblemEditor.ChooseLayerIcon )
end

CoD.EmblemEditor.GetSelectedCard = function ( f46_arg0 )
	local f46_local0 = CoD.CardCarouselList.GetSelectedCarousel( f46_arg0.cardCarouselList )
	return CoD.CardCarousel.GetCardByIndex( f46_arg0.cardCarouselList.cardCarousels[f46_local0], CoD.CardCarousel.GetSelectedCardIndex( f46_arg0.cardCarouselList.cardCarousels[f46_local0] ) )
end

CoD.EmblemEditor.EditorCommitChanges = function ( f47_arg0, f47_arg1 )
	CoD.EmblemEditor.FinishEditLayerIcon( f47_arg0, f47_arg1 )
end

CoD.EmblemEditor.FlipImage = function ( f48_arg0, f48_arg1 )
	if not Engine.EmblemIsLayerLinked( CoD.EmblemEditor.GetSelectedCardIndex( f48_arg0 ) - 1 ) then
		Engine.ExecNow( "emblemToggleFlip" )
	end
end

CoD.EmblemEditor.ControllerChanged = function ( f49_arg0, f49_arg1 )
	if CoD.isWIIU then
		if UIExpression.GetControllerType( controller ) == "remote" then
			f49_arg0.scaleImage.prompt = Engine.Localize( "MENU_EMBLEM_LAYER_SCALE_BUTTON_WIIU_REMOTE" )
		else
			f49_arg0.scaleImage.prompt = Engine.Localize( "MENU_EMBLEM_LAYER_SCALE_BUTTON_WIIU" )
		end
		f49_arg0.scaleImage.buttonImage:setText( f49_arg0.scaleImage.prompt )
		f49_arg0.scaleImage.forceMeasureButtonWidth = true
		CoD.ButtonPrompt.ResizeButtonPrompt( f49_arg0.scaleImage )
	end
end

CoD.EmblemEditor.ResetLayer = function ( f50_arg0, f50_arg1 )
	Engine.ExecNow( "emblemRevertLayerChanges " .. CoD.EmblemEditor.GetSelectedCardIndex( f50_arg0 ) - 1 )
end

CoD.EmblemEditor.ToggleGridLines = function ( f51_arg0, f51_arg1 )
	if f51_arg1.state == 1 then
		CoD.EmblemEditor.GridLinesVisible = true
		f51_arg0.emblemEditorGrid:show()
	elseif f51_arg1.state == 0 then
		CoD.EmblemEditor.GridLinesVisible = false
		f51_arg0.emblemEditorGrid:hide()
	end
end

CoD.EmblemEditor.ToggleOutline = function ( f52_arg0, f52_arg1 )
	Engine.ExecNow( "emblemToggleOutline" )
end

CoD.EmblemEditor.SaveEmblemConfirmation = function ( f53_arg0, f53_arg1 )
	if Engine.IsEmblemEmpty( f53_arg1.controller ) then
		f53_arg0:processEvent( {
			name = "exit_emblem_editor",
			controller = f53_arg1.controller
		} )
		CoD.EmblemEditor.CurrentCarouselInfo = nil
	else
		LUI.FlowManager.RequestPopupMenu( f53_arg0, "SaveEmblemConfirmationPopup", true, f53_arg1.controller )
	end
end

CoD.EmblemEditor.OpenLayerOptionsPopup = function ( f54_arg0, f54_arg1 )
	LUI.FlowManager.RequestPopupMenu( f54_arg0, "LayerOptionsPopup", true, f54_arg1.controller )
end

CoD.EmblemEditor.OpenClearLayerPopup = function ( f55_arg0, f55_arg1 )
	LUI.FlowManager.RequestPopupMenu( f55_arg0, "ClearLayerPopup", true, f55_arg1.controller )
end

CoD.EmblemEditor.LayerLeft = function ( f56_arg0, f56_arg1 )
	Engine.ExecNow( "emblemMoveLayerRelative " .. -1 )
	f56_arg0:registerEventHandler( "defer_layer_left", function ( element, event )
		CoD.EmblemEditor.DeferredLayerLeft( f56_arg0, f56_arg1 )
	end )
	f56_arg0:dispatchEventToRoot( {
		name = "defer_layer_left"
	} )
end

CoD.EmblemEditor.DeferredLayerLeft = function ( f58_arg0, f58_arg1 )
	local f58_local0 = CoD.CardCarouselList.GetSelectedCarousel( f58_arg0.cardCarouselList )
	local f58_local1 = CoD.CardCarousel.GetSelectedCardIndex( f58_arg0.cardCarouselList.cardCarousels[f58_local0] )
	CoD.EmblemEditor.UpdateLayers( CoD.CardCarousel.GetCardByIndex( f58_arg0.cardCarouselList.cardCarousels[f58_local0], f58_local1 ), f58_arg1.controller )
	if f58_local1 > 1 then
		CoD.EmblemEditor.UpdateLayers( CoD.CardCarousel.GetCardByIndex( f58_arg0.cardCarouselList.cardCarousels[f58_local0], f58_local1 - 1 ), f58_arg1.controller )
	end
	CoD.EmblemEditor.LayerMovementDirection = "left"
	f58_arg0.cardCarouselList:processEvent( {
		name = "gamepad_button",
		button = "left",
		down = true,
		qualifier = "dpad",
		dummy = true
	} )
	f58_arg0.cardCarouselList:processEvent( {
		name = "gamepad_button",
		button = "left",
		down = false,
		qualifier = "dpad",
		dummy = true
	} )
end

CoD.EmblemEditor.LayerRight = function ( f59_arg0, f59_arg1 )
	Engine.ExecNow( "emblemMoveLayerRelative " .. 1 )
	f59_arg0:registerEventHandler( "defer_layer_right", function ( element, event )
		CoD.EmblemEditor.DeferredLayerRight( f59_arg0, f59_arg1 )
	end )
	f59_arg0:dispatchEventToRoot( {
		name = "defer_layer_right"
	} )
end

CoD.EmblemEditor.DeferredLayerRight = function ( f61_arg0, f61_arg1 )
	local f61_local0 = CoD.CardCarouselList.GetSelectedCarousel( f61_arg0.cardCarouselList )
	local f61_local1 = CoD.CardCarousel.GetSelectedCardIndex( f61_arg0.cardCarouselList.cardCarousels[f61_local0] )
	CoD.EmblemEditor.UpdateLayers( CoD.CardCarousel.GetCardByIndex( f61_arg0.cardCarouselList.cardCarousels[f61_local0], f61_local1 ), f61_arg1.controller )
	if f61_local1 < CoD.EmblemEditor.TotalLayers then
		CoD.EmblemEditor.UpdateLayers( CoD.CardCarousel.GetCardByIndex( f61_arg0.cardCarouselList.cardCarousels[f61_local0], f61_local1 + 1 ), f61_arg1.controller )
	end
	CoD.EmblemEditor.LayerMovementDirection = "right"
	f61_arg0.cardCarouselList:processEvent( {
		name = "gamepad_button",
		button = "right",
		down = true,
		qualifier = "dpad",
		dummy = true
	} )
	f61_arg0.cardCarouselList:processEvent( {
		name = "gamepad_button",
		button = "right",
		down = false,
		qualifier = "dpad",
		dummy = true
	} )
end

CoD.EmblemEditor.CopySelectedLayer = function ( f62_arg0, f62_arg1 )
	Engine.ExecNow( "emblemCopyLayer " .. CoD.EmblemEditor.GetSelectedCardIndex( f62_arg0 ) - 1 )
	CoD.EmblemEditor.ClipboardWidgetVisibility( f62_arg0, 1 )
	f62_arg0:addClipboardButtonPrompt( f62_arg0.pasteLayerButton )
end

CoD.EmblemEditor.GetSelectedCardIndex = function ( f63_arg0 )
	return CoD.CardCarousel.GetSelectedCardIndex( f63_arg0.cardCarouselList.cardCarousels[CoD.CardCarouselList.GetSelectedCarousel( f63_arg0.cardCarouselList )] )
end

CoD.EmblemEditor.UpdateOpacityText = function ( f64_arg0 )
	local f64_local0 = Engine.GetSelectedLayerColor( f64_arg0.controller )
	if f64_arg0.opacityText then
		f64_arg0.opacityText:setText( Engine.Localize( "MENU_EMBLEM_LAYER_OPACITY_VALUE", LUI.Round( f64_local0.alpha * 100 ) ) )
	end
end

CoD.EmblemEditor.PasteSelectedLayer = function ( f65_arg0, f65_arg1 )
	local f65_local0 = CoD.CardCarouselList.GetSelectedCarousel( f65_arg0.cardCarouselList )
	local f65_local1 = CoD.CardCarousel.GetSelectedCardIndex( f65_arg0.cardCarouselList.cardCarousels[f65_local0] )
	Engine.ExecNow( "emblemPasteLayer " .. f65_local1 - 1 )
	local f65_local2 = CoD.CardCarousel.GetCardByIndex( f65_arg0.cardCarouselList.cardCarousels[f65_local0], f65_local1 )
	CoD.EmblemEditor.UpdateOpacityText( f65_local2 )
	CoD.EmblemEditor.UpdateLayerButtons( f65_local2, controller )
end

CoD.EmblemEditor.EditLayerColor = function ( f66_arg0, f66_arg1 )
	f66_arg0.cardCarouselList.m_inputDisabled = true
	f66_arg0.emblemPane.m_editMode = false
	CoD.EmblemEditor.EmblemPaneSelected( f66_arg0, false )
	CoD.EmblemEditor.ClearAllInput( f66_arg0 )
	f66_arg0.cardCarouselList:dispatchEventToChildren( {
		name = "hide_arrows",
		controller = f66_arg1.controller,
		selectedCardIndex = CoD.EmblemEditor.GetSelectedCardIndex( f66_arg0 )
	} )
	CoD.EmblemEditorColors.CreateWindow( f66_arg0, f66_arg1.controller )
	CoD.EmblemEditorColors.CreateFavsWindow( f66_arg0, f66_arg1.controller )
	if CoD.EmblemEditorColors.FavoriteFocus then
		CoD.EmblemEditorColors.ToggleFocus( f66_arg0, f66_arg1 )
	end
end

CoD.EmblemEditor.CreateEmblemEditorControls = function ( f67_arg0 )
	f67_arg0.moveImage = CoD.EmblemEditor.NewButtonPrompt( "emblem_move", Engine.Localize( "MENU_EMBLEM_MOVE_EMBLEM" ) )
	f67_arg0.scaleImage = CoD.EmblemEditor.NewButtonPrompt( "emblem_scale", Engine.Localize( "MENU_EMBLEM_FIXED_SCALE" ) )
	f67_arg0:registerEventHandler( "controller_changed", CoD.EmblemEditor.ControllerChanged )
	f67_arg0.toggleScaleMode = CoD.EmblemEditor.NewButtonPrompt( "right_stick_pressed", "", f67_arg0, "button_prompt_rightstickpressed" )
	f67_arg0:registerEventHandler( "button_prompt_rightstickpressed", CoD.EmblemEditor.ToggleScaleMode )
	f67_arg0.rotateLayer = CoD.EmblemEditor.NewButtonPrompt( "rotate_layer", Engine.Localize( "MENU_EMBLEM_LAYER_ROTATE_BUTTON" ), f67_arg0 )
	CoD.EmblemEditor.AddOpacityButtonPrompts( f67_arg0 )
	f67_arg0.flipImage = CoD.EmblemEditor.NewButtonPrompt( "button_select", Engine.Localize( "MENU_EMBLEM_FLIP" ), f67_arg0, "button_prompt_flip", nil, "F" )
	f67_arg0:registerEventHandler( "button_prompt_flip", CoD.EmblemEditor.FlipImage )
	f67_arg0.editLayerColor = CoD.EmblemEditor.NewButtonPrompt( "button_alt2", Engine.Localize( "MENU_EMBLEM_COLOR_PICKER" ), f67_arg0, "button_prompt_editLayerColor", nil, "R" )
	f67_arg0:registerEventHandler( "button_prompt_editLayerColor", CoD.EmblemEditor.EditLayerColor )
	f67_arg0.toggleOutline = CoD.EmblemEditor.NewButtonPrompt( "button_start", Engine.Localize( "MENU_EMBLEM_OUTLINE" ), f67_arg0, "button_prompt_toggleOutline" )
	f67_arg0:registerEventHandler( "button_prompt_toggleOutline", CoD.EmblemEditor.ToggleOutline )
	f67_arg0.changeLayerOrder = CoD.EmblemEditor.NewButtonPrompt( "dpad_lr", Engine.Localize( "MENU_CHANGE_EMBLEM_LAYER_ORDER" ) )
	f67_arg0.layerleft = CoD.EmblemEditor.NewButtonPrompt( "left", "", f67_arg0, "button_prompt_layerleft", "dpad" )
	f67_arg0:registerEventHandler( "button_prompt_layerleft", CoD.EmblemEditor.LayerLeft )
	f67_arg0.layerright = CoD.EmblemEditor.NewButtonPrompt( "right", "", f67_arg0, "button_prompt_layerright", "dpad" )
	f67_arg0:registerEventHandler( "button_prompt_layerright", CoD.EmblemEditor.LayerRight )
end

CoD.EmblemEditor.CreateEmblemEditorControlsKBM = function ( f68_arg0 )
	f68_arg0.rotateImage_kbm = CoD.EmblemEditor.NewButtonPrompt( "", Engine.Localize( "PLATFORM_EMBLEM_ROTATE_LAYER_KBM" ), nil )
	f68_arg0.moveImage_kbm = CoD.EmblemEditor.NewButtonPrompt( "", Engine.Localize( "PLATFORM_EMBLEM_MOVE_LAYER_KBM" ), nil )
	f68_arg0.scaleImage_kbm = CoD.EmblemEditor.NewButtonPrompt( "", Engine.Localize( "PLATFORM_EMBLEM_SCALE_LAYER_KBM" ), nil )
	f68_arg0.fixedScaleImage_kbm = CoD.EmblemEditor.NewButtonPrompt( "", Engine.Localize( "PLATFORM_EMBLEM_UNIFORM_SCALE_LAYER_KBM" ), nil )
	f68_arg0.layerdown_kbm = CoD.EmblemEditor.NewButtonPrompt( "shoulderl", Engine.Localize( "PLATFORM_EMBLEM_LAYER_DOWN_KBM" ), f68_arg0, "button_prompt_layerdown", nil, "A" )
	f68_arg0:registerEventHandler( "button_prompt_layerdown", CoD.EmblemEditor.LayerLeft )
	f68_arg0.layerup_kbm = CoD.EmblemEditor.NewButtonPrompt( "shoulderr", Engine.Localize( "PLATFORM_EMBLEM_LAYER_UP_KBM" ), f68_arg0, "button_prompt_layerup", nil, "D" )
	f68_arg0:registerEventHandler( "button_prompt_layerup", CoD.EmblemEditor.LayerRight )
end

CoD.EmblemEditor.EmblemPane_ScaleUpDown = function ( f69_arg0, f69_arg1 )
	if f69_arg1.qualifier == "mousewheel" and f69_arg0.m_editMode then
		local f69_local0 = 0.02
		if f69_arg1.button == "up" then
			Engine.ExecNow( "emblemScale " .. f69_local0 .. " " .. f69_local0 )
		else
			Engine.ExecNow( "emblemScale " .. -f69_local0 .. " " .. -f69_local0 )
		end
	end
end

CoD.EmblemEditor.CreateAllButtonPrompts = function ( f70_arg0 )
	CoD.EmblemEditor.CreateEmblemEditorControls( f70_arg0 )
	if CoD.isPC then
		CoD.EmblemEditor.CreateEmblemEditorControlsKBM( f70_arg0 )
	end
end

CoD.EmblemEditor.DecreaseOpacity = function ( f71_arg0, f71_arg1 )
	Engine.ExecNow( "emblemDecreaseOpacity" )
	CoD.EmblemEditor.UpdateOpacityText( CoD.EmblemEditor.GetSelectedCard( f71_arg0 ) )
end

CoD.EmblemEditor.IncreaseOpacity = function ( f72_arg0, f72_arg1 )
	Engine.ExecNow( "emblemIncreaseOpacity" )
	CoD.EmblemEditor.UpdateOpacityText( CoD.EmblemEditor.GetSelectedCard( f72_arg0 ) )
end

CoD.EmblemEditor.AddOpacityButtonPrompts = function ( f73_arg0 )
	f73_arg0.decreaseOpacity = CoD.EmblemEditor.NewButtonPrompt( "shoulderl", "", f73_arg0, "button_prompt_leftbumper" )
	f73_arg0:registerEventHandler( "button_prompt_leftbumper", CoD.EmblemEditor.DecreaseOpacity )
	f73_arg0.increaseOpacity = CoD.EmblemEditor.NewButtonPrompt( "shoulderr", "", f73_arg0, "button_prompt_rightbumper" )
	f73_arg0:registerEventHandler( "button_prompt_rightbumper", CoD.EmblemEditor.IncreaseOpacity )
	f73_arg0.opacityButtonPrompt = CoD.EmblemEditor.NewButtonPrompt( "opacity_button_prompt", Engine.Localize( "MENU_EMBLEM_LAYER_OPACITY_BUTTON" ), f73_arg0 )
	if f73_arg0.leftBumperRepeater == nil then
		f73_arg0.leftBumperRepeater = LUI.UIButtonRepeater.new( "shoulderl", {
			name = "gamepad_button",
			button = "shoulderl",
			down = true
		} )
		f73_arg0.leftBumperRepeater.id = "leftBumperRepeaterID"
		f73_arg0:addElement( f73_arg0.leftBumperRepeater )
	end
	if f73_arg0.rightBumperRepeater == nil then
		f73_arg0.rightBumperRepeater = LUI.UIButtonRepeater.new( "shoulderr", {
			name = "gamepad_button",
			button = "shoulderr",
			down = true
		} )
		f73_arg0.rightBumperRepeater.id = "rightBumperRepeaterID"
		f73_arg0:addElement( f73_arg0.rightBumperRepeater )
	end
end

CoD.EmblemEditor.addClipboardButtonPrompt = function ( f74_arg0, f74_arg1 )
	f74_arg0.clipboardWidgetButtonPromptList:addElement( f74_arg1 )
end

CoD.EmblemEditor.ClipboardWidgetVisibility = function ( f75_arg0, f75_arg1 )
	f75_arg0.clipboardWidget:setAlpha( f75_arg1 )
end

CoD.EmblemEditor.CreateClipboardWidget = function ( f76_arg0, f76_arg1 )
	local f76_local0 = CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth + 20
	local f76_local1 = CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.ClipboardWidgetWidth
	
	local clipboardWidget = LUI.UIElement.new()
	clipboardWidget:setLeftRight( true, false, f76_local0, f76_local0 + CoD.EmblemEditor.ClipboardWidgetWidth )
	clipboardWidget:setTopBottom( true, false, f76_local1, f76_local1 + CoD.EmblemEditor.ClipboardWidgetWidth )
	clipboardWidget:hide()
	f76_arg0:addElement( clipboardWidget )
	f76_arg0.clipboardWidget = clipboardWidget
	
	local f76_local3 = LUI.UIText.new( {
		font = CoD.TextSettings.BodyFont.Font
	} )
	f76_local3:setLeftRight( true, false, 0, CoD.EmblemEditor.ClipboardWidgetWidth )
	f76_local3:setTopBottom( true, false, 0, CoD.TextSettings.BodyFont.Height )
	f76_local3:setText( Engine.Localize( "MENU_EMBLEM_LAYER_CLIPBOARD" ) )
	clipboardWidget:addElement( f76_local3 )
	local f76_local4 = LUI.UIElement.new()
	f76_local4:setLeftRight( true, false, 0, CoD.EmblemEditor.ClipboardWidgetWidth - 40 )
	f76_local4:setTopBottom( true, false, 28, CoD.EmblemEditor.ClipboardWidgetWidth - 18 )
	local f76_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f76_local5.borderThickness = 2
	f76_local5.color = Colors.white
	f76_local5.depth = CoD.Depths.Default
	f76_local5.alpha = 0.1
	f76_local4:addElement( LUI.UIBorder.new( f76_local5 ) )
	clipboardWidget:addElement( f76_local4 )
	local f76_local6 = LUI.UIElement.new()
	f76_local6:setLeftRight( true, false, 2, CoD.EmblemEditor.ClipboardWidgetWidth - 44 )
	f76_local6:setTopBottom( true, false, 30, CoD.EmblemEditor.ClipboardWidgetWidth - 20 )
	clipboardWidget:addElement( f76_local6 )
	f76_local6:setupEmblemCopyWidget()
	f76_arg0.clipboardWidgetButtonPromptList = LUI.UIVerticalList.new( {
		leftAnchor = true,
		rightAnchor = false,
		left = f76_local0,
		right = f76_local0 + CoD.EmblemEditor.ClipboardWidgetWidth,
		topAnchor = true,
		bottomAnchor = false,
		top = f76_local1 + CoD.EmblemEditor.ClipboardWidgetWidth - 20,
		bottom = f76_local1 + CoD.EmblemEditor.ClipboardWidgetWidth,
		alignment = LUI.Alignment.Left,
		spacing = 2
	} )
	f76_arg0.clipboardWidgetButtonPromptList.id = "clipboardWidgetButtonPromptListID"
	f76_arg0:addElement( f76_arg0.clipboardWidgetButtonPromptList )
	f76_arg0.addClipboardButtonPrompt = CoD.EmblemEditor.addClipboardButtonPrompt
	f76_arg0.pasteLayerButton = CoD.EmblemEditor.NewButtonPrompt( "button_start", Engine.Localize( "MENU_EMBLEM_LAYER_PASTE" ), f76_arg0, "button_prompt_pasteLayer", nil, "V", 30, 60 )
	f76_arg0:registerEventHandler( "button_prompt_pasteLayer", CoD.EmblemEditor.PasteSelectedLayer )
	f76_arg0.pasteLayerButton:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = CoD.TextSettings.TitleFontSmall.Height,
		right = 0
	} )
	f76_arg0.pasteLayerButton:animateToState( "default", 0 )
end

f0_local2 = function ( f77_arg0, f77_arg1, f77_arg2, f77_arg3 )
	local f77_local0 = CoD.EmblemEditor.GridLineSpacing * f77_arg3
	if f77_arg2 then
		f77_arg0:setLeftRight( true, false, f77_local0, f77_local0 + CoD.EmblemEditor.GridLineWidth )
		f77_arg0:setTopBottom( true, true, 0, 0 )
	else
		f77_arg0:setLeftRight( true, true, 0, 0 )
		f77_arg0:setTopBottom( true, false, f77_local0, f77_local0 + CoD.EmblemEditor.GridLineWidth )
	end
	f77_arg0:setRGB( f77_arg1.r, f77_arg1.g, f77_arg1.b )
end

local f0_local3 = function ( f78_arg0 )
	local emblemEditorGrid = LUI.UIElement.new()
	emblemEditorGrid:setLeftRight( true, false, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	emblemEditorGrid:setTopBottom( true, false, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	f78_arg0:addElement( emblemEditorGrid )
	f78_arg0.emblemEditorGrid = emblemEditorGrid
	
	f78_arg0.emblemEditorGrid:hide()
	local f78_local1 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		material = RegisterMaterial( "white" ),
		color = Colors.grey_125
	} )
	f78_local1.id = "gridBackground"
	f78_arg0.emblemEditorGrid:addElement( f78_local1 )
	for f78_local2 = 1, CoD.EmblemEditor.MaximumGridLines, 1 do
		local f78_local5 = LUI.UIImage.new()
		if f78_local2 ~= (CoD.EmblemEditor.MaximumGridLines + 1) / 2 then
			f0_local2( f78_local5, Colors.grey_2, true, f78_local2 )
		end
		f78_arg0.emblemEditorGrid:addElement( f78_local5 )
	end
	for f78_local2 = 1, CoD.EmblemEditor.MaximumGridLines, 1 do
		local f78_local5 = LUI.UIImage.new()
		if f78_local2 ~= (CoD.EmblemEditor.MaximumGridLines + 1) / 2 then
			f0_local2( f78_local5, Colors.grey_2, false, f78_local2 )
		end
		f78_arg0.emblemEditorGrid:addElement( f78_local5 )
	end
	local f78_local2 = LUI.UIImage.new()
	f0_local2( f78_local2, Colors.grey_4, true, (CoD.EmblemEditor.MaximumGridLines + 1) / 2 )
	f78_arg0.emblemEditorGrid:addElement( f78_local2 )
	local f78_local3 = LUI.UIImage.new()
	f0_local2( f78_local3, Colors.grey_4, false, (CoD.EmblemEditor.MaximumGridLines + 1) / 2 )
	f78_arg0.emblemEditorGrid:addElement( f78_local3 )
end

CoD.EmblemEditor.AddEmblemDrawingArea = function ( f79_arg0, f79_arg1 )
	f0_local3( f79_arg0 )
	local self = LUI.UIElement.new()
	self:setLeftRight( true, false, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	self:setTopBottom( true, false, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	f79_arg0:addElement( self )
	self:setupEmblem()
	f79_arg0.emblemPane = self
	self:registerAnimationState( "show", {
		alpha = 1
	} )
	self:registerAnimationState( "faded", {
		alpha = 0.6
	} )
	
	local pulseEmblemLayer = LUI.UIElement.new()
	pulseEmblemLayer:setLeftRight( true, false, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	pulseEmblemLayer:setTopBottom( true, false, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	pulseEmblemLayer:setRGB( Colors.s1.text_focused.r, Colors.s1.text_focused.g, Colors.s1.text_focused.b )
	f79_arg0:addElement( pulseEmblemLayer )
	f79_arg0.pulseEmblemLayer = pulseEmblemLayer
	
	pulseEmblemLayer:registerAnimationState( "show", {
		alpha = 1
	} )
	pulseEmblemLayer:registerAnimationState( "hide", {
		alpha = 0
	} )
	if CoD.isPC then
		self.handleGamepadButton = CoD.EmblemEditor.EmblemPane_ScaleUpDown
	end
	local f79_local2 = LUI.UIElement.new()
	f79_local2:setLeftRight( true, false, CoD.EmblemEditor.EmblemPaneX, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth )
	f79_local2:setTopBottom( true, false, CoD.EmblemEditor.EmblemPaneY, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.EmblemWidth )
	f79_arg0:addElement( f79_local2 )
	local f79_local3 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f79_local3.borderThickness = CoD.EmblemEditor.BorderWidth
	f79_local3.color = Colors.white
	f79_local3.depth = CoD.Depths.Default
	f79_local3.alpha = 0.1
	f79_arg0.border = LUI.UIBorder.new( f79_local3 )
	f79_local2:addElement( f79_arg0.border )
end

CoD.EmblemEditor.AddEmblemWarningMessage = function ( f80_arg0 )
	local f80_local0 = CoD.TextSettings.TitleFontSmall
	local f80_local1 = CoD.CreateState( CoD.EmblemEditor.EmblemWarningMsgX, CoD.EmblemEditor.EmblemWarningMsgY, -CoD.EmblemEditor.EmblemWarningMsgMargin, CoD.EmblemEditor.EmblemWarningMsgY + f80_local0.Height, CoD.AnchorTypes.TopLeftRight )
	f80_local1.font = f80_local0.Font
	f80_local1.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Center )
	f80_local1.color = Colors.primary_text_color
	local self = LUI.UIText.new( f80_local1 )
	self:setText( Engine.Localize( "LUA_MP_FRONTEND_OFFENSIVE_EMBLEM_WARN" ) )
	f80_arg0.offensiveEmblemText = self
	f80_arg0:addElement( self )
end

CoD.EmblemEditor.LayerControlScheme = function ( f81_arg0 )
	local f81_local0 = CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth + 30
	local f81_local1 = CoD.CreateState( f81_local0, CoD.EmblemEditor.EmblemPaneY, f81_local0 + 140, 0, CoD.AnchorTypes.TopBottomLeft )
	f81_local1.spacing = 5
	f81_local1.alignment = LUI.Alignment.Left
	f81_arg0.buttonPromptList = LUI.UIVerticalList.new( f81_local1 )
	f81_arg0:addElement( f81_arg0.buttonPromptList )
	f81_arg0.addButtonPrompt = CoD.EmblemEditor.addButtonPrompt
end

CoD.EmblemEditor.UploadDone = function ( f82_arg0, f82_arg1 )
	if f82_arg1.success == true then
		f82_arg0:goBack( f82_arg1.controller )
	end
end

CoD.EmblemEditor.AddEventHandlers = function ( f83_arg0 )
	f83_arg0:registerEventHandler( "chooseLayerImage", CoD.EmblemEditor.ChooseLayerIcon )
	f83_arg0:registerEventHandler( "editLayerIcon", CoD.EmblemEditor.EditLayerIcon )
	f83_arg0:registerEventHandler( "card_gain_focus", CoD.EmblemEditor.CardGainFocus )
	f83_arg0:registerEventHandler( "card_button_over", CoD.EmblemEditor.CardButtonOver )
	f83_arg0:registerEventHandler( "resetLayer", CoD.EmblemEditor.ResetLayer )
	f83_arg0:registerEventHandler( "toggleGridLines", CoD.EmblemEditor.ToggleGridLines )
	f83_arg0:registerEventHandler( "clearLayer", CoD.EmblemEditor.ClearLayer )
	f83_arg0:registerEventHandler( "emblem_upload_done", CoD.EmblemEditor.UploadDone )
	f83_arg0:registerEventHandler( "card_carousel_action_pressed", f0_local0 )
end

CoD.EmblemEditor.GoBack = function ( f84_arg0, f84_arg1 )
	Engine.ExecNow( "emblemEndEdit" )
	CoD.Menu.goBack( f84_arg0, f84_arg1 )
end

function EmblemEditorOpenHandler( f85_arg0, f85_arg1 )
	Engine.ExecNow( "emblemFlushResults" )
	CoD.EmblemEditor.IsEditorModeActive = false
	Engine.ExecNow( "emblemEndEdit" )
	CoD.EmblemEditor.AddEventHandlers( f85_arg0 )
	CoD.EmblemEditor.LayerControlScheme( f85_arg0 )
	CoD.EmblemEditor.CreateAllButtonPrompts( f85_arg0 )
	CoD.EmblemEditor.AddEmblemDrawingArea( f85_arg0, f85_arg1.controller )
	CoD.EmblemEditor.AddEmblemWarningMessage( f85_arg0 )
	CoD.EmblemEditor.AddLayersCarousel( f85_arg0, f85_arg1.controller )
	CoD.EmblemEditor.CreateClipboardWidget( f85_arg0, f85_arg1.controller )
	if f85_arg1.userData ~= nil and f85_arg1.userData.openEditLayerEvent ~= nil then
		f85_arg0:processEvent( {
			name = f85_arg1.userData.openEditLayerEvent,
			dispatchChildren = true
		} )
	end
end

function EmblemEditorMenu( f86_arg0, f86_arg1 )
	local f86_local0 = LUI.MenuTemplate.new( f86_arg0 or CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ), {
		menu_title = "MENU_EMBLEM_EDITOR_CAPS",
		uppercase_title = true,
		partyStatusAboveHelp = true
	} )
	f86_local0.id = "EmblemEditorID"
	f86_local0:registerEventHandler( "menu_create", EmblemEditorOpenHandler )
	f86_local0:registerEventHandler( "exit_emblem_editor", CoD.EmblemEditor.ExitEmblemEditor )
	f86_local0.bindButton = LUI.UIBindButton.new()
	f86_local0.bindButton.id = "emblem_editor_bind_button"
	f86_local0:addElement( f86_local0.bindButton )
	return f86_local0
end

CoD.EmblemEditor.SaveEmblem = function ( f87_arg0, f87_arg1 )
	local f87_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "emblem_editor" )
	local f87_local1 = f87_local0.emblemIndex
	if not f87_local1 then
		DebugPrint( "WARNING: emblemIndex not specified. Saving to slot 0. Should only occur during lui reload!" )
		f87_local1 = 0
	end
	Engine.ExecNow( "emblemUploadToSlot " .. f87_local1 .. " 0", f87_arg1.controller )
	LUI.FlowManager.RequestLeaveMenu( f87_arg0 )
	LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_editor_saving", true, f87_arg1.controller, false )
end

CoD.EmblemEditor.SaveAndSetEmblem = function ( f88_arg0, f88_arg1 )
	local f88_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "emblem_editor" )
	local f88_local1 = f88_local0.emblemIndex
	if not f88_local1 then
		DebugPrint( "WARNING: emblemIndex not specified. Saving to slot 0. Should only occur during lui reload!" )
		f88_local1 = 0
	end
	LUI.FlowManager.RequestLeaveMenu( f88_arg0 )
	if Engine.DoesEmblemSlotHaveLegacyIcons( f88_local0.exclusiveControllerIndex, f88_local1 ) then
		LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", true, f88_arg1.controller, false, {
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "LUA_MP_FRONTEND_CANT_APPLY_LEGACY_EMBLEM" ),
			additional_handlers = {
				popup_back = function ( f89_arg0, f89_arg1 )
					Engine.PlaySound( "ui_leave_menu" )
				end
			}
		} )
	else
		f88_local0.needUploadToAppSlot = true
		Engine.ExecNow( "emblemUploadToSlot " .. f88_local1 .. " 1", f88_arg1.controller )
		LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_editor_saving", true, f88_arg1.controller, false )
	end
end

CoD.EmblemEditor.DiscardChanges = function ( f90_arg0, f90_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f90_arg0 )
	f90_arg0:dispatchEventToRoot( {
		name = "exit_emblem_editor",
		controller = f90_arg1.controller
	} )
	CoD.EmblemEditor.CurrentCarouselInfo = nil
end

CoD.EmblemEditor.ExitEmblemEditor = function ( f91_arg0, f91_arg1 )
	CoD.EmblemEditor.CurrentCarouselInfo = nil
	CoD.EmblemEditor.UnlinkAllLayers( f91_arg0 )
	Engine.ExecNow( "emblemSelect " .. 0 )
	LUI.FlowManager.RequestLeaveMenu( f91_arg0 )
end

local f0_local4 = function ( f92_arg0 )
	local f92_local0 = LUI.mp_menus.Emblems.GetActiveEmblemIndex( f92_arg0.exclusiveController )
	local f92_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "emblem_editor" )
	local f92_local2 = f92_local0 == f92_local1.emblemIndex
	local f92_local3 = {
		[#f92_local3 + 1] = {
			type = "UIText",
			id = "warning_message",
			properties = {
				text = Engine.Localize( "LUA_MP_FRONTEND_OFFENSIVE_EMBLEM_WARN_SHORT" )
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = CoD.TextSettings.TitleFontTiny.Height,
					left = 12,
					right = -12,
					alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Center ),
					font = CoD.TextSettings.TitleFontTiny.Font,
					color = Colors.primary_text_color
				}
			},
			handlers = {
				update_message = setMessageText
			}
		},
		[#f92_local3 + 1] = {
			type = "UIGenericButton",
			id = "selection_button_save_and_set",
			properties = {
				button_text = Engine.Localize( "MENU_EMBLEM_SAVE_AND_SET" ),
				button_text_alignment = LUI.Alignment.Center,
				button_text_indent = 60,
				button_height = GenericButtonDims.button_height,
				button_action_func = CoD.EmblemEditor.SaveAndSetEmblem
			}
		}
	}
	if not f92_local2 and Engine.HasActiveEmblem( f92_arg0.exclusiveController ) then
		f92_local3[#f92_local3 + 1] = {
			type = "UIGenericButton",
			id = "selection_button_save",
			properties = {
				button_text = Engine.Localize( "MENU_EMBLEM_SAVE_CHANGES" ),
				button_text_alignment = LUI.Alignment.Center,
				button_text_indent = 60,
				button_height = GenericButtonDims.button_height,
				button_action_func = CoD.EmblemEditor.SaveEmblem
			}
		}
	end
	f92_local3[#f92_local3 + 1] = {
		type = "UIGenericButton",
		id = "selection_button_discard",
		properties = {
			button_text = Engine.Localize( "MENU_EMBLEMS_DISCARD" ),
			button_text_alignment = LUI.Alignment.Center,
			button_text_indent = 60,
			button_height = GenericButtonDims.button_height,
			button_action_func = CoD.EmblemEditor.DiscardChanges
		}
	}
	return f92_local3
end

function SaveEmblemConfirmationPopupOpenHandler( f93_arg0, f93_arg1 )
	f93_arg0:setFocus( true )
end

function SaveEmblemConfirmationPopupDef()
	return {
		type = "generic_selectionList_popup",
		id = "SaveEmblemConfirmationPopupID",
		focusable = true,
		states = {
			default = {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = true
			}
		},
		properties = {
			popup_title = Engine.Localize( "MENU_SAVE_EMBLEM_CHANGES" ),
			popup_title_alignment = LUI.Alignment.Center,
			popup_childfeeder = f0_local4
		},
		handlers = {
			menu_create = SaveEmblemConfirmationPopupOpenHandler
		}
	}
end

function LayerOptionsPopupOpenHandler( f95_arg0, f95_arg1 )
	Engine.ExecNow( "emblemEndEdit" )
	f95_arg0:setFocus( true )
end

function LayerOptionsPopupDef()
	local f96_local0, f96_local1 = nil
	if CoD.EmblemEditor.GridLinesVisible then
		f96_local0 = Engine.Localize( "MENU_EMBLEM_GRID_LINES_TURNOFF" )
		f96_local1 = CoD.EmblemEditor.TurnOffGridLines
	else
		f96_local0 = Engine.Localize( "MENU_EMBLEM_GRID_LINES_TURNON" )
		f96_local1 = CoD.EmblemEditor.TurnOnGridLines
	end
	return {
		type = "generic_yesno_popup",
		id = "LayerOptionsPopupID",
		focusable = true,
		states = {
			default = {
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = true
			}
		},
		properties = {
			popup_title = Engine.Localize( "MENU_EMBLEM_LAYER_OPTIONS" ),
			yes_text = Engine.Localize( "MENU_EMBLEM_RESET_LAYER" ),
			yes_action = CoD.EmblemEditor.ResetLayerButtonPressed,
			no_text = f96_local0,
			no_action = f96_local1
		},
		handlers = {
			menu_create = LayerOptionsPopupOpenHandler,
			popup_back = CoD.EmblemEditor.LayerOptionsBackButtonAction
		}
	}
end

CoD.EmblemEditor.ResetLayerButtonPressed = function ( f97_arg0, f97_arg1 )
	f97_arg0:dispatchEventToRoot( {
		name = "resetLayer",
		controller = f97_arg1.controller
	} )
	CoD.EmblemEditor.LayerOptionsBackButtonAction( f97_arg0, f97_arg1 )
end

CoD.EmblemEditor.TurnOnGridLines = function ( f98_arg0, f98_arg1 )
	f98_arg0:dispatchEventToRoot( {
		name = "toggleGridLines",
		controller = f98_arg1.controller,
		state = 1
	} )
	CoD.EmblemEditor.LayerOptionsBackButtonAction( f98_arg0, f98_arg1 )
end

CoD.EmblemEditor.TurnOffGridLines = function ( f99_arg0, f99_arg1 )
	f99_arg0:dispatchEventToRoot( {
		name = "toggleGridLines",
		controller = f99_arg1.controller,
		state = 0
	} )
	CoD.EmblemEditor.LayerOptionsBackButtonAction( f99_arg0, f99_arg1 )
end

CoD.EmblemEditor.LayerOptionsBackButtonAction = function ( f100_arg0, f100_arg1 )
	f100_arg0:dispatchEventToRoot( {
		name = "enableMenuInput",
		controller = f100_arg1.controller
	} )
	Engine.ExecNow( "emblemBeginEdit" )
	LUI.FlowManager.RequestLeaveMenu( f100_arg0 )
end

CoD.EmblemEditor.ClearLayerPopupYesAction = function ( f101_arg0, f101_arg1 )
	f101_arg0:dispatchEventToRoot( {
		name = "clearLayer",
		controller = f101_arg1.controller
	} )
	LUI.FlowManager.RequestLeaveMenu( f101_arg0 )
end

CoD.EmblemEditor.PopupNoAction = function ( f102_arg0, f102_arg1 )
	f102_arg0:dispatchEventToRoot( {
		name = "enableMenuInput",
		controller = f102_arg1.controller
	} )
	LUI.FlowManager.RequestLeaveMenu( f102_arg0 )
end

function ClearLayerPopupOpenHandler( f103_arg0, f103_arg1 )
	
end

function ClearLayerPopupDef()
	return {
		type = "generic_yesno_popup",
		id = "ClearLayerPopupID",
		properties = {
			popup_title = Engine.Localize( "MENU_EMBLEM_CLEAR_LAYER_CAPS" ),
			yes_action = CoD.EmblemEditor.ClearLayerPopupYesAction,
			no_action = CoD.EmblemEditor.PopupNoAction,
			yes_text = Engine.Localize( "MENU_YES" ),
			no_text = Engine.Localize( "LUA_MENU_CANCEL" ),
			default_focus_index = 2
		},
		handlers = {
			menu_create = ClearLayerPopupOpenHandler
		}
	}
end

CoD.EmblemEditor.ClearLayerConfirmed = function ( f105_arg0, f105_arg1 )
	f105_arg0.occludedMenu:processEvent( {
		name = "clearLayer",
		controller = f105_arg1.controller
	} )
	f105_arg0:goBack( f105_arg1.controller )
end

function popup_emblem_editor_saving()
	return {
		type = "live_dialog_text_box",
		id = "popup_emblem_editor_saving_id",
		properties = {
			message = Engine.Localize( "MENU_FACEBOOK_UPLOADING" )
		},
		handlers = {
			fileshare_upload_complete = function ( f107_arg0, f107_arg1 )
				if f107_arg1.success then
					local f107_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "emblem_editor" )
					if f107_local0.needUploadToAppSlot then
						f107_local0.needUploadToAppSlot = false
						Engine.ExecNow( "emblemUploadToSlot " .. 10 .. " 0 1", f107_arg1.controller )
					else
						LUI.ComScore.LogSaveEmblem( f107_arg1.controller )
						LUI.FlowManager.RequestLeaveMenu( f107_arg0, true )
						LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_editor_saving_success", true, f107_arg1.controller, false )
					end
				else
					LUI.FlowManager.RequestLeaveMenu( f107_arg0, true )
					LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_editor_saving_failed", true, f107_arg1.controller, false )
				end
			end
			
		}
	}
end

LUI.MenuBuilder.registerType( "emblem_editor", EmblemEditorMenu )
LUI.MenuBuilder.registerPopupDef( "ClearLayerPopup", ClearLayerPopupDef )
LUI.MenuBuilder.registerPopupDef( "LayerOptionsPopup", LayerOptionsPopupDef )
LUI.MenuBuilder.registerPopupDef( "SaveEmblemConfirmationPopup", SaveEmblemConfirmationPopupDef )
LUI.MenuBuilder.registerPopupDef( "popup_emblem_editor_saving", popup_emblem_editor_saving )
LockTable( _M )
