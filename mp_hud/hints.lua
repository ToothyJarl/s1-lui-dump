local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 0.65
function orbitalCarePackageFailHintDef()
	local self = LUI.UIText.new( {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 162,
		left = -200,
		right = 200,
		height = CoD.TextSettings.TitleFontMediumLarge.Height,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMediumLarge.Font,
		alpha = 0
	} )
	self.id = "orbitalCarePackageFailHint"
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:setTextStyle( CoD.TextStyle.Shadowed )
	self:setText( Engine.Localize( "KILLSTREAKS_ORBITAL_CAREPACKAGE_FAIL" ) )
	self:registerOmnvarHandler( "ui_invalid_orbital_care_package", function ( f2_arg0, f2_arg1 )
		local f2_local0 = MBh.AnimateSequence( {
			{
				"visible",
				700
			},
			{
				"visible",
				300
			},
			{
				"default",
				1000
			}
		} )
		f2_local0( f2_arg0 )
	end )
	return self
end

function goliathFailHintDef()
	local self = LUI.UIText.new( {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 162,
		left = -200,
		right = 200,
		height = CoD.TextSettings.TitleFontMediumLarge.Height,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMediumLarge.Font,
		alpha = 0
	} )
	self.id = "goliathFailHint"
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:setTextStyle( CoD.TextStyle.Shadowed )
	self:setText( Engine.Localize( "KILLSTREAKS_GOLIATH_FAIL" ) )
	self:registerOmnvarHandler( "ui_invalid_goliath", function ( f4_arg0, f4_arg1 )
		local f4_local0 = MBh.AnimateSequence( {
			{
				"visible",
				700
			},
			{
				"visible",
				300
			},
			{
				"default",
				1000
			}
		} )
		f4_local0( f4_arg0 )
	end )
	return self
end

function mantleHintDef()
	local self = LUI.UIElement.new()
	self.id = "mantleHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGMantleHint, f0_local0, CoD.TextStyle.Shadowed )
	local f5_local1 = {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = Engine.IsZombiesMode() and -50 or -40,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	}
	if Engine.UsingSplitscreenUpscaling() then
		f5_local1.bottom = -20
	end
	self:registerAnimationState( "default", f5_local1 )
	self:animateToState( "default", 0 )
	return self
end

function cursorHintDef()
	local self = LUI.UIElement.new()
	self.id = "cursorHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGCursorHint, Engine.IsCurrentGen() and f0_local0 * 2 or f0_local0, CoD.TextStyle.Shadowed )
	local f6_local1 = {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -120,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = Engine.IsZombiesMode() and CoD.TextSettings.zmHeaderFont.Font or CoD.TextSettings.TitleFontSmall.Font,
		alpha = 0.75
	}
	if Engine.UsingSplitscreenUpscaling() then
		f6_local1.bottom = -60
	end
	self:registerAnimationState( "default", f6_local1 )
	self:animateToState( "default", 0 )
	return self
end

function invalidCmdHintDef()
	local self = LUI.UIElement.new()
	self.id = "invalidCmdHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGInvalidCmdHint, f0_local0, CoD.TextStyle.Shadowed )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 162,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMediumLarge.Font,
		alpha = 0.6
	} )
	self:animateToState( "default", 0 )
	return self
end

function spectatorControlsDef()
	local self = LUI.UIElement.new()
	self.id = "spectatorControlsId"
	local f8_local1 = CoD.TextStyle.Shadowed
	local f8_local2 = -20
	local f8_local3 = S1MenuDims.safe_area_horz
	local f8_local4 = false
	if Engine.IsZombiesMode() then
		f8_local1 = CoD.TextStyle.None
		f8_local2 = S1MenuDims.safe_area_vert + 24
		f8_local3 = S1MenuDims.safe_area_horz + 220
		f8_local4 = true
	end
	self:setupOwnerdraw( CoD.Ownerdraw.CGSpectatorControls, f0_local0, f8_local1 )
	self:registerAnimationState( "default", {
		topAnchor = f8_local4,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		top = f8_local2,
		left = f8_local3,
		height = 5,
		right = -S1MenuDims.safe_area_horz,
		alignment = CoD.OwnerdrawAlignment.TextTopLeft,
		font = CoD.TextSettings.TitleFontBold22.Font,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	return self
end

function breathHintDef()
	local self = LUI.UIElement.new()
	self.id = "breathHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGHoldBreathHint, f0_local0, CoD.TextStyle.Shadowed )
	local f9_local1 = {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -30,
		left = 0,
		right = 0,
		alignment = LUI.Alignment.Center,
		height = CoD.TextSettings.TitleFontMedium.Height,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	}
	if Engine.UsingSplitscreenUpscaling() then
		f9_local1.bottom = -20
	end
	self:registerAnimationState( "default", f9_local1 )
	self:animateToState( "default", 0 )
	return self
end

function varGrenadeHintDef()
	local self = LUI.UIElement.new()
	self.id = "varGrenadeHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGVarGrenadeHint, f0_local0, CoD.TextStyle.Shadowed )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 300,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	} )
	self:animateToState( "default", 0 )
	return self
end

function zoomHintDef()
	local self = LUI.UIElement.new()
	self.id = "zoomHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGChangeZoomHint, f0_local0, CoD.TextStyle.Shadowed )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 70,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	} )
	self:animateToState( "default", 0 )
	return self
end

function toggleHybridHintDef()
	local self = LUI.UIElement.new()
	self.id = "toggleHybridHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGToggleHybridHint, f0_local0, CoD.TextStyle.Shadowed )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 40,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	} )
	self:animateToState( "default", 0 )
	return self
end

function toggleThermalHintDef()
	local self = LUI.UIElement.new()
	self.id = "toggleThermalHintId"
	self:setupOwnerdraw( CoD.Ownerdraw.CGToggleThermalHint, f0_local0, CoD.TextStyle.Shadowed )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 40,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	} )
	self:animateToState( "default", 0 )
	return self
end

function DoubleTapHintDef()
	local self = LUI.UIText.new()
	self:setupOwnerdraw( CoD.Ownerdraw.CGDoubleTapDetonateHint, f0_local0, CoD.TextStyle.Shadowed )
	self.id = "DoubleTapHintId"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		top = 300,
		left = -32,
		right = 32,
		height = 64,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alpha = 0.6
	} )
	self:setTextStyle( CoD.TextStyle.Shadowed )
	self:animateToState( "default", 0 )
	return self
end

function hintsHudDef()
	local self = LUI.UIElement.new()
	self.id = "hintsContainerHudId"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true
	} )
	self:animateToState( "default", 0 )
	if not Engine.InFrontend() then
		self:addElement( mantleHintDef() )
		self:addElement( cursorHintDef() )
		self:addElement( invalidCmdHintDef() )
		self:addElement( toggleThermalHintDef() )
		self:addElement( orbitalCarePackageFailHintDef() )
		self:addElement( goliathFailHintDef() )
	end
	self:addElement( breathHintDef() )
	self:addElement( zoomHintDef() )
	self:addElement( toggleHybridHintDef() )
	self:addElement( varGrenadeHintDef() )
	self:addElement( DoubleTapHintDef() )
	return self
end

LUI.MenuBuilder.registerType( "hintsHudDef", hintsHudDef )
LockTable( _M )
