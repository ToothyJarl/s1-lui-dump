local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
exoRebootStrings = {
	"MP_EMP_REBOOTING",
	"LUA_MP_COMMON_HUD_REBOOTING"
}
ExoRebootTypes = {
	emp = 1,
	systemHack = 2
}
function exoRebootInternal()
	local f1_local0 = 70
	if MLG.IsMLGSpectator() then
		f1_local0 = 200
	end
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -f1_local0,
		height = 0,
		left = 0,
		right = 0
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.id = "exoReboot"
	local f1_local2 = function ( f2_arg0, f2_arg1 )
		local f2_local0 = ""
		if exoRebootStrings[f2_arg1] then
			f2_local0 = Engine.Localize( exoRebootStrings[f2_arg1] )
		end
		f2_arg0:setText( f2_local0 )
	end
	
	local f1_local3 = CoD.TextSettings.BodyFont
	local f1_local4 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 0,
		right = 0,
		height = f1_local3.Height,
		alignment = LUI.Alignment.Center,
		font = f1_local3.Font
	} )
	f1_local4.id = "titleText"
	f1_local4:setTextStyle( CoD.TextStyle.Shadowed )
	f1_local4:registerOmnvarHandler( "ui_exo_reboot_text", function ( f3_arg0, f3_arg1 )
		f1_local2( f3_arg0, f3_arg1.value )
	end )
	f1_local2( f1_local4, Game.GetOmnvar( "ui_exo_reboot_text" ) )
	self:addElement( f1_local4 )
	local f1_local5 = LUI.MenuBuilder.BuildRegisteredType( "progressBar" )
	f1_local5:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = f1_local3.Height + 5,
		right = 0,
		height = 0
	} )
	f1_local5:animateToState( "default" )
	self:addElement( f1_local5 )
	self:registerEventHandler( "update_end_time", function ( element, event )
		f1_local5:completeIn( event.value - Game.GetTime() )
	end )
	self:registerEventHandler( "fold", function ( element, event )
		f1_local5:fold()
	end )
	self:registerEventHandler( "folded", function ( element, event )
		self:dispatchEventToParent( {
			name = "instance_folded"
		} )
	end )
	return self
end

