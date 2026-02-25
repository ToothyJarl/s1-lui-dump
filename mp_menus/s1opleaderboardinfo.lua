local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
OpLeaderboardDebugCounter = 0
function DebugGetDebugTextString( f1_arg0, f1_arg1 )
	return "C#:" .. tostring( OpLeaderboardMenu.controllerIndex ) .. ", file=" .. tostring( f1_arg0.file ) .. ", duration=" .. tostring( f1_arg0.durationDef.Duration )
end

function DebugGetDebugButtonRenderModeString( f2_arg0, f2_arg1 )
	local f2_local0 = OperatorMenuUtil.GetDebugRenderMode()
	if f2_local0 == 1 then
		return "RM:WIREFRAME"
	elseif f2_local0 == 2 then
		return "RM:COLOR"
	else
		return "RM:NORMAL"
	end
end

function DebugButtonRenderModeHandler( f3_arg0, f3_arg1 )
	OperatorMenuUtil.IncrementDebugRenderMode()
	RebuildCurrentMenu()
end

function ButtonOverHandler( f4_arg0, f4_arg1 )
	return MBh.AnimateToState( "focused" )
end

function ButtonUpHandler( f5_arg0, f5_arg1 )
	return MBh.AnimateToState( "default" )
end

function ButtonActionHandlerPageUpButton( f6_arg0, f6_arg1 )
	OpLeaderboardDataController.SelectPagePrev()
end

function ButtonActionHandlerPageDownButton( f7_arg0, f7_arg1 )
	OpLeaderboardDataController.SelectPageNext()
end

function RebuildCurrentMenu()
	SelectMenu( OpLeaderboardMenu.SelectedIndex, true )
end

function OnPageUpButton( f9_arg0, f9_arg1 )
	OpLeaderboardDataController.SelectPagePrev()
end

function OnPageDownButton( f10_arg0, f10_arg1 )
	OpLeaderboardDataController.SelectPageNext()
end

function OnTopOfListButton( f11_arg0, f11_arg1 )
	local f11_local0 = OpLeaderboardDataController.GetScoped( f11_arg0 )
	f11_local0.leaderboardPageTop = 0
	f11_local0.leaderboardPageRow = 1
	OpLeaderboardDataController.FixCoords( f11_local0 )
	OpLeaderboardDataController.SelectDelta( 0 )
end

function OnChangeFilterButton( f12_arg0, f12_arg1 )
	LUI.FlowManager.RequestAddMenu( nil, "opLeaderboardFilter", true, f12_arg1.controller, false, {} )
end

function OnBackButton( f13_arg0, f13_arg1 )
	Leaderboards.Clear()
	LUI.FlowManager.RequestLeaveMenu( f13_arg0 )
end

function MenuCreateHandler( f14_arg0, f14_arg1 )
	
end

function CreateInfoPanel()
	local f15_local0 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.Rect )
	f15_local0:registerEventHandler( "menu_create", MenuCreateHandler )
	return f15_local0
end

function GetFilterText()
	local f16_local0 = OpLeaderboardDataController.GetScoped()
	local f16_local1 = OpLeaderboard.GetDurationDef( f16_local0.categoryId, f16_local0.durationKey )
	local f16_local2 = Engine.Localize( tostring( OpLeaderboard.GetFilterOptionText( f16_local0.filterType ) ) )
	local f16_local3 = ""
	local f16_local4 = ""
	if OpLeaderboard.IsDurationFilterEnabled( f16_local0.categoryId ) then
		f16_local3 = " / " .. Engine.Localize( tostring( f16_local1.OptionText ) )
	end
	if OpLeaderboard.IsCoreModeFilterEnabled( f16_local0.categoryId ) then
		f16_local4 = " / " .. Engine.Localize( tostring( OpLeaderboard.GetCoreModeFilterOptionText( f16_local0.categoryId, f16_local0.coreMode ) ) )
	end
	return f16_local2 .. f16_local3 .. f16_local4
end

function UpdateFilterText( f17_arg0 )
	f17_arg0:setText( GetFilterText() )
end

function FilterTextClearHandler( f18_arg0, f18_arg1 )
	UpdateFilterText( f18_arg0 )
end

function FilterTextUpdateHandler( f19_arg0, f19_arg1 )
	UpdateFilterText( f19_arg0 )
end

function GetFilterOffset( f20_arg0 )
	local f20_local0 = MatchRules.IsUsingMatchRulesData()
	if f20_local0 then
		f20_local0 = MatchRules.GetData( "modePrefix" ) == "cl_"
	end
	if MLG.AreMLGRulesEnabled() or f20_local0 then
		return {
			top = 18,
			height = f20_arg0.Height * 0.7
		}
	elseif CoD.UseZombiesStyle then
		return {
			top = 10,
			height = f20_arg0.Height
		}
	else
		return nil
	end
end

function AddFilterText( f21_arg0, f21_arg1 )
	local f21_local0 = CoD.TextSettings.TitleFontMediumBold
	local f21_local1 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.FilterText.Rect )
	local f21_local2 = OperatorMenuUtil.UIGetItemUIText( "opleaderboardFilterTextId", GetFilterOffset( f21_local0 ), GetFilterText(), CoD.TextStyle.ForceUpperCase, f21_local0, Swatches.OpLeaderboard.FontColor, Swatches.OpLeaderboard.FontAlpha, LUI.Alignment.Left )
	f21_local2:registerEventHandler( "opleaderboard_clear_elements", FilterTextClearHandler )
	f21_local2:registerEventHandler( "opleaderboard_update_elements", FilterTextUpdateHandler )
	f21_local1:addElement( f21_local2 )
	f21_arg1:addElement( f21_local1 )
end

