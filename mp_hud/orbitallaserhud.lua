local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0 )
	return f1_arg0 * RES_CONVERT
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg0.playerADS or 0
	local f2_local1 = f2_arg0.playerIsZoomingIn or false
	local f2_local2 = f2_arg0.playerIsZoomingOut or false
	local f2_local3 = Game.PlayerADS( 1 )
	local f2_local4 = f2_local0 < f2_local3
	local f2_local5 = f2_local3 < f2_local0
	f2_arg0.playerADS = f2_local3
	f2_arg0.playerIsZoomingIn = f2_local4
	f2_arg0.playerIsZoomingOut = f2_local5
	if not (f2_local3 ~= 1 or f2_local0 == 1) or f2_local3 == 0 and f2_local0 ~= 0 then
		f2_arg0:dispatchEventToChildren( {
			name = "timer_animate",
			playerIsZoomingIn = f2_local4
		} )
	end
	if f2_local0 == f2_local3 or f2_local1 == f2_local4 and f2_local2 == f2_local5 then
		return 
	end
	local f2_local6 = f2_local3
	if f2_local4 then
		f2_local6 = 1 - f2_local3
	end
	f2_arg0:dispatchEventToChildren( {
		name = "ads_zoom",
		zoomTime = 125 * f2_local6,
		playerIsZoomingIn = f2_local4,
		dispatchChildren = true
	} )
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg1.playerIsZoomingIn or false
	local f3_local1 = f3_arg1.zoomTime or 0
	if f3_local0 then
		f3_arg0:animateToState( "zoomed", f3_local1 )
	else
		f3_arg0:animateToState( "default", f3_local1 )
	end
end

local f0_local4 = function ()
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		alpha = 1
	} )
	self.id = "orbitalLaserControlsId"
	local f4_local1 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 127,
		right = 0,
		top = 125,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		alpha = 1
	} )
	f4_local1.id = "orbitalLaserFLIRTextId"
	f4_local1:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f4_local1:setTextLocalize( "@MP_FLIR", true )
	local f4_local2 = function ( f5_arg0, f5_arg1 )
		local f5_local0 = Game.GetOmnvar( "ui_killstreak_optic" )
		if f5_local0 == true then
			f5_arg0:setTextLocalize( "@MP_ORBITALSUPPORT_OPT", true )
		elseif f5_local0 == false then
			f5_arg0:setTextLocalize( "@MP_FLIR", true )
		end
	end
	
	f4_local1:registerOmnvarHandler( "ui_killstreak_optic", f4_local2 )
	f4_local2( f4_local1 )
	self:addElement( f4_local1 )
	local f4_local3 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		left = 127,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f4_local3.id = "orbitalLaserZoomButtonId"
	f4_local3:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f4_local3:setTextLocalize( "@MP_ZOOM", true )
	self:addElement( f4_local3 )
	local f4_local4 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f4_local4.id = "orbitalLaserEarlyExitId"
	f4_local4:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f4_local4:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	self:addElement( f4_local4 )
	local f4_local5 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		right = -127,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f4_local5.id = "orbitalLaserFireButtonId"
	f4_local5:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f4_local5:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f4_local5:setTextLocalize( "@KILLSTREAKS_ORBITAL_STRIKE_RAPIDCHARGE", true )
	local f4_local6 = function ( f6_arg0, f6_arg1 )
		f6_arg0:animateToState( Game.GetOmnvar( "ui_orbital_laser_mode" ) and "hidden" or "default", 0 )
	end
	
	f4_local5:registerOmnvarHandler( "ui_orbital_laser_mode", f4_local6 )
	f4_local6( f4_local5 )
	self:addElement( f4_local5 )
	return self
end

