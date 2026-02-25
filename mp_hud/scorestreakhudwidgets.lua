local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 132
f0_local1 = -1 * f0_local0
f0_local2 = 40 * RES_CONVERT
local f0_local3 = 2072 * RES_CONVERT
local f0_local4 = 60 * RES_CONVERT
local f0_local5 = 256 * RES_CONVERT
local f0_local6 = function ( f1_arg0, f1_arg1 )
	local f1_local0 = f1_arg1.playerADS or 0
	local f1_local1 = 1 / GetPercentageNoZoom()
	local f1_local2 = Game.PlayerViewPitch()
	if f1_local2 > 180 then
		f1_local2 = -1 * (360 - f1_local2)
	end
	f1_arg0:registerAnimationState( "shiftPitch", {
		topAnchor = false,
		bottomAnchor = false,
		bottom = 0.5 * f0_local3 + f1_local2 * -1 * f0_local3 / (f0_local0 - f0_local1),
		height = f0_local3
	} )
	f1_arg0:animateToState( "shiftPitch", 1 )
end

local f0_local7 = function ()
	return {
		type = "UIStencil",
		id = "ScorestreakHUDPitchIndicatorStencil",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0,
				alpha = 1,
				hideInKillcam = true
			}
		},
		children = {
			{
				type = "UIImage",
				id = "ScorestreakHUDPitchIndicator",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f0_local2,
						width = f0_local2,
						bottom = 0.5 * f0_local3,
						height = f0_local3,
						material = RegisterMaterial( "scorestreak_hud_pitch_numbers" ),
						alpha = 1
					}
				},
				handlers = {
					set_pitch = f0_local6
				}
			}
		}
	}
end

local f0_local8 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = GetPercentageNoZoom()
	if f3_arg0 then
		f3_local0 = 1
	end
	local f3_local1 = -0.5 * f0_local5 * f3_local0 * f3_arg1
	return {
		topAnchor = false,
		bottomAnchor = false,
		top = f3_local1,
		bottom = -1 * f3_local1
	}
end

local f0_local9 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg1.zoomTime
	local f4_local1 = f4_arg1.playerIsZoomingIn
	if not f4_arg0.properties.hasADSZoom or (f4_arg0.countDownEndTime or 0) == 0 or (f4_arg0.countDownStartTime or 0) == 0 then
		return 
	end
	local f4_local2 = f4_arg0.countDownEndTime - Game.GetTime() + f4_local0
	local f4_local3 = f4_arg0.countDownEndTime - Game.GetTime()
	if f4_local3 < 0 then
		f4_local3 = 0
	end
	if f4_local2 < 0 then
		f4_local2 = 0
	end
	f4_arg0:registerAnimationState( "sizeChange", f0_local8( f4_local1, f4_local3 / f4_arg0.countDownDuration ) )
	f4_arg0:animateToState( "sizeChange", f4_local0 )
end

local f0_local10 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg1.isZoomed
	if not f5_arg0.properties.hasADSZoom or (f5_arg0.countDownEndTime or 0) == 0 or (f5_arg0.countDownStartTime or 0) == 0 then
		return 
	end
	local f5_local1 = f5_arg0.countDownEndTime - Game.GetTime()
	if f5_local1 < 0 then
		f5_local1 = 0
	end
	f5_arg0:registerAnimationState( "sizeChange", f0_local8( f5_local0, 0 ) )
	f5_arg0:animateToState( "sizeChange", f5_local1 )
end

local f0_local11 = function ( f6_arg0, f6_arg1 )
	f6_arg0.countDownEndTime = Game.GetOmnvar( "ui_warbird_countdown" )
	f6_arg0.countDownStartTime = Game.GetTime()
	f6_arg0.countDownDuration = f6_arg0.countDownEndTime - f6_arg0.countDownStartTime
	if f6_arg0.countDownDuration <= 0 then
		f6_arg0.countDownDuration = nil
		f6_arg0.countDownEndTime = nil
		f6_arg0.countDownStartTime = nil
		return 
	else
		f6_arg0:registerAnimationState( "sizeChange", f0_local8( false, 0 ) )
		f6_arg0:animateToState( "sizeChange", f6_arg0.countDownDuration )
	end
end

