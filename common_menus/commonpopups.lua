local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function readingsavedevice()
	return {
		type = "generic_popup_message",
		id = "readingsavedevice_id",
		properties = {
			message_text = Engine.Localize( "@PLATFORM_READING_SAVE_DEVICE" )
		},
		handlers = {
			menu_close = MBh.EmitEventToRoot( {
				name = "finish_read_device"
			} )
		}
	}
end

f0_local0 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = Engine.GetDvarString( "com_errorTitle" )
	local f2_local1 = Engine.GetDvarString( "com_errorMessage" )
	local f2_local2 = {
		name = "update_title",
		title_text = f2_local0
	}
	local f2_local3 = {
		name = "update_message",
		message_text = f2_local1
	}
	f2_arg0:dispatchEventToChildren( f2_local2 )
	f2_arg0:dispatchEventToChildren( f2_local3 )
end

f0_local1 = function ()
	Engine.ClearError( Engine.GetFirstActiveController() )
end

function errorPopupClosePlus( f4_arg0, f4_arg1 )
	if Engine.ShowPSPlusUpsell then
		Engine.ShowPSPlusUpsell( f4_arg1.controller )
	end
end

function error_popmenu()
	return {
		type = "generic_confirmation_popup",
		id = "error_popup_id",
		handlers = {
			menu_create = f0_local0
		}
	}
end

function error_popmenu_party()
	return {
		type = "generic_confirmation_popup",
		id = "error_popmenu_party_id",
		handlers = {
			menu_create = f0_local0
		}
	}
end

function error_popmenu_psplus_party()
	return {
		type = "generic_confirmation_popup",
		id = "error_popmenu_party_plus_id",
		properties = {
			confirmation_action = errorPopupClosePlus
		},
		handlers = {
			menu_create = f0_local0
		}
	}
end

f0_local2 = function ( f8_arg0, f8_arg1 )
	DebugPrint( "QUIT GAME NOW" )
	Engine.Quit()
end

function quit_popmenu()
	return {
		type = "generic_yesno_popup",
		id = "quit_confirmation_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MENU_QUIT_WARNING" ),
			yes_action = f0_local2
		}
	}
end

function error_popmenu_submenu()
	return {
		type = "generic_confirmation_popup",
		id = "error_popmenu_submenu_id",
		handlers = {
			menu_create = f0_local0
		}
	}
end

local f0_local3 = function ( f11_arg0, f11_arg1 )
	Engine.Exec( "xsignin", f11_arg1.controller )
end

local f0_local4 = function ( f12_arg0, f12_arg1 )
	LUI.FlowManager.RequestAddMenu( f12_arg0, "boot_brightness", false, f12_arg1.controller, true, {} )
end

function no_profile_warning_popmenu()
	return {
		type = "generic_yesno_popup",
		id = "no_profile_warning_popmenu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_WARNING" ),
			message_text = Engine.Localize( "@MENU_SP_PROFILE_WARNING_SP" ),
			yes_action = f0_local3,
			no_action = f0_local4
		}
	}
end

local f0_local5 = function ( f14_arg0, f14_arg1 )
	Engine.DeleteSave( f14_arg1.controller )
end

function error_corrupt_savedata()
	return {
		type = "generic_confirmation_popup",
		id = "error_corrupt_savedata_id",
		properties = {
			cancel_will_close = false,
			popup_title = Engine.Localize( "@MENU_CORRUPT_SAVEDATA_TITLE" ),
			message_text = Engine.Localize( "@MENU_CORRUPT_SAVEDATA_MESSAGE" ),
			button_text = Engine.Localize( "@MENU_OK" ),
			confirmation_action = f0_local5
		}
	}
end

local f0_local6 = function ( f16_arg0, f16_arg1 )
	Engine.RetrySaveData( f16_arg1.controller )
end

local f0_local7 = function ( f17_arg0, f17_arg1 )
	Engine.ClearSaveDataErrors( f17_arg1.controller )
end

function savedata_failed_popmenu()
	return {
		type = "generic_yesno_popup",
		id = "savedata_failed_popmenu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_SAVEDATA_FAILED_TITLE" ),
			message_text = Engine.Localize( "@MENU_SAVEDATA_FAILED_MESSAGE" ),
			yes_action = f0_local6,
			no_action = f0_local7
		}
	}
end

function no_profile_force_popmenu()
	return {
		type = "generic_confirmation_popup",
		id = "no_profile_force_popmenu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_WARNING" ),
			message_text = Engine.Localize( "@LUA_MENU_PROFILE_FORCE_SP" ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	}
end

function throttle_error_popmenu()
	return {
		type = "generic_confirmation_popup",
		id = "throttle_error_popmenu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_WARNING" ),
			message_text = Engine.Localize( "@MENU_THROTTLE_ERROR" ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	}
end

function live_party_invite_popmenu()
	return {
		type = "generic_yesno_popup",
		id = "live_party_invite_popmenu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@XBOXLIVE_PARTY_INVITE" ),
			yes_text = Engine.Localize( "@XBOXLIVE_PARTY_INVITE_ACCEPT_NOW" ),
			yes_action = function ( f22_arg0, f22_arg1 )
				Friends.AcceptLivePartyInvitation( f22_arg1.controller )
			end
			,
			no_text = Engine.Localize( "@LUA_MENU_DECLINE" ),
			no_action = function ( f23_arg0, f23_arg1 )
				Friends.DeclineLivePartyInvitation( f23_arg1.controller )
			end
			
		}
	}
end

function live_party_streaming_incomplete_popmenu()
	return {
		type = "generic_confirmation_popup",
		id = "live_party_streaming_incomplete_popmenu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@PLATFORM_STREAMING_IN_PROGRESS" ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	}
end

function sign_in_as_sub_or_guest()
	return {
		type = "generic_yesno_popup",
		id = "sign_in_as_sub_or_guest_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_SIGN_IN_GUEST_OR_SUB_TITLE" ),
			message_text = Engine.Localize( "@MENU_SIGN_IN_GUEST_OR_SUB_TEXT" ),
			yes_text = Engine.Localize( "@MENU_SIGN_IN_GUEST_OR_SUB_YES" ),
			yes_action = function ( f26_arg0, f26_arg1 )
				Lobby.DoSubSignIn( f26_arg1.controller )
			end
			,
			no_text = Engine.Localize( "@MENU_SIGN_IN_GUEST_OR_SUB_NO" ),
			no_action = function ( f27_arg0, f27_arg1 )
				Lobby.DoGuestSignIn( f27_arg1.controller )
			end
			
		}
	}
end

