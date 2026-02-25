local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function GetDisplay( f1_arg0 )
	return Engine.GetBinding( f1_arg0 )
end

function bindKey( f2_arg0 )
	Engine.BindKey( f2_arg0 )
end

function OptionsWindowRefresh( f3_arg0, f3_arg1 )
	if f3_arg1.source_input == "button_action" or f3_arg1.source_input == "key_bound" then
		f3_arg0:processEvent( {
			name = "refresh_disabled"
		} )
		f3_arg0:processEvent( {
			name = "content_refresh"
		} )
	end
end

function OptionsWindowTriggerRefresh( f4_arg0, f4_arg1 )
	f4_arg0:dispatchEventToRoot( {
		name = "options_window_refresh",
		source_input = f4_arg1.name,
		immediate = true
	} )
end

function SinglePlayerDisableFunction( f5_arg0, f5_arg1 )
	return not Engine.IsMultiplayer()
end

function ControlBindFactory( f6_arg0, f6_arg1, f6_arg2, f6_arg3 )
	local f6_local0 = {
		type = "UIGenericButton",
		id = "bind_" .. f6_arg0,
		disabledFunc = f6_arg3 or function ()
			return false
		end
		
	}
	local f6_local1 = {
		variant = GenericButtonSettings.Variants.Info,
		button_text = Engine.Localize( f6_arg0 )
	}
	local f6_local2
	if f6_arg1 then
		f6_local2 = Engine.Localize( f6_arg1 )
		if not f6_local2 then
		
		else
			f6_local1.desc_text = f6_local2
			f6_local1.content_width = 250
			f6_local1.button_display_func = function ( f8_arg0, f8_arg1 )
				return GetDisplay( f6_arg2 )
			end
			
			f6_local1.button_action_func = function ( f9_arg0, f9_arg1 )
				Engine.BindKey( f6_arg2 )
				OptionsWindowTriggerRefresh( f9_arg0, f9_arg1 )
			end
			
			f6_local0.properties = f6_local1
			f6_local0.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" ),
				key_bound = OptionsWindowTriggerRefresh
			}
			return f6_local0
		end
	end
	f6_local2 = ""
end

function OptionFactoryProfileData( f10_arg0, f10_arg1, f10_arg2, f10_arg3, f10_arg4, f10_arg5, f10_arg6 )
	local f10_local0 = Engine.GetProfileData( f10_arg0 )
	local f10_local1 = 1
	for f10_local5, f10_local6 in pairs( f10_arg4 ) do
		if f10_local6.value == f10_local0 then
			f10_local1 = f10_local5
			break
		end
	end
	f10_local2 = function ( f11_arg0, f11_arg1 )
		Engine.ExecNow( f10_arg1 )
		Engine.ExecNow( "profile_menuDvarsFinish" )
		OptionsWindowTriggerRefresh( f11_arg0, f11_arg1 )
	end
	
	f10_local3 = {
		type = "UIGenericButton",
		id = "option_" .. f10_arg0,
		disabledFunc = f10_arg5 or function ()
			return false
		end
		
	}
	f10_local4 = {
		variant = GenericButtonSettings.Variants.Select
	}
	if f10_arg6 then
		local f10_local7 = f10_arg2
	end
	f10_local4.button_text = f10_local7 or Engine.Localize( f10_arg2 )
	if f10_arg6 then
		local f10_local8 = f10_arg3
	end
	if f10_arg3 then
		f10_local5 = Engine.Localize( f10_arg3 )
		if not f10_local5 then
		
		else
			f10_local4.desc_text = f10_local5
			f10_local4.button_display_func = function ( f13_arg0, f13_arg1 )
				return Engine.Localize( f10_arg4[f10_local1].text )
			end
			
			f10_local4.button_left_func = function ( f14_arg0, f14_arg1 )
				f10_local1 = 1 + (#f10_arg4 + f10_local1 - 1 - 1) % #f10_arg4
				f10_local2( f14_arg0, f14_arg1 )
			end
			
			f10_local4.button_right_func = function ( f15_arg0, f15_arg1 )
				f10_local1 = 1 + (f10_local1 - 1 + 1) % #f10_arg4
				f10_local2( f15_arg0, f15_arg1 )
			end
			
			f10_local3.properties = f10_local4
			f10_local3.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" )
			}
			return f10_local3
		end
	end
	f10_local5 = f10_local8 or ""
end

