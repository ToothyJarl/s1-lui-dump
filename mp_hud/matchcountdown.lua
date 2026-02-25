local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
c = 0.67
ringSize = 128 * c
titleTextYOffset = -ringSize / 2 + 5
countdownTextYOffset = 4
tickStart = 250
tickEnd = 850
countdownStrings = {
	"MP_MATCH_STARTING_IN",
	"MP_MATCHSTARTING",
	"MP_OPPONENT_FORFEITING_IN",
	"HORDE_WAVE_STARTING_IN",
	"HORDE_WAVE_START",
	"MP_WAITING_FOR_PLAYERS",
	"LUA_MP_COMMON_INFECTED_COUNTDOWN"
}
function getCountdownString()
	local f1_local0 = Game.GetOmnvar( "ui_match_countdown_title" )
	if f1_local0 == 0 then
		return ""
	else
		assert( countdownStrings[f1_local0] )
		return Engine.Localize( countdownStrings[f1_local0] )
	end
end

function countdownRing()
	local f2_local0 = 10
	local self = LUI.UIImage.new( {
		material = RegisterMaterial( "match_countdown_bg" ),
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -ringSize / 2,
		height = ringSize,
		left = -ringSize / 2,
		width = ringSize,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.id = "countdownRing"
	self:animateToState( "hidden" )
	local f2_local2 = CoD.TextSettings.HudDigitsFont
	local f2_local3 = LUI.UIText.new( {
		font = f2_local2.Font,
		alignment = LUI.Alignment.Center,
		color = Swatches.MatchCountdown.Time,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = countdownTextYOffset - f2_local2.Height / 2,
		height = f2_local2.Height,
		left = 0,
		right = 0
	} )
	f2_local3.id = "countdownText"
	self:addElement( f2_local3 )
	for f2_local4 = 1, f2_local0, 1 do
		local f2_local7 = f2_local4
		local f2_local8 = LUI.UIImage.new( {
			material = RegisterMaterial( "match_countdown_ring" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			zRot = -1 * (f2_local7 - 1) * 360 / f2_local0,
			alpha = 0.25,
			scale = 0
		} )
		f2_local8:registerAnimationState( "intro", {
			scale = -1,
			alpha = 0
		} )
		f2_local8.id = "tick_" .. f2_local7
		f2_local8:registerEventHandler( "update_ticks", function ( element, event )
			assert( event.countdown )
			if not element.countdownValue or element.countdownValue < event.countdown then
				local f3_local0 = MBh.AnimateSequence( {
					{
						"intro",
						0
					},
					{
						"intro",
						50 * (f2_local7 - 1)
					},
					{
						"default",
						50,
						true,
						true
					}
				} )
				f3_local0( element, {} )
				element.countdownValue = event.countdown
			end
		end )
		local f2_local9 = LUI.UIImage.new( {
			material = RegisterMaterial( "match_countdown_ring_yellow" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			zRot = -1 * (f2_local7 - 1) * 360 / f2_local0,
			alpha = 0
		} )
		f2_local9:registerAnimationState( "visible", {
			alpha = 1
		} )
		f2_local9.id = "tickActive_" .. f2_local7
		f2_local9:registerEventHandler( "update_ticks", function ( element, event )
			assert( event.activeTicks )
			if f2_local7 <= event.activeTicks and not (element.countdownValue == event.countdown) then
				local f4_local0 = MBh.AnimateSequence( {
					{
						"visible",
						0
					},
					{
						"default",
						500
					}
				} )
				f4_local0( element, {} )
				element.countdownValue = event.countdown
			end
		end )
		self:addElement( f2_local8 )
		self:addElement( f2_local9 )
	end
	self:registerEventHandler( "refresh_countdown_anim", function ( element, event )
		local f5_local0 = 0
		if element.startTime then
			local f5_local1 = Game.GetTime() - element.startTime - tickStart
			if 0 < f5_local1 then
				f5_local0 = LUI.clamp( math.floor( 0.5 + f2_local0 * f5_local1 / (tickEnd - tickStart) ), 0, f2_local0 )
			end
		end
		element:processEvent( {
			name = "update_ticks",
			activeTicks = f5_local0,
			countdown = Game.GetOmnvar( "ui_match_countdown" )
		} )
	end )
	self.setValue = function ( f6_arg0, f6_arg1 )
		if 0 <= f6_arg1 then
			if not f6_arg0.timer then
				f6_arg0.timer = LUI.UITimer.new( 50, "refresh_countdown_anim" )
				f6_arg0.timer.id = "timer"
				self:addElement( f6_arg0.timer )
			end
			f6_arg0.startTime = Game.GetTime()
			f6_arg0:processEvent( {
				name = "refresh_countdown_anim"
			} )
			f2_local3:setText( f6_arg1 )
		else
			if f6_arg0.timer then
				f6_arg0.timer:close()
				f6_arg0.timer = nil
			end
			f6_arg0.startTime = nil
		end
	end
	
	return self
end

function matchCountdown()
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "matchCountdown"
	local f7_local1 = CoD.TextSettings.TitleFontSmall
	local f7_local2 = LUI.UIText.new( {
		font = f7_local1.Font,
		alignment = LUI.Alignment.Center,
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		bottom = titleTextYOffset,
		right = 0,
		height = f7_local1.Height
	} )
	f7_local2:registerAnimationState( "no_countdown", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		bottom = f7_local1.Height / 2,
		right = 0,
		height = f7_local1.Height
	} )
	f7_local2.id = "titleText"
	f7_local2:setTextStyle( CoD.TextStyle.ForceUpperCase )
	self:addElement( f7_local2 )
	local f7_local3 = countdownRing()
	self:addElement( f7_local3 )
	self:registerOmnvarHandler( "ui_match_countdown", function ( f8_arg0, f8_arg1 )
		f7_local3:setValue( f8_arg1.value )
	end )
	self:registerOmnvarHandler( "ui_match_countdown_title", function ( f9_arg0, f9_arg1 )
		f7_local2:setText( getCountdownString() )
	end )
	f7_local2:setText( getCountdownString() )
	local f7_local4 = function ( f10_arg0, f10_arg1 )
		if f10_arg1.value then
			f7_local3:animateToState( "default", 50 )
			f7_local2:animateToState( "default", 50 )
		else
			f7_local3:animateToState( "hidden", 50 )
			f7_local2:animateToState( "no_countdown", 50 )
		end
	end
	
	self:registerOmnvarHandler( "ui_match_countdown_toggle", f7_local4 )
	f7_local4( self, {
		value = Game.GetOmnvar( "ui_match_countdown_toggle" )
	} )
	return self
end

LUI.MenuBuilder.registerType( "matchCountdown", matchCountdown )
LockTable( _M )