function CancelAcceptingInvite( f28_arg0, f28_arg1 )
	local f28_local0 = f28_arg1.controller
	Engine.SetOnlineGame( false )
	Engine.SetSystemLink( false )
	Engine.SetDvarBool( "specialops", false )
	Engine.SetDvarBool( "practiceroundgame", false )
	Engine.SetDvarBool( "so_survival", false )
	Engine.Exec( "stopPrivateListen", f28_local0 )
	Engine.Exec( "coopStopSearch", f28_local0 )
	Engine.Exec( "useonlinestats 0", f28_local0 )
	Engine.Exec( "statsdownloadcancel", f28_local0 )
	Engine.Exec( "xstopparty WAITING_POPUP_CANCELED_ACTION", f28_local0 )
	Engine.Exec( "xstopprivateparty", f28_local0 )
	Engine.Exec( "xcancelconnectingdialog", f28_local0 )
	Engine.Exec( "forcesplitscreencontrol WAITING_POPUP_CANCELED_ACTION", f28_local0 )
	LUI.FlowManager.RequestLeaveMenu( f28_arg0 )
end

function popup_acceptinginvite()
	return {
		type = "live_dialog_text_box_with_cancel",
		id = "popup_acceptinginvite_id",
		properties = {
			message = Engine.Localize( "@MENU_POPUP_ACCEPTINVITE" ),
			cancel_func = CancelAcceptingInvite
		},
		handlers = {
			menu_create = function ()
				if AAR ~= nil then
					AAR.ClearAAR()
				end
			end
			
		}
	}
end

function UpdateTextDots( f31_arg0, f31_arg1 )
	assert( f31_arg0.properties.numDots )
	assert( f31_arg0.properties.message )
	local f31_local0 = f31_arg0.properties.numDots
	local f31_local1 = f31_arg0.properties.message
	f31_local0 = (f31_local0 + 1) % 12
	for f31_local2 = 1, f31_local0, 1 do
		local f31_local5 = f31_local2
		f31_local1 = f31_local1 .. ". "
	end
	f31_arg0:setText( f31_local1 )
	f31_arg0.properties.numDots = f31_local0
end

function createDot( f32_arg0, f32_arg1, f32_arg2 )
	local f32_local0 = f32_arg1 / 1.25
	local f32_local1 = f32_arg0 / 1.25
	local f32_local2 = 2
	return {
		type = "UIImage",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				left = f32_local1 - f32_local2,
				right = f32_local1 + f32_local2,
				top = f32_local0 - f32_local2,
				bottom = f32_local0 + f32_local2,
				material = RegisterMaterial( "widg_loading_circle" ),
				alpha = 0
			},
			state0 = {
				alpha = 0,
				scale = -1
			},
			state1 = {
				alpha = 1,
				scale = 0.6
			},
			state2 = {
				alpha = 1,
				scale = 0
			},
			state3 = {
				alpha = 0,
				scale = 0
			}
		},
		handlers = f32_arg2
	}
end

function loading_animation_widget()
	return {
		type = "UIImage",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				height = LoadingAnimationDims.Height,
				width = LoadingAnimationDims.Width,
				material = RegisterMaterial( CoD.Material.LoadingAnim ),
				alpha = 1
			}
		}
	}
end

function live_dialog_processing_widget()
	local f34_local0 = 1
	local f34_local1 = 300 / 3
	local f34_local2 = MBh.AnimateSequence( {
		{
			"state0",
			0 / f34_local0
		},
		{
			"state1",
			150 / f34_local0,
			true,
			true
		},
		{
			"state2",
			100 / f34_local0,
			true,
			true
		},
		{
			"state3",
			800 / f34_local0,
			true,
			true
		}
	} )
	return {
		type = "UIElement",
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
				type = "UIElement",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = -15,
						bottom = 15,
						left = -15,
						right = 15
					}
				},
				children = {
					createDot( -16, 0, {
						tick_0 = f34_local2
					} ),
					createDot( -14, -8, {
						tick_1 = f34_local2
					} ),
					createDot( -8, -14, {
						tick_2 = f34_local2
					} ),
					createDot( 0, -16, {
						tick_3 = f34_local2
					} ),
					createDot( 8, -14, {
						tick_4 = f34_local2
					} ),
					createDot( 14, -8, {
						tick_5 = f34_local2
					} ),
					createDot( 16, 0, {
						tick_6 = f34_local2
					} ),
					createDot( 14, 8, {
						tick_7 = f34_local2
					} ),
					createDot( 8, 14, {
						tick_8 = f34_local2
					} ),
					createDot( 0, 16, {
						tick_9 = f34_local2
					} ),
					createDot( -8, 14, {
						tick_10 = f34_local2
					} ),
					createDot( -14, 8, {
						tick_11 = f34_local2
					} ),
					{
						type = "UITimer",
						properties = {
							event = "anim_arrow",
							interval = f34_local1,
							disposable = false
						}
					},
					{
						type = "UIElement",
						handlers = {
							anim_arrow = function ( f35_arg0, f35_arg1 )
								f35_arg0.tick = f35_arg0.tick or 0
								local f35_local0 = f35_arg0:getParent()
								f35_local0:processEvent( {
									name = "tick_" .. f35_arg0.tick
								} )
								f35_arg0.tick = (f35_arg0.tick + 1) % 12
								f35_arg0.tick = f35_arg0.tick and 0 or f35_arg0.tick
							end
							
						}
					}
				}
			}
		}
	}
end

function live_dialog_popup_background()
	return {
		type = "UIElement",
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
				type = "generic_menu_background",
				properties = {
					top_offset = 0,
					fill_alpha = 1,
					use_background_tint = true
				}
			}
		}
	}
end

function AddLiveDialogFooterHelperText( f37_arg0, f37_arg1 )
	local f37_local0 = LUI.ButtonHelperText.helper_text_item( nil, Engine.Localize( "@LUA_MENU_CANCEL" ), ButtonMap.button_secondary, nil, nil )
	f37_local0.triggers_event = "button_secondary"
	f37_local0.id = "popup_cancel_text_id"
	local f37_local1 = Engine.IsConsoleGame()
	if not f37_local1 then
		f37_local1 = Engine.IsGamepadEnabled()
	end
	if not f37_local1 or not 33 then
		local f37_local2 = CoD.TextSettings.BodyFont.Height
	end
	if Engine.IsZombiesMode() and not f37_local1 then
		local f37_local2 = CoD.TextSettings.zmHeaderFont.Height + 6
	end
	f37_local0:registerAnimationState( "default", {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = true,
		left = -50,
		right = 50,
		bottom = Engine.IsCurrentGen() and -9 or -4,
		height = f37_local2
	} )
	f37_local0:animateToState( "default" )
	f37_local0:registerEventHandler( "virtual_keyboard_popup_active", MBh.EmitEvent( "popup_active" ) )
	f37_arg0:addElement( f37_local0 )
