require( "LUI.mp_menus.EmblemEditorColorsSwatch" )

CoD.EmblemEditorColorsRGB = {}
CoD.EmblemEditorColorsRGB.RGBStep = 0
CoD.EmblemEditorColorsRGB.RGBBarTextWidth = 70
CoD.EmblemEditorColorsRGB.RGBBarTextX = 100
CoD.EmblemEditorColorsRGB.RGBColorBarWidth = 360
CoD.EmblemEditorColorsRGB.RGBColorBarHeight = 20
CoD.EmblemEditorColorsRGB.RGBColorBarX = CoD.EmblemEditorColorsRGB.RGBBarTextWidth
CoD.EmblemEditorColorsRGB.RGBColorValueX = 460
CoD.EmblemEditorColorsRGB.ConvertColorValues = function ( f1_arg0 )
	return math.floor( f1_arg0 * 255 )
end

CoD.EmblemEditorColorsRGB.UpdateRGBWindow = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg1.color
	f2_arg1.previewColor:setRGB( f2_local0.red, f2_local0.green, f2_local0.blue )
	f2_arg1.previewColor:setAlpha( f2_local0.alpha )
	local f2_local1 = CoD.EmblemEditorColorsRGB.RGBColorBarX + f2_local0.red * CoD.EmblemEditorColorsRGB.RGBColorBarWidth
	local f2_local2 = CoD.EmblemEditorColorsRGB.RGBColorBarX + f2_local0.green * CoD.EmblemEditorColorsRGB.RGBColorBarWidth
	local f2_local3 = CoD.EmblemEditorColorsRGB.RGBColorBarX + f2_local0.blue * CoD.EmblemEditorColorsRGB.RGBColorBarWidth
	local f2_local4 = f2_arg1.colorBarList:getFirstChild()
	while f2_local4 do
		if f2_local4.id == "RedColorRow" then
			f2_local4.valuePointer:setLeftRight( true, false, f2_local1, f2_local1 + 1 )
			f2_local4.valuePointerArrow:setLeftRight( true, false, f2_local1 - 6, f2_local1 + 7 )
			f2_local4.colorComponentValueElement:setText( CoD.EmblemEditorColorsRGB.ConvertColorValues( f2_local0.red ) )
		elseif f2_local4.id == "GreenColorRow" then
			f2_local4.valuePointer:setLeftRight( true, false, f2_local2, f2_local2 + 1 )
			f2_local4.valuePointerArrow:setLeftRight( true, false, f2_local2 - 6, f2_local2 + 7 )
			f2_local4.colorComponentValueElement:setText( CoD.EmblemEditorColorsRGB.ConvertColorValues( f2_local0.green ) )
		elseif f2_local4.id == "BlueColorRow" then
			f2_local4.valuePointer:setLeftRight( true, false, f2_local3, f2_local3 + 1 )
			f2_local4.valuePointerArrow:setLeftRight( true, false, f2_local3 - 6, f2_local3 + 7 )
			f2_local4.colorComponentValueElement:setText( CoD.EmblemEditorColorsRGB.ConvertColorValues( f2_local0.blue ) )
		end
		f2_local4 = f2_local4:getNextSibling()
	end
end

CoD.EmblemEditorColorsRGB.LerpColor = function ( f3_arg0, f3_arg1, f3_arg2 )
	if f3_arg2 < f3_arg0 then
		f3_arg0 = f3_arg2
	elseif f3_arg0 < f3_arg1 then
		f3_arg0 = f3_arg1
	end
	return f3_arg0
end

