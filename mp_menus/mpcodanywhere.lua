local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f1_arg0 )
	CoDAnywhere.DoNotShowPopup( f1_arg1.controller )
end

f0_local1 = function ( f2_arg0 )
	assert( self.properties.exclusiveController )
	local f2_local0 = self.properties.exclusiveController
	local f2_local1 = {}
	local f2_local2 = ""
	local f2_local3 = "Error: Failed to find string for CoDA Intro Feeder"
	local f2_local4 = "Error: Failed to find string for CoDA Intro Feeder"
	if CoDAnywhere.ShouldShowFounderPopup( f2_local0, true ) == true then
		f2_local2 = "white"
		f2_local3 = "@LUA_MENU_COD_ANYWHERE_INTRO_FOUNDER_1"
		f2_local4 = "@LUA_MENU_COD_ANYWHERE_INTRO_FOUNDER_2"
	elseif CoDAnywhere.ShouldShowWelcomeBackPopup( f2_local0, true ) == true then
		f2_local2 = "white"
		f2_local3 = "@LUA_MENU_COD_ANYWHERE_INTRO_WELCOME_1"
		f2_local4 = "@LUA_MENU_COD_ANYWHERE_INTRO_WELCOME_2"
	else
		f2_local2 = "white"
		f2_local3 = "@LUA_MENU_COD_ANYWHERE_INTRO_NEW_1"
		f2_local4 = "@LUA_MENU_COD_ANYWHERE_INTRO_NEW_2"
	end
	return {
		{
			type = "generic_menu_background",
			properties = {
				top_offset = GenericTitleBarDims.TitleBarHeight,
				menu_frame_r = 0.4,
				menu_frame_g = 0.4,
				menu_frame_b = 0.4,
				background_alpha = 0.25,
				border_alpha = 0.25
			}
		},
		{
			type = "UIImage",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					left = 0,
					right = 0,
					top = 0,
					bottom = 0,
					material = RegisterMaterial( f2_local2 )
				}
			}
		},
		{
			type = "UIText",
			id = "cod_anywhere_intro_text1",
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					left = -215,
					top = -190,
					height = CoD.TextSettings.BodyFont.Height,
					font = CoD.TextSettings.BodyFont.Font,
					alignment = LUI.Alignment.Center,
					alpha = 1,
					width = 430,
					blue = 0
				}
			},
			properties = {
				text = Engine.Localize( f2_local3 )
			}
		},
		{
			type = "UIText",
			id = "cod_anywhere_intro_text2",
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					left = -215,
					top = -190,
					height = CoD.TextSettings.BodyFont.Height,
					font = CoD.TextSettings.BodyFont.Font,
					alignment = LUI.Alignment.Center,
					alpha = 1,
					width = 430,
					blue = 0
				}
			},
			properties = {
				text = Engine.Localize( f2_local4 )
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_intro_button",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				text = Engine.Localize( "@LUA_MENU_CONTINUE" ),
				button_action_func = f0_local0
			}
		}
	}
end

function cod_anywhere_intro_popup()
	return {
		type = "UIElement",
		id = "cod_anywhere_intro_popup",
		properties = {
			childrenFeeder = f0_local1,
			func = nil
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
		children = childfeeder
	}
end

function cod_anywhere_import_continue( f4_arg0, f4_arg1, f4_arg2 )
	LUI.FlowManager.RequestAddMenu( f4_arg0, "cod_anywhere_registration_menu", true, f4_arg1.controller, true )
end

f0_local2 = function ( f5_arg0 )
	local f5_local0 = {}
	local f5_local1 = {
		false,
		true
	}
	local f5_local2 = {
		{
			text = Engine.Localize( "@LUA_MENU_ACCEPT" ),
			func = function ( f6_arg0, f6_arg1 )
				cod_anywhere_import_continue( f6_arg0, f6_arg1, true )
			end,
			import = true
		},
		{
			text = Engine.Localize( "@LUA_MENU_CODA_IMPORT_REFUSE" ),
			func = function ( f7_arg0, f7_arg1 )
				cod_anywhere_import_continue( f7_arg0, f7_arg1, false )
			end,
			import = false
		}
	}
	for f5_local3 = 1, #f5_local2, 1 do
		f5_local0[#f5_local0 + 1] = {
			type = "UIGenericButton",
			id = "cod_anywhere_button_" .. f5_local3,
			listDefaultFocus = f5_local1[f5_local3],
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = f5_local2[f5_local3].text,
				button_action_func = f5_local2[f5_local3].func
			}
		}
	end
	return f5_local0
end

function cod_anywhere_import_popup()
	return {
		type = "UIElement",
		id = "cod_anywhere_import_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CODA_IMPORT_TITLE" ),
			popup_childfeeder = f0_local2,
			popup_title_alignment = LUI.Alignment.Center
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
				type = "UIImage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = RegisterMaterial( "white" ),
						red = 0.1,
						green = 0.14,
						blue = 0.16,
						alpha = 0.85
					}
				}
			},
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						left = -287.5,
						right = 287.5,
						top = -200,
						bottom = 150
					}
				},
				handlers = {
					menu_create = updateSelectionListPopup
				},
				children = {
					{
						type = "generic_menu_titlebar",
						properties = {
							title_bar_text = MBh.Property( "popup_title" ),
							title_bar_alignment = MBh.Property( "popup_title_alignment" )
						}
					},
					{
						type = "generic_menu_background",
						properties = {
							top_offset = GenericTitleBarDims.TitleBarHeight,
							menu_frame_r = 0.4,
							menu_frame_g = 0.4,
							menu_frame_b = 0.4,
							background_alpha = 0.25,
							border_alpha = 0.25
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_import_text1",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								top = 40,
								height = CoD.TextSettings.BodyFont.Height,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								alpha = 1,
								blue = 0
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_CODA_IMPORT_TEXT1" )
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_import_text2",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 20,
								right = -20,
								top = 75,
								height = CoD.TextSettings.BodyFont24.Height,
								font = CoD.TextSettings.BodyFont24.Font,
								alignment = LUI.Alignment.Center,
								alpha = 1
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_CODA_IMPORT_TEXT2" ) .. "\n\n" .. Engine.Localize( "@LUA_MENU_CODA_IMPORT_TEXT3" )
						}
					},
					{
						type = "UIVerticalList",
						id = "selection_list_popup_vert_list_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = GenericTitleBarDims.TitleBarHeight + 250,
								bottom = 0,
								left = 0,
								right = 0,
								alignment = LUI.Alignment.Top
							}
						},
						childrenFeeder = MBh.Property( "popup_childfeeder" )
					},
					{
						type = "UIBindButton",
						id = "cod_anywhere_import_back_id",
						handlers = {
							button_secondary = MBh.LeaveMenu()
						}
					}
				}
			}
		}
	}
end

function cod_anywhere_email_confirm_continue( f9_arg0, f9_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f9_arg0 )
	LUI.FlowManager.RequestPopupMenu( f9_arg0, "cod_anywhere_agreement_popup", true, f9_arg1.controller, false )
end

local f0_local3 = function ( f10_arg0 )
	local f10_local0 = {}
	local f10_local1 = {
		{
			text = Engine.Localize( "@LUA_MENU_ACCEPT" ),
			func = cod_anywhere_email_confirm_continue
		},
		{
			text = Engine.Localize( "@LUA_MENU_CANCEL" ),
			func = MBh.LeaveMenu()
		}
	}
	for f10_local2 = 1, #f10_local1, 1 do
		f10_local0[#f10_local0 + 1] = {
			type = "UIGenericButton",
			id = "cod_anywhere_button_" .. f10_local2,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = f10_local1[f10_local2].text,
				button_action_func = f10_local1[f10_local2].func
			}
		}
	end
	return f10_local0
end

