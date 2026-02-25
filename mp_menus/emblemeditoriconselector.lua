CoD.EmblemEditorIconSelector = {}
CoD.EmblemEditorIconSelector.GridWidth = 537
CoD.EmblemEditorIconSelector.GridHeight = 545
CoD.EmblemEditorIconSelector.ContentPaneY = 0
CoD.EmblemEditorIconSelector.EmblemPaneWidth = 240
CoD.EmblemEditorIconSelector.IconRowsPerPage = 5
CoD.EmblemEditorIconSelector.IconColumnsPerPage = 5
CoD.EmblemEditorIconSelector.EmblemTitleY = 420
CoD.EmblemEditorIconSelector.EmblemDescY = CoD.EmblemEditorIconSelector.EmblemTitleY + CoD.TextSettings.BodyFont.Height
CoD.EmblemEditorIconSelector.EmblemDescWidth = CoD.EmblemEditor.EmblemWidth + 150
CoD.EmblemEditorIconSelector.ProgressBarTop = 545
CoD.EmblemEditorIconSelector.EmblemFilterId = 1
CoD.EmblemEditorIconSelector.TypeFilterId = 2
CoD.EmblemEditorIconSelector.ShapesFilterId = 3
CoD.EmblemEditorIconSelector.LegacyFilterId = 4
CoD.EmblemEditorIconSelector.Legacy2FilterId = 5
CoD.EmblemEditorIconSelector.EmblemTab = 1
CoD.EmblemEditorIconSelector.TypeTab = 2
CoD.EmblemEditorIconSelector.ShapesTab = 3
CoD.EmblemEditorIconSelector.LegacyTab = 4
CoD.EmblemEditorIconSelector.Legacy2Tab = 5
CoD.EmblemEditorIconSelector.EMBLEMS_INVALID_ICON_ID = -1
CoD.EmblemEditorIconSelector.EMBLEMS_INVALID_ICON_INDEX = -1
CoD.EmblemEditorIconSelector.ClearDescription = function ( f1_arg0, f1_arg1 )
	f1_arg0.challengeName:setText( "" )
	f1_arg0.challengeDesc:setText( "" )
	f1_arg0.progressBar:animateToState( "hidden" )
end

CoD.EmblemEditorIconSelector.SetDefaultIconInformation = function ( f2_arg0, f2_arg1 )
	local f2_local0 = Engine.EmblemFilterIconID( f2_arg1.controller, 0, f2_arg1.tab.filterId, f2_arg1.tab.selectedIconIndex )
	local f2_local1 = tonumber( Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.ID, f2_local0, EmblemIconTable.Cols.UnlockLevel ) )
	local f2_local2, f2_local3, f2_local4 = Cac.GetItemLockState( f2_arg1.controller, nil, Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.ID, f2_local0, EmblemIconTable.Cols.Image ), true )
	if f2_local3 == Cac.ItemLockStatus.DlcRequired then
		f2_arg0.challengeName:setText( "" )
		f2_arg0.challengeDesc:setText( f2_local4 )
		f2_arg0.progressBar:animateToState( "hidden" )
		CoD.EmblemEditorIconSelector.AddStoreButton( f2_arg0 )
	elseif f2_local1 and f2_local1 > 0 then
		local f2_local5 = Engine.Localize( "LUA_MENU_ITEM_LEVEL_UNLOCK_DESC", f2_local1 + 1 )
		f2_arg0.challengeName:setText( Rank.GetFullRank( f2_local1 ) )
		f2_arg0.challengeDesc:setText( f2_local5 )
		f2_arg0.progressBar:animateToState( "default" )
		CoD.EmblemEditorIconSelector.RemoveStoreButton( f2_arg0 )
	else
		f2_arg0.challengeName:setText( "" )
		f2_arg0.challengeDesc:setText( "" )
		f2_arg0.progressBar:animateToState( "hidden" )
		CoD.EmblemEditorIconSelector.RemoveStoreButton( f2_arg0 )
	end
end

CoD.EmblemEditorIconSelector.SetEmblemInformation = function ( f3_arg0, f3_arg1 )
	if f3_arg1.challengeInfo then
		f3_arg0.challengeName:setText( f3_arg1.challengeInfo.challengeName )
		f3_arg0.challengeDesc:setText( f3_arg1.challengeInfo.challengeDesc )
		f3_arg0.progressBar:animateToState( "default" )
		f3_arg0.progressBar:processEvent( {
			name = "update_progress_bar",
			progress = f3_arg1.challengeInfo.progress,
			toNext = f3_arg1.challengeInfo.target
		} )
	else
		f3_arg0.challengeName:setText( "" )
		f3_arg0.challengeDesc:setText( "" )
		f3_arg0.progressBar:animateToState( "hidden" )
	end
	CoD.EmblemEditorIconSelector.RemoveStoreButton( f3_arg0 )
end