CoD.EmblemEditorColorsRGB.SetColorComponent = function ( f4_arg0, f4_arg1, f4_arg2 )
	local f4_local0 = f4_arg1.color
	if f4_arg1.colorBarList.highlightedBarIndex == 0 then
		f4_arg1.color.red = CoD.EmblemEditorColorsRGB.LerpColor( f4_local0.red + f4_arg2, 0, 1 )
	end
	if f4_arg1.colorBarList.highlightedBarIndex == 1 then
		f4_arg1.color.green = CoD.EmblemEditorColorsRGB.LerpColor( f4_local0.green + f4_arg2, 0, 1 )
	end
	if f4_arg1.colorBarList.highlightedBarIndex == 2 then
		f4_arg1.color.blue = CoD.EmblemEditorColorsRGB.LerpColor( f4_local0.blue + f4_arg2, 0, 1 )
	end
	Engine.ExecNow( "emblemSetLayerColorRGB " .. f4_arg1.color.red .. " " .. f4_arg1.color.green .. " " .. f4_arg1.color.blue )
	CoD.EmblemEditorColorsRGB.UpdateRGBWindow( f4_arg0, f4_arg1 )
end

function colorBarListIsInFocus( f5_arg0 )
	local f5_local0 = f5_arg0:getFirstChild()
	while f5_local0 do
		if (f5_local0.id == "RedColorRow" or f5_local0.id == "GreenColorRow" or f5_local0.id == "BlueColorRow") and f5_local0:isInFocus() then
			return true
		end
		f5_local0 = f5_local0:getNextSibling()
	end
	return false
end

CoD.EmblemEditorColorsRGB.HandleRGBGamepadButton = function ( f6_arg0, f6_arg1 )
	if LUI.UIElement.handleGamepadButton( f6_arg0, f6_arg1 ) == true then
		return true
	elseif not colorBarListIsInFocus( f6_arg0.colorBarList ) then
		return false
	end
	local f6_local0 = 0
	if f6_arg1.down == true then
		if f6_arg1.button == "right" then
			f6_local0 = CoD.EmblemEditorColorsRGB.RGBStep
		elseif f6_arg1.button == "left" then
			f6_local0 = -CoD.EmblemEditorColorsRGB.RGBStep
		end
		Engine.PlaySound( "cac_safearea" )
	end
	CoD.EmblemEditorColorsRGB.SetColorComponent( f6_arg1.controller, f6_arg0, f6_local0 )
end

CoD.EmblemEditorColorsRGB.SetupRGBWindowGamepadButton = function ( f7_arg0 )
	f7_arg0.handleGamepadButton = CoD.EmblemEditorColorsRGB.HandleRGBGamepadButton
end

