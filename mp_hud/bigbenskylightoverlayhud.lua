local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0 )
	return f1_arg0 * RES_CONVERT
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	if Engine.IsConsoleGame() then
		f2_arg0:setTextLocalize( "@MP_BIGBEN2_SKYLIGHT_AIM_GPAD", true )
	elseif Engine.GetProfileData( "gpadEnabled" ) then
		f2_arg0:setTextLocalize( "@MP_BIGBEN2_SKYLIGHT_AIM_GPAD", true )
	else
		f2_arg0:setTextLocalize( "@MP_BIGBEN2_SKYLIGHT_AIM", true )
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
	self.id = "skylightControlsId"
	local f3_local1 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f0_local0,
		left = 127,
		right = 0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f3_local1.id = "skylightControlsAiming_id"
	f3_local1:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f3_local1:setTextLocalize( "@MP_BIGBEN2_SKYLIGHT_AIM_GPAD", true )
	f3_local1:registerEventHandler( "refresh_controls", f0_local2 )
	f3_local1:registerEventHandler( "init_overlay", f0_local2 )
	f0_local2( f3_local1 )
	self:addElement( f3_local1 )
	local f3_local2 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		alpha = 1,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f3_local2.id = "skylightEarlyExitId"
	f3_local2:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f3_local2:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	self:addElement( f3_local2 )
	local f3_local3 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		right = -127,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		alpha = 1,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f3_local3.id = "skylightFireButtonId"
	f3_local3:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f3_local3:setTextLocalize( "@MP_FIRE_ROCKETS", true )
	self:addElement( f3_local3 )
	return self
end

local f0_local4 = function ()
	local f4_local0 = RegisterMaterial( "mtl_orbitallaser_hud_indicator_dot_field" )
	local f4_local1 = -270
	local f4_local2 = 250
	local f4_local3 = f0_local1( 148 )
	local f4_local4 = f0_local1( 40 )
	local f4_local5 = f0_local1( 40 )
	local f4_local6 = f0_local1( 40 )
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
	self.id = "skylightOverlayText"
	local f4_local8 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f4_local3,
		width = f4_local3,
		top = f4_local1 - 0.5 * f4_local4,
		height = f4_local4,
		material = f4_local0,
		alpha = 1
	} )
	f4_local8.id = "timerDotField"
	self:addElement( f4_local8 )
	local f4_local9 = LUI.UICountdown.new( {} )
	f4_local9.id = "skylightTimerId"
	f4_local9:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f4_local9:animateToState( "default", 0 )
	f4_local9:setEndTime( Game.GetOmnvar( "ui_solar_beam_timer" ) )
	f4_local8:addElement( f4_local9 )
	return self
end

