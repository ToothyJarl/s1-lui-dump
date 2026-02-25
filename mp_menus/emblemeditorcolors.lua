require( "LUI.mp_menus.EmblemEditorColorsSwatch" )
require( "LUI.mp_menus.EmblemEditorColorsRGB" )

MAX_FAV_COLORS = 10
CoD.EmblemEditorColors = {}
CoD.EmblemEditorColors.WindowY = 240
CoD.EmblemEditorColors.WindowWidth = 600
CoD.EmblemEditorColors.WindowHeight = 160
CoD.EmblemEditorColors.FavoriteFocus = false
local f0_local0 = function ( f1_arg0 )
	local f1_local0 = {}
	local f1_local1 = Engine.GetPlayerDataEx( f1_arg0, CoD.StatsGroup.Common, "numFavColors" )
	for f1_local2 = 0, f1_local1, 1 do
		if f1_local2 < f1_local1 then
			f1_local0[#f1_local0 + 1] = {
				r = Engine.GetPlayerDataEx( f1_arg0, CoD.StatsGroup.Common, "favColors", f1_local2, "red" ) / 255,
				g = Engine.GetPlayerDataEx( f1_arg0, CoD.StatsGroup.Common, "favColors", f1_local2, "green" ) / 255,
				b = Engine.GetPlayerDataEx( f1_arg0, CoD.StatsGroup.Common, "favColors", f1_local2, "blue" ) / 255
			}
		end
	end
	return f1_local0
end

local f0_local1 = function ( f2_arg0, f2_arg1 )
	local f2_local0
	if f2_arg0 then
		f2_local0 = #f2_arg0
		if not f2_local0 then
		
		else
			for f2_local1 = 0, f2_local0 - 1, 1 do
				local f2_local4 = math.floor( f2_arg0[f2_local1 + 1].r * 255 + 0.5 )
				local f2_local5 = math.floor( f2_arg0[f2_local1 + 1].g * 255 + 0.5 )
				local f2_local6 = math.floor( f2_arg0[f2_local1 + 1].b * 255 + 0.5 )
				f2_local4 = LUI.clamp( f2_local4, 0, 255 )
				f2_local5 = LUI.clamp( f2_local5, 0, 255 )
				f2_local6 = LUI.clamp( f2_local6, 0, 255 )
				Engine.SetPlayerDataEx( f2_arg1, CoD.StatsGroup.Common, "favColors", f2_local1, "red", f2_local4 )
				Engine.SetPlayerDataEx( f2_arg1, CoD.StatsGroup.Common, "favColors", f2_local1, "green", f2_local5 )
				Engine.SetPlayerDataEx( f2_arg1, CoD.StatsGroup.Common, "favColors", f2_local1, "blue", f2_local6 )
			end
			Engine.SetPlayerDataEx( f2_arg1, CoD.StatsGroup.Common, "numFavColors", f2_local0 )
		end
	end
	f2_local0 = 0
end

CoD.EmblemEditorColors.CreateWindow = function ( menu, controller )
	local self = LUI.UIElement.new( CoD.CreateState( 460, CoD.EmblemEditorColors.WindowY, 460 + CoD.EmblemEditorColors.WindowWidth, CoD.EmblemEditorColors.WindowY + CoD.EmblemEditorColors.WindowHeight, CoD.AnchorTypes.TopLeft ) )
	menu:addElement( self )
	self.emblemEditor = menu
	menu.colorWindow = self
	CoD.EmblemEditorColors.AddButtonPrompts( menu, controller )
	menu.colorWindow.swatch = CoD.EmblemEditorColorsSwatch.PrepareColorSwatches( menu.colorWindow, controller )
	menu.colorWindow:addElement( menu.colorWindow.swatch )
	Engine.ExecNow( "emblemSetRGBTweakedColor" )
	menu.colorWindow:processEvent( {
		name = "gain_focus"
	} )
end