CoD.EmblemEditorColorsRGB.AddColorBar = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3 )
	local self = LUI.UIButton.new( {
		left = CoD.EmblemEditorColorsRGB.RGBBarTextX,
		right = CoD.EmblemEditorColorsRGB.RGBColorValueX + 50,
		top = 0,
		bottom = CoD.EmblemEditorColorsRGB.RGBColorBarHeight,
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false
	} )
	self:makeFocusable()
	self:registerEventHandler( "gain_focus", CoD.EmblemEditorColorsRGB.RGBBarGainFocus )
	self:registerEventHandler( "lose_focus", CoD.EmblemEditorColorsRGB.RGBBarLoseFocus )
	self.rowNum = f8_arg0
	self.id = "ColorRow"
	local f8_local1 = CoD.CreateState( 0, 0, CoD.EmblemEditorColorsRGB.RGBBarTextWidth, 0, CoD.AnchorTypes.TopBottomLeft )
	f8_local1.font = CoD.TextSettings.BodyFontSmall.Font
	local f8_local2 = LUI.UIText.new( f8_local1 )
	f8_local2:setText( f8_arg3 )
	self:addElement( f8_local2 )
	
	local barElement = LUI.UIElement.new()
	barElement:setLeftRight( true, false, CoD.EmblemEditorColorsRGB.RGBColorBarX, CoD.EmblemEditorColorsRGB.RGBColorBarX + CoD.EmblemEditorColorsRGB.RGBColorBarWidth )
	barElement:setTopBottom( true, true, 0, 0 )
	self:addElement( barElement )
	self.barElement = barElement
	
	local leftArrow = LUI.UIImage.new()
	leftArrow:setLeftRight( true, false, -17, -7 )
	leftArrow:setTopBottom( false, false, -11, 11 )
	leftArrow:setImage( RegisterMaterial( "ui_scrollbar_arrow_left" ) )
	leftArrow:setRGB( Colors.orange.r, Colors.orange.g, Colors.orange.b )
	barElement:addElement( leftArrow )
	barElement.leftArrow = leftArrow
	
	barElement.leftArrow:hide()
	
	local rightArrow = LUI.UIImage.new()
	rightArrow:setLeftRight( false, true, 7, 17 )
	rightArrow:setTopBottom( false, false, -11, 11 )
	rightArrow:setImage( RegisterMaterial( "ui_scrollbar_arrow_right" ) )
	rightArrow:setRGB( Colors.orange.r, Colors.orange.g, Colors.orange.b )
	barElement:addElement( rightArrow )
	barElement.rightArrow = rightArrow
	
	barElement.rightArrow:hide()
	local f8_local6 = LUI.UIImage.new( {
		color = Colors.black
	} )
	f8_local6:setLeftRight( true, true, 0, 0 )
	f8_local6:setTopBottom( true, true, 0, 0 )
	f8_local6:setImage( RegisterMaterial( "white" ) )
	barElement:addElement( f8_local6 )
	
	local bar = LUI.UIImage.new( {
		color = f8_arg2
	} )
	bar:setLeftRight( true, true, 0, 0 )
	bar:setTopBottom( true, true, 0, 0 )
	bar:setImage( RegisterMaterial( "box_white_gradient_fade_rt" ) )
	barElement:addElement( bar )
	barElement.bar = bar
	
	f8_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f8_local1.borderThickness = 2
	f8_local1.color = Colors.white
	f8_local1.depth = CoD.Depths.Default
	f8_local1.alpha = 0.1
	barElement.border = LUI.UIBorder.new( f8_local1 )
	self.barElement:addElement( barElement.border )
	local f8_local8 = CoD.EmblemEditorColorsRGB.RGBColorBarX + f8_arg1 * CoD.EmblemEditorColorsRGB.RGBColorBarWidth
	
	local valuePointer = LUI.UIImage.new()
	valuePointer:setLeftRight( true, false, f8_local8, f8_local8 + 1 )
	valuePointer:setTopBottom( true, true, 0, 0 )
	valuePointer:setRGB( 1, 1, 1 )
	self:addElement( valuePointer )
	self.valuePointer = valuePointer
	
	local valuePointerArrow = LUI.UIImage.new()
	valuePointerArrow:setLeftRight( true, false, f8_local8 - 6, f8_local8 + 7 )
	valuePointerArrow:setTopBottom( true, false, -6, 1 )
	valuePointerArrow:setImage( RegisterMaterial( "ui_scrollbar_arrow_dwn_a" ) )
	valuePointerArrow:setRGB( 1, 1, 1 )
	self:addElement( valuePointerArrow )
	self.valuePointerArrow = valuePointerArrow
	
	local f8_local11 = CoD.EmblemEditorColorsRGB.ConvertColorValues( f8_arg1 )
	f8_local1 = CoD.CreateState( CoD.EmblemEditorColorsRGB.RGBColorValueX, 0, CoD.EmblemEditorColorsRGB.RGBColorValueX + 50, 0, CoD.AnchorTypes.TopBottomLeft )
	f8_local1.font = CoD.TextSettings.BodyFontSmall.Font
	
	local colorComponentValueElement = LUI.UIText.new( f8_local1 )
	colorComponentValueElement:setText( f8_local11 )
	self:addElement( colorComponentValueElement )
	self.colorComponentValueElement = colorComponentValueElement
	
	return self
end

