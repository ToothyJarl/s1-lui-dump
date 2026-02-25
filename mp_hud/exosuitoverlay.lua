local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0, f1_arg1 )
	local f1_local0 = 200 * f1_arg1.value
	local f1_local1 = 0
	local f1_local2 = f1_arg1.value
	if f1_local2 < 0 then
		f1_local2 = 0
	end
	f1_arg0:registerAnimationState( "hot", {
		red = 1 - f1_arg1.value,
		green = f1_local2,
		blue = f1_local1,
		alpha = 0.8,
		rightAnchor = false,
		leftAnchor = false,
		width = f1_local0
	} )
	f1_arg0:animateToState( "hot", 50, false, false, true )
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg1.newValue / 1000
	local f2_local1 = 200 * f2_local0
	local f2_local2 = 1 - f2_local0
	local f2_local3 = 0.7 - f2_local0
	if f2_local3 < 0 then
		f2_local3 = 0
	end
	f2_arg0:registerAnimationState( "hot", {
		red = f2_local0,
		green = f2_local3,
		blue = f2_local2,
		alpha = 0.8,
		rightAnchor = false,
		width = f2_local1,
		leftAnchor = false,
		left = -100
	} )
	f2_arg0:animateToState( "hot", 50, false, false, true )
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	if f3_arg1.newValue == 1 then
		f3_arg0:animateToState( "on", 50, false, false, true )
	else
		f3_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local4 = function ( f4_arg0, f4_arg1 )
	if f4_arg1.newValue == 2 then
		f4_arg0:animateToState( "on", 50, false, false, true )
	else
		f4_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local5 = function ( f5_arg0, f5_arg1 )
	if f5_arg1.newValue == 2 then
		f5_arg0:animateToState( "on", 50, false, false, true )
	else
		f5_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local6 = function ( f6_arg0, f6_arg1 )
	if f6_arg1.value == 100 then
		f6_arg0:animateToState( "on", 50, false, false, true )
	else
		f6_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local7 = function ( f7_arg0, f7_arg1 )
	if f7_arg1.value < 100 then
		f7_arg0:animateToState( "on", 50, false, false, true )
	else
		f7_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local8 = function ( f8_arg0, f8_arg1 )
	if f8_arg1.value == 0 or f8_arg1.value == 1 then
		f8_arg0:animateToState( "on", 50, false, false, true )
	else
		f8_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local9 = function ( f9_arg0, f9_arg1 )
	if f9_arg1.value > 0 and f9_arg1.value < 1 then
		f9_arg0:animateToState( "on", 50, false, false, true )
	else
		f9_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local10 = function ( f10_arg0, f10_arg1 )
	DebugPrint( "UpdateMissileTextVisibility( " .. f10_arg1.value .. " ) called. - " .. f10_arg1.value / 2 .. " - " .. f10_arg1.value / 2 % 2 )
	if f10_arg1.value % 2 == 1 then
		f10_arg0:animateToState( "on", 50, false, false, true )
	else
		f10_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local11 = function ( f11_arg0, f11_arg1 )
	if math.floor( f11_arg1.value / 2 ) % 2 == 1 then
		f11_arg0:animateToState( "on", 50, false, false, true )
	else
		f11_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local12 = function ( f12_arg0, f12_arg1 )
	if math.floor( f12_arg1.value / 4 ) % 2 == 1 then
		f12_arg0:animateToState( "on", 50, false, false, true )
	else
		f12_arg0:animateToState( "off", 50, false, false, true )
	end
end

local f0_local13 = function ( f13_arg0, f13_arg1 )
	DebugPrint( "UpdateExoSuitOverlay() called. - event.value is " .. tostring( f13_arg1.value ) )
	if f13_arg1.value == true and f13_arg0.current_state ~= "active" then
		DebugPrint( "\tMaking it active." )
		f13_arg0:animateToState( "active", 0 )
		f13_arg0.current_state = "active"
	elseif f13_arg1.value == false and f13_arg0.current_state ~= "default" then
		DebugPrint( "\tMaking it default." )
		f13_arg0:animateToState( "default", 0 )
		f13_arg0.current_state = "default"
	end
end

