local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( "Registering " .. _NAME )
LUI.ButtonDescText = {}
LUI.ButtonDescText.Font = CoD.TextSettings.BodyFont18
LUI.ButtonDescText.new = function ( f1_arg0, f1_arg1 )
	if not f1_arg1 then
		f1_arg1 = {}
	end
	local f1_local0 = LUI.ButtonDescText.Font
	local f1_local1 = 10
	local self = LUI.UIElement.new()
	self.id = "generic_button_desc_text_id"
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		bottom = f1_local0.Height
	} )
	self:animateToState( "default" )
	local f1_local3 = LUI.UIText.new()
	f1_local3.id = "desc_text"
	f1_local3:registerAnimationState( "default", {
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		font = f1_local0.Font,
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = f1_local1,
		right = -f1_local1,
		red = Colors.primary_text_color.r,
		green = Colors.primary_text_color.g,
		blue = Colors.primary_text_color.b,
		alpha = 1
	} )
	f1_local3:animateToState( "default" )
	f1_local3:registerEventHandler( "set_button_info_text", function ( element, event )
		if event.text then
			element:setText( event.text )
		end
	end )
	self:addElement( f1_local3 )
	return self
end

LUI.ButtonDescText.build = function ( f3_arg0, f3_arg1, f3_arg2 )
	return LUI.ButtonDescText.new( f3_arg0, f3_arg1 )
end

LUI.MenuBuilder.registerType( "button_desc_text", LUI.ButtonDescText.build )
LockTable( _M )
