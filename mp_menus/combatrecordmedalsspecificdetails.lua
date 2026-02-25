local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function medalIconContainer( menu, controller )
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, CombatRecord.MenuDimensions.height / 2, CoD.AnchorTypes.TopLeftRight ) )
	local f1_local1 = LUI.UIImage.new( CoD.CreateState( -75, -75, 75, 75, CoD.AnchorTypes.None ) )
	CoD.SetMaterial( f1_local1, RegisterMaterial( Engine.TableLookup( CombatRecord.AwardsTable.File, CombatRecord.AwardsTable.Cols.ReferenceName, controller, CombatRecord.AwardsTable.Cols.Icon ) ) )
	self:addElement( f1_local1 )
	return self
end

function medalDescContainer( menu, controller )
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, CombatRecord.MenuDimensions.height / 2, 0, 0, CoD.AnchorTypes.All ) )
	local f2_local1 = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 25,
		bottom = 0,
		spacing = 10
	} )
	self:addElement( f2_local1 )
	local f2_local2 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		color = Colors.white,
		alignment = LUI.Alignment.Center
	} )
	f2_local2:setText( Engine.Localize( Engine.TableLookup( CombatRecord.AwardsTable.File, CombatRecord.AwardsTable.Cols.ReferenceName, controller, CombatRecord.AwardsTable.Cols.Title ) ) )
	f2_local1:addElement( f2_local2 )
	local f2_local3 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = CoD.TextSettings.TitleFontSmall.Font,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		color = Colors.white,
		alignment = LUI.Alignment.Center
	} )
	f2_local3:setText( Engine.Localize( Engine.TableLookup( CombatRecord.AwardsTable.File, CombatRecord.AwardsTable.Cols.ReferenceName, controller, CombatRecord.AwardsTable.Cols.Desc ) ) )
	f2_local1:addElement( f2_local3 )
	local f2_local4 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 150,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		color = Colors.white,
		alignment = LUI.Alignment.Center
	} )
	f2_local4:setText( Engine.Localize( "LUA_MP_FRONTEND_TIMES_EARNED", Engine.GetPlayerDataEx( menu, CoD.StatsGroup.Common, "awards", controller ) ) )
	self:addElement( f2_local4 )
	return self
end

function combatRecordMedalsSpecificDetails( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg1.exclusiveController
	local f3_local1 = LUI.MenuTemplate.new( f3_arg0, {
		menu_title = "LUA_MENU_MEDALS_CAPS"
	} )
	local self = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = -200,
		width = 400,
		top = CombatRecord.MenuDimensions.top,
		height = CombatRecord.MenuDimensions.height
	} )
	self.id = "specificsVL"
	self:addElement( medalIconContainer( f3_local0, f3_arg1.medalName ) )
	self:addElement( medalDescContainer( f3_local0, f3_arg1.medalName ) )
	f3_local1:addElement( self )
	f3_local1:AddBackButton( function ( f4_arg0, f4_arg1 )
		LUI.FlowManager.RequestLeaveMenu( nil, nil, nil, f3_local0 )
	end )
	return f3_local1
end

LUI.MenuBuilder.registerType( "CombatRecordMedalsSpecificDetails", combatRecordMedalsSpecificDetails )
LUI.FlowManager.RegisterStackPushBehaviour( "CombatRecordMedalsSpecificDetails", PersistentBackground.StackFunc( PersistentBackground.Variants.CombatRecordBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "CombatRecordMedalsSpecificDetails", PersistentBackground.StackFunc( PersistentBackground.Variants.CombatRecordBackground ) )
LockTable( _M )
