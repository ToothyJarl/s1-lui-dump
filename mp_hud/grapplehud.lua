local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	if f1_arg1.value == 0 then
		f1_arg0:animateToState( "inactive", 300 )
	elseif f1_arg1.value == 1 then
		f1_arg0:animateToState( "active", 300 )
	end
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	if f2_arg1.value == 0 then
		f2_arg0:animateToState( "inactive", 200 )
	elseif f2_arg1.value == 2 then
		f2_arg0:animateToState( "active", 200 )
	end
end

f0_local2 = function ()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		width = 256,
		height = 240,
		scale = -0.4,
		alpha = 0
	} )
	self.id = "grappleHudDefId"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerAnimationState( "inactive", {
		alpha = 0
	} )
	self:registerOmnvarHandler( "ui_invalid_grapple", f0_local0 )
	local f3_local1 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		width = 128,
		height = 128,
		material = RegisterMaterial( "s1_out_of_bounds_warning_sign" )
	} )
	f3_local1.id = "grappleHudWarningSign_id"
	local f3_local2 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = 128,
		material = RegisterMaterial( "s1_out_of_bounds_strips" )
	} )
	f3_local2.id = "grappleHudStips_id"
	local f3_local3 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		bottom = -34,
		width = 1000,
		height = 60,
		font = CoD.TextSettings.TitleFont.Font,
		alignment = LUI.Alignment.Center,
		color = Swatches.HUD.Caution,
		glow = LUI.GlowState.None,
		alpha = 0.8
	} )
	f3_local3.id = "grappleHudMessage_id"
	f3_local3:setText( Engine.Localize( "@GRAPPLE_INVALID_SURFACE" ) )
	self:addElement( f3_local1 )
	self:addElement( f3_local2 )
	self:addElement( f3_local3 )
	return self
end

local f0_local3 = function ()
	local f4_local0
	if Engine.UsingSplitscreenUpscaling() then
		f4_local0 = -150
		if not f4_local0 then
		
		else
			local f4_local1 = 32
			local self = LUI.UIElement.new( {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				bottom = f4_local0,
				width = 400,
				height = 32,
				alpha = 0
			} )
			self.id = "grappleHudDef2Id"
			self:registerAnimationState( "active", {
				alpha = 1
			} )
			self:registerAnimationState( "inactive", {
				alpha = 0
			} )
			self:registerOmnvarHandler( "ui_invalid_grapple", f0_local1 )
			local f4_local3 = LUI.UIText.new( {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				left = 0,
				right = 0,
				height = CoD.TextSettings.HudMessageFont.Height,
				font = CoD.TextSettings.TitleFontLarge.Font,
				alignment = LUI.Alignment.Center,
				color = Swatches.HUD.Warning,
				alpha = 1
			} )
			f4_local3.id = "grappleTooFarMessage_id"
			f4_local3:setText( Engine.Localize( "@GRAPPLE_TOO_FAR" ) )
			local f4_local4 = LUI.UIImage.new( {
				width = 128,
				height = f4_local1,
				material = RegisterMaterial( "s1_dotted_background" ),
				color = Swatches.HUD.Warning,
				alpha = 1
			} )
			f4_local4.id = "grappleTooFarDots_id"
			local f4_local5 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur", {
				darker = true
			} )
			f4_local5.id = "grappleMessageBlur_id"
			f4_local5:registerAnimationState( "default", {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				height = f4_local1,
				left = 140,
				right = -140,
				alpha = 1
			} )
			f4_local5:animateToState( "default", 0 )
			local f4_local6 = LUI.UIImage.new( {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = -12,
				bottom = 12,
				left = 130,
				right = -130,
				alpha = 0.15,
				color = Swatches.HUD.Warning,
				material = RegisterMaterial( "s1_9slice_glow" )
			} )
			self:addElement( f4_local3 )
			self:addElement( f4_local4 )
			self:addElement( f4_local5 )
			self:addElement( f4_local6 )
			return self
		end
	end
	f4_local0 = -480
end

LUI.MenuBuilder.registerType( "grappleHudDef", f0_local2 )
LUI.MenuBuilder.registerType( "grappleHudDef2", f0_local3 )
LockTable( _M )