CoD.EmblemEditorColorsRGB.AddRedBar = function ( f9_arg0 )
	local f9_local0 = CoD.EmblemEditorColorsRGB.AddColorBar( 0, f9_arg0.color.red, Colors.red, Engine.Localize( "MENU_EMBLEM_RGB_RED" ) )
	f9_local0.id = "RedColorRow"
	f9_arg0.colorBarList:addElement( f9_local0 )
	f9_local0.parentList = f9_arg0.colorBarList
end

CoD.EmblemEditorColorsRGB.AddGreenBar = function ( f10_arg0 )
	local f10_local0 = CoD.EmblemEditorColorsRGB.AddColorBar( 1, f10_arg0.color.green, Colors.green, Engine.Localize( "MENU_EMBLEM_RGB_GREEN" ) )
	f10_local0.id = "GreenColorRow"
	f10_arg0.colorBarList:addElement( f10_local0 )
	f10_local0.parentList = f10_arg0.colorBarList
end

CoD.EmblemEditorColorsRGB.AddBlueBar = function ( f11_arg0 )
	local f11_local0 = CoD.EmblemEditorColorsRGB.AddColorBar( 2, f11_arg0.color.blue, Colors.blue, Engine.Localize( "MENU_EMBLEM_RGB_BLUE" ) )
	f11_local0.id = "BlueColorRow"
	f11_arg0.colorBarList:addElement( f11_local0 )
	f11_local0.parentList = f11_arg0.colorBarList
end

CoD.EmblemEditorColorsRGB.RGBBarGainFocus = function ( f12_arg0, f12_arg1 )
	if f12_arg0.barElement.border then
		f12_arg0.barElement.border:setRGB( Colors.orange.r, Colors.orange.g, Colors.orange.b )
		f12_arg0.barElement.border:setAlpha( 1 )
		f12_arg0.barElement.leftArrow:show()
		f12_arg0.barElement.rightArrow:show()
	end
	f12_arg0.parentList.highlightedBarIndex = f12_arg0.rowNum
	LUI.UIButton.gainFocus( f12_arg0, f12_arg1 )
end

CoD.EmblemEditorColorsRGB.RGBBarLoseFocus = function ( f13_arg0, f13_arg1 )
	if f13_arg0.barElement.border then
		f13_arg0.barElement.border:setRGB( 1, 1, 1 )
		f13_arg0.barElement.border:setAlpha( 0.1 )
		f13_arg0.barElement.leftArrow:hide()
		f13_arg0.barElement.rightArrow:hide()
	end
	LUI.UIButton.loseFocus( f13_arg0, f13_arg1 )
end

CoD.EmblemEditorColorsRGB.AddPreviewColor = function ( f14_arg0 )
	local f14_local0 = f14_arg0.color
	local self = LUI.UIElement.new()
	self:setLeftRight( true, false, 0, 85 )
	self:setTopBottom( true, true, 0, 0 )
	f14_arg0:addElement( self )
	local f14_local2 = LUI.UIImage.new()
	f14_local2:setLeftRight( false, true, 0, 2 )
	f14_local2:setTopBottom( true, true, 0, 0 )
	f14_local2:setRGB( 1, 1, 1 )
	f14_local2:setAlpha( 0.1 )
	self:addElement( f14_local2 )
	local f14_local3 = CoD.CreateState( 0, 20, 0, 20 + CoD.TextSettings.BodyFontSmall.Height, CoD.AnchorTypes.TopLeftRight )
	f14_local3.font = CoD.TextSettings.BodyFontSmall.Font
	f14_local3.alignment = LUI.Alignment.Center
	local f14_local4 = LUI.UIText.new( f14_local3 )
	f14_local4:setText( Engine.Localize( "MENU_EMBLEM_COLOR" ) )
	self:addElement( f14_local4 )
	
	local previewColor = LUI.UIImage.new()
	previewColor:setLeftRight( false, false, -20, 20 )
	previewColor:setTopBottom( true, false, 50, 120 )
	previewColor:setRGB( f14_local0.red, f14_local0.green, f14_local0.blue )
	previewColor:setAlpha( 1 )
	self:addElement( previewColor )
	f14_arg0.previewColor = previewColor
	