function cod_anywhere_email_confirm_popup()
	return {
		type = "UIElement",
		id = "cod_anywhere_email_confirm_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CODA_EMAIL_CONFIRM_TITLE" ),
			popup_childfeeder = f0_local3,
			popup_title_alignment = LUI.Alignment.Center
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
				type = "UIImage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = RegisterMaterial( "white" ),
						red = 0.1,
						green = 0.14,
						blue = 0.16,
						alpha = 0.85
					}
				}
			},
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						left = -307.5,
						right = 307.5,
						top = -200,
						bottom = 150
					}
				},
				handlers = {
					menu_create = updateSelectionListPopup
				},
				children = {
					{
						type = "generic_menu_titlebar",
						properties = {
							title_bar_text = MBh.Property( "popup_title" ),
							title_bar_alignment = MBh.Property( "popup_title_alignment" )
						}
					},
					{
						type = "generic_menu_background",
						properties = {
							top_offset = GenericTitleBarDims.TitleBarHeight,
							menu_frame_r = 0.4,
							menu_frame_g = 0.4,
							menu_frame_b = 0.4,
							background_alpha = 0.25,
							border_alpha = 0.25
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_email_confirm_text1",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								top = -100,
								height = CoD.TextSettings.BodyFont.Height,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								alpha = 1,
								blue = 0
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_CODA_EMAIL_CONFIRM_TEXT1" )
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_email_confirm_text3",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 20,
								right = -20,
								top = -60,
								height = CoD.TextSettings.BodyFont.Height * 0.8,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								alpha = 1
							}
						},
						properties = {
							text = ""
						},
						handlers = {
							menu_create = function ( f12_arg0, f12_arg1 )
								local f12_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f12_arg0 )
								local f12_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f12_local0.reg_menu )
								local f12_local2 = f12_local1.reg_email
								if not f12_local2 then
									f12_local2 = Engine.Localize( "@MENU_ERROR" )
								end
								f12_arg0:setText( Engine.Localize( "@LUA_MENU_CODA_EMAIL_CONFIRM_TEXT2" ) .. "\n\n" .. f12_local2 .. "\n\n" .. Engine.Localize( "@LUA_MENU_CODA_EMAIL_CONFIRM_TEXT3" ) )
							end
							
						}
					},
					{
						type = "UIVerticalList",
						id = "selection_list_popup_vert_list_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = GenericTitleBarDims.TitleBarHeight + 6 + 256,
								bottom = 0,
								left = 0,
								right = 0,
								alignment = LUI.Alignment.Top
							}
						},
						childrenFeeder = MBh.Property( "popup_childfeeder" )
					},
					{
						type = "UIBindButton",
						id = "cod_anywhere_email_back_id",
						handlers = {
							button_secondary = MBh.LeaveMenu()
						}
					}
				}
			}
		}
	}
end

function cod_anywhere_quit_confirm_popup()
	return {
		type = "generic_yesno_popup",
		id = "cod_anywhere_quit_confirm_popup",
		properties = {
			popup_title = Engine.Localize( "@PLATFORM_QUIT" ),
			message_text = Engine.Localize( "@MENU_ARE_YOU_SURE_QUIT" ),
			yes_action = function ( f14_arg0, f14_arg1 )
				f14_arg0:dispatchEventToRoot( {
					name = "cod_anywhere_success_exit",
					id = "coda_registration"
				} )
			end
			,
			no_action = MBh.LeaveMenu(),
			yes_text = Engine.Localize( "@MENU_QUIT" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function SignInSetup( f15_arg0, f15_arg1 )
	local f15_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f15_arg0 )
	f15_local0.signin_email = RegistrationDefaults.reg_email
	f15_local0.signin_password = RegistrationDefaults.reg_password
	f15_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

function SignInEmailChanged( f16_arg0, f16_arg1 )
	local f16_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f16_arg0 )
	f16_local0.signin_email = f16_arg1.text
	if f16_local0.signin_email and string.len( f16_local0.signin_email ) > 0 and f16_local0.signin_password and string.len( f16_local0.signin_password ) > 0 then
		f16_arg0:dispatchEventToRoot( {
			name = "enable_confirm",
			id = "cod_anywhere_signin_confirm"
		} )
	else
		f16_arg0:dispatchEventToRoot( {
			name = "disable_confirm",
			id = "cod_anywhere_signin_confirm"
		} )
	end
	if f16_arg1.text and string.len( f16_arg1.text ) >= 16 then
		f16_arg1.text = string.sub( f16_arg1.text, 1, 16 ) .. " ..."
	end
	return f16_arg1.text
end

function SignInPasswordChanged( f17_arg0, f17_arg1 )
	local f17_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f17_arg0 )
	f17_local0.signin_password = f17_arg1.text
	if f17_local0.signin_email and string.len( f17_local0.signin_email ) > 0 and f17_local0.signin_password and string.len( f17_local0.signin_password ) > 0 then
		f17_arg0:dispatchEventToRoot( {
			name = "enable_confirm",
			id = "cod_anywhere_signin_confirm"
		} )
	else
		f17_arg0:dispatchEventToRoot( {
			name = "disable_confirm",
			id = "cod_anywhere_signin_confirm"
		} )
	end
end

function SignInContinue( f18_arg0, f18_arg1 )
	local f18_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f18_arg0 )
	CoDAnywhere.StartAccountLinking( f18_arg1.controller, f18_local0.signin_email, f18_local0.signin_password )
end

local f0_local4 = function ( f19_arg0, f19_arg1 )
	LUI.FlowManager.RequestPopupMenu( f19_arg0, "cod_anywhere_error_popup_menu", true, f19_arg1.controller )
end

local f0_local5 = function ( f20_arg0, f20_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f20_arg0 )
	f20_arg0:dispatchEventToRoot( {
		name = "cod_anywhere_success_exit",
		id = "coda_registration"
	} )
	LUI.FlowManager.RequestPopupMenu( f20_arg0, "cod_anywhere_success_popup_menu", true, f20_arg1.controller )
end

function LeaveCoDAnywhereMenu( f21_arg0, f21_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f21_arg0 )
end