end

function live_dialog_text_box_with_cancel()
	local f38_local0 = {
		type = "UIElement",
		properties = {
			message = "",
			indent = 15,
			cancel_func = function ()
				
			end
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
		}
	}
	local f38_local1 = {}
	local f38_local2 = {
		type = "UIElement",
		id = "dialog_intermediate",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				alpha = 1
			},
			hidden = {
				alpha = 0
			}
		},
		handlers = {
			gain_focus = function ( f40_arg0, f40_arg1 )
				if f40_arg1.focusType ~= FocusType.MouseOver then
					f40_arg0:animateToState( "default" )
				end
			end,
			restore_focus = MBh.AnimateToState( "default" ),
			lose_focus = function ( f41_arg0, f41_arg1 )
				if f41_arg1.focusType ~= FocusType.MouseOver then
					f41_arg0:animateToState( "hidden" )
				end
			end
		}
	}
	local f38_local3 = {}
	local f38_local4 = {
		type = "generic_popup_screen_overlay"
	}
	local f38_local5 = {
		type = "UIElement",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				top = -75,
				width = DialogPopupDims.Width,
				height = DialogPopupDims.Height
			}
		}
	}
	local f38_local6 = {}
	local f38_local7 = MBh.DoMultiple
	local f38_local8 = {}
	local f38_local9 = AddLiveDialogFooterHelperText
	local f38_local10 = MBh.EmitEvent( "reposition_elements" )
	f38_local6.menu_create = f38_local7( f38_local9 )
	f38_local6.reposition_elements = function ( f42_arg0, f42_arg1 )
		local f42_local0 = 10
		local f42_local1, f42_local2, f42_local3, f42_local4 = GetTextDimensions( f42_arg0.properties.message, CoD.TextSettings.BodyFont.Font, CoD.TextSettings.BodyFont.Height )
		local f42_local5 = f42_local3 - f42_local1
		local f42_local6 = LoadingAnimationDims.Width + f42_local0 + f42_local5
		local f42_local7 = f42_arg0:getChildById( "popup_text_id" )
		f42_local7:registerAnimationState( "updated", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			top = -CoD.TextSettings.BodyFont.Height,
			bottom = 0,
			left = -1 * (f42_local6 * 0.5 - LoadingAnimationDims.Width + f42_local0),
			width = f42_local5 + f42_local0
		} )
		f42_local7:animateToState( "updated", 0 )
		local f42_local8 = f42_arg0:getChildById( "loading_animation_id" )
		f42_local8:registerAnimationState( "updated", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			left = -f42_local6 * 0.5,
			height = LoadingAnimationDims.Height,
			width = LoadingAnimationDims.Width
		} )
		f42_local8:animateToState( "updated", 0 )
		f42_arg0:registerAnimationState( "updated", {
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			width = f42_local6 + f42_local0 * 2,
			height = DialogPopupDims.Height
		} )
		f42_arg0:animateToState( "updated" )
	end
	
	f38_local5.handlers = f38_local6
	f38_local5.children = {
		{
			type = "live_dialog_popup_background"
		},
		{
			type = "UIText",
			id = "popup_text_id",
			properties = {
				message = MBh.Property( "message" ),
				text = MBh.Property( "message" ),
				indent = MBh.Property( "indent" )
			},
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					top = -CoD.TextSettings.TitleFontSmall.Height,
					bottom = 0,
					left = 0,
					right = 0,
					font = CoD.TextSettings.TitleFontSmall.Font,
					alignment = LUI.Alignment.Left,
					red = Colors.secondary_text_color.r,
					green = Colors.secondary_text_color.g,
					blue = Colors.secondary_text_color.b
				}
			}
		},
		{
			type = "loading_animation_widget",
			id = "loading_animation_id"
		}
	}
	f38_local6 = {
		type = "UIBindButton",
		handlers = {
			button_secondary = function ( f43_arg0, f43_arg1 )
				if f43_arg0.properties.cancel_func then
					f43_arg0.properties:cancel_func( f43_arg1 )
				end
			end
		}
	}
	f38_local3[1] = f38_local4
	f38_local3[2] = f38_local5
	f38_local3[3] = f38_local6
	f38_local2.children = f38_local3
	f38_local1[1] = f38_local2
	f38_local0.children = f38_local1
	return f38_local0
end

function live_dialog_text_box()
	return {
		type = "UIElement",
		properties = {
			message = "",
			indent = 15,
			top = -75,
			left = -DialogPopupDims.Width / 2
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
				type = "UIElement",
				id = "dialog_intermediate",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = 0,
						bottom = 0,
						left = 0,
						right = 0,
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				handlers = {
					gain_focus = function ( f45_arg0, f45_arg1 )
						if f45_arg1.focusType ~= FocusType.MouseOver then
							f45_arg0:animateToState( "default" )
						end
					end
					,
					restore_focus = MBh.AnimateToState( "default" ),
					lose_focus = function ( f46_arg0, f46_arg1 )
						if f46_arg1.focusType ~= FocusType.MouseOver then
							f46_arg0:animateToState( "hidden" )
						end
					end
					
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
								top = MBh.Property( "top" ),
								left = MBh.Property( "left" ),
								width = DialogPopupDims.Width,
								height = DialogPopupDims.Height
							}
						},
						handlers = {
							menu_create = MBh.EmitEvent( "reposition_elements" ),
							reposition_elements = function ( f47_arg0, f47_arg1 )
								local f47_local0 = 10
								local f47_local1, f47_local2, f47_local3, f47_local4 = GetTextDimensions( f47_arg0.properties.message, CoD.TextSettings.BodyFont.Font, CoD.TextSettings.BodyFont.Height )
								local f47_local5 = f47_local3 - f47_local1
								local f47_local6 = LoadingAnimationDims.Width + f47_local0 + f47_local5
								local f47_local7 = f47_arg0:getChildById( "popup_text_id" )
								f47_local7:registerAnimationState( "updated", {
									topAnchor = false,
									bottomAnchor = false,
									leftAnchor = false,
									rightAnchor = false,
									height = CoD.TextSettings.BodyFont.Height,
									left = -1 * (f47_local6 * 0.5 - LoadingAnimationDims.Width + f47_local0),
									width = f47_local5 + f47_local0
								} )
								f47_local7:animateToState( "updated", 0 )
								local f47_local8 = f47_arg0:getChildById( "loading_animation_id" )
								f47_local8:registerAnimationState( "updated", {
									topAnchor = false,
									bottomAnchor = false,
									leftAnchor = false,
									rightAnchor = false,
									left = -f47_local6 * 0.5,
									height = LoadingAnimationDims.Height,
									width = LoadingAnimationDims.Width
								} )
								f47_local8:animateToState( "updated", 0 )
								f47_arg0:registerAnimationState( "updated", {
									leftAnchor = false,
									topAnchor = false,
									rightAnchor = false,
									bottomAnchor = false,
									width = f47_local6 + f47_local0 * 2,
									height = DialogPopupDims.Height
								} )
								f47_arg0:animateToState( "updated" )
							end
							
						},
						children = {
							{
								type = "live_dialog_popup_background"
							},
							{
								type = "UIText",
								id = "popup_text_id",
								properties = {
									message = MBh.Property( "message" ),
									text = MBh.Property( "message" ),
									indent = MBh.Property( "indent" )
								},
								states = {
									default = {
										topAnchor = false,
										bottomAnchor = false,
										leftAnchor = false,
										rightAnchor = false,
										left = 0,
										right = 0,
										height = CoD.TextSettings.BodyFont.Height,
										font = CoD.TextSettings.BodyFont.Font,
										alignment = LUI.Alignment.Left,
										red = Colors.secondary_text_color.r,
										green = Colors.secondary_text_color.g,
										blue = Colors.secondary_text_color.b
									}
								}
							},
							{
								type = "loading_animation_widget",
								id = "loading_animation_id"
							}
						}
					}
				}
			}
		}
	}
