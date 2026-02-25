require( "LUI.mp_menus.EmblemEditorColorsRGB" )

CoD.EmblemEditorColorsSwatch = {}
CoD.EmblemEditorColorsSwatch.TotalRows = 9
CoD.EmblemEditorColorsSwatch.TotalColumns = 13
CoD.EmblemEditorColorsSwatch.ResetToLastSavedColor = function ( f1_arg0, f1_arg1 )
	local f1_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f1_arg0.colorWindow )
	local f1_local1 = CoD.EmblemEditorColorsSwatch.TotalRows
	local f1_local2 = CoD.EmblemEditorColorsSwatch.TotalColumns
	f1_local0.selectedSwatchRow = 0
	f1_local0.selectedSwatchColumn = 0
	Engine.ExecNow( "emblemRevertColorChanges" )
	colorSwatch:setupColorSwatch( f1_local0.selectedSwatchRow, f1_local0.selectedSwatchColumn, f1_local1, f1_local2 )
end

CoD.EmblemEditorColorsSwatch.SetupGamepadButton = function ( f2_arg0 )
	f2_arg0:registerEventHandler( "selection_clicked", CoD.EmblemEditorColorsSwatch.ColorSwatch_SelectionClicked )
	f2_arg0.handleGamepadButton = CoD.EmblemEditorColorsSwatch.HandleGamepadButton
end

CoD.EmblemEditorColorsSwatch.PrepareColorSwatches = function ( f3_arg0, f3_arg1 )
	local f3_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f3_arg0 )
	if f3_local0.selectedSwatchRow == nil then
		f3_local0.selectedSwatchRow = 0
	end
	if f3_local0.selectedSwatchColumn == nil then
		f3_local0.selectedSwatchColumn = 0
	end
	local f3_local1 = CoD.EmblemEditorColorsSwatch.TotalRows
	local f3_local2 = CoD.EmblemEditorColorsSwatch.TotalColumns
	local self = LUI.UIElement.new()
	self:setLeftRight( true, true, 0, 0 )
	self:setTopBottom( true, true, 0, 0 )
	self:setupColorSwatch( f3_local0.selectedSwatchRow, f3_local0.selectedSwatchColumn, f3_local1, f3_local2 )
	f3_arg0.colorSwatch = self
	self:makeFocusable()
	CoD.EmblemEditorColorsSwatch.SetupGamepadButton( self )
	CoD.EmblemEditorColorsSwatch.AddButtonPrompts( f3_arg0.emblemEditor )
	return self
end

CoD.EmblemEditorColorsSwatch.SetSwatchRowColumn = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f4_arg1 )
	local f4_local1 = CoD.EmblemEditorColorsSwatch.TotalRows
	local f4_local2 = CoD.EmblemEditorColorsSwatch.TotalColumns
	local f4_local3 = f4_local0.selectedSwatchRow + f4_arg3
	local f4_local4 = f4_local0.selectedSwatchColumn + f4_arg2
	if f4_local1 - 1 < f4_local3 then
		f4_local3 = f4_local3 % f4_local1
	elseif f4_local3 < 0 then
		f4_local3 = f4_local3 + f4_local1
	end
	if f4_local2 - 1 < f4_local4 then
		f4_local4 = f4_local4 % f4_local2
	elseif f4_local4 < 0 then
		f4_local4 = f4_local4 + f4_local2
	end
	f4_local0.selectedSwatchRow = f4_local3
	f4_local0.selectedSwatchColumn = f4_local4
	Engine.ExecNow( "emblemSetLayerColorFromSwatch " .. f4_local3 .. " " .. f4_local4 .. " " .. f4_local1 .. " " .. f4_local2 )
end

