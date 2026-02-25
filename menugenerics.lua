local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( "Registering " .. _NAME )
f0_local0 = CoD.TextSettings.TitleFontSmall
if Engine.IsZombiesMode() then
	f0_local0 = CoD.TextSettings.zmBodyFont
end
function default_action( f1_arg0, f1_arg1 )
	
end

function generic_button_items()
	return {
		type = "UIElement",
		id = "generic_button_items_default_id",
		properties = {
			text = "",
			button_text_alignment = LUI.Alignment.Right,
			button_text_indent = 0
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		},
		children = {
			{
				type = "UIImage",
				id = "generic_button_items_focus_icon",
				states = {
					default = {
						material = RegisterMaterial( "btn_00b_rtcap_f" ),
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = -90,
						right = 8,
						top = 0,
						bottom = 6,
						alpha = 0
					},
					button_over = {
						alpha = 1
					}
				},
				handlers = {
					button_over = MBh.AnimateToState( "button_over", 1 ),
					button_up = MBh.AnimateToState( "default", 0 ),
					button_over_disable = MBh.AnimateToState( "default", 0 ),
					button_disable = MBh.AnimateToState( "default", 0 )
				}
			},
			{
				type = "UIImage",
				id = "generic_button_items_focus_image",
				states = {
					default = {
						material = RegisterMaterial( "btn_00_mid_f" ),
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = -90,
						top = 0,
						bottom = 6,
						alpha = 0
					},
					button_over = {
						alpha = 1
					},
					dim = {
						red = 0.8,
						green = 0.8,
						blue = 0.8,
						alpha = 1
					},
					brite = {
						red = 1,
						green = 1,
						blue = 1,
						alpha = 1
					}
				},
				children = {
					{
						type = "UIImage",
						id = "generic_button_items_end_cap",
						states = {
							default = {
								material = RegisterMaterial( "btn_00b_rtcap_overlay_f" ),
								leftAnchor = false,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = true,
								left = 0,
								right = 62,
								top = 0,
								bottom = 0,
								alpha = 0
							},
							dim1 = {
								red = 0.8,
								green = 0.8,
								blue = 0.8,
								alpha = 1
							},
							brite1 = {
								red = 1,
								green = 1,
								blue = 1,
								alpha = 1
							}
						},
						handlers = {
							button_over = MBh.AnimateLoop( {
								{
									"dim1",
									1
								},
								{
									"brite1",
									800
								},
								{
									"dim1",
									800
								}
							} ),
							button_up = MBh.AnimateToState( "default" ),
							button_over_disable = MBh.AnimateLoop( {
								{
									"dim1",
									1
								},
								{
									"brite1",
									800
								},
								{
									"dim1",
									800
								}
							} ),
							button_disable = MBh.AnimateToState( "default" )
						}
					}
				},
				handlers = {
					button_over = MBh.AnimateLoop( {
						{
							"dim",
							1
						},
						{
							"brite",
							800
						},
						{
							"dim",
							800
						}
					} ),
					button_up = MBh.AnimateToState( "default" ),
					button_over_disable = MBh.AnimateLoop( {
						{
							"dim",
							1
						},
						{
							"brite",
							800
						},
						{
							"dim",
							800
						}
					} ),
					button_disable = MBh.AnimateToState( "default", 0 )
				}
			},
			{
				type = "UIText",
				id = "generic_button_items_label_text",
				properties = {
					text = MBh.Property( "text" ),
					button_text_indent = MBh.Property( "button_text_indent" ),
					button_text_size = 24,
					button_text_alignment = MBh.Property( "button_text_alignment" )
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						left = MBh.Property( "button_text_indent" ),
						right = -50,
						top = -0.5 * CoD.TextSettings.TitleFontSmall.Height,
						bottom = 0.5 * CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = MBh.Property( "button_text_alignment" ),
						red = Colors.cac_label_text.r,
						green = Colors.cac_label_text.g,
						blue = Colors.cac_label_text.b,
						alpha = 1,
						glow = LUI.GlowState.None
					},
					over = {
						red = Colors.cac_focus_text.r,
						green = Colors.cac_focus_text.g,
						blue = Colors.cac_focus_text.b,
						alpha = 1,
						glow = LUI.GlowState.Orange
					},
					disabled = {
						red = Colors.cac_label_text.r,
						green = Colors.cac_label_text.g,
						blue = Colors.cac_label_text.b,
						alpha = 0.25,
						glow = LUI.GlowState.None
					}
				},
				handlers = {
					button_over = MBh.AnimateToState( "over" ),
					button_up = MBh.AnimateToState( "default" ),
					button_over_disable = MBh.AnimateToState( "over" ),
					button_disable = MBh.AnimateToState( "disabled", 0 )
				}
			}
		}
	}
end

function ingame_generic_button_items( menu, controller )
	local self = LUI.UIElement.new()
	self.id = "generic_button_items_default_id"
	self.properties = {}
	if controller.text then
		self.properties.text = controller.text
	else
		self.properties.text = ""
	end
	if controller.button_text_alignment then
		self.properties.button_text_alignment = controller.button_text_alignment
	else
		self.properties.button_text_alignment = LUI.Alignment.Right
	end
	if controller.button_text_indent then
		self.properties.button_text_indent = controller.button_text_indent
	else
		self.properties.button_text_indent = 0
	end
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0
	} )
	self:animateToState( "default" )
	local f3_local1 = LUI.UIImage.new()
	f3_local1.id = "generic_button_items_focus_icon"
	f3_local1:registerAnimationState( "default", {
		material = RegisterMaterial( "btn_00b_rtcap_f" ),
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = -25,
		right = 72,
		top = 0,
		bottom = 6,
		alpha = 0
	} )
	f3_local1:animateToState( "default" )
	f3_local1:registerAnimationState( "button_over", {
		alpha = 1
	} )
	local f3_local2 = MBh.AnimateToState( "default", 0 )
	f3_local1:registerEventHandler( "button_over", MBh.AnimateToState( "button_over", 1 ) )
	f3_local1:registerEventHandler( "button_up", f3_local2 )
	f3_local1:registerEventHandler( "button_over_disable", f3_local2 )
	f3_local1:registerEventHandler( "button_disable", f3_local2 )
	self:addElement( f3_local1 )
	local f3_local3 = LUI.UIImage.new()
	f3_local3.id = "generic_button_items_focus_image"
	f3_local3:registerAnimationState( "default", {
		material = RegisterMaterial( "btn_00_mid_f" ),
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = -25,
		top = 0,
		bottom = 6,
		alpha = 0
	} )
	f3_local3:animateToState( "default" )
	f3_local3:registerAnimationState( "button_over", {
		alpha = 0
	} )
	f3_local3:registerAnimationState( "dim", {
		red = 0.8,
		green = 0.8,
		blue = 0.8,
		alpha = 10
	} )
	f3_local3:registerAnimationState( "brite", {
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	} )
	local f3_local4 = MBh.AnimateLoop( {
		{
			"dim",
			1
		},
		{
			"brite",
			800
		},
		{
			"dim",
			800
		}
	} )
	f3_local3:registerEventHandler( "button_over", f3_local4 )
	f3_local3:registerEventHandler( "button_up", f3_local2 )
	f3_local3:registerEventHandler( "button_over_disable", f3_local4 )
	f3_local3:registerEventHandler( "button_disable", f3_local2 )
	self:addElement( f3_local3 )
	local f3_local5 = LUI.UIImage.new()
	f3_local5.id = "generic_button_items_end_cap"
	f3_local5:registerAnimationState( "default", {
		material = RegisterMaterial( "btn_00b_rtcap_overlay_f" ),
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 60,
		top = 0,
		bottom = 0,
		alpha = 0
	} )
	f3_local5:animateToState( "default" )
	f3_local5:registerAnimationState( "dim1", {
		red = 0.8,
		green = 0.8,
		blue = 0.8,
		alpha = 1
	} )
	f3_local5:registerAnimationState( "brite1", {
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	} )
	local f3_local6 = MBh.AnimateLoop( {
		{
			"dim1",
			1
		},
		{
			"brite1",
			800
		},
		{
			"dim1",
			800
		}
	} )
	f3_local5:registerEventHandler( "button_over", f3_local6 )
	f3_local5:registerEventHandler( "button_up", f3_local2 )
	f3_local5:registerEventHandler( "button_over_disable", f3_local6 )
	f3_local5:registerEventHandler( "button_disable", f3_local2 )
	f3_local3:addElement( f3_local5 )
	local f3_local7 = LUI.UIText.new()
	f3_local7.id = "generic_button_items_label_text"
	f3_local7:setText( self.properties.text )
	f3_local7:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = self.properties.button_text_indent,
		right = -50,
		top = 2,
		bottom = 24,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = self.properties.button_text_alignment,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1,
		glow = LUI.GlowState.None
	} )
	f3_local7:animateToState( "default" )
	f3_local7:registerAnimationState( "over", {
		red = Colors.cac_focus_text.r,
		green = Colors.cac_focus_text.g,
		blue = Colors.cac_focus_text.b,
		alpha = 1,
		glow = LUI.GlowState.Orange
	} )
	f3_local7:registerAnimationState( "disabled", {
		red = Colors.cac_label_text.r,
		green = Colors.cac_label_text.g,
		blue = Colors.cac_label_text.b,
		alpha = 0.5,
		glow = LUI.GlowState.None
	} )
	f3_local7:registerEventHandler( "button_over", MBh.AnimateToState( "over" ) )
	f3_local7:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
	f3_local7:registerEventHandler( "button_over_disable", MBh.AnimateToState( "over" ) )
	f3_local7:registerEventHandler( "button_disable", MBh.AnimateToState( "disabled", 0 ) )
	self:addElement( f3_local7 )
	return self
