local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0 )
	return f1_arg0 * RES_CONVERT
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg1.playerIsZoomingIn or false
	local f2_local1 = f2_arg1.zoomTime or 0
	if f2_local0 then
		f2_arg0:animateToState( "zoomed", f2_local1 )
	else
		f2_arg0:animateToState( "default", f2_local1 )
	end
end

local f0_local3 = function ()
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		alpha = 1
	} )
	self.id = "solarBeamControlsId"
	local f3_local1 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontMedium.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Center,
		glow = LUI.GlowState.Orange
	} )
	f3_local1.id = "solarBeamEarlyExitId"
	f3_local1:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f3_local1:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	self:addElement( f3_local1 )
	return self
end

local f0_local4 = function ()
	local f4_local0 = RegisterMaterial( "mtl_orbitallaser_hud_indicator_dot_field" )
	local f4_local1 = RegisterMaterial( "mtl_orbitallaser_hud_clock_icon" )
	local f4_local2 = 200
	local f4_local3 = 230
	local f4_local4 = f0_local1( 148 )
	local f4_local5 = f0_local1( 40 )
	local f4_local6 = f0_local1( 40 )
	local f4_local7 = f0_local1( 40 )
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0
	} )
	self.id = "solarBeamOverlayText"
	local f4_local9 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f4_local4,
		width = f4_local4,
		top = f4_local3 - 0.5 * f4_local5,
		height = f4_local5,
		material = f4_local0
	} )
	f4_local9.id = "lowerDotField"
	self:addElement( f4_local9 )
	local f4_local10 = LUI.UICountdown.new( {} )
	f4_local10.id = "solarBeamTimerId"
	f4_local10:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = LUI.GlowState.Orange
	} )
	f4_local10:animateToState( "default", 0 )
	local f4_local11 = function ( f5_arg0, f5_arg1 )
		f5_arg0:setEndTime( f5_arg1.value )
	end
	
	f4_local10:registerOmnvarHandler( "ui_solar_beam_timer", f4_local11 )
	f4_local11( f4_local10, {
		value = Game.GetOmnvar( "ui_solar_beam_timer" )
	} )
	f4_local9:addElement( f4_local10 )
	return self
end

