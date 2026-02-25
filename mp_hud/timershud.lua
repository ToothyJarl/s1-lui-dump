local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function SendEventIfChanged( f1_arg0, f1_arg1 )
	if f1_arg0.current_state ~= f1_arg1 then
		f1_arg0:processEvent( {
			name = f1_arg1
		} )
		f1_arg0.current_state = f1_arg1
	end
end

function AnimateToStateIfChanged( f2_arg0, f2_arg1, f2_arg2 )
	if f2_arg0.current_state ~= f2_arg1 then
		local f2_local0 = MBh.AnimateToState( f2_arg1, f2_arg2 )
		f2_local0( f2_arg0 )
		f2_arg0.current_state = f2_arg1
	end
end

f0_local0 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = Game.GetOmnvar( "ui_horde_show_readyup" )
	if f3_local0 == 0 then
		f3_arg0:animateToState( "default", 1 )
	elseif f3_local0 == 1 then
		f3_arg0:setText( Engine.Localize( "@HORDE_INTERMISSION_READYUP" ) )
		f3_arg0:animateToState( "active", 1 )
	elseif f3_local0 == 2 then
		f3_arg0:setText( Engine.Localize( "@HORDE_INTERMISSION_READY" ) )
		Engine.PlaySound( "ui_leave_menu" )
	end
end

f0_local1 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = Game.GetOmnvar( "ui_bomb_timer" )
	local f4_local1 = Game.GetOmnvar( "ui_carrying_bomb" )
	local f4_local2 = nil
	if f4_local0 == 0 and f4_local1 then
		f4_local2 = "matchTimerBomber"
	elseif f4_local0 == 0 and not f4_local1 then
		f4_local2 = "matchTimer"
	elseif f4_local0 == 4 then
		f4_local2 = "nukeTimer"
	else
		f4_local2 = "bombTimer"
	end
	local f4_local3 = f4_arg0:getChildById( "bomb_timer_id" )
	local f4_local4 = f4_arg0:getChildById( "match_timer_id" )
	if f4_local0 == 0 then
		local f4_local5 = Game.GetTimeLeft()
		if f4_local5 <= 0 then
			AnimateToStateIfChanged( f4_local4, "inactive", 0 )
		elseif f4_local5 <= 30000 then
			SendEventIfChanged( f4_local4, "flash" )
		else
			AnimateToStateIfChanged( f4_local4, "default", 0 )
		end
		AnimateToStateIfChanged( f4_local3, "inactive", 0 )
	else
		AnimateToStateIfChanged( f4_local4, "inactive", 0 )
		local f4_local5
		if f4_local0 == 4 then
			f4_local5 = Game.GetOmnvar( "ui_nuke_end_milliseconds" )
			if not f4_local5 then
			
			else
				if f4_local5 - Game.GetTime() > 0 then
					f4_local3:setEndTime( f4_local5 )
				end
				SendEventIfChanged( f4_local3, "flash" )
			end
		end
		f4_local5 = Game.GetOmnvar( "ui_bomb_timer_endtime" )
	end
end

f0_local2 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0:getChildById( "match_timer_id" )
	local f5_local1 = f5_arg0:getChildById( "bomb_timer_id" )
	f5_local0.current_state = nil
	f5_local1.current_state = nil
	f0_local1( f5_arg0, f5_arg1 )
end

local f0_local3 = function ( f6_arg0, f6_arg1 )
	if Game.GetOmnvar( "ui_bomb_timer" ) == 0 then
		f0_local2( f6_arg0, f6_arg1 )
	end
end

local f0_local4 = function ( f7_arg0, f7_arg1 )
	if Game.GetOmnvar( "ui_bomb_timer" ) == 0 then
		SendEventIfChanged( f7_arg0, "flash" )
	end
end

local f0_local5 = function ( f8_arg0 )
	local f8_local0 = f8_arg0:getChildById( "cranked_warning_bg" )
	local f8_local1 = MBh.AnimateToState( "default", 0 )
	f8_local1( f8_local0 )
	f8_local1 = f8_arg0:getChildById( "cranked_text" )
	local f8_local2 = MBh.AnimateToState( "default", 0 )
	f8_local2( f8_local1 )
	f8_local2 = f8_arg0:getChildById( "cranked_countdown" )
	local f8_local3 = MBh.AnimateToState( "default", 0 )
	f8_local3( f8_local2 )
end

local f0_local6 = function ( f9_arg0, f9_arg1 )
	if f9_arg1.value > 0 then
		f9_arg0:animateToState( "active", 250 )
		local f9_local0 = f9_arg0:getChildById( "cranked_countdown" )
		f9_local0:setEndTime( f9_arg1.value )
		f9_local0:animateToState( "default", 0 )
	elseif f9_arg0.current_state ~= "default" then
		f9_arg0:animateToState( "default", 250 )
	end
	f0_local5( f9_arg0 )
end

local f0_local7 = function ( f10_arg0 )
	local f10_local0 = MBh.AnimateLoop( {
		{
			"default",
			350
		},
		{
			"flashing",
			350
		}
	} )
	f10_local0( f10_arg0 )
