local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0, f1_arg1 )
	assert( f1_arg1.value )
	if f1_arg1.value then
		f1_arg0:animateToState( "active", 0 )
		f1_arg0:dispatchEventToChildren( {
			name = "refresh_overlay"
		} )
	else
		f1_arg0:animateToState( "default", 0 )
	end
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = {
		"",
		"@KILLSTREAKS_ASSAULT_DRONE_MACHINE_GUN_BTN",
		"@KILLSTREAKS_ASSAULT_DRONE_LAUNCH_BTN",
		"@KILLSTREAKS_ASSAULT_DRONE_FIRE_SNIPER_BTN",
		"@KILLSTREAKS_ASSAULT_DRONE_ROCKETS_REMAINING_BTN_ALT",
		"@KILLSTREAKS_ASSAULT_DRONE_ROCKETS_RELOADING_BTN_ALT"
	}
	local f2_local1 = Game.GetOmnvar( "ui_assaultdrone_weapon" )
	local f2_local2 = Game.GetOmnvar( "ui_assaultdrone_rockets" )
	if f2_local2 ~= 0 and f2_local1 == 0 then
		if f2_local2 < 4 then
			f2_local1 = 4
		elseif f2_local2 == 4 then
			f2_local1 = 5
		else
			f2_local1 = 0
		end
	end
	local f2_local3 = f2_local0[f2_local1 + 1]
	if f2_local1 == 4 then
		f2_arg0:setTextLocalize( f2_local3, true, f2_local2 )
	else
		f2_arg0:setTextLocalize( f2_local3, true )
	end
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	if Game.GetOmnvar( "ui_assaultdrone_weapon" ) == 3 then
		f3_arg0:setAlpha( 0 )
	else
		f3_arg0:setAlpha( 1 )
	end
end

local f0_local4 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = "@KILLSTREAKS_ASSAULT_DRONE_ROCKETS_REMAINING_BTN"
	local f4_local1 = "@KILLSTREAKS_ASSAULT_DRONE_ROCKETS_RELOADING_BTN"
	local f4_local2 = Game.GetOmnvar( "ui_assaultdrone_weapon" ) == 1
	local f4_local3 = Game.GetOmnvar( "ui_assaultdrone_rockets" )
	local f4_local4 = ""
	if f4_local3 < 4 and f4_local3 ~= 0 and f4_local2 then
		f4_arg0:setTextLocalize( f4_local0, true, f4_local3 )
	elseif f4_local3 == 4 and f4_local2 then
		f4_arg0:setTextLocalize( f4_local1, true )
	else
		f4_arg0:setTextLocalize( f4_local4, true )
	end
	if f4_local3 == 0 then
		f4_arg0:animateToState( "rockets_unavailable", 0 )
	else
		f4_arg0:animateToState( "rockets_available", 0 )
	end
end

local f0_local5 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = {
		"",
		"@HORDE_DRONE_HEAL",
		"@HORDE_DRONE_HEAL_RECHARGE"
	}
	f5_arg0:setTextLocalize( f5_local0[Game.GetOmnvar( "ui_horde_drone_heal" ) + 1], true )
end

local f0_local6 = function ()
	local f6_local0 = "assaultDroneReticle"
	local f6_local1 = RegisterMaterial( "scorestreak_hud_arc_fade" )
	local f6_local2 = RegisterMaterial( "scorestreak_hud_arc_tech" )
	local f6_local3 = 1000 * RES_CONVERT
	local f6_local4 = 1000 * RES_CONVERT
	local f6_local5 = 172 * RES_CONVERT
	local f6_local6 = 600 * RES_CONVERT
	local f6_local7 = 96 * RES_CONVERT
	local f6_local8 = 460 * RES_CONVERT
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f6_local3,
		height = f6_local4
	} )
	self.id = f6_local0 .. "_id"
	local f6_local10 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		width = f6_local7,
		height = f6_local8,
		material = f6_local2
	} )
	f6_local10.id = f6_local0 .. "ArcTechLeft_id"
	local f6_local11 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = 0,
		width = f6_local7,
		height = f6_local8,
		material = f6_local2,
		zRot = 180
	} )
	f6_local11.id = f6_local0 .. "ArcTechRight_id"
	local f6_local12 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 30,
		width = f6_local5,
		height = f6_local6,
		material = f6_local1
	} )
	f6_local12.id = f6_local0 .. "ArcFadeLeft_id"
	local f6_local13 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = -30,
		width = f6_local5,
		height = f6_local6,
		material = f6_local1,
		zRot = 180
	} )
	f6_local13.id = f6_local0 .. "ArcFadeRight_id"
	local f6_local14 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -110,
		right = 55,
		width = 180,
		alpha = 0.5
	} )
	f6_local14.id = f6_local0 .. "OuterLineTopLeft_id"
	local f6_local15 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 95,
		right = 52,
		width = 50,
		alpha = 0.5
	} )
	f6_local15.id = f6_local0 .. "OuterLineBottomLeft_id"
	local f6_local16 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = -110,
		left = -55,
		width = 180,
		alpha = 0.5
	} )
	f6_local16.id = f6_local0 .. "OuterLineTopRight_id"
	local f6_local17 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 95,
		left = -52,
		width = 50,
		alpha = 0.5
	} )
	f6_local17.id = f6_local0 .. "OuterLineBottomRight_id"
	self:addElement( f6_local10 )
	self:addElement( f6_local11 )
	self:addElement( f6_local12 )
	self:addElement( f6_local13 )
	self:addElement( f6_local14 )
	self:addElement( f6_local15 )
	self:addElement( f6_local16 )
	self:addElement( f6_local17 )
	return self