local f0_local12 = function ( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg1.playerIsZoomingIn or false
	local f7_local1 = f7_arg1.zoomTime or 0
	if f7_local0 then
		f7_arg0:animateToState( "zoomed", f7_local1 )
	else
		f7_arg0:animateToState( "default", f7_local1 )
	end
end

local f0_local13 = function ( f8_arg0, f8_arg1, f8_arg2 )
	local f8_local0 = RegisterMaterial( "scorestreak_hud_timer" )
	local f8_local1
	if f8_arg2 == true then
		f8_local1 = GetPercentageNoZoom()
		if not f8_local1 then
		
		else
			local f8_local2 = {
				leftAnchor = false,
				rightAnchor = false,
				topAnchor = false,
				bottomAnchor = false,
				width = f0_local4,
				top = -0.5 * f0_local5,
				height = f0_local5,
				scale = f8_local1 - 1
			}
			if f8_arg1 == true then
				f8_local2.right = f8_arg0 * f8_local1 + 0.5 * f0_local4 * (1 - f8_local1)
			else
				f8_local2.left = f8_arg0 * f8_local1 - 0.5 * f0_local4 * (1 - f8_local1)
			end
			local f8_local3 = {
				leftAnchor = false,
				rightAnchor = false,
				width = f0_local4,
				scale = 0
			}
			if f8_arg1 == true then
				f8_local3.right = f8_arg0
			else
				f8_local3.left = f8_arg0
			end
			local self = LUI.UIElement.new( f8_local2 )
			self.id = "ScorestreakHUDTimerFullImageZoomId"
			self:registerAnimationState( "zoomed", f8_local3 )
			self:registerEventHandler( "ads_zoom", f0_local12 )
			local f8_local5 = LUI.UIElement.new( {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			} )
			f8_local5:setUseStencil( true )
			f8_local5.id = "ScorestreakHUDTimerFullId"
			f8_local5.properties = {
				hasADSZoom = f8_arg2
			}
			f8_local5:registerEventHandler( "timer_animate", f0_local10 )
			f8_local5:registerEventHandler( "ads_zoom", f0_local9 )
			f8_local5:registerEventHandler( "reset_countdown", f0_local11 )
			f8_local5:registerOmnvarHandler( "ui_warbird_countdown", f0_local11 )
			self:addElement( f8_local5 )
			local f8_local6 = {
				leftAnchor = false,
				rightAnchor = false,
				topAnchor = false,
				bottomAnchor = false,
				top = -0.5 * f0_local5,
				height = f0_local5,
				alpha = 1,
				material = f8_local0,
				color = Colors.s1Hud_red
			}
			if f8_arg1 == true then
				f8_local6.left = 0.5 * f0_local4
				f8_local6.right = -0.5 * f0_local4
			else
				f8_local6.left = -0.5 * f0_local4
				f8_local6.right = 0.5 * f0_local4
			end
			local f8_local7 = LUI.UIImage.new( f8_local6 )
			f8_local7.id = "ScorestreakHUDTimerFullImageId"
			f8_local7:registerAnimationState( "init", {
				alpha = 1
			} )
			f8_local7:registerEventHandler( "animate_bootup", function ( element, event )
				local f9_local0 = event.time
				local f9_local1 = MBh.AnimateSequence( {
					{
						"init",
						0
					},
					{
						"init",
						0.33 * f9_local0
					},
					{
						"default",
						0.33 * f9_local0
					}
				} )
				f9_local1( element )
			end )
			f8_local7:registerEventHandler( "scorestreak_timer_color", function ( element, event )
				if event.color then
					element:registerAnimationState( "new_color", {
						color = event.color
					} )
					element:animateToState( "new_color", 0 )
				end
			end )
			f8_local5:addElement( f8_local7 )
			return self
		end
	end
	f8_local1 = 1
end

local f0_local14 = function ( menu, controller )
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		hideInKillcam = true
	} )
	self.id = "ScorestreakHUDTimerId"
	local f11_local1 = controller.xOffset or 100
	local f11_local2 = f0_local13( -f11_local1, true, controller.hasADSZoom )
	f11_local2.id = "ScorestreakHUDTimerFullLeftId"
	self:addElement( f11_local2 )
	local f11_local3 = f0_local13( f11_local1, false, controller.hasADSZoom )
	f11_local3.id = "ScorestreakHUDTimerFullRightId"
	self:addElement( f11_local3 )
	return self
end

local f0_local15 = function ( f12_arg0, f12_arg1 )
	local f12_local0 = "scorestreak_hud_timer_bar"
	local f12_local1 = "scorestreak_hud_timer_bracket"
	if Engine.IsZombiesMode() then
		f12_local0 = f12_local0 .. "_zm"
		f12_local1 = f12_local1 .. "_zm"
	end
	local f12_local2 = RegisterMaterial( f12_local0 )
	local f12_local3 = RegisterMaterial( f12_local1 )
	local f12_local4 = 240 * RES_CONVERT
	local f12_local5 = 24 * RES_CONVERT
	local f12_local6 = 316 * RES_CONVERT
	local f12_local7 = 24 * RES_CONVERT
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		hideInKillcam = true
	} )
	self.id = "ScorestreakHUDHorizontalTimer"
	local f12_local9 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f12_local6,
		width = f12_local6,
		top = -0.5 * f12_local7,
		height = f12_local7
	} )
	f12_local9.id = "timerBarContainer"
	self:addElement( f12_local9 )
	local f12_local10 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f12_local6,
		width = f12_local6,
		top = -0.5 * f12_local7,
		height = f12_local7
	} )
	f12_local10.id = "timerBarScale"
	f12_local10:registerAnimationState( "empty", {
		leftAnchor = false,
		rightAnchor = false,
		left = 0,
		right = 0
	} )
	f12_local10:registerEventHandler( "scorestreak_timer_set_time", function ( element, event )
		local f13_local0 = event.duration or 0
		if f13_local0 < 0 then
			f13_local0 = 0
		end
		element:animateToState( event.isCountingDown and "empty" or "default", f13_local0 )
	end )
	f12_local10:registerEventHandler( "scorestreak_timer_set_percent", function ( element, event )
		local f14_local0 = event.percent or 1
		if f14_local0 < 0 then
			f14_local0 = 0
		elseif f14_local0 > 1 then
			f14_local0 = 1
		end
		local f14_local1 = event.duration or 0
		element:registerAnimationState( "customFill", {
			leftAnchor = false,
			rightAnchor = false,
			left = -0.5 * f14_local0 * f12_local6,
			right = 0.5 * f14_local0 * f12_local6
		} )
		element:animateToState( "customFill", f14_local1 )
	end )
	f12_local9:addElement( f12_local10 )
	local f12_local11 = LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		material = f12_local2,
		color = Colors.s1Hud_red
	} )
	f12_local11.id = "timerBar"
	f12_local11:registerEventHandler( "scorestreak_timer_set_color", function ( element, event )
		if event.color then
			element:registerAnimationState( "new_color", {
				color = event.color
			} )
			element:animateToState( "new_color", 0 )
		end
	end )
	f12_local10:addElement( f12_local11 )
	local f12_local12 = 0
	local f12_local13 = LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -f12_local12,
		width = f12_local4,
		top = -0.5 * f12_local5,
		height = f12_local5,
		material = f12_local3
	} )
	f12_local13.id = "timerBracketLeft"
	f12_local9:addElement( f12_local13 )
	local f12_local14 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = f12_local12 + f12_local4,
		right = f12_local12,
		top = -0.5 * f12_local5,
		height = f12_local5,
		material = f12_local3
	} )
	f12_local14.id = "timerBracketRight"
	f12_local9:addElement( f12_local14 )
	return self