local f0_local5 = function ()
	local f7_local0 = RegisterMaterial( "mtl_orbitallaser_hud_indicator_dot_field" )
	local f7_local1 = RegisterMaterial( "mtl_orbitallaser_hud_clock_icon" )
	local f7_local2 = -270
	local f7_local3 = 250
	local f7_local4 = f0_local1( 148 )
	local f7_local5 = f0_local1( 40 )
	local f7_local6 = f0_local1( 40 )
	local f7_local7 = f0_local1( 40 )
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
	self.id = "orbitalLaserOverlayText"
	local f7_local9 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f7_local4,
		width = f7_local4,
		top = f7_local2 - 0.5 * f7_local5,
		height = f7_local5,
		material = f7_local0,
		alpha = 0
	} )
	f7_local9.id = "chargingDotField"
	f7_local9:registerAnimationState( "shown", {
		alpha = 1
	} )
	f7_local9:registerAnimationState( "hidden", {
		alpha = 0
	} )
	local f7_local10 = function ( f8_arg0, f8_arg1 )
		if Game.GetOmnvar( "ui_orbital_laser_charge" ) == 0 then
			f8_arg0:animateToState( "hidden", 0 )
		else
			f8_arg0:animateToState( "shown", 0 )
		end
	end
	
	f7_local9:registerOmnvarHandler( "ui_orbital_laser_charge", f7_local10 )
	f7_local10( f7_local9 )
	self:addElement( f7_local9 )
	local f7_local11 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f7_local11.id = "chargingText"
	f7_local11:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f7_local11:setText( Engine.Localize( "@KILLSTREAKS_CHARGING" ) )
	f7_local9:addElement( f7_local11 )
	local f7_local12 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = 0,
		width = f7_local4,
		top = f7_local3 - 0.5 * f7_local5,
		height = f7_local5,
		material = f7_local0
	} )
	f7_local12.id = "infoDotField1"
	self:addElement( f7_local12 )
	local f7_local13 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = 0,
		right = -10,
		top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f7_local13.id = "bursts"
	local f7_local14 = function ( f9_arg0, f9_arg1 )
		f9_arg0:setTextStyle( CoD.TextStyle.ForceUpperCase )
		f9_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITAL_STRIKE_LASER_BURSTS" ) .. " x " .. Game.GetOmnvar( "ui_orbital_laser_bursts" ) )
	end
	
	f7_local13:registerOmnvarHandler( "ui_orbital_laser_bursts", f7_local14 )
	f7_local14( f7_local13 )
	f7_local12:addElement( f7_local13 )
	local f7_local15 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 0,
		width = f7_local4,
		top = f7_local3 - 0.5 * f7_local5,
		height = f7_local5,
		material = f7_local0
	} )
	f7_local15.id = "infoDotField2"
	self:addElement( f7_local15 )
	local f7_local16 = LUI.UICountdown.new( {} )
	f7_local16.id = "orbitalLaserTimerId"
	f7_local16:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = 10,
		right = 0,
		top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f7_local16:animateToState( "default", 0 )
	local f7_local17 = function ( f10_arg0, f10_arg1 )
		f10_arg0:setEndTime( Game.GetOmnvar( "ui_orbital_laser_charge" ) )
	end
	
	f7_local16:registerOmnvarHandler( "ui_orbital_laser_charge", f7_local17 )
	f7_local17( f7_local16 )
	f7_local15:addElement( f7_local16 )
	return self
end

