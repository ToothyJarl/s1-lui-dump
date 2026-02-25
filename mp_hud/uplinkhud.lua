local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 5
f0_local1 = function ()
	local f1_local0 = Game.GetOmnvar( "ui_uplink_num_balls" )
	if not f1_local0 or f1_local0 < 1 then
		f1_local0 = 1
	elseif f0_local0 < f1_local0 then
		f1_local0 = f0_local0
	end
	return f1_local0
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	if f2_arg1.value then
		if f2_arg1.value == -2 then
			f2_arg0:setText( Engine.Localize( "@MP_BALL_AWAY" ) )
			f2_arg0:setRGB( 1, 1, 1 )
			f2_arg0:setGlow( nil, 0 )
		elseif f2_arg1.value == -1 then
			f2_arg0:setText( Engine.Localize( "@MP_BALL_HOME" ) )
			f2_arg0:setRGB( 1, 1, 1 )
			f2_arg0:setGlow( nil, 0 )
		else
			local f2_local0 = f2_arg1.value
			local f2_local1 = Game.GetPlayerScoreInfo( f2_local0 )
			f2_arg0:setText( f2_local1.name )
			local f2_local2 = Colors.white
			if Game.GetPlayerTeam( f2_local0 ) == Game.GetPlayerTeam() then
				f2_local2 = Colors.s1.team1
			else
				f2_local2 = Colors.s1.overload_red
			end
			f2_arg0:setRGB( f2_local2.r, f2_local2.g, f2_local2.b )
			f2_arg0:setGlow( f2_local2, 0.25, 0.25 )
		end
	end
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	if Game.PlayerHasPerk( "specialty_moreminimap" ) or Engine.GetDvarString( "ui_gametype" ) == "horde" then
		f3_arg0:dispatchEventToChildren( {
			name = "minimap_extended"
		} )
	else
		f3_arg0:dispatchEventToChildren( {
			name = "minimap_normal"
		} )
	end
end

local f0_local4 = function ()
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:registerEventHandler( "playerstate_client_changed", f0_local3 )
	local f4_local1 = 0
	local f4_local2 = CoD.TextSettings.TitleFontMediumLargeBold
	local f4_local3 = 22
	local f4_local4 = 36
	local f4_local5 = f0_local1()
	for f4_local6 = 1, f4_local5, 1 do
		local f4_local9 = 170 + (f4_local6 - 1) * (f4_local4 + 4)
		local f4_local10 = CoD.CreateState( f4_local1, f4_local9, f4_local1 + f4_local4, f4_local9 + f4_local4, CoD.AnchorTypes.TopLeft )
		f4_local10.material = RegisterMaterial( "hud_drone_sphere" )
		self:addElement( LUI.UIImage.new( f4_local10 ) )
		local f4_local11 = f4_local1 + f4_local4 + 5
		local f4_local12 = f4_local9 + f4_local4 * 0.5 - f4_local3 * 0.5
		local f4_local13 = CoD.CreateState( f4_local11, f4_local12, 0, f4_local12 + f4_local3, CoD.AnchorTypes.TopLeftRight )
		f4_local13.font = f4_local2.Font
		f4_local13.alignment = LUI.Alignment.Left
		local f4_local14 = LUI.UIText.new( f4_local13 )
		f4_local14:setText( Engine.Localize( "@MP_BALL_HOME" ) )
		f4_local14:setTextStyle( CoD.TextStyle.Shadowed )
		self:addElement( f4_local14 )
		f4_local14:registerOmnvarHandler( "ui_uplink_ball_carrier" .. f4_local6, f0_local2 )
	end
	f0_local3( self )
	return self
end

local f0_local5 = function ( f5_arg0, f5_arg1, f5_arg2 )
	if f5_arg1.value and f5_arg1.value >= 0 then
		local f5_local0 = Game.GetPlayerScoreInfo( f5_arg1.value )
		if f5_local0.client == Game.GetPlayerClientnum() then
			f5_arg0:animateToState( "active" )
			f5_arg0.ballInPossessionID = f5_arg2
			return 
		end
	end
	if f5_arg0.ballInPossessionID == nil or f5_arg2 == f5_arg0.ballInPossessionID then
		f5_arg0:animateToState( "default" )
		f5_arg0.ballInPossessionID = nil
	end
end

local f0_local6 = function ( f6_arg0, f6_arg1 )
	if f6_arg1 and f6_arg1.value then
		f6_arg0:animateToState( "have_target_to_pass" )
	else
		f6_arg0:animateToState( "default" )
	end
end

