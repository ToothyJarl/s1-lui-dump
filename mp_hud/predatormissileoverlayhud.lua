local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0, f1_arg1 )
	if Engine.IsConsoleGame() then
		f1_arg0:setTextLocalize( "@PLATFORM_PREDATOR_MISSILE_AIM", true )
	elseif Engine.GetProfileData( "gpadEnabled" ) then
		f1_arg0:setTextLocalize( "@PLATFORM_PREDATOR_MISSILE_AIM_GPAD", true )
	else
		f1_arg0:setTextLocalize( "@PLATFORM_PREDATOR_MISSILE_AIM", true )
	end
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = Game.GetOmnvar( "ui_predator_missile_text" )
	local f2_local1 = {
		"@KILLSTREAKS_MISSILE_STRIKE_1_AVAILABLE",
		"@KILLSTREAKS_MISSILE_STRIKE_2_AVAILABLE",
		"@KILLSTREAKS_MISSILE_STRIKE_BOOST_AVAILABLE",
		"@KILLSTREAKS_MISSILE_STRIKE_BOOST_ACTIVE",
		"@KILLSTREAKS_MISSILE_STRIKE_CLUSTER_AVAILABLE",
		"@KILLSTREAKS_MISSILE_STRIKE_CLUSTER_DEPLOYED"
	}
	f2_arg0:setTextLocalize( f2_local1[f2_local0] or "", true )
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	f3_arg0:dispatchEventToChildren( {
		name = "update_controls_text"
	} )
end

local f0_local4 = function ( f4_arg0, f4_arg1 )
	if f4_arg1.value > 0 then
		f4_arg0:animateToState( "active", 0 )
		f4_arg0:dispatchEventToChildren( {
			name = "refresh_overlay"
		} )
	else
		f4_arg0:animateToState( "default", 0 )
	end
end

local f0_local5 = function ( f5_arg0, f5_arg1 )
	assert( f5_arg0 )
	local f5_local0 = Game.GetOmnvar( "ui_predator_missile_type" )
	if f5_local0 == 0 or f5_local0 == nil then
		f5_local0 = 1
	end
	local f5_local1 = {
		"@KILLSTREAKS_MISSILE_STRIKE_BASE_HUD_NAME",
		"@KILLSTREAKS_MISSILE_STRIKE_CHEM_HUD_NAME",
		"@KILLSTREAKS_MISSILE_STRIKE_CLUSTER_HUD_NAME",
		"@KILLSTREAKS_MISSILE_STRIKE_HELLFIRE_HUD_NAME"
	}
	f5_arg0:setText( Engine.Localize( f5_local1[f5_local0] ) )
end

local f0_local6 = function ( f6_arg0, f6_arg1 )
	assert( f6_arg0 )
	local f6_local0 = Game.GetOmnvar( "ui_predator_missile_type" )
	if f6_local0 == 0 or f6_local0 == nil then
		f6_local0 = 1
	end
	local f6_local1 = {
		"scorestreak_hud_icon_missile",
		"scorestreak_hud_icon_missile_chem",
		"scorestreak_hud_icon_missile_cluster",
		"scorestreak_hud_icon_missile_cluster"
	}
	local f6_local2 = {
		120,
		56,
		108,
		108
	}
	local f6_local3 = {
		36,
		56,
		64,
		64
	}
	local f6_local4 = {
		10,
		40,
		10,
		10
	}
	f6_arg0:registerAnimationState( "updated", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = f6_local4[f6_local0],
		width = f6_local2[f6_local0] * RES_CONVERT,
		height = f6_local3[f6_local0] * RES_CONVERT,
		material = RegisterMaterial( f6_local1[f6_local0] )
	} )
	f6_arg0:animateToState( "updated", 0 )
end

local f0_local7 = function ( f7_arg0, f7_arg1 )
	assert( f7_arg0 )
	local f7_local0 = CoD.TextSettings.TitleFontSmall
	local f7_local1 = Game.GetOmnvar( "ui_predator_missile_type" )
	if f7_local1 == 0 or f7_local1 == nil then
		f7_local1 = 1
	end
	local f7_local2 = {
		20,
		5,
		15,
		15
	}
	local f7_local3 = Game.GetOmnvar( "ui_predator_missile_count" )
	f7_arg0:registerAnimationState( "updated", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -10,
		left = 0,
		width = 50,
		height = f7_local0.Height,
		font = f7_local0.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange,
		left = f7_local2[f7_local1]
	} )
	f7_arg0:animateToState( "updated", 0 )
	f7_arg0:setText( "x " .. f7_local3 )