end

local f0_local7 = function ( f7_arg0 )
	if CoD.UsingController() then
		f7_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_DOWN_BTN" ) )
	else
		f7_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_DOWN_BTN_PC" ) )
	end
end

local f0_local8 = function ( f8_arg0 )
	if CoD.UsingController() then
		f8_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_UP_BTN" ) )
	else
		f8_arg0:setText( Engine.Localize( "@KILLSTREAKS_ASSAULT_DRONE_UP_BTN_PC" ) )
	end
end

local f0_local9 = function ( f9_arg0 )
	local f9_local0 = "assaultDroneControls"
	local f9_local1 = f0_local0
	local f9_local2 = -f0_local0
	local f9_local3 = 127
	local f9_local4 = CoD.TextSettings.TitleFontSmall
	local f9_local5 = LUI.GlowState.ButtonPrompt
	local f9_local6 = f9_local4.Height + 10
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = f9_local1,
		bottom = f9_local2,
		left = f9_local3,
		right = -f9_local3,
		alpha = 1,
		hideInKillcam = true
	} )
	self.id = f9_local0 .. "_id"
	local f9_local8 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		right = 0,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = f9_local5
	} )
	f9_local8.id = f9_local0 .. "Exit_id"
	f9_local8:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f9_local8:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	local f9_local9 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f9_local6,
		left = 0,
		right = 0,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = f9_local5,
		alpha = 0
	} )
	f9_local9.id = f9_local0 .. "Down_id"
	f9_local9:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f0_local7( f9_local9 )
	f0_local3( f9_local9 )
	f9_local9:registerOmnvarHandler( "ui_assaultdrone_weapon", f0_local3 )
	f9_local9:registerEventHandler( "button_config_updated", f0_local7 )
	local f9_local10 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f9_local6,
		left = 0,
		right = 0,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Right,
		glow = f9_local5,
		alpha = 0
	} )
	f9_local10.id = f9_local0 .. "Up_id"
	f9_local10:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f0_local8( f9_local10 )
	f0_local3( f9_local10 )
	f9_local10:registerOmnvarHandler( "ui_assaultdrone_weapon", f0_local3 )
	f9_local10:registerEventHandler( "button_config_updated", f0_local8 )
	local f9_local11 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Left,
		glow = f9_local5,
		alpha = 0
	} )
	f9_local11.id = f9_local0 .. "Rockets_id"
	f9_local11:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f9_local11:registerAnimationState( "rockets_available", {
		alpha = 1
	} )
	f9_local11:registerAnimationState( "rockets_unavailable", {
		alpha = 0
	} )
	f0_local4( f9_local11 )
	f9_local11:registerOmnvarHandler( "ui_assaultdrone_rockets", f0_local4 )
	local f9_local12 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Right,
		glow = f9_local5
	} )
	f9_local12.id = f9_local0 .. "Action_id"
	f9_local12:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f0_local2( f9_local12 )
	f9_local12:registerOmnvarHandler( "ui_assaultdrone_weapon", f0_local2 )
	f9_local12:registerOmnvarHandler( "ui_assaultdrone_rockets", f0_local2 )
	local f9_local13 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = f9_local4.Height,
		font = f9_local4.Font,
		alignment = LUI.Alignment.Center,
		glow = LUI.GlowState.Orange
	} )
	f9_local13.id = f9_local0 .. "Horde_id"
	f9_local13:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f0_local5( f9_local13 )
	f9_local13:registerOmnvarHandler( "ui_horde_drone_heal", f0_local5 )
	self:addElement( f9_local8 )
	self:addElement( f9_local9 )
	self:addElement( f9_local10 )
	self:addElement( f9_local11 )
	self:addElement( f9_local12 )
	if f9_arg0 then
		self:addElement( f9_local13 )
	end
	return self