end

function popup_redeem_duplicates_waiting()
	local f48_local0 = {
		type = "UIElement",
		properties = {
			waiting_for_cooldown_callback = function ()
				return true
			end,
			cooldown_complete_callback = function ()
				
			end
		}
	}
	local f48_local1 = {}
	local f48_local2 = {
		type = "generic_popup_screen_overlay"
	}
	local f48_local3 = {
		type = "UIElement",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				top = -75,
				width = DialogPopupDims.Width,
				height = DialogPopupDims.Height
			}
		}
	}
	local f48_local4 = {}
	local f48_local5 = MBh.DoMultiple
	local f48_local6 = {}
	local f48_local7 = AddLiveDialogFooterHelperText
	local f48_local8 = MBh.EmitEvent( "reposition_elements" )
	f48_local4.menu_create = f48_local5( f48_local7 )
	f48_local4.reposition_elements = function ( f51_arg0, f51_arg1 )
		local f51_local0 = 10
		local f51_local1, f51_local2, f51_local3, f51_local4 = GetTextDimensions( "@MENU_PLEASE_WAIT", CoD.TextSettings.TitleFontSmall.Font, CoD.TextSettings.TitleFontSmall.Height )
		local f51_local5 = f51_local3 - f51_local1
		local f51_local6 = LoadingAnimationDims.Width + f51_local0 + f51_local5
		local f51_local7 = f51_arg0:getChildById( "popup_text_id" )
		f51_local7:registerAnimationState( "updated", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			top = -CoD.TextSettings.TitleFontSmall.Height / 2,
			bottom = CoD.TextSettings.TitleFontSmall.Height / 2,
			left = -1 * (f51_local6 * 0.5 - LoadingAnimationDims.Width + f51_local0),
			width = f51_local5 + f51_local0
		} )
		f51_local7:animateToState( "updated", 0 )
		local f51_local8 = f51_arg0:getChildById( "loading_animation_id" )
		f51_local8:registerAnimationState( "updated", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			left = -f51_local6 * 0.5,
			height = LoadingAnimationDims.Height,
			width = LoadingAnimationDims.Width
		} )
		f51_local8:animateToState( "updated", 0 )
		f51_arg0:registerAnimationState( "updated", {
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			width = f51_local6 + f51_local0 * 2,
			height = DialogPopupDims.Height
		} )
		f51_arg0:animateToState( "updated" )
	end
	
	f48_local3.handlers = f48_local4
	f48_local3.children = {
		{
			type = "live_dialog_popup_background"
		},
		{
			type = "UIText",
			id = "popup_text_id",
			properties = {
				text = Engine.Localize( "@MENU_PLEASE_WAIT" )
			},
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					top = -CoD.TextSettings.TitleFontSmall.Height / 2,
					bottom = CoD.TextSettings.TitleFontSmall.Height / 2,
					left = 0,
					right = 0,
					font = CoD.TextSettings.TitleFontSmall.Font,
					alignment = LUI.Alignment.Left,
					red = Colors.secondary_text_color.r,
					green = Colors.secondary_text_color.g,
					blue = Colors.secondary_text_color.b
				}
			}
		},
		{
			type = "loading_animation_widget",
			id = "loading_animation_id"
		},
		{
			type = "UIBindButton",
			handlers = {
				button_secondary = function ( f52_arg0, f52_arg1 )
					LUI.FlowManager.RequestLeaveMenu( f52_arg0 )
				end
			}
		},
		{
			type = "UITimer",
			properties = {
				event = "check_waiting",
				interval = 100,
				disposable = false
			}
		},
		{
			type = "UIElement",
			handlers = {
				check_waiting = function ( f53_arg0, f53_arg1 )
					if not f53_arg0.properties.waiting_for_cooldown_callback() then
						f53_arg0.properties:cooldown_complete_callback( f53_arg1 )
					end
				end
			}
		}
	}
	f48_local1[1] = f48_local2
	f48_local1[2] = f48_local3
	f48_local0.children = f48_local1
	return f48_local0
end

function popup_connecting()
	return {
		type = "live_dialog_text_box_with_cancel",
		id = "popup_connecting_id",
		properties = {
			message = Engine.Localize( "@XBOXLIVE_POPUP_CONNECTION" ),
			cancel_func = LUI.common_menus.CommonPopups.CancelAcceptingInvite
		}
	}
end

local f0_local8 = function ( f55_arg0, f55_arg1 )
	local f55_local0 = Engine.Localize( "@MENU_NOTICE" )
	local f55_local1 = Engine.GetDvarString( "online_end_reason" )
	f55_arg0:dispatchEventToChildren( {
		name = "update_title",
		title_text = f55_local0
	} )
	f55_arg0:dispatchEventToChildren( {
		name = "update_message",
		message_text = f55_local1
	} )
end

local f0_local9 = function ( f56_arg0, f56_arg1 )
	Engine.ResolveError( f56_arg1.controller )
end

function menu_online_ended()
	return {
		type = "generic_confirmation_popup",
		id = "menu_online_ended",
		properties = {
			confirmation_action = f0_local9
		},
		handlers = {
			menu_create = f0_local8
		}
	}
end

local f0_local10 = function ( f58_arg0, f58_arg1 )
	LUI.FlowManager.RequestCloseAllMenus( f58_arg0 )
	Engine.TogglePause()
	f58_arg0:dispatchEventToRoot( {
		name = "toggle_pause_off"
	} )