end

function ingame_generic_button()
	return {
		type = "UIButton",
		focusable = true,
		properties = {
			text = "",
			button_height = GenericButtonDims.button_height,
			button_text_alignment = LUI.Alignment.Right,
			button_text_indent = 25,
			button_action_func = default_action
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = MBh.Property( "button_height" )
			}
		},
		handlers = {
			button_action = MBh.Property( "button_action_func" )
		},
		children = {
			{
				type = "ingame_generic_button_items",
				properties = {
					text = MBh.Property( "text" ),
					button_text_indent = MBh.Property( "button_text_indent" ),
					button_text_alignment = MBh.Property( "button_text_alignment" )
				}
			}
		}
	}
end

function InputFieldOpensVirtualKeyboard( f5_arg0 )
	return Engine.IsConsoleGame() or f5_arg0
end

function InputFieldAction( f6_arg0, f6_arg1 )
	local f6_local0 = Engine.GetDvarString( f6_arg0.properties.dvar_hook )
	local f6_local1
	if not Engine.IsConsoleGame() and not f6_arg1.mouse then
		f6_local1 = not f6_arg1.keyboard
	else
		f6_local1 = false
	end
	f6_arg0.properties.isPCGamepad = f6_local1
	if InputFieldOpensVirtualKeyboard( f6_local1 ) then
		f6_arg0.properties.active = true
		local f6_local2 = Engine.OpenScreenKeyboard
		local f6_local3 = f6_arg1.controller
		if not f6_local3 then
			f6_local3 = Engine.GetFirstActiveController()
		end
		local f6_local4 = f6_arg0.properties.field_name
		if f6_local0 then
			local f6_local5 = f6_local0
		end
		f6_local2( f6_local3, f6_local4, f6_local5 or "", f6_arg0.properties.max_length, f6_arg0.properties.verify_string, f6_arg0.properties.filter_profanity, f6_arg0.properties.keyboard_type )
	elseif f6_arg0.properties.active and not f6_arg1.mouse then
		f6_arg0:processEvent( {
			name = "finish_editing"
		} )
		f6_arg0.properties.active = false
	else
		local f6_local2 = f6_arg0:getChildById( "input_text" )
		f6_local2:setTextEditActive()
		f6_arg0.properties.active = true
	end
end

function InputFieldUpdateText( f7_arg0, f7_arg1 )
	if f7_arg1.text then
		local f7_local0 = f7_arg0.properties.password_field and string.rep( "*", #f7_arg1.text ) or f7_arg1.text
		local f7_local1 = f7_arg0:getChildById( "input_text" )
		f7_local1:setTextEditText( f7_local0 )
		Engine.SetDvarString( f7_arg0.properties.dvar_hook, f7_arg1.text )
	end
end

function InitField( f8_arg0, f8_arg1 )
	f8_arg0:setTextEditText( f8_arg0.properties.text )
	local f8_local0 = Engine.GetDvarString( f8_arg0.properties.dvar_hook )
	if f8_local0 ~= nil and f8_local0 ~= "" then
		f8_arg0:setTextEditText( f8_arg0.properties.password_field and string.rep( "*", #f8_local0 ) or f8_local0 )
	end
end

function DefaultFieldEditedAction()
	
end

f0_local1 = function ()
	if Engine.GetCurrentLanguage() == 10 or Engine.GetCurrentLanguage() == 5 then
		return CoD.TextSettings.BodyFont.Height - 8
	else
		return CoD.TextSettings.BodyFont.Height
	end
end

function generic_input_field()
	return {
		type = "UIButton",
		id = "generic_input_field_id",
		focusable = true,
		properties = {
			help_value = "Placeholder field help",
			field_name = "Placeholder Field name",
			dvar_hook = "override_this_with_a_DVarString_name",
			max_length = 16,
			password_field = false,
			active = false,
			isPCGamepad = false,
			field_edited_func = DefaultFieldEditedAction,
			verify_string = false,
			filter_profanity = false,
			keyboard_type = CoD.KeyboardInputTypes.Normal,
			text_alignment = LUI.Alignment.Left
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = GenericButtonDims.button_height,
				alpha = 0.5
			},
			over = {
				alpha = 1
			}
		},
		handlers = {
			button_over = MBh.AnimateToState( "over", 0 ),
			button_up = MBh.AnimateToState( "default", 0 ),
			button_action = InputFieldAction,
			text_edit_complete = function ( f12_arg0, f12_arg1 )
				if not InputFieldOpensVirtualKeyboard( f12_arg0.properties.isPCGamepad ) and f12_arg0.properties.active then
					f12_arg1.text = f12_arg0.properties:field_edited_func( f12_arg1 ) or f12_arg1.text
					InputFieldUpdateText( f12_arg0, f12_arg1 )
				end
			end
			,
			text_input_complete = function ( f13_arg0, f13_arg1 )
				if InputFieldOpensVirtualKeyboard( f13_arg0.properties.isPCGamepad ) and f13_arg0.properties.active then
					f13_arg1.text = f13_arg0.properties:field_edited_func( f13_arg1 ) or f13_arg1.text
					InputFieldUpdateText( f13_arg0, f13_arg1 )
					f13_arg0.properties.active = false
				end
			end
			,
			edit_unfocus = function ( f14_arg0, f14_arg1 )
				if not InputFieldOpensVirtualKeyboard( f14_arg0.properties.isPCGamepad ) and f14_arg0.properties.active then
					f14_arg0:processEvent( {
						name = "finish_editing"
					} )
					f14_arg0.properties.active = false
				end
			end
			
		},
		children = {
			{
				type = "UITextEdit",
				id = "input_text",
				properties = {
					text = MBh.Property( "help_value" ),
					max_length = MBh.Property( "max_length" ),
					dvar_hook = MBh.Property( "dvar_hook" ),
					password_field = MBh.Property( "password_field" ),
					text_alignment = MBh.Property( "text_alignment" )
				},
				handlers = {
					menu_create = InitField,
					finish_editing = function ( f15_arg0, f15_arg1 )
						f15_arg0:setTextEditActive( false )
					end
					,
					colorize = function ( f16_arg0, f16_arg1 )
						f16_arg0:registerAnimationState( "colorized", {
							red = f16_arg1.red,
							green = f16_arg1.green,
							blue = f16_arg1.blue
						} )
						f16_arg0:animateToState( "colorized" )
					end
					
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						right = 0,
						top = 0,
						bottom = f0_local1(),
						font = CoD.TextSettings.BodyFont.Font,
						alignment = MBh.Property( "text_alignment" )
					}
				}
			}
		}
	}
end

function AutoUpdateDescText( f17_arg0, f17_arg1 )
	if f17_arg0.properties.desc_text then
		local f17_local0 = ""
		if type( f17_arg0.properties.desc_text ) == "string" then
			f17_local0 = f17_arg0.properties.desc_text
		elseif type( f17_arg0.properties.desc_text ) == "function" then
			f17_local0 = f17_arg0.properties:desc_text( f17_arg1 )
			assert( type( f17_local0 ) == "string" )
		end
		f17_arg0:dispatchEventToRoot( {
			name = "set_button_info_text",
			text = f17_local0,
			[1] = immediate
		} )
	end
end

function generic_back_button()
	return {
		type = "UIBindButton",
		id = "generic_back_button",
		handlers = {
			button_secondary = MBh.LeaveMenu()
		}
	}
end

f0_local2 = function ( f19_arg0, f19_arg1 )
	f19_arg0:setText( Engine.Localize( f19_arg1.string ) )
end

function generic_tool_tip()
	return {
		type = "UIText",
		properties = {
			text = "default tooltip text"
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = false,
				bottomAnchor = false,
				left = 100,
				right = 0,
				top = 0,
				bottom = CoD.TextSettings.BodyFont.Height,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Left
			}
		},
		handlers = {
			tool_tip_update_desc_text = f0_local2
		}
	}