function RowButtonGamepadButtonHandler( f22_arg0, f22_arg1 )
	local f22_local0 = OpLeaderboardDataController.GetScoped( f22_arg0 )
	if not Leaderboards.IsUpdating() and f22_local0.gotLeaderboardData == true and f22_arg1.down then
		if f22_arg0:isInFocus() then
			if f22_arg1.button == "up" then
				OpLeaderboardDataController.SelectPrev()
				return true
			elseif f22_arg1.button == "down" then
				OpLeaderboardDataController.SelectNext()
				return true
			elseif f22_arg1.button == "left" then
				OpLeaderboardDataController.SelectPagePrev()
				return true
			elseif f22_arg1.button == "right" then
				OpLeaderboardDataController.SelectPageNext()
				return true
			end
		elseif f22_arg1.button == "page_up" then
			OpLeaderboardDataController.SelectPagePrev()
			return true
		elseif f22_arg1.button == "page_down" then
			OpLeaderboardDataController.SelectPageNext()
			return true
		end
	end
	return LUI.UIButton.GamepadButton( f22_arg0, f22_arg1 )
end

function RowButtonOverHandler( f23_arg0, f23_arg1 )
	if f23_arg1.focusType ~= FocusType.MouseOver then
		f23_arg0:animateToState( "focused" )
	end
end

function RowButtonUpHandler( f24_arg0, f24_arg1 )
	if f24_arg1.focusType ~= FocusType.MouseOver then
		f24_arg0:animateToState( "default" )
	end
end

function RowButtonActionHandler( f25_arg0, f25_arg1 )
	if Engine.IsXB3() or Engine.IsXbox360() then
		Leaderboards.ShowGamercard( f25_arg1.controller )
	elseif not Engine.IsConsoleGame() and f25_arg1.mouse == true then
		OpLeaderboardDataController.SelectByItem( f25_arg0 )
	end
end

function rowButtonGainFocus( f26_arg0, f26_arg1 )
	local f26_local0 = f26_arg1.focusType == FocusType.MouseOver
	local f26_local1 = f26_arg0:isInFocus()
	if f26_local0 then
		CoD.StartEventSound()
	else
		LUI.UIElement.gainFocus( f26_arg0, f26_arg1 )
	end
	if not f26_local1 and f26_arg0:canFocus( f26_arg1.focusType ) and f26_arg0.gainFocusSFX ~= nil and f26_arg1.focusType ~= FocusType.MenuFlow then
		CoD.PlayEventSound( f26_arg0.gainFocusSFX, 10 )
	end
	if f26_local0 then
		CoD.EndEventSound()
	elseif f26_arg0.disabled then
		f26_arg0:processEvent( {
			name = "button_over_disable",
			controller = f26_arg1.controller,
			dispatchChildren = true,
			focusType = f26_arg1.focusType,
			duration = f26_arg1.duration,
			button = f26_arg1.button
		} )
	else
		f26_arg0:processEvent( {
			name = "button_over",
			controller = f26_arg1.controller,
			dispatchChildren = true,
			focusType = f26_arg1.focusType,
			duration = f26_arg1.duration,
			button = f26_arg1.button
		} )
	end
end

function rowButtonLoseFocus( f27_arg0, f27_arg1 )
	if f27_arg1.focusType ~= FocusType.MouseOver then
		LUI.UIElement.loseFocus( f27_arg0, f27_arg1 )
		if f27_arg0.disabled then
			f27_arg0:processEvent( {
				name = "button_disable",
				dispatchChildren = true
			} )
		else
			local f27_local0 = f27_arg0.m_ignoreMouseFocus
			if f27_local0 then
				f27_local0 = f27_arg1.focusType == FocusType.MouseOver
			end
			if not f27_local0 then
				f27_arg0:processEvent( {
					name = "button_up",
					dispatchChildren = true
				} )
			end
		end
	end
end

function PanelUpdateTimerHandler( f28_arg0, f28_arg1 )
	local f28_local0 = OpLeaderboardDataController.GetScoped( f28_arg0 )
	if f28_local0.readDelayFail == true and f28_local0.readDelayTime < Engine.GetMilliseconds() then
		f28_local0.readDelayFail = false
		f28_local0.readDelayTime = 0
		OpLeaderboardDataController.Fetch()
	end
end

function PanelLeaderboardClearHandler( f29_arg0, f29_arg1 )
	f29_arg0:processEvent( {
		name = "opleaderboard_clear_elements",
		dispatchChildren = true
	} )
end

function PanelLeaderboardReadDelayFailHandler( f30_arg0, f30_arg1 )
	local f30_local0 = OpLeaderboardDataController.GetScoped( f30_arg0 )
	f30_local0.readDelayFail = true
	f30_local0.readDelayTime = Engine.GetMilliseconds() + 500
	f30_local0.gotLeaderboardData = false
end

function PanelLeaderboardRefreshHandler( f31_arg0, f31_arg1 )
	collectgarbage( "collect" )
	local f31_local0 = OpLeaderboardDataController.GetScoped( f31_arg0 )
	f31_local0.readDelayFail = false
	f31_local0.readDelayTime = 0
	f31_local0.gotLeaderboardData = true
	if f31_local0.initialFetch == true then
		f31_local0.initialFetch = false
		f31_local0.leaderboardPageTop = 0
		f31_local0.leaderboardPageRow = tonumber( Leaderboards.GetCurrentIndex( OpLeaderboardMenu.controllerIndex ) ) + 1
		OpLeaderboardDataController.FixCoords( f31_local0 )
	end
	OpLeaderboardDataController.SelectDelta( 0 )
end

function CellTextClearHandler( f32_arg0, f32_arg1 )
	f32_arg0:setText( "" )
end