local f0_local5 = function ()
	local f5_local0 = RegisterMaterial( "mtl_orbitallaser_hud_crosshair_lines" )
	local f5_local1 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_center_dot" )
	local f5_local2 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_dots" )
	local f5_local3 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_rings" )
	local f5_local4 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_top_arc" )
	local f5_local5 = RegisterMaterial( "mtl_orbitallaser_hud_reticle_bottom_arc" )
	local f5_local6 = RegisterMaterial( "mtl_orbitallaser_hud_center_ring_lite" )
	local f5_local7 = RegisterMaterial( "mtl_orbitallaser_hud_center_arc_lite" )
	local f5_local8 = RegisterMaterial( "mtl_orbitallaser_hud_center_ring_heavy" )
	local f5_local9 = RegisterMaterial( "mtl_orbitallaser_hud_dotted_lines" )
	local f5_local10 = RegisterMaterial( "scorestreak_hud_arc_tech" )
	local f5_local11 = RegisterMaterial( "scorestreak_hud_arc_fade" )
	local f5_local12 = f0_local1( 20 )
	local f5_local13 = f0_local1( 308 )
	local f5_local14 = f0_local1( 16 )
	local f5_local15 = f0_local1( 16 )
	local f5_local16 = f0_local1( 16 )
	local f5_local17 = f0_local1( 148 )
	local f5_local18 = f0_local1( 76 )
	local f5_local19 = f0_local1( 76 )
	local f5_local20 = f0_local1( 568 )
	local f5_local21 = f0_local1( 236 )
	local f5_local22 = f0_local1( 128 )
	local f5_local23 = f0_local1( 72 )
	local f5_local24 = f0_local1( 372 )
	local f5_local25 = f0_local1( 372 )
	local f5_local26 = f0_local1( 372 )
	local f5_local27 = f0_local1( 372 )
	local f5_local28 = f0_local1( 372 )
	local f5_local29 = f0_local1( 372 )
	local f5_local30 = f0_local1( 20 )
	local f5_local31 = f0_local1( 660 )
	local f5_local32 = f0_local1( 96 )
	local f5_local33 = f0_local1( 460 )
	local f5_local34 = f0_local1( 172 )
	local f5_local35 = f0_local1( 600 )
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
	self.id = "skylightCrosshairsId"
	local f5_local37 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local14,
		width = f5_local14,
		top = -0.5 * f5_local15,
		height = f5_local15,
		material = f5_local1
	} )
	f5_local37.id = "reticleCenter"
	self:addElement( f5_local37 )
	local f5_local38 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local18,
		width = f5_local18,
		top = -0.5 * f5_local19,
		height = f5_local19,
		material = f5_local3
	} )
	f5_local38.id = "reticleRings"
	self:addElement( f5_local38 )
	local f5_local39 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local20,
		width = f5_local20,
		top = -0.5 * f5_local21,
		height = f5_local21,
		material = f5_local4
	} )
	f5_local39.id = "reticleTopArc"
	self:addElement( f5_local39 )
	local f5_local40 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local22,
		width = f5_local22,
		top = -5,
		height = f5_local23,
		material = f5_local5
	} )
	f5_local40.id = "reticleBottomArc"
	self:addElement( f5_local40 )
	local f5_local41 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local16,
		width = f5_local16,
		top = -0.5 * f5_local17,
		height = f5_local17,
		material = f5_local2
	} )
	f5_local41.id = "vertReticleDots"
	self:addElement( f5_local41 )
	local f5_local42 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local16,
		width = f5_local16,
		top = -0.5 * f5_local17,
		height = f5_local17,
		material = f5_local2,
		zRot = 90
	} )
	f5_local42.id = "horzReticleDots"
	self:addElement( f5_local42 )
	local f5_local43 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local12,
		width = f5_local12,
		top = -0.5 * f5_local13,
		height = f5_local13,
		material = f5_local0
	} )
	f5_local43.id = "vertCrosshairLines"
	self:addElement( f5_local43 )
	local f5_local44 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local12,
		width = f5_local12,
		top = -0.5 * f5_local13,
		height = f5_local13,
		material = f5_local0,
		zRot = 90
	} )
	f5_local44.id = "horzCrosshairLines"
	self:addElement( f5_local44 )
	local f5_local45 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local26,
		width = f5_local26,
		top = -0.5 * f5_local27,
		height = f5_local27,
		scale = 0
	} )
	f5_local45.id = "centerRings"
	f5_local45:registerAnimationState( "zoomed", {
		scale = 0.25
	} )
	f5_local45:registerEventHandler( "ads_zoom", AnimateToZoomedState )
	self:addElement( f5_local45 )
	local f5_local46 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local26,
		width = f5_local26,
		top = -0.5 * f5_local27,
		height = f5_local27,
		alpha = 0.5
	} )
	f5_local46.id = "centerRingsAlpha"
	f5_local45:addElement( f5_local46 )
	local f5_local47 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local26,
		width = f5_local26,
		top = -0.5 * f5_local27,
		height = f5_local27,
		material = f5_local7,
		zRot = 0
	} )
	f5_local47.id = "centerArcLite"
	f5_local47:registerAnimationState( "rotated", {
		zRot = -180
	} )
	f5_local47:registerAnimationState( "fully_rotated", {
		zRot = -360
	} )
	local f5_local48 = MBh.AnimateLoop( {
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
	f5_local48( f5_local47, {} )
	f5_local46:addElement( f5_local47 )
	f5_local48 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local24,
		width = f5_local24,
		top = -0.5 * f5_local25,
		height = f5_local25,
		material = f5_local6,
		zRot = 0
	} )
	f5_local48.id = "centerRingLite"
	f5_local48:registerAnimationState( "rotated", {
		zRot = -180
	} )
	f5_local48:registerAnimationState( "fully_rotated", {
		zRot = -360
	} )
	local f5_local49 = MBh.AnimateLoop( {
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
	f5_local49( f5_local48, {} )
	f5_local46:addElement( f5_local48 )
	f5_local49 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local28,
		width = f5_local28,
		top = -0.5 * f5_local29,
		height = f5_local29,
		material = f5_local8,
		zRot = 0
	} )
	f5_local49.id = "centerRingHeavy"
	f5_local49:registerAnimationState( "rotated", {
		zRot = 180
	} )
	f5_local49:registerAnimationState( "fully_rotated", {
		zRot = 360
	} )
	local f5_local50 = MBh.AnimateLoop( {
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
	f5_local50( f5_local49, {} )
	f5_local46:addElement( f5_local49 )
	f5_local50 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local30,
		width = f5_local30,
		top = -0.5 * f5_local31,
		height = f5_local31,
		material = f5_local9
	} )
	f5_local50.id = "vertDottedLines"
	self:addElement( f5_local50 )
	local f5_local51 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f5_local30,
		width = f5_local30,
		top = -0.5 * f5_local31,
		height = f5_local31,
		material = f5_local9,
		zRot = 90
	} )
	f5_local51.id = "horzDottedLines"
	self:addElement( f5_local51 )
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
	local f5_local52 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -380,
		width = 300,
		top = -120,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f5_local52.id = "skylightNameText"
	f5_local52:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f5_local52:setText( Engine.Localize( "@MP_BIGBEN2_SKYLIGHT" ) )
	self:addElement( f5_local52 )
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
	local f5_local53 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 380,
		width = 300,
		top = -120,
		height = CoD.TextSettings.BodyFontSmall.Height,
		alpha = 1,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.InfoText
	} )
	f5_local53.id = "skylightElevationText"
	f5_local53:setTextStyle( CoD.TextStyle.ForceUpperCase )
	local f5_local54 = 0
	local f5_local55 = (Game.GetOmnvar( "ui_solar_beam_timer" ) - Game.GetTime()) / 100
	local f5_local56 = function ( f6_arg0, f6_arg1 )
		f5_local54 = f5_local54 + 0.1
		f5_local53:setText( Engine.Localize( "@MP_BIGBEN2_ELEVATION", string.format( "%01.1f", f5_local54 ) ) )
	end
	
	self:registerEventHandler( "refresh_elevation", f5_local56 )
	f5_local56()
	local f5_local57 = LUI.UITimer.new( f5_local55, {
		name = "refresh_elevation"
	} )
	f5_local57.id = "refreshTimer"
	self:addElement( f5_local57 )
	self:addElement( f5_local53 )
	local f5_local58 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -335 - f5_local32,
		right = -335,
		top = -0.5 * f5_local33,
		height = f5_local33,
		material = f5_local10
	} )
	f5_local58.id = "arcTechLeft"
	self:addElement( f5_local58 )
	local f5_local59 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 335 + f5_local32,
		right = 335,
		top = -0.5 * f5_local33,
		height = f5_local33,
		material = f5_local10
	} )
	f5_local59.id = "arcTechRight"
	self:addElement( f5_local59 )
	local f5_local60 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -252 - f5_local34,
		right = -252,
		top = -0.5 * f5_local35,
		height = f5_local35,
		material = f5_local11
	} )
	f5_local60.id = "arcFadeLeft"
	self:addElement( f5_local60 )
	local f5_local61 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = 252 + f5_local34,
		right = 252,
		top = -0.5 * f5_local35,
		height = f5_local35,
		material = f5_local11
	} )
	f5_local61.id = "arcFadeRight"
	self:addElement( f5_local61 )
	return self
