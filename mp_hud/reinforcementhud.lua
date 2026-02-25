local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	local f1_local0 = Engine.TableLookupByRow( PerkTable.File, f1_arg1.value, PerkTable.Cols.Image )
	local f1_local1 = Engine.TableLookupByRow( PerkTable.File, f1_arg1.value, PerkTable.Cols.Name )
	local f1_local2 = f1_arg0:getChildById( f1_arg0.properties.textElementName )
	if f1_local0 ~= nil and f1_arg1.value > -1 then
		f1_arg0:setImage( RegisterMaterial( f1_local0 ) )
	else
		f1_arg0:setImage( RegisterMaterial( "ui_transparent" ) )
	end
	if f1_local1 ~= nil and f1_arg1.value > -1 then
		f1_local2:setText( Engine.Localize( f1_local1 ) )
	else
		f1_local2:setText( "" )
	end
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	f0_local0( f2_arg0, {
		name = f2_arg0.properties.omvarName,
		value = Game.GetOmnvar( f2_arg0.properties.omnvarName )
	} )
end

function reinforcementHudDef()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		rightAnchor = true,
		top = GameX.IsSplitscreen() and 25 or 300,
		right = -25,
		width = 60,
		height = 60,
		alpha = 1
	} )
	local f3_local1 = LUI.UIImage.new()
	f3_local1.id = "reinforcement_bg_id"
	f3_local1:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0,
		material = RegisterMaterial( "s1_icon_reinforcement" )
	} )
	f3_local1:animateToState( "default", 0 )
	f3_local1:registerAnimationState( "activeCommon", {
		color = Swatches.HUD.SecondaryFontColor,
		alpha = 1
	} )
	f3_local1:registerAnimationState( "activeUncommon", {
		color = Swatches.HUD.Highlight,
		alpha = 1
	} )
	f3_local1:registerAnimationState( "activeRare", {
		color = Swatches.HUD.InactiveState,
		alpha = 1
	} )
	f3_local1:registerOmnvarHandler( "ui_reinforcement_timer_type", function ( f4_arg0, f4_arg1 )
		if f4_arg1.value == 1 then
			f4_arg0:animateToState( "activeCommon", 0 )
		elseif f4_arg1.value == 2 then
			f4_arg0:animateToState( "activeUncommon", 0 )
		elseif f4_arg1.value == 3 then
			f4_arg0:animateToState( "activeRare", 0 )
		else
			f4_arg0:animateToState( "default", 0 )
		end
	end )
	self:addElement( f3_local1 )
	local f3_local2 = LUI.UICountdown.new()
	f3_local2.id = "reinforcement_timer_id"
	f3_local2:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		height = 30,
		font = CoD.TextSettings.TitleFontBold22.Font,
		alignment = LUI.Alignment.Center,
		color = Swatches.HUD.Normal,
		alpha = 0
	} )
	f3_local2:animateToState( "default", 0 )
	f3_local2:registerAnimationState( "active", {
		alpha = 1
	} )
	f3_local2:registerOmnvarHandler( "ui_reinforcement_timer", function ( f5_arg0, f5_arg1 )
		if f5_arg1.value > 0 then
			f5_arg0:setEndTime( f5_arg1.value )
			f5_arg0:animateToState( "active", 0 )
		else
			f5_arg0:setEndTime( 0 )
			f5_arg0:animateToState( "default", 0 )
		end
	end )
	f3_local2:registerEventHandler( "timeout", function ( element, event )
		element:animateToState( "default", 0 )
		local f6_local0 = element:getParent()
		f6_local0 = f6_local0:getChildById( "reinforcement_bg_id" )
		f6_local0:animateToState( "default", 0 )
	end )
	self:addElement( f3_local2 )
	local f3_local3 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"visible",
			200
		},
		{
			"visible",
			5000
		},
		{
			"default",
			200
		}
	} )
	local f3_local4 = LUI.UIImage.new( {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		left = -100,
		width = 48,
		height = 48,
		top = 0,
		alpha = 0
	} )
	f3_local4:registerAnimationState( "visible", {
		alpha = 1
	} )
	f3_local4:registerOmnvarHandler( "ui_reinforcement_active_perk_1", MBh.DoMultiple( {
		f0_local0,
		f3_local3
	} ) )
	f3_local4.properties = {}
	f3_local4.properties.omnvarName = "ui_reinforcement_active_perk_1"
	f3_local4.properties.textElementName = "perkIcon1Text"
	f3_local4:registerEventHandler( "playerstate_client_changed", MBh.DoMultiple( {
		f0_local1,
		f3_local3
	} ) )
	f3_local4:setImage( RegisterMaterial( "ui_transparent" ) )
	self:addElement( f3_local4 )
	local f3_local5 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		right = -50,
		width = 500,
		font = CoD.TextSettings.TitleFontTiny.Font,
		height = CoD.TextSettings.TitleFontTiny.Height,
		alignment = LUI.Alignment.Right
	} )
	f3_local5:setTextStyle( CoD.TextStyle.Shadowed )
	f3_local5.id = "perkIcon1Text"
	f3_local4:addElement( f3_local5 )
	local f3_local6 = LUI.UIImage.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = 0,
		width = 48,
		height = 48,
		top = 50,
		alpha = 0
	} )
	f3_local6:registerAnimationState( "visible", {
		alpha = 1
	} )
	f3_local6.properties = {}
	f3_local6.properties.omnvarName = "ui_reinforcement_active_perk_2"
	f3_local6.properties.textElementName = "perkIcon2Text"
	f3_local6:setImage( RegisterMaterial( "ui_transparent" ) )
	f3_local6:registerOmnvarHandler( "ui_reinforcement_active_perk_2", MBh.DoMultiple( {
		f0_local0,
		f3_local3
	} ) )
	f3_local6:registerEventHandler( "playerstate_client_changed", MBh.DoMultiple( {
		f0_local1,
		f3_local3
	} ) )
	local f3_local7 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		right = -50,
		width = 500,
		font = CoD.TextSettings.TitleFontTiny.Font,
		height = CoD.TextSettings.TitleFontTiny.Height,
		alignment = LUI.Alignment.Right
	} )
	f3_local7.id = "perkIcon2Text"
	f3_local7:setTextStyle( CoD.TextStyle.Shadowed )
	f3_local6:addElement( f3_local7 )
	f3_local4:addElement( f3_local6 )
	return self
end

LUI.MenuBuilder.registerType( "reinforcementHudDef", reinforcementHudDef )
LockTable( _M )