end

CoD.EmblemEditorColorsRGB.PrepareRGBWindow = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setLeftRight( true, true, 0, 0 )
	self:setTopBottom( true, true, 0, 0 )
	local f15_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f15_local1.borderThickness = 2
	f15_local1.color = Colors.white
	f15_local1.depth = CoD.Depths.Default
	f15_local1.alpha = 0.1
	self:addElement( LUI.UIBorder.new( f15_local1 ) )
	menu.RGBWindow = self
	self.color = Engine.GetSelectedLayerColor( controller )
	self.color.alpha = 1
	CoD.EmblemEditorColorsRGB.AddPreviewColor( self )
	CoD.EmblemEditorColorsRGB.SetupRGBWindowGamepadButton( self )
	self.colorBarList = LUI.UIVerticalList.new( {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 25,
		bottom = 0,
		spacing = 20
	} )
	self:addElement( self.colorBarList )
	CoD.EmblemEditorColorsRGB.AddRedBar( self )
	CoD.EmblemEditorColorsRGB.AddGreenBar( self )
	CoD.EmblemEditorColorsRGB.AddBlueBar( self )
	if not Engine.IsConsoleGame() then
		CoD.EmblemEditorColorsRGB.SetupMouseHandlers( self )
		self:registerEventHandler( "colorbar_clicked", CoD.EmblemEditorColorsRGB.ColorBarClicked )
	end
	if not CoD.EmblemEditorColors.FavoriteFocus then
		self.colorBarList:processEvent( {
			name = "gain_focus"
		} )
	end
	self.colorBarList.highlightedBarIndex = 0
	CoD.EmblemEditorColorsRGB.AddButtonPrompts( menu.emblemEditor )
	return self
end

CoD.EmblemEditorColorsRGB.SwitchToColorSwatches = function ( f16_arg0, f16_arg1 )
	f16_arg0.colorWindow.colormixer:clearSavedState()
	f16_arg0.colorWindow.colormixer:close()
	Engine.ExecNow( "emblemSetRGBTweakedColor" )
	f16_arg0.colorWindow.swatch = CoD.EmblemEditorColorsSwatch.PrepareColorSwatches( f16_arg0.colorWindow, f16_arg1.controller )
	f16_arg0.colorWindow:addElement( f16_arg0.colorWindow.swatch )
	if not CoD.EmblemEditorColors.FavoriteFocus then
		f16_arg0.colorWindow:processEvent( {
			name = "gain_focus"
		} )
	end
end

CoD.EmblemEditorColorsRGB.CreateButtonPrompts = function ( f17_arg0 )
	f17_arg0.chooseRGBColor = CoD.EmblemEditor.NewButtonPrompt( "emblem_move", Engine.Localize( "MENU_EMBLEM_CHANGE_COLOR" ) )
	f17_arg0.colorswatches = CoD.EmblemEditor.NewButtonPrompt( "button_start", Engine.Localize( "MENU_EMBLEM_TOGGLE_TO_COLOR_PICKER" ), f17_arg0, "button_prompt_colorswatches", nil, "E" )
	f17_arg0:registerEventHandler( "button_prompt_colorswatches", CoD.EmblemEditorColorsRGB.SwitchToColorSwatches )
end

CoD.EmblemEditorColorsRGB.AddButtonPrompts = function ( f18_arg0 )
	f18_arg0.buttonPromptList:removeAllChildren()
	CoD.EmblemEditor.addButtonPrompt( f18_arg0, f18_arg0.chooseRGBColor )
	CoD.EmblemEditor.addButtonPrompt( f18_arg0, f18_arg0.colorswatches )
	CoD.EmblemEditor.addButtonPrompt( f18_arg0, f18_arg0.opacityButtonPrompt )
	CoD.EmblemEditor.addButtonPrompt( f18_arg0, f18_arg0.increaseOpacity )
	CoD.EmblemEditor.addButtonPrompt( f18_arg0, f18_arg0.decreaseOpacity )
	if CoD.isPC and not Engine.IsGamepadEnabled() then
		f18_arg0.chooseRGBColor:close()
	end