end

function save_and_quit_yes_action( f59_arg0, f59_arg1 )
	Engine.SendSPMatchData()
	LUI.FlowManager.RequestLeaveMenuByName( "save_game_info_hud" )
	LUI.FlowManager.RequestAddMenu( f59_arg0, "save_game_info_hud", true, f59_arg1.controller, false )
end

local f0_local11 = function ( f60_arg0, f60_arg1 )
	Engine.SendSPMatchData()
	LUI.FlowManager.RequestLeaveMenuByName( "save_game_info_hud" )
	LUI.FlowManager.RequestAddMenu( f60_arg0, "save_game_info_hud", true, f60_arg1.controller, false, {
		continueAfterSave = true
	} )
end

local f0_local12 = function ( f61_arg0, f61_arg1 )
	Engine.Exec( "disconnect" )
	Engine.SetDvarBool( "inpubliclobby", false )
	Engine.AcceptInvite()
end

local f0_local13 = function ( f62_arg0, f62_arg1 )
	local f62_local0 = Engine.GetDvarBool( "sv_saveDeviceAvailable" )
	if not f62_local0 then
		f62_local0 = Engine.IsPS4()
	end
	if f62_local0 then
		LUI.FlowManager.RequestLeaveMenu( f62_arg0 )
	end
end

function SaveGameErrorCreate( f63_arg0, f63_arg1 )
	LUI.FlowManager.RequestLeaveMenuByName( "save_game_info_hud" )
	local f63_local0 = Engine.GetDvarBool( "sv_saveDeviceAvailable" )
	if not f63_local0 then
		f63_local0 = Engine.IsPS4()
	end
	if not f63_local0 then
		f63_arg0:addElement( LUI.UITimer.new( 200, "save_game_popup_tick" ) )
		f63_arg0:registerEventHandler( "save_game_popup_tick", f0_local13 )
	end
end

function SaveGameErrorFeeder( f64_arg0 )
	local f64_local0 = Engine.GetDvarBool( "sv_saveDeviceAvailable" )
	if not f64_local0 then
		f64_local0 = Engine.IsPS4()
	end
	local f64_local1 = Engine.IsXbox360()
	if f64_local1 then
		f64_local1 = Engine.GetDvarBool( "sv_saveGameAvailable" )
	end
	local f64_local2 = {}
	local f64_local3 = ""
	if f64_local0 then
		if f64_local1 then
			f64_local3 = Engine.Localize( "@MENU_WARNING_CHECKPOINT_RESET" )
		elseif Engine.IsPS4() then
			f64_local3 = Engine.Localize( "@PLATFORM_SAVE_ERROR" )
		else
			f64_local3 = Engine.Localize( "@MENU_NO_SAVE_DEVICE_WARNING_NOW_OKAY" )
		end
	else
		f64_local3 = Engine.Localize( "@MENU_NO_SAVE_DEVICE_WARNING" )
	end
	f64_local2[#f64_local2 + 1] = {
		type = "UIText",
		id = "desc_text",
		states = {
			default = {
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Center,
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 12,
				right = -12,
				top = 0,
				bottom = CoD.TextSettings.BodyFont.Height,
				red = 1,
				green = 1,
				blue = 1
			}
		},
		properties = {
			text = f64_local3
		}
	}
	local f64_local4 = ""
	if f64_local0 then
		if f64_local1 then
			f64_local4 = Engine.Localize( "@MENU_OVERWRITE_SAVE" )
		else
			f64_local4 = Engine.Localize( "@MENU_RETRY_SAVE" )
		end
	else
		f64_local4 = Engine.Localize( "@PLATFORM_SELECT_SAVE_DEVICE" )
	end
	f64_local2[#f64_local2 + 1] = {
		type = "UIGenericButton",
		id = "first_button",
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
			button_text = f64_local4,
			text_align_without_content = LUI.Alignment.Center,
			button_action_func = function ( f65_arg0, f65_arg1 )
				if f64_local0 then
					f0_local11( f65_arg0, f65_arg1 )
				else
					Engine.ForceSelectSaveDevice( f65_arg1.controller )
					local f65_local0 = Engine.GetLuiRoot()
					if f65_local0 and not LUI.FlowManager.IsInStack( f65_local0.flowManager, "sp_pause_menu" ) then
						Engine.TogglePause( f65_arg0, f65_arg1 )
					end
				end
			end
		}
	}
	f64_local2[#f64_local2 + 1] = {
		type = "UIGenericButton",
		id = "resume_game_nosave",
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
			button_text = Engine.Localize( "@MENU_RESUMEGAME_NOSAVE" ),
			text_align_without_content = LUI.Alignment.Center,
			button_action_func = function ( f66_arg0, f66_arg1 )
				f0_local10( f66_arg0, f66_arg1 )
				Engine.SaveRevert()
			end
		}
	}
	f64_local2[#f64_local2 + 1] = {
		type = "UIGenericButton",
		id = "quit_nosave",
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
			button_text = Engine.Localize( "@MENU_QUIT_NO_SAVE" ),
			text_align_without_content = LUI.Alignment.Center,
			button_action_func = function ( f67_arg0, f67_arg1 )
				Engine.SaveRevert()
				LUI.FlowManager.RequestPopupMenu( f67_arg0, "quit_confirm_popup", false, f67_arg1.controller, false )
			end
		}
	}
	if f64_local0 and not Engine.IsPS4() then
		f64_local2[#f64_local2 + 1] = {
			type = "UIGenericButton",
			id = "reselect_save_device",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( "@PLATFORM_RESELECT_SAVE_DEVICE" ),
				text_align_without_content = LUI.Alignment.Center,
				button_action_func = function ( f68_arg0, f68_arg1 )
					Engine.ForceSelectSaveDevice( f68_arg1.controller )
				end
			}
		}
	end
	return f64_local2
end

function save_game_error_popup()
	local f69_local0 = Engine.GetDvarBool( "sv_saveDeviceAvailable" )
	local f69_local1 = nil
	if f69_local0 then
		if Engine.IsPS4() then
			f69_local1 = Engine.Localize( "@MENU_ERROR" )
		else
			f69_local1 = Engine.Localize( "@PLATFORM_SAVE_ERROR_NOW_OKAY" )
		end
	else
		f69_local1 = Engine.Localize( "@PLATFORM_SAVE_ERROR" )
	end
	return {
		type = "generic_selectionList_popup",
		id = "save_game_error_popup_id",
		properties = {
			cancel_will_close = false,
			popup_title = f69_local1,
			popup_childfeeder = SaveGameErrorFeeder
		},
		handlers = {
			menu_create = SaveGameErrorCreate
		}
	}
