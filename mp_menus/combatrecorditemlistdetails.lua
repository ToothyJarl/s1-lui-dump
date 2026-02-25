local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = CoD.TextSettings.TitleFontTinyBold.Height + 10
function itemOverviewStat( f1_arg0, f1_arg1, f1_arg2 )
	local self = LUI.UIVerticalList.new( CoD.CreateState( -50, 0, 50, CoD.TextSettings.TitleFontSmall.Height + CoD.TextSettings.TitleFontMediumLargeBold.Height, CoD.AnchorTypes.Top ) )
	self.id = "itemOverviewStatItemVL" .. f1_arg1.text
	local f1_local1 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = 0,
		right = 0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Center
	} )
	f1_local1:setText( Engine.ToUpperCase( Engine.Localize( f1_arg1.text ) ) )
	self:addElement( f1_local1 )
	local f1_local2 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = 0,
		right = 0,
		height = CoD.TextSettings.TitleFontMediumLargeBold.Height,
		font = CoD.TextSettings.TitleFontMediumLargeBold.Font,
		alignment = LUI.Alignment.Center
	} )
	f1_local2.itemDetails = f1_arg1
	f1_local2:registerEventHandler( "update_item", f1_arg2.StatTextUpdateHandler )
	self:addElement( f1_local2 )
	return self
end

function itemOverview( menu, controller )
	local self = LUI.UIBackgroundPanel.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = CombatRecord.MenuDimensions.height * 0.33,
		right = 0,
		height = CombatRecord.MenuDimensions.height * 0.33
	} )
	local f2_local1 = LUI.UIHorizontalList.new( controller.OverviewState )
	f2_local1.id = "itemOverviewHL"
	for f2_local5, f2_local6 in ipairs( controller.OverviewCategoryTable ) do
		f2_local1:addElement( itemOverviewStat( menu, f2_local6, controller ) )
	end
	self:addElement( f2_local1 )
	return self
end

function itemListEntry( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5 )
	local self = LUI.UIButton.new( CoD.CreateState( 0, 0, -10, f0_local0, CoD.AnchorTypes.TopLeftRight ) )
	self.id = "itemListEntryContainer" .. f3_arg1.itemString
	self:addEventHandler( "button_over", function ( f4_arg0, f4_arg1 )
		f3_arg2:processEvent( {
			name = "update_item",
			itemName = f3_arg1.itemName,
			controllerIndex = f3_arg0,
			dispatchChildren = true
		} )
		f3_arg2:processEvent( {
			name = "update_placement",
			current = f3_arg3,
			total = f3_arg4,
			dispatchChildren = true
		} )
	end )
	self:addElement( LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) ) )
	self:makeFocusable()
	self:addElement( CombatRecord.Border() )
	local f3_local1 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 15,
		top = 5,
		right = 0,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		alignment = LUI.Alignment.Left,
		color = Colors.white
	} )
	f3_local1:setText( f3_arg1.itemString )
	f3_local1:registerAnimationState( "focused", {
		color = Colors.s1Hud_canary
	} )
	f3_local1:registerEventHandler( "button_over", MBh.AnimateToState( "focused", 0 ) )
	f3_local1:registerEventHandler( "button_up", MBh.AnimateToState( "default", 0 ) )
	self:addElement( f3_local1 )
	local f3_local2 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = 5,
		right = -15,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		alignment = LUI.Alignment.Right,
		color = Colors.white
	} )
	f3_local2:setText( f3_arg5.getItemListStatString( f3_arg1 ) )
	f3_local2:registerAnimationState( "focused", {
		color = Colors.s1Hud_canary
	} )
	f3_local2:registerEventHandler( "button_over", MBh.AnimateToState( "focused", 0 ) )
	f3_local2:registerEventHandler( "button_up", MBh.AnimateToState( "default", 0 ) )
	self:addElement( f3_local2 )
	return self
end

