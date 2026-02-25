local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0, f1_arg1 )
	assert( f1_arg1.value )
	if f1_arg1.value then
		f1_arg0:animateToState( "active", 0 )
	else
		f1_arg0:animateToState( "default", 0 )
	end
end

f0_local2 = function ()
	local f2_local0 = "reconDroneReticle"
	local f2_local1 = RegisterMaterial( "scorestreak_hud_arc_fade" )
	local f2_local2 = RegisterMaterial( "scorestreak_hud_arc_tech" )
	local f2_local3 = 1000 * RES_CONVERT
	local f2_local4 = 1000 * RES_CONVERT
	local f2_local5 = 172 * RES_CONVERT
	local f2_local6 = 600 * RES_CONVERT
	local f2_local7 = 96 * RES_CONVERT
	local f2_local8 = 460 * RES_CONVERT
	local f2_local9 = 24 * RES_CONVERT
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f2_local3,
		height = f2_local4
	} )
	self.id = f2_local0 .. "_id"
	local f2_local11 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		width = f2_local7,
		height = f2_local8,
		material = f2_local2
	} )
	f2_local11.id = f2_local0 .. "ArcTechLeft_id"
	local f2_local12 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = 0,
		width = f2_local7,
		height = f2_local8,
		material = f2_local2,
		zRot = 180
	} )
	f2_local12.id = f2_local0 .. "ArcTechRight_id"
	local f2_local13 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 30,
		width = f2_local5,
		height = f2_local6,
		material = f2_local1
	} )
	f2_local13.id = f2_local0 .. "ArcFadeLeft_id"
	local f2_local14 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = -30,
		width = f2_local5,
		height = f2_local6,
		material = f2_local1,
		zRot = 180
	} )
	f2_local14.id = f2_local0 .. "ArcFadeRight_id"
	local f2_local15 = CreateScorestreakDottedLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		right = 0,
		width = 140,
		height = f2_local9
	}, true, 5, true, false, true )
	f2_local15.id = f2_local0 .. "OuterLineTopLeft_id"
	local f2_local16 = CreateScorestreakDottedLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		left = 0,
		width = 140,
		height = f2_local9
	}, true, 5 )
	f2_local16.id = f2_local0 .. "OuterLineTopRight_id"
	local f2_local17 = CreateScorestreakDottedLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 100,
		right = 20,
		width = 66,
		height = f2_local9
	}, true, 5, true, false, true )
	f2_local17.id = f2_local0 .. "OuterLineBottomLeft_id"
	local f2_local18 = CreateScorestreakDottedLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 100,
		left = -20,
		width = 66,
		height = f2_local9
	}, true, 5 )
	f2_local18.id = f2_local0 .. "OuterLineBottomRight_id"
	self:addElement( f2_local11 )
	self:addElement( f2_local12 )
	self:addElement( f2_local13 )
	self:addElement( f2_local14 )
	self:addElement( f2_local15 )
	self:addElement( f2_local16 )
	self:addElement( f2_local17 )
	self:addElement( f2_local18 )
	return self
end

local f0_local3 = function ( f3_arg0 )
	if CoD.UsingController() then
		f3_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_DOWN_BTN" ) )
	else
		f3_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_DOWN_BTN_PC" ) )
	end
end

local f0_local4 = function ( f4_arg0 )
	if CoD.UsingController() then
		f4_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_UP_BTN" ) )
	else
		f4_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_UP_BTN_PC" ) )
	end
end

local f0_local5 = function ()
	local f5_local0 = "reconDroneControls"
	local f5_local1 = f0_local0
	local f5_local2 = -f0_local0
	local f5_local3 = 127
	local f5_local4 = CoD.TextSettings.TitleFontSmall
	local f5_local5 = LUI.GlowState.ButtonPrompt
	local f5_local6 = f5_local4.Height + 10
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = f5_local1,
		bottom = f5_local2,
		left = f5_local3,
		right = -f5_local3,
		alpha = 1,
		hideInKillcam = true
	} )
	self.id = f5_local0 .. "_id"
	local f5_local8 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		right = 0,
		height = f5_local4.Height,
		font = f5_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = f5_local5
	} )
	f5_local8.id = f5_local0 .. "Exit_id"
	f5_local8:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f5_local8:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	local f5_local9 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f5_local6,
		left = 0,
		right = 0,
		height = f5_local4.Height,
		font = f5_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = f5_local5
	} )
	f5_local9.id = f5_local0 .. "Descend_id"
	f5_local9:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f0_local3( f5_local9 )
	f5_local9:registerEventHandler( "button_config_updated", f0_local3 )
	local f5_local10 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f5_local6,
		left = 0,
		right = 0,
		height = f5_local4.Height,
		font = f5_local4.Font,
		alignment = LUI.Alignment.Right,
		glow = f5_local5
	} )
	f5_local10.id = f5_local0 .. "Ascend_id"
	f5_local10:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f0_local4( f5_local10 )
	f5_local10:registerEventHandler( "button_config_updated", f0_local4 )
	local f5_local11 = function ( f6_arg0, f6_arg1 )
		local f6_local0 = Game.GetOmnvar( "ui_recondrone_emp" )
		local f6_local1 = {
			"",
			"@MP_RECONDRONE_FIREEMP_ACTIVE",
			"@MP_RECONDRONE_FIREEMP_INACTIVE"
		}
		f6_arg0:setTextLocalize( f6_local1[f6_local0 + 1], true )
	end
	
	local f5_local12 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = f5_local4.Height,
		font = f5_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = f5_local5
	} )
	f5_local12.id = f5_local0 .. "Emp_id"
	f5_local12:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f5_local12:registerOmnvarHandler( "ui_recondrone_emp", f5_local11 )
	local f5_local13 = function ( f7_arg0, f7_arg1 )
		local f7_local0 = Game.GetOmnvar( "ui_recondrone_paint" )
		local f7_local1 = {
			"",
			"@MP_RECONDRONE_FIREPAINT_ACTIVE",
			"@MP_RECONDRONE_FIREPAINT_INACTIVE"
		}
		f7_arg0:setTextLocalize( f7_local1[f7_local0 + 1], true )
	end
	
	local f5_local14 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = f5_local4.Height,
		font = f5_local4.Font,
		alignment = LUI.Alignment.Right,
		glow = f5_local5
	} )
	f5_local14.id = f5_local0 .. "Threat_id"
	f5_local14:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f5_local14:registerOmnvarHandler( "ui_recondrone_paint", f5_local13 )
	self:addElement( f5_local8 )
	self:addElement( f5_local10 )
	self:addElement( f5_local9 )
	self:addElement( f5_local12 )
	self:addElement( f5_local14 )
	f5_local11( f5_local12 )
	f5_local13( f5_local14 )
	return self