function cod_anywhere_sign_in_popup()
	return {
		type = "UIElement",
		id = "cod_anywhere_signin_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CODA_SIGNIN_TITLE" ),
			popup_title_alignment = LUI.Alignment.Center
		},
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			}
		},
		handlers = {
			menu_create = SignInSetup,
			signin_continue = SignInContinue,
			cod_anywhere_success_exit = MBh.LeaveMenu()
		},
		children = {
			{
				type = "UIImage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						material = RegisterMaterial( "white" ),
						top = -360,
						bottom = 360,
						left = 0,
						right = 0,
						red = 0.1,
						green = 0.14,
						blue = 0.16,
						alpha = 0.85
					}
				}
			},
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = false,
						rightAnchor = false,
						left = -325,
						right = 325,
						top = -175,
						bottom = 175
					}
				},
				handlers = {
					menu_create = updateSelectionListPopup,
					open_cod_anywhere_error_popup = f0_local4,
					open_cod_anywhere_success_popup = f0_local5
				},
				children = {
					{
						type = "generic_menu_titlebar",
						properties = {
							title_bar_text = MBh.Property( "popup_title" ),
							title_bar_alignment = MBh.Property( "popup_title_alignment" ),
							border_alpha = 1,
							fill_alpha = 1
						}
					},
					{
						type = "generic_menu_background",
						properties = {
							top_offset = GenericTitleBarDims.TitleBarHeight,
							menu_frame_r = 0.4,
							menu_frame_g = 0.4,
							menu_frame_b = 0.4,
							background_alpha = 1,
							border_alpha = 1,
							fill_alpha = 1
						}
					},
					{
						type = "UIVerticalList",
						id = "cod_anywhere_signin_vlist",
						states = {
							default = {
								alignment = LUI.Alignment.Top,
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = true,
								top = 221
							}
						},
						children = {
							{
								type = "UIGenericButton",
								id = "cod_anywhere_signin_email",
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 5,
										right = 645,
										top = 0,
										bottom = GenericButtonSettings.Styles.GradientButton.height
									}
								},
								properties = {
									variant = GenericButtonSettings.Variants.Input,
									button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_EMAIL" ),
									content_width = ButtonDefaults.content_width,
									content_margin = ButtonDefaults.content_margin,
									text_padding_with_content = ButtonDefaults.text_padding_with_content,
									field_edited_func = SignInEmailChanged,
									text_alignment = LUI.Alignment.Center,
									keyboard_type = CoD.KeyboardInputTypes.Email,
									field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_EMAIL" ),
									max_length = 127
								}
							},
							{
								type = "UIGenericButton",
								id = "cod_anywhere_signin_password",
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 5,
										right = 645,
										top = 0,
										bottom = GenericButtonSettings.Styles.GradientButton.height
									}
								},
								properties = {
									variant = GenericButtonSettings.Variants.Input,
									button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD" ),
									content_width = ButtonDefaults.content_width,
									content_margin = ButtonDefaults.content_margin,
									text_padding_with_content = ButtonDefaults.text_padding_with_content,
									field_edited_func = SignInPasswordChanged,
									text_alignment = LUI.Alignment.Center,
									keyboard_type = CoD.KeyboardInputTypes.Password,
									field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD" ),
									password_field = true
								}
							},
							{
								type = "UIImage",
								states = {
									default = {
										topAnchor = true,
										bottomAnchor = false,
										leftAnchor = true,
										rightAnchor = true,
										left = 0,
										right = 0,
										top = 0,
										bottom = 25,
										material = RegisterMaterial( "white" ),
										alpha = 0
									}
								}
							},
							{
								type = "UIGenericButton",
								id = "cod_anywhere_signin_confirm",
								disabled = false,
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 5,
										right = 645,
										top = 0,
										bottom = GenericButtonSettings.Styles.GradientButton.height
									}
								},
								properties = {
									button_text = Engine.Localize( "@LUA_MENU_CODA_SIGNIN_CONFIRM" ),
									button_action_func = SignInContinue,
									text_align_without_content = LUI.Alignment.Center,
									text_padding_without_content = 50
								},
								handlers = {
									enable_confirm = function ( f23_arg0, f23_arg1 )
										f23_arg0:processEvent( {
											name = "enable"
										} )
									end
									,
									disable_confirm = function ( f24_arg0, f24_arg1 )
										f24_arg0:processEvent( {
											name = "disable"
										} )
									end
									
								}
							}
						}
					},
					{
						type = "UIText",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 10,
								right = -10,
								top = 65,
								height = CoD.TextSettings.BodyFont24.Height,
								font = CoD.TextSettings.BodyFont24.Font,
								alignment = LUI.Alignment.Center,
								red = Colors.generic_button_text_default_color.r,
								green = Colors.generic_button_text_default_color.g,
								blue = Colors.generic_button_text_default_color.b,
								alpha = 0.65
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_CODA_SIGNIN_TEXT" )
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								left = 1,
								right = -1,
								top = -42,
								bottom = -41,
								material = RegisterMaterial( "white" ),
								red = 1,
								green = 1,
								blue = 1,
								alpha = 0.25
							}
						}
					},
					{
						type = "UIBindButton",
						id = "cod_anywhere_signin_buttons",
						handlers = {
							button_secondary = MBh.LeaveMenu()
						}
					},
					{
						type = "button_helper_text_main",
						properties = {
							left_inset = 20,
							right_inset = -75,
							top_margin = GenericFooterDims.TopMargin_WithoutBackground,
							bottom_margin = 0,
							height = GenericFooterDims.Height,
							spacing = 12,
							background_alpha = 0
						}
					}
				}
			}
		}
	}
end

function cod_anywhere_agreement_continue( f25_arg0, f25_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f25_arg0 )
	f25_arg0:dispatchEventToRoot( {
		name = "cod_anywhere_start_registration",
		id = "coda_registration",
		controller = f25_arg1.controller
	} )
end

local f0_local6 = function ( f26_arg0 )
	local f26_local0 = {}
	local f26_local1 = {
		{
			text = Engine.Localize( "@LUA_MENU_ACCEPT" ),
			func = cod_anywhere_agreement_continue
		},
		{
			text = Engine.Localize( "@LUA_MENU_CANCEL" ),
			func = MBh.LeaveMenu()
		}
	}
	for f26_local2 = 1, #f26_local1, 1 do
		f26_local0[#f26_local0 + 1] = {
			type = "UIGenericButton",
			id = "cod_anywhere_button_" .. f26_local2,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = f26_local1[f26_local2].text,
				button_action_func = f26_local1[f26_local2].func
			}
		}
	end
	return f26_local0
end

function AgreementScrollLeftRight( f27_arg0, f27_arg1, f27_arg2 )
	local f27_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f27_arg0 )
	local f27_local1 = ""
	local f27_local2 = ""
	local f27_local3 = 124
	if Engine.Localize( "" ) ~= Engine.Localize( "@LUA_MENU_CODA_AGREEMENT_TEXT_133" ) then
		f27_local3 = 133
	end
	if f27_arg1.name == "button_right" then
		if f27_local0.current_page + 1 <= f27_local3 then
			f27_local0.current_page = f27_local0.current_page + 1
		end
	elseif f27_arg1.name == "button_left" and f27_local0.current_page - 1 >= 1 then
		f27_local0.current_page = f27_local0.current_page - 1
	end
	local f27_local4 = "@LUA_MENU_CODA_AGREEMENT_TEXT_"
	if f27_local0.current_page < 10 then
		f27_local4 = f27_local4 .. "00"
	elseif f27_local0.current_page < 100 then
		f27_local4 = f27_local4 .. "0"
	end
	f27_local1 = Engine.LocalizeLong( f27_local4 .. f27_local0.current_page )
	f27_local2 = Engine.Localize( "@LUA_MENU_CODA_AGREEMENT_PAGES", f27_local0.current_page, f27_local3 )
	f27_arg0:dispatchEventToRoot( {
		name = "set_agreement_text",
		id = "cod_anywhere_agreement_text",
		page = f27_local1
	} )
	f27_arg0:dispatchEventToRoot( {
		name = "set_pages_text",
		id = "cod_anywhere_agreement_pages_text",
		text = f27_local2
	} )
end

function AgreementSetup( f28_arg0, f28_arg1 )
	local f28_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f28_arg0 )
	f28_local0.current_page = 1
	f28_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	if Engine.IsPC() and not Engine.IsGamepadEnabled() then
		f28_arg0:addElement( LUI.NavArrows.new( function ( f29_arg0, f29_arg1 )
			AgreementScrollLeftRight( f29_arg0, {
				name = "button_left"
			} )
		end, function ( f30_arg0, f30_arg1 )
			AgreementScrollLeftRight( f30_arg0, {
				name = "button_right"
			} )
		end, 420 ) )
	end
end

function cod_anywhere_agreement_popup()
	local f31_local0 = 360
	local f31_local1 = 20
	local f31_local2 = Engine.Localize( "@LUA_MENU_CODA_AGREEMENT_PAGE_INST" )
	if Engine.IsPC() and not Engine.IsGamepadEnabled() then
		f31_local0 = f31_local0 + 60
		f31_local1 = f31_local1 + 60
		f31_local2 = Engine.Localize( "@LUA_MENU_CODA_AGREEMENT_PAGES", 1, 124 )
	end
	return {
		type = "UIElement",
		id = "cod_anywhere_agreement_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CODA_AGREEMENT_TITLE" ),
			popup_childfeeder = f0_local6,
			popup_title_alignment = LUI.Alignment.Center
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
		handlers = {
			menu_create = AgreementSetup
		},
		children = {
			{
				type = "UIImage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = RegisterMaterial( "white" ),
						red = 0.1,
						green = 0.14,
						blue = 0.16,
						alpha = 0.85
					}
				}
			},
			{
				type = "UIBindButton",
				handlers = {
					button_left = AgreementScrollLeftRight,
					button_right = AgreementScrollLeftRight
				}
			},
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						left = -f31_local0,
						right = f31_local0,
						top = -300,
						bottom = 280
					}
				},
				handlers = {
					menu_create = updateSelectionListPopup
				},
				children = {
					{
						type = "generic_menu_titlebar",
						properties = {
							title_bar_text = MBh.Property( "popup_title" ),
							title_bar_alignment = MBh.Property( "popup_title_alignment" )
						}
					},
					{
						type = "generic_menu_background",
						properties = {
							top_offset = GenericTitleBarDims.TitleBarHeight,
							menu_frame_r = 0.4,
							menu_frame_g = 0.4,
							menu_frame_b = 0.4,
							background_alpha = 0.25,
							border_alpha = 0.25
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_agreement_text",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = f31_local1,
								right = -f31_local1,
								top = -220,
								height = CoD.TextSettings.BodyFont.Height * 0.65,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Left,
								alpha = 1
							}
						},
						properties = {
							text = Engine.LocalizeLong( "@LUA_MENU_CODA_AGREEMENT_TEXT_001" )
						},
						handlers = {
							set_agreement_text = function ( f32_arg0, f32_arg1 )
								if f32_arg1.page then
									f32_arg0:setText( f32_arg1.page )
								end
							end
							
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_agreement_pages_text",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								left = 10,
								right = -10,
								top = -95,
								height = CoD.TextSettings.NormalFont.Height * 0.6,
								font = CoD.TextSettings.NormalFont.Font,
								alignment = LUI.Alignment.Right,
								alpha = 1
							}
						},
						properties = {
							text = f31_local2
						},
						handlers = {
							set_pages_text = function ( f33_arg0, f33_arg1 )
								if f33_arg1.text then
									f33_arg0:setText( f33_arg1.text )
								end
							end
							
						}
					},
					{
						type = "UIVerticalList",
						id = "selection_list_popup_vert_list_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = GenericTitleBarDims.TitleBarHeight + 15,
								bottom = 0,
								left = 0,
								right = 0,
								alignment = LUI.Alignment.Bottom
							}
						},
						childrenFeeder = MBh.Property( "popup_childfeeder" )
					},
					{
						type = "UIBindButton",
						id = "cod_anywhere_agreement_back_id",
						handlers = {
							button_secondary = MBh.LeaveMenu(),
							button_action = cod_anywhere_agreement_continue
						}
					}
				}
			}
		}
	}