function CellTextUpdateHandler( f33_arg0, f33_arg1 )
	local f33_local0 = OpLeaderboardDataController.GetScoped( f33_arg0 )
	local f33_local1 = f33_arg0.properties.controllerIndex
	local f33_local2 = f33_local0.leaderboardPageTop
	local f33_local3 = f33_arg0.properties.isPlayerRow
	local f33_local4 = f33_arg0.properties.rowScreenIndex
	local f33_local5 = f33_arg0.properties.colScreenIndex
	local f33_local6 = f33_arg0.properties.colDataIndex
	local f33_local7 = ""
	if not Leaderboards.IsUpdating() and f33_local0.gotLeaderboardData == true then
		if f33_local3 == true then
			local f33_local8 = Leaderboards.GetPlayerValue( f33_local1, f33_local6 )
			if f33_local8 ~= nil then
				f33_local7 = tostring( f33_local8 )
			end
		else
			local f33_local8 = Leaderboards.GetPlayerCount()
			local f33_local9 = f33_local2 + f33_local4
			if f33_local9 > 0 and f33_local9 <= f33_local8 then
				f33_arg0:animateToState( "default" )
				if f33_local6 == OpLeaderboard.Boards.NameDataIndex then
					local f33_local10 = Leaderboards.GetPlayerValue( f33_local1, OpLeaderboard.Boards.NameDataIndex )
					if f33_local10 ~= "" and f33_local10 == Leaderboards.GetValue( f33_local1, f33_local9 - 1, OpLeaderboard.Boards.NameDataIndex ) then
						f33_arg0:animateToState( "default_you" )
					end
				end
				if f33_local4 == f33_local0.leaderboardPageRow then
					f33_arg0:animateToState( "focused" )
				end
				f33_local7 = tostring( Leaderboards.GetValue( f33_local1, f33_local9 - 1, f33_local6 ) )
			end
		end
	end
	if Leaderboards.IsUpdating() or f33_local0.gotLeaderboardData == false then
		f33_local7 = ""
	end
	f33_arg0:setText( f33_local7 )
end

function CellRankIconClearHandler( f34_arg0, f34_arg1 )
	f34_arg0:animateToState( "default" )
end

function CellRankIconUpdateHandler( f35_arg0, f35_arg1 )
	local f35_local0 = OpLeaderboardDataController.GetScoped( f35_arg0 )
	if Leaderboards.IsUpdating() or f35_local0.gotLeaderboardData ~= true then
		f35_arg0:animateToState( "default" )
	else
		local f35_local1 = OpLeaderboardDataController.GetScoped( f35_arg0 )
		local f35_local2 = f35_arg0.properties.controllerIndex
		local f35_local3 = f35_local1.leaderboardPageTop
		local f35_local4 = f35_arg0.properties.isPlayerRow
		local f35_local5 = f35_arg0.properties.rowScreenIndex
		local f35_local6 = f35_arg0.properties.colScreenIndex
		local f35_local7 = f35_arg0.properties.colDataIndex
		local f35_local8 = ""
		if f35_local4 == true then
			f35_local8 = Leaderboards.GetPlayerValue( f35_local2, f35_local7 )
		else
			local f35_local9 = Leaderboards.GetPlayerCount()
			local f35_local10 = f35_local3 + f35_local5
			if f35_local10 > 0 and f35_local10 <= f35_local9 then
				f35_local8 = Leaderboards.GetValue( f35_local2, f35_local10 - 1, f35_local7 )
			end
		end
		if Leaderboards.IsUpdating() or f35_local1.gotLeaderboardData == false then
			f35_local8 = ""
		end
		if f35_local8 and f35_local8 ~= "" then
			f35_arg0:setImage( RegisterMaterial( f35_local8 ) )
			f35_arg0:animateToState( "showicon" )
		else
			f35_arg0:animateToState( "default" )
		end
	end
end

function RowButtonImageUpdateState( f36_arg0 )
	local f36_local0 = OpLeaderboardDataController.GetScoped( f36_arg0 )
	if Leaderboards.IsUpdating() or f36_local0.gotLeaderboardData ~= true then
		f36_arg0:animateToState( "default" )
	elseif f36_arg0.properties.rowScreenIndex == f36_local0.leaderboardPageRow then
		f36_arg0:animateToState( "focused" )
	else
		local f36_local1 = Leaderboards.GetPlayerCount()
		local f36_local2 = f36_local0.leaderboardPageTop + f36_arg0.properties.rowScreenIndex
		if f36_local2 < 1 or f36_local1 < f36_local2 then
			f36_arg0:animateToState( "hidden" )
		else
			local f36_local3 = false
			local f36_local4 = Leaderboards.GetPlayerValue( OpLeaderboardMenu.controllerIndex, 0 )
			if f36_local4 ~= "" and f36_local0.leaderboardPageTop + f36_arg0.properties.rowScreenIndex == tonumber( f36_local4 ) then
				f36_local3 = true
			end
			if Leaderboards.IsUpdating() or f36_local0.gotLeaderboardData == false then
				f36_arg0:animateToState( "default" )
			elseif f36_local3 == true then
				f36_arg0:animateToState( "default_you" )
			else
				f36_arg0:animateToState( "default" )
			end
		end
	end
end

function RowButtonImageSelectionChangedHandler( f37_arg0, f37_arg1 )
	RowButtonImageUpdateState( f37_arg0 )
end

function RowButtonImageButtonOverHandler( f38_arg0, f38_arg1 )
	RowButtonImageUpdateState( f38_arg0 )
end

function RowButtonImageButtonUpHandler( f39_arg0, f39_arg1 )
	RowButtonImageUpdateState( f39_arg0 )
end

function RowButtonBorderGeneralHandler( f40_arg0, f40_arg1 )
	local f40_local0 = OpLeaderboardDataController.GetScoped( f40_arg0 )
	if Leaderboards.IsUpdating() or f40_local0.gotLeaderboardData ~= true then
		f40_arg0:animateToState( "default" )
	elseif f40_arg0.properties.rowScreenIndex == f40_local0.leaderboardPageRow then
		f40_arg0:animateToState( "focused" )
	else
		f40_arg0:animateToState( "default" )
	end