end

function LostSelectedSaveDevicePopupConfirm( f70_arg0, f70_arg1 )
	Engine.Exec( "select_save_device" )
end

function lost_selected_save_device_popup()
	return {
		type = "generic_confirmation_popup",
		id = "lost_selected_save_device_popup_id",
		properties = {
			message_text = Engine.Localize( "@PLATFORM_SAVE_DEVICE_LOST" ),
			popup_title = Engine.Localize( "@MENU_WARNING" )
		},
		handlers = {
			menu_close = LostSelectedSaveDevicePopupConfirm
		}
	}
end

local f0_local14 = function ( f72_arg0, f72_arg1 )
	CoDAnywhere.IntegrateCACFile()
end

local f0_local15 = function ( f73_arg0, f73_arg1 )
	CoDAnywhere.DeleteCACFile()
end

function cac_elite_popup()
	return {
		type = "generic_yesno_popup",
		id = "cac_elite_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_COD_MOBILE_APP_DATA_TITLE" ),
			squadMembersChanged = 1,
			loadoutsChanged = 2,
			modifiedDay = 1,
			modifiedMonth = 10,
			modifiedYear = 2013,
			message_text = Engine.GetDvarString( "mobile_app_data_available" ),
			yes_action = f0_local14,
			no_action = f0_local15,
			yes_text = Engine.Localize( "@MENU_YES" ),
			no_text = Engine.Localize( "@MENU_NO" )
		}
	}
end

function quitYesAction( f75_arg0, f75_arg1 )
	Engine.Exec( "disconnect" )
end

function quit_no_save_confirm_popup()
	return {
		type = "generic_yesno_popup",
		id = "quit_no_save_confirm_popup_id",
		properties = {
			popup_title = Engine.Localize( "@PLATFORM_QUIT" ),
			message_text = Engine.Localize( "@MENU_QUIT_WARNING" ),
			yes_action = quitYesAction,
			yes_text = Engine.Localize( "@MENU_QUIT" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function quit_confirm_popup()
	return {
		type = "generic_yesno_popup",
		id = "quit_confirm_popup_id",
		properties = {
			popup_title = Engine.Localize( "@PLATFORM_QUIT" ),
			message_text = Engine.Localize( "@MENU_ARE_YOU_SURE_QUIT" ),
			yes_action = quitYesAction,
			yes_text = Engine.Localize( "@MENU_QUIT" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function save_and_quit_confirm_popup()
	return {
		type = "generic_yesno_popup",
		id = "save_and_quit_confirm_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_QUIT_WARNING" ),
			message_text = Engine.Localize( "@MENU_SAVEQUIT_TEXT" ),
			yes_action = save_and_quit_yes_action,
			yes_text = Engine.Localize( "@CGAME_CONTINUE_SAVING" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function save_and_quit_confirm_invited_popup()
	return {
		type = "generic_yesno_popup",
		id = "save_and_quit_confirm_invited_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_CONTINUE_SAVING" ),
			message_text = Engine.Localize( "@MENU_SAVEQUIT_TEXT" ),
			yes_action = save_and_quit_yes_action,
			no_action = f0_local12,
			yes_text = Engine.Localize( "@CGAME_CONTINUE_SAVING" ),
			no_text = Engine.Localize( "@MENU_CONTINUE_WITHOUT_SAVING" ),
			cancel_means_no = false,
			cancel_will_close = false
		}
	}
end

local f0_local16 = function ()
	return {
		type = "UIText",
		id = "save_game_loading_hud_id",
		properties = {
			text = Engine.Localize( "@CGAME_NOW_SAVING" ),
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 80,
				bottom = 120,
				left = 0,
				right = 0,
				font = CoD.TextSettings.TitleFont.Font,
				alignment = LUI.Alignment.Center,
				red = 1,
				green = 1,
				blue = 1
			}
		}
	}
end

local f0_local17 = function ( f81_arg0, f81_arg1 )
	local f81_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f81_arg0 )
	if not f81_local0.continueAfterSave then
		Engine.SetSaveExecOnSuccess( "disconnect" )
		Engine.SetDvarBool( "ui_skipMainLockout", true )
	end
	Engine.SaveDelay()
	Engine.WriteSave()
end

local f0_local18 = function ( f82_arg0, f82_arg1 )
	if f82_arg1.doContinue then
		local f82_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f82_arg0 )
		if f82_local0.continueAfterSave then
			f0_local10( f82_arg0, f82_arg1 )
			return 
		end
	end
	if f82_arg1.finished then
		Engine.SaveComplete()
	end
end

local f0_local19 = function ()
	return {
		type = "UIElement",
		id = "save_game_info_hud_id",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				botomAnchor = true
			}
		},
		handlers = {
			menu_create = f0_local17,
			save_event = f0_local18
		},
		children = {
			{
				type = "UIOwnerdraw",
				id = "save_game_info_background",
				properties = {
					ownerDraw = CoD.Ownerdraw.CGMissionObjectiveBackdrop
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						red = 0,
						green = 0,
						blue = 0,
						alpha = 0.5
					}
				}
			},
			{
				type = "UIText",
				id = "save_game_info_text",
				properties = {
					text = Engine.Localize( "@CGAME_NOW_SAVING" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = 80,
						bottom = 120,
						left = S1MenuDims.safe_area_horz,
						font = CoD.TextSettings.TitleFont.Font,
						alignment = LUI.Alignment.Left,
						red = 1,
						green = 1,
						blue = 1
					}
				}
			}
		}
	}
end

function menu_ps3_ui_bg()
	return {
		type = "UIImage",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				material = RegisterMaterial( "white" ),
				red = 0.1,
				green = 0.14,
				blue = 0.16,
				alpha = 0.85
			}
		}
	}
end

function controllerremoved_popmenu()
	return {
		type = "generic_popup_message",
		id = "controller_removed_id",
		properties = {
			message_text = Engine.Localize( "@PLATFORM_CONTROLLER_DISCONNECTED" )
		}
	}
end

if not Engine.IsConsoleGame() then
	function steam_overlay_required()
		return {
			type = "generic_confirmation_popup",
			id = "steam_overlay_required_id",
			properties = {
				popup_title = Engine.Localize( "@MENU_NOTICE" ),
				message_text = Engine.Localize( "@PLATFORM_UI_STEAM_OVERLAY_REQUIRED" )
			}
		}
	end
	
end
function ConfirmProfileChange( f87_arg0, f87_arg1 )
	DebugPrint( "Confirm profile change" )
	Engine.ConfirmXB3UserProfileChange( f87_arg1.controller )
	LUI.FlowManager.RequestLeaveMenu( f87_arg0 )
end