end

local f0_local16 = function ( f16_arg0, f16_arg1 )
	local f16_local0 = RegisterMaterial( "scorestreak_hud_compass" )
	local f16_local1 = RegisterMaterial( "scorestreak_hud_arrow_sm" )
	local f16_local2 = f16_arg1.visibleWidth or 418
	local f16_local3 = f16_arg1.visibleHeight or 50
	local f16_local4 = 2048
	local f16_local5 = 32
	local f16_local6 = 28
	local f16_local7 = 20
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
	self.id = "ScorestreakHUDCompass_id"
	local f16_local9 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -300,
		width = f16_local2,
		height = f16_local3,
		alpha = 1
	} )
	f16_local9.id = "ScorestreakHUDCompassStencil_id"
	f16_local9:setUseStencil( true )
	local f16_local10 = LUI.UIImage.new( {
		bottomAnchor = true,
		top = 0,
		width = f16_local6,
		height = f16_local7,
		material = f16_local1,
		alpha = 1
	} )
	f16_local10.id = "ScorestreakHUDCompassArrow_id"
	local f16_local11 = LUI.MenuBuilder.BuildAddChild( f16_local9, {
		type = "UICompass",
		id = "ScorestreakHUDCompassCompass_id",
		states = {
			default = {
				topAnchor = true,
				top = 0,
				width = f16_local4,
				height = f16_local5,
				material = f16_local0,
				alpha = 1
			}
		}
	} )
	f16_local11:addElement( f16_local10 )
	self:addElement( f16_local9 )
	return self
end

function ScorestreakHUDVignette( f17_arg0, f17_arg1 )
	local f17_local0 = RegisterMaterial( "scorestreak_hud_vignette" )
	local f17_local1 = 960 * RES_CONVERT
	local f17_local2 = 540 * RES_CONVERT
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 1
	} )
	self.id = "ScorestreakHUDVignette_id"
	local f17_local4 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = f17_local2,
		left = 0,
		right = f17_local1,
		material = f17_local0
	} )
	f17_local4.id = "ScorestreakHUDVignetteTopLeft_id"
	local f17_local5 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 0,
		bottom = f17_local2,
		left = 0,
		right = -f17_local1,
		material = f17_local0
	} )
	f17_local5.id = "ScorestreakHUDVignetteTopRight_id"
	local f17_local6 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = -f17_local2,
		left = 0,
		right = f17_local1,
		material = f17_local0
	} )
	f17_local6.id = "ScorestreakHUDVignetteBottomLeft_id"
	local f17_local7 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = true,
		top = 0,
		bottom = -f17_local2,
		left = 0,
		right = -f17_local1,
		material = f17_local0
	} )
	f17_local7.id = "ScorestreakHUDVignetteBottomRight_id"
	self:addElement( f17_local4 )
	self:addElement( f17_local5 )
	self:addElement( f17_local6 )
	self:addElement( f17_local7 )
	return self
end