end

function GetFooterText( f41_arg0 )
	local f41_local0 = OpLeaderboardDataController.GetScoped( f41_arg0 )
	local f41_local1 = nil
	if Leaderboards.IsUpdating() or f41_local0.gotLeaderboardData ~= true then
		f41_local1 = ""
	else
		local f41_local2 = Leaderboards.GetPlayerCount()
		if f41_local2 < 1 then
			f41_local1 = ""
		else
			f41_local1 = f41_local0.leaderboardPageTop + f41_local0.leaderboardPageRow .. "/" .. f41_local2
		end
	end
	return f41_local1
end

function FooterTextItemSelectionChangedHandler( f42_arg0, f42_arg1 )
	f42_arg0:setText( GetFooterText( f42_arg0 ) )
end

function FooterTextItemUpdateHandler( f43_arg0, f43_arg1 )
	f43_arg0:setText( GetFooterText( f43_arg0 ) )
end

function AddLeaderboardHeader( f44_arg0, f44_arg1 )
	local f44_local0 = CoD.TextSettings.TitleFontSmall
	local f44_local1 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.Leaderboard.Header.Rect )
	local f44_local2 = OperatorMenuUtil.UIGetItemUIImageColor( nil, OpLeaderboard.CenterPanel.Leaderboard.Header.Rect, Swatches.OpLeaderboard.Header.BackgroundColor, Swatches.OpLeaderboard.Header.BackgroundAlpha )
	local f44_local3 = OpLeaderboard.CenterPanel.Leaderboard.List.RowInitialXOffset - OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap
	f44_local1:addElement( f44_local2 )
	local f44_local4 = #f44_arg0.columnInfo
	for f44_local14, f44_local15 in ipairs( f44_arg0.columnInfo ) do
		local f44_local8 = f44_local15.width
		if f44_local14 == OpLeaderboard.GetDynamicColumnIndex( f44_arg0.categoryId ) then
			f44_local8 = OpLeaderboard.CenterPanel.Leaderboard.List.Rect.width
			for f44_local12, f44_local13 in ipairs( f44_arg0.columnInfo ) do
				if f44_local12 ~= f44_local14 then
					f44_local8 = f44_local8 - f44_local13.width
				end
			end
		end
		f44_local1:addElement( LUI.UIBackgroundPanel.new( {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = true,
			left = f44_local3,
			width = f44_local8 - OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap,
			top = 0,
			bottom = 0
		}, {
			drawBorder = false
		} ) )
		local f44_local9 = Engine.Localize( f44_local15.text )
		local f44_local10 = f44_local15.alignment
		local f44_local12 = OperatorMenuUtil.UIGetItemUIElement( nil, {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = f44_local3 + OpLeaderboard.CenterPanel.Leaderboard.List.RowTextHPadding,
			width = f44_local8 - 2 * OpLeaderboard.CenterPanel.Leaderboard.List.RowTextHPadding,
			top = -0.5 * f44_local0.Height,
			height = f44_local0.Height
		} )
		f44_local12:addElement( OperatorMenuUtil.UIGetItemUIText( nil, nil, f44_local9, CoD.TextStyle.None, f44_local0, Swatches.OpLeaderboard.Header.FontColor, Swatches.OpLeaderboard.Header.FontAlpha, f44_local10 ) )
		f44_local1:addElement( f44_local12 )
		f44_local3 = f44_local3 + f44_local8
	end
	f44_arg1:addElement( f44_local1 )
end