end

local f0_local3 = function ( f21_arg0, f21_arg1 )
	if f21_arg1.string then
		f21_arg0:setText( f21_arg1.string )
	end
end

function HandleMenuTitleShow( f22_arg0, f22_arg1 )
	local f22_local0 = f22_arg1.preAnimTime or 0
	local f22_local1 = f22_arg1.animTime or 0
	if f22_arg0.properties.isHidden then
		local f22_local2 = MBh.AnimateSequence( {
			{
				"hidden",
				f22_local0
			},
			{
				"shown",
				f22_local1
			}
		} )
		f22_local2( f22_arg0 )
		f22_arg0.properties.isHidden = false
	end
end

function HandleMenuTitleHide( f23_arg0, f23_arg1 )
	local f23_local0 = f23_arg1.preAnimTime or 0
	local f23_local1 = f23_arg1.animTime or 0
	if not f23_arg0.properties.isHidden then
		local f23_local2 = MBh.AnimateSequence( {
			{
				"shown",
				f23_local0
			},
			{
				"hidden",
				f23_local1
			}
		} )
		f23_local2( f23_arg0 )
		f23_arg0.properties.isHidden = true
	end
end

function UpdateTitleMatchInfo( f24_arg0 )
	if MLG.AreMLGRulesEnabled() then
		f24_arg0:setText( Engine.Localize( "LUA_MENU_MLG_RULES_VERSION", MLG.GetRulesVersionNumber() ) )
		f24_arg0:animateToState( "visible" )
	elseif MatchRules.IsUsingMatchRulesData() and MatchRules.GetData( "modePrefix" ) == "cl_" then
		f24_arg0:setText( Engine.Localize( "@MENU_CLASSIC" ) )
		f24_arg0:animateToState( "visible" )
	else
		f24_arg0:animateToState( "default" )
	end
end

function generic_menu_title( f25_arg0, f25_arg1 )
	local f25_local0 = CoD.TextSettings.TitleFontMediumLargeBold
	if Engine.IsZombiesMode() then
		local f25_local1 = Engine.GetCurrentLanguage()
		if f25_local1 == 6 or f25_local1 == 7 then
			f25_local0 = CoD.TextSettings.zmHeaderFontLarge
		else
			f25_local0 = CoD.TextSettings.zmTitleFontLarge
		end
	end
	local f25_local1 = GenericMenuDims.MenuStartX
	local f25_local2 = 36
	if not f25_arg1 then
		f25_arg1 = {}
	end
	if f25_arg1.headerStartX ~= nil then
		f25_local1 = f25_arg1.headerStartX
	end
	if f25_arg1.headerStartY ~= nil then
		f25_local2 = f25_arg1.headerStartY
	end
	local self = LUI.UIElement.new()
	self.id = "generic_menu_title_container_id"
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		bottom = 128
	} )
	self:registerAnimationState( "hidden", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = -128,
		bottom = 0
	} )
	self:animateToState( "default" )
	local f25_local4 = LUI.UIElement.new()
	f25_local4.id = "generic_menu_title_id"
	f25_local4.properties = {
		isHidden = false
	}
	local f25_local5 = 1280 - f25_local1 - f25_local1
	if f25_arg1.menu_title_width ~= nil then
		f25_local5 = f25_arg1.menu_title_width
	end
	f25_local4:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		top = f25_local2,
		bottom = f25_local2 + f25_local0.Height,
		left = f25_local1,
		width = f25_local5
	} )
	f25_local4:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f25_local4:registerAnimationState( "shown", {
		alpha = 1
	} )
	f25_local4:animateToState( "default" )
	f25_local4:registerEventHandler( "menu_title_show", HandleMenuTitleShow )
	f25_local4:registerEventHandler( "menu_title_hide", HandleMenuTitleHide )
	self:addElement( f25_local4 )
	local f25_local6 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		bottom = f25_local0.Height,
		font = f25_local0.Font,
		alignment = LUI.Alignment.Left
	}
	local f25_local7 = 0
	if f25_arg1.marqueePadding ~= nil then
		f25_local7 = f25_arg1.marqueePadding
	end
	local textElem = LUI.UIMarqueeText.new( f25_local6 )
	textElem.id = "header_text"
	local f25_local9 = textElem
	local f25_local10 = textElem.setText
	local f25_local11 = f25_arg1.menu_title
	if not f25_local11 then
		f25_local11 = "TITLE"
	end
	f25_local10( f25_local9, f25_local11 )
	textElem:registerAnimationState( "default", f25_local6 )
	textElem:registerEventHandler( "update_header_text", f0_local3 )
	textElem:animateToState( "default" )
	textElem:SetTextHeight( f25_local0.Height + f25_local7 )
	f25_local4:addElement( textElem )
	self.textElem = textElem
	
	if not f25_arg1.disableMLGRulesVersionNumber and Engine.InFrontend() and nil ~= MLG and MLG.IsFeatureAvailable and MLG.IsFeatureAvailable() then
		f25_local10 = LUI.UIText.new()
		f25_local10.id = "codEsportText"
		f25_local10:registerAnimationState( "default", CoD.ColorizeState( Colors.primary_text_color, {
			font = CoD.TextSettings.TitleFontTiny.Font,
			alignment = LUI.Alignment.Left,
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			top = 0,
			right = 0,
			height = CoD.TextSettings.TitleFontTiny.Height,
			alpha = 0
		} ) )
		f25_local10:registerAnimationState( "visible", {
			alpha = 1
		} )
		f25_local10:animateToState( "default" )
		f25_local4:addElement( f25_local10 )
		f25_local9 = LUI.UITimer.new( 500, "refresh" )
		f25_local10:registerEventHandler( "refresh", UpdateTitleMatchInfo )
		f25_local10:addElement( f25_local9 )
		UpdateTitleMatchInfo( f25_local10 )
	end
	return self
end

headerHeight = 35
function left_header()
	return {
		type = "UIElement",
		id = "left_header_id",
		properties = {
			text = "Placement Text"
		},
		children = {
			{
				type = "UIText",
				id = "header_text",
				properties = {
					text = MBh.Property( "text" )
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						right = 0,
						top = 0,
						bottom = CoD.TextSettings.TitleFont.Height,
						font = CoD.TextSettings.TitleFont.Font,
						alignment = LUI.Alignment.Right
					}
				},
				handlers = {
					update_header_text = f0_local3
				}
			}
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = 60,
				left = 0,
				bottom = 60 + headerHeight,
				right = 450,
				font = CoD.TextSettings.BodyFont.Font
			}
		}
	}