local f0_local7 = function ( f7_arg0, f7_arg1 )
	if Game.PlayerOnLadder() then
		f7_arg0:animateToState( "throw_disabled" )
	else
		f7_arg0:animateToState( "default" )
	end
end

local f0_local8 = function ( f8_arg0, f8_arg1 )
	if not f8_arg0.carrierThrowTimer then
		f8_arg0.carrierThrowTimer = LUI.UITimer.new( 250, "carrier_throw_update" )
		f8_arg0:addElement( f8_arg0.carrierThrowTimer )
		f8_arg0:registerEventHandler( "carrier_throw_update", function ( element, event )
			f0_local7( element )
		end )
	end
end

local f0_local9 = function ( f10_arg0, f10_arg1 )
	f10_arg0:dispatchEventToChildren( {
		name = "scorestreak_timer_set_percent",
		percent = f10_arg1.value,
		duration = 200
	} )
	if f10_arg1.value > 0 then
		f10_arg0:show()
	else
		f10_arg0:hide()
	end
end

local f0_local10 = function ()
	if not Engine.IsConsoleGame() and not Engine.IsGamepadEnabled() then
		local f11_local0 = Engine.GetBinding( "+speed_throw" )
		if string.find( Engine.Localize( "@KEY_UNBOUND" ), Engine.GetBinding( "+toggleads_throw" ) ) == nil then
			return "[{+toggleads_throw}]"
		else
			return "[{+speed_throw}]"
		end
	else
		return "[{+speed_throw}]"
	end
end

local f0_local11 = function ( f12_arg0 )
	local f12_local0 = f12_arg0
	local f12_local1 = false
	if Engine.IsGamepadEnabled() then
		local f12_local2 = Engine.GetProfileData( "gpadButtonsConfig" )
		if f12_local2 ~= "buttons_lefty" and f12_local2 ~= "buttons_lefty_alt" then
			f12_local1 = false
		else
			f12_local1 = true
		end
	end
	local f12_local2 = false
	if f12_local0.cachedLeftyValue ~= f12_local1 then
		f12_local0.cachedLeftyValue = f12_local1
		f12_local2 = true
	end
	local f12_local3 = Engine.IsPC()
	if f12_local3 then
		f12_local3 = not Engine.IsGamepadEnabled()
	end
	if f12_local0.passText then
		if f12_local2 then
			local f12_local4
			if f12_local1 then
				f12_local4 = f12_local0.rightHintTextState
				if not f12_local4 then
				
				else
					f12_local4.font = f12_local0.helperTextFont.Font
					local f12_local5
					if f12_local1 then
						f12_local5 = LUI.Alignment.Left
						if not f12_local5 then
						
						else
							f12_local4.alignment = f12_local5
							f12_local4.alpha = 0.3
							f12_local0.passText:registerAnimationState( "default", f12_local4 )
							f12_local0.passText:registerAnimationState( "have_target_to_pass", {
								alpha = 1
							} )
							if Game.GetOmnvar( "ui_uplink_can_pass" ) then
								f12_local0.passText:animateToState( "default" )
								f12_local0.passText:animateToState( "have_target_to_pass" )
							else
								f12_local0.passText:animateToState( "default" )
							end
						end
					end
					f12_local5 = LUI.Alignment.Right
				end
			end
			f12_local4 = f12_local0.leftHintTextState
		end
		if f12_local3 then
			f12_local0.passText:setText( Engine.Localize( "@MP_BALL_PASS", "[{+attack}]" ) )
		else
			f12_local0.passText:setText( Engine.Localize( "@MP_BALL_PASS", f0_local10() ) )
		end
	end
	if f12_local0.throwText then
		if f12_local2 then
			local f12_local4
			if f12_local1 then
				f12_local4 = f12_local0.leftHintTextState
				if not f12_local4 then
				
				else
					f12_local4.font = f12_local0.helperTextFont.Font
					local f12_local5
					if f12_local1 then
						f12_local5 = LUI.Alignment.Right
						if not f12_local5 then
						
						else
							f12_local4.alignment = f12_local5
							f12_local4.alpha = 1
							f12_local0.throwText:registerAnimationState( "default", f12_local4 )
							f12_local0.throwText:animateToState( "default" )
						end
					end
					f12_local5 = LUI.Alignment.Left
				end
			end
			f12_local4 = f12_local0.rightHintTextState
		end
		if f12_local3 then
			f12_local0.throwText:setText( Engine.Localize( "@MP_BALL_SHOOT", f0_local10() ) )
		else
			f12_local0.throwText:setText( Engine.Localize( "@MP_BALL_SHOOT", "[{+attack}]" ) )
		end
	end
end