end

local f0_local8 = function ( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg0:getChildById( "cranked_warning_bg" )
	f0_local7( f11_arg0:getChildById( "cranked_text" ) )
	f0_local7( f11_arg0:getChildById( "cranked_countdown" ) )
end

local f0_local9 = function ( f12_arg0, f12_arg1 )
	if f12_arg1.value == "round_time" then
		f12_arg0:setText( Engine.Localize( "@MP_HORDE_SPECIAL_ROUND_TIME" ) )
	elseif f12_arg1.value == "start_time" then
		f12_arg0:setText( Engine.Localize( "@MP_HORDE_ROUND_START_TIMER" ) )
	elseif f12_arg1.value == "collect_time" then
		f12_arg0:setText( Engine.Localize( "@HORDE_COLLECT_ROUND_TIMER" ) )
	elseif f12_arg1.value == "defuse_time" then
		f12_arg0:setText( Engine.Localize( "@HORDE_DEFUSE_ROUND_TIMER" ) )
	elseif f12_arg1.value == "escape_time" then
		f12_arg0:setText( Engine.Localize( "@HORDE_ESCAPE_TIMER" ) )
	elseif f12_arg1.value == "uplink_time" then
		f12_arg0:setText( Engine.Localize( "@HORDE_UPLINK_ROUND_TIMER" ) )
	else
		f12_arg0:setText( Engine.Localize( "@MP_HORDE_ROUND_START_TIMER" ) )
	end
end

local f0_local10 = function ( f13_arg0, f13_arg1 )
	local f13_local0 = Game.GetOmnvar( "ui_cranked_bomb_timer_end_milliseconds" )
	f0_local6( f13_arg0, {
		name = "ui_cranked_bomb_timer_end_milliseconds",
		value = f13_local0
	} )
	if f13_local0 <= 5000 + Game.GetTime() then
		f0_local8( f13_arg0 )
	end
end

local f0_local11 = function ()
	local f14_local0
	if GameX.IsPracticeRound() then
		f14_local0 = 0
		if not f14_local0 then
		
		else
			local self = LUI.UIElement.new( {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				bottom = f14_local0,
				width = 60,
				height = CoD.TextSettings.TitleFontBold22.Height,
				alpha = 1
			} )
			self.id = "timersHud_id"
			self:registerAnimationState( "inactive", {
				alpha = 0
			} )
			self:registerEventHandler( "timeBeingReset", f0_local3 )
			self:registerOmnvarHandler( "ui_bomb_timer", f0_local1 )
			local f14_local2 = LUI.UICountdown.new( {
				endTime = "round_end"
			} )
			f14_local2.id = "match_timer_id"
			f14_local2:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				font = CoD.TextSettings.TitleFontSmallBold.Font,
				color = Swatches.HUD.Normal,
				alpha = 0.5,
				alignment = LUI.Alignment.Center
			} )
			f14_local2:animateToState( "default", 0 )
			f14_local2:registerAnimationState( "inactive", {
				alpha = 0
			} )
			f14_local2:registerEventHandler( "flash", MBh.AnimateToState( "default", 0 ) )
			f14_local2:registerEventHandler( "time30sec", f0_local4 )
			f14_local2:registerEventHandler( "timeout", MBh.AnimateToState( "inactive", 0 ) )
			f14_local2:registerEventHandler( "timeReset", MBh.EmitEventToParent( "timeBeingReset" ) )
			local f14_local3 = LUI.UICountdown.new( {} )
			f14_local3.id = "bomb_timer_id"
			f14_local3:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				font = CoD.TextSettings.TitleFontSmallBold.Font,
				alignment = LUI.Alignment.Center,
				color = Swatches.HUD.Normal,
				alpha = 0
			} )
			f14_local3:animateToState( "default", 0 )
			f14_local3:registerAnimationState( "white", {
				color = Swatches.HUD.Normal,
				alpha = 1
			} )
			f14_local3:registerAnimationState( "red", {
				color = Swatches.HUD.Warning,
				alpha = 1
			} )
			f14_local3:registerAnimationState( "inactive", {
				alpha = 0
			} )
			f14_local3:registerEventHandler( "flash", MBh.AnimateLoop( {
				{
					"red",
					1000
				},
				{
					"white",
					0
				}
			} ) )
			self:addElement( f14_local2 )
			self:addElement( f14_local3 )
			f0_local1( self )
			return self
		end
	end
	f14_local0 = -20
end