function ScorestreakHUDOverheatMeter( f18_arg0, f18_arg1 )
	local f18_local0 = 5
	local f18_local1 = RegisterMaterial( "scorestreak_hud_warning" )
	local f18_local2 = RegisterMaterial( "scorestreak_hud_meter" )
	local f18_local3 = RegisterMaterial( "scorestreak_hud_meter_block" )
	local f18_local4 = RegisterMaterial( "scorestreak_hud_meter_bracket" )
	local f18_local5 = 60 * RES_CONVERT
	local f18_local6 = 60 * RES_CONVERT
	local f18_local7 = 120 * RES_CONVERT
	local f18_local8 = 8 * RES_CONVERT
	local f18_local9 = 24 * RES_CONVERT
	local f18_local10 = 8 * RES_CONVERT
	local f18_local11 = 128 * RES_CONVERT
	local f18_local12 = 16 * RES_CONVERT
	local f18_local13 = CoD.TextSettings.BodyFontSmall
	local f18_local14 = 0
	local f18_local15 = f18_local14 + f18_local6 + 3
	local f18_local16 = f18_local15 + f18_local13.Height + 3
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		hideInKillcam = true
	} )
	self.id = "ScorestreakHUDOverheatMeter"
	local f18_local18 = LUI.UIElement.new( {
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
	f18_local18.id = "visibilityContainer"
	f18_local18:registerAnimationState( "visible", {
		alpha = 1
	} )
	local f18_local19 = function ( f19_arg0, f19_arg1 )
		local f19_local0 = f19_arg1.value
		f19_arg0:cancelAnimateToState()
		if f19_local0 == 1 then
			local f19_local1 = MBh.AnimateSequence( {
				{
					"visible",
					0
				},
				{
					"visible",
					1850
				},
				{
					"default",
					4000
				}
			} )
			f19_local1( f19_arg0, {} )
		elseif f19_local0 == 2 then
			f19_arg0:animateToState( "visible", 250 )
		else
			f19_arg0:animateToState( "default", 250 )
		end
	end
	
	f18_local18:registerEventHandler( "set_heat_state", f18_local19 )
	f18_local19( f18_local18, {
		value = 0
	} )
	local f18_local20 = function ( f20_arg0, f20_arg1 )
		local f20_local0 = Game.GetOmnvar( "ui_warbird_flares" )
		if f20_local0 == 1 or f20_local0 == 2 or f20_local0 == 3 then
			f18_local19( f18_local18, {
				value = 0
			} )
		end
	end
	
	f18_local18:registerEventHandler( "update_flares", f18_local20 )
	f18_local18:registerOmnvarHandler( "ui_warbird_flares", f18_local20 )
	self:addElement( f18_local18 )
	local f18_local21 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -0.5 * f18_local5,
		width = f18_local5,
		top = f18_local14,
		height = f18_local6,
		color = Colors.red,
		material = f18_local1,
		alpha = 0
	} )
	f18_local21.id = "warningIcon"
	f18_local21:registerAnimationState( "glow_empty", {
		alpha = 0
	} )
	f18_local21:registerAnimationState( "glow_full", {
		alpha = 1
	} )
	local f18_local22 = function ( f21_arg0, f21_arg1 )
		local f21_local0 = f21_arg1.value
		if f21_local0 == 1 then
			f21_arg0:registerEventHandler( "transition_complete_glow_full", nil )
			f21_arg0:registerEventHandler( "transition_complete_glow_empty", nil )
			f21_arg0:animateToState( "glow_full", 0 )
		elseif f21_local0 == 2 then
			local f21_local1 = MBh.AnimateLoop( {
				{
					"glow_empty",
					0
				},
				{
					"glow_full",
					250
				},
				{
					"glow_empty",
					250
				}
			} )
			f21_local1( f21_arg0, {} )
		else
			f21_arg0:animateToState( "default", 0 )
		end
	end
	
	f18_local21:registerEventHandler( "set_heat_state", f18_local22 )
	f18_local22( f18_local21, {
		value = 0
	} )
	f18_local18:addElement( f18_local21 )
	local f18_local23 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = f18_local15,
		height = f18_local13.Height,
		font = f18_local13.Font,
		alignment = LUI.Alignment.Middle,
		color = Colors.red,
		glow = Scorestreaks.GlowColor.InfoText,
		alpha = 0
	} )
	f18_local23.id = "warningText"
	f18_local23:setText( Engine.Localize( "@MP_WARBIRD_OVERHEAT_WARNING" ) )
	f18_local23:registerAnimationState( "invisible", {
		alpha = 0
	} )
	f18_local23:registerAnimationState( "visible", {
		alpha = 1
	} )
	local f18_local24 = function ( f22_arg0, f22_arg1 )
		local f22_local0 = f22_arg1.value
		if f22_local0 == 1 or f22_local0 == 2 then
			f22_arg0:animateToState( "visible", 0 )
		else
			f22_arg0:animateToState( "default", 0 )
		end
	end
	
	f18_local23:registerEventHandler( "set_heat_state", f18_local24 )
	f18_local24( f18_local23, {
		value = 0
	} )
	f18_local18:addElement( f18_local23 )
	local f18_local25 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -0.5 * f18_local7,
		width = f18_local7,
		top = f18_local16,
		height = 2 * f18_local12 + f18_local8,
		alpha = 0
	} )
	f18_local25.id = "warningMeter"
	f18_local25:registerAnimationState( "invisible", {
		alpha = 0
	} )
	f18_local25:registerAnimationState( "visible", {
		alpha = 1
	} )
	f18_local25:registerEventHandler( "set_heat_state", f18_local24 )
	f18_local24( f18_local25, {
		value = 0
	} )
	f18_local18:addElement( f18_local25 )
	local f18_local26 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -0.5 * f18_local11,
		width = f18_local11,
		top = 0,
		bottom = f18_local12,
		material = f18_local4
	} )
	f18_local26.id = "topMeterBracket"
	f18_local25:addElement( f18_local26 )
	local f18_local27 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		left = -0.5 * f18_local7,
		width = f18_local7,
		top = -0.5 * f18_local8,
		height = f18_local8,
		color = Colors.red,
		alpha = 0.3,
		material = f18_local2
	} )
	f18_local27.id = "warningMeterBg"
	f18_local25:addElement( f18_local27 )
	for f18_local28 = 1, f18_local0, 1 do
		local f18_local31 = f18_local28
		local f18_local32 = Colors.white
		if f18_local31 == 1 or f18_local31 == 2 then
			f18_local32 = Colors.yellow
		elseif f18_local31 == 3 or f18_local31 == 4 then
			f18_local32 = Colors.orange
		else
			f18_local32 = Colors.red
		end
		local f18_local33 = LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			left = (f18_local31 - 1) * f18_local9,
			width = f18_local9,
			top = -0.5 * f18_local10,
			height = f18_local10,
			color = f18_local32,
			material = f18_local3,
			alpha = 0
		} )
		f18_local33.id = "warningMeterTick" .. f18_local31
		local f18_local34 = function ( f23_arg0, f23_arg1 )
			local f23_local0 = f23_arg1.value
			local f23_local1 = 0.6
			f23_arg0:registerAnimationState( "tickAlpha", {
				alpha = math.max( ((f23_local0 - f23_local1) / (1 - f23_local1) - (f18_local31 - 1) / f18_local0) * f18_local0, 0 )
			} )
			f23_arg0:animateToState( "tickAlpha", 0 )
		end
		
		f18_local33:registerEventHandler( "set_meter", f18_local34 )
		f18_local34( f18_local33, {
			value = 0
		} )
		f18_local25:addElement( f18_local33 )
	end
	local f18_local28 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = true,
		left = -0.5 * f18_local11,
		width = f18_local11,
		top = 0,
		bottom = -f18_local12,
		material = f18_local4
	} )
	f18_local28.id = "bottomMeterBracket"
	f18_local25:addElement( f18_local28 )
	return self
