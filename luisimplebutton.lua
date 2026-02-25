local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
require( "LUI.LUISimpleText" )
function getPrimaryText( f1_arg0 )
	assert( f1_arg0:getChildById( "LUISimpleButton_primaryTextLabel" ), "Tried to setPrimaryText() on a button that doesn't have primary text!" )
	if f1_arg0.properties.primaryText.text then
		return f1_arg0.properties.primaryText.text
	else
		return f1_arg0.properties.text
	end
end

function setPrimaryText( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg0:getChildById( "LUISimpleButton_primaryTextLabel" )
	assert( f2_local0, "Tried to setPrimaryText() on a button that doesn't have primary text!" )
	f2_local0:setText( f2_arg1, f2_local0.properties )
	f2_arg0.properties.text = nil
	f2_arg0.properties.primaryText.text = f2_arg1
end

function setPrimarySkewAngleX( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0:getChildById( "LUISimpleButton_primaryTextLabel" )
	assert( f3_local0, "Tried to setPrimarySkewAngleX() on a button that doesn't have primary text!" )
	f3_local0:registerAnimationState( "set_skew_x", {
		skewAngleX = f3_arg1
	} )
	f3_local0:animateToState( "set_skew_x" )
	f3_arg0.properties.primaryText.skewAngleX = f3_arg1
end

function setSecondaryText( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg0:getChildById( "LUISimpleButton_secondaryTextLabel" )
	assert( f4_local0, "Tried to set secondary text on a button that doesn't have it!" )
	f4_local0:setText( f4_arg1, f4_local0.properties )
	f4_arg0.properties.secondaryText.text = f4_arg1
end

function setTertiaryText( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0:getChildById( "LUISimpleButton_tertiaryTextLabel" )
	assert( f5_local0, "Tried to set tertiary text on a button that doesn't have it!" )
	f5_local0:setText( f5_arg1, f5_local0.properties )
	f5_arg0.properties.tertiaryText.text = f5_arg1
end

function setBackgroundColor( f6_arg0, f6_arg1 )
	local f6_local0 = f6_arg0:getChildById( "LUISimpleButton_background" )
	assert( f6_local0, "Tried to set a background color on a button with no background!" )
	f6_local0:registerAnimationState( "colorChange", {
		color = f6_arg1
	} )
	f6_local0:animateToState( "colorChange", 0 )
	f6_arg0.properties.backgroundImageColor = f6_arg1
end

f0_local0 = function ( f7_arg0 )
	for f7_local3, f7_local4 in pairs( f7_arg0.primaryText ) do
		f7_arg0[f7_local3] = f7_local4
	end
	f7_arg0.primaryText = nil
	f7_arg0.secondaryText = nil
	f7_arg0.tertiaryText = nil
end

f0_local1 = function ( f8_arg0 )
	f8_arg0.text = nil
	for f8_local3, f8_local4 in pairs( f8_arg0.secondaryText ) do
		f8_arg0[f8_local3] = f8_local4
	end
	f8_arg0.primaryText = nil
	f8_arg0.secondaryText = nil
	f8_arg0.tertiaryText = nil
end

f0_local2 = function ( f9_arg0 )
	f9_arg0.text = nil
	for f9_local3, f9_local4 in pairs( f9_arg0.tertiaryText ) do
		f9_arg0[f9_local3] = f9_local4
	end
	f9_arg0.primaryText = nil
	f9_arg0.secondaryText = nil
	f9_arg0.tertiaryText = nil
end

local f0_local3 = function ( f10_arg0, f10_arg1, f10_arg2 )
	local f10_local0, f10_local1 = GetMaterialDimensions( f10_arg0.material )
	local f10_local2, f10_local3 = nil
	if f10_arg0.smartIconSizing then
		assert( not f10_arg0.width )
		local f10_local4 = GetTextDimensions
		local f10_local5 = f10_arg1.text
		if not f10_local5 then
			f10_local5 = f10_arg1.primaryText.text
		end
		local f10_local4, f10_local5, f10_local6 = f10_local4( f10_local5, f10_arg1.font.Font, f10_arg1.font.Height )
		local f10_local7, f10_local8, f10_local9 = GetTextDimensions( f10_arg1.secondaryText.text, f10_arg1.font.Font, f10_arg1.font.Height )
		local f10_local10 = nil
		if f10_local6 == 0 and f10_local9 == 0 then
			f10_local10 = 0
		elseif f10_local8 < f10_local5 then
			f10_local10 = f10_local5
		else
			f10_local10 = f10_local8
		end
		f10_local3 = f10_arg1.buttonHeight - f10_local10
		f10_local2 = f10_local0 * f10_local3 / f10_local1
		if f10_arg1.buttonWidth < f10_local2 then
			f10_local3 = f10_local3 * f10_arg1.buttonWidth / f10_local2
			f10_local2 = f10_arg1.buttonWidth
		end
	elseif f10_arg0.width then
		f10_local3 = f10_local1 / f10_local0 * f10_arg0.width
		f10_local2 = f10_arg0.width
	else
		f10_local3 = f10_local1
		f10_local2 = f10_local0
	end
	local f10_local4, f10_local5, f10_local6, f10_local7 = nil
	if f10_arg0.horizontalAlignment ~= LUI.HorizontalAlignment.Left and f10_arg0.horizontalAlignment ~= LUI.HorizontalAlignment.Full then
		f10_local4 = false
	else
		f10_local4 = true
	end
	if f10_arg0.horizontalAlignment ~= LUI.HorizontalAlignment.Right and f10_arg0.horizontalAlignment ~= LUI.HorizontalAlignment.Full then
		f10_local5 = false
	else
		f10_local5 = true
	end
	if f10_arg0.verticalAlignment ~= LUI.VerticalAlignment.Top and f10_arg0.verticalAlignment ~= LUI.VerticalAlignment.Full then
		f10_local6 = false
	else
		f10_local6 = true
	end
	if f10_arg0.verticalAlignment ~= LUI.VerticalAlignment.Bottom and f10_arg0.verticalAlignment ~= LUI.VerticalAlignment.Full then
		f10_local7 = false
	else
		f10_local7 = true
	end
	local f10_local8, f10_local9, f10_local10, f10_local11 = nil
	f10_local8 = f10_arg0.horizontalIndent
	f10_local9 = f10_arg0.horizontalIndent
	if f10_arg0.horizontalAlignment == LUI.HorizontalAlignment.Right then
		f10_local8 = f10_local8 - f10_local2
	elseif f10_arg0.horizontalAlignment == LUI.HorizontalAlignment.Center then
		f10_local8 = f10_local8 - f10_local2 / 2
		f10_local9 = f10_local9 + f10_local2 / 2
	else
		f10_local9 = f10_local9 + f10_local2
	end
	f10_local10 = f10_arg0.verticalIndent
	f10_local11 = f10_arg0.verticalIndent
	if f10_arg0.verticalAlignment == LUI.VerticalAlignment.Bottom then
		f10_local10 = f10_local10 - f10_local3
	elseif f10_arg0.verticalAlignment == LUI.VerticalAlignment.Middle then
		f10_local10 = f10_local10 - f10_local3 / 2
		f10_local11 = f10_local11 + f10_local3 / 2
	else
		f10_local11 = f10_local11 + f10_local3
	end
	f10_arg2[#f10_arg2 + 1] = {
		type = "UIImage",
		id = "LUISimpleButton_icon",
		states = {
			default = {
				material = f10_arg0.material,
				horizontalAlignment = f10_arg0.horizontalAlignment,
				leftAnchor = f10_local4,
				rightAnchor = f10_local5,
				left = f10_local8,
				right = f10_local9,
				verticalAlignment = f10_arg0.verticalAlignment,
				topAnchor = f10_local6,
				bottomAnchor = f10_local7,
				top = f10_local10,
				bottom = f10_local11,
				alpha = f10_arg0.alpha
			}
		}
	}
end

function LUISimpleButton()
	return {
		type = "UISimpleButtonInternals",
		id = "LUISimpleButton",
		properties = {
			horizontalAlignment = LUI.HorizontalAlignment.Left,
			horizontalIndent = 0,
			verticalAlignment = LUI.VerticalAlignment.Top,
			verticalIndent = 0,
			font = CoD.TextSettings.BodyFont,
			defaultColors = Colors.cac_item_text,
			focusColors = Colors.cac_focus_text,
			highlightColors = Colors.frontend_hilite,
			focusHighlightColors = Colors.frontend_hilite_focused,
			lowlightColors = Colors.frontend_lowlite,
			focusLowlightColors = Colors.frontend_lowlite_focused,
			primaryText = {
				horizontalIndent = 5,
				verticalIndent = 0
			},
			secondaryText = {
				horizontalAlignment = LUI.HorizontalAlignment.Right,
				horizontalIndent = 5,
				verticalAlignment = LUI.VerticalAlignment.Top,
				verticalIndent = 0,
				defaultColors = Colors.cac_label_text
			},
			tertiaryText = {
				horizontalAlignment = LUI.HorizontalAlignment.Right,
				horizontalIndent = 5,
				verticalAlignment = LUI.VerticalAlignment.Bottom,
				verticalIndent = 0,
				defaultColors = Colors.cac_label_text
			},
			backgroundImageMaterial = "box_white_gradient_fade",
			backgroundImageColor = Colors.cac_button,
			focusImageMaterial = "btn_cas_fill_f",
			focusImageColor = Colors.cac_button_focus,
			primaryIcon = {
				horizontalAlignment = LUI.HorizontalAlignment.Center,
				horizontalIndent = 0,
				verticalAlignment = LUI.VerticalAlignment.Bottom,
				verticalIndent = 0,
				alpha = 1
			},
			secondaryIcon = {
				horizontalAlignment = LUI.HorizontalAlignment.Left,
				horizontalIndent = 0,
				verticalAlignment = LUI.VerticalAlignment.Bottom,
				verticalIndent = 0,
				alpha = 1
			}
		},
		childrenFeeder = LUISimpleButtonChildrenFeeder,
		states = {
			default = {
				fromProperties = {
					leftAnchor = "leftAnchor",
					rightAnchor = "rightAnchor",
					topAnchor = "topAnchor",
					bottomAnchor = "bottomAnchor",
					left = "left",
					right = "right",
					top = "top",
					bottom = "bottom"
				}
			}
		}
	}
end

function LUISimpleButtonChildrenFeeder( f12_arg0 )
	local f12_local0 = {}
	if f12_arg0.backgroundImageMaterial then
		assert( f12_arg0.backgroundImageColor )
		f12_local0[#f12_local0 + 1] = {
			type = "UIImage",
			id = "LUISimpleButton_background",
			states = {
				default = {
					material = RegisterMaterial( f12_arg0.backgroundImageMaterial ),
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					color = f12_arg0.backgroundImageColor,
					alpha = 1
				}
			}
		}
	end
	if f12_arg0.focusImageMaterial then
		assert( f12_arg0.focusImageColor )
		f12_local0[#f12_local0 + 1] = {
			type = "UIImage",
			id = "LUISimpleButton_focusImage",
			states = {
				default = {
					material = RegisterMaterial( f12_arg0.focusImageMaterial ),
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					color = f12_arg0.focusImageColor,
					alpha = 0
				},
				visual_unfocused = {
					alpha = 0
				},
				visual_focused = {
					alpha = 1
				}
			},
			handlers = {
				visual_focused = MBh.AnimateToState( "visual_focused", 0 ),
				visual_unfocused = MBh.AnimateToState( "visual_unfocused", 0 )
			}
		}
	end
	if f12_arg0.border then
		f12_local0[#f12_local0 + 1] = {
			type = "UIImage",
			id = "LUISimpleButton_topBorder",
			states = {
				default = {
					material = RegisterMaterial( "btn_cas_top" ),
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					height = 20,
					color = Colors.cac_border
				}
			}
		}
		f12_local0[#f12_local0 + 1] = {
			type = "UIImage",
			id = "LUISimpleButton_sideBorder",
			states = {
				default = {
					material = RegisterMaterial( "btn_cas_mid" ),
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					top = 20,
					color = Colors.cac_border
				}
			}
		}
	end
	if f12_arg0.text ~= nil or f12_arg0.primaryText.text ~= nil then
		f12_local0[#f12_local0 + 1] = {
			type = "UISimpleText",
			id = "LUISimpleButton_primaryTextLabel",
			propertiesPostFeeder = f0_local0
		}
	end
	if f12_arg0.secondaryText.text ~= nil then
		f12_local0[#f12_local0 + 1] = {
			type = "UISimpleText",
			id = "LUISimpleButton_secondaryTextLabel",
			propertiesPostFeeder = f0_local1
		}
	end
	if f12_arg0.tertiaryText.text ~= nil then
		f12_local0[#f12_local0 + 1] = {
			type = "UISimpleText",
			id = "LUISimpleButton_tertiaryTextLabel",
			propertiesPostFeeder = f0_local2
		}
	end
	if f12_arg0.primaryIcon ~= nil then
		if f12_arg0.icon ~= nil and type( f12_arg0.primaryIcon ) == "table" then
			assert( type( f12_arg0.icon ~= "table" ), "Someone accidentally specified an icon table, did you mean primaryIcon instead?" )
			f12_arg0.primaryIcon.material = f12_arg0.icon
			f12_arg0.icon = nil
		end
		if f12_arg0.primaryIcon.material ~= nil then
			f0_local3( f12_arg0.primaryIcon, f12_arg0, f12_local0 )
		end
	end
	if f12_arg0.secondaryIcon ~= nil and f12_arg0.secondaryIcon.material ~= nil then
		f0_local3( f12_arg0.secondaryIcon, f12_arg0, f12_local0 )
	end
	return f12_local0
end

LUI.MenuBuilder.registerNewDef( "UISimpleButton", LUISimpleButton )
LockTable( _M )