function AddLeaderboardAddRow( f45_arg0, f45_arg1, f45_arg2 )
	local f45_local0 = Engine.IsZombiesMode() and CoD.TextSettings.TitleFontTiny or CoD.TextSettings.TitleFontSmall
	local f45_local1 = Engine.IsZombiesMode() and CoD.TextSettings.TitleFontTiny or CoD.TextSettings.TitleFontSmallBold
	local f45_local2 = OpLeaderboardMenu.controllerIndex
	local f45_local3 = #f45_arg0.columnInfo
	local f45_local4 = false
	if f45_arg2 < 1 then
		f45_local4 = true
	end
	local f45_local5, f45_local6, f45_local7 = nil
	if f45_local4 == true then
		f45_local5 = OpLeaderboard.CenterPanel.Leaderboard.PlayerLine.Rect
		f45_local7 = OperatorMenuUtil.UIGetItemUIButtonNoStates( "opleaderboard_row_button_player" )
	else
		f45_local5 = {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			width = OpLeaderboard.CenterPanel.Leaderboard.List.Rect.width,
			top = (f45_arg2 - 1) * OpLeaderboard.CenterPanel.Leaderboard.List.RowVSkip + OpLeaderboard.CenterPanel.Leaderboard.List.RowOffset,
			height = OpLeaderboard.CenterPanel.Leaderboard.List.RowHeight
		}
		f45_local7 = OperatorMenuUtil.UIGetItemUIButtonNoStates( "opleaderboard_row_button_" .. tostring( f45_arg2 ) )
		f45_local7:makeFocusable()
		f45_local7:setHandleMouseButton( true )
	end
	f45_local7.properties = {
		isPlayerRow = f45_local4,
		rowScreenIndex = f45_arg2
	}
	local f45_local8 = {}
	OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local8, f45_local5 )
	f45_local7:registerAnimationState( "default", f45_local8 )
	local f45_local9 = {}
	OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local9, f45_local5 )
	f45_local7:registerAnimationState( "focused", f45_local9 )
	if f45_local4 ~= true then
		f45_local7:registerEventHandler( "button_over", RowButtonOverHandler )
		f45_local7:registerEventHandler( "button_up", RowButtonUpHandler )
		f45_local7:registerEventHandler( "gamepad_button", RowButtonGamepadButtonHandler )
		f45_local7:registerEventHandler( "button_action", RowButtonActionHandler )
		f45_local7:registerEventHandler( "gain_focus", rowButtonGainFocus )
		f45_local7:registerEventHandler( "lose_focus", rowButtonLoseFocus )
	end
	local f45_local10 = OperatorMenuUtil.UIGetItemUIImage( nil, nil, RegisterMaterial( "white" ), 1 )
	f45_local10.properties = {
		isPlayerRow = f45_local4,
		rowScreenIndex = f45_arg2
	}
	if f45_local4 == true then
		local f45_local11 = {}
		OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local11, nil )
		OperatorMenuUtil.UIItemDefAppendStateMaterial( f45_local11, RegisterMaterial( "white" ) )
		OperatorMenuUtil.UIItemDefAppendStateColor( f45_local11, Swatches.OpLeaderboard.PlayerLine.Color )
		OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local11, Swatches.OpLeaderboard.PlayerLine.Alpha )
		f45_local10:registerAnimationState( "default", f45_local11 )
	else
		local f45_local11 = {}
		OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local11, nil )
		OperatorMenuUtil.UIItemDefAppendStateMaterial( f45_local11, RegisterMaterial( "white" ) )
		OperatorMenuUtil.UIItemDefAppendStateColor( f45_local11, Swatches.OpLeaderboard.List.BackgroundColor )
		OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local11, Swatches.OpLeaderboard.List.BackgroundAlpha )
		f45_local10:registerAnimationState( "default", f45_local11 )
		local f45_local12 = {}
		OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local12, nil )
		OperatorMenuUtil.UIItemDefAppendStateMaterial( f45_local12, RegisterMaterial( "white" ) )
		OperatorMenuUtil.UIItemDefAppendStateColor( f45_local12, Swatches.OpLeaderboard.List.BackgroundYouColor )
		OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local12, Swatches.OpLeaderboard.List.BackgroundYouAlpha )
		f45_local10:registerAnimationState( "default_you", f45_local12 )
		local f45_local13 = {}
		OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local13, nil )
		OperatorMenuUtil.UIItemDefAppendStateMaterial( f45_local13, RegisterMaterial( "white" ) )
		OperatorMenuUtil.UIItemDefAppendStateColor( f45_local13, Swatches.OpLeaderboard.List.SelectedColor )
		OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local13, Swatches.OpLeaderboard.List.SelectedAlpha )
		f45_local10:registerAnimationState( "focused", f45_local13 )
		local f45_local14 = {}
		OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local14, nil )
		OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local14, 0 )
		f45_local10:registerAnimationState( "hidden", f45_local14 )
	end
	f45_local10:animateToState( "default" )
	if f45_local4 ~= true then
		f45_local10:registerEventHandler( "opleaderboard_selection_changed", RowButtonImageSelectionChangedHandler )
		f45_local10:registerEventHandler( "button_over", RowButtonImageButtonOverHandler )
		f45_local10:registerEventHandler( "button_up", RowButtonImageButtonUpHandler )
	end
	f45_local7:addElement( f45_local10 )
	local f45_local11 = OpLeaderboard.CenterPanel.Leaderboard.List.RowInitialXOffset - OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap
	for f45_local30, f45_local31 in ipairs( f45_arg0.columnInfo ) do
		local f45_local15 = f45_local31.width
		if f45_local30 == OpLeaderboard.GetDynamicColumnIndex( f45_arg0.categoryId ) then
			f45_local15 = OpLeaderboard.CenterPanel.Leaderboard.List.Rect.width
			for f45_local19, f45_local20 in ipairs( f45_arg0.columnInfo ) do
				if f45_local19 ~= f45_local30 then
					f45_local15 = f45_local15 - f45_local20.width
				end
			end
		end
		local f45_local16 = f45_local31.dataIndex
		local f45_local17 = f45_local31.lbVarType
		local f45_local18 = f45_local31.alignment
		local f45_local19 = 0
		if f45_local17 == LBVarType.Rank then
			f45_local19 = OpLeaderboard.CenterPanel.Leaderboard.List.RankIconX1 + OpLeaderboard.CenterPanel.Leaderboard.List.RankIconWidth + OpLeaderboard.CenterPanel.Leaderboard.List.RankIconX2
			local f45_local20 = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = f45_local11 + OpLeaderboard.CenterPanel.Leaderboard.List.RankIconX1,
				width = OpLeaderboard.CenterPanel.Leaderboard.List.RankIconWidth - OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap,
				top = OpLeaderboard.CenterPanel.Leaderboard.List.RankIconY + OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap,
				height = OpLeaderboard.CenterPanel.Leaderboard.List.RankIconHeight
			}
			local f45_local21 = nil
			if f45_local4 == true then
				f45_local21 = "opleaderboard_rankicon_player_" .. tostring( f45_local30 )
			else
				f45_local21 = "opleaderboard_rankicon_" .. tostring( f45_arg2 ) .. "_" .. tostring( f45_local30 )
			end
			local self = OperatorMenuUtil.UIGetItemUIImage( f45_local21, f45_local20, RegisterMaterial( "white" ), 0 )
			local f45_local23 = {}
			OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local23, f45_local20 )
			OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local23, 1 )
			self:registerAnimationState( "showicon", f45_local23 )
			self.properties = {}
			self.properties.controllerIndex = f45_local2
			self.properties.isPlayerRow = f45_local4
			self.properties.rowScreenIndex = f45_arg2
			self.properties.colScreenIndex = f45_local30
			self.properties.colDataIndex = f45_local16
			self.properties.lbVarType = f45_local17
			self.properties.alignment = f45_local18
			self:registerEventHandler( "opleaderboard_clear_elements", CellRankIconClearHandler )
			self:registerEventHandler( "opleaderboard_update_elements", CellRankIconUpdateHandler )
			f45_local7:addElement( self )
			f45_local16 = f45_local31.dataIndex + 1
		end
		local f45_local21 = OperatorMenuUtil.UIGetItemUIElement( nil, {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = f45_local11,
			width = f45_local15,
			top = OpLeaderboard.CenterPanel.Leaderboard.List.RowTextOffset,
			height = OpLeaderboard.CenterPanel.Leaderboard.Header.Rect.height
		} )
		local self = LUI.UIBackgroundPanel.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = 0,
			right = -OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap,
			top = OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap,
			bottom = 0
		}, {
			drawBorder = false
		} )
		self.id = "bgPanel"
		f45_local21:addElement( self )
		local f45_local23 = f45_local19
		if f45_local17 ~= LBVarType.Rank then
			f45_local23 = f45_local23 + OpLeaderboard.CenterPanel.Leaderboard.List.RowTextHPadding
		end
		local f45_local24 = 0
		if f45_local17 ~= LBVarType.Rank then
			f45_local24 = f45_local24 - OpLeaderboard.CenterPanel.Leaderboard.List.RowTextHPadding
		end
		local f45_local25 = OperatorMenuUtil.UIGetItemUIElement( nil, {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			left = f45_local23,
			right = f45_local24,
			top = -0.5 * f45_local0.Height + OpLeaderboard.CenterPanel.Leaderboard.List.RowAndColumnGap,
			height = f45_local0.Height
		} )
		f45_local21:addElement( f45_local25 )
		local f45_local26 = nil
		if f45_local4 == true then
			f45_local26 = "opleaderboard_cell_player_" .. tostring( f45_local30 )
		else
			f45_local26 = "opleaderboard_cell_" .. tostring( f45_arg2 ) .. "_" .. tostring( f45_local30 )
		end
		local f45_local27
		if f45_local4 == true then
			f45_local27 = Swatches.OpLeaderboard.PlayerLine.FontColor
			if not f45_local27 then
			
			else
				local f45_local28
				if f45_local4 == true then
					f45_local28 = Swatches.OpLeaderboard.PlayerLine.FontAlpha
					if not f45_local28 then
					
					else
						local f45_local29 = OperatorMenuUtil.UIGetItemUIText( f45_local26, nil, "", CoD.TextStyle.None, f45_local0, f45_local27, f45_local28, f45_local18 )
						f45_local29.properties = {}
						f45_local29.properties.controllerIndex = f45_local2
						f45_local29.properties.isPlayerRow = f45_local4
						f45_local29.properties.rowScreenIndex = f45_arg2
						f45_local29.properties.colScreenIndex = f45_local30
						f45_local29.properties.colDataIndex = f45_local16
						f45_local29.properties.lbVarType = f45_local17
						f45_local29.properties.alignment = f45_local18
						f45_local29:registerAnimationState( "default_you", {
							topAnchor = true,
							bottomAnchor = false,
							leftAnchor = true,
							rightAnchor = true,
							height = f45_local1.Height,
							font = f45_local1.Font,
							color = f45_local27,
							alpha = f45_local28,
							glowColor = nil
						} )
						if f45_local4 ~= true then
							f45_local29:registerAnimationState( "focused", {
								color = Swatches.OpLeaderboard.List.FontFocusedColor,
								alpha = Swatches.OpLeaderboard.List.FontFocusedAlpha,
								glowColor = Colors.generic_highlight_glow
							} )
						end
						f45_local29:registerEventHandler( "opleaderboard_clear_elements", CellTextClearHandler )
						f45_local29:registerEventHandler( "opleaderboard_update_elements", CellTextUpdateHandler )
						f45_local25:addElement( f45_local29 )
						f45_local7:addElement( f45_local21 )
						f45_local11 = f45_local11 + f45_local15
					end
				end
				f45_local28 = Swatches.OpLeaderboard.List.FontAlpha
			end
		end
		f45_local27 = Swatches.OpLeaderboard.List.FontColor
	end
	if f45_local4 ~= true then
		f45_local12 = "opleaderboard_cellborder_" .. tostring( f45_arg2 ) .. "_" .. tostring( colScreenIndex )
		f45_local13 = {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			left = -12,
			right = 12,
			top = -12,
			bottom = 12
		}
		f45_local14 = OperatorMenuUtil.UIGetItemUIImage( f45_local12, f45_local13, RegisterMaterial( "s1_9slice_highlight" ), 0 )
		f45_local14.properties = {}
		f45_local14.properties.rowScreenIndex = f45_arg2
		f45_local14:setup9SliceImage()
		f45_local14:setTileHorizontally( false )
		f45_local14:setTileVertically( false )
		f45_local30 = {}
		OperatorMenuUtil.UIItemDefAppendStateFullRect( f45_local30, f45_local13 )
		OperatorMenuUtil.UIItemDefAppendStateAlpha( f45_local30, 1 )
		f45_local14:registerAnimationState( "focused", f45_local30 )
		f45_local14:registerEventHandler( "opleaderboard_selection_changed", RowButtonBorderGeneralHandler )
		f45_local14:registerEventHandler( "opleaderboard_update_elements", RowButtonBorderGeneralHandler )
		f45_local14:registerEventHandler( "button_over", RowButtonBorderGeneralHandler )
		f45_local14:registerEventHandler( "button_up", RowButtonBorderGeneralHandler )
		f45_local7:addElement( f45_local14 )
	end
	f45_local7:animateToState( "default" )
	f45_arg1:addElement( f45_local7 )
	return f45_local7