CoD.EmblemEditorColors.CreateFavsWindow = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f0_local0( f4_arg1 )
	f4_arg0.favTable = f4_local0
	local f4_local1 = 380
	local f4_local2 = 60
	local f4_local3 = CoD.EmblemEditorColors.WindowHeight
	local self = LUI.UIElement.new( CoD.CreateState( f4_local1, CoD.EmblemEditorColors.WindowY, f4_local1 + f4_local2, CoD.EmblemEditorColors.WindowY + f4_local3, CoD.AnchorTypes.TopLeft ) )
	self.selectedFavIndex = 1
	f4_arg0:addElement( self )
	self.emblemEditor = f4_arg0
	f4_arg0.favsWindow = self
	local f4_local5 = CoD.TextSettings.BodyFontSmall
	local f4_local6 = CoD.CreateState( 0, -5 - f4_local5.Height, 0, -5, CoD.AnchorTypes.TopLeftRight )
	f4_local6.font = f4_local5.Font
	f4_local6.alignment = LUI.Alignment.Center
	local f4_local7 = LUI.UIText.new( f4_local6 )
	f4_local7.id = "fav_text_header"
	f4_local7:setText( Engine.Localize( "MENU_FAVORITES_CAPS" ) )
	self:addElement( f4_local7 )
	local f4_local8 = LUI.UIVerticalList.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:addElement( f4_local8 )
	local f4_local9 = f4_local3 / MAX_FAV_COLORS
	for f4_local10 = 1, MAX_FAV_COLORS, 1 do
		local f4_local13 = f4_local10
		local f4_local14 = f4_local13 <= #f4_local0
		local f4_local15
		if f4_local14 then
			f4_local15 = f4_local0[f4_local13]
			if not f4_local15 then
			
			else
				local f4_local16 = LUI.UIButton.new( CoD.CreateState( 0, 0, 0, f4_local9, CoD.AnchorTypes.TopLeftRight ) )
				f4_local16.id = "color_element_" .. f4_local13
				f4_local16:makeFocusable()
				local f4_local17 = function ( f5_arg0, f5_arg1 )
					local f5_local0 = f4_arg0.favTable
					if f5_local0 and f4_local13 <= #f5_local0 then
						local f5_local1 = f5_local0[f4_local13]
						Engine.SetSelectedLayerColor( f5_local1.r, f5_local1.g, f5_local1.b )
					end
					self.selectedFavIndex = f4_local13
				end
				
				f4_local16:registerEventHandler( "button_over", f4_local17 )
				f4_local16:registerEventHandler( "button_action", function ( element, event )
					if event.mouse then
						if not CoD.EmblemEditorColors.FavoriteFocus then
							CoD.EmblemEditorColors.ToggleFocus( f4_arg0, event )
						end
						f4_local8:dispatchEventToChildren( {
							name = "lose_focus"
						} )
						f4_local16:processEvent( {
							name = "gain_focus"
						} )
						f4_local17( element, event )
					end
				end )
				f4_local16:setHandleMouseMove( false )
				f4_local8:addElement( f4_local16 )
				f4_local6 = CoD.CreateState( 1, 1, -1, -1, CoD.AnchorTypes.All )
				f4_local6.material = RegisterMaterial( "white" )
				f4_local6.color = f4_local15
				f4_local6.alpha = 1
				local f4_local18 = LUI.UIImage.new( f4_local6 )
				f4_local18.id = "color_image"
				f4_local18:registerAnimationState( "hidden", {
					alpha = 0
				} )
				f4_local18:registerEventHandler( "update_fav_colors", function ( element, event )
					if f4_arg0.favTable and f4_local13 <= #f4_arg0.favTable then
						element:registerAnimationState( "default", {
							color = f4_arg0.favTable[f4_local13],
							alpha = 1
						} )
						f4_local18:animateToState( "default" )
					else
						f4_local18:animateToState( "hidden" )
					end
				end )
				f4_local16:addElement( f4_local18 )
				f4_local6 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
				f4_local6.borderThickness = 1
				f4_local6.color = Colors.white
				f4_local6.alpha = 0.3
				local f4_local19 = LUI.UIBorder.new( f4_local6 )
				f4_local19.id = "color_border"
				f4_local19:registerAnimationState( "focused", {
					alpha = 1,
					borderThickness = 4,
					color = Colors.s1.text_focused
				} )
				f4_local19:registerEventHandler( "button_over", function ( element, event )
					element:animateToState( "focused" )
				end )
				f4_local19:registerEventHandler( "button_up", function ( element, event )
					element:animateToState( "default" )
				end )
				f4_local16:addElement( f4_local19 )
				if not f4_local14 then
					f4_local18:animateToState( "hidden" )
				end
			end
		end
		f4_local15 = {
			r = 0,
			g = 0,
			b = 0
		}
	end
end

CoD.EmblemEditorColors.AddButtonPrompts = function ( f10_arg0, f10_arg1 )
	f10_arg0.buttonPromptList:removeAllChildren()
	CoD.EmblemEditorColors.AddBackButtonPrompt( f10_arg0 )
	CoD.EmblemEditorColorsSwatch.CreateButtonPrompts( f10_arg0 )
	CoD.EmblemEditorColorsRGB.CreateButtonPrompts( f10_arg0 )
	CoD.EmblemEditor.addRightButtonPrompt( f10_arg0, "button_alt2", "MENU_ADD_TO_FAVORITES", CoD.EmblemEditorColors.AddToFavColors )
	CoD.EmblemEditor.addRightButtonPrompt( f10_arg0, "button_alt1", "LUA_MP_FRONTEND_SWITCH_TO_FAVS", CoD.EmblemEditorColors.ToggleFocus )
	Engine.ExecNow( "emblemEndEdit" )
end