end

local f0_local6 = function ()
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
	self.id = "skylightPeripheryInfo"
	local f7_local1 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
	f7_local1.id = "skylightTimer"
	local f7_local2 = -600
	if GameX.IsSplitscreen() then
		f7_local2 = -300
	end
	f7_local1:registerAnimationState( "position", {
		topAnchor = false,
		bottomAnchor = false,
		top = f7_local2,
		bottom = 0
	} )
	f7_local1:animateToState( "position", 0 )
	f7_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_color",
		color = Colors.s1Hud_aqua
	} )
	f7_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_percent",
		percent = 1
	} )
	f7_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_time",
		duration = Game.GetOmnvar( "ui_solar_beam_timer" ) - Game.GetTime(),
		isCountingDown = true
	} )
	self:addElement( f7_local1 )
	return self
end

LUI.MenuBuilder.registerType( "bigbenSkylightOverlayDef", function ()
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
	self.id = "skylightOverlayContainerId"
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "ScorestreakHUDVignette",
		id = "SkylightVignette"
	} )
	local f8_local1 = LUI.UIElement.new( {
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
	f8_local1.id = "skylightOverlaySubContainerId"
	f8_local1:registerAnimationState( "active", {
		alpha = 1
	} )
	f8_local1:animateToState( "active", 0 )
	f8_local1:registerEventHandler( "player_refresh", UpdateOverlayElements )
	local f8_local2 = LUI.UITimer.new( 20, "player_refresh", "hud", false )
	f8_local2.id = "skylightUpdateTimer"
	f8_local1:addElement( f8_local2 )
	f8_local1:addElement( f0_local3() )
	f8_local1:addElement( f0_local5() )
	f8_local1:addElement( f0_local6() )
	f8_local1:addElement( f0_local4() )
	self:addElement( f8_local1 )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end )
LockTable( _M )