function exoRebootGlitch()
	local f7_local0 = Game.GetOmnvar( "ui_exo_reboot_end_time" ) - Game.GetTime()
	local f7_local1 = 32
	local f7_local2 = 32
	local f7_local3 = 256
	local f7_local4 = 128
	local f7_local5 = CoD.TextSettings.BodyFont
	local f7_local6 = -175
	local f7_local7 = 440
	local f7_local8 = 40
	local f7_local9 = math.floor( f7_local0 * 0.85 )
	local f7_local10 = 32
	local f7_local11 = 0
	if Engine.UsingSplitscreenUpscaling() then
		f7_local11 = -0.3
	end
	local f7_local12 = {
		{
			"default",
			0
		},
		{
			"default",
			f7_local10
		},
		{
			"visible",
			0
		},
		{
			"visible",
			f7_local10
		},
		{
			"default",
			0
		},
		{
			"default",
			f7_local10
		},
		{
			"visible",
			0
		},
		{
			"visible",
			f7_local10
		},
		{
			"default",
			0
		}
	}
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		scale = f7_local11
	} )
	self.id = "exoRebootGlitchContainer_id"
	local f7_local14 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f7_local3,
		height = f7_local4,
		material = RegisterMaterial( "medal_glitch_default" ),
		scale = 1,
		alpha = 1
	} )
	f7_local14.id = "exoRebootGlitch_id"
	f7_local14:registerAnimationState( "blank", {} )
	local f7_local15 = nil
	if Engine.IsCurrentGen() then
		f7_local15 = "ui_hud_glitch_skull_intro_32"
		local f7_local16 = nil
		for f7_local17 = 1, f7_local1, 1 do
			if f7_local17 % 2 ~= 0 then
				f7_local16 = 0
			else
				f7_local16 = f7_local17 / f7_local1
			end
			f7_local14:registerAnimationState( "intro_" .. tostring( f7_local17 - 1 ), {
				material = RegisterMaterial( f7_local15 ),
				alpha = f7_local16
			} )
		end
	else
		for f7_local16 = 0, f7_local1 - 1, 1 do
			f7_local14:registerAnimationState( "intro_" .. f7_local16, {
				material = RegisterMaterial( "ui_hud_glitch_skull_intro_" .. string.format( "%02d", f7_local16 + 1 ) )
			} )
		end
	end
	local f7_local16 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = f7_local6,
		width = f7_local7,
		height = f7_local8,
		alpha = 0
	} )
	f7_local16.id = "exoRebootGlitchMessage_id"
	f7_local16:registerAnimationState( "visible", {
		alpha = 1
	} )
	f7_local16:registerEventHandler( "animate_in", MBh.AnimateToState( "visible", 0 ) )
	f7_local16:registerEventHandler( "animate_out", MBh.AnimateSequence( f7_local12 ) )
	local f7_local17 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		material = RegisterMaterial( "white" ),
		color = Colors.black,
		alpha = 0.5
	} )
	f7_local17.id = "exoRebootGlitchMessageBG_id"
	local f7_local18 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -30,
		left = 0,
		right = 0,
		height = f7_local5.Height,
		font = f7_local5.Font,
		alignment = LUI.Alignment.Center,
		color = Swatches.HUD.Warning,
		glow = LUI.GlowState.ElementColor,
		alpha = 0
	} )
	f7_local18.id = "exoRebootGlitchMessageWarningText_id"
	f7_local18:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f7_local18:setText( Engine.Localize( "@KILLSTREAKS_SYSTEM_HACK_WARNING" ) )
	f7_local18:registerAnimationState( "visible", {
		alpha = 1
	} )
	f7_local18:registerEventHandler( "animate_in", MBh.AnimateLoop( {
		{
			"visible",
			0
		},
		{
			"default",
			250
		},
		{
			"visible",
			250
		}
	} ) )
	local f7_local19 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		font = f7_local5.Font,
		alignment = LUI.Alignment.Center,
		color = Swatches.HUD.Warning,
		glow = LUI.GlowState.ElementColor,
		alpha = 0
	} )
	f7_local19.id = "exoRebootGlitchMessageSystemHackText_id"
	f7_local19:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f7_local19:setText( Engine.Localize( "@KILLSTREAKS_SYSTEM_HACK_SYSTEM_HACKED" ) )
	f7_local19:registerAnimationState( "visible", {
		alpha = 1
	} )
	f7_local19:registerAnimationState( "dimmed", {
		alpha = 0.25
	} )
	f7_local19:registerEventHandler( "animate_in", MBh.AnimateLoop( {
		{
			"visible",
			0
		},
		{
			"dimmed",
			500
		},
		{
			"visible",
			500
		}
	} ) )
	local f7_local20 = LUI.UITimer.new( f7_local9, "animate_out" )
	f7_local20.id = "exoRebootGlitchTimer_id"
	self:addElement( f7_local20 )
	self:addElement( f7_local14 )
	self:addElement( f7_local16 )
	f7_local16:addElement( f7_local17 )
	f7_local16:addElement( f7_local18 )
	f7_local16:addElement( f7_local19 )
	self:registerEventHandler( "animate_in", function ( element, event )
		local f8_local0 = {}
		for f8_local1 = 0, f7_local1 - 1, 1 do
			table.insert( f8_local0, {
				"intro_" .. f8_local1,
				25
			} )
		end
		table.insert( f8_local0, {
			"blank",
			150
		} )
		for f8_local1 = 0, f7_local2 - 1, 1 do
			table.insert( f8_local0, {
				"intro_" .. f7_local2 - 1 - f8_local1,
				25
			} )
		end
		table.insert( f8_local0, {
			"default",
			0
		} )
		local f8_local1 = MBh.AnimateSequence( f8_local0 )
		f8_local1( f7_local14, {} )
	end )
	self:registerEventHandler( "animate_out", function ( element, event )
		f7_local20:close()
		element:dispatchEventToChildren( event )
	end )
	return self
end

function exoReboot()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "exoReboot"
	local f10_local1 = function ()
		if self.exoReboot then
			self.exoReboot:close()
			self.exoReboot = nil
		end
		if self.exoRebootGlitch then
			self.exoRebootGlitch:close()
			self.exoRebootGlitch = nil
		end
	end
	
	local f10_local2 = function ( f12_arg0, f12_arg1 )
		local f12_local0 = Game.GetOmnvar( "ui_exo_reboot_end_time" )
		if f12_local0 > 0 then
			if not self.exoReboot then
				self.exoReboot = exoRebootInternal()
				self:addElement( self.exoReboot )
				if Game.GetOmnvar( "ui_exo_reboot_type" ) == ExoRebootTypes.systemHack then
					self.exoRebootGlitch = exoRebootGlitch()
					self:addElement( self.exoRebootGlitch )
				end
			end
			self.exoReboot.endTime = f12_local0
			self.exoReboot:processEvent( {
				name = "update_end_time",
				value = f12_local0
			} )
			if self.exoRebootGlitch then
				self.exoRebootGlitch:processEvent( {
					name = "animate_in",
					dispatchChildren = true
				} )
			end
		elseif self.exoReboot then
			if self.exoReboot.endTime <= (f12_arg1.timeModified or 0) then
				self.exoReboot:processEvent( {
					name = "fold"
				} )
			else
				f10_local1()
			end
		end
	end
	
	self:registerEventHandler( "instance_folded", f10_local1 )
	self:registerEventHandler( "playerstate_client_changed", f10_local2 )
	self:registerOmnvarHandler( "ui_exo_reboot_end_time", f10_local2 )
	f10_local2( self, {} )
	return self
end

LUI.MenuBuilder.registerType( "exoReboot", exoReboot )
LockTable( _M )