end

function generic_border( f27_arg0, f27_arg1 )
	local f27_local0 = false
	if f27_arg1.inner ~= nil then
		f27_local0 = f27_arg1.inner
	end
	local f27_local1 = f27_arg1.thickness
	if not f27_local1 then
		f27_local1 = 1
	end
	local f27_local2 = f27_arg1.border_red
	if not f27_local2 then
		f27_local2 = 1
	end
	local f27_local3 = f27_arg1.border_green
	if not f27_local3 then
		f27_local3 = 1
	end
	local f27_local4 = f27_arg1.border_blue
	if not f27_local4 then
		f27_local4 = 1
	end
	local f27_local5 = f27_arg1.border_alpha
	if not f27_local5 then
		f27_local5 = 1
	end
	local f27_local6 = f27_arg1.hide_bottom
	if not f27_local6 then
		f27_local6 = false
	end
	local self = LUI.UIElement.new()
	local f27_local8 = self
	local f27_local9 = self.registerAnimationState
	local f27_local10 = "default"
	local f27_local11 = {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true
	}
	if f27_local0 then
		local f27_local12 = f27_local1
	end
	f27_local11.top = f27_local12 or 0
	local f27_local13
	if f27_local0 then
		f27_local13 = -f27_local1
		if not f27_local13 then
		
		else
			f27_local11.bottom = f27_local13
			if f27_local0 then
				local f27_local14 = f27_local1
			end
			f27_local11.left = f27_local14 or 0
			if f27_local0 then
				f27_local13 = -f27_local1
				if not f27_local13 then
				
				else
					f27_local11.right = f27_local13
					f27_local9( f27_local8, f27_local10, f27_local11 )
					self:animateToState( "default" )
					f27_local9 = LUI.UIImage.new()
					f27_local9.id = "top"
					f27_local9:registerAnimationState( "default", {
						material = RegisterMaterial( "white" ),
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = -f27_local1,
						bottom = 0,
						left = 0,
						right = 0
					} )
					f27_local9:animateToState( "default" )
					self:addElement( f27_local9 )
					f27_local8 = nil
					if not f27_local6 then
						f27_local8 = LUI.UIImage.new()
						f27_local8.id = "bottom"
						f27_local8:registerAnimationState( "default", {
							material = RegisterMaterial( "white" ),
							topAnchor = false,
							bottomAnchor = true,
							leftAnchor = true,
							rightAnchor = true,
							top = 0,
							bottom = f27_local1 or 0,
							left = 0,
							right = 0
						} )
						f27_local8:animateToState( "default" )
						self:addElement( f27_local8 )
					end
					f27_local10 = LUI.UIImage.new()
					f27_local10.id = "left"
					f27_local13 = f27_local10
					f27_local11 = f27_local10.registerAnimationState
					local f27_local15 = "default"
					local f27_local16 = {
						material = RegisterMaterial( "white" ),
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = false,
						top = -f27_local1
					}
					if not f27_local6 then
						local f27_local17 = f27_local1
					end
					f27_local16.bottom = f27_local17 or 0
					f27_local16.left = -f27_local1
					f27_local16.right = 0
					f27_local11( f27_local13, f27_local15, f27_local16 )
					f27_local10:animateToState( "default" )
					self:addElement( f27_local10 )
					f27_local11 = LUI.UIImage.new()
					f27_local11.id = "right"
					f27_local15 = f27_local11
					f27_local13 = f27_local11.registerAnimationState
					f27_local16 = "default"
					local f27_local18 = {
						material = RegisterMaterial( "white" ),
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = false,
						rightAnchor = true,
						top = -f27_local1
					}
					if not f27_local6 then
						local f27_local19 = f27_local1
					end
					f27_local18.bottom = f27_local19 or 0
					f27_local18.left = 0
					f27_local18.right = f27_local1
					f27_local13( f27_local15, f27_local16, f27_local18 )
					f27_local11:animateToState( "default" )
					self:addElement( f27_local11 )
					self.colorize = function ( f28_arg0, f28_arg1, f28_arg2, f28_arg3 )
						for f28_local3, f28_local4 in ipairs( {
							f27_local9,
							f27_local11,
							f27_local10,
							f27_local8
						} ) do
							f28_local4:registerAnimationState( "current", {
								red = f28_arg0,
								green = f28_arg1,
								blue = f28_arg2,
								alpha = f28_arg3
							} )
							f28_local4:animateToState( "current" )
						end
					end
					
					self.colorize( f27_local2, f27_local3, f27_local4, f27_local5 )
					self:registerEventHandler( "updateBorderColor", function ( element, event )
						element.colorize( event.red, event.green, event.blue, event.alpha )
					end )
					return self
				end
			end
			f27_local13 = 0
		end
	end
	f27_local13 = 0
end

genericPopupMessageWidth = 300
genericPopupMessageHeight = 75
function generic_popup_message()
	return {
		type = "UIElement",
		id = "generic_test_id",
		properties = {
			message_text = "message text"
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			}
		},
		children = {
			{
				type = "generic_popup_screen_overlay"
			},
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = -75,
						left = -200,
						right = 200,
						height = 85
					}
				},
				children = {
					{
						type = "live_dialog_popup_background"
					},
					{
						type = "UIText",
						properties = {
							text = MBh.Property( "message_text" )
						},
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								height = f0_local0.Height,
								font = f0_local0.Font,
								alignment = LUI.Alignment.Center,
								red = Colors.secondary_text_color.r,
								green = Colors.secondary_text_color.g,
								blue = Colors.secondary_text_color.b
							}
						}
					}
				}
			}
		}
	}
end

local f0_local4 = function ()
	return {
		type = "UIElement",
		id = "spacer",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = 12
			}
		}
	}
end

local f0_local5 = function ( f32_arg0, f32_arg1 )
	f32_arg0:setText( f32_arg1.message_text )
	f32_arg0:dispatchEventToRoot( {
		name = "resize_popup"
	} )
end

function generic_confirmation_popup()
	return {
		type = "generic_selectionList_popup",
		id = "confirmation_popup_id",
		properties = {
			message_text_alignment = LUI.Alignment.Left,
			popup_title = "",
			message_text = "",
			button_text = Engine.Localize( "@MENU_EXIT" ),
			confirmation_action = function ( f34_arg0, f34_arg1 )
				DebugPrint( "Running generic_confirmation_popup default action" )
			end
			,
			callback_params = {},
			padding_top = 12,
			cancel_will_close = true,
			confirm_will_close = true,
			popup_childfeeder = function ( f35_arg0 )
				return {
					{
						type = "UIText",
						id = "message_text_id",
						properties = {
							text = MBh.Property( "message_text" ),
							message_text_alignment = MBh.Property( "message_text_alignment" )
						},
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = f0_local0.Height,
								left = 12,
								right = -12,
								alignment = LUI.AdjustAlignmentForLanguage( f35_arg0.message_text_alignment ),
								font = f0_local0.Font,
								red = Colors.primary_text_color.r,
								green = Colors.primary_text_color.g,
								blue = Colors.primary_text_color.b
							}
						},
						handlers = {
							update_message = f0_local5
						}
					},
					f0_local4(),
					{
						type = "UIGenericButton",
						id = "exit_button_id",
						audio = {
							button_over = CoD.SFX.SubMenuMouseOver
						},
						properties = {
							confirmation_action = MBh.Property( "confirmation_action" ),
							button_text = MBh.Property( "button_text" ),
							confirm_will_close = MBh.Property( "confirm_will_close" ),
							button_action_func = function ( f36_arg0, f36_arg1 )
								f36_arg0.properties:confirmation_action( f36_arg1 )
								if f36_arg0.properties.confirm_will_close then
									LUI.FlowManager.RequestLeaveMenu( f36_arg0, nil, nil, f36_arg1.controller )
								end
							end
							,
							callback_params = MBh.Property( "callback_params" ),
							text_align_without_content = LUI.Alignment.Center
						}
					}
				}
			end
			
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		}
	}