end

function RegisterFirstNameChanged( f34_arg0, f34_arg1 )
	if f34_arg1.text == nil then
		return 
	end
	local f34_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f34_arg0 )
	f34_local0.reg_firstname = f34_arg1.text
	if string.len( f34_local0.reg_firstname ) < 2 then
		f34_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_firstname_icon"
		} )
	else
		f34_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_firstname_icon"
		} )
		CheckShowConfirmButton( f34_arg0, f34_arg1 )
	end
end

function RegisterLastNameChanged( f35_arg0, f35_arg1 )
	if f35_arg1.text == nil then
		return 
	end
	local f35_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f35_arg0 )
	f35_local0.reg_lastname = f35_arg1.text
	if string.len( f35_local0.reg_lastname ) < 2 then
		f35_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_lastname_icon"
		} )
	else
		f35_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_lastname_icon"
		} )
		CheckShowConfirmButton( f35_arg0, f35_arg1 )
	end
end

function GetCountryText( f36_arg0, f36_arg1 )
	local f36_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f36_arg0 )
	local f36_local1 = f36_local0.reg_country or 1
	return Engine.Localize( RegistrationDefaults.country_list[f36_local0.reg_country or 1].display_string )
end

function CountryNext( f37_arg0, f37_arg1, f37_arg2 )
	local f37_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f37_arg0 )
	local f37_local1 = f37_local0.reg_country + 1
	if f37_local1 > #RegistrationDefaults.country_list then
		f37_local1 = 1
	end
	f37_local0.reg_country = f37_local1
end

function CountryPrev( f38_arg0, f38_arg1, f38_arg2 )
	local f38_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f38_arg0 )
	local f38_local1 = f38_local0.reg_country - 1
	if f38_local1 < 1 then
		f38_local1 = #RegistrationDefaults.country_list
	end
	f38_local0.reg_country = f38_local1
end

function RegisterZipChanged( f39_arg0, f39_arg1 )
	local f39_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f39_arg0 )
	f39_local0.reg_zipcode = f39_arg1.text
	CheckShowConfirmButton( f39_arg0, f39_arg1 )
end

function RegisterUsernameChanged( f40_arg0, f40_arg1 )
	if f40_arg1.text == nil then
		return 
	else
		local f40_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f40_arg0 )
		f40_local0.reg_community_name = f40_arg1.text
		VerifyUsername( f40_arg0, f40_arg1, f40_arg1.text, true )
		CheckShowConfirmButton( f40_arg0, f40_arg1 )
	end
end

function VerifyUsername( f41_arg0, f41_arg1, f41_arg2, f41_arg3 )
	local f41_local0 = Engine.Localize( "@LUA_MENU_CODA_REGISTER_USERNAME" )
	if f41_arg2 == nil or string.len( f41_arg2 ) < 3 or string.len( f41_arg2 ) > 15 then
		if f41_arg3 and f41_arg3 == true then
			LUI.FlowManager.RequestPopupMenu( f41_arg0, "cod_anywhere_entry_error_popup", true, f41_arg1.controller, false, {
				extraMessage = f41_local0
			} )
		end
		f41_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_username_icon"
		} )
		return f41_local0
	else
		f41_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_username_icon"
		} )
	end
end

function RegisterEmailPopup( f42_arg0, f42_arg1 )
	f42_arg0.properties.is_email_popup = true
	Engine.OpenScreenKeyboard( f42_arg1.controller, f42_arg0.properties.field_name, value and value or "", f42_arg0.properties.max_length, false, false, f42_arg0.properties.keyboard_type )
end

function RegisterEmailDisplayChanged( f43_arg0, f43_arg1 )
	local f43_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f43_arg0 )
	local f43_local1 = f43_local0.reg_email or ""
	if string.len( f43_local1 ) >= 39 then
		f43_local1 = string.sub( f43_local1, 1, 40 ) .. "..."
	end
	return f43_local1
end

function RegisterEmailChanged( f44_arg0, f44_arg1 )
	if not f44_arg0.properties.is_email_popup then
		return 
	end
	f44_arg0.properties.is_email_popup = false
	local f44_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f44_arg0 )
	if f44_arg1.text ~= nil then
		f44_local0.reg_email = f44_arg1.text
		VerifyEmail( f44_arg0, f44_arg1, f44_arg1.text, true )
		CheckShowConfirmButton( f44_arg0, f44_arg1 )
	end
	f44_arg0:processEvent( {
		name = "content_refresh"
	} )
end

function VerifyEmail( f45_arg0, f45_arg1, f45_arg2, f45_arg3 )
	local f45_local0 = Engine.Localize( "@LUA_MENU_CODA_REGISTER_EMAIL" )
	if f45_arg2 == nil or string.find( f45_arg2, "@" ) == nil or string.find( f45_arg2, "." ) == nil then
		if f45_arg3 and f45_arg3 == true then
			LUI.FlowManager.RequestPopupMenu( f45_arg0, "cod_anywhere_entry_error_popup", true, f45_arg1.controller, false, {
				extraMessage = f45_local0
			} )
		end
		f45_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_email_icon"
		} )
		return f45_local0
	else
		f45_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_email_icon"
		} )
	end
end

function RegisterPasswordChanged( f46_arg0, f46_arg1 )
	local f46_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f46_arg0 )
	f46_local0.reg_password = f46_arg1.text
	VerifyPassword( f46_arg0, f46_arg1, f46_arg1.text, true )
	VerifyConfirmPassword( f46_arg0, f46_arg1, f46_local0.reg_password_confirm, true )
	CheckShowConfirmButton( f46_arg0, f46_arg1 )
end

function VerifyPassword( f47_arg0, f47_arg1, f47_arg2, f47_arg3 )
	local f47_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f47_arg0 )
	local f47_local1 = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD" )
	local f47_local2 = true
	if f47_arg2 == nil or f47_arg2 == "" then
		f47_local2 = false
	end
	if f47_local2 == false or string.len( f47_arg2 ) < 8 or string.len( f47_arg2 ) > 20 then
		f47_local2 = false
	end
	if f47_local2 == false or f47_arg2 == f47_local0.reg_email then
		f47_local2 = false
	end
	if f47_local2 == false then
		if show_popup and show_popup == true then
			LUI.FlowManager.RequestPopupMenu( f47_arg0, "cod_anywhere_entry_error_popup", true, f47_arg1.controller, false, {
				extraMessage = f47_local1
			} )
		end
		f47_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_password_icon"
		} )
		return f47_local1
	else
		f47_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_password_icon"
		} )
	end