function IgnoreProfileChange( f88_arg0, f88_arg1 )
	DebugPrint( "Ignore profile change" )
	Engine.IgnoreXB3UserProfileChange( f88_arg1.controller )
	LUI.FlowManager.RequestLeaveMenu( f88_arg0 )
end

function user_changed_confirm_mp()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@MENU_PROFILE_PAIRING_CONFIRM" ),
			popup_title = Engine.Localize( "@MENU_WARNING" ),
			yes_text = Engine.Localize( "@MENU_YES" ),
			no_text = Engine.Localize( "@MENU_NO" ),
			yes_action = IgnoreProfileChange,
			no_action = ConfirmProfileChange,
			default_focus_index = 1
		}
	}
end

function controller_changed_confirm_mp()
	return {
		type = "generic_confirmation_popup",
		properties = {
			message_text = Engine.Localize( "@PLATFORM_UI_CONTROLLER_PAIRING_CONFIRM" ),
			popup_title = Engine.Localize( "@MENU_WARNING" )
		}
	}
end

function recipe_load_failed_popup()
	return {
		type = "generic_confirmation_popup",
		id = "recipe_load_failed_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MPUI_RECIPE_LOAD_FAILED" )
		}
	}
end

function recipe_save_failed_popup()
	return {
		type = "generic_confirmation_popup",
		id = "recipe_save_failed_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MPUI_RECIPE_SAVE_FAILED" )
		}
	}
end

function recipe_save_failed_no_guests_popup()
	return {
		type = "generic_confirmation_popup",
		id = "recipe_save_failed_no_guests_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MPUI_RULES_NOGUESTSAVE" )
		}
	}
end

function recipe_save_failed_no_device_popup()
	return {
		type = "generic_confirmation_popup",
		id = "recipe_save_failed_no_device_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MPUI_RULES_NOSAVEDEVICE" )
		}
	}
end

function ChooseLanguageOptions()
	local f95_local0 = {}
	local f95_local1 = Engine.GetSupportedLanguages()
	for f95_local2 = 1, #f95_local1, 1 do
		f95_local0[#f95_local0 + 1] = {
			type = "UIGenericButton",
			id = "language_button_" .. #f95_local0,
			listDefaultFocus = f95_local1[f95_local2].id == Engine.GetCurrentLanguage(),
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = f95_local1[f95_local2].name,
				language = f95_local1[f95_local2].id,
				button_action_func = function ( f96_arg0, f96_arg1 )
					if f96_arg0.properties.language ~= Engine.GetCurrentLanguage() then
						LUI.FlowManager.RequestAddMenu( f96_arg0, "choose_language_confirm_popup", false, f96_arg1.controller, true, {
							language = f96_arg0.properties.language
						} )
					else
						Engine.SetLanguage( f96_arg0.properties.language )
						LUI.FlowManager.RequestLeaveMenu( f96_arg0 )
						local f96_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f96_arg0 )
						if f96_local0 and f96_local0.callback ~= nil then
							f96_local0.callback()
						end
					end
				end
			}
		}
		if f95_local1[f95_local2].name == "Arabic" then
			local f95_local5 = f95_local0[#f95_local0]
			local f95_local6 = f95_local5.properties.substyle.height
			local f95_local7 = RegisterMaterial( "ui_language_arabic" )
			local f95_local8, f95_local9 = GetMaterialDimensions( f95_local7 )
			f95_local8 = f95_local6 * f95_local8 / f95_local9
			f95_local9 = f95_local6
			local f95_local10 = RegisterMaterial( "ui_language_arabic_focused" )
			local f95_local11, f95_local12 = GetMaterialDimensions( f95_local10 )
			f95_local11 = f95_local6 * f95_local11 / f95_local12
			f95_local12 = f95_local6
			f95_local5.properties.button_text = ""
			f95_local5.children = {
				{
					type = "UIImage",
					states = {
						default = {
							leftAnchor = false,
							topAnchor = false,
							rightAnchor = false,
							bottomAnchor = false,
							material = f95_local7,
							width = f95_local8,
							height = f95_local9
						},
						focused = {
							leftAnchor = false,
							topAnchor = false,
							rightAnchor = false,
							bottomAnchor = false,
							material = f95_local10,
							width = f95_local11,
							height = f95_local12
						}
					},
					handlers = {
						gain_focus = function ( f97_arg0 )
							f97_arg0:animateToState( "focused" )
						end,
						lose_focus = function ( f98_arg0 )
							f98_arg0:animateToState( "default" )
						end
					}
				}
			}
		end
	end
	return f95_local0
end

function choose_language_popup()
	return {
		type = "generic_selectionList_popup",
		id = "choose_language_popup_id",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CHOOSE_LANGUAGE" ),
			popup_childfeeder = ChooseLanguageOptions
		},
		handlers = {
			menu_create = function ( f100_arg0 )
				local f100_local0 = Engine.GetSupportedLanguages()
				for f100_local1 = 1, #f100_local0, 1 do
					if f100_local0[f100_local1].name == "Arabic" then
						local f100_local4 = f100_arg0:getFirstDescendentById( "title" )
						local f100_local5 = CoD.TextSettings.TitleFontMediumLarge.Height
						local f100_local6 = RegisterMaterial( "ui_choose_language_arabic" )
						local f100_local7, f100_local8 = GetMaterialDimensions( f100_local6 )
						LUI.MenuBuilder.BuildAddChild( f100_local4, {
							type = "UIImage",
							states = {
								default = {
									leftAnchor = false,
									topAnchor = true,
									rightAnchor = true,
									bottomAnchor = false,
									material = f100_local6,
									width = f100_local5 * f100_local7 / f100_local8,
									height = f100_local5
								}
							}
						} )
						break
					end
				end
			end
			
		}
	}
end

function choose_language_confirm_popup()
	return {
		type = "generic_confirmation_popup",
		id = "choose_language_confirm_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_CONFIRM_LANGUAGE" ),
			button_text = Engine.Localize( "@MENU_CONTINUE" ),
			confirmation_action = function ( f102_arg0, f102_arg1 )
				local f102_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f102_arg0 )
				Engine.SetLanguage( f102_local0.language )
			end
			
		}
	}
end

local f0_local20 = function ( f103_arg0, f103_arg1 )
	local f103_local0 = Engine.GetLuiRoot()
	Engine.ExecNow( "profile_toggleEnableGamepad" )
	LUI.FlowManager.tryAddMouseCursor( f103_local0 )
	Engine.Exec( "updategamerprofile" )
end

function no_controller_initial_popup()
	return {
		type = "generic_yesno_popup",
		id = "no_controller_initial_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MENU_NO_CONTROLLER_INITIAL" ),
			yes_action = f0_local20
		}
	}