local f0_local6 = function ()
	local f11_local0 = RegisterMaterial( "mtl_orbitallaser_hud_crosshair_lines" )
	local f11_local1 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_center_dot" )
	local f11_local2 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_dots" )
	local f11_local3 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_rings" )
	local f11_local4 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_top_arc" )
	local f11_local5 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_bottom_arc" )
	local f11_local6 = RegisterMaterial( "mtl_orbitallaser_hud_center_ring_lite" )
	local f11_local7 = RegisterMaterial( "mtl_orbitallaser_hud_center_arc_lite" )
	local f11_local8 = RegisterMaterial( "mtl_orbitallaser_hud_center_ring_heavy" )
	local f11_local9 = RegisterMaterial( "mtl_orbitallaser_hud_dotted_lines" )
	local f11_local10 = RegisterMaterial( "scorestreak_hud_arc_tech" )
	local f11_local11 = RegisterMaterial( "scorestreak_hud_arc_fade" )
	local f11_local12 = f0_local1( 20 )
	local f11_local13 = f0_local1( 308 )
	local f11_local14 = f0_local1( 16 )
	local f11_local15 = f0_local1( 16 )
	local f11_local16 = f0_local1( 16 )
	local f11_local17 = f0_local1( 148 )
	local f11_local18 = f0_local1( 76 )
	local f11_local19 = f0_local1( 76 )
	local f11_local20 = f0_local1( 568 )
	local f11_local21 = f0_local1( 236 )
	local f11_local22 = f0_local1( 128 )
	local f11_local23 = f0_local1( 72 )
	local f11_local24 = f0_local1( 372 )
	local f11_local25 = f0_local1( 372 )
	local f11_local26 = f0_local1( 372 )
	local f11_local27 = f0_local1( 372 )
	local f11_local28 = f0_local1( 372 )
	local f11_local29 = f0_local1( 372 )
	local f11_local30 = f0_local1( 20 )
	local f11_local31 = f0_local1( 660 )
	local f11_local32 = f0_local1( 96 )
	local f11_local33 = f0_local1( 460 )
	local f11_local34 = f0_local1( 172 )
	local f11_local35 = f0_local1( 600 )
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
	self.id = "orbitalLaserCrosshairsId"
	local f11_local37 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local14,
		width = f11_local14,
		top = -0.5 * f11_local15,
		height = f11_local15,
		material = f11_local1
	} )
	f11_local37.id = "reticleCenter"
	self:addElement( f11_local37 )
	local f11_local38 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local18,
		width = f11_local18,
		top = -0.5 * f11_local19,
		height = f11_local19,
		material = f11_local3
	} )
	f11_local38.id = "reticleRings"
	self:addElement( f11_local38 )
	local f11_local39 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local20,
		width = f11_local20,
		top = -0.5 * f11_local21,
		height = f11_local21,
		material = f11_local4
	} )
	f11_local39.id = "reticleTopArc"
	self:addElement( f11_local39 )
	local f11_local40 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local22,
		width = f11_local22,
		top = -5,
		height = f11_local23,
		material = f11_local5
	} )
	f11_local40.id = "reticleBottomArc"
	self:addElement( f11_local40 )
	local f11_local41 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local16,
		width = f11_local16,
		top = -0.5 * f11_local17,
		height = f11_local17,
		material = f11_local2
	} )
	f11_local41.id = "vertReticleDots"
	self:addElement( f11_local41 )
	local f11_local42 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local16,
		width = f11_local16,
		top = -0.5 * f11_local17,
		height = f11_local17,
		material = f11_local2,
		zRot = 90
	} )
	f11_local42.id = "horzReticleDots"
	self:addElement( f11_local42 )
	local f11_local43 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local12,
		width = f11_local12,
		top = -0.5 * f11_local13,
		height = f11_local13,
		material = f11_local0
	} )
	f11_local43.id = "vertCrosshairLines"
	self:addElement( f11_local43 )
	local f11_local44 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local12,
		width = f11_local12,
		top = -0.5 * f11_local13,
		height = f11_local13,
		material = f11_local0,
		zRot = 90
	} )
	f11_local44.id = "horzCrosshairLines"
	self:addElement( f11_local44 )
	local f11_local45 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local26,
		width = f11_local26,
		top = -0.5 * f11_local27,
		height = f11_local27,
		scale = 0
	} )
	f11_local45.id = "centerRings"
	f11_local45:registerAnimationState( "zoomed", {
		scale = 0.25
	} )
	f11_local45:registerEventHandler( "ads_zoom", f0_local3 )
	self:addElement( f11_local45 )
	local f11_local46 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local26,
		width = f11_local26,
		top = -0.5 * f11_local27,
		height = f11_local27,
		alpha = 0.5
	} )
	f11_local46.id = "centerRingsAlpha"
	f11_local46:registerAnimationState( "charged", {
		alpha = 1
	} )
	local f11_local47 = function ( f12_arg0, f12_arg1 )
		if Game.GetOmnvar( "ui_orbital_laser_charge" ) == 0 then
			f12_arg0:animateToState( "charged", 0 )
		else
			f12_arg0:animateToState( "default", zoomTime )
		end
	end
	
	f11_local46:registerOmnvarHandler( "ui_orbital_laser_charge", f11_local47 )
	f11_local47( f11_local46 )
	f11_local45:addElement( f11_local46 )
	local f11_local48 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local26,
		width = f11_local26,
		top = -0.5 * f11_local27,
		height = f11_local27,
		material = f11_local7,
		zRot = 0
	} )
	f11_local48.id = "centerArcLite"
	f11_local48:registerAnimationState( "rotated", {
		zRot = -180
	} )
	f11_local48:registerAnimationState( "fully_rotated", {
		zRot = -360
	} )
	local f11_local49 = MBh.AnimateLoop( {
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
	f11_local49( f11_local48, {} )
	f11_local46:addElement( f11_local48 )
	f11_local49 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local24,
		width = f11_local24,
		top = -0.5 * f11_local25,
		height = f11_local25,
		material = f11_local6,
		zRot = 0
	} )
	f11_local49.id = "centerRingLite"
	f11_local49:registerAnimationState( "rotated", {
		zRot = -180
	} )
	f11_local49:registerAnimationState( "fully_rotated", {
		zRot = -360
	} )
	local f11_local50 = MBh.AnimateLoop( {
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
	f11_local50( f11_local49, {} )
	f11_local46:addElement( f11_local49 )
	f11_local50 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local28,
		width = f11_local28,
		top = -0.5 * f11_local29,
		height = f11_local29,
		material = f11_local8,
		zRot = 0
	} )
	f11_local50.id = "centerRingHeavy"
	f11_local50:registerAnimationState( "rotated", {
		zRot = 180
	} )
	f11_local50:registerAnimationState( "fully_rotated", {
		zRot = 360
	} )
	local f11_local51 = MBh.AnimateLoop( {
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
	f11_local51( f11_local50, {} )
	f11_local46:addElement( f11_local50 )
	f11_local51 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local30,
		width = f11_local30,
		top = -0.5 * f11_local31,
		height = f11_local31,
		material = f11_local9
	} )
	f11_local51.id = "vertDottedLines"
	self:addElement( f11_local51 )
	local f11_local52 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f11_local30,
		width = f11_local30,
		top = -0.5 * f11_local31,
		height = f11_local31,
		material = f11_local9,
		zRot = 90
	} )
	f11_local52.id = "horzDottedLines"
	self:addElement( f11_local52 )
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
	local f11_local53 = LUI.UIText.new( {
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
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f11_local53.id = "orbitalNameText"
	f11_local53:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f11_local53:setText( Engine.Localize( "@KILLSTREAKS_ORBITAL_STRIKE_LASER" ) )
	self:addElement( f11_local53 )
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
	local f11_local54 = LUI.UIText.new( {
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
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f11_local54.id = "orbitalElevationText"
	f11_local54:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f11_local54:setText( Engine.Localize( "@KILLSTREAKS_ORBITAL_STRIKE_ELEVATION" ) )
	self:addElement( f11_local54 )
	local f11_local55 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -335 - f11_local32,
		right = -335,
		top = -0.5 * f11_local33,
		height = f11_local33,
		material = f11_local10
	} )
	f11_local55.id = "arcTechLeft"
	self:addElement( f11_local55 )
	local f11_local56 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 335 + f11_local32,
		right = 335,
		top = -0.5 * f11_local33,
		height = f11_local33,
		material = f11_local10
	} )
	f11_local56.id = "arcTechRight"
	self:addElement( f11_local56 )
	local f11_local57 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -252 - f11_local34,
		right = -252,
		top = -0.5 * f11_local35,
		height = f11_local35,
		material = f11_local11
	} )
	f11_local57.id = "arcFadeLeft"
	self:addElement( f11_local57 )
	local f11_local58 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 252 + f11_local34,
		right = 252,
		top = -0.5 * f11_local35,
		height = f11_local35,
		material = f11_local11
	} )
	f11_local58.id = "arcFadeRight"
	self:addElement( f11_local58 )
	return self
