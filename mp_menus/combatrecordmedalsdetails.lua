local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 110 + CoD.TextSettings.TitleFontTinyBold.Height * 2
f0_local1 = 189
f0_local2 = 6
local f0_local3 = 3
function medalsGridItem( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4 )
	local self = LUI.UIButton.new( CoD.CreateState( 0, 0, f0_local1, f0_local0, CoD.AnchorTypes.TopLeft ) )
	self.id = "medalsGridItemButton" .. f1_arg1.medalName
	self:makeFocusable()
	self:addEventHandler( "button_action", function ( f2_arg0, f2_arg1 )
		local f2_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f2_arg0 )
		f2_local0.subMenu = true
		f2_local0.paneIndex = f1_arg4
		LUI.FlowManager.RequestAddMenu( f2_arg0, "CombatRecordMedalsSpecificDetails", true, f2_arg1.controller, false, {
			medalName = f1_arg1.medalName
		} )
	end )
	local f1_local1 = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f1_local1:addElement( CombatRecord.Border() )
	local f1_local2 = CoD.CreateState( 0, 5, 0, 0, CoD.AnchorTypes.All )
	f1_local2.spacing = 2
	local f1_local3 = LUI.UIVerticalList.new( f1_local2 )
	f1_local3.id = "medalsGridItemVL" .. f1_arg1.medalMaterial
	f1_local3:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = -50,
		width = 100,
		top = 0,
		height = 100,
		material = RegisterMaterial( f1_arg1.medalMaterial )
	} ) )
	local f1_local4 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 5,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		color = Colors.white,
		alignment = LUI.Alignment.Center
	} )
	f1_local4:registerAnimationState( "focused", {
		color = Colors.s1Hud_canary
	} )
	f1_local4:registerEventHandler( "button_over", MBh.AnimateToState( "focused", 0 ) )
	f1_local4:registerEventHandler( "button_up", MBh.AnimateToState( "default", 0 ) )
	f1_local4:setText( Engine.Localize( "LUA_MP_FRONTEND_TIMES", Engine.GetPlayerDataEx( f1_arg0, CoD.StatsGroup.Common, "awards", f1_arg1.medalName ) ) )
	f1_local3:addElement( f1_local4 )
	local f1_local5 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		color = Colors.white,
		alignment = LUI.Alignment.Center
	} )
	f1_local5:registerAnimationState( "focused", {
		color = Colors.s1Hud_canary
	} )
	f1_local5:registerEventHandler( "button_over", MBh.AnimateToState( "focused", 0 ) )
	f1_local5:registerEventHandler( "button_up", MBh.AnimateToState( "default", 0 ) )
	f1_local5:setText( Engine.Localize( f1_arg1.medalTitle ) )
	f1_local3:addElement( f1_local5 )
	f1_local1:addElement( f1_local3 )
	self:addElement( f1_local1 )
	return self
end

function getMedalsGrid( f3_arg0, f3_arg1, f3_arg2 )
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		height = f0_local0 * f0_local3
	} )
	local f3_local1 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 1
	} )
	f3_local1:setUseStencil( true )
	self:addElement( f3_local1 )
	local f3_local2 = LUI.UIGrid.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ), {
		elementsPerRow = f0_local2,
		hSpacing = 0,
		vSpacing = 0,
		rowHeight = f0_local0,
		hAlign = LUI.Alignment.Left,
		vAlign = LUI.Alignment.Center
	} )
	local f3_local3 = getMedalItemsByType( f3_arg1 )
	for f3_local7, f3_local8 in ipairs( f3_local3 ) do
		f3_local2:addElement( medalsGridItem( f3_arg0, f3_local8, f3_local7, #f3_local3, f3_arg2 ) )
	end
	f3_local2:registerEventHandler( "tab_changed", function ( element, event )
		local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( element )
		if not f4_local0.subMenu then
			element:processEvent( {
				name = "gain_focus"
			} )
		else
			f4_local0.subMenu = false
		end
	end )
	f3_local4 = LUI.UIVerticalScrollbar.new( nil, f3_local2.vlist, 10 )
	self:addElement( f3_local4 )
	f3_local1:addElement( f3_local2 )
	f3_local5 = {
		containerWidth = f0_local2 * f0_local1,
		containerHeight = 32
	}
	f3_local6 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 13,
		height = f3_local5.containerHeight
	} )
	self:addElement( f3_local6 )
	ListPaging.InitGrid( f3_local2, f0_local3, nil, false, f3_local6, f3_local5, f3_local4 )
	return self
