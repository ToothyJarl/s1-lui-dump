local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function SinglePlayerDisableFunction( f1_arg0, f1_arg1 )
	return not Engine.IsMultiplayer()
end

function GetDisplay( f2_arg0 )
	return Engine.GetBinding( f2_arg0 )
end

function bindKey( f3_arg0 )
	Engine.BindKey( f3_arg0 )
end

function GamepadDisabledFunc( f4_arg0, f4_arg1 )
	return Engine.IsGamepadEnabled()
end

function OptionsWindowRefresh( f5_arg0, f5_arg1 )
	if f5_arg1.source_input == "button_action" or f5_arg1.source_input == "key_bound" then
		f5_arg0:processEvent( {
			name = "refresh_disabled"
		} )
		f5_arg0:processEvent( {
			name = "content_refresh"
		} )
	end
end

function OptionsWindowTriggerRefresh( f6_arg0, f6_arg1 )
	f6_arg0:dispatchEventToRoot( {
		name = "options_window_refresh",
		source_input = f6_arg1.name,
		immediate = true
	} )
end

function ControlBindFactory( f7_arg0, f7_arg1, f7_arg2 )
	local f7_local0 = {
		type = "UIGenericButton",
		id = "bind_" .. f7_arg2
	}
	local f7_local1 = {
		variant = GenericButtonSettings.Variants.Info,
		button_text = Engine.Localize( f7_arg0 )
	}
	local f7_local2
	if f7_arg1 then
		f7_local2 = Engine.Localize( f7_arg1 )
		if not f7_local2 then
		
		else
			f7_local1.desc_text = f7_local2
			f7_local1.content_width = 250
			f7_local1.button_display_func = function ( f8_arg0, f8_arg1 )
				return GetDisplay( f7_arg2 )
			end
			
			f7_local1.button_action_func = function ( f9_arg0, f9_arg1 )
				Engine.BindKey( f7_arg2 )
				OptionsWindowTriggerRefresh( f9_arg0, f9_arg1 )
			end
			
			f7_local0.properties = f7_local1
			f7_local0.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" ),
				key_bound = OptionsWindowTriggerRefresh
			}
			return f7_local0
		end
	end
	f7_local2 = ""
end