end

local f0_local8 = function ()
	local f8_local0 = f0_local0
	local f8_local1 = 127
	local f8_local2 = CoD.TextSettings.TitleFontMedium
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 1,
		hideInKillcam = true
	} )
	self:registerEventHandler( "refresh_controls", f0_local3 )
	self:registerEventHandler( "refresh_overlay", f0_local3 )
	local f8_local4 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f8_local0,
		left = f8_local1,
		right = 0,
		height = f8_local2.Height,
		font = f8_local2.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange
	} )
	f8_local4.id = "predatorMissileControlsSteering_id"
	f8_local4:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f8_local4:setTextLocalize( "@PLATFORM_PREDATOR_MISSILE_AIM", true )
	f8_local4:registerEventHandler( "update_controls_text", f0_local1 )
	f0_local1( f8_local4 )
	local f8_local5 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f8_local0,
		left = 0,
		right = 0,
		height = f8_local2.Height,
		font = f8_local2.Font,
		alignment = LUI.Alignment.Center,
		glow = LUI.GlowState.Orange
	} )
	f8_local5.id = "predatorMissileControlsExiting_id"
	f8_local5:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f8_local5:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	local f8_local6 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f8_local0,
		left = 0,
		right = -f8_local1,
		height = f8_local2.Height,
		font = f8_local2.Font,
		alignment = LUI.Alignment.Right,
		glow = LUI.GlowState.Orange
	} )
	f8_local6.id = "predatorMissileControlsFiring_id"
	f8_local6:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f8_local6:setTextLocalize( "@PLATFORM_PREDATOR_MISSILE_BOOST", true )
	f8_local6:registerOmnvarHandler( "ui_predator_missile_text", f0_local2 )
	f0_local2( f8_local6 )
	self:addElement( f8_local4 )
	self:addElement( f8_local5 )
	self:addElement( f8_local6 )
	return self
end

local f0_local9 = function ()
	local f9_local0 = RegisterMaterial( "scorestreak_hud_arc_dotted" )
	local f9_local1 = RegisterMaterial( "scorestreak_hud_arc" )
	local f9_local2 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f9_local3 = RegisterMaterial( "scorestreak_hud_reticle_bars" )
	local f9_local4 = CoD.TextSettings.TitleFontTiny
	local f9_local5 = 550 * RES_CONVERT
	local f9_local6 = 550 * RES_CONVERT
	local f9_local7 = 16 * RES_CONVERT
	local f9_local8 = 16 * RES_CONVERT
	local f9_local9 = 100 * RES_CONVERT
	local f9_local10 = 100 * RES_CONVERT
	local f9_local11 = 24 * RES_CONVERT
	local f9_local12 = 100 * RES_CONVERT
	local f9_local13 = 560 * RES_CONVERT
	local f9_local14 = 560 * RES_CONVERT
	local f9_local15 = 136 * RES_CONVERT
	local f9_local16 = 460 * RES_CONVERT
	local f9_local17 = 324 * RES_CONVERT
	local f9_local18 = 548 * RES_CONVERT
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local5,
		height = f9_local6
	} )
	local f9_local20 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local7,
		height = f9_local8,
		material = f9_local2
	} )
	f9_local20.id = "predatorMissileReticleDot_id"
	local f9_local21 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local9,
		height = f9_local10,
		zRot = 45
	} )
	f9_local21.id = "predatorMissileReticleBars_id"
	local f9_local22 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local11,
		height = f9_local12,
		material = f9_local3
	} )
	local f9_local23 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local11,
		height = f9_local12,
		material = f9_local3,
		zRot = 90
	} )
	f9_local21:addElement( f9_local22 )
	f9_local21:addElement( f9_local23 )
	local f9_local24 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local17,
		height = f9_local18,
		material = f9_local0
	} )
	f9_local24.id = "predatorMissileReticleDottedArcs_id"
	local f9_local25 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f9_local13,
		height = f9_local14
	} )
	f9_local25.id = "predatorMissileReticleSolidArcs_id"
	local f9_local26 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = f9_local15,
		height = f9_local16,
		material = f9_local1
	} )
	local f9_local27 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		width = f9_local15,
		height = f9_local16,
		material = f9_local1,
		zRot = 180
	} )
	f9_local25:addElement( f9_local26 )
	f9_local25:addElement( f9_local27 )
	local f9_local28 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -130,
		right = -95,
		width = 200
	} )
	local f9_local29 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -94,
		right = -140,
		width = 40
	} )
	local f9_local30 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 80,
		right = -140,
		width = 40
	} )
	local f9_local31 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -130,
		left = 95,
		width = 200
	} )
	local f9_local32 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -94,
		left = 140,
		width = 40
	} )
	local f9_local33 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 80,
		left = 140,
		width = 40
	} )
	self:addElement( f9_local28 )
	self:addElement( f9_local29 )
	self:addElement( f9_local30 )
	self:addElement( f9_local31 )
	self:addElement( f9_local32 )
	self:addElement( f9_local33 )
	local f9_local34 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -112,
		right = -160,
		width = 100,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Right,
		glow = LUI.GlowState.Orange
	} )
	f9_local34.id = "predatorMissileReticleScorestreakName_id"
	f9_local34:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f9_local34:setText( Engine.Localize( "@KILLSTREAKS_MISSILE_STRIKE" ) )
	local f9_local35 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -112,
		left = 160,
		width = 200,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange
	} )
	f9_local35.id = "predatorMissileReticleMissileTypeName_id"
	f9_local35:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f9_local35:registerOmnvarHandler( "ui_predator_missile_type", f0_local5 )
	f9_local35:registerEventHandler( "refresh_overlay", f0_local5 )
	f0_local5( f9_local35 )
	self:addElement( f9_local20 )
	self:addElement( f9_local21 )
	self:addElement( f9_local24 )
	self:addElement( f9_local25 )
	self:addElement( f9_local34 )
	self:addElement( f9_local35 )
	return self