end

local f0_local17 = 0
local f0_local18 = 1
local f0_local19 = 2
local f0_local20 = 3
function ScorestreakHUDCloakMeter( f24_arg0, f24_arg1 )
	assert( f24_arg1.cloakBtnString )
	assert( f24_arg1.uncloakBtnString )
	assert( f24_arg1.cloakRechargeString )
	local f24_local0 = RegisterMaterial( "scorestreak_hud_meter" )
	local f24_local1 = RegisterMaterial( "scorestreak_hud_meter_block" )
	local f24_local2 = RegisterMaterial( "scorestreak_hud_meter_bracket" )
	local f24_local3 = 120 * RES_CONVERT
	local f24_local4 = 8 * RES_CONVERT
	local f24_local5 = 24 * RES_CONVERT
	local f24_local6 = 8 * RES_CONVERT
	local f24_local7 = 128 * RES_CONVERT
	local f24_local8 = 16 * RES_CONVERT
	local f24_local9 = CoD.TextSettings.TitleFontSmall
	local f24_local10 = 0 + f24_local9.Height + 3
	local f24_local11 = 5
	local f24_local12 = 0
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		hideInKillcam = true
	} )
	self.id = "ScorestreakHUDCloakMeter"
	local f24_local14 = LUI.UIElement.new( {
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
	f24_local14.id = "visibilityContainer"
	f24_local14:registerAnimationState( "visible", {
		alpha = 1
	} )
	local f24_local15 = function ( f25_arg0, f25_arg1 )
		if f25_arg1.value == f0_local17 then
			f25_arg0:animateToState( "default", 0 )
		else
			f25_arg0:animateToState( "visible", 0 )
		end
	end
	
	f24_local14:registerEventHandler( "set_cloak_state", f24_local15 )
	f24_local15( f24_local14, {
		value = f0_local17
	} )
	self:addElement( f24_local14 )
	local f24_local16 = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		right = 0,
		width = f24_local3,
		top = f24_local10,
		height = f24_local8 + f24_local4,
		alpha = 1
	} )
	f24_local16.id = "meter"
	f24_local14:addElement( f24_local16 )
	local f24_local17 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -0.5 * f24_local7,
		width = f24_local7,
		top = 0,
		bottom = f24_local8,
		material = f24_local2
	} )
	f24_local17.id = "topMeterBracket"
	f24_local16:addElement( f24_local17 )
	local f24_local18 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -0.5 * f24_local3,
		width = f24_local3,
		top = f24_local8,
		height = f24_local4,
		material = f24_local0,
		alpha = 0.3
	} )
	f24_local18.id = "meterBg"
	f24_local16:addElement( f24_local18 )
	for f24_local19 = 1, f24_local11, 1 do
		local f24_local22 = f24_local19
		local f24_local23 = LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = (f24_local22 - 1) * (f24_local5 - f24_local12),
			width = f24_local5,
			top = f24_local8,
			height = f24_local6,
			material = f24_local1,
			alpha = 0
		} )
		f24_local23.id = "meterTick" .. f24_local22
		f24_local23:registerAnimationState( "active", {
			alpha = 1
		} )
		f24_local23:registerEventHandler( "set_meter_time", function ( element, event )
			local f26_local0 = event.isCountdown
			local f26_local1 = event.time
			local f26_local2 = Game.GetTime()
			if f26_local1 < f26_local2 then
				return 
			end
			local f26_local3 = (f26_local1 - f26_local2) / f24_local11
			local f26_local4 = {}
			for f26_local5 = 1, f24_local11, 1 do
				if f26_local0 == true then
					local f26_local8
					if f24_local22 < f24_local11 - f26_local5 - 1 then
						f26_local8 = "active"
						if not f26_local8 then
						
						else
							table.insert( f26_local4, {
								f26_local8,
								f26_local3
							} )
						end
					end
					f26_local8 = "default"
				end
				local f26_local8
				if f26_local5 < f24_local22 then
					f26_local8 = "default"
					if not f26_local8 then
					
					else
						table.insert( f26_local4, {
							f26_local8,
							f26_local3
						} )
					end
				end
				f26_local8 = "active"
			end
			local f26_local5 = MBh.AnimateSequence( f26_local4 )
			f26_local5( element )
		end )
		f24_local23:animateToState( "active", 0 )
		f24_local16:addElement( f24_local23 )
	end
	local f24_local19 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = -500,
		right = 0,
		bottom = 0,
		height = f24_local9.Height,
		font = f24_local9.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f24_local19.id = "cloakText"
	f24_local19:setTextStyle( CoD.TextStyle.ForceUpperCase )
	local f24_local20 = function ( f27_arg0, f27_arg1 )
		local f27_local0 = f27_arg1.value
		if f27_local0 == f0_local17 then
			f27_arg0:setTextLocalize( f24_arg1.cloakBtnString, true )
		elseif f27_local0 == f0_local18 then
			f27_arg0:setTextLocalize( f24_arg1.cloakBtnString, true )
		elseif f27_local0 == f0_local19 then
			f27_arg0:setTextLocalize( f24_arg1.uncloakBtnString, true )
		elseif f27_local0 == f0_local20 then
			f27_arg0:setTextLocalize( f24_arg1.cloakRechargeString, true )
		else
			f27_arg0:setTextLocalize( f24_arg1.cloakBtnString, true )
		end
	end
	
	f24_local19:registerEventHandler( "set_cloak_state", f24_local20 )
	f24_local20( f24_local19, {
		value = f0_local17
	} )
	f24_local16:addElement( f24_local19 )
	return self