CoD.EmblemEditorIconSelector.ShowSelectButton = function ( f4_arg0, f4_arg1 )
	f4_arg0.isCurrentChoiceAvailable = true
end

CoD.EmblemEditorIconSelector.HideSelectButton = function ( f5_arg0, f5_arg1 )
	f5_arg0.isCurrentChoiceAvailable = false
end

CoD.EmblemEditorIconSelector.IconSelected = function ( f6_arg0, f6_arg1 )
	if f6_arg0.isCurrentChoiceAvailable then
		if f6_arg1.selectedIconId then
			Engine.SetEmblemIconAsOld( f6_arg1.controller, f6_arg1.selectedIconId )
		end
		Engine.PlaySound( CoD.SFX.MouseClick )
		LUI.FlowManager.RequestLeaveMenu( f6_arg0, nil, nil, {
			openEditLayerEvent = "editLayerIcon"
		} )
	elseif f6_arg1.selectedIconId then
		local f6_local0, f6_local1, f6_local2 = Cac.GetItemLockState( f6_arg1.controller, nil, Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.ID, f6_arg1.selectedIconId, EmblemIconTable.Cols.Image ), true )
		if f6_local1 == Cac.ItemLockStatus.DlcRequired then
			local f6_local3 = Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.ID, f6_arg1.selectedIconId, EmblemIconTable.Cols.DLCLevelRequired )
			local f6_local4 = Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.ID, f6_arg1.selectedIconId, EmblemIconTable.Cols.DLCEarlyAccess ) == "1"
			if f6_local3 and f6_local3 ~= "" then
				Dlc.TryOpenStore( f6_arg1.controller, f6_local3, f6_local4 )
			end
		end
	end
end

CoD.EmblemEditorIconSelector.IconSelectorBackButtonPressed = function ( f7_arg0, f7_arg1 )
	if f7_arg0.selectedLayerIconID == CoD.EmblemEditorIconSelector.EMBLEMS_INVALID_ICON_ID then
		Engine.ExecNow( "emblemClear", f7_arg1.controller )
	else
		Engine.ExecNow( "emblemSetSelectedLayerIconId " .. f7_arg0.selectedLayerIconID, f7_arg1.controller )
	end
	LUI.FlowManager.RequestLeaveMenu( f7_arg0 )
end

CoD.EmblemEditorIconSelector.IsValidEmblemIconForCategory = function ( f8_arg0, f8_arg1, f8_arg2 )
	if Engine.GetEmblemIconIndexInCategory( f8_arg0, f8_arg1, f8_arg2 ) ~= CoD.EmblemEditorIconSelector.EMBLEMS_INVALID_ICON_INDEX then
		return true
	else
		return false
	end
end

CoD.EmblemEditorIconSelector.GetTabSelected = function ( f9_arg0, f9_arg1 )
	local f9_local0 = nil
	if CoD.EmblemEditor.CurrentCarouselInfo ~= nil then
		f9_local0 = Engine.GetSelectedLayerIconID( f9_arg0, CoD.EmblemEditor.CurrentCarouselInfo.cardIndex - 1 )
	end
	f9_arg1.selectedLayerIconID = f9_local0
	if CoD.EmblemEditorIconSelector.IsValidEmblemIconForCategory( f9_arg0, CoD.EmblemEditorIconSelector.EmblemFilterId, f9_local0 ) then
		f9_arg1.tabSelected = CoD.EmblemEditorIconSelector.EmblemTab
		f9_arg1.selectedIconIndex = Engine.GetEmblemIconIndexInCategory( f9_arg0, CoD.EmblemEditorIconSelector.EmblemFilterId, f9_local0 )
	elseif CoD.EmblemEditorIconSelector.IsValidEmblemIconForCategory( f9_arg0, CoD.EmblemEditorIconSelector.ShapesFilterId, f9_local0 ) then
		f9_arg1.tabSelected = CoD.EmblemEditorIconSelector.ShapesTab
		f9_arg1.selectedIconIndex = Engine.GetEmblemIconIndexInCategory( f9_arg0, CoD.EmblemEditorIconSelector.ShapesFilterId, f9_local0 )
	elseif CoD.EmblemEditorIconSelector.IsValidEmblemIconForCategory( f9_arg0, CoD.EmblemEditorIconSelector.LegacyFilterId, f9_local0 ) then
		f9_arg1.tabSelected = CoD.EmblemEditorIconSelector.LegacyTab
		f9_arg1.selectedIconIndex = Engine.GetEmblemIconIndexInCategory( f9_arg0, CoD.EmblemEditorIconSelector.LegacyFilterId, f9_local0 )
	elseif CoD.EmblemEditorIconSelector.IsValidEmblemIconForCategory( f9_arg0, CoD.EmblemEditorIconSelector.Legacy2FilterId, f9_local0 ) then
		f9_arg1.tabSelected = CoD.EmblemEditorIconSelector.Legacy2Tab
		f9_arg1.selectedIconIndex = Engine.GetEmblemIconIndexInCategory( f9_arg0, CoD.EmblemEditorIconSelector.Legacy2FilterId, f9_local0 )
	elseif CoD.EmblemEditorIconSelector.IsValidEmblemIconForCategory( f9_arg0, CoD.EmblemEditorIconSelector.TypeFilterId, f9_local0 ) then
		f9_arg1.tabSelected = CoD.EmblemEditorIconSelector.TypeTab
		f9_arg1.selectedIconIndex = Engine.GetEmblemIconIndexInCategory( f9_arg0, CoD.EmblemEditorIconSelector.TypeFilterId, f9_local0 )
	else
		f9_arg1.tabSelected = 1
		f9_arg1.selectedIconIndex = 0
	end