function itemHorizontalList( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = 192
	local f5_local1 = f5_local0 - CoD.TextSettings.TitleFontSmall.Height
	local self = LUI.UIHorizontalList.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = CombatRecord.MenuDimensions.height * 0.67,
		right = 0,
		height = f5_local0
	} )
	self.id = "itemHL"
	local f5_local3 = f5_arg2.ItemListFunction( f5_arg0 )
	local f5_local4 = LUI.UIElement.new( CoD.CreateState( 0, 0, CombatRecord.MenuDimensions.width / 2, 0, CoD.AnchorTypes.TopBottomLeft ) )
	f5_local4:makeFocusable()
	local f5_local5 = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, f5_local1, CoD.AnchorTypes.TopLeftRight ) )
	f5_local5:makeFocusable()
	f5_local5:setUseStencil( true )
	local f5_local6 = LUI.UIVerticalList.new( CoD.CreateState( 0, 0, 0, f5_local1, CoD.AnchorTypes.TopLeftRight ) )
	f5_local6.properties = {}
	for f5_local10, f5_local11 in ipairs( f5_local3 ) do
		if f5_local11.itemName ~= "tracking_drone_mp" then
			f5_local6:addElement( itemListEntry( f5_arg0, f5_local11, f5_arg1, f5_local10, #f5_local3, f5_arg2 ) )
		end
	end
	f5_local5:addElement( f5_local6 )
	f5_local7 = LUI.UIVerticalScrollbar.new( CoD.CreateState( -10, 0, 0, 0, CoD.AnchorTypes.TopBottomRight ), f5_local6 )
	f5_local5:addElement( f5_local7 )
	f5_local4:addElement( f5_local5 )
	f5_local8 = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, f5_local1 - 1, 0, 0, CoD.AnchorTypes.All ) )
	f5_local4:addElement( f5_local8 )
	ListPaging.InitList( f5_local6, 6, nil, false, f5_local8, {
		containerWidth = CombatRecord.MenuDimensions.width / 2,
		containerHeight = f0_local0
	}, f5_local7 )
	self:addElement( f5_local4 )
	f5_local10 = LUI.UIBackgroundPanel.new( CoD.CreateState( -CombatRecord.MenuDimensions.width / 2, 0, 0, 0, CoD.AnchorTypes.TopBottomRight ) )
	f5_local11 = LUI.UIImage.new( f5_arg2.ImageState )
	f5_local11:registerEventHandler( "update_item", function ( element, event )
		element:setImage( RegisterMaterial( Engine.TableLookup( f5_arg2.ImageLookupTable.File, f5_arg2.ImageLookupTable.Cols.Ref, event.itemName, f5_arg2.ImageLookupTable.Cols.Image ) ) )
	end )
	f5_local10:addElement( f5_local11 )
	self:addElement( f5_local10 )
	return self
end

function combatRecordItemListDetails( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg1.exclusiveController
	local f7_local1 = f7_arg1.inputTable
	local f7_local2 = LUI.MenuTemplate.new( f7_arg0, {
		menu_title = f7_local1.MenuTitle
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
	local f7_local4 = itemHorizontalList( f7_local0, self, f7_local1 )
	self:addElement( CombatRecord.AddPlayerCardPanel( CoD.CreateState( 0, 0, 0, CombatRecord.MenuDimensions.height / 3, CoD.AnchorTypes.TopLeftRight ), f7_local0, -0.35 ) )
	self:addElement( itemOverview( f7_local0, f7_local1 ) )
	self:addElement( f7_local4 )
	f7_local4:processEvent( {
		name = "gain_focus"
	} )
	f7_local2:addElement( self )
	f7_local2:AddBackButton( function ( f8_arg0, f8_arg1 )
		LUI.FlowManager.RequestLeaveMenu( nil, nil, nil, f7_local0 )
	end )
	return f7_local2
end

LUI.MenuBuilder.registerType( "CombatRecordItemListDetails", combatRecordItemListDetails )
LUI.FlowManager.RegisterStackPushBehaviour( "CombatRecordItemListDetails", PersistentBackground.StackFunc( PersistentBackground.Variants.CombatRecordBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "CombatRecordItemListDetails", PersistentBackground.StackFunc( PersistentBackground.Variants.CombatRecordBackground ) )
LockTable( _M )