end

function AddLeaderboard( f46_arg0, f46_arg1 )
	local f46_local0 = OpLeaderboardMenu.controllerIndex
	local f46_local1 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.Leaderboard.Rect )
	AddLeaderboardHeader( f46_arg0, f46_local1 )
	local f46_local2 = nil
	local f46_local3 = OperatorMenuUtil.UIGetItemUIVerticalList( nil, OpLeaderboard.CenterPanel.Leaderboard.List.Rect )
	OpLeaderboardDataController.uiitemList = f46_local3
	LUI.UIVerticalList.SetNoWrap( f46_local3, true )
	local f46_local4 = AddLeaderboardAddRow( f46_arg0, f46_local1, -1 )
	for f46_local5 = 1, OpLeaderboard.CenterPanel.Leaderboard.List.NumRowsToDisplay, 1 do
		local f46_local8 = AddLeaderboardAddRow( f46_arg0, f46_local3, f46_local5 )
		if f46_local5 == f46_arg0.leaderboardPageRow then
			f46_local2 = f46_local8
		end
	end
	f46_local3:animateToState( "default" )
	f46_local1:addElement( f46_local3 )
	local f46_local5 = OpLeaderboard.CenterPanel.Leaderboard.Footer.Font
	local f46_local6 = OpLeaderboard.CenterPanel.Leaderboard.Footer.Rect.width
	local f46_local7 = OpLeaderboard.CenterPanel.Leaderboard.Footer.Rect.height
	local f46_local9 = OpLeaderboard.CenterPanel.Leaderboard.Footer.TextWidth
	local f46_local8 = OpLeaderboard.CenterPanel.Leaderboard.Footer.GapX
	local f46_local10 = OpLeaderboard.CenterPanel.Leaderboard.Footer.IconWidth
	local f46_local11 = OpLeaderboard.CenterPanel.Leaderboard.Footer.IconHeight
	local f46_local12 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.Leaderboard.Footer.Rect )
	OpLeaderboardDataController.uiitemFooter = f46_local12
	local self = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		right = 0,
		width = f46_local9,
		top = -f46_local5.Height * 0.5,
		height = f46_local5.Height,
		font = f46_local5.Font,
		color = Swatches.OpLeaderboard.Footer.FontColor,
		alpha = Swatches.OpLeaderboard.Footer.FontAlpha,
		alignment = LUI.Alignment.Right
	} )
	self:registerEventHandler( "opleaderboard_selection_changed", FooterTextItemSelectionChangedHandler )
	self:registerEventHandler( "opleaderboard_update_elements", FooterTextItemUpdateHandler )
	f46_local12:addElement( self )
	local f46_local14 = {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = f46_local8,
		width = f46_local10,
		top = -f46_local11 * 0.5,
		height = f46_local11
	}
	local f46_local15 = OperatorMenuUtil.UIGetItemUIButtonNoStates( "opleaderboard_page_up_button" )
	f46_local15:makeFocusable()
	f46_local15:setHandleMouseButton( true )
	local f46_local16 = {}
	OperatorMenuUtil.UIItemDefAppendStateFullRect( f46_local16, f46_local14 )
	f46_local15:registerAnimationState( "default", f46_local16 )
	f46_local15:registerEventHandler( "button_action", ButtonActionHandlerPageUpButton )
	f46_local15:animateToState( "default" )
	local f46_local17 = OperatorMenuUtil.UIGetItemUIImage( nil, nil, RegisterMaterial( "s1_icon_up" ), 1 )
	local f46_local18 = {}
	OperatorMenuUtil.UIItemDefAppendStateFullRect( f46_local18, nil )
	OperatorMenuUtil.UIItemDefAppendStateMaterial( f46_local18, RegisterMaterial( "s1_icon_up" ) )
	OperatorMenuUtil.UIItemDefAppendStateColor( f46_local18, {
		r = 1,
		g = 1,
		b = 1
	} )
	OperatorMenuUtil.UIItemDefAppendStateAlpha( f46_local18, 1 )
	f46_local17:registerAnimationState( "default", f46_local18 )
	f46_local17:animateToState( "default" )
	f46_local15:addElement( f46_local17 )
	f46_local12:addElement( f46_local15 )
	local f46_local19 = {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = f46_local10 + f46_local8,
		width = f46_local10,
		top = -f46_local11 * 0.5,
		height = f46_local11
	}
	local f46_local20 = OperatorMenuUtil.UIGetItemUIButtonNoStates( "opleaderboard_page_down_button" )
	f46_local20:makeFocusable()
	f46_local20:setHandleMouseButton( true )
	local f46_local21 = {}
	OperatorMenuUtil.UIItemDefAppendStateFullRect( f46_local21, f46_local19 )
	f46_local20:registerAnimationState( "default", f46_local21 )
	f46_local20:registerEventHandler( "button_action", ButtonActionHandlerPageDownButton )
	f46_local20:animateToState( "default" )
	local f46_local22 = OperatorMenuUtil.UIGetItemUIImage( nil, nil, RegisterMaterial( "s1_icon_down" ), 1 )
	local f46_local23 = {}
	OperatorMenuUtil.UIItemDefAppendStateFullRect( f46_local23, nil )
	OperatorMenuUtil.UIItemDefAppendStateMaterial( f46_local23, RegisterMaterial( "s1_icon_down" ) )
	OperatorMenuUtil.UIItemDefAppendStateColor( f46_local23, {
		r = 1,
		g = 1,
		b = 1
	} )
	OperatorMenuUtil.UIItemDefAppendStateAlpha( f46_local23, 1 )
	f46_local22:registerAnimationState( "default", f46_local23 )
	f46_local22:animateToState( "default" )
	f46_local20:addElement( f46_local22 )
	f46_local12:addElement( f46_local20 )
	f46_local1:addElement( f46_local12 )
	f46_arg1:addElement( f46_local1 )
	if f46_local2 then
		f46_local2:processEvent( {
			name = "gain_focus"
		} )
	end