CoD.EmblemEditorColorsSwatch.ColorSwatch_SelectionClicked = function ( f5_arg0, f5_arg1 )
	if CoD.EmblemEditorColors.FavoriteFocus then
		local f5_local0 = f5_arg0:getParent()
		CoD.EmblemEditorColors.ToggleFocus( f5_local0.emblemEditor, f5_arg1 )
	end
	Engine.PlaySound( CoD.SFX.MouseClick )
	local f5_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f5_arg0 )
	local f5_local1 = CoD.EmblemEditorColorsSwatch.TotalRows
	local f5_local2 = CoD.EmblemEditorColorsSwatch.TotalColumns
	f5_local0.selectedSwatchRow = f5_arg1.row
	f5_local0.selectedSwatchColumn = f5_arg1.column
	Engine.ExecNow( "emblemSetLayerColorFromSwatch " .. f5_arg1.row .. " " .. f5_arg1.column .. " " .. f5_local1 .. " " .. f5_local2 )
	f5_arg0:setupColorSwatch( f5_local0.selectedSwatchRow, f5_local0.selectedSwatchColumn, f5_local1, f5_local2 )
end

CoD.EmblemEditorColorsSwatch.HandleGamepadButton = function ( f6_arg0, f6_arg1 )
	if LUI.UIElement.handleGamepadButton( f6_arg0, f6_arg1 ) == true then
		return true
	elseif not f6_arg0:isInFocus() then
		return false
	end
	local f6_local0 = 0
	local f6_local1 = 0
	if f6_arg1.down == true then
		if f6_arg1.button == "right" then
			f6_local0 = 1
		elseif f6_arg1.button == "left" then
			f6_local0 = -1
		elseif f6_arg1.button == "up" then
			f6_local1 = -1
		elseif f6_arg1.button == "down" then
			f6_local1 = 1
		end
	end
	local f6_local2 = LUI.FlowManager.GetMenuScopedDataFromElement( f6_arg0 )
	local f6_local3 = CoD.EmblemEditorColorsSwatch.TotalRows
	local f6_local4 = CoD.EmblemEditorColorsSwatch.TotalColumns
	CoD.EmblemEditorColorsSwatch.SetSwatchRowColumn( f6_arg1.controller, f6_arg0, f6_local0, f6_local1 )
	f6_arg0:setupColorSwatch( f6_local2.selectedSwatchRow, f6_local2.selectedSwatchColumn, f6_local3, f6_local4 )
end

CoD.EmblemEditorColorsSwatch.SwitchToColorMixer = function ( f7_arg0, f7_arg1 )
	f7_arg0.colorWindow.swatch:close()
	f7_arg0.colorWindow.colormixer = CoD.EmblemEditorColorsRGB.PrepareRGBWindow( f7_arg0.colorWindow, f7_arg1.controller )
	f7_arg0.colorWindow:addElement( f7_arg0.colorWindow.colormixer )
end

CoD.EmblemEditorColorsSwatch.CreateButtonPrompts = function ( f8_arg0 )
	f8_arg0.chooseSwatch = CoD.EmblemEditor.NewButtonPrompt( "emblem_move", Engine.Localize( "MENU_EMBLEM_CHANGE_COLOR" ) )
	f8_arg0.colormixer = CoD.EmblemEditor.NewButtonPrompt( "button_start", Engine.Localize( "MENU_EMBLEM_TOGGLE_TO_COLOR_MIXER" ), f8_arg0, "button_prompt_colormixer", nil, "E" )
	f8_arg0:registerEventHandler( "button_prompt_colormixer", CoD.EmblemEditorColorsSwatch.SwitchToColorMixer )
end

CoD.EmblemEditorColorsSwatch.AddButtonPrompts = function ( f9_arg0 )
	f9_arg0.buttonPromptList:removeAllChildren()
	CoD.EmblemEditor.addButtonPrompt( f9_arg0, f9_arg0.chooseSwatch )
	CoD.EmblemEditor.addButtonPrompt( f9_arg0, f9_arg0.colormixer )
	CoD.EmblemEditor.addButtonPrompt( f9_arg0, f9_arg0.opacityButtonPrompt )
	CoD.EmblemEditor.addButtonPrompt( f9_arg0, f9_arg0.increaseOpacity )
	CoD.EmblemEditor.addButtonPrompt( f9_arg0, f9_arg0.decreaseOpacity )
	if CoD.isPC and not Engine.IsGamepadEnabled() then
		f9_arg0.chooseSwatch:close()
	end
end

