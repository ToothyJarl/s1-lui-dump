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

LUI.MenuBuilder.registerType( "boostHudDef", function ()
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
	self.id = "boostHudDefId"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerAnimationState( "inactive", {
		alpha = 0
	} )
	self:registerOmnvarHandler( "ui_border_warning_toggle", f0_local0 )
	local f2_local1 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		width = 128,
		height = 128,
		material = RegisterMaterial( "s1_out_of_bounds_warning_sign" )
	} )
	f2_local1.id = "boostHudWarningSign_id"
	local f2_local2 = LUI.UIImage.new( {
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
	f2_local2.id = "boostHudStips_id"
	local f2_local3 = LUI.UIText.new( {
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
	f2_local3.id = "boostHudMessage_id"
	f2_local3:setText( Engine.Localize( "@LUA_MP_COMMON_OUT_OF_BOUNDS_CAPS" ) )
	self:addElement( f2_local1 )
	self:addElement( f2_local2 )
	self:addElement( f2_local3 )
	return self
end )
LockTable( _M )