end

function CreatePurchasePopupRow( f37_arg0, f37_arg1, f37_arg2, f37_arg3, f37_arg4 )
	local f37_local0 = 15
	local f37_local1 = 16
	return {
		type = "UIHorizontalList",
		id = "yesno_message_" .. f37_arg0 .. "_hl_id",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = true,
				top = 0,
				left = 12 + f37_arg1,
				right = -32,
				height = CoD.TextSettings.TitleFontSmall.Height
			}
		},
		children = {
			{
				type = "UIText",
				id = "yesno_message_" .. f37_arg0 .. "_text_id",
				properties = {
					text = MBh.Property( f37_arg2 )
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = true,
						top = 0,
						left = 0,
						right = -(f37_local1 + 32 + f37_local0),
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Right,
						red = Colors.primary_text_color.r,
						green = Colors.primary_text_color.g,
						blue = Colors.primary_text_color.b
					}
				}
			},
			{
				type = "UIElement",
				id = "yesno_message_" .. f37_arg0 .. "_spacer",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = false,
						top = 0,
						left = 0,
						width = f37_local0
					}
				}
			},
			{
				type = "UIImage",
				id = "yesno_message_" .. f37_arg0 .. "_image_id",
				states = {
					default = {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						top = -f37_local1 * 0.5,
						left = -f37_local1 * 0.5,
						bottom = f37_local1 * 0.5,
						right = f37_local1 * 0.5,
						material = f37_arg3
					}
				}
			},
			{
				type = "UIText",
				id = "yesno_message_" .. f37_arg0 .. "_id",
				properties = {
					text = MBh.Property( f37_arg4 )
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = true,
						top = 0,
						left = 0,
						right = -12,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Left,
						red = Colors.white.r,
						green = Colors.white.g,
						blue = Colors.white.b
					}
				}
			}
		}
	}
end