end

function RegisterConfirmPasswordChanged( f48_arg0, f48_arg1 )
	local f48_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f48_arg0 )
	f48_local0.reg_password_confirm = f48_arg1.text
	VerifyConfirmPassword( f48_arg0, f48_arg1, f48_arg1.text, true )
	CheckShowConfirmButton( f48_arg0, f48_arg1 )
end

function VerifyConfirmPassword( f49_arg0, f49_arg1, f49_arg2, f49_arg3 )
	local f49_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f49_arg0 )
	local f49_local1 = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASS_CONFIRM" )
	if f49_arg2 == nil or f49_arg2 ~= f49_local0.reg_password then
		if show_popup and show_popup == true then
			LUI.FlowManager.RequestPopupMenu( f49_arg0, "cod_anywhere_entry_error_popup", true, f49_arg1.controller, false, {
				extraMessage = f49_local1
			} )
		end
		f49_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_confirm_password_icon"
		} )
		return f49_local1
	else
		f49_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_confirm_password_icon"
		} )
	end
end

function GetSubscribeSelection( f50_arg0, f50_arg1 )
	local f50_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f50_arg0 )
	return RegistrationDefaults.subscribe_list[f50_local0.reg_subscribe or 1]
end

function SubscribeNext( f51_arg0, f51_arg1, f51_arg2 )
	local f51_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f51_arg0 )
	local f51_local1 = f51_local0.reg_subscribe + 1
	if f51_local1 > #RegistrationDefaults.subscribe_list then
		f51_local1 = 1
	end
	f51_local0.reg_subscribe = f51_local1
end

function SubscribePrev( f52_arg0, f52_arg1, f52_arg2 )
	local f52_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f52_arg0 )
	local f52_local1 = f52_local0.reg_subscribe - 1
	if f52_local1 < 1 then
		f52_local1 = #RegistrationDefaults.subscribe_list
	end
	f52_local0.reg_subscribe = f52_local1
end

function GetGenderSelection( f53_arg0, f53_arg1 )
	local f53_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f53_arg0 )
	return RegistrationDefaults.gender_list[f53_local0.reg_gender or 1]
end

function GenderNext( f54_arg0, f54_arg1, f54_arg2 )
	local f54_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f54_arg0 )
	local f54_local1 = f54_local0.reg_gender + 1
	if f54_local1 > #RegistrationDefaults.gender_list then
		f54_local1 = 1
	end
	f54_local0.reg_gender = f54_local1
end

function GenderPrev( f55_arg0, f55_arg1, f55_arg2 )
	local f55_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f55_arg0 )
	local f55_local1 = f55_local0.reg_gender - 1
	if f55_local1 < 1 then
		f55_local1 = #RegistrationDefaults.gender_list
	end
	f55_local0.reg_gender = f55_local1
end

function GetMonthText( f56_arg0, f56_arg1 )
	local f56_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f56_arg0 )
	return Engine.Localize( RegistrationDefaults.month_list[f56_local0.reg_dob_month or 1] )
end

function MonthNext( f57_arg0, f57_arg1, f57_arg2 )
	local f57_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f57_arg0 )
	local f57_local1 = f57_local0.reg_dob_month + 1
	if f57_local1 > #RegistrationDefaults.month_list then
		f57_local1 = 1
	end
	f57_local0.reg_dob_month = f57_local1
	if RegistrationDefaults.month_days[f57_local0.reg_dob_month] < f57_local0.reg_dob_day then
		f57_local0.reg_dob_day = RegistrationDefaults.month_days[f57_local0.reg_dob_month]
		f57_arg0:dispatchEventToRoot( {
			name = "content_refresh",
			dispatchChildren = true
		} )
	end
	VerifyDoB( f57_arg0, f57_arg1, f57_arg1.text, true )
end

function MonthPrev( f58_arg0, f58_arg1, f58_arg2 )
	local f58_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f58_arg0 )
	local f58_local1 = f58_local0.reg_dob_month - 1
	if f58_local1 < 1 then
		f58_local1 = #RegistrationDefaults.month_list
	end
	f58_local0.reg_dob_month = f58_local1
	if RegistrationDefaults.month_days[f58_local0.reg_dob_month] < f58_local0.reg_dob_day then
		f58_local0.reg_dob_day = RegistrationDefaults.month_days[f58_local0.reg_dob_month]
		f58_arg0:dispatchEventToRoot( {
			name = "content_refresh",
			dispatchChildren = true
		} )
	end
	VerifyDoB( f58_arg0, f58_arg1, f58_arg1.text, true )
end

function GetDayNum( f59_arg0, f59_arg1 )
	local f59_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f59_arg0 )
	return f59_local0.reg_dob_day or 1
end

function DayNext( f60_arg0, f60_arg1, f60_arg2 )
	local f60_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f60_arg0 )
	local f60_local1 = f60_local0.reg_dob_day + 1
	local f60_local2 = RegistrationDefaults.month_days[f60_local0.reg_dob_month]
	if f60_local0.is_leap_year and f60_local0.reg_dob_month == 2 then
		f60_local2 = f60_local2 + 1
	end
	if f60_local2 < f60_local1 then
		f60_local1 = 1
	end
	f60_local0.reg_dob_day = f60_local1
	VerifyDoB( f60_arg0, f60_arg1, f60_arg1.text, true )
end

function DayPrev( f61_arg0, f61_arg1, f61_arg2 )
	local f61_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f61_arg0 )
	local f61_local1 = f61_local0.reg_dob_day - 1
	local f61_local2 = RegistrationDefaults.month_days[f61_local0.reg_dob_month]
	if f61_local0.is_leap_year and f61_local0.reg_dob_month == 2 then
		f61_local2 = f61_local2 + 1
	end
	if f61_local1 < 1 then
		f61_local1 = f61_local2
	end
	f61_local0.reg_dob_day = f61_local1
	VerifyDoB( f61_arg0, f61_arg1, f61_arg1.text, true )
end

function GetYearNum( f62_arg0, f62_arg1 )
	local f62_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f62_arg0 )
	return f62_local0.reg_dob_year or 2000
end

function YearNext( f63_arg0, f63_arg1, f63_arg2 )
	local f63_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f63_arg0 )
	local f63_local1 = f63_local0.reg_dob_year + 1
	if f63_local1 > RegistrationDefaults.max_year then
		f63_local1 = RegistrationDefaults.min_year
	end
	f63_local0.reg_dob_year = f63_local1
	local f63_local2
	if f63_local0.reg_dob_year % 400 ~= 0 and (f63_local0.reg_dob_year % 4 ~= 0 or f63_local0.reg_dob_year % 100 <= 0) then
		f63_local2 = false
	else
		f63_local2 = true
	end
	f63_local0.is_leap_year = f63_local2
	if f63_local0.is_leap_year == false and f63_local0.reg_dob_day == 29 then
		f63_local0.reg_dob_day = RegistrationDefaults.month_days[f63_local0.reg_dob_month]
		f63_arg0:dispatchEventToRoot( {
			name = "content_refresh",
			dispatchChildren = true
		} )
	end
	VerifyDoB( f63_arg0, f63_arg1, f63_arg1.text, true )
end

function YearPrev( f64_arg0, f64_arg1, f64_arg2 )
	local f64_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f64_arg0 )
	local f64_local1 = f64_local0.reg_dob_year - 1
	if f64_local1 < RegistrationDefaults.min_year then
		f64_local1 = RegistrationDefaults.max_year
	end
	f64_local0.reg_dob_year = f64_local1
	local f64_local2
	if f64_local0.reg_dob_year % 400 ~= 0 and (f64_local0.reg_dob_year % 4 ~= 0 or f64_local0.reg_dob_year % 100 <= 0) then
		f64_local2 = false
	else
		f64_local2 = true
	end
	f64_local0.is_leap_year = f64_local2
	if f64_local0.is_leap_year == false and f64_local0.reg_dob_day == 29 then
		f64_local0.reg_dob_day = RegistrationDefaults.month_days[f64_local0.reg_dob_month]
		f64_arg0:dispatchEventToRoot( {
			name = "content_refresh",
			dispatchChildren = true
		} )
	end
	VerifyDoB( f64_arg0, f64_arg1, f64_arg1.text, true )
