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

function ControlBindFactory( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = {
		type = "UIGenericButton",
		id = "bind_" .. f5_arg2,
		disabledFunc = shouldBeDisabledFunc or function ()
			return false
		end
		
	}
	local f5_local1 = {
		variant = GenericButtonSettings.Variants.Info,
		button_text = Engine.Localize( f5_arg0 )
	}
	local f5_local2
	if f5_arg1 then
		f5_local2 = Engine.Localize( f5_arg1 )
		if not f5_local2 then
		
		else
			f5_local1.desc_text = f5_local2
			f5_local1.content_width = 250
			f5_local1.button_display_func = function ( f7_arg0, f7_arg1 )
				return GetDisplay( f5_arg2 )
			end
			
			f5_local1.button_action_func = function ( f8_arg0, f8_arg1 )
				Engine.BindKey( f5_arg2 )
				OptionsWindowTriggerRefresh( f8_arg0, f8_arg1 )
			end
			
			f5_local0.properties = f5_local1
			f5_local0.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" ),
				key_bound = OptionsWindowTriggerRefresh
			}
			return f5_local0
		end
	end
	f5_local2 = ""
end

function OptionsFeeder( f9_arg0 )
	local f9_local0 = {}
	Engine.ExecNow( "profile_menuDvarsSetup" )
	f9_local0[#f9_local0 + 1] = LUI.ActionsControls.OptionFactoryProfileData( "doubleTapDodgeEnabled", "profile_toggleDoubleTapDodge", "PLATFORM_UI_DOUBLE_TAP_DODGE", "PLATFORM_UI_DOUBLE_TAP_DODGE_DESC", {
		{
			text = "@LUA_MENU_DISABLED",
			value = false
		},
		{
			text = "@LUA_MENU_ENABLED",
			value = true
		}
	} )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_FORWARD", "@MENU_FORWARD_DESC", "+forward" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_MOVE_BACK", "@MENU_MOVE_BACK_DESC", "+back" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_MOVE_LEFT", "@MENU_MOVE_LEFT_DESC", "+moveleft" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_MOVE_RIGHT", "@MENU_MOVE_RIGHT_DESC", "+moveright" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_STANDJUMP", nil, "+gostand" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_CROUCH", nil, "+togglecrouch" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_PRONE", nil, "toggleprone" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_SPRINT_HOLD_BREATH", nil, "+breath_sprint" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_HOLD_DOWN_CROUCH", nil, "+movedown" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_HOLD_DOWN_PRONE", nil, "+prone" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_CHANGE_STANCE", nil, "+stance" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_SPRINT", nil, "+sprint" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_HOLD_BREATH", nil, "+holdbreath" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_TURN_LEFT", nil, "+left" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_TURN_RIGHT", nil, "+right" )
	f9_local0[#f9_local0 + 1] = ControlBindFactory( "@MENU_STRAFE", nil, "+strafe" )
	return f9_local0
end

function OptionsMainCreate( f10_arg0, f10_arg1 )
	f10_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

function movement_vlist()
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

function movement_controls()
	local f12_local0 = 0
	if not Engine.IsMultiplayer() and not Engine.InFrontend() then
		f12_local0 = 0.5
	end
	return {
		type = "UIElement",
		id = "movement_controls_id",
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
		children = LUI.PCOptions.AddBkgChildren( "movement_controls", {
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
						alpha = f12_local0,
						color = Colors.white
					}
				}
			},
			{
				type = "generic_menu_title",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_MOVEMENT" )
				}
			},
			{
				type = "movement_vlist",
				id = "movement_vlist_id"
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

LUI.MenuBuilder.registerDef( "movement_vlist", movement_vlist )
LUI.MenuBuilder.registerDef( "movement_controls", movement_controls )
LockTable( _M )