local f0_local14 = function ( f14_arg0 )
	assert( f14_arg0 )
	local f14_local0 = false
	if Engine.IsZombiesMode() == true and Engine.GetDvarString( "ui_mapname" ) == "mp_zombie_h2o" and true == Game.GetOmnvar( "ui_zm_hard_mode" ) then
		f14_local0 = true
	end
	local f14_local1 = GameX.IsSplitscreen() and 100 or 180
	local f14_local2 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
	f14_local2.id = f14_arg0
	f14_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		top = f14_local1,
		bottom = 0
	} )
	f14_local2:animateToState( "default", 0 )
	local f14_local3 = f14_local2:getChildById( "timerBarContainer" )
	local f14_local4 = f14_local3:getChildById( "timerBarScale" )
	local f14_local5 = f14_local4:getChildById( "timerBar" )
	if f14_local0 == true then
		f14_local5:registerAnimationState( "new_bar_color", {
			red = 1,
			green = 1,
			blue = 1
		} )
	else
		f14_local5:registerAnimationState( "new_bar_color", {
			red = 0,
			green = 1,
			blue = 0
		} )
	end
	f14_local5:animateToState( "new_bar_color", 0 )
	f14_local4:registerOmnvarHandler( "ui_exo_suit_health", function ( f15_arg0, f15_arg1 )
		local f15_local0 = f15_arg0:getChildById( "timerBar" )
		local f15_local1 = 200 * f15_arg1.value
		local f15_local2 = f15_arg1.value
		local f15_local3 = 1 - f15_arg1.value
		local f15_local4 = f15_arg1.value
		f15_arg0:registerAnimationState( "new_bar_scale", {
			width = f15_local1
		} )
		f15_arg0:animateToState( "new_bar_scale", 0 )
		if f14_local0 == true then
			f15_local0:registerAnimationState( "new_bar_state", {
				red = 1,
				green = f15_local4,
				blue = f15_local4
			} )
		else
			f15_local0:registerAnimationState( "new_bar_state", {
				red = f15_local3,
				green = f15_local4
			} )
		end
		f15_local0:animateToState( "new_bar_state", 0 )
	end )
	return f14_local2
end