function OptionFactory( f10_arg0, f10_arg1, f10_arg2, f10_arg3 )
	local f10_local0 = nil
	local f10_local1 = 1
	local f10_local2 = Engine.GetDvarType( f10_arg0 )
	if f10_local2 == DvarTypeTable.DvarString then
		f10_local0 = Engine.GetDvarString( f10_arg0 )
	elseif f10_local2 == DvarTypeTable.DvarInt then
		f10_local0 = Engine.GetDvarInt( f10_arg0 )
	elseif f10_local2 == DvarTypeTable.DvarBool then
		f10_local0 = Engine.GetDvarBool( f10_arg0 )
	end
	for f10_local6, f10_local7 in pairs( f10_arg3 ) do
		if f10_local7.value == f10_local0 then
			f10_local1 = f10_local6
			break
		end
	end
	f10_local3 = function ( f11_arg0, f11_arg1 )
		if f10_arg0 == "ui_mousePitch" then
			if Engine.GetDvarBool( f10_arg0 ) then
				Engine.SetDvarFloat( "m_pitch", MousePitchTable.PitchFloat )
			else
				Engine.SetDvarFloat( "m_pitch", -MousePitchTable.PitchFloat )
			end
		end
		if f10_local2 == DvarTypeTable.DvarString then
			Engine.SetDvarString( f10_arg0, f10_arg3[f10_local1].value )
		elseif f10_local2 == DvarTypeTable.DvarInt then
			Engine.SetDvarInt( f10_arg0, f10_arg3[f10_local1].value )
		elseif f10_local2 == DvarTypeTable.DvarBool then
			Engine.SetDvarBool( f10_arg0, f10_arg3[f10_local1].value )
		end
	end
	
	f10_local4 = {
		type = "UIGenericButton",
		id = "option_" .. f10_arg0
	}
	f10_local5 = {
		variant = GenericButtonSettings.Variants.Select,
		button_text = Engine.Localize( f10_arg1 )
	}
	if f10_arg2 then
		f10_local6 = Engine.Localize( f10_arg2 )
		if not f10_local6 then
		
		else
			f10_local5.desc_text = f10_local6
			f10_local5.button_display_func = function ( f12_arg0, f12_arg1 )
				return Engine.Localize( f10_arg3[f10_local1].text )
			end
			
			f10_local5.button_left_func = function ( f13_arg0, f13_arg1 )
				f10_local1 = 1 + (#f10_arg3 + f10_local1 - 1 - 1) % #f10_arg3
				f10_local3( f13_arg0, f13_arg1 )
			end
			
			f10_local5.button_right_func = function ( f14_arg0, f14_arg1 )
				f10_local1 = 1 + (f10_local1 - 1 + 1) % #f10_arg3
				f10_local3( f14_arg0, f14_arg1 )
			end
			
			f10_local4.properties = f10_local5
			return f10_local4
		end
	end
	f10_local6 = ""
end

function OptionFactoryProfileData( f15_arg0, f15_arg1, f15_arg2, f15_arg3, f15_arg4, f15_arg5 )
	local f15_local0 = Engine.GetProfileData( f15_arg0 )
	local f15_local1 = 1
	for f15_local5, f15_local6 in pairs( f15_arg4 ) do
		if f15_local6.value == f15_local0 then
			f15_local1 = f15_local5
			break
		end
	end
	f15_local2 = function ( f16_arg0, f16_arg1 )
		Engine.Exec( f15_arg1 )
	end
	
	f15_local3 = {
		type = "UIGenericButton",
		id = "option_" .. f15_arg0,
		disabledFunc = f15_arg5 or function ()
			return false
		end
		
	}
	f15_local4 = {
		variant = GenericButtonSettings.Variants.Select,
		button_text = Engine.Localize( f15_arg2 )
	}
	if f15_arg3 then
		f15_local5 = Engine.Localize( f15_arg3 )
		if not f15_local5 then
		
		else
			f15_local4.desc_text = f15_local5
			f15_local4.button_display_func = function ( f18_arg0, f18_arg1 )
				return Engine.Localize( f15_arg4[f15_local1].text )
			end
			
			f15_local4.button_left_func = function ( f19_arg0, f19_arg1 )
				f15_local1 = 1 + (#f15_arg4 + f15_local1 - 1 - 1) % #f15_arg4
				f15_local2( f19_arg0, f19_arg1 )
			end
			
			f15_local4.button_right_func = function ( f20_arg0, f20_arg1 )
				f15_local1 = 1 + (f15_local1 - 1 + 1) % #f15_arg4
				f15_local2( f20_arg0, f20_arg1 )
			end
			
			f15_local3.properties = f15_local4
			return f15_local3
		end
	end
	f15_local5 = ""
end

function SliderOptionFactory( f21_arg0, f21_arg1, f21_arg2, f21_arg3, f21_arg4, f21_arg5, f21_arg6, f21_arg7 )
	local f21_local0 = function ( f22_arg0, f22_arg1, f22_arg2 )
		Engine.SetDvarFloat( f21_arg0, math.min( f22_arg1, math.max( f22_arg0, Engine.GetDvarFloat( f21_arg0 ) + f22_arg2 ) ) )
		Engine.ExecNow( "profile_menuDvarsFinish" )
	end
	
	local f21_local1 = {
		type = "UIGenericButton",
		id = "options_" .. f21_arg0
	}
	local f21_local2 = {
		button_text = Engine.Localize( f21_arg1 )
	}
	local f21_local3
	if f21_arg2 then
		f21_local3 = Engine.Localize( f21_arg2 )
		if not f21_local3 then
		
		else
			f21_local2.desc_text = f21_local3
			f21_local2.variant = GenericButtonSettings.Variants.Slider
			f21_local2.button_display_func = function ( f23_arg0, f23_arg1 )
				return (Engine.GetDvarFloat( f21_arg0 ) - f21_arg3) / (f21_arg4 - f21_arg3)
			end
			
			f21_local2.button_left_func = function ( f24_arg0, f24_arg1 )
				f21_local0( f21_arg3, f21_arg4, -f21_arg5 )
			end
			
			f21_local2.button_right_func = function ( f25_arg0, f25_arg1 )
				f21_local0( f21_arg3, f21_arg4, f21_arg5 )
			end
			
			f21_local2.button_over_func = MBh.EmitEventToRoot( "brightness_over" )
			f21_local2.button_up_func = MBh.EmitEventToRoot( "brightness_up" )
			f21_local1.properties = f21_local2
			return f21_local1
		end
	end
	f21_local3 = ""
end

function OptionsFeeder( f26_arg0 )
	local f26_local0 = {}
	local f26_local1 = {}
	Engine.ExecNow( "profile_menuDvarsSetup" )
	f26_local0[#f26_local0 + 1] = SliderOptionFactory( "sensitivity", "@MENU_MOUSE_SENSITIVITY", nil, SliderBounds.MouseSensitivity.Min, SliderBounds.MouseSensitivity.Max, SliderBounds.MouseSensitivity.Step )
	if SinglePlayerDisableFunction() then
		f26_local1 = {
			{
				text = "@LUA_MENU_YES",
				value = true
			},
			{
				text = "@LUA_MENU_NO",
				value = false
			}
		}
	else
		f26_local1 = {
			{
				text = "@LUA_MENU_YES",
				value = "1"
			},
			{
				text = "@LUA_MENU_NO",
				value = "0"
			}
		}
	end
	f26_local0[#f26_local0 + 1] = OptionFactory( "ui_mousePitch", "@MENU_INVERT_MOUSE", nil, f26_local1 )
	f26_local0[#f26_local0 + 1] = OptionFactory( "m_filter", "@MENU_SMOOTH_MOUSE", nil, {
		{
			text = "@LUA_MENU_YES",
			value = true
		},
		{
			text = "@LUA_MENU_NO",
			value = false
		}
	} )
	if Engine.GetDvarString( "mapname" ) == "df_fly" then
		f26_local0[#f26_local0 + 1] = OptionFactoryProfileData( "invertedFlightPitch", "profile_toggleInvertedFlightPitch", "LUA_SP_COMMON_FLIGHT_PITCH_INVERSION", "LUA_MENU_FLIGHT_PITCH_INVERSION_DESC", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		}, GamepadDisabledFunc )
	else
		f26_local0[#f26_local0 + 1] = OptionFactory( "cl_freelook", "@MENU_FREE_LOOK", nil, {
			{
				text = "@LUA_MENU_YES",
				value = true
			},
			{
				text = "@LUA_MENU_NO",
				value = false
			}
		} )
	end
	f26_local0[#f26_local0 + 1] = ControlBindFactory( "@MENU_LOOK_UP", nil, "+lookup" )
	f26_local0[#f26_local0 + 1] = ControlBindFactory( "@MENU_LOOK_DOWN", nil, "+lookdown" )
	f26_local0[#f26_local0 + 1] = ControlBindFactory( "@MENU_HOLD_MOUSE_LOOK", nil, "+mlook" )
	f26_local0[#f26_local0 + 1] = ControlBindFactory( "@MENU_CENTER_VIEW", nil, "centerview" )
	return f26_local0
end

function OptionsMainCreate( f27_arg0, f27_arg1 )
	f27_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

function OptionsMainClose( f28_arg0, f28_arg1 )
	Engine.ExecNow( "profile_menuDvarsFinish" )
end

function look_controls_vlist()
	return {
		type = "UIStencil",
		children = {
			{
				type = "UIVerticalList",
				childrenFeeder = OptionsFeeder,
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = -25,
						top = 0,
						bottom = 0
					}
				}
			}
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = GenericMenuDims.menu_left,
				right = GenericMenuDims.menu_right_wide,
				top = GenericMenuDims.menu_top,
				bottom = GenericMenuDims.menu_bottom
			}
		},
		handlers = {
			options_window_refresh = OptionsWindowRefresh
		}
	}
end

function look_controls()
	local f30_local0 = 0
	if not Engine.IsMultiplayer() and not Engine.InFrontend() then
		f30_local0 = 0.5
	end
	return {
		type = "UIElement",
		id = "look_controls_id",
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
			menu_create = OptionsMainCreate,
			menu_close = OptionsMainClose
		},
		children = LUI.PCOptions.AddBkgChildren( "look_controls", {
			{
				type = "UIImage",
				id = "darkenWorldBlurOverlay",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						material = RegisterMaterial( "black" ),
						alpha = f30_local0,
						color = Colors.white
					}
				}
			},
			{
				type = "generic_menu_title",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_LOOK" )
				}
			},
			{
				type = "look_controls_vlist",
				id = "look_controls_vlist_id"
			},
			LUI.MenuTemplate.GetMenuDescriptionType( nil, 7 ),
			{
				type = "button_helper_text_main",
				id = "button_helper_text_id"
			},
			{
				type = "UIBindButton",
				id = "back_button",
				handlers = {
					button_secondary = MBh.LeaveMenu()
				}
			}
		} )
	}
end

LUI.MenuBuilder.registerDef( "look_controls_vlist", look_controls_vlist )
LUI.MenuBuilder.registerDef( "look_controls", look_controls )
LockTable( _M )