end

function PotentiallyAddDebugStuff( f47_arg0, f47_arg1, f47_arg2 )
	if Engine.IsDevelopmentBuild() and OperatorMenuUtil.DebugAddDebugInfoAndButtons == true then
		local f47_local0 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.DebugPanel.Text.Rect )
		OperatorMenuUtil.UIItemAddWireframe( f47_local0, OpLeaderboard.CenterPanel.DebugPanel.Text.Rect )
		f47_local0:addElement( OperatorMenuUtil.UIGetItemUIText( nil, nil, DebugGetDebugTextString( f47_arg0, f47_arg2 ), CoD.TextStyle.None, CoD.TextSettings.TitleFontSmall, Swatches.OpLeaderboard.DebugFontColor, Swatches.OpLeaderboard.FontAlpha, LUI.Alignment.Center ) )
		f47_arg1:addElement( f47_local0 )
		local f47_local1 = OperatorMenuUtil.UIGetItemUIElement( nil, OpLeaderboard.CenterPanel.DebugPanel.ButtonRenderMode.Rect )
		OperatorMenuUtil.UIItemAddWireframe( f47_local1, OpLeaderboard.CenterPanel.DebugPanel.ButtonRenderMode.Rect )
		local f47_local2 = OperatorMenuUtil.UIGetItemUIButtonDebug( nil, nil, DebugButtonRenderModeHandler )
		local f47_local3 = OperatorMenuUtil.UIGetItemUIText( nil, nil, DebugGetDebugButtonRenderModeString( f47_arg0, f47_arg2 ), CoD.TextStyle.None, CoD.TextSettings.TitleFontSmall, Swatches.OpLeaderboard.DebugFontColor, Swatches.OpLeaderboard.FontAlpha, LUI.Alignment.Center )
		f47_local1:addElement( f47_local2 )
		f47_local1:addElement( f47_local3 )
		f47_arg1:addElement( f47_local1 )
	end