end

local f0_local21 = function ( f105_arg0, f105_arg1 )
	Engine.ExecNow( "profile_toggleEnableGamepad 1" )
	Engine.ExecNow( "updategamerprofile" )
	f105_arg0:dispatchEventToRoot( {
		name = "refresh_button_helper",
		dispatchChildren = true
	} )
end

local f0_local22 = function ( f106_arg0, f106_arg1 )
	Engine.ExecNow( "profile_toggleEnableGamepad 0" )
	Engine.ExecNow( "updategamerprofile" )
end

function controller_initial_popup()
	return {
		type = "generic_yesno_popup",
		id = "controller_initial_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MENU_CONTROLLER_INITIAL" ),
			yes_action = f0_local21,
			no_action = f0_local22
		}
	}
end

function asd_megapack_confirm_popup()
	return {
		type = "generic_confirmation_popup",
		id = "asd_megapack_confirm_popup_id",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_ASD_MEGAPACK_RECEIVED_MESSAGE_TITLE" ),
			message_text = Engine.Localize( "@LUA_MENU_ASD_MEGAPACK_RECEIVED_MESSAGE" )
		}
	}
end

LUI.MenuBuilder.registerDef( "live_dialog_text_box_with_cancel", live_dialog_text_box_with_cancel )
LUI.MenuBuilder.registerDef( "live_dialog_text_box", live_dialog_text_box )
LUI.MenuBuilder.registerDef( "loading_animation_widget", loading_animation_widget )
LUI.MenuBuilder.registerDef( "live_dialog_processing_widget", live_dialog_processing_widget )
LUI.MenuBuilder.registerDef( "live_dialog_popup_background", live_dialog_popup_background )
LUI.MenuBuilder.registerDef( "error_popmenu_party", error_popmenu_party )
LUI.MenuBuilder.registerDef( "error_popmenu_psplus_party", error_popmenu_psplus_party )
LUI.MenuBuilder.registerDef( "live_party_invite_popmenu", live_party_invite_popmenu )
LUI.MenuBuilder.registerDef( "live_party_streaming_incomplete_popmenu", live_party_streaming_incomplete_popmenu )
LUI.MenuBuilder.registerDef( "sign_in_as_sub_or_guest", sign_in_as_sub_or_guest )
LUI.MenuBuilder.registerDef( "popup_acceptinginvite", popup_acceptinginvite )
LUI.MenuBuilder.registerDef( "popup_redeem_duplicates_waiting", popup_redeem_duplicates_waiting )
LUI.MenuBuilder.registerDef( "popup_connecting", popup_connecting )
LUI.MenuBuilder.registerDef( "error_popmenu_submenu", error_popmenu_submenu )
LUI.MenuBuilder.registerDef( "readingsavedevice", readingsavedevice )
LUI.MenuBuilder.registerDef( "error_corrupt_savedata", error_corrupt_savedata )
LUI.MenuBuilder.registerDef( "savedata_failed_popmenu", savedata_failed_popmenu )
LUI.MenuBuilder.registerDef( "error_popmenu", error_popmenu )
LUI.MenuBuilder.registerDef( "quit_popmenu", quit_popmenu )
LUI.MenuBuilder.registerPopupDef( "no_profile_warning_popmenu", no_profile_warning_popmenu, nil, true )
LUI.MenuBuilder.registerPopupDef( "no_profile_force_popmenu", no_profile_force_popmenu, nil, true )
LUI.MenuBuilder.registerPopupDef( "throttle_error_popmenu", throttle_error_popmenu, nil, true )
LUI.MenuBuilder.registerDef( "quit_no_save_confirm_popup", quit_no_save_confirm_popup )
LUI.MenuBuilder.registerDef( "quit_confirm_popup", quit_confirm_popup )
LUI.MenuBuilder.registerDef( "save_and_quit_confirm_popup", save_and_quit_confirm_popup )
LUI.MenuBuilder.registerDef( "save_and_quit_confirm_invited_popup", save_and_quit_confirm_invited_popup )
LUI.MenuBuilder.registerDef( "save_game_error_popup", save_game_error_popup )
LUI.MenuBuilder.registerDef( "lost_selected_save_device_popup", lost_selected_save_device_popup )
LUI.MenuBuilder.registerDef( "save_game_loading_hud", f0_local16 )
LUI.MenuBuilder.registerDef( "save_game_info_hud", f0_local19 )
LUI.MenuBuilder.registerDef( "menu_ps3_ui_bg", menu_ps3_ui_bg )
LUI.MenuBuilder.registerDef( "menu_online_ended", menu_online_ended )
LUI.MenuBuilder.registerDef( "controllerremoved_popmenu", controllerremoved_popmenu )
LUI.MenuBuilder.registerDef( "user_changed_confirm_mp", user_changed_confirm_mp )
LUI.MenuBuilder.registerDef( "controller_changed_confirm_mp", controller_changed_confirm_mp )
LUI.MenuBuilder.registerPopupDef( "recipe_load_failed_popup", recipe_load_failed_popup, nil, true )
LUI.MenuBuilder.registerPopupDef( "recipe_save_failed_popup", recipe_save_failed_popup, nil, true )
LUI.MenuBuilder.registerPopupDef( "recipe_save_failed_no_guests_popup", recipe_save_failed_no_guests_popup, nil, true )
LUI.MenuBuilder.registerPopupDef( "recipe_save_failed_no_device_popup", recipe_save_failed_no_device_popup, nil, true )
LUI.MenuBuilder.registerDef( "cac_elite_popup", cac_elite_popup )
LUI.MenuBuilder.registerPopupDef( "choose_language_popup", choose_language_popup )
LUI.MenuBuilder.registerPopupDef( "choose_language_confirm_popup", choose_language_confirm_popup )
LUI.MenuBuilder.registerPopupDef( "asd_megapack_confirm_popup", asd_megapack_confirm_popup )
if not Engine.IsConsoleGame() then
	LUI.MenuBuilder.registerDef( "steam_overlay_required", steam_overlay_required )
end
LUI.MenuBuilder.registerPopupDef( "no_controller_initial_popup", no_controller_initial_popup )
LUI.MenuBuilder.registerPopupDef( "controller_initial_popup", controller_initial_popup )
LUI.FlowManager.RegisterStackPopBehaviour( "error_popmenu", f0_local1 )
LUI.FlowManager.RegisterStackPopBehaviour( "error_popmenu_party", f0_local1 )
LUI.FlowManager.RegisterStackPopBehaviour( "error_popmenu_submenu", f0_local1 )
LUI.FlowManager.RegisterStackPopBehaviour( "error_popmenu_psplus_party", f0_local1 )
LockTable( _M )