function OptionsFeeder( f16_arg0 )
	local f16_local0 = {}
	Engine.ExecNow( "profile_menuDvarsSetup" )
	f16_local0[#f16_local0 + 1] = OptionFactoryProfileData( "autoWeaponSwitch", "profile_toggleAutoWeaponSwitch", "LUA_MENU_AUTO_WEAPON_SWITCH", "LUA_MENU_AUTO_WEAPON_SWITCH_DESC", {
		{
			text = "@LUA_MENU_DISABLED",
			value = false
		},
		{
			text = "@LUA_MENU_ENABLED",
			value = true
		}
	} )
	f16_local0[#f16_local0 + 1] = OptionFactoryProfileData( "autoMantle", "profile_toggleAutoMantle", "LUA_MENU_AUTO_MANTLE", "LUA_MENU_AUTO_MANTLE_DESC", {
		{
			text = "@LUA_MENU_DISABLED",
			value = false
		},
		{
			text = "@LUA_MENU_ENABLED",
			value = true
		}
	} )
	if Engine.IsMultiplayer() then
		f16_local0[#f16_local0 + 1] = OptionFactoryProfileData( "exoShieldHoldEnabled", "profile_toggleExoShieldHold", "LUA_MENU_EXO_SHIELD_DEPLOY", "LUA_MENU_EXO_SHIELD_DEPLOY_DESC", {
			{
				text = "@LUA_MENU_TOGGLE",
				value = false
			},
			{
				text = "@LUA_MENU_HOLD",
				value = true
			}
		} )
	end
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_FIRE_WEAPON", nil, "+attack" )
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_AIM_DOWN_THE_SIGHT", nil, "+toggleads_throw" )
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_HOLD_AIM_DOWN_SIGHT", nil, "+speed_throw" )
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_RELOAD_WEAPON", "@MENU_RELOAD_WEAPON_DESC", "+reload" )
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_SWITCH_WEAPON", nil, "weapnext" )
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@PLATFORM_MELEEZOOM", nil, "+melee_zoom" )
	f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_USE", nil, "+activate" )
	if not Engine.IsMultiplayer() then
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@WEAPON_VARIABLE_GRENADE_LETHAL", nil, "+frag" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@WEAPON_VARIABLE_GRENADE_TACTICAL", nil, "+smoke" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_EXO_ABILITY_1", nil, "+actionslot 1" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_EXO_ABILITY_2", nil, "+actionslot 2" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_EXO_ABILITY_3", nil, "+actionslot 3" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_UNDERBARREL", nil, "+actionslot 4" )
	else
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_FRAG_EQUIPMENT", nil, "+frag" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_THROW_SPECIAL_GRENADE", nil, "+smoke" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_WEAPON_ATTACHMENT", nil, "+actionslot 3" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_KILLSTREAK_REWARD_SLOT_GIMME", nil, "+actionslot 4" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_KILLSTREAK_REWARD_SLOT_1", nil, "+actionslot 5" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_KILLSTREAK_REWARD_SLOT_2", nil, "+actionslot 6" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_KILLSTREAK_REWARD_SLOT_3", nil, "+actionslot 7" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@MENU_KILLSTREAK_REWARD_SLOT_4", nil, "+actionslot 8" )
		f16_local0[#f16_local0 + 1] = ControlBindFactory( "@PLATFORM_UI_SHOW_SCORES", nil, "togglescores" )
	end
	return f16_local0
end

function OptionsMainCreate( f17_arg0, f17_arg1 )
	f17_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

function actions_controls_vlist()
	return {
		type = "UIVerticalList",
		properties = {
			exclusiveController = MBh.Property( "exclusiveController" )
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = GenericMenuDims.menu_top,
				bottom = GenericMenuDims.menu_bottom,
				left = GenericMenuDims.menu_left,
				right = GenericMenuDims.menu_right_wide
			}
		},
		handlers = {
			options_window_refresh = OptionsWindowRefresh,
			menu_create = LUI.PCOptions.InitScrollingList
		},
		childrenFeeder = OptionsFeeder
	}
end

function actions_controls()
	local f19_local0 = 0
	if not Engine.IsMultiplayer() and not Engine.InFrontend() then
		f19_local0 = 0.5
	end
	return {
		type = "UIElement",
		id = "actions_controls_id",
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
			menu_create = OptionsMainCreate
		},
		children = LUI.PCOptions.AddBkgChildren( "action_controls", {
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
						alpha = f19_local0,
						color = Colors.white
					}
				}
			},
			{
				type = "generic_menu_title",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_ACTIONS" )
				}
			},
			{
				type = "actions_controls_vlist",
				id = "actions_cotnrols_vlist_id"
			},
			LUI.MenuTemplate.GetMenuDescriptionType( nil, 7 ),
			{
				type = "button_helper_text_main",
				id = "button_helper_text_id"
			},
			{
				type = "UIBindButton",
				handlers = {
					button_secondary = MBh.LeaveMenu()
				}
			}
		} )
	}
end

LUI.MenuBuilder.registerDef( "actions_controls_vlist", actions_controls_vlist )
LUI.MenuBuilder.registerDef( "actions_controls", actions_controls )
LockTable( _M )