end

function OpLeaderboardInfo( f48_arg0, f48_arg1 )
	local f48_local0 = LUI.MenuTemplate.new( f48_arg0, {
		menu_title = OpLeaderboard.GetLabel( f48_arg1.categoryId ),
		uppercase_title = true,
		do_not_add_friends_helper = true
	} )
	local f48_local1 = OpLeaderboardDataController.GetScoped()
	OpLeaderboardDataController.uiitemPanel = nil
	OpLeaderboardDataController.uiitemList = nil
	OpLeaderboardDataController.uiitemFooter = nil
	OpLeaderboardDataController.Init( f48_arg1.categoryId )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self.properties = {}
	f48_local0:addElement( self )
	OperatorMenuUtil.InitPanels( "opleaderboard", 0 )
	local f48_local3 = CreateInfoPanel()
	OpLeaderboardDataController.uiitemPanel = f48_local3
	AddFilterText( f48_local1, f48_local3 )
	AddLeaderboard( f48_local1, f48_local3 )
	f48_local3:registerEventHandler( "opleaderboard_update_timer", PanelUpdateTimerHandler )
	f48_local3:addElement( OperatorMenuUtil.UIGetItemUITimer( "opleaderboard_update_timer_id", "opleaderboard_update_timer", 1000, false ) )
	f48_local3:registerEventHandler( "leaderboard_clear", PanelLeaderboardClearHandler )
	f48_local3:registerEventHandler( "leaderboard_read_delayfail", PanelLeaderboardReadDelayFailHandler )
	f48_local3:registerEventHandler( "leaderboard_refresh", PanelLeaderboardRefreshHandler )
	f48_local3:registerEventHandler( "menu_create", function ( element, event )
		if Engine.HasSpeechFeature() and LUI.MenuAutoNav.IsRunning() then
			return 
		else
			OpLeaderboardDataController.Fetch()
		end
	end )
	PotentiallyAddDebugStuff( f48_local1, f48_local3, f48_arg1.exclusiveController )
	self:addElement( f48_local3 )
	LUI.ButtonHelperText.ClearHelperTextObjects( f48_local0.help, {
		side = "all"
	} )
	LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = Engine.Localize( "@LUA_MENU_FILTER" ),
		side = "right",
		clickable = true,
		priority = 0
	}, OnChangeFilterButton )
	LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@LUA_MENU_TOP" ),
		side = "right",
		clickable = true,
		priority = 0
	}, OnTopOfListButton )
	if Engine.IsGamepadEnabled() then
		LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_dpad_left",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_UP" ),
			side = "right",
			clickable = true,
			priority = 0
		}, OnPageUpButton )
		LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_dpad_right",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_DOWN" ),
			side = "right",
			clickable = true,
			priority = 0
		}, OnPageDownButton )
	else
		LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_page_up",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_UP" ),
			side = "right",
			clickable = true,
			priority = 0
		}, OnPageUpButton )
		LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_page_down",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_DOWN" ),
			side = "right",
			clickable = true,
			priority = 0
		}, OnPageDownButton )
	end
	if Engine.IsXB3() or Engine.IsXbox360() then
		LUI.ButtonHelperText.AddHelperTextObject( f48_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_action",
			helper_text = Engine.Localize( "@XBOXLIVE_VIEW_PROFILE" ),
			side = "right",
			clickable = false,
			priority = 0
		}, RowButtonActionHandler )
	end
	f48_local0:AddBackButton( OnBackButton )
	Engine.SetNpPlusNotifyAsyncMultiplay()
	return f48_local0
end

LUI.MenuBuilder.registerType( "OpLeaderboardInfo", OpLeaderboardInfo )
LUI.FlowManager.RegisterStackPushBehaviour( "OpLeaderboardMain", PersistentBackground.StackFunc( PersistentBackground.Variants.LeaderboardInfoBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "OpLeaderboardMain", PersistentBackground.StackFunc( PersistentBackground.Variants.LeaderboardInfoBackground ) )
LockTable( _M )