end

local f0_local7 = function ()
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
	self.id = "orbitalLaserPeripheryInfo"
	local f13_local1 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
	f13_local1.id = "orbitalLaserTimer"
	local f13_local2 = -600
	if GameX.IsSplitscreen() then
		f13_local2 = -300
	end
	f13_local1:registerAnimationState( "position", {
		topAnchor = false,
		bottomAnchor = false,
		top = f13_local2,
		bottom = 0
	} )
	f13_local1:animateToState( "position", 0 )
	f13_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_color",
		color = Colors.s1Hud_aqua
	} )
	f13_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_time",
		duration = 0,
		isCountingDown = true
	} )
	local f13_local3 = function ( f14_arg0, f14_arg1 )
		local f14_local0 = Game.GetOmnvar( "ui_orbital_laser_charge" )
		if f14_local0 == 0 then
			f14_arg0:dispatchEventToChildren( {
				name = "scorestreak_timer_set_color",
				color = Colors.s1Hud_red
			} )
		else
			local f14_local1 = f14_local0 - Game.GetTime()
			f14_arg0:dispatchEventToChildren( {
				name = "scorestreak_timer_set_color",
				color = Colors.s1Hud_aqua
			} )
			f14_arg0:dispatchEventToChildren( {
				name = "scorestreak_timer_set_time",
				duration = f14_local1,
				isCountingDown = false
			} )
		end
	end
	
	f13_local1:registerOmnvarHandler( "ui_orbital_laser_charge", f13_local3 )
	f13_local3( f13_local1 )
	local f13_local4 = function ( f15_arg0, f15_arg1 )
		local f15_local0 = Game.GetOmnvar( "ui_orbital_laser_fire" )
		if f15_local0 == 0 then
			f15_arg0:dispatchEventToChildren( {
				name = "scorestreak_timer_set_color",
				color = Colors.s1Hud_aqua
			} )
		else
			local f15_local1 = f15_local0 - Game.GetTime()
			f15_arg0:dispatchEventToChildren( {
				name = "scorestreak_timer_set_color",
				color = Colors.s1Hud_red
			} )
			f15_arg0:dispatchEventToChildren( {
				name = "scorestreak_timer_set_time",
				duration = f15_local1,
				isCountingDown = true
			} )
		end
	end
	
	f13_local1:registerOmnvarHandler( "ui_orbital_laser_fire", f13_local4 )
	f13_local4( f13_local1 )
	self:addElement( f13_local1 )
	return self