end

function VerifyDoB( f65_arg0, f65_arg1 )
	local f65_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f65_arg0 )
	local f65_local1 = 13
	local f65_local2 = 18
	local f65_local3, f65_local4, f65_local5 = Engine.GetCurrentDayMonthYear()
	local f65_local6 = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB" ) .. "\n\n" .. Engine.Localize( "@LUA_MENU_CODA_REGISTER_ENTRY_ERROR_DOB" )
	local f65_local7 = false
	local f65_local8 = false
	if f65_local0.reg_dob_year + f65_local1 < f65_local5 then
		f65_local7 = true
	elseif f65_local0.reg_dob_year + f65_local1 == f65_local5 then
		if f65_local0.reg_dob_month < f65_local4 then
			f65_local7 = true
		elseif f65_local0.reg_dob_month == f65_local4 then
			if f65_local0.reg_dob_day <= f65_local3 then
				f65_local7 = true
			else
				f65_arg0:dispatchEventToRoot( {
					name = "show_problem_icon",
					id = "cod_anywhere_register_day_icon"
				} )
				f65_arg0:dispatchEventToRoot( {
					name = "hide_problem_icon",
					id = "cod_anywhere_register_year_icon"
				} )
				f65_arg0:dispatchEventToRoot( {
					name = "hide_problem_icon",
					id = "cod_anywhere_register_month_icon"
				} )
			end
		else
			f65_arg0:dispatchEventToRoot( {
				name = "show_problem_icon",
				id = "cod_anywhere_register_month_icon"
			} )
			f65_arg0:dispatchEventToRoot( {
				name = "hide_problem_icon",
				id = "cod_anywhere_register_day_icon"
			} )
			f65_arg0:dispatchEventToRoot( {
				name = "hide_problem_icon",
				id = "cod_anywhere_register_year_icon"
			} )
		end
	else
		f65_arg0:dispatchEventToRoot( {
			name = "show_problem_icon",
			id = "cod_anywhere_register_year_icon"
		} )
		f65_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_month_icon"
		} )
		f65_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_day_icon"
		} )
	end
	if f65_local0.reg_dob_year + f65_local2 < f65_local5 then
		f65_local8 = true
	elseif f65_local0.reg_dob_year + f65_local2 == f65_local5 then
		if f65_local0.reg_dob_month < f65_local4 then
			f65_local8 = true
		elseif f65_local0.reg_dob_month == f65_local4 and f65_local0.reg_dob_day <= f65_local3 then
			f65_local8 = true
		end
	end
	if f65_local0.reg_dob_year == nil or not f65_local7 then
		if show_popup and show_popup == true then
			LUI.FlowManager.RequestPopupMenu( f65_arg0, "cod_anywhere_entry_error_popup", true, f65_arg1.controller, false, {
				extraMessage = f65_local6
			} )
		end
		return f65_local6
	else
		f65_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_year_icon"
		} )
		f65_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_month_icon"
		} )
		f65_arg0:dispatchEventToRoot( {
			name = "hide_problem_icon",
			id = "cod_anywhere_register_day_icon"
		} )
		f65_arg0:dispatchEventToRoot( {
			name = "change_disabled_state_subscribe",
			old_enough_notify = f65_local8
		} )
	end
end

function CheckShowConfirmButton( f66_arg0, f66_arg1 )
	local f66_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f66_arg0 )
	local f66_local1 = true
	if f66_local0.reg_firstname == nil or #f66_local0.reg_firstname == 0 or f66_local0.reg_lastname == nil or #f66_local0.reg_lastname == 0 or f66_local0.reg_zipcode == nil or #f66_local0.reg_zipcode == 0 or f66_local0.reg_community_name == nil or #f66_local0.reg_community_name == 0 or f66_local0.reg_email == nil or #f66_local0.reg_email == 0 or f66_local0.reg_password == nil or #f66_local0.reg_password == 0 or f66_local0.reg_password_confirm == nil or #f66_local0.reg_password_confirm == 0 then
		f66_local1 = false
	end
	local f66_local2 = {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = "",
		side = "right",
		clickable = false,
		priority = -2000
	}
	if f66_local1 == true then
		f66_local2.helper_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_CONFIRM" )
		f66_local2.clickable = true
		f66_local2.func = ContinueRegister
		f66_arg0:dispatchEventToRoot( f66_local2 )
		return true
	else
		f66_arg0:dispatchEventToRoot( f66_local2 )
		return false
	end
end

function ContinueRegister( f67_arg0, f67_arg1 )
	if (CheckShowConfirmButton( f67_arg0, f67_arg1 ) or false) == false then
		return 
	end
	local f67_local0 = false
	if RegisterConfirm( f67_arg0, f67_arg1, true ) == true then
		LUI.FlowManager.RequestPopupMenu( f67_arg0, "cod_anywhere_email_confirm_popup", true, f67_arg1.controller, false, {
			reg_menu = f67_arg0
		} )
	end
end