end

local f0_local6 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = math.ceil( Game.GetOmnvar( "ui_recondrone_countdown" ) - Game.GetTime() )
	if f8_local0 <= 0 then
		return 
	else
		f8_arg0:dispatchEventToChildren( {
			name = "scorestreak_timer_set_time",
			duration = f8_local0,
			isCountingDown = true
		} )
	end
end

local f0_local7 = function ()
	local f9_local0 = "reconDroneTimer"
	local f9_local1 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
	f9_local1.id = f9_local0 .. "_id"
	local f9_local2 = -600
	if GameX.IsSplitscreen() then
		f9_local2 = -300
	end
	f9_local1:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		top = f9_local2,
		bottom = 0
	} )
	f9_local1:animateToState( "default", 0 )
	f9_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_color",
		color = Colors.s1Hud_red
	} )
	f0_local6( f9_local1 )
	f9_local1:registerOmnvarHandler( "ui_recondrone_countdown", f0_local6 )
	return f9_local1
end

local f0_local8 = function ( f10_arg0 )
	assert( f10_arg0, "Not all parameters were set for CreateAssaultCloakMeter" )
	local f10_local0 = "reconDroneCloakMeter"
	local f10_local1 = "@KILLSTREAKS_ASSAULT_DRONE_CLOAK_BTN"
	local f10_local2 = "@KILLSTREAKS_ASSAULT_DRONE_UNCLOAK_BTN"
	local f10_local3 = "@KILLSTREAKS_ASSAULT_DRONE_CLOAK_RECHARGING_BTN"
	local f10_local4 = function ( f11_arg0, f11_arg1 )
		f11_arg0:dispatchEventToChildren( {
			name = "set_cloak_state",
			value = Game.GetOmnvar( "ui_drone_cloak" ),
			dispatchChildren = true
		} )
	end
	
	local f10_local5 = function ( f12_arg0, f12_arg1 )
		f12_arg0:dispatchEventToChildren( {
			name = "set_meter_time",
			time = Game.GetOmnvar( "ui_drone_cloak_time" ),
			isCountdown = true,
			dispatchChildren = true
		} )
	end
	
	local f10_local6 = function ( f13_arg0, f13_arg1 )
		f13_arg0:dispatchEventToChildren( {
			name = "set_meter_time",
			time = Game.GetOmnvar( "ui_drone_cloak_cooldown" ),
			isCountdown = false,
			dispatchChildren = true
		} )
	end
	
	local f10_local7 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDCloakMeter"
	}, {
		cloakBtnString = f10_local1,
		uncloakBtnString = f10_local2,
		cloakRechargeString = f10_local3
	}, f10_arg0 )
	f10_local7:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = -127,
		top = f0_local0,
		bottom = 0
	} )
	f10_local7:animateToState( "default", 0 )
	f10_local7.id = f10_local0 .. "_id"
	f10_local7:registerAnimationState( "active", {
		alpha = 1
	} )
	f10_local4( f10_local7 )
	f10_local5( f10_local7 )
	f10_local6( f10_local7 )
	f10_local7:registerOmnvarHandler( "ui_drone_cloak", f10_local4 )
	f10_local7:registerOmnvarHandler( "ui_drone_cloak_time", f10_local5 )
	f10_local7:registerOmnvarHandler( "ui_drone_cloak_cooldown", f10_local6 )
	return f10_local7
end

LUI.MenuBuilder.registerType( "reconDroneOverlayDef", function ( menu, controller )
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
	self.id = "reconDroneOverlayDef_id"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", f0_local1 )
	local f14_local1 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDVignette"
	}, {}, self )
	f14_local1.id = "reconDroneVignette_id"
	local f14_local2 = f0_local2()
	local f14_local3 = f0_local5()
	local f14_local4 = f0_local7()
	local f14_local5 = f0_local8( self )
	self:addElement( f14_local1 )
	self:addElement( f14_local2 )
	self:addElement( f14_local3 )
	self:addElement( f14_local4 )
	self:addElement( f14_local5 )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end )
LockTable( _M )