end

local f0_local21 = function ( f28_arg0, f28_arg1 )
	local f28_local0 = 32
	local f28_local1 = 32
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		hideInKillcam = true
	} )
	self.id = "ScorestreakHUDPrimaryPlayerInfo"
	local f28_local3 = function ()
		local f29_local0 = Game.GetOmnvar( "ui_coop_primary_num" )
		assert( f29_local0 >= 0 )
		return Game.GetPlayerScoreInfo( f29_local0 )
	end
	
	local f28_local4 = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 127,
		width = f28_local0,
		top = 70,
		height = f28_local1 + CoD.TextSettings.BodyFontSmall.Height
	} )
	f28_local4.id = "primaryPlayerRankContainer"
	self:addElement( f28_local4 )
	local f28_local5 = LUI.UIImage.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = -0.5 * f28_local0,
		width = f28_local0,
		top = 0,
		height = f28_local1,
		material = RegisterMaterial( "white" )
	} )
	f28_local5.id = "primaryPlayerRankIcon"
	local f28_local6 = function ( f30_arg0, f30_arg1 )
		local f30_local0 = f28_local3()
		if f30_local0 ~= nil then
			f30_arg0:setImage( f30_local0.rankIcon )
		end
	end
	
	f28_local5:registerEventHandler( "init_overlay", f28_local6 )
	f28_local5:registerOmnvarHandler( "ui_coop_primary_num", f28_local6 )
	f28_local6( f28_local5 )
	f28_local4:addElement( f28_local5 )
	local f28_local7 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Center
	} )
	f28_local7.id = "primaryPlayerRankDisplay"
	local f28_local8 = function ( f31_arg0, f31_arg1 )
		local f31_local0 = f28_local3()
		if f31_local0 ~= nil then
			f31_arg0:setText( Rank.GetCustomRankDisplay( f31_local0.rank, f31_local0.division ) )
		end
	end
	
	f28_local7:registerEventHandler( "init_overlay", f28_local8 )
	f28_local7:registerOmnvarHandler( "ui_coop_primary_num", f28_local8 )
	f28_local8( f28_local7 )
	f28_local5:addElement( f28_local7 )
	local f28_local9 = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = false,
		right = -5,
		width = 300,
		top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Right,
		glow = Scorestreaks.GlowColor.ButtonPrompt
	} )
	f28_local9.id = "primaryLabel"
	f28_local9:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f28_local9:setText( Engine.Localize( "@KILLSTREAKS_PRIMARY" ) )
	f28_local4:addElement( f28_local9 )
	local f28_local10 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = 5,
		width = 300,
		top = -0.5 * CoD.TextSettings.TitleFontSmall.Height,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		color = Colors.ally_cyan
	} )
	f28_local10.id = "primaryPlayerName"
	local f28_local11 = function ( f32_arg0, f32_arg1 )
		local f32_local0 = f28_local3()
		if f32_local0 ~= nil then
			f32_arg0:setText( f32_local0.name )
		end
	end
	
	f28_local10:registerEventHandler( "init_overlay", f28_local11 )
	f28_local10:registerOmnvarHandler( "ui_coop_primary_num", f28_local11 )
	f28_local11( f28_local10 )
	f28_local4:addElement( f28_local10 )
	return self
end

local f0_local22 = function ( f33_arg0 )
	f33_arg0:registerEventHandler( "transition_complete_default", nil )
	f33_arg0:registerEventHandler( "transition_complete_active", nil )
end

local f0_local23 = 200
local f0_local24 = function ( f34_arg0, f34_arg1 )
	local f34_local0 = f34_arg0:getParent()
	local f34_local1 = f34_local0:getChildById( "StreakHudStaticOverlayStaticId" )
	local f34_local2 = f34_local0:getChildById( "StreakHudStaticOverlayTextId" )
	local f34_local3 = f34_local0:getChildById( "StreakHudStaticOverlayConnectLossId" )
	local f34_local4 = f34_local0:getChildById( "StreakHudStaticOverlayWarningIconId" )
	local f34_local5 = {}
	for f34_local6 = 1, 5, 1 do
		f34_local5[f34_local6] = f34_local0:getChildById( "StreakHudStaticOverlayBlock" .. f34_local6 .. "Id" )
	end
	f34_arg0.outOfRange = false
	local f34_local6 = MBh.AnimateLoop
	local f34_local7 = {}
	local f34_local8 = {
		"low_flicker_a",
		0
	}
	local f34_local9 = {}
	local f34_local10 = "low_flicker_a"
	local f34_local11 = math.random( 250, 750 )
	f34_local9 = f34_local10
	f34_local10 = {
		"low_flicker_b",
		0
	}
	f34_local11 = {}
	local f34_local12 = "low_flicker_b"
	local f34_local13 = math.random( 10, 50 )
	f34_local11 = f34_local12
	f34_local7[1] = f34_local8
	f34_local7[2] = f34_local9
	f34_local7[3] = f34_local10
	f34_local7[4] = f34_local11
	f34_local6 = f34_local6( f34_local7 )
	f34_local6( f34_local1 )
	f0_local22( f34_local2 )
	f34_local2:animateToState( "default", f0_local23 )
	f34_local3:animateToState( "default", f0_local23 )
	for f34_local6 = 1, 5, 1 do
		f0_local22( f34_local5[f34_local6] )
		f34_local5[f34_local6]:animateToState( "default", f0_local23 )
	end
	f0_local22( f34_local4 )
	f34_local4:animateToState( "default", f0_local23 )