function RegisterConfirm( f68_arg0, f68_arg1, f68_arg2 )
	local f68_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f68_arg0 )
	local f68_local1 = {
		[#f68_local1 + 1] = VerifyUsername( f68_arg0, f68_arg1, f68_local0.reg_community_name, false ),
		[#f68_local1 + 1] = VerifyEmail( f68_arg0, f68_arg1, f68_local0.reg_email, false ),
		[#f68_local1 + 1] = VerifyPassword( f68_arg0, f68_arg1, f68_local0.reg_password, false ),
		[#f68_local1 + 1] = VerifyConfirmPassword( f68_arg0, f68_arg1, f68_local0.reg_password_confirm, false ),
		[#f68_local1 + 1] = VerifyDoB( f68_arg0, f68_arg1, f68_local0.reg_dob_year, false )
	}
	if #f68_local1 ~= 0 then
		local f68_local2 = ""
		for f68_local3 = 1, #f68_local1, 1 do
			f68_local2 = f68_local2 .. f68_local1[f68_local3]
			if f68_local3 < #f68_local1 then
				f68_local2 = f68_local2 .. ",\n"
			end
		end
		LUI.FlowManager.RequestPopupMenu( f68_arg0, "cod_anywhere_entry_error_popup", true, f68_arg1.controller, false, {
			extraMessage = f68_local2
		} )
	else
		if f68_arg2 == true then
			return true
		end
		local f68_local2 = f68_local0.reg_dob_month
		if f68_local0.reg_dob_month < 10 then
			f68_local2 = "0" .. f68_local0.reg_dob_month
		end
		local f68_local3 = f68_local0.reg_dob_day
		if f68_local0.reg_dob_day < 10 then
			f68_local3 = "0" .. f68_local0.reg_dob_day
		end
		local f68_local4 = f68_local0.reg_dob_year .. "-" .. f68_local2 .. "-" .. f68_local3
		local f68_local5 = RegistrationDefaults.country_list[f68_local0.reg_country].code
		local f68_local6 = nil
		if f68_local0.reg_gender == 1 then
			f68_local6 = "male"
		else
			f68_local6 = "female"
		end
		local f68_local7 = nil
		if f68_local0.reg_subscribe == 1 then
			f68_local7 = true
		else
			f68_local7 = false
		end
		CoDAnywhere.StartAccountCreation( f68_arg1.controller, f68_local0.reg_firstname, f68_local0.reg_lastname, f68_local0.reg_email, f68_local7, f68_local4, f68_local5, f68_local0.reg_zipcode, f68_local0.reg_password, f68_local0.reg_community_name, f68_local6 )
		LUI.ComScore.LogCreateAccount( f68_arg1.controller, f68_local7 )
	end
end

function RegistrationOptionsFeeder( f69_arg0 )
	local f69_local0 = nil
	Engine.MenuDvarsSetup( f69_arg0.exclusiveController )
	return {
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_firstname",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Input,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_FIRSTNAME" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_FIRSTNAME_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				field_edited_func = RegisterFirstNameChanged,
				text_alignment = LUI.Alignment.Center,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_FIRSTNAME" )
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_firstname_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_lastname",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Input,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_LASTNAME" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_LASTNAME_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				field_edited_func = RegisterLastNameChanged,
				text_alignment = LUI.Alignment.Center,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_LASTNAME" )
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_lastname_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_country",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_COUNTRY" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_COUNTRY_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = GetCountryText,
				button_left_func = function ( f70_arg0, f70_arg1 )
					return CountryPrev( f70_arg0, f70_arg1, f69_arg0.exclusiveController )
				end
				,
				button_right_func = function ( f71_arg0, f71_arg1 )
					return CountryNext( f71_arg0, f71_arg1, f69_arg0.exclusiveController )
				end
				
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_zip",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Input,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_ZIP" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_ZIP_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				field_edited_func = RegisterZipChanged,
				text_alignment = LUI.Alignment.Center,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_ZIP" )
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_username",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Input,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_USERNAME" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_USERNAME_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				field_edited_func = RegisterUsernameChanged,
				text_alignment = LUI.Alignment.Center,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_USERNAME" )
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_username_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_email",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Info,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_EMAIL" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_EMAIL_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = RegisterEmailDisplayChanged,
				button_action_func = RegisterEmailPopup,
				text_alignment = LUI.Alignment.Center,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_EMAIL" ),
				keyboard_type = CoD.KeyboardInputTypes.Email,
				max_length = 53,
				additional_handlers = {
					text_input_complete = RegisterEmailChanged
				}
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_email_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_password",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Input,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				field_edited_func = RegisterPasswordChanged,
				text_alignment = LUI.Alignment.Center,
				keyboard_type = CoD.KeyboardInputTypes.Password,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD" ),
				password_field = true
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_password_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_password_confirm",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Input,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASS_CONFIRM" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASS_CONFIRM_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				field_edited_func = RegisterConfirmPasswordChanged,
				text_alignment = LUI.Alignment.Center,
				keyboard_type = CoD.KeyboardInputTypes.Password,
				field_name = Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASS_CONFIRM" ),
				password_field = true
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_confirm_password_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_gender",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_GENDER" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_GENDER_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = GetGenderSelection,
				button_left_func = function ( f72_arg0, f72_arg1 )
					return GenderPrev( f72_arg0, f72_arg1, f69_arg0.exclusiveController )
				end
				,
				button_right_func = function ( f73_arg0, f73_arg1 )
					return GenderNext( f73_arg0, f73_arg1, f69_arg0.exclusiveController )
				end
				
			}
		},
		{
			type = "UIElement",
			id = "cod_anywhere_register_blank_spacer",
			focusable = false,
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = 0,
					right = 320,
					top = 0,
					bottom = 50
				}
			},
			children = {
				{
					type = "UIImage",
					states = {
						default = {
							topAnchor = true,
							bottomAnchor = true,
							leftAnchor = true,
							rightAnchor = true,
							left = -5,
							right = 435,
							top = 5,
							bottom = 105,
							alpha = 0.2,
							red = 0,
							green = 0,
							blue = 0
						}
					}
				},
				{
					type = "UIText",
					id = "cod_anywhere_register_dob_spacer",
					focusable = false,
					states = {
						default = CoD.ColorizeState( Colors.primary_text_color, {
							topAnchor = true,
							leftAnchor = true,
							bottomAnchor = false,
							rightAnchor = false,
							top = 15,
							bottom = CoD.TextSettings.TitleFontMedium.Height + 15,
							left = 0,
							left = 50,
							font = CoD.TextSettings.TitleFontMedium.Font,
							alignment = LUI.Alignment.Left,
							alpha = 0.5
						} )
					},
					properties = {
						text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB" )
					}
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_dob_month",
			states = DefaultDoBButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB_MONTH" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB_MONTH_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = GetMonthText,
				button_left_func = function ( f74_arg0, f74_arg1 )
					return MonthPrev( f74_arg0, f74_arg1, f69_arg0.exclusiveController )
				end
				,
				button_right_func = function ( f75_arg0, f75_arg1 )
					return MonthNext( f75_arg0, f75_arg1, f69_arg0.exclusiveController )
				end
				,
				text_default_color = Colors.secondary_text_color
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_month_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_dob_day",
			states = DefaultDoBButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB_DAY" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB_DAY_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = GetDayNum,
				button_left_func = function ( f76_arg0, f76_arg1 )
					return DayPrev( f76_arg0, f76_arg1, f69_arg0.exclusiveController )
				end
				,
				button_right_func = function ( f77_arg0, f77_arg1 )
					return DayNext( f77_arg0, f77_arg1, f69_arg0.exclusiveController )
				end
				,
				text_default_color = Colors.secondary_text_color
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_day_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_dob_year",
			states = DefaultDoBButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB_YEAR" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_DOB_YEAR_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = GetYearNum,
				button_left_func = function ( f78_arg0, f78_arg1 )
					return YearPrev( f78_arg0, f78_arg1, f69_arg0.exclusiveController )
				end
				,
				button_right_func = function ( f79_arg0, f79_arg1 )
					return YearNext( f79_arg0, f79_arg1, f69_arg0.exclusiveController )
				end
				,
				text_default_color = Colors.secondary_text_color
			},
			children = {
				{
					type = "UIImage",
					id = "cod_anywhere_register_year_icon",
					states = DefaultIconState,
					handlers = DefaultIconHandlers
				}
			}
		},
		{
			type = "UIElement",
			id = "cod_anywhere_register_blank_spacer2",
			focusable = false,
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = 0,
					right = 320,
					top = 0,
					bottom = 10
				}
			}
		},
		{
			type = "UIGenericButton",
			id = "cod_anywhere_register_subscribe",
			states = DefaultButtonStates,
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_SUBSCRIBE" ),
				desc_text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_SUBSCRIBE_DESC" ),
				content_width = ButtonDefaults.content_width,
				content_margin = ButtonDefaults.content_margin,
				text_padding_with_content = ButtonDefaults.text_padding_with_content,
				button_display_func = GetSubscribeSelection,
				button_left_func = function ( f80_arg0, f80_arg1 )
					return SubscribePrev( f80_arg0, f80_arg1, f69_arg0.exclusiveController )
				end
				,
				button_right_func = function ( f81_arg0, f81_arg1 )
					return SubscribeNext( f81_arg0, f81_arg1, f69_arg0.exclusiveController )
				end
				,
				additional_handlers = {
					menu_create = function ( f82_arg0, f82_arg1 )
						f82_arg0:setAlpha( 0 )
						f82_arg0:makeNotFocusable()
					end
					,
					change_disabled_state_subscribe = function ( f83_arg0, f83_arg1 )
						if f83_arg1.old_enough_notify then
							f83_arg0:makeFocusable()
							f83_arg0:setAlpha( 1 )
						else
							f83_arg0:makeNotFocusable()
							f83_arg0:setAlpha( 0 )
						end
					end
					
				}
			}
		}
	}
end

function coda_menu_setup( f84_arg0, f84_arg1 )
	local f84_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f84_arg0 )
	f84_local0.reg_firstname = RegistrationDefaults.reg_firstname
	f84_local0.reg_lastname = RegistrationDefaults.reg_lastname
	f84_local0.reg_country = RegistrationDefaults.reg_country
	f84_local0.reg_zipcode = RegistrationDefaults.reg_zipcode
	f84_local0.reg_dob_month = RegistrationDefaults.reg_dob_month
	f84_local0.reg_dob_day = RegistrationDefaults.reg_dob_day
	f84_local0.reg_dob_year = RegistrationDefaults.reg_dob_year
	f84_local0.reg_community_name = RegistrationDefaults.reg_community_name
	f84_local0.reg_email = RegistrationDefaults.reg_email
	f84_local0.reg_password = RegistrationDefaults.reg_password
	f84_local0.reg_password_confirm = RegistrationDefaults.reg_password_confirm
	f84_local0.reg_subscribe = RegistrationDefaults.reg_subscribe
	f84_local0.reg_gender = RegistrationDefaults.reg_gender
	f84_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