local f0_local12 = function ()
	local f13_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f13_local0.alpha = 0
	local self = LUI.UIElement.new( f13_local0 )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	local f13_local2 = f0_local1()
	for f13_local3 = 1, f13_local2, 1 do
		local f13_local6 = f13_local3
		self:registerOmnvarHandler( "ui_uplink_ball_carrier" .. f13_local6, function ( f14_arg0, f14_arg1 )
			f0_local5( f14_arg0, f14_arg1, f13_local6 )
		end )
	end
	local f13_local3 = 0
	if Engine.UsingSplitscreenUpscaling() then
		f13_local3 = -250
	end
	if Engine.IsSurvivalMode() then
		f13_local3 = 33
		if Engine.UsingSplitscreenUpscaling() then
			f13_local3 = -183
		end
	end
	local f13_local4 = 50
	local f13_local5 = CoD.CreateState( -f13_local4, -f13_local4, f13_local4, f13_local4, CoD.AnchorTypes.None )
	f13_local5.material = RegisterMaterial( "uplink_ball_carrier_reticle" )
	local f13_local6 = LUI.UIImage.new( f13_local5 )
	f13_local6:registerAnimationState( "have_target_to_pass", {
		material = RegisterMaterial( "uplink_ball_carrier_reticle_passball" )
	} )
	self:addElement( f13_local6 )
	f13_local6:registerOmnvarHandler( "ui_uplink_can_pass", f0_local6 )
	local f13_local7 = 500 + f13_local3
	local f13_local8 = 400
	local f13_local9 = f13_local8
	if Engine.IsSurvivalMode() then
		f13_local8 = 325
		f13_local9 = 385
		if Engine.UsingSplitscreenUpscaling() then
			f13_local8 = 355
		end
	end
	self.helperTextFont = CoD.TextSettings.HudDigitsFont
	self.leftHintTextState = CoD.CreateState( 0, f13_local7, f13_local8, f13_local7 + self.helperTextFont.Height, CoD.AnchorTypes.TopLeft )
	self.rightHintTextState = CoD.CreateState( -f13_local9, f13_local7, 0, f13_local7 + self.helperTextFont.Height, CoD.AnchorTypes.TopRight )
	
	local passText = LUI.UIText.new()
	passText:setTextStyle( CoD.TextStyle.Shadowed )
	self:addElement( passText )
	self.passText = passText
	
	passText:registerOmnvarHandler( "ui_uplink_can_pass", f0_local6 )
	
	local throwText = LUI.UIText.new()
	throwText:setTextStyle( CoD.TextStyle.Shadowed )
	self:addElement( throwText )
	self.throwText = throwText
	
	throwText:registerAnimationState( "default", {
		alpha = 1
	} )
	throwText:registerAnimationState( "throw_disabled", {
		alpha = 0.3
	} )
	f0_local8( throwText )
	f0_local11( self )
	if not Engine.IsSurvivalMode() then
		local f13_local12 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
		f13_local12.id = "uplinkCarrierArmorGauge"
		f13_local12:registerAnimationState( "position", {
			topAnchor = false,
			bottomAnchor = false,
			top = 595 + f13_local3
		} )
		f13_local12:animateToState( "position", 0 )
		f13_local12:dispatchEventToChildren( {
			name = "scorestreak_timer_set_color",
			color = Colors.s1Hud_red
		} )
		f13_local12:dispatchEventToChildren( {
			name = "scorestreak_timer_set_percent",
			percent = 0
		} )
		f13_local12:hide()
		f13_local12:registerOmnvarHandler( "ui_light_armor_percent", f0_local9 )
		self:addElement( f13_local12 )
		local f13_local13 = -325 - f13_local3 * 0.5
		local f13_local14 = TitleFontSmall
		local f13_local15 = CoD.CreateState( 0, f13_local13, 0, f13_local13 + f13_local14.Height, CoD.AnchorTypes.TopLeftRight )
		f13_local15.font = f13_local14.Font
		local f13_local16 = LUI.UIText.new( f13_local15 )
		f13_local16:setText( Engine.Localize( "@LUA_MENU_ARMOR" ) )
		f13_local16:setTextStyle( CoD.TextStyle.Shadowed )
		f13_local12:addElement( f13_local16 )
	end
	self:registerEventHandler( "button_config_updated", f0_local11 )
	return self
end

LUI.MenuBuilder.registerType( "uplinkHudDef", function ()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true
	} )
	self.id = "uplink_hud"
	self:setUseMotion( true )
	if not Engine.IsSurvivalMode() then
		self:addElement( f0_local4() )
	end
	self:addElement( f0_local12() )
	return self
end )
LockTable( _M )