end

local f0_local10 = function ()
	local f10_local0 = RegisterMaterial( "scorestreak_hud_dotted_background" )
	local f10_local1 = 224 * RES_CONVERT
	local f10_local2 = 64 * RES_CONVERT
	local f10_local3 = CoD.TextSettings.TitleFontSmall
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -240,
		width = f10_local1,
		height = f10_local2,
		hideInKillcam = true
	} )
	local f10_local5 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f10_local1,
		height = f10_local2,
		material = f10_local0
	} )
	f10_local5.id = "predatorMissileInfoBackground_id"
	local f10_local6 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		width = 0,
		height = 0
	} )
	f10_local6.id = "predatorMissileInfoIcon_id"
	f10_local6:registerOmnvarHandler( "ui_predator_missile_type", f0_local6 )
	f10_local6:registerEventHandler( "refresh_overlay", f0_local6 )
	f0_local6( f10_local6 )
	local f10_local7 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -10,
		left = 0,
		width = 50,
		height = f10_local3.Height,
		font = f10_local3.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange
	} )
	f10_local7.id = "predatorMissileInfoText_id"
	f10_local7:registerOmnvarHandler( "ui_predator_missile_count", f0_local7 )
	f10_local7:registerEventHandler( "refresh_overlay", f0_local7 )
	f0_local7( f10_local7 )
	self:addElement( f10_local5 )
	self:addElement( f10_local6 )
	self:addElement( f10_local7 )
	return self
end

local f0_local11 = function ()
	local f11_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f11_local0.alpha = 0
	local self = LUI.UIElement.new( f11_local0 )
	self.id = "predatorMissileCoop_id"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", function ( element, event )
		if event.value == 2 then
			element:animateToState( "active", 0 )
		else
			element:animateToState( "default", 0 )
		end
	end )
	self:addElement( LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDPrimaryPlayerInfo"
	}, {}, self ) )
	return self
end

function predatorMissileOverlayDef()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0
	} )
	self.id = "predatorMissileOverlay_id"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", f0_local4 )
	local f13_local1 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDVignette"
	}, {}, self )
	f13_local1.id = "predatorMissileVignette_id"
	local f13_local2 = f0_local9()
	f13_local2.id = "predatorMissileReticle_id"
	local f13_local3 = f0_local10()
	f13_local3.id = "predatorMissileInfo_id"
	local f13_local4 = f0_local8()
	f13_local4.id = "predatorMissileControls_id"
	local f13_local5 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDCompass"
	}, {
		visibleWidth = 660
	}, self )
	local f13_local6 = f0_local11()
	self:addElement( f13_local1 )
	self:addElement( f13_local2 )
	self:addElement( f13_local4 )
	self:addElement( f13_local5 )
	self:addElement( f13_local3 )
	self:addElement( f13_local6 )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end

LUI.MenuBuilder.registerType( "predatorMissileOverlayDef", predatorMissileOverlayDef )
LockTable( _M )