local f0_local7 = {
	reg_firstname = "",
	reg_lastname = "",
	reg_country = 1,
	reg_zipcode = "",
	reg_dob_month = 1,
	reg_dob_day = 1,
	reg_dob_year = 2000,
	reg_community_name = "",
	reg_email = "",
	reg_password = "",
	reg_password_confirm = "",
	reg_subscribe = 1,
	reg_gender = 1,
	is_leap_year = true,
	min_year = 1900,
	max_year = Engine.GetCurrentYear(),
	country_list = {
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_US",
			code = "US"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_AU",
			code = "AU"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_AT",
			code = "AT"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_BE",
			code = "BE"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_BR",
			code = "BR"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_CA",
			code = "CA"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_CZ",
			code = "CZ"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_DK",
			code = "DK"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_FI",
			code = "FI"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_FR",
			code = "FR"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_DE",
			code = "DE"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_GR",
			code = "GR"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_HU",
			code = "HU"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_IE",
			code = "IE"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_IT",
			code = "IT"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_MX",
			code = "MX"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_NL",
			code = "NL"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_NZ",
			code = "NZ"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_NO",
			code = "NO"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_PL",
			code = "PL"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_PT",
			code = "PT"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_RU",
			code = "RU"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_ES",
			code = "ES"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_SE",
			code = "SE"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_CH",
			code = "CH"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_GB",
			code = "GB"
		},
		{
			display_string = "@LUA_MENU_CODA_COUNTRY_JP",
			code = "JP"
		}
	},
	month_list = {
		"@LUA_MENU_CODA_REGISTER_MONTH_1",
		"@LUA_MENU_CODA_REGISTER_MONTH_2",
		"@LUA_MENU_CODA_REGISTER_MONTH_3",
		"@LUA_MENU_CODA_REGISTER_MONTH_4",
		"@LUA_MENU_CODA_REGISTER_MONTH_5",
		"@LUA_MENU_CODA_REGISTER_MONTH_6",
		"@LUA_MENU_CODA_REGISTER_MONTH_7",
		"@LUA_MENU_CODA_REGISTER_MONTH_8",
		"@LUA_MENU_CODA_REGISTER_MONTH_9",
		"@LUA_MENU_CODA_REGISTER_MONTH_10",
		"@LUA_MENU_CODA_REGISTER_MONTH_11",
		"@LUA_MENU_CODA_REGISTER_MONTH_12"
	},
	month_days = {
		31,
		28,
		31,
		30,
		31,
		30,
		31,
		31,
		30,
		31,
		30,
		31
	}
}
local f0_local8 = {}
local f0_local9 = Engine.Localize( "LUA_MENU_YES" )
local f0_local10 = Engine.Localize( "LUA_MENU_NO" )
f0_local7.subscribe_list = f0_local9
f0_local8 = {}
f0_local9 = Engine.Localize( "LUA_MENU_MALE" )
f0_local10 = Engine.Localize( "LUA_MENU_FEMALE" )
f0_local7.gender_list = f0_local9
RegistrationDefaults = f0_local7
DefaultButtonStates = {
	default = {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 750,
		top = 0,
		bottom = GenericButtonSettings.Styles.GradientButton.height
	}
}
DefaultDoBButtonStates = {
	default = {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 750,
		top = 0,
		bottom = GenericButtonSettings.Styles.GradientButton.height
	}
}
ButtonDefaults = {
	content_width = 400,
	content_margin = 56,
	text_padding_with_content = 50
}
DefaultIconState = {
	default = {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 10,
		right = 42,
		top = 1,
		bottom = 33,
		material = RegisterMaterial( "icon_new" ),
		alpha = 0
	},
	show = {
		alpha = 1
	}
}
DefaultIconHandlers = {
	show_problem_icon = function ( f85_arg0, f85_arg1, f85_arg2 )
		if f85_arg1.id == f85_arg0.id then
			f85_arg0:animateToState( "show", 0 )
		end
	end,
	hide_problem_icon = function ( f86_arg0, f86_arg1, f86_arg2 )
		if f86_arg1.id == f86_arg0.id then
			f86_arg0:animateToState( "default", 0 )
		end
	end
}
function cod_anywhere_registration_menu()
	return {
		type = "UIElement",
		id = "coda_registration",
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
		properties = {},
		handlers = {
			menu_create = coda_menu_setup,
			open_cod_anywhere_error_popup = f0_local4,
			open_cod_anywhere_success_popup = f0_local5,
			cod_anywhere_start_registration = RegisterConfirm,
			cod_anywhere_success_exit = MBh.LeaveMenu(),
			leave_platform_screen = LeaveCoDAnywhereMenu
		},
		children = {
			{
				type = "UIImage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = RegisterMaterial( "white" ),
						red = 0.1,
						green = 0.14,
						blue = 0.16,
						alpha = 0.85
					}
				}
			},
			{
				type = "generic_menu_title",
				id = "coda_registration_title_text_id",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_CODA_REGISTER_TITLE" )
				}
			},
			{
				type = "UIVerticalList",
				id = "coda_registration_vlist_id",
				states = {
					default = {
						alignment = LUI.Alignment.Top,
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = GenericMenuDims.menu_left,
						right = GenericMenuDims.menu_right,
						top = GenericMenuDims.menu_top,
						bottom = GenericMenuDims.menu_bottom_tall
					}
				},
				childrenFeeder = RegistrationOptionsFeeder
			},
			{
				type = "generic_menu_background",
				id = "coda_registration_desc_id",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						top = 96,
						bottom = 580,
						left = -450,
						right = -75
					}
				},
				properties = {
					top_offset = 0
				},
				children = {
					{
						type = "UIText",
						id = "coda_registration_desc_text_id",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								font = CoD.TextSettings.BodyFont24.Font,
								alignment = LUI.Alignment.Left,
								left = 15,
								right = -15,
								top = 15,
								bottom = CoD.TextSettings.BodyFont24.Height + 15,
								red = 1,
								green = 1,
								blue = 1
							}
						},
						properties = {
							text = ""
						},
						handlers = {
							set_button_info_text = function ( f88_arg0, f88_arg1 )
								if f88_arg1.text then
									f88_arg0:setText( f88_arg1.text )
								end
							end
							
						}
					},
					{
						type = "UIText",
						id = "coda_registration_ratings_text_id",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = true,
								font = CoD.TextSettings.BodyFont18.Font,
								alignment = LUI.Alignment.Left,
								left = 15,
								right = -15,
								top = -140,
								bottom = -140 + CoD.TextSettings.BodyFont18.Height,
								alpha = 0.4
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_CODA_REGISTER_RATINGS" )
						}
					}
				}
			},
			{
				type = "button_helper_text_main",
				id = "coda_registration_text_id"
			},
			{
				type = "UIBindButton",
				id = "coda_registration_bind_buttons_id",
				handlers = {
					button_secondary = function ( f89_arg0, f89_arg1 )
						LUI.FlowManager.RequestPopupMenu( f89_arg0, "cod_anywhere_quit_confirm_popup", false, f89_arg1.controller, false )
					end
					
				}
			}
		}
	}
end

function cod_anywhere_entry_error_popup()
	local f90_local0 = Engine.Localize( "@LUA_MENU_CODA_REGISTER_ENTRY_ERROR" )
	local f90_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "cod_anywhere_entry_error_popup" )
	if f90_local1 and f90_local1.extraMessage then
		f90_local0 = Engine.MarkLocalized( f90_local0 .. "\n" .. Engine.Localize( f90_local1.extraMessage ) )
	end
	return {
		type = "generic_confirmation_popup",
		id = "cod_anywhere_entry_error_popup",
		properties = {
			cancel_will_close = false,
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = f90_local0,
			button_text = Engine.Localize( "@LUA_MENU_CONTINUE" )
		}
	}
end

LUI.MenuBuilder.registerDef( "cod_anywhere_intro_popup", cod_anywhere_intro_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_registration_menu", cod_anywhere_registration_menu )
LUI.MenuBuilder.registerDef( "cod_anywhere_entry_error_popup", cod_anywhere_entry_error_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_import_popup", cod_anywhere_import_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_email_confirm_popup", cod_anywhere_email_confirm_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_agreement_popup", cod_anywhere_agreement_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_quit_confirm_popup", cod_anywhere_quit_confirm_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_sign_in_popup", cod_anywhere_sign_in_popup )
LockTable( _M )
