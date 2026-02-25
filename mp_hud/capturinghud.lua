local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function RefreshCaptureHudIconHandler( f1_arg0 )
	return function ( f2_arg0, f2_arg1 )
		local f2_local0 = Game.GetOmnvar( "ui_capture_icon" )
		local f2_local1 = false
		if MLG.IsMLGSpectator() and MLG.GetCurrentView() == MLG.Views.Free then
			f2_local1 = true
		end
		if f2_local0 == 0 or f2_local1 then
			f2_arg0:animateToState( "default", 50 )
			if f2_arg0.timer then
				f2_arg0.timer:close()
				f2_arg0.timer = nil
			end
		else
			assert( f1_arg0[f2_local0] )
			f2_arg0.icon:setImage( RegisterMaterial( f1_arg0[f2_local0] ) )
			f2_arg0:animateToState( "visible", 150 )
			f2_arg0.ring:animateToState( "visible", 250, false, true )
			if not f2_arg0.timer then
				f2_arg0.timer = LUI.UITimer.new( 100, "refresh_capture" )
				f2_arg0:addElement( f2_arg0.timer )
				f2_arg0:processEvent( {
					name = "refresh_capture"
				} )
			end
		end
	end
	
end

function captureHud( f3_arg0 )
	local f3_local0 = 90
	local f3_local1 = 90
	local f3_local2 = 24
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = GameX.IsSplitscreen() and -150 or -300,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0,
		scale = -1
	} )
	self:registerAnimationState( "visible", {
		alpha = 1,
		scale = 0
	} )
	self.id = "captureDomHudDef"
	local f3_local4 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -f3_local0 / 2,
		height = f3_local0,
		left = -f3_local0 / 2,
		width = f3_local0
	} )
	f3_local4.id = "icon"
	self:addElement( f3_local4 )
	local f3_local5 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -f3_local1 / 2,
		height = f3_local1,
		left = -f3_local1 / 2,
		width = f3_local1,
		scale = -1,
		alpha = 0
	} )
	f3_local5:registerAnimationState( "visible", {
		scale = 0,
		alpha = 1
	} )
	f3_local5.id = "ring"
	self:addElement( f3_local5 )
	for f3_local6 = 1, f3_local2, 1 do
		local f3_local9 = f3_local6
		local f3_local10 = LUI.UIImage.new( {
			material = RegisterMaterial( "anim_capture_white_tick" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			zRot = -1 * (f3_local9 - 1) * 360 / f3_local2,
			alpha = 0.2
		} )
		f3_local10:registerAnimationState( "active", {
			material = RegisterMaterial( "anim_capture_gold_tick" ),
			alpha = 1
		} )
		f3_local10.id = "tick_" .. f3_local9
		f3_local5:addElement( f3_local10 )
		f3_local10:registerEventHandler( "refresh_capture", function ( element, event )
			local f4_local0 = LUI.clamp( Game.GetOmnvar( "ui_capture_progress" ), 0, 1 )
			local f4_local1 = "default"
			if f3_local9 / f3_local2 <= f4_local0 then
				f4_local1 = "active"
			end
			if element.targetState ~= f4_local1 then
				element.targetState = f4_local1
				element:animateToState( f4_local1 )
			end
		end )
	end
	local f3_local6 = RefreshCaptureHudIconHandler( f3_arg0 )
	self:registerOmnvarHandler( "ui_capture_icon", f3_local6 )
	self:registerEventHandler( "view_change", f3_local6 )
	self:registerEventHandler( "playerstate_client_changed", f3_local6 )
	self.ring = f3_local5
	self.icon = f3_local4
	return self
end

f0_local0 = function ()
	return captureHud( {
		"anim_capture_a",
		"anim_capture_b",
		"anim_capture_c",
		"anim_contested"
	} )
end

f0_local1 = function ()
	return captureHud( {
		"anim_planting",
		"anim_defusing"
	} )
end

f0_local2 = function ()
	return captureHud( {
		"anim_capture"
	} )
end

local f0_local3 = function ()
	return captureHud( {
		"anim_defusing"
	} )
end

LUI.MenuBuilder.registerType( "captureHudTwar", f0_local2 )
LUI.MenuBuilder.registerType( "captureHudDomination", f0_local0 )
LUI.MenuBuilder.registerType( "captureHudSDSR", f0_local1 )
LUI.MenuBuilder.registerType( "captureHudZombies", f0_local3 )
LockTable( _M )