end

CoD.EmblemEditorColorsRGB.ColorBarClicked = function ( f19_arg0, f19_arg1 )
	if CoD.EmblemEditorColors.FavoriteFocus then
		local f19_local0 = f19_arg0:getParent()
		CoD.EmblemEditorColors.ToggleFocus( f19_local0.emblemEditor, f19_arg1 )
	end
	local f19_local0 = f19_arg0.color
	if f19_arg0.colorBarList.highlightedBarIndex == 0 then
		f19_arg0.color.red = CoD.EmblemEditorColorsRGB.LerpColor( f19_arg1.colorValue, 0, 1 )
	end
	if f19_arg0.colorBarList.highlightedBarIndex == 1 then
		f19_arg0.color.green = CoD.EmblemEditorColorsRGB.LerpColor( f19_arg1.colorValue, 0, 1 )
	end
	if f19_arg0.colorBarList.highlightedBarIndex == 2 then
		f19_arg0.color.blue = CoD.EmblemEditorColorsRGB.LerpColor( f19_arg1.colorValue, 0, 1 )
	end
	Engine.ExecNow( "emblemSetLayerColorRGB " .. f19_arg0.color.red .. " " .. f19_arg0.color.green .. " " .. f19_arg0.color.blue .. " " .. f19_arg0.color.alpha )
	CoD.EmblemEditorColorsRGB.UpdateRGBWindow( controller, f19_arg0 )
end

CoD.EmblemEditorColorsRGB.SetupMouseHandlers = function ( f20_arg0 )
	local f20_local0 = f20_arg0.colorBarList:getFirstChild()
	while f20_local0 do
		if f20_local0.id == "RedColorRow" then
			f20_local0.barElement:setHandleMouse( true )
			f20_local0.barElement:registerEventHandler( "leftmousedown", CoD.NullFunction )
			f20_local0.barElement:registerEventHandler( "leftmouseup", CoD.EmblemEditorColorsRGB.Bar_MouseUpdate )
			f20_local0.barElement:registerEventHandler( "mousedrag", CoD.EmblemEditorColorsRGB.Bar_MouseUpdate )
		elseif f20_local0.id == "GreenColorRow" then
			f20_local0.barElement:setHandleMouse( true )
			f20_local0.barElement:registerEventHandler( "leftmousedown", CoD.NullFunction )
			f20_local0.barElement:registerEventHandler( "leftmouseup", CoD.EmblemEditorColorsRGB.Bar_MouseUpdate )
			f20_local0.barElement:registerEventHandler( "mousedrag", CoD.EmblemEditorColorsRGB.Bar_MouseUpdate )
		elseif f20_local0.id == "BlueColorRow" then
			f20_local0.barElement:setHandleMouse( true )
			f20_local0.barElement:registerEventHandler( "leftmousedown", CoD.NullFunction )
			f20_local0.barElement:registerEventHandler( "leftmouseup", CoD.EmblemEditorColorsRGB.Bar_MouseUpdate )
			f20_local0.barElement:registerEventHandler( "mousedrag", CoD.EmblemEditorColorsRGB.Bar_MouseUpdate )
		end
		f20_local0 = f20_local0:getNextSibling()
	end
end

CoD.EmblemEditorColorsRGB.Bar_MouseUpdate = function ( f21_arg0, f21_arg1 )
	local f21_local0, f21_local1, f21_local2, f21_local3 = f21_arg0:getRect()
	f21_arg0:dispatchEventToParent( {
		name = "colorbar_clicked",
		controller = f21_arg1.controller,
		colorValue = (f21_arg1.x - f21_local0) / (f21_local2 - f21_local0)
	} )
end