end

CoD.EmblemEditorIconSelector.CreateEmblemPane = function ( f10_arg0 )
	local self = LUI.UIElement.new()
	self:setLeftRight( true, false, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneX + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	self:setTopBottom( true, false, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.BorderWidth, CoD.EmblemEditor.EmblemPaneY + CoD.EmblemEditor.EmblemWidth - CoD.EmblemEditor.BorderWidth )
	f10_arg0:addElement( self )
	local f10_local1 = LUI.UIElement.new()
	f10_local1:setLeftRight( true, true, 0, 0 )
	f10_local1:setTopBottom( true, true, 0, 0 )
	self:addElement( f10_local1 )
	f10_local1:setupEmblem()
	local f10_local2 = LUI.UIElement.new()
	f10_local2:setLeftRight( true, true, 0, 0 )
	f10_local2:setTopBottom( true, true, 0, 0 )
	local f10_local3 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f10_local3.borderThickness = 2
	f10_local3.color = Colors.white
	f10_local3.depth = CoD.Depths.Default
	f10_local3.alpha = 0.1
	f10_local2:addElement( LUI.UIBorder.new( f10_local3 ) )
	self:addElement( f10_local2 )
end

CoD.EmblemEditorIconSelector.CreateTabs = function ( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg0.grid
	local self = LUI.UIElement.new()
	self:setLeftRight( true, true, 0, 0 )
	self:setTopBottom( true, true, CoD.TextSettings.BodyFont.Height + 10, 0 )
	f11_local0:addElement( self )
	local f11_local2 = CoD.MFTabManager.new( self, {
		left = 0,
		top = 0,
		right = 0,
		bottom = 25,
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false
	}, false )
	f11_local2:keepRightBumperAlignedToHeader( false )
	f11_local0.tabManager = f11_local2
	f11_local0:addElement( f11_local2 )
	f11_local2.tabSelected = f11_arg0.tabSelected
	f11_local2.selectedIconIndex = f11_arg0.selectedIconIndex
	f11_local2:addTab( f11_arg1, "MENU_EMBLEM_SELECTOR_EMBLEMS_TAB", CoD.EmblemEditorIconSelector.PrepareEmblemsTab )
	f11_local2:addTab( f11_arg1, "MENU_EMBLEM_SELECTOR_TYPE_TAB", CoD.EmblemEditorIconSelector.PrepareTypeTab )
	f11_local2:addTab( f11_arg1, "LUA_MP_FRONTEND_SHAPES", CoD.EmblemEditorIconSelector.PrepareShapesTab )
	local f11_local3 = LUI.FlowManager.GetMenuScopedDataByMenuName( "emblem_editor" )
	if f11_local3.emblemIndex and Engine.DoesEmblemSlotHaveLegacyIcons( f11_local3.exclusiveControllerIndex, f11_local3.emblemIndex ) then
		f11_local2:addTab( f11_arg1, Engine.ToUpperCase( Engine.Localize( "MENU_LEGACY" ) ), CoD.EmblemEditorIconSelector.PrepareLegacyTab )
		f11_local2:addTab( f11_arg1, "MPUI_MISC_CAPS", CoD.EmblemEditorIconSelector.PrepareLegacy2Tab )
	end
	f11_local2:refreshTab( f11_arg1 )
end

CoD.EmblemEditorIconSelector.SetupGamepadButton = function ( f12_arg0 )
	f12_arg0.handleGamepadButton = CoD.EmblemEditorIconSelector.HandleGamepadButton
	f12_arg0:registerEventHandler( "selection_changed", CoD.EmblemEditorIconSelector.SelectionChanged )
	f12_arg0:registerEventHandler( "selection_clicked", CoD.EmblemEditorIconSelector.SelectionClicked )
end

CoD.EmblemEditorIconSelector.SelectionClicked = function ( f13_arg0, f13_arg1 )
	CoD.EmblemEditorIconSelector.SelectionChanged( f13_arg0, f13_arg1 )
	f13_arg0:dispatchEventToParent( {
		name = "select_button_pressed",
		controller = f13_arg1.controller
	} )
end

CoD.EmblemEditorIconSelector.GetChallengeInformation = function ( f14_arg0, f14_arg1 )
	local f14_local0 = Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.ID, f14_arg1, EmblemIconTable.Cols.Challenge )
	if not f14_local0 or f14_local0 == "" then
		return nil
	end
	local f14_local1 = {}
	local f14_local2, f14_local3 = ParseChallengeName( f14_local0 )
	local f14_local4 = GetFieldForChallenge( f14_local2, AllChallengesTable.Cols.Name )
	if f14_local4 == "CHALLENGE_EAGLE_EYE" or f14_local4 == "CHALLENGE_BRAIN_SURGEON" then
		local f14_local5 = f14_local2
		local f14_local6, f14_local7 = string.find( f14_local2, "iw5" )
		if f14_local6 then
			f14_local5 = Cac.GetNameFromStatsTable( string.sub( f14_local2, f14_local6 ) )
		end
		f14_local1.challengeName = f14_local5 .. " " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
	else
		local f14_local6 = string.sub( f14_local2, 4, string.find( f14_local2, "_", 4 ) - 1 )
		if f14_local6 == "dm" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_DEATHMATCH" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "dom" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_DOMINATION" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "sd" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_SEARCH_AND_DESTROY" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "war" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_WAR" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "ctf" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_CTF" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "gun" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_GUN" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "infect" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_INFECT" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "conf" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_CONF" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "hp" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_HP" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "sr" then
			f14_local1.challengeName = Engine.Localize( "@LUA_MENU_SR" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "horde" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_HORDE" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "ball" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_BALL" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		elseif f14_local6 == "twar" then
			f14_local1.challengeName = Engine.Localize( "@MPUI_TWAR" ) .. " - " .. GetChallengeNameWithTier( f14_local2, f14_local3 )
		else
			f14_local1.challengeName = GetChallengeNameWithTier( f14_local2, f14_local3 )
		end
	end
	local f14_local5 = GetChallengeProgress( f14_arg0, f14_local2 )
	local f14_local6 = GetChallengeTarget( f14_local2, f14_local3 )
	f14_local1.challengeDesc = Engine.Localize( GetFieldForChallenge( f14_local2, AllChallengesTable.Cols.Desc ), f14_local6 )
	f14_local1.progress = f14_local5
	f14_local1.target = f14_local6
	return f14_local1
end

CoD.EmblemEditorIconSelector.ShowChallengeInformation = function ( f15_arg0, f15_arg1, f15_arg2 )
	local f15_local0 = CoD.EmblemEditorIconSelector.GetChallengeInformation( f15_arg0, f15_arg2 )
	if f15_local0 then
		f15_arg1:dispatchEventToParent( {
			name = "set_emblem_information",
			controller = f15_arg0,
			challengeInfo = f15_local0
		} )
	else
		f15_arg1:dispatchEventToParent( {
			name = "set_default_emblem_information",
			controller = f15_arg0,
			tab = f15_arg1
		} )
	end
end

CoD.EmblemEditorIconSelector.SelectionChangedPlaySound = function ()
	Engine.PlaySound( CoD.SFX.MouseOver )
end

CoD.EmblemEditorIconSelector.SelectedIconAction = function ( f17_arg0, f17_arg1, f17_arg2 )
	if f17_arg1.selectedIconId then
		Engine.SetEmblemIconAsOld( f17_arg0, f17_arg1.selectedIconId )
	end
	f17_arg1.selectedIconIndex = f17_arg2
	if f17_arg2 < f17_arg1.actualTotalIcons then
		local f17_local0 = Engine.EmblemFilterIconID( f17_arg0, 0, f17_arg1.filterId, f17_arg1.selectedIconIndex )
		f17_arg1.selectedIconId = f17_local0
		CoD.EmblemEditorIconSelector.ShowChallengeInformation( f17_arg0, f17_arg1, f17_local0 )
		CoD.EmblemEditorIconSelector.SelectButtonVisibility( f17_arg1, f17_arg0, f17_local0 )
		CoD.EmblemEditorIconSelector.SelectionChangedPlaySound()
	else
		f17_arg1.selectedIconId = nil
		Engine.ExecNow( "emblemSetEmptyBoxIconId" )
		f17_arg1:dispatchEventToParent( {
			name = "hide_select_button",
			controller = f17_arg0
		} )
		f17_arg1:dispatchEventToParent( {
			name = "set_emblem_information",
			controller = f17_arg0,
			challengeInfo = nil
		} )
	end
end

CoD.EmblemEditorIconSelector.SelectionChanged = function ( f18_arg0, f18_arg1 )
	CoD.EmblemEditorIconSelector.SelectedIconAction( f18_arg1.controller, f18_arg0, f18_arg1.iconIndex )
	CoD.EmblemEditorIconSelector.GetStartingAndEndingRowNumber( f18_arg0 )
	f18_arg0:setupEmblemIcons( f18_arg1.controller, f18_arg0.selectedIconIndex, f18_arg0.filterId, CoD.EmblemEditorIconSelector.StartingRowNumber, CoD.EmblemEditorIconSelector.EndingRowNumber )
end

CoD.EmblemEditorIconSelector.SetIconIndex = function ( f19_arg0, f19_arg1, f19_arg2, f19_arg3 )
	local f19_local0 = nil
	if f19_arg2 == 0 and f19_arg3 == 0 then
		return 
	elseif f19_arg2 ~= 0 then
		f19_local0 = f19_arg1.selectedIconIndex + f19_arg2
	elseif f19_arg3 ~= 0 then
		f19_local0 = f19_arg1.selectedIconIndex + f19_arg3
	end
	if f19_arg1.actualTotalIcons <= f19_local0 and f19_local0 <= f19_arg1.totalIcons - 1 then
		f19_local0 = f19_arg1.actualTotalIcons - 1
	end
	if f19_arg1.totalIcons - 1 < f19_local0 or f19_local0 < 0 then
		return 
	end
	CoD.EmblemEditorIconSelector.SelectedIconAction( f19_arg0, f19_arg1, f19_local0 )
end

CoD.EmblemEditorIconSelector.HandleGamepadButton = function ( f20_arg0, f20_arg1 )
	if not LUI.FlowManager.IsMenuTopmost( Engine.GetLuiRoot(), "emblem_editor_icon_selector" ) then
		return false
	elseif LUI.UIElement.handleGamepadButton( f20_arg0, f20_arg1 ) == true then
		return true
	end
	local f20_local0 = 0
	local f20_local1 = 0
	if f20_arg1.down == true then
		if f20_arg1.qualifier == "mousewheel" then
			if f20_arg1.button == "up" then
				CoD.EmblemEditorIconSelector.ShiftPage( f20_arg1.controller, f20_arg0, true )
			elseif f20_arg1.button == "down" then
				CoD.EmblemEditorIconSelector.ShiftPage( f20_arg1.controller, f20_arg0, false )
			end
			CoD.EmblemEditorIconSelector.SelectionChangedPlaySound()
			return 
		elseif f20_arg1.button == "primary" and f20_arg0.selectedIconIndex < f20_arg0.actualTotalIcons then
			f20_arg0:dispatchEventToParent( {
				name = "select_button_pressed",
				controller = f20_arg1.controller,
				selectedIconId = f20_arg0.selectedIconId
			} )
		elseif f20_arg1.button == "right" then
			f20_local0 = 1
		elseif f20_arg1.button == "left" then
			f20_local0 = -1
		elseif f20_arg1.button == "up" then
			f20_local1 = -CoD.EmblemEditorIconSelector.IconColumnsPerPage
		elseif f20_arg1.button == "down" then
			f20_local1 = CoD.EmblemEditorIconSelector.IconColumnsPerPage
		end
	end
	CoD.EmblemEditorIconSelector.SetIconIndex( f20_arg1.controller, f20_arg0, f20_local0, f20_local1 )
	CoD.EmblemEditorIconSelector.GetStartingAndEndingRowNumber( f20_arg0 )
	f20_arg0:setupEmblemIcons( f20_arg1.controller, f20_arg0.selectedIconIndex, f20_arg0.filterId, CoD.EmblemEditorIconSelector.StartingRowNumber, CoD.EmblemEditorIconSelector.EndingRowNumber )
	if f20_arg0.selectedIconIndex <= f20_arg0.actualTotalIcons - 1 then
		CoD.EmblemEditorIconSelector.ShowChallengeInformation( f20_arg1.controller, f20_arg0, Engine.EmblemFilterIconID( f20_arg1.controller, 0, f20_arg0.filterId, f20_arg0.selectedIconIndex ) )
	end
end

CoD.EmblemEditorIconSelector.ShiftPage = function ( f21_arg0, f21_arg1, f21_arg2 )
	local f21_local0 = CoD.EmblemEditorIconSelector.IconRowsPerPage
	local f21_local1 = CoD.EmblemEditorIconSelector.IconColumnsPerPage
	local f21_local2 = CoD.EmblemEditorIconSelector.StartingRowNumber
	local f21_local3 = CoD.EmblemEditorIconSelector.EndingRowNumber
	local f21_local4, f21_local5 = nil
	if f21_arg1.totalIcons <= f21_local0 * f21_local1 then
		return 
	elseif f21_arg2 then
		f21_local4 = f21_local2 - f21_local0
		if f21_local4 < 0 then
			f21_local4 = 0
		end
		f21_local5 = f21_local4 + f21_local0
	else
		f21_local5 = f21_local3 + f21_local0
		if f21_arg1.totalIcons / f21_local1 < f21_local5 then
			f21_local5 = math.floor( f21_arg1.totalIcons / f21_local1 )
		end
		f21_local4 = f21_local5 - f21_local0
	end
	f21_arg1.selectedIconIndex = f21_local4 * f21_local1
	CoD.EmblemEditorIconSelector.StartingRowNumber = f21_local4
	CoD.EmblemEditorIconSelector.EndingRowNumber = f21_local5
	CoD.EmblemEditorIconSelector.SelectButtonVisibility( f21_arg1, f21_arg0, Engine.EmblemFilterIconID( f21_arg0, 0, f21_arg1.filterId, f21_arg1.selectedIconIndex ) )
	f21_arg1:setupEmblemIcons( f21_arg0, f21_arg1.selectedIconIndex, f21_arg1.filterId, f21_local4, f21_local5 )
end

CoD.EmblemEditorIconSelector.PrepareEmblemsTab = function ( f22_arg0, f22_arg1 )
	local f22_local0 = CoD.EmblemEditorIconSelector.SetupTabData( f22_arg1, f22_arg0, CoD.EmblemEditorIconSelector.EmblemFilterId )
	f22_local0.tabManager = f22_arg0
	f22_local0:registerEventHandler( "close_tab", CoD.EmblemEditorIconSelector.CloseTab )
	return f22_local0
end

CoD.EmblemEditorIconSelector.PrepareShapesTab = function ( f23_arg0, f23_arg1 )
	local f23_local0 = CoD.EmblemEditorIconSelector.SetupTabData( f23_arg1, f23_arg0, CoD.EmblemEditorIconSelector.ShapesFilterId )
	f23_local0.tabManager = f23_arg0
	f23_local0:registerEventHandler( "close_tab", CoD.EmblemEditorIconSelector.CloseTab )
	return f23_local0
end

CoD.EmblemEditorIconSelector.PrepareLegacyTab = function ( f24_arg0, f24_arg1 )
	local f24_local0 = CoD.EmblemEditorIconSelector.SetupTabData( f24_arg1, f24_arg0, CoD.EmblemEditorIconSelector.LegacyFilterId )
	f24_local0.tabManager = f24_arg0
	f24_local0:registerEventHandler( "close_tab", CoD.EmblemEditorIconSelector.CloseTab )
	return f24_local0
end

CoD.EmblemEditorIconSelector.PrepareLegacy2Tab = function ( f25_arg0, f25_arg1 )
	local f25_local0 = CoD.EmblemEditorIconSelector.SetupTabData( f25_arg1, f25_arg0, CoD.EmblemEditorIconSelector.Legacy2FilterId )
	f25_local0.tabManager = f25_arg0
	f25_local0:registerEventHandler( "close_tab", CoD.EmblemEditorIconSelector.CloseTab )
	return f25_local0
end

CoD.EmblemEditorIconSelector.PrepareTypeTab = function ( f26_arg0, f26_arg1 )
	local f26_local0 = CoD.EmblemEditorIconSelector.SetupTabData( f26_arg1, f26_arg0, CoD.EmblemEditorIconSelector.TypeFilterId )
	f26_local0.tabManager = f26_arg0
	f26_local0:registerEventHandler( "close_tab", CoD.EmblemEditorIconSelector.CloseTab )
	return f26_local0
end

CoD.EmblemEditorIconSelector.CloseTab = function ( f27_arg0, f27_arg1 )
	f27_arg0.tabManager.selectedIconIndex = 0
	f27_arg0:dispatchEventToParent( {
		name = "clear_description",
		controller = f27_arg1.controller
	} )
end

CoD.EmblemEditorIconSelector.GetStartingAndEndingRowNumber = function ( f28_arg0 )
	local f28_local0 = 5
	local f28_local1 = 5
	local f28_local2 = f28_arg0.totalIcons / f28_local0
	if CoD.EmblemEditorIconSelector.EndingRowNumber * f28_local1 <= f28_arg0.selectedIconIndex then
		CoD.EmblemEditorIconSelector.EndingRowNumber = math.max( math.floor( f28_arg0.selectedIconIndex / f28_local0 + 1 ), f28_local0 )
		CoD.EmblemEditorIconSelector.StartingRowNumber = CoD.EmblemEditorIconSelector.EndingRowNumber - f28_local0
	elseif f28_arg0.selectedIconIndex < CoD.EmblemEditorIconSelector.StartingRowNumber * f28_local1 then
		CoD.EmblemEditorIconSelector.StartingRowNumber = CoD.EmblemEditorIconSelector.StartingRowNumber - 1
		CoD.EmblemEditorIconSelector.EndingRowNumber = CoD.EmblemEditorIconSelector.StartingRowNumber + f28_local0
	end
end

CoD.EmblemEditorIconSelector.SelectButtonVisibility = function ( f29_arg0, f29_arg1, f29_arg2 )
	local f29_local0 = Engine.EmblemIconIsLocked( f29_arg1, f29_arg2 )
	Engine.ExecNow( "emblemSetSelectedLayerIconId " .. f29_arg2 )
	if f29_local0 == true then
		f29_arg0:dispatchEventToParent( {
			name = "hide_select_button",
			controller = f29_arg1
		} )
	else
		f29_arg0:dispatchEventToParent( {
			name = "show_select_button",
			controller = f29_arg1
		} )
	end
end

CoD.EmblemEditorIconSelector.SetupTabData = function ( f30_arg0, f30_arg1, f30_arg2 )
	local self = LUI.UIElement.new()
	self:setLeftRight( true, true, 0, 0 )
	self:setTopBottom( true, true, 0, 0 )
	self.font = CoD.TextSettings.BodyFontSmall.Font
	self.selectedIconIndex = f30_arg1.selectedIconIndex
	self.filterId = f30_arg2
	self.actualTotalIcons = Engine.EmblemFilterCount( f30_arg0, 0, f30_arg2 )
	self.totalIcons = self.actualTotalIcons
	if self.actualTotalIcons % 5 ~= 0 then
		self.totalIcons = self.actualTotalIcons + 5 - self.actualTotalIcons % 5
	end
	local f30_local1 = 5
	CoD.EmblemEditorIconSelector.EndingRowNumber = math.min( self.totalIcons / f30_local1, f30_local1 )
	CoD.EmblemEditorIconSelector.StartingRowNumber = math.max( CoD.EmblemEditorIconSelector.EndingRowNumber - f30_local1, 0 )
	CoD.EmblemEditorIconSelector.SelectedIconAction( f30_arg0, self, self.selectedIconIndex )
	CoD.EmblemEditorIconSelector.GetStartingAndEndingRowNumber( self )
	self:setupEmblemIcons( f30_arg0, self.selectedIconIndex, f30_arg2, CoD.EmblemEditorIconSelector.StartingRowNumber, CoD.EmblemEditorIconSelector.EndingRowNumber )
	CoD.EmblemEditorIconSelector.SelectButtonVisibility( f30_arg1, f30_arg0, Engine.EmblemFilterIconID( f30_arg0, 0, f30_arg2, self.selectedIconIndex ) )
	CoD.EmblemEditorIconSelector.SetupGamepadButton( self )
	return self
end

CoD.EmblemEditorIconSelector.AddStoreButton = function ( f31_arg0 )
	f31_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@LUA_MENU_STORE_CAPS" ),
		side = "right",
		clickable = true,
		showMouseHelp = true,
		priority = -1000
	} )