function YesNoFeeder( f38_arg0 )
	local f38_local0 = {}
	local f38_local1 = f0_local0
	if f38_arg0.gamertagFont and Engine.IsZombiesMode() then
		f38_local1 = CoD.TextSettings.TitleFontTiny
	end
	if not f38_arg0.message_image then
		f38_local0[#f38_local0 + 1] = {
			type = "UIText",
			id = "yesno_message_text_id",
			properties = {
				text = MBh.Property( "message_text" )
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = f38_local1.Height,
					left = 12,
					right = -12,
					font = f38_local1.Font,
					alignment = LUI.AdjustAlignmentForLanguage( f38_arg0.message_text_alignment ),
					red = Colors.primary_text_color.r,
					green = Colors.primary_text_color.g,
					blue = Colors.primary_text_color.b
				}
			},
			handlers = {
				update_message = f0_local5
			}
		}
	else
		f38_local0[#f38_local0 + 1] = {
			type = "UIElement",
			id = "yesno_message_container_id",
			states = {
				default = {
					topAnchor = true,
					leftAnchor = true,
					bottomAnchor = false,
					rightAnchor = true,
					top = 0,
					left = 12,
					right = -12,
					height = 0
				}
			},
			children = {
				{
					type = "UIImage",
					id = "yesno_message_image_id",
					states = {
						default = {
							topAnchor = true,
							leftAnchor = true,
							bottomAnchor = false,
							rightAnchor = false,
							top = f38_arg0.message_image_top,
							left = f38_arg0.message_image_left,
							height = f38_arg0.message_image_height,
							width = f38_arg0.message_image_width,
							material = f38_arg0.message_image
						}
					}
				}
			}
		}
		if f38_arg0.message_text then
			f38_local0[#f38_local0 + 1] = {
				type = "UIText",
				id = "yesno_message_text_id",
				properties = {
					text = MBh.Property( "message_text" )
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = true,
						top = 0,
						left = 12 + f38_arg0.message_image_width + 20,
						right = -12,
						height = f38_local1.Height,
						font = f38_local1.Font,
						alignment = LUI.AdjustAlignmentForLanguage( f38_arg0.message_text_alignment ),
						red = Colors.primary_text_color.r,
						green = Colors.primary_text_color.g,
						blue = Colors.primary_text_color.b
					}
				}
			}
		else
			if f38_arg0.message_required_rank_image then
				f38_local0[#f38_local0 + 1] = CreatePurchasePopupRow( "required_rank", f38_arg0.message_image_width, "message_required_rank_text", f38_arg0.message_required_rank_image, "message_required_rank" )
				f38_local0[#f38_local0 + 1] = CreatePurchasePopupRow( "current_rank", f38_arg0.message_image_width, "message_current_rank_text", f38_arg0.message_current_rank_image, "message_current_rank" )
				f38_local0[#f38_local0 + 1] = {
					type = "UIElement",
					id = "yesno_message_separator_container_id",
					states = {
						default = {
							topAnchor = true,
							leftAnchor = false,
							bottomAnchor = false,
							rightAnchor = true,
							top = 0,
							right = 0,
							height = 5,
							width = 300
						}
					},
					children = {
						{
							type = "UIImage",
							id = "yesno_message_separator_image_id",
							states = {
								default = {
									topAnchor = true,
									leftAnchor = true,
									bottomAnchor = false,
									rightAnchor = true,
									top = 2,
									left = 0,
									height = 1,
									material = RegisterMaterial( "white" ),
									alpha = 0.1
								}
							}
						}
					}
				}
			end
			if f38_arg0.message_cost_image then
				f38_local0[#f38_local0 + 1] = CreatePurchasePopupRow( "cost", f38_arg0.message_image_width, "message_cost_text", f38_arg0.message_cost_image, "message_cost" )
				f38_local0[#f38_local0 + 1] = CreatePurchasePopupRow( "squad_points", f38_arg0.message_image_width, "message_squad_points_text", f38_arg0.message_squad_points_image, "message_squad_points" )
			end
		end
	end
	f38_local0[#f38_local0 + 1] = f0_local4()
	if f38_arg0.yes_text then
		f38_local0[#f38_local0 + 1] = {
			type = "UIGenericButton",
			id = "yes_button_id",
			audio = {
				button_over = CoD.SFX.SubMenuMouseOver
			},
			properties = {
				yes_action = MBh.Property( "yes_action" ),
				button_text = MBh.Property( "yes_text" ),
				button_action_func = function ( f39_arg0, f39_arg1 )
					f39_arg0.properties:yes_action( f39_arg1 )
					LUI.FlowManager.RequestLeaveMenu( f39_arg0 )
				end,
				callback_params = MBh.Property( "callback_params" ),
				text_align_without_content = LUI.Alignment.Center
			}
		}
	end
	f38_local0[#f38_local0 + 1] = {
		type = "UIGenericButton",
		id = "no_button_id",
		audio = {
			button_over = CoD.SFX.SubMenuMouseOver
		},
		properties = {
			no_action = MBh.Property( "no_action" ),
			button_text = MBh.Property( "no_text" ),
			button_action_func = function ( f40_arg0, f40_arg1 )
				f40_arg0.properties:no_action( f40_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f40_arg0 )
			end,
			callback_params = MBh.Property( "callback_params" ),
			text_align_without_content = LUI.Alignment.Center
		}
	}
	if f38_arg0.default_focus_index then
		local f38_local2 = assert
		local f38_local3
		if f38_arg0.default_focus_index <= 0 or f38_arg0.default_focus_index > #f38_local0 then
			f38_local3 = false
		else
			f38_local3 = true
		end
		f38_local2( f38_local3 )
		f38_local2 = #f38_local0 - 2
		f38_local0[#f38_local0 - 2 + f38_arg0.default_focus_index].listDefaultFocus = true
	end
	return f38_local0
end

function generic_yesno_popup()
	return {
		type = "generic_selectionList_popup",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		},
		properties = {
			message_text_alignment = LUI.Alignment.Left,
			popup_title = "",
			message_text = "",
			padding_top = 12,
			cancel_means_no = true,
			yes_action = function ( f42_arg0, f42_arg1 )
				DebugPrint( "Running generic_confirmation_popup yes action" )
			end
			,
			no_action = function ( f43_arg0, f43_arg1 )
				DebugPrint( "Running generic_confirmation_popup no action" )
			end
			,
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_NO" ),
			callback_params = {},
			default_focus_index = 2,
			popup_childfeeder = YesNoFeeder
		},
		handlers = {
			popup_back = function ( f44_arg0, f44_arg1 )
				if f44_arg0.properties.cancel_means_no then
					f44_arg0.properties:no_action( f44_arg1 )
				end
			end
			,
			menu_create = function ( f45_arg0, f45_arg1 )
				f45_arg0:clearSavedState()
			end
			
		}
	}
end

function generic_yesno_with_image_popup()
	return {
		type = "generic_selectionList_popup",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		},
		properties = {
			message_text_alignment = LUI.Alignment.Left,
			popup_title = "",
			message_image = nil,
			message_text = nil,
			message_required_rank_text = nil,
			message_required_rank_image = nil,
			message_required_rank = nil,
			message_current_rank_text = nil,
			message_current_rank_image = nil,
			message_current_rank = nil,
			message_cost_text = nil,
			message_cost_image = nil,
			message_cost = nil,
			message_squad_points_text = nil,
			message_squad_points_image = nil,
			message_squad_points = nil,
			message_image_top = 0,
			message_image_left = 5,
			message_image_height = 64,
			message_image_width = 64,
			purchase_cost = 0,
			padding_top = 20,
			cancel_means_no = true,
			yes_action = function ( f47_arg0, f47_arg1 )
				DebugPrint( "Running generic_confirmation_popup yes action" )
			end
			,
			no_action = function ( f48_arg0, f48_arg1 )
				DebugPrint( "Running generic_confirmation_popup no action" )
			end
			,
			yes_text = nil,
			no_text = nil,
			callback_params = {},
			default_focus_index = 2,
			popup_childfeeder = YesNoFeeder
		},
		handlers = {
			popup_back = function ( f49_arg0, f49_arg1 )
				if f49_arg0.properties.cancel_means_no then
					f49_arg0.properties:no_action( f49_arg1 )
				end
			end
			,
			menu_create = function ( f50_arg0, f50_arg1 )
				f50_arg0:clearSavedState()
			end
			
		}
	}
end

local f0_local6 = function ( f51_arg0 )
	return {
		{
			type = "UIGenericButton",
			id = "selection_button_confirm",
			properties = {
				button_text = Engine.Localize( "@LUA_MENU_YES" ),
				text_align_without_content = LUI.Alignment.Center,
				button_action_func = function ( f52_arg0, f52_arg1 )
					DebugPrint( "Running generic_selectionList_popup confirm/yes action" )
					LUI.FlowManager.RequestLeaveMenu( f52_arg0 )
				end
				
			}
		},
		{
			type = "UIGenericButton",
			id = "selection_button_cancel",
			properties = {
				button_text = Engine.Localize( "@LUA_MENU_NO" ),
				text_align_without_content = LUI.Alignment.Center,
				button_action_func = function ( f53_arg0, f53_arg1 )
					DebugPrint( "Running generic_selectionList_popup cancel/no action" )
					LUI.FlowManager.RequestLeaveMenu( f53_arg0 )
				end
				
			}
		}
	}
end

local f0_local7 = function ( f54_arg0, f54_arg1, f54_arg2, f54_arg3, f54_arg4 )
	local f54_local0 = 30
	if f54_arg0:getRect() then
		local f54_local1 = f54_arg1:getNumChildren()
		local f54_local2 = GenericTitleBarDims.TitleBarHeight + f54_arg3 + f54_arg4
		local f54_local3 = f54_arg1:getFirstChild()
		while f54_local3 do
			local f54_local4 = nil
			if f54_local3.getText and f54_local3:getText() then
				local f54_local5 = nil
				f54_local5, f54_local4 = f54_local3:getElementTextDims()
			else
				f54_local4 = f54_local3:getHeight()
			end
			f54_local2 = f54_local2 + f54_local4
			f54_local3 = f54_local3:getNextSibling()
		end
		f54_arg0:registerAnimationState( "newState", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			left = -f54_arg2 / 2,
			right = f54_arg2 / 2,
			top = -(f54_local2 / 2 + f54_local0),
			bottom = f54_local2 / 2 - f54_local0,
			alpha = 1
		} )
		f54_arg0:animateToState( "newState" )
	else
		f54_arg0:animateToState( "start", 1 )
	end
end

function AddBlur( menu, controller )
	local self = LUI.UIElement.new( {
		worldBlur = controller
	} )
	self:setupWorldBlur()
	menu:addElement( self )
end

function AddDarken( f56_arg0 )
	f56_arg0:addElement( LUI.UIImage.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		material = RegisterMaterial( "black" ),
		alpha = 0.5,
		color = Colors.white
	} ) )
end

function generic_popup_screen_overlay( f57_arg0 )
	local f57_local0 = f57_arg0 or {}
	local self = LUI.UIElement.new( nil, {
		drawBorder = false
	} )
	self.id = "generic_popup_screen_overlay_blur"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	self:setupFullWindowElement()
	if Engine.IsMultiplayer() then
		AddBlur( self, 4 )
	elseif not Engine.InFrontend() then
		AddBlur( self, 9 )
		AddDarken( self )
	end
	if f57_local0.use_background_tint or true then
		local f57_local2 = f57_local0.overlayAlpha or 0.5
		local f57_local3 = LUI.UIImage.new()
		f57_local3.id = "generic_popup_screen_overlay_tint"
		f57_local3:registerAnimationState( "default", {
			material = RegisterMaterial( "white" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			red = 0,
			green = 0,
			blue = 0,
			alpha = f57_local2
		} )
		f57_local3:animateToState( "default", 0 )
		self:addElement( f57_local3 )
	end
	return self
end

function generic_selectionList_popup( f58_arg0, f58_arg1 )
	local f58_local0 = f58_arg1.padding_bottom or 0
	local f58_local1 = f58_arg1.padding_right or 0
	local f58_local2 = f58_arg1.padding_left or 0
	local f58_local3 = f58_arg1.padding_top or 0
	local f58_local4 = f58_arg1.popup_title_alignment
	if not f58_local4 then
		f58_local4 = LUI.Alignment.Left
	end
	local f58_local5
	if f58_local4 == LUI.Alignment.Left then
		f58_local5 = 10
		if not f58_local5 then
		
		else
			local f58_local6 = f58_arg1.popup_title or "popup_title property"
			local f58_local7
			if f58_arg1.cancel_will_close ~= nil then
				f58_local7 = f58_arg1.cancel_will_close
			else
				f58_local7 = true
			end
			local f58_local8 = CoD.TextSettings.TitleFontMediumLarge
			local f58_local9 = f58_arg1.popup_list_spacing or 0
			local f58_local10 = true
			local f58_local11, f58_local12, f58_local13, f58_local14 = GetTextDimensions( f58_local6, f58_local8.Font, f58_local8.Height )
			local f58_local15 = f58_arg1.popup_width
			if not f58_local15 then
				f58_local15 = LUI.clamp( f58_local13 - f58_local11 + 60, GenericPopupDims.Width, 1200 )
			end
			local self = LUI.UIElement.new()
			self:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			} )
			self:animateToState( "default" )
			local f58_local17 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
			f58_local17.alpha = 1
			local f58_local18 = LUI.UIElement.new( f58_local17 )
			f58_local18.id = "generic_selectionList_intermediate"
			f58_local18:registerAnimationState( "default", f58_local17 )
			f58_local18:registerAnimationState( "hidden", {
				alpha = 0
			} )
			f58_local18:registerEventHandler( "gain_focus", function ( element, event )
				if event.focusType ~= FocusType.MouseOver then
					element:animateToState( "default" )
				end
				element:dispatchEventToChildren( event )
			end )
			f58_local18:registerEventHandler( "restore_focus", function ( element, event )
				element:animateToState( "default" )
			end )
			f58_local18:registerEventHandler( "lose_focus", function ( element, event )
				if event.focusType ~= FocusType.MouseOver then
					element:animateToState( "hidden" )
				end
				element:dispatchEventToChildren( event )
			end )
			self:addElement( f58_local18 )
			f58_local18:addElement( generic_popup_screen_overlay() )
			local f58_local19 = LUI.UIElement.new()
			f58_local19.id = "generic_selectionList_window_id"
			f58_local19:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				left = -f58_local15 / 2,
				right = f58_local15 / 2,
				top = 0,
				bottom = 0,
				alpha = 0
			} )
			f58_local19:registerAnimationState( "start", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				left = -f58_local15 / 2,
				right = f58_local15 / 2,
				top = 0,
				bottom = 0,
				alpha = 0
			} )
			f58_local19:animateToState( "default" )
			f58_local19:animateToState( "start", 1 )
			f58_local18:addElement( f58_local19 )
			local f58_local20 = generic_menu_background( nil, {
				fill_alpha = 1,
				use_background_tint = f58_local10
			} )
			f58_local20:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				top = GenericTitleBarDims.TitleBarHeight - 1,
				bottom = 0
			} )
			f58_local20:animateToState( "default" )
			f58_local19:addElement( f58_local20 )
			f58_local19:addElement( generic_menu_titlebar( nil, {
				title_bar_text_indent = f58_local5,
				font = f58_local8,
				title_bar_text = f58_local6,
				title_bar_alignment = f58_local4,
				fill_alpha = 1,
				use_background_tint = f58_local10
			} ) )
			local f58_local21 = LUI.UIVerticalList.new()
			f58_local21.id = "generic_selectionList_content_id"
			f58_local21:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				left = f58_local2,
				right = -f58_local1,
				top = GenericTitleBarDims.TitleBarHeight + f58_local3,
				bottom = -f58_local0,
				spacing = f58_local9
			} )
			f58_local21:animateToState( "default" )
			f58_local19:addElement( f58_local21 )
			local f58_local22 = function ( f62_arg0, f62_arg1 )
				f0_local7( f62_arg0, f58_local21, f58_local15, f58_local3, f58_local0 )
			end
			
			f58_local19:addEventHandler( "menu_create", f58_local22 )
			f58_local19:addEventHandler( "resize_popup", f58_local22 )
			f58_local19:addEventHandler( "transition_complete_start", f58_local22 )
			local f58_local23 = f58_arg1.popup_childfeeder or function ()
				return {}
			end
			
			if type( f58_local23 ) == "table" and f58_local23.isProperty then
				f58_local23 = f58_local23.func( f58_arg1 )
			end
			assert( type( f58_local23 ) == "function", "Feeders must be a function or referenced by the MBh.Property helper" )
			local f58_local24 = f58_local23( f58_arg1 )
			f58_local21.childrenFeeder = f58_local23
			if f58_local24 then
				LUI.MenuBuilder.buildChildren( f58_local21, f58_arg1, f58_local24 )
			end
			if f58_arg1.popup_showCancel then
				local f58_local25 = LUI.UIBackgroundPanel.new()
				f58_local25:registerAnimationState( "default", {
					leftAnchor = true,
					topAnchor = false,
					rightAnchor = true,
					bottomAnchor = true,
					top = 0,
					height = CoD.TextSettings.TitleFontSmall.Height + 8
				} )
				f58_local25:animateToState( "default" )
				if f58_local10 then
					local f58_local26 = CoD.UseZombiesStyle and 0.4 or 0.85
					local f58_local27 = LUI.UIImage.new()
					f58_local27.id = "background_tint"
					f58_local27:registerAnimationState( "default", {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = 1,
						bottom = -1,
						left = 1,
						right = -1,
						red = 0,
						green = 0,
						blue = 0,
						alpha = f58_local26
					} )
					f58_local27:animateToState( "default" )
					f58_local25:addElement( f58_local27 )
				end
				local f58_local26 = LUI.ButtonHelperText.helper_text_item( nil, Engine.Localize( "@LUA_MENU_CANCEL" ), ButtonMap.button_secondary, nil, nil, false, false, false, false, true )
				f58_local26:registerAnimationState( "default", {
					topAnchor = false,
					bottomAnchor = true,
					leftAnchor = false,
					rightAnchor = true,
					height = CoD.TextSettings.TitleFontSmall.Height + 8,
					bottom = -3,
					width = f58_local26.helpButtonWidth,
					right = -20
				} )
				f58_local26:animateToState( "default" )
				f58_local25:addElement( f58_local26 )
				f58_local19:addElement( f58_local25 )
			end
			local f58_local25 = LUI.UIBindButton.new()
			f58_local25.id = "generic_selectionList_back_id"
			f58_local25:registerEventHandler( "button_secondary", function ( element, event )
				self:processEvent( {
					name = "popup_back",
					controller = event.controller
				} )
				if f58_local7 then
					LUI.FlowManager.RequestLeaveMenu( element )
				end
			end )
			self:addElement( f58_local25 )
			return self
		end
	end
	f58_local5 = 0