local f0_local12 = function ()
	local f15_local0 = RegisterMaterial( "cranked_back_1" )
	local f15_local1 = RegisterMaterial( "cranked_back_2" )
	local self = LUI.UIElement.new()
	self.id = "crankedBombTimerHudIdContainerWrapper"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = -100,
		right = 0,
		top = 0,
		bottom = 0,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerEventHandler( "cod_caster_view_free", MBh.AnimateToState( "hidden", 250 ) )
	self:registerEventHandler( "cod_caster_view_player", MBh.AnimateToState( "default", 0 ) )
	local f15_local3 = Engine.UsingSplitscreenUpscaling()
	local f15_local4
	if f15_local3 then
		f15_local4 = 350
		if not f15_local4 then
		
		else
			local f15_local5
			if f15_local3 then
				f15_local5 = -100
				if not f15_local5 then
				
				else
					local f15_local6 = LUI.UIElement.new( {
						topAnchor = false,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = false,
						bottom = f15_local5,
						left = f15_local4,
						width = 256,
						height = 128,
						alpha = 0
					} )
					f15_local6.id = "crankedBombTimerHudId"
					f15_local6:registerAnimationState( "active", {
						alpha = 1
					} )
					f15_local6:registerOmnvarHandler( "ui_cranked_bomb_timer_end_milliseconds", f0_local6 )
					f15_local6:registerOmnvarHandler( "ui_cranked_bomb_timer_final_seconds", f0_local8 )
					f15_local6:registerEventHandler( "playerstate_client_changed", f0_local10 )
					local f15_local7 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
					f15_local7:registerAnimationState( "default", {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						height = 64,
						width = 200,
						top = 30,
						left = 30
					} )
					f15_local7:animateToState( "default" )
					f15_local7.id = "roundBG"
					local f15_local8 = LUI.UIImage.new()
					f15_local8.id = "cranked_warning_bg"
					f15_local8:registerAnimationState( "default", {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						material = f15_local1,
						alpha = 0
					} )
					f15_local8:animateToState( "default", 0 )
					f15_local8:registerAnimationState( "flashing", {
						alpha = 1
					} )
					local f15_local9 = LUI.UIText.new()
					f15_local9.id = "cranked_text"
					f15_local9:setText( Engine.Localize( "@MP_HORDE_ROUND_START_TIMER" ) )
					f15_local9:registerAnimationState( "default", {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = true,
						rightAnchor = true,
						bottom = -35,
						right = 0,
						height = CoD.TextSettings.BodyFont.Height,
						width = 256,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Center,
						red = Colors.yellow.r,
						green = Colors.yellow.g,
						blue = Colors.yellow.b,
						alpha = 1
					} )
					f15_local9:animateToState( "default", 0 )
					f15_local9:registerOmnvarHandler( "ui_cranked_bomb_timer_text", f0_local9 )
					local f15_local10 = LUI.UIText.new()
					f15_local10.id = "cranked_countdown_bg"
					f15_local10:setText( "8:88.8" )
					f15_local10:registerAnimationState( "default", {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 33,
						left = 30,
						height = CoD.TextSettings.BodyFont.Height,
						width = 128,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Right,
						red = Colors.white.r,
						green = Colors.white.g,
						blue = Colors.white.b,
						alpha = 0.15
					} )
					f15_local10:animateToState( "default", 0 )
					f15_local10:registerAnimationState( "flashing", {
						red = Colors.black.r,
						green = Colors.black.g,
						blue = Colors.black.b
					} )
					local f15_local11 = LUI.UICountdown.new( {} )
					f15_local11.id = "cranked_countdown"
					f15_local11:registerAnimationState( "default", {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 33,
						left = 30,
						height = CoD.TextSettings.BodyFont.Height,
						width = 128,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Right,
						red = Colors.white.r,
						green = Colors.white.g,
						blue = Colors.white.b,
						alpha = 1
					} )
					f15_local11:animateToState( "default", 0 )
					f15_local11:registerAnimationState( "flashing", {
						red = Colors.black.r,
						green = Colors.black.g,
						blue = Colors.black.b
					} )
					local f15_local12 = LUI.UIText.new()
					f15_local12.id = "cranked_readyup"
					f15_local12:setText( Engine.Localize( "@HORDE_INTERMISSION_READYUP" ) )
					f15_local12:setTextStyle( CoD.TextStyle.Shadowed )
					f15_local12:registerAnimationState( "default", {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 105,
						left = 35,
						width = 384,
						height = CoD.TextSettings.BodyFontSmall.Height + 3,
						font = CoD.TextSettings.BodyFontSmall.Font,
						alignment = LUI.Alignment.Left,
						red = Colors.white.r,
						green = Colors.white.g,
						blue = Colors.white.b,
						alpha = 0
					} )
					f15_local12:registerAnimationState( "active", {
						alpha = 1
					} )
					f15_local12:animateToState( "default", 0 )
					f15_local12:registerOmnvarHandler( "ui_horde_show_readyup", f0_local0 )
					f15_local12:registerEventHandler( "button_config_updated", f0_local0 )
					self:addElement( f15_local6 )
					f15_local6:addElement( f15_local7 )
					f15_local6:addElement( f15_local8 )
					f15_local6:addElement( f15_local9 )
					f15_local6:addElement( f15_local11 )
					f15_local6:addElement( f15_local12 )
					f15_local6:setUseMotion( true )
					return self
				end
			end
			f15_local5 = -200
		end
	end
	f15_local4 = 250
end

LUI.MenuBuilder.registerType( "timersHudDef", f0_local11 )
LUI.MenuBuilder.registerType( "crankedBombTimerHudDef", f0_local12 )
LockTable( _M )