CoD.EmblemEditorColors.Back = function ( f11_arg0, f11_arg1 )
	local f11_local0 = Engine.GetSelectedLayerColor( f11_arg1.controller )
	Engine.ExecNow( "emblemSetRecentColorRGBA " .. f11_local0.red .. " " .. f11_local0.green .. " " .. f11_local0.blue .. " " .. f11_local0.alpha )
	local f11_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f11_arg0.colorWindow )
	f11_local1.selectedSwatchRow = nil
	f11_local1.selectedSwatchColumn = nil
	f0_local1( f11_arg0.favTable, f11_arg1.controller )
	f11_arg0.favTable = nil
	f11_arg0.colorWindow:clearSavedState()
	f11_arg0.colorWindow:close()
	f11_arg0.favsWindow:close()
	f11_arg0.cardCarouselList.m_inputDisabled = nil
	f11_arg0.emblemPane.m_editMode = true
	CoD.EmblemEditor.ClearAllInput( f11_arg0 )
	CoD.EmblemEditor.EmblemPaneSelected( f11_arg0, true )
	CoD.EmblemEditor.AddEmblemEditorButtons( f11_arg0 )
	Engine.ExecNow( "emblemBeginEdit" )
end

CoD.EmblemEditorColors.AddBackButtonPrompt = function ( f12_arg0 )
	f12_arg0.colorBackButton = MBh.NewButtonPrompt( "secondary", Engine.Localize( "MENU_BACK" ), f12_arg0, "button_prompt_closeswatch" )
	f12_arg0:registerEventHandler( "button_prompt_closeswatch", CoD.EmblemEditorColors.Back )
	f12_arg0.closeColorOnYButton = MBh.NewButtonPrompt( "alt2", "", f12_arg0, "button_prompt_closeswatch", true )
	CoD.EmblemEditor.addRightButtonPrompt( f12_arg0, "button_secondary", "MENU_BACK", CoD.EmblemEditorColors.Back )
end

CoD.EmblemEditorColors.AddToFavColors = function ( f13_arg0, f13_arg1 )
	local f13_local0 = Engine.GetSelectedLayerColor( f13_arg1.controller )
	if #f13_arg0.favTable < MAX_FAV_COLORS then
		table.insert( f13_arg0.favTable, {
			r = f13_local0.red,
			g = f13_local0.green,
			b = f13_local0.blue
		} )
	end
	f13_arg0:dispatchEventToRoot( {
		name = "update_fav_colors",
		dispatchChildren = true,
		immediate = true
	} )
end

CoD.EmblemEditorColors.RemoveFromFavColors = function ( f14_arg0, f14_arg1 )
	local f14_local0 = f14_arg0.favsWindow.selectedFavIndex
	local f14_local1 = #f14_arg0.favTable
	if f14_local1 <= 0 then
		return 
	elseif f14_local0 + 1 <= f14_local1 then
		local f14_local2 = f14_arg0.favTable[f14_local0 + 1]
		Engine.SetSelectedLayerColor( f14_local2.r, f14_local2.g, f14_local2.b )
	end
	table.remove( f14_arg0.favTable, f14_local0 )
	f14_arg0:dispatchEventToRoot( {
		name = "update_fav_colors",
		dispatchChildren = true,
		immediate = true
	} )
end

CoD.EmblemEditorColors.ToggleFocus = function ( f15_arg0, f15_arg1 )
	local f15_local0 = ""
	local f15_local1 = ""
	local f15_local2 = function ( f16_arg0, f16_arg1 )
		
	end
	
	if CoD.EmblemEditorColors.FavoriteFocus then
		f15_arg0.favsWindow:processEvent( {
			name = "lose_focus"
		} )
		f15_arg0.colorWindow:processEvent( {
			name = "gain_focus"
		} )
		f15_local0 = "LUA_MP_FRONTEND_SWITCH_TO_FAVS"
		f15_local1 = "MENU_ADD_TO_FAVORITES"
		f15_local2 = CoD.EmblemEditorColors.AddToFavColors
		CoD.EmblemEditorColors.FavoriteFocus = false
	else
		f15_arg0.colorWindow:processEvent( {
			name = "lose_focus"
		} )
		f15_arg0.favsWindow:processEvent( {
			name = "gain_focus"
		} )
		f15_local0 = "LUA_MP_FRONTEND_SWITCH_TO_COLOR_PICKER"
		f15_local1 = "MENU_REMOVE_FROM_FAVORITES"
		f15_local2 = CoD.EmblemEditorColors.RemoveFromFavColors
		CoD.EmblemEditorColors.FavoriteFocus = true
	end
	CoD.EmblemEditor.addRightButtonPrompt( f15_arg0, "button_alt2", f15_local1, f15_local2 )
	CoD.EmblemEditor.addRightButtonPrompt( f15_arg0, "button_alt1", f15_local0, CoD.EmblemEditorColors.ToggleFocus )
end