end

local f0_local10 = function ( f10_arg0, f10_arg1 )
	local f10_local0 = math.ceil( Game.GetOmnvar( "ui_assaultdrone_countdown" ) - Game.GetTime() )
	if f10_local0 <= 0 then
		return 
	else
		f10_arg0:dispatchEventToChildren( {
			name = "scorestreak_timer_set_time",
			duration = f10_local0,
			isCountingDown = true
		} )
	end
end

local f0_local11 = function ()
	local f11_local0 = "assaultDroneTimer"
	local f11_local1 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
	f11_local1.id = f11_local0 .. "_id"
	local f11_local2 = -600
	if GameX.IsSplitscreen() then
		f11_local2 = -300
	end
	f11_local1:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		top = f11_local2,
		bottom = 0
	} )
	f11_local1:animateToState( "default", 0 )
	f11_local1:dispatchEventToChildren( {
		name = "scorestreak_timer_set_color",
		color = Colors.s1Hud_red
	} )
	f0_local10( f11_local1 )
	f11_local1:registerOmnvarHandler( "ui_assaultdrone_countdown", f0_local10 )
	return f11_local1
end

local f0_local12 = function ( f12_arg0 )
	assert( f12_arg0, "Not all parameters were set for CreateAssaultCloakMeter" )
	local f12_local0 = "assaultDroneCloakMeter"
	local f12_local1 = "@KILLSTREAKS_ASSAULT_DRONE_CLOAK_BTN"
	local f12_local2 = "@KILLSTREAKS_ASSAULT_DRONE_UNCLOAK_BTN"
	local f12_local3 = "@KILLSTREAKS_ASSAULT_DRONE_CLOAK_RECHARGING_BTN"
	local f12_local4 = function ( f13_arg0, f13_arg1 )
		f13_arg0:dispatchEventToChildren( {
			name = "set_cloak_state",
			value = Game.GetOmnvar( "ui_drone_cloak" ),
			dispatchChildren = true
		} )
	end
	
	local f12_local5 = function ( f14_arg0, f14_arg1 )
		f14_arg0:dispatchEventToChildren( {
			name = "set_meter_time",
			time = Game.GetOmnvar( "ui_drone_cloak_time" ),
			isCountdown = true,
			dispatchChildren = true
		} )
	end
	
	local f12_local6 = function ( f15_arg0, f15_arg1 )
		f15_arg0:dispatchEventToChildren( {
			name = "set_meter_time",
			time = Game.GetOmnvar( "ui_drone_cloak_cooldown" ),
			isCountdown = false,
			dispatchChildren = true
		} )
	end
	
	local f12_local7 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDCloakMeter"
	}, {
		cloakBtnString = f12_local1,
		uncloakBtnString = f12_local2,
		cloakRechargeString = f12_local3
	}, f12_arg0 )
	f12_local7:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = -127,
		top = f0_local0,
		bottom = 0
	} )
	f12_local7:animateToState( "default", 0 )
	f12_local7.id = f12_local0 .. "_id"
	f12_local7.visible = false
	f12_local7:registerAnimationState( "active", {
		alpha = 1
	} )
	f12_local4( f12_local7 )
	f12_local5( f12_local7 )
	f12_local6( f12_local7 )
	f12_local7:registerOmnvarHandler( "ui_drone_cloak", f12_local4 )
	f12_local7:registerOmnvarHandler( "ui_drone_cloak_time", f12_local5 )
	f12_local7:registerOmnvarHandler( "ui_drone_cloak_cooldown", f12_local6 )
	return f12_local7
end

LUI.MenuBuilder.registerType( "assaultDroneOverlayDef", function ()
	local f16_local0 = GameX.GetGameMode() == "horde"
	local f16_local1 = Game.GetOmnvar( "ui_horde_player_class" ) == "drone"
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
	self.id = "assaultDroneOverlayDef_id"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", f0_local1 )
	local f16_local3 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDVignette"
	}, {}, self )
	f16_local3.id = "assaultDroneVignette_id"
	local f16_local4 = f0_local6()
	local f16_local5 = f0_local9( f16_local0 )
	local f16_local6 = f0_local11()
	local f16_local7 = f0_local12( self )
	self:addElement( f16_local3 )
	self:addElement( f16_local4 )
	self:addElement( f16_local5 )
	self:addElement( f16_local7 )
	if not f16_local0 and not f16_local1 then
		self:addElement( f16_local6 )
	end
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end )
LockTable( _M )