end

local f0_local25 = function ( f35_arg0, f35_arg1 )
	local f35_local0 = f35_arg0:getChildById( "StreakHudStaticOverlayStaticId" )
	local f35_local1 = f35_arg0:getChildById( "StreakHudStaticOverlayTextId" )
	local f35_local2 = f35_arg0:getChildById( "StreakHudStaticOverlayConnectLossId" )
	local f35_local3 = f35_arg0:getChildById( "StreakHudStaticOverlayWarningIconId" )
	local f35_local4 = {}
	for f35_local5 = 1, 5, 1 do
		f35_local4[f35_local5] = f35_arg0:getChildById( "StreakHudStaticOverlayBlock" .. f35_local5 .. "Id" )
	end
	if f35_arg1.value == 0 then
		f35_arg0.outOfRange = false
		f35_local0:animateToState( "default", 0 )
		f0_local22( f35_local1 )
		f35_local1:animateToState( "default", f0_local23 )
		f35_local2:animateToState( "default", f0_local23 )
		for f35_local5 = 1, 5, 1 do
			f0_local22( f35_local4[f35_local5] )
			f35_local4[f35_local5]:animateToState( "default", f0_local23 )
		end
		f0_local22( f35_local3 )
		f35_local3:animateToState( "default", f0_local23 )
	elseif f35_arg1.value == 1 then
		if f35_arg0.outOfRange then
			f35_arg0.outOfRange = false
			f35_local5 = MBh.AnimateToState( "low_flicker_a", 500 )
			f35_local5( f35_local0 )
			f35_local0:registerEventHandler( "transition_complete_low_flicker_a", f0_local24 )
			f0_local22( f35_local1 )
			f35_local1:animateToState( "default", f0_local23 )
			f35_local2:animateToState( "default", f0_local23 )
			for f35_local5 = 1, 5, 1 do
				f0_local22( f35_local4[f35_local5] )
				f35_local4[f35_local5]:animateToState( "default", f0_local23 )
			end
			f0_local22( f35_local3 )
			f35_local3:animateToState( "default", f0_local23 )
		else
			f0_local24( f35_local0, f35_arg1 )
		end
	elseif f35_arg1.value == 2 then
		f35_arg0.outOfRange = false
		f35_local5 = MBh.AnimateLoop
		f35_local6 = {}
		local f35_local7 = {
			"dmg_flicker_a",
			0
		}
		local f35_local8 = {}
		local f35_local9 = "dmg_flicker_a"
		local f35_local10 = math.random( 250, 750 )
		f35_local8 = f35_local9
		f35_local9 = {
			"dmg_flicker_b",
			0
		}
		f35_local10 = {}
		local f35_local11 = "dmg_flicker_b"
		local f35_local12 = math.random( 10, 50 )
		f35_local10 = f35_local11
		f35_local6[1] = f35_local7
		f35_local6[2] = f35_local8
		f35_local6[3] = f35_local9
		f35_local6[4] = f35_local10
		f35_local5 = f35_local5( f35_local6 )
		f35_local5( f35_local0 )
		f0_local22( f35_local1 )
		f35_local1:animateToState( "default", f0_local23 )
		f35_local2:animateToState( "default", f0_local23 )
		for f35_local5 = 1, 5, 1 do
			f0_local22( f35_local4[f35_local5] )
			f35_local4[f35_local5]:animateToState( "default", f0_local23 )
		end
		f0_local22( f35_local3 )
		f35_local3:animateToState( "default", f0_local23 )
	elseif f35_arg1.value == 3 then
		f35_local5 = f35_arg0.outOfRange
		f35_arg0.outOfRange = true
		f35_local0:animateToState( "range1", 500 )
		if not f35_local5 then
			f35_local6 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				}
			} )
			f35_local6( f35_local1 )
		end
		f35_local2:animateToState( "active", 0 )
		for f35_local6 = 1, 5, 1 do
			local f35_local10 = f35_local6 * 100
			if not f35_local5 then
				local f35_local11 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"default",
						f35_local10
					},
					{
						"active",
						0
					}
				} )
				f35_local11( f35_local4[f35_local6] )
			end
		end
		f35_local6 = MBh.AnimateLoop( {
			{
				"default",
				0
			},
			{
				"active",
				300
			},
			{
				"default",
				300
			}
		} )
		f35_local6( f35_local3 )
	elseif f35_arg1.value == 4 then
		f35_local5 = f35_arg0.outOfRange
		f35_arg0.outOfRange = true
		f35_local0:animateToState( "range2", 500 )
		if not f35_local5 then
			f35_local6 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				}
			} )
			f35_local6( f35_local1 )
		end
		f35_local2:animateToState( "active", 0 )
		for f35_local6 = 1, 5, 1 do
			local f35_local10 = f35_local6 * 100
			if not f35_local5 then
				local f35_local11 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"default",
						f35_local10
					},
					{
						"active",
						0
					}
				} )
				f35_local11( f35_local4[f35_local6] )
			end
		end
		f35_local6 = MBh.AnimateLoop( {
			{
				"default",
				0
			},
			{
				"active",
				300
			},
			{
				"default",
				300
			}
		} )
		f35_local6( f35_local3 )
	elseif f35_arg1.value == 5 then
		f35_local5 = f35_arg0.outOfRange
		f35_arg0.outOfRange = true
		f35_local0:animateToState( "range3", 500 )
		if not f35_local5 then
			f35_local6 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				}
			} )
			f35_local6( f35_local1 )
		end
		f35_local2:animateToState( "active", 0 )
		for f35_local6 = 1, 5, 1 do
			local f35_local10 = f35_local6 * 100
			if not f35_local5 then
				local f35_local11 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"default",
						f35_local10
					},
					{
						"active",
						0
					}
				} )
				f35_local11( f35_local4[f35_local6] )
			end
		end
		f35_local6 = MBh.AnimateLoop( {
			{
				"default",
				0
			},
			{
				"active",
				300
			},
			{
				"default",
				300
			}
		} )
		f35_local6( f35_local3 )
	elseif f35_arg1.value == 6 then
		local f35_local5 = f35_arg0.outOfRange
		f35_arg0.outOfRange = true
		f35_local0:animateToState( "range4", 0 )
		if not f35_local5 then
			local f35_local6 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				},
				{
					"default",
					100
				},
				{
					"active",
					100
				}
			} )
			f35_local6( f35_local1 )
		end
		f35_local2:animateToState( "active", 0 )
		for f35_local6 = 1, 5, 1 do
			local f35_local10 = f35_local6 * 100
			if not f35_local5 then
				local f35_local11 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"default",
						f35_local10
					},
					{
						"active",
						0
					}
				} )
				f35_local11( f35_local4[f35_local6] )
			end
		end
		f35_local6 = MBh.AnimateLoop( {
			{
				"default",
				0
			},
			{
				"active",
				300
			},
			{
				"default",
				300
			}
		} )
		f35_local6( f35_local3 )
	elseif f35_arg1.value == 7 then
		f35_arg0.outOfRange = true
		f35_local0:animateToState( "range4", 0 )
		f0_local22( f35_local1 )
		f35_local1:animateToState( "default", f0_local23 )
		f35_local2:animateToState( "default", f0_local23 )
		for f35_local5 = 1, 5, 1 do
			f0_local22( f35_local4[f35_local5] )
			f35_local4[f35_local5]:animateToState( "default", f0_local23 )
		end
		f0_local22( f35_local3 )
		f35_local3:animateToState( "default", f0_local23 )
	end