end

function getMedalItemsByType( f5_arg0 )
	local f5_local0 = 0
	local f5_local1 = {}
	while Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f5_local0, CombatRecord.AwardsTable.Cols.IsMedal ) ~= "" do
		if Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f5_local0, CombatRecord.AwardsTable.Cols.AwardType ) == f5_arg0 then
			f5_local1[#f5_local1 + 1] = {
				medalName = Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f5_local0, CombatRecord.AwardsTable.Cols.ReferenceName ),
				medalMaterial = Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f5_local0, CombatRecord.AwardsTable.Cols.Icon ),
				medalTitle = Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f5_local0, CombatRecord.AwardsTable.Cols.Title )
			}
		end
		f5_local0 = f5_local0 + 1
	end
	return f5_local1
end

function getCombatMedalsGrid( f6_arg0, f6_arg1 )
	return getMedalsGrid( f6_arg1, "combat", 1 )
end

function getStreakMedalsGrid( f7_arg0, f7_arg1 )
	return getMedalsGrid( f7_arg1, "streak", 2 )
end

function getAntiStreakMedalsGrid( f8_arg0, f8_arg1 )
	return getMedalsGrid( f8_arg1, "antistreak", 3 )
end

function getGameModeMedalsGrid( f9_arg0, f9_arg1 )
	return getMedalsGrid( f9_arg1, "gamemode", 4 )
end

function addCombatRecordTabManager( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f10_arg1 )
	local f10_local1 = CoD.MFTabManager.new( f10_arg1, CoD.CreateState( 9, 0, 0, 50, CoD.AnchorTypes.TopLeftRight ), false, 35, 14 )
	f10_local1:keepRightBumperAlignedToHeader( true )
	f10_local1.tabSelected = f10_local0.paneIndex or 1
	f10_arg1:addElement( f10_local1 )
	local f10_local2 = {
		{
			menu = getCombatMedalsGrid,
			name = Engine.ToUpperCase( Engine.Localize( "MENU_COMBAT" ) )
		},
		{
			menu = getStreakMedalsGrid,
			name = Engine.Localize( "MENU_SCORESTREAKS_CAPS" )
		},
		{
			menu = getAntiStreakMedalsGrid,
			name = Engine.ToUpperCase( Engine.Localize( "LUA_MP_FRONTEND_ANTI_SCORESTREAKS" ) )
		},
		{
			menu = getGameModeMedalsGrid,
			name = Engine.Localize( "MPUI_COMBATRECORD_GAMEMODES_CAPS" )
		}
	}
	for f10_local3 = 1, #f10_local2, 1 do
		f10_local1:addTab( f10_arg0, f10_local2[f10_local3].name, f10_local2[f10_local3].menu, nil, CoD.TextSettings.TitleFontMediumLarge, 102, 40 )
	end
	f10_local1:refreshTab( f10_arg0 )
end

function combatRecordMedalsDetails( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg1.exclusiveController
	local f11_local1 = LUI.MenuTemplate.new( f11_arg0, {
		menu_title = "LUA_MENU_MEDALS_CAPS"
	} )
	local self = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = CombatRecord.MenuDimensions.left,
		width = CombatRecord.MenuDimensions.width,
		top = CombatRecord.MenuDimensions.top,
		height = CombatRecord.MenuDimensions.height
	} )
	self.id = "detailsVL"
	addCombatRecordTabManager( f11_local0, self )
	f11_local1:addElement( self )
	f11_local1:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "MPUI_DETAILS_CAPS" ),
		side = "right",
		priority = -9001,
		clickable = false,
		showMouseHelp = true
	} )
	f11_local1:AddBackButton( function ( f12_arg0, f12_arg1 )
		LUI.FlowManager.RequestLeaveMenu( nil, nil, nil, f11_local0 )
	end )
	return f11_local1
end

LUI.MenuBuilder.registerType( "CombatRecordMedalsDetails", combatRecordMedalsDetails )
LUI.FlowManager.RegisterStackPushBehaviour( "CombatRecordMedalsDetails", PersistentBackground.StackFunc( PersistentBackground.Variants.CombatRecordBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "CombatRecordMedalsDetails", PersistentBackground.StackFunc( PersistentBackground.Variants.CombatRecordBackground ) )
LockTable( _M )