local f0_local5 = function ()
	local f6_local0 = RegisterMaterial( "mtl_orbitallaser_hud_crosshair_lines" )
	local f6_local1 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_center_dot" )
	local f6_local2 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_dots" )
	local f6_local3 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_rings" )
	local f6_local4 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_top_arc" )
	local f6_local5 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_bottom_arc" )
	local f6_local6 = RegisterMaterial( "mtl_orbitallaser_hud_center_ring_lite" )
	local f6_local7 = RegisterMaterial( "mtl_orbitallaser_hud_center_arc_lite" )
	local f6_local8 = RegisterMaterial( "mtl_orbitallaser_hud_center_ring_heavy" )
	local f6_local9 = RegisterMaterial( "mtl_orbitallaser_hud_dotted_lines" )
	local f6_local10 = RegisterMaterial( "scorestreak_hud_arc_tech" )
	local f6_local11 = RegisterMaterial( "scorestreak_hud_arc_fade" )
	local f6_local12 = f0_local1( 20 )
	local f6_local13 = f0_local1( 308 )
	local f6_local14 = f0_local1( 16 )
	local f6_local15 = f0_local1( 16 )
	local f6_local16 = f0_local1( 16 )
	local f6_local17 = f0_local1( 148 )
	local f6_local18 = f0_local1( 76 )
	local f6_local19 = f0_local1( 76 )
	local f6_local20 = f0_local1( 568 )
	local f6_local21 = f0_local1( 236 )
	local f6_local22 = f0_local1( 128 )
	local f6_local23 = f0_local1( 72 )
	local f6_local24 = f0_local1( 372 )
	local f6_local25 = f0_local1( 372 )
	local f6_local26 = f0_local1( 372 )
	local f6_local27 = f0_local1( 372 )
	local f6_local28 = f0_local1( 372 )
	local f6_local29 = f0_local1( 372 )
	local f6_local30 = f0_local1( 20 )
	local f6_local31 = f0_local1( 660 )
	local f6_local32 = f0_local1( 96 )
	local f6_local33 = f0_local1( 460 )
	local f6_local34 = f0_local1( 172 )
	local f6_local35 = f0_local1( 600 )
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0
	} )
	self.id = "solarBeamCrosshairsId"
	local f6_local37 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local14,
		width = f6_local14,
		top = -0.5 * f6_local15,
		height = f6_local15,
		material = f6_local1
	} )
	f6_local37.id = "reticleCenter"
	self:addElement( f6_local37 )
	local f6_local38 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local18,
		width = f6_local18,
		top = -0.5 * f6_local19,
		height = f6_local19,
		material = f6_local3
	} )
	f6_local38.id = "reticleRings"
	self:addElement( f6_local38 )
	local f6_local39 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local20,
		width = f6_local20,
		top = -0.5 * f6_local21,
		height = f6_local21,
		material = f6_local4
	} )
	f6_local39.id = "reticleTopArc"
	self:addElement( f6_local39 )
	local f6_local40 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local22,
		width = f6_local22,
		top = -5,
		height = f6_local23,
		material = f6_local5
	} )
	f6_local40.id = "reticleBottomArc"
	self:addElement( f6_local40 )
	local f6_local41 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local16,
		width = f6_local16,
		top = -0.5 * f6_local17,
		height = f6_local17,
		material = f6_local2
	} )
	f6_local41.id = "vertReticleDots"
	self:addElement( f6_local41 )
	local f6_local42 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local16,
		width = f6_local16,
		top = -0.5 * f6_local17,
		height = f6_local17,
		material = f6_local2,
		zRot = 90
	} )
	f6_local42.id = "horzReticleDots"
	self:addElement( f6_local42 )
	local f6_local43 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local12,
		width = f6_local12,
		top = -0.5 * f6_local13,
		height = f6_local13,
		material = f6_local0
	} )
	f6_local43.id = "vertCrosshairLines"
	self:addElement( f6_local43 )
	local f6_local44 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local12,
		width = f6_local12,
		top = -0.5 * f6_local13,
		height = f6_local13,
		material = f6_local0,
		zRot = 90
	} )
	f6_local44.id = "horzCrosshairLines"
	self:addElement( f6_local44 )
	local f6_local45 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local26,
		width = f6_local26,
		top = -0.5 * f6_local27,
		height = f6_local27,
		scale = 0
	} )
	f6_local45.id = "centerRings"
	f6_local45:registerAnimationState( "zoomed", {
		scale = 0.25
	} )
	f6_local45:registerEventHandler( "ads_zoom", f0_local2 )
	self:addElement( f6_local45 )
	local f6_local46 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local26,
		width = f6_local26,
		top = -0.5 * f6_local27,
		height = f6_local27,
		alpha = 0.5
	} )
	f6_local46.id = "centerRingsAlpha"
	f6_local46:registerAnimationState( "charged", {
		alpha = 1
	} )
	f6_local46:registerOmnvarHandler( "ui_solar_beam_timer", function ( f7_arg0, f7_arg1 )
		if f7_arg1.value == 0 then
			f7_arg0:animateToState( "charged", 0 )
		else
			f7_arg0:animateToState( "default", zoomTime )
		end
	end )
	f6_local45:addElement( f6_local46 )
	local f6_local47 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local26,
		width = f6_local26,
		top = -0.5 * f6_local27,
		height = f6_local27,
		material = f6_local7,
		zRot = 0
	} )
	f6_local47.id = "centerArcLite"
	f6_local47:registerAnimationState( "rotated", {
		zRot = -180
	} )
	f6_local47:registerAnimationState( "fully_rotated", {
		zRot = -360
	} )
	local f6_local48 = MBh.AnimateLoop( {
		{
			"default",
			0
		},
		{
			"rotated",
			2500
		},
		{
			"fully_rotated",
			2500
		}
	} )
	f6_local48( f6_local47, {} )
	f6_local46:addElement( f6_local47 )
	f6_local48 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local24,
		width = f6_local24,
		top = -0.5 * f6_local25,
		height = f6_local25,
		material = f6_local6,
		zRot = 0
	} )
	f6_local48.id = "centerRingLite"
	f6_local48:registerAnimationState( "rotated", {
		zRot = -180
	} )
	f6_local48:registerAnimationState( "fully_rotated", {
		zRot = -360
	} )
	local f6_local49 = MBh.AnimateLoop( {
		{
			"default",
			0
		},
		{
			"rotated",
			3500
		},
		{
			"fully_rotated",
			3500
		}
	} )
	f6_local49( f6_local48, {} )
	f6_local46:addElement( f6_local48 )
	f6_local49 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local28,
		width = f6_local28,
		top = -0.5 * f6_local29,
		height = f6_local29,
		material = f6_local8,
		zRot = 0
	} )
	f6_local49.id = "centerRingHeavy"
	f6_local49:registerAnimationState( "rotated", {
		zRot = 180
	} )
	f6_local49:registerAnimationState( "fully_rotated", {
		zRot = 360
	} )
	local f6_local50 = MBh.AnimateLoop( {
		{
			"default",
			0
		},
		{
			"rotated",
			2500
		},
		{
			"fully_rotated",
			2500
		}
	} )
	f6_local50( f6_local49, {} )
	f6_local46:addElement( f6_local49 )
	f6_local50 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local30,
		width = f6_local30,
		top = -0.5 * f6_local31,
		height = f6_local31,
		material = f6_local9
	} )
	f6_local50.id = "vertDottedLines"
	self:addElement( f6_local50 )
	local f6_local51 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f6_local30,
		width = f6_local30,
		top = -0.5 * f6_local31,
		height = f6_local31,
		material = f6_local9,
		zRot = 90
	} )
	f6_local51.id = "horzDottedLines"
	self:addElement( f6_local51 )
	self:addElement( CreateScorestreakLine( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -340,
		width = 200,
		bottom = -120
	} ) )
	self:addElement( CreateScorestreakLine( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -355,
		width = 140,
		bottom = -90
	} ) )
	self:addElement( CreateScorestreakLine( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -355,
		width = 70,
		top = 100
	} ) )
	local f6_local52 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -380,
		width = 300,
		top = -120,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = LUI.GlowState.Orange
	} )
	f6_local52.id = "orbitalNameText"
	f6_local52:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f6_local52:setText( Engine.Localize( "@MP_SOLAR_RELECTION_TOWER" ) )
	self:addElement( f6_local52 )
	self:addElement( CreateScorestreakLine( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 340,
		width = 200,
		bottom = -120
	} ) )
	self:addElement( CreateScorestreakLine( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 355,
		width = 140,
		bottom = -90
	} ) )
	self:addElement( CreateScorestreakLine( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 355,
		width = 70,
		top = 100
	} ) )
	local f6_local53 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 380,
		width = 300,
		top = -120,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange
	} )
	f6_local53.id = "orbitalElevationText"
	f6_local53:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f6_local53:setText( Engine.Localize( "@MP_SOLAR_ELEVATION" ) )
	self:addElement( f6_local53 )
	local f6_local54 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -335 - f6_local32,
		right = -335,
		top = -0.5 * f6_local33,
		height = f6_local33,
		material = f6_local10
	} )
	f6_local54.id = "arcTechLeft"
	self:addElement( f6_local54 )
	local f6_local55 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 335 + f6_local32,
		right = 335,
		top = -0.5 * f6_local33,
		height = f6_local33,
		material = f6_local10
	} )
	f6_local55.id = "arcTechRight"
	self:addElement( f6_local55 )
	local f6_local56 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -252 - f6_local34,
		right = -252,
		top = -0.5 * f6_local35,
		height = f6_local35,
		material = f6_local11
	} )
	f6_local56.id = "arcFadeLeft"
	self:addElement( f6_local56 )
	local f6_local57 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 252 + f6_local34,
		right = 252,
		top = -0.5 * f6_local35,
		height = f6_local35,
		material = f6_local11
	} )
	f6_local57.id = "arcFadeRight"
	self:addElement( f6_local57 )
	return self
end

LUI.MenuBuilder.registerType( "solarBeamOverlayDef", function ()
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		alpha = 0
	} )
	self.id = "solarBeamOverlayContainerId"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:animateToState( "active", 0 )
	self:addElement( f0_local3() )
	self:addElement( f0_local5() )
	self:addElement( f0_local4() )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end )
LockTable( _M )
