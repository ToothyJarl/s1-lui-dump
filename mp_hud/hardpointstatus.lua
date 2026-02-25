local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function hardpointStatus()
	local f1_local0 = CoD.TextSettings.TitleFont.Font
	local f1_local1 = 22
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 170,
		bottom = 0,
		left = 0,
		right = 0,
		zRot = -1.5,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 0.8
	} )
	self:setUseMotion( true )
	self.id = "hardpointStatus"
	local f1_local3 = Engine.Localize( "LUA_MP_COMMON_HARDPOINT_STATUS" )
	local f1_local4 = LUI.UIText.new( {
		font = f1_local0,
		alignment = LUI.Alignment.Left,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 0,
		right = 0,
		height = f1_local1
	} )
	f1_local4.id = "statusText"
	f1_local4:setText( f1_local3 )
	self:addElement( f1_local4 )
	local f1_local5, f1_local6, f1_local7, f1_local8 = GetTextDimensions( f1_local3, f1_local0, f1_local1 )
	local f1_local9 = LUI.UICountdown.new( {} )
	f1_local9:registerAnimationState( "default", {
		font = f1_local0,
		alignment = LUI.Alignment.Left,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = f1_local7 + 10,
		top = 0,
		right = 0,
		height = f1_local1
	} )
	f1_local9:animateToState( "default", 0 )
	f1_local9.id = "countdown"
	self:addElement( f1_local9 )
	local f1_local10 = function ( f2_arg0, f2_arg1 )
		local f2_local0 = Game.GetOmnvar( "ui_hardpoint_timer" )
		if f2_local0 <= 0 then
			self:animateToState( "default" )
		else
			self:animateToState( "visible", 0 )
			f2_arg0:setEndTime( f2_local0 )
		end
	end
	
	f1_local9:registerOmnvarHandler( "ui_hardpoint_timer", f1_local10 )
	f1_local10( f1_local9 )
	return self
end

LUI.MenuBuilder.registerType( "hardpointStatus", hardpointStatus )
LockTable( _M )