LUI.MenuBuilder.registerType( "exoSuitOverlayDef", function ()
	local self = LUI.UIElement.new()
	self.id = "exoSuitOverlayContainerId"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = 0,
		right = 0,
		alpha = 0
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerOmnvarHandler( "ui_exo_suit_enabled", f0_local13 )
	self:registerEventHandler( "init_overlay", f0_local13 )
	self:addElement( f0_local14( "sentryTurretHorizontalTimer" ) )
	local f16_local1 = LUI.UIText.new()
	f16_local1.id = "exoSuitHeatWarningId"
	f16_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		left = -500,
		right = 500,
		top = 110,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0
	} )
	f16_local1:registerAnimationState( "on", {
		alpha = 1
	} )
	f16_local1:registerAnimationState( "off", {
		alpha = 0
	} )
	f16_local1:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_OVERHEAT_WARNING" ) )
	f16_local1:setupUIIntWatch( "HeatState" )
	f16_local1:registerEventHandler( "int_watch_alert", f0_local3 )
	f16_local1:animateToState( "default", 0 )
	self:addElement( f16_local1 )
	local f16_local2 = LUI.UIText.new()
	f16_local2.id = "exoSuitHeatErrorId"
	f16_local2:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		left = -500,
		right = 500,
		top = 110,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0
	} )
	f16_local2:registerAnimationState( "on", {
		alpha = 1
	} )
	f16_local2:registerAnimationState( "off", {
		alpha = 0
	} )
	f16_local2:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_OVERHEAT_ERROR" ) )
	f16_local2:setupUIIntWatch( "HeatState" )
	f16_local2:registerEventHandler( "int_watch_alert", f0_local4 )
	f16_local2:animateToState( "default", 0 )
	self:addElement( f16_local2 )
	local f16_local3 = 224 * RES_CONVERT
	local f16_local4 = 64 * RES_CONVERT
	local f16_local5 = "scorestreak_hud_dotted_background"
	if Engine.IsZombiesMode() then
		f16_local5 = f16_local5 .. "_zm"
	end
	local f16_local6 = RegisterMaterial( f16_local5 )
	local f16_local7 = LUI.UIImage.new()
	f16_local7.id = "exoSuitHeatBGId"
	f16_local7:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		left = -f16_local3 / 2,
		top = 95,
		width = f16_local3,
		height = f16_local4,
		material = f16_local6,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0
	} )
	f16_local7:registerAnimationState( "on", {
		alpha = 1
	} )
	f16_local7:registerAnimationState( "off", {
		alpha = 0
	} )
	f16_local7:setupUIIntWatch( "HeatState" )
	f16_local7:registerEventHandler( "int_watch_alert", f0_local5 )
	f16_local7:animateToState( "default", 0 )
	self:addElement( f16_local7 )
	local f16_local8 = Engine.IsZombiesMode()
	local f16_local9 = 100
	local f16_local10 = f0_local0
	if f16_local8 == true then
		f16_local9 = 200
		f16_local10 = 200
	end
	local f16_local11 = LUI.UIText.new()
	f16_local11.id = "exoSuitHomingMissileTextId"
	f16_local11:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		left = f16_local9,
		right = 600,
		bottom = -f16_local10,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local11:registerAnimationState( "on", {
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local11:registerAnimationState( "off", {
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local11:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_MISSILE" ) )
	f16_local11:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f16_local11:registerOmnvarHandler( "ui_playermech_swarmrecharge", f0_local6 )
	f16_local11:registerOmnvarHandler( "ui_exo_suit_modules_on", f0_local10 )
	f16_local11:animateToState( "default", 0 )
	f0_local10( f16_local11, {
		value = Game.GetOmnvar( "ui_exo_suit_modules_on" )
	} )
	self:addElement( f16_local11 )
	local f16_local12 = LUI.UIText.new()
	f16_local12.id = "exoSuitHomingMissileReloadTextId"
	f16_local12:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		left = f16_local9,
		right = 600,
		bottom = -f16_local10,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local12:registerAnimationState( "on", {
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local12:registerAnimationState( "off", {
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local12:setText( Engine.Localize( "@MP_RELOAD_ORBITALSUPPORT" ) )
	f16_local12:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f16_local12:registerOmnvarHandler( "ui_playermech_swarmrecharge", f0_local7 )
	f16_local12:animateToState( "default", 0 )
	self:addElement( f16_local12 )
	local f16_local13 = -100
	local f16_local14 = f0_local0
	if f16_local8 == true then
		f16_local13 = -200
		f16_local14 = 200
	end
	local f16_local15 = LUI.UIText.new()
	f16_local15.id = "exoSuitRocketTextId"
	f16_local15:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = true,
		rightAnchor = true,
		left = -600,
		right = f16_local13,
		bottom = -f16_local14,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local15:registerAnimationState( "on", {
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local15:registerAnimationState( "off", {
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local15:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_ROCKET" ) )
	f16_local15:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f16_local15:registerOmnvarHandler( "ui_playermech_rocketrecharge", f0_local6 )
	f16_local15:registerOmnvarHandler( "ui_exo_suit_modules_on", f0_local11 )
	f16_local15:animateToState( "default", 0 )
	f0_local11( f16_local15, {
		value = Game.GetOmnvar( "ui_exo_suit_modules_on" )
	} )
	self:addElement( f16_local15 )
	local f16_local16 = LUI.UIText.new()
	f16_local16.id = "exoSuitRocketReloadTextId"
	f16_local16:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = true,
		rightAnchor = true,
		left = -600,
		right = f16_local13,
		bottom = -f16_local14,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local16:registerAnimationState( "on", {
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local16:registerAnimationState( "off", {
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local16:setText( Engine.Localize( "@MP_RELOAD_ORBITALSUPPORT" ) )
	f16_local16:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f16_local16:registerOmnvarHandler( "ui_playermech_rocketrecharge", f0_local7 )
	f16_local16:animateToState( "default", 0 )
	self:addElement( f16_local16 )
	local f16_local17 = LUI.UIText.new()
	f16_local17.id = "exoSuitPingTextId"
	f16_local17:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = true,
		rightAnchor = false,
		left = -500,
		right = 500,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local17:registerAnimationState( "on", {
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local17:registerAnimationState( "off", {
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local17:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_PING" ) )
	f16_local17:registerOmnvarHandler( "ui_exo_suit_recon_cd", f0_local8 )
	f16_local17:registerOmnvarHandler( "ui_exo_suit_modules_on", f0_local12 )
	f16_local17:animateToState( "default", 0 )
	f0_local12( f16_local17, {
		value = Game.GetOmnvar( "ui_exo_suit_modules_on" )
	} )
	self:addElement( f16_local17 )
	local f16_local18 = LUI.UIText.new()
	f16_local18.id = "exoSuitPingCooldownTextId"
	f16_local18:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = true,
		rightAnchor = false,
		left = -500,
		right = 500,
		bottom = -f0_local0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Center,
		glow = Scorestreaks.GlowColor.ButtonPrompt,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local18:registerAnimationState( "on", {
		alpha = 1,
		hideInKillcam = true
	} )
	f16_local18:registerAnimationState( "off", {
		alpha = 0,
		hideInKillcam = true
	} )
	f16_local18:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_PING_COOLDOWN" ) )
	f16_local18:registerOmnvarHandler( "ui_exo_suit_recon_cd", f0_local9 )
	f16_local18:animateToState( "default", 0 )
	self:addElement( f16_local18 )
	if not MLG.IsMLGSpectator() then
		local f16_local19 = -100
		if f16_local8 == true then
			f16_local19 = -150
		end
		local f16_local20 = LUI.UIText.new()
		f16_local20.id = "exoSuitSelfDestructTextId"
		f16_local20:registerAnimationState( "default", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = true,
			rightAnchor = false,
			left = -500,
			right = 500,
			bottom = f16_local19,
			height = CoD.TextSettings.TitleFontSmall.Height,
			font = CoD.TextSettings.TitleFontSmall.Font,
			alignment = LUI.Alignment.Center,
			glow = Scorestreaks.GlowColor.ButtonPrompt,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 1,
			hideInKillcam = true
		} )
		f16_local20:registerAnimationState( "on", {
			alpha = 1,
			hideInKillcam = true
		} )
		f16_local20:registerAnimationState( "off", {
			alpha = 0,
			hideInKillcam = true
		} )
		if Engine.IsZombiesMode() then
			f16_local20:setText( Engine.Localize( "@ZOMBIE_H2O_EXOSUIT_SELFDESTRUCT" ) )
		else
			f16_local20:setText( Engine.Localize( "@LUA_MP_COMMON_EXOSUIT_SELFDESTRUCT" ) )
		end
		f16_local20:animateToState( "default", 0 )
		self:addElement( f16_local20 )
	end
	return self
end )
LockTable( _M )