end

LUI.MenuBuilder.registerType( "orbitalLaserOverlayDef", function ()
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		alpha = 1
	} )
	self.id = "orbitalLaserOverlayContainerId"
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "ScorestreakHUDVignette",
		id = "OrbitalLaserVignette"
	} )
	local f16_local1 = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local1.id = "orbitalLaserOverlaySubContainerId"
	f16_local1:registerAnimationState( "active", {
		alpha = 1
	} )
	local f16_local2 = function ( f17_arg0, f17_arg1 )
		local f17_local0 = f17_arg0:getChildById( "orbitalLaserOverlaySubContainerId" )
		local f17_local1 = Game.GetOmnvar( "ui_orbital_laser_mode" )
		if f17_local1 == 1 then
			f17_local0:animateToState( "active", 0 )
		elseif f17_local1 == 0 then
			f17_local0:animateToState( "default", 0 )
		end
	end
	
	self:registerEventHandler( "init_overlay", f16_local2 )
	f16_local1:registerEventHandler( "player_refresh", f0_local2 )
	self:registerOmnvarHandler( "ui_orbital_laser_mode", f16_local2 )
	local f16_local3 = LUI.UITimer.new( 20, "player_refresh", "hud", false )
	f16_local3.id = "orbitalLaserUpdateTimer"
	f16_local1:addElement( f16_local3 )
	f16_local1:addElement( f0_local4() )
	f16_local1:addElement( f0_local6() )
	f16_local1:addElement( f0_local7() )
	f16_local1:addElement( f0_local5() )
	self:addElement( f16_local1 )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end )
LockTable( _M )