end

LUI.MenuBuilder.registerDef( "StreakHudStaticOverlay", function ()
	local f36_local0 = RegisterMaterial( "overlay_static_digital" )
	local f36_local1 = RegisterMaterial( "scorestreak_hud_meter_block" )
	return {
		type = "UIElement",
		id = "StreakHudStaticOverlayId",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_streak_overlay_state = f0_local25
			}
		},
		children = {
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayStaticId",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = f36_local0,
						alpha = 0
					},
					low_flicker_a = {
						alpha = 0.05
					},
					low_flicker_b = {
						alpha = 0.1
					},
					dmg_flicker_a = {
						alpha = 0.15
					},
					dmg_flicker_b = {
						alpha = 0.3
					},
					range1 = {
						alpha = 0.25
					},
					range2 = {
						alpha = 0.5
					},
					range3 = {
						alpha = 0.75
					},
					range4 = {
						alpha = 1
					}
				}
			},
			{
				type = "UIText",
				id = "StreakHudStaticOverlayTextId",
				properties = {
					text = Engine.Localize( "@MP_LEAVING_PLAYSPACE" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = 300,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alpha = 0,
						alignment = LUI.Alignment.Center
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayBlock1Id",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -100,
						width = 24 * RES_CONVERT,
						top = 330,
						height = 8 * RES_CONVERT,
						material = f36_local1,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayBlock2Id",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -60,
						width = 24 * RES_CONVERT,
						top = 350,
						height = 8 * RES_CONVERT,
						material = f36_local1,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayBlock3Id",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 30,
						width = 24 * RES_CONVERT,
						top = 370,
						height = 8 * RES_CONVERT,
						material = f36_local1,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayBlock4Id",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 70,
						width = 24 * RES_CONVERT,
						top = 330,
						height = 8 * RES_CONVERT,
						material = f36_local1,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayBlock5Id",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 100,
						width = 24 * RES_CONVERT,
						top = 330,
						height = 8 * RES_CONVERT,
						material = f36_local1,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "StreakHudStaticOverlayWarningIconId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = true,
						left = -30 * RES_CONVERT,
						width = 60 * RES_CONVERT,
						bottom = -260,
						height = 60 * RES_CONVERT,
						material = RegisterMaterial( "scorestreak_hud_warning" ),
						color = Colors.red,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIText",
				id = "StreakHudStaticOverlayConnectLossId",
				properties = {
					text = Engine.Localize( "@KILLSTREAKS_CONNECTION_LOSS" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = true,
						bottom = -240,
						height = CoD.TextSettings.BodyFontSmall.Height,
						font = CoD.TextSettings.BodyFontSmall.Font,
						color = Colors.red,
						alpha = 0,
						alignment = LUI.Alignment.Center
					},
					active = {
						alpha = 1
					}
				}
			}
		}
	}
end )
LUI.MenuBuilder.registerDef( "ScorestreakHUDPitchIndicator", f0_local7 )
LUI.MenuBuilder.registerType( "ScorestreakHUDTimer", f0_local14 )
LUI.MenuBuilder.registerType( "ScorestreakHUDHorizontalTimer", f0_local15 )
LUI.MenuBuilder.registerType( "ScorestreakHUDCompass", f0_local16 )
LUI.MenuBuilder.registerType( "ScorestreakHUDVignette", ScorestreakHUDVignette )
LUI.MenuBuilder.registerType( "ScorestreakHUDOverheatMeter", ScorestreakHUDOverheatMeter )
LUI.MenuBuilder.registerType( "ScorestreakHUDCloakMeter", ScorestreakHUDCloakMeter )
LUI.MenuBuilder.registerType( "ScorestreakHUDPrimaryPlayerInfo", f0_local21 )
LockTable( _M )