end

function DebugMessageBox( f65_arg0, f65_arg1, f65_arg2, f65_arg3 )
	if not f65_arg1 or f65_arg1 == -1 then
		f65_arg1 = Engine.GetFirstActiveController()
	end
	if not f65_arg2 then
		f65_arg2 = ""
	end
	if not f65_arg3 then
		f65_arg3 = ""
	end
	Engine.ExecNow( "set LUIDebugMessageBoxTitle " .. f65_arg2 )
	Engine.ExecNow( "set LUIDebugMessageBoxMessage " .. f65_arg3 )
	LUI.FlowManager.RequestPopupMenu( f65_arg0, "generic_debugMessageBox_popup", true, f65_arg1, false )
end

function generic_debugMessageBox_popup()
	return {
		type = "generic_confirmation_popup",
		id = "debug_message_box_popup_id",
		properties = {
			popup_title = Engine.GetDvarString( "LUIDebugMessageBoxTitle" ),
			message_text = Engine.GetDvarString( "LUIDebugMessageBoxMessage" ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	}
end

DefaultMenuBorderAlpha = 0.45
function generic_menu_background( f67_arg0, f67_arg1 )
	if not f67_arg1 then
		f67_arg1 = {}
	end
	f67_arg1.depth = 1
	if f67_arg1.borderAlpha == nil then
		f67_arg1.borderAlpha = DefaultMenuBorderAlpha
	end
	local f67_local0 = f67_arg1.bottom_offset or 0
	local f67_local1 = f67_arg1.top_offset
	if not f67_local1 then
		f67_local1 = GenericTitleBarDims.TitleBarHeight
	end
	local self = LUI.UIBackgroundPanel.new( nil, f67_arg1 )
	self.id = "generic_menu_background"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = f67_local1,
		bottom = -f67_local0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	if f67_arg1.use_background_tint then
		local f67_local3 = CoD.UseZombiesStyle and 0.4 or 0.85
		local f67_local4 = LUI.UIImage.new()
		f67_local4.id = "background_tint"
		f67_local4:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 1,
			bottom = -1,
			left = 1,
			right = -1,
			red = 0,
			green = 0,
			blue = 0,
			alpha = f67_local3
		} )
		f67_local4:animateToState( "default" )
		self:addElement( f67_local4 )
	end
	return self
end