end

CoD.EmblemEditorIconSelector.RemoveStoreButton = function ( f32_arg0 )
	f32_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = ""
	} )
end

function EmblemEditorIconSelectorOpenHandler( f33_arg0, f33_arg1 )
	local f33_local0 = CoD.EmblemEditorIconSelector.EmblemDescY + CoD.TextSettings.TitleFontSmall.Height * 3 + 10
	local f33_local1 = 200
	local f33_local2 = 8
	f33_arg0:registerEventHandler( "select_button_pressed", CoD.EmblemEditorIconSelector.IconSelected )
	f33_arg0:registerEventHandler( "button_prompt_back", CoD.EmblemEditorIconSelector.IconSelectorBackButtonPressed )
	f33_arg0:registerEventHandler( "hide_select_button", CoD.EmblemEditorIconSelector.HideSelectButton )
	f33_arg0:registerEventHandler( "show_select_button", CoD.EmblemEditorIconSelector.ShowSelectButton )
	f33_arg0:registerEventHandler( "set_emblem_information", CoD.EmblemEditorIconSelector.SetEmblemInformation )
	f33_arg0:registerEventHandler( "set_default_emblem_information", CoD.EmblemEditorIconSelector.SetDefaultIconInformation )
	f33_arg0:registerEventHandler( "clear_description", CoD.EmblemEditorIconSelector.ClearDescription )
	f33_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	
	local grid = LUI.UIElement.new()
	grid:setLeftRight( false, true, -CoD.EmblemEditorIconSelector.GridWidth - 50, -50 )
	grid:setTopBottom( true, false, CoD.EmblemEditorIconSelector.ContentPaneY, CoD.EmblemEditorIconSelector.ContentPaneY + CoD.EmblemEditorIconSelector.GridHeight )
	f33_arg0:addElement( grid )
	f33_arg0.grid = grid
	
	local f33_local4 = CoD.CreateState( 0, 30, 0, 0, CoD.AnchorTypes.All )
	f33_local4.borderThickness = 1
	f33_local4.color = Colors.white
	f33_local4.alpha = 0.6
	grid:addElement( LUI.UIBorder.new( f33_local4 ) )
	CoD.EmblemEditorIconSelector.GetTabSelected( controller, f33_arg0 )
	CoD.EmblemEditorIconSelector.CreateEmblemPane( f33_arg0 )
	CoD.EmblemEditorIconSelector.CreateTabs( f33_arg0, f33_arg1.controller )
	local f33_local5 = CoD.EmblemEditor.EmblemPaneX
	local f33_local6 = f33_local5 + CoD.EmblemEditorIconSelector.EmblemDescWidth
	local f33_local7 = CoD.CreateState( f33_local5, CoD.EmblemEditorIconSelector.EmblemTitleY, f33_local6, CoD.EmblemEditorIconSelector.EmblemTitleY + CoD.TextSettings.TitleFontSmall.Height, CoD.AnchorTypes.TopLeft )
	f33_local7.font = CoD.TextSettings.TitleFontSmall.Font
	f33_local7.alignment = LUI.Alignment.Left
	local f33_local8 = LUI.UIText.new( f33_local7 )
	f33_local8.font = CoD.TextSettings.BodyFont.Font
	f33_arg0.challengeName = f33_local8
	f33_arg0:addElement( f33_local8 )
	f33_local7 = CoD.CreateState( f33_local5, CoD.EmblemEditorIconSelector.EmblemDescY, f33_local6, CoD.EmblemEditorIconSelector.EmblemDescY + CoD.TextSettings.TitleFontSmall.Height, CoD.AnchorTypes.TopLeft )
	f33_local7.font = CoD.TextSettings.TitleFontSmall.Font
	f33_local7.alignment = LUI.Alignment.Left
	local f33_local9 = LUI.UIText.new( f33_local7 )
	f33_arg0.challengeDesc = f33_local9
	f33_arg0:addElement( f33_local9 )
	f33_local7 = CoD.CreateState( f33_local5, f33_local0, f33_local5 + f33_local1, f33_local0 + 10, CoD.AnchorTypes.TopLeft )
	f33_local7.alpha = 1
	
	local progressBar = LUI.UIBorder.new( f33_local7 )
	progressBar.id = "challenge_progress_container"
	progressBar:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f33_arg0:addElement( progressBar )
	f33_arg0.progressBar = progressBar
	
	f33_local7 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f33_local7.borderThickness = 1
	f33_local7.color = Colors.white
	f33_local7.alpha = 0.3
	local f33_local11 = LUI.UIBorder.new( f33_local7 )
	f33_local11.id = "challenge_progress_bg"
	progressBar:addElement( f33_local11 )
	f33_local7 = CoD.CreateState( 1, 1, 1, -1, CoD.AnchorTypes.TopBottomLeft )
	f33_local7.material = RegisterMaterial( "white" )
	f33_local7.color = Colors.grey_5
	local f33_local12 = LUI.UIImage.new( f33_local7 )
	f33_local12.id = "challenge_progress_fill"
	f33_local12:registerEventHandler( "update_progress_bar", function ( element, event )
		local f34_local0 = event.progress or 0
		local f34_local1 = event.toNext
		local f34_local2 = 0
		if f34_local1 and f34_local1 > 0 then
			f34_local2 = math.min( f34_local0 / f34_local1, 1 )
		end
		element:registerAnimationState( "default", CoD.CreateState( 1, 1, f34_local2 * f33_local1, -1, CoD.AnchorTypes.TopBottomLeft ) )
		element:animateToState( "default", 0 )
	end )
	progressBar:addElement( f33_local12 )
	local f33_local13 = LUI.UIText.new( {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = f33_local2,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Right,
		alpha = 1
	} )
	f33_local13.id = "challenge_xp_text_id"
	f33_local13:registerEventHandler( "update_progress_bar", function ( element, event )
		local f35_local0 = event.progress or 0
		local f35_local1 = event.toNext or 0
		f33_local13:setText( Engine.Localize( "MENU_N_OF_N", math.min( f35_local0, f35_local1 ), f35_local1 ) )
	end )
	progressBar:addElement( f33_local13 )
end

function EmblemEditorIconSelectMenu( f36_arg0, f36_arg1 )
	local f36_local0 = LUI.MenuTemplate.new( f36_arg0 or CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ), {
		menu_title = "MENU_EMBLEM_EDITOR_CAPS",
		uppercase_title = true
	} )
	f36_local0.id = "emblemEditorIconSelectorDef_id"
	f36_local0:registerEventHandler( "menu_create", EmblemEditorIconSelectorOpenHandler )
	local self = LUI.UIBindButton.new()
	self.id = "emblem_icon_select_bind_button"
	self:registerEventHandler( "button_secondary", function ( element, event )
		CoD.EmblemEditorIconSelector.IconSelectorBackButtonPressed( f36_local0, event )
	end )
	f36_local0:addElement( self )
	return f36_local0
end

LUI.MenuBuilder.registerType( "emblem_editor_icon_selector", EmblemEditorIconSelectMenu )