function generic_menu_titlebar_background( f68_arg0, f68_arg1 )
	if not f68_arg1 then
		f68_arg1 = {}
	end
	f68_arg1.depth = 1
	local f68_local0 = 0
	if f68_arg1.borderAlpha == nil then
		f68_arg1.borderAlpha = DefaultMenuBorderAlpha
	end
	if f68_arg1.title_bar_height then
		f68_local0 = f68_local0 - f68_arg1.title_bar_height - GenericTitleBarDims.TitleBarHeight
	end
	local self = LUI.UIBackgroundPanel.new( nil, f68_arg1 )
	self.id = "generic_menu_titlebar_background_id"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = f68_local0,
		bottom = GenericTitleBarDims.TitleBarHeight,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	if f68_arg1.use_background_tint then
		local f68_local2 = LUI.UIImage.new()
		f68_local2.id = "background_tint"
		f68_local2:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 1,
			bottom = -1,
			left = 1,
			right = -1,
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0.85
		} )
		f68_local2:animateToState( "default" )
		self:addElement( f68_local2 )
	end
	return self
end

local f0_local8 = function ( f69_arg0, f69_arg1 )
	f69_arg0:setText( f69_arg1.title_text )
end

function generic_menu_titlebar( f70_arg0, f70_arg1 )
	local f70_local0 = f70_arg1.title_bar_text_indent
	if not f70_local0 then
		f70_local0 = GenericTitleBarDims.TitleBarLCapWidth
	end
	local f70_local1 = f70_arg1.title_bar_alignment
	if not f70_local1 then
		f70_local1 = LUI.Alignment.Left
	end
	local f70_local2 = f70_arg1.title_bar_text or ""
	local f70_local3 = generic_menu_titlebar_background( nil, f70_arg1 )
	local f70_local4 = f70_arg1.font
	if not f70_local4 then
		f70_local4 = CoD.TextSettings.TitleFontMediumBold
	end
	local f70_local5 = f70_arg1.vertOffset or CoD.UseZombiesStyle and 0 or 2
	f70_local1 = LUI.AdjustAlignmentForLanguage( f70_local1 )
	local self = LUI.UIText.new()
	self.id = "title"
	self:setText( f70_local2 )
	self:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -f70_local4.Height / 2 + f70_local5,
		height = f70_local4.Height,
		left = f70_local0,
		right = -f70_local0,
		font = f70_local4.Font,
		alignment = f70_local1
	} )
	self:animateToState( "default" )
	self:registerEventHandler( "update_title", f0_local8 )
	f70_local3:addElement( self )
	return f70_local3
end

function RefreshScrollList( f71_arg0, f71_arg1 )
	f71_arg0:closeChildren()
	f71_arg0:clearSavedState()
	f71_arg0:processEvent( {
		name = "menu_refresh"
	} )
end

function generic_loading_widget( f72_arg0, f72_arg1 )
	if not f72_arg1 then
		f72_arg1 = {}
	end
	local f72_local0 = f72_arg1.indent
	local f72_local1 = f72_arg1.message or ""
	local self = LUI.UIElement.new()
	self.id = "generic_loading_widget"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	local f72_local3 = LUI.UIHorizontalList.new()
	f72_local3:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alignment = LUI.Alignment.Center,
		spacing = f72_local0
	} )
	f72_local3:animateToState( "default" )
	self:addElement( f72_local3 )
	local f72_local4 = LUI.MenuBuilder.BuildAddChild( f72_local3, {
		type = "loading_animation_widget"
	} )
	if #f72_local1 > 0 then
		local f72_local5, f72_local6, f72_local7, f72_local8 = GetTextDimensions( f72_local1, CoD.TextSettings.NormalFont.Font, CoD.TextSettings.NormalFont.Height )
		local f72_local9 = LUI.UIText.new()
		f72_local9:setText( f72_local1 )
		f72_local9:registerAnimationState( "default", {
			font = CoD.TextSettings.NormalFont.Font,
			alignment = LUI.Alignment.Left,
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			top = -CoD.TextSettings.NormalFont.Height / 2,
			bottom = CoD.TextSettings.NormalFont.Height / 2,
			left = 0,
			right = f72_local7 - f72_local5
		} )
		f72_local9:animateToState( "default" )
		f72_local3:addElement( f72_local9 )
	end
	return self
end

function generic_highlight( f73_arg0, f73_arg1 )
	if not f73_arg1 then
		f73_arg1 = {}
	end
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		alpha = 0
	} )
	local f73_local1 = nil
	local f73_local2 = 0.6
	if CoD.UseZombiesStyle then
		if f73_arg1.hideInZombies then
			return self
		end
		f73_local1 = LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = CoD.ZombiesSpacing,
			right = -CoD.ZombiesSpacing,
			top = CoD.ZombiesSpacing,
			bottom = -CoD.ZombiesSpacing,
			color = CoD.ZombiesBkgColor
		} )
		f73_local2 = CoD.ZombiesBkgFocusAlpha
	else
		f73_local1 = LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = -12,
			right = 12,
			top = -12,
			bottom = 12,
			material = RegisterMaterial( "s1_9slice_highlight" )
		} )
		f73_local1:setup9SliceImage()
		f73_local1:setTileHorizontally( false )
		f73_local1:setTileVertically( false )
	end
	self:addElement( f73_local1 )
	self.id = "generic_highlight"
	self:registerAnimationState( "visible", {
		alpha = f73_local2
	} )
	local f73_local3 = GenericButtonSettings.Common.visual_focus_animation_duration or 0
	self:registerEventHandler( "visual_focused", function ( element, event )
		element:animateToState( "visible" )
	end )
	self:registerEventHandler( "visual_unfocused", function ( element, event )
		element:animateToState( "default", f73_local3, true )
	end )
	self:registerEventHandler( "button_over", function ( element, event )
		element:animateToState( "visible" )
	end )
	self:registerEventHandler( "button_up", function ( element, event )
		element:animateToState( "default", f73_local3, true )
	end )
	self:registerEventHandler( "button_over_disable", function ( element, event )
		element:animateToState( "visible" )
	end )
	self:registerEventHandler( "button_disable", function ( element, event )
		element:animateToState( "default", f73_local3, true )
	end )
	return self
end

LUI.MenuBuilder.registerDef( "generic_debugMessageBox_popup", generic_debugMessageBox_popup )
LUI.MenuBuilder.registerDef( "generic_button_items", generic_button_items )
LUI.MenuBuilder.registerDef( "ingame_generic_button", ingame_generic_button )
LUI.MenuBuilder.registerType( "ingame_generic_button_items", ingame_generic_button_items )
LUI.MenuBuilder.registerDef( "generic_header", left_header )
LUI.MenuBuilder.registerType( "generic_menu_title", generic_menu_title )
LUI.MenuBuilder.registerDef( "generic_input_field", generic_input_field )
LUI.MenuBuilder.registerDef( "generic_tool_tip", generic_tool_tip )
LUI.MenuBuilder.registerType( "generic_border", generic_border )
LUI.MenuBuilder.registerDef( "generic_back_button", generic_back_button )
LUI.MenuBuilder.registerDef( "left_header", left_header )
LUI.MenuBuilder.registerDef( "generic_popup_message", generic_popup_message )
LUI.MenuBuilder.registerDef( "generic_confirmation_popup", generic_confirmation_popup )
LUI.MenuBuilder.registerDef( "generic_yesno_popup", generic_yesno_popup )
LUI.MenuBuilder.registerDef( "generic_yesno_with_image_popup", generic_yesno_with_image_popup )
LUI.MenuBuilder.registerType( "generic_menu_background", generic_menu_background )
LUI.MenuBuilder.registerType( "generic_popup_screen_overlay", generic_popup_screen_overlay )
LUI.MenuBuilder.registerType( "generic_menu_titlebar", generic_menu_titlebar )
LUI.MenuBuilder.registerType( "generic_selectionList_popup", generic_selectionList_popup )
LUI.MenuBuilder.registerType( "generic_loading_widget", generic_loading_widget )
LUI.MenuBuilder.registerType( "generic_highlight", generic_highlight )
LockTable( _M )
