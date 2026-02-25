local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.Options = InheritFrom( LUI.MenuTemplate )
function GetToggleTextForProfileData( f1_arg0, f1_arg1 )
	return Engine.GetProfileData( f1_arg0, f1_arg1 ) and Engine.Localize( "@LUA_MENU_ENABLED" ) or Engine.Localize( "@LUA_MENU_DISABLED" )
end

function ProfileMenuOption( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4 )
	Engine.SetDvarFloat( f2_arg4, math.min( f2_arg2, math.max( f2_arg1, Engine.GetDvarFloat( f2_arg4 ) + f2_arg3 ) ) )
	Engine.MenuDvarsFinish( f2_arg0 )
end

function GetSticksLayoutName( f3_arg0 )
	local f3_local0 = Engine.GetProfileData( "gpadSticksConfig", f3_arg0 )
	if f3_local0 == "thumbstick_default" then
		return Engine.Localize( "@MENU_DEFAULT" )
	elseif f3_local0 == "thumbstick_southpaw" then
		return Engine.Localize( "@MENU_SOUTHPAW" )
	elseif f3_local0 == "thumbstick_legacy" then
		return Engine.Localize( "@MENU_LEGACY" )
	else
		return Engine.Localize( "@MENU_LEGACY_SOUTHPAW" )
	end
end

function GetButtonsLayoutName( f4_arg0 )
	local f4_local0 = Engine.GetProfileData( "gpadButtonsConfig", f4_arg0 )
	if f4_local0 == "buttons_default" then
		return Engine.Localize( "@MENU_DEFAULT" )
	elseif f4_local0 == "buttons_tactical" then
		return Engine.Localize( "@MENU_TACTICAL" )
	elseif f4_local0 == "buttons_lefty" then
		return Engine.Localize( "@MENU_LEFTY" )
	elseif f4_local0 == "buttons_nomad" then
		return Engine.Localize( "@MENU_NOMAD" )
	elseif f4_local0 == "buttons_nomad_tactical" then
		return Engine.Localize( "@MENU_NOMAD_TACTICAL" )
	elseif f4_local0 == "buttons_default_alt" then
		return Engine.Localize( "@MENU_DEFAULT_ALT" )
	elseif f4_local0 == "buttons_tactical_alt" then
		return Engine.Localize( "@MENU_TACTICAL_ALT" )
	elseif f4_local0 == "buttons_lefty_alt" then
		return Engine.Localize( "@MENU_LEFTY_ALT" )
	elseif f4_local0 == "buttons_nomad_alt" then
		return Engine.Localize( "@MENU_NOMAD_ALT" )
	else
		return Engine.Localize( "@MENU_NOMAD_TACTICAL_ALT" )
	end
end

function LookInversionToggle( f5_arg0 )
	Engine.ToggleInvertedPitch( f5_arg0 )
end

function GetLookInversionText( f6_arg0 )
	return GetToggleTextForProfileData( "invertedPitch", f6_arg0 )
end

function FlightPitchInversionToggle( f7_arg0 )
	Engine.ToggleInvertedFlightPitch( f7_arg0 )
end

function GetFlightPitchInversionText( f8_arg0 )
	return GetToggleTextForProfileData( "invertedFlightPitch", f8_arg0 )
end

function VibrationToggle( f9_arg0 )
	Engine.ToggleRumble( f9_arg0 )
end

function GetVibrationText( f10_arg0 )
	return GetToggleTextForProfileData( "rumble", f10_arg0 )
end

function GetSensitivityText()
	local f11_local0 = Engine.GetDvarFloat( "profileMenuOption_sensitivity" )
	if f11_local0 == 1 then
		return Engine.Localize( "@MENU_LOW" ) .. " " .. f11_local0
	elseif f11_local0 == 3 then
		return Engine.Localize( "@MENU_MEDIUM" ) .. " " .. f11_local0
	elseif f11_local0 == 7 then
		return Engine.Localize( "@MENU_HIGH" ) .. " " .. f11_local0
	elseif f11_local0 == 13 then
		return Engine.Localize( "@MENU_VERY_HIGH" ) .. " " .. f11_local0
	elseif f11_local0 == 20 then
		return Engine.Localize( "@MENU_INSANE" ) .. " " .. f11_local0
	else
		return f11_local0 .. ""
	end
end

function SensitivityLess( f12_arg0 )
	ProfileMenuOption( f12_arg0, 1, 20, -1, "profileMenuOption_sensitivity" )
end

function SensitivityMore( f13_arg0 )
	ProfileMenuOption( f13_arg0, 1, 20, 1, "profileMenuOption_sensitivity" )
end

function AutoWeaponSwitchToggle( f14_arg0 )
	Engine.ToggleAutoWeaponSwitch( f14_arg0 )
end

function GetAutoWeaponSwitchText( f15_arg0 )
	return GetToggleTextForProfileData( "autoWeaponSwitch", f15_arg0 )
end

function AutoMantleToggle( f16_arg0 )
	Engine.ToggleAutoMantle( f16_arg0 )
end

function GetAutoMantleText( f17_arg0 )
	return GetToggleTextForProfileData( "autoMantle", f17_arg0 )
end

function AimAssistLockonToggle( f18_arg0 )
	Engine.ToggleAimAssistLockon( f18_arg0 )
end

function GetAimAssistLockonText( f19_arg0 )
	return GetToggleTextForProfileData( "aimAssistLockon", f19_arg0 )
end

function AimAssistSlowdownToggle( f20_arg0 )
	Engine.ToggleAimAssistSlowdown( f20_arg0 )
end

function GetAimAssistSlowdownText( f21_arg0 )
	return GetToggleTextForProfileData( "aimAssistSlowdown", f21_arg0 )
end

function ExoShieldHoldToggle( f22_arg0 )
	Engine.ToggleExoShieldHold( f22_arg0 )
end

function GetExoShieldHoldText( f23_arg0 )
	return Engine.GetProfileData( "exoShieldHoldEnabled", f23_arg0 ) and Engine.Localize( "@LUA_MENU_HOLD" ) or Engine.Localize( "@LUA_MENU_TOGGLE" )
end

function PaintballToggle( f24_arg0 )
	if Engine.GetDvarBool( "cg_paintballFx" ) then
		Engine.SetDvarBool( "cg_paintballFx", false )
	else
		Engine.SetDvarBool( "cg_paintballFx", true )
	end
end

function PaintballText( f25_arg0 )
	if Engine.GetDvarBool( "cg_paintballFx" ) then
		return Engine.Localize( "@LUA_MENU_ENABLED" )
	else
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	end
end

function RenderColorBlindToggle( f26_arg0 )
	if Engine.ToggleRenderColorBlind then
		Engine.ToggleRenderColorBlind( f26_arg0 )
	end
end

function GetRenderColorBlindText( f27_arg0 )
	if Engine.ToggleRenderColorBlind then
		return GetToggleTextForProfileData( "renderColorBlind", f27_arg0 )
	else
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	end
end

function SubtitlesToggle( f28_arg0 )
	Engine.SetSubtitlesEnabled( f28_arg0, not Engine.SubtitlesEnabled( f28_arg0 ) )
end

function GetSubtitlesText( f29_arg0 )
	return GetToggleTextForProfileData( "subtitles", f29_arg0 )
end

function AimAssistToggle( f30_arg0 )
	Engine.ToggleAutoAim( f30_arg0 )
end

function GetAimAssistText( f31_arg0 )
	return GetToggleTextForProfileData( "autoAim", f31_arg0 )
end

function SelectSaveDeviceAction( f32_arg0, f32_arg1 )
	if Engine.IsProfileSignedIn( f32_arg1.controller ) then
		Engine.ForceSelectSaveDevice( f32_arg1.controller )
	else
		Engine.Exec( "xsignin" )
	end
end

function ChooseLanguageAction( f33_arg0, f33_arg1 )
	LUI.FlowManager.RequestAddMenu( nil, "choose_language_popup", false, controller, false, {} )
end

function HelpAction( f34_arg0, f34_arg1 )
	Engine.Help()
end

function GetVolume()
	return (Engine.GetDvarFloat( "profileMenuOption_volume" ) - SliderBounds.Volume.Min) / (SliderBounds.Volume.Max - SliderBounds.Volume.Min)
end

function VolumeLess( f36_arg0 )
	ProfileMenuOption( f36_arg0, SliderBounds.Volume.Min, SliderBounds.Volume.Max, -SliderBounds.Volume.Step, "profileMenuOption_volume" )
end

function VolumeMore( f37_arg0 )
	ProfileMenuOption( f37_arg0, SliderBounds.Volume.Min, SliderBounds.Volume.Max, SliderBounds.Volume.Step, "profileMenuOption_volume" )
end

function GetBrightness()
	return 1 - (Engine.GetDvarFloat( "profileMenuOption_blacklevel" ) - SliderBounds.Brightness.Min) / (SliderBounds.Brightness.Max - SliderBounds.Brightness.Min)
end

function BrightnessLess( f39_arg0, f39_arg1 )
	ProfileMenuOption( f39_arg0, SliderBounds.Brightness.Min, SliderBounds.Brightness.Max, -SliderBounds.Brightness.Step, "profileMenuOption_blacklevel" )
	f39_arg1:dispatchEventToRoot( {
		name = "brightness_updated"
	} )
end

function BrightnessMore( f40_arg0, f40_arg1 )
	ProfileMenuOption( f40_arg0, SliderBounds.Brightness.Min, SliderBounds.Brightness.Max, SliderBounds.Brightness.Step, "profileMenuOption_blacklevel" )
	f40_arg1:dispatchEventToRoot( {
		name = "brightness_updated"
	} )
end

function ShowBrightnessGuide( f41_arg0 )
	f41_arg0:dispatchEventToRoot( {
		name = "brightness_over_children"
	} )
	f41_arg0:animateToState( "visible" )
end

function HideBrightnessGuide( f42_arg0 )
	f42_arg0:animateToState( "default" )
end

function UpdateBrightnessGuide( f43_arg0 )
	if Engine.IsXbox360() then
		return 
	end
	local f43_local0 = Engine.GetDvarFloat( "profileMenuOption_blacklevel" )
	local f43_local1 = nil
	if f43_arg0.id == BrightnessGuideConstants.not_visible.item_id then
		f43_local1 = BrightnessGuideConstants.not_visible.color_default
	elseif f43_arg0.id == BrightnessGuideConstants.barely_visible.item_id then
		f43_local1 = BrightnessGuideConstants.barely_visible.color_default
	elseif f43_arg0.id == BrightnessGuideConstants.easily_visible.item_id then
		f43_local1 = BrightnessGuideConstants.easily_visible.color_default
	end
	if f43_local1 ~= nil then
		local f43_local2 = (f43_local1 - f43_local0) / (1 - f43_local0)
		f43_arg0:registerAnimationState( "current", {
			red = f43_local2,
			green = f43_local2,
			blue = f43_local2
		} )
		f43_arg0:animateToState( "current", 0 )
	end
end

function brightness_guide()
	local f44_local0 = {
		type = "UIElement",
		id = "brightness_guide_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = 150,
				bottom = 510,
				left = 710,
				right = 1070,
				alpha = 0
			},
			visible = {
				alpha = 1
			}
		},
		properties = {
			band_height = 120
		}
	}
	local f44_local1 = {}
	local f44_local2 = MBh.DoMultiple
	local f44_local3 = {}
	local f44_local4 = MBh.AnimateToState( "visible", 0 )
	local f44_local5 = MBh.EmitEvent( {
		name = "brightness_over_children"
	} )
	f44_local1.brightness_over = f44_local2( f44_local4 )
	f44_local1.brightness_up = MBh.AnimateToState( "default", 0 )
	f44_local0.handlers = f44_local1
	f44_local0.children = {
		{
			type = "generic_border",
			properties = {
				thickness = 2,
				border_red = Colors.generic_menu_frame_color.r,
				border_green = Colors.generic_menu_frame_color.g,
				border_blue = Colors.generic_menu_frame_color.b
			}
		},
		{
			type = "UIVerticalList",
			id = "brightness_guide_list_id",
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
					id = BrightnessGuideConstants.not_visible.item_id,
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = false,
							left = 0,
							right = 0,
							top = 0,
							bottom = MBh.Property( "band_height" ),
							material = RegisterMaterial( "white" ),
							red = BrightnessGuideConstants.not_visible.color_default,
							green = BrightnessGuideConstants.not_visible.color_default,
							blue = BrightnessGuideConstants.not_visible.color_default
						}
					},
					children = {
						{
							type = "UIText",
							id = "text_not_visible",
							properties = {
								text = Engine.Localize( "@MENU_BRIGHTNESS_NOT_VISIBLE" )
							},
							states = {
								default = {
									leftAnchor = true,
									rightAnchor = true,
									topAnchor = false,
									bottomAnchor = false,
									left = 0,
									right = 0,
									top = -CoD.TextSettings.TitleFont.Height / 2,
									bottom = CoD.TextSettings.TitleFont.Height / 2,
									font = CoD.TextSettings.TitleFont.Font,
									red = 0,
									green = 0,
									blue = 0,
									alignment = LUI.Alignment.Center
								}
							}
						}
					},
					handlers = {
						brightness_over_children = UpdateBrightnessGuide,
						brightness_updated = UpdateBrightnessGuide
					}
				},
				{
					type = "UIImage",
					id = BrightnessGuideConstants.barely_visible.item_id,
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = false,
							left = 0,
							right = 0,
							top = 0,
							bottom = MBh.Property( "band_height" ),
							material = RegisterMaterial( "white" ),
							red = BrightnessGuideConstants.barely_visible.color_default,
							green = BrightnessGuideConstants.barely_visible.color_default,
							blue = BrightnessGuideConstants.barely_visible.color_default
						}
					},
					children = {
						{
							type = "UIText",
							id = "text_barely_visible",
							properties = {
								text = Engine.Localize( "@MENU_BRIGHTNESS_BARELY_VISIBLE" )
							},
							states = {
								default = {
									leftAnchor = true,
									rightAnchor = true,
									topAnchor = false,
									bottomAnchor = false,
									left = 0,
									right = 0,
									top = -CoD.TextSettings.TitleFont.Height / 2,
									bottom = CoD.TextSettings.TitleFont.Height / 2,
									font = CoD.TextSettings.TitleFont.Font,
									red = 0,
									green = 0,
									blue = 0,
									alignment = LUI.Alignment.Center
								}
							}
						}
					},
					handlers = {
						brightness_over_children = UpdateBrightnessGuide,
						brightness_updated = UpdateBrightnessGuide
					}
				},
				{
					type = "UIImage",
					id = BrightnessGuideConstants.easily_visible.item_id,
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = false,
							left = 0,
							right = 0,
							top = 0,
							bottom = MBh.Property( "band_height" ),
							material = RegisterMaterial( "white" ),
							red = BrightnessGuideConstants.easily_visible.color_default,
							green = BrightnessGuideConstants.easily_visible.color_default,
							blue = BrightnessGuideConstants.easily_visible.color_default
						}
					},
					children = {
						{
							type = "UIText",
							id = "text_barely_visible",
							properties = {
								text = Engine.Localize( "@MENU_BRIGHTNESS_EASILY_VISIBLE" )
							},
							states = {
								default = {
									leftAnchor = true,
									rightAnchor = true,
									topAnchor = false,
									bottomAnchor = false,
									left = 0,
									right = 0,
									top = -CoD.TextSettings.TitleFont.Height / 2,
									bottom = CoD.TextSettings.TitleFont.Height / 2,
									font = CoD.TextSettings.TitleFont.Font,
									red = 0,
									green = 0,
									blue = 0,
									alignment = LUI.Alignment.Center
								}
							}
						}
					},
					handlers = {
						brightness_over_children = UpdateBrightnessGuide,
						brightness_updated = UpdateBrightnessGuide
					}
				},
				{
					type = "UIElement",
					id = "spacing_element_id",
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = false,
							left = 0,
							right = 0,
							top = 0,
							bottom = 15
						}
					}
				},
				{
					type = "UIText",
					id = "background_guide_help",
					properties = {
						text = Engine.Localize( "@MENU_BRIGHTNESS_DESC2" )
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
							bottom = CoD.TextSettings.BodyFont.Height,
							font = CoD.TextSettings.BodyFont.Font,
							alignment = LUI.Alignment.Center,
							red = Colors.primary_text_color.r,
							green = Colors.primary_text_color.g,
							blue = Colors.primary_text_color.b
						}
					}
				}
			}
		}
	}
	return f44_local0
end

LUI.Options.WrapFuncWithController = function ( f45_arg0, f45_arg1 )
	if f45_arg1 ~= nil and type( f45_arg1 ) == "function" then
		return function ()
			return f45_arg1( f45_arg0.controller, f45_arg0 )
		end
		
	else
		return f45_arg1
	end
end

LUI.Options.AddButtonVariant = function ( f47_arg0, f47_arg1, f47_arg2, f47_arg3, f47_arg4, f47_arg5, f47_arg6, f47_arg7, f47_arg8, f47_arg9 )
	local f47_local0 = nil
	if type( f47_arg7 ) == "function" then
		f47_local0 = f47_arg7
	elseif type( f47_arg7 ) == "string" then
		f47_local0 = function ( f48_arg0, f48_arg1 )
			LUI.FlowManager.RequestAddMenu( f48_arg0, f47_arg7, true, f48_arg1.controller, false )
		end
		
	end
	local f47_local1 = {
		variant = f47_arg1,
		button_text = Engine.Localize( f47_arg2 ),
		desc_text = Engine.Localize( f47_arg3 ),
		button_display_func = f47_arg0:WrapFuncWithController( f47_arg4 ),
		button_left_func = f47_arg0:WrapFuncWithController( f47_arg5 ),
		button_right_func = f47_arg0:WrapFuncWithController( f47_arg6 ),
		button_action_func = f47_local0,
		button_over_func = f47_arg8,
		button_up_func = f47_arg9
	}
	if Engine.IsCurrentGen() and Engine.IsMultiplayer() then
		f47_local1.height = 32
	end
	local f47_local2 = LUI.MenuBuilder.BuildAddChild( f47_arg0.list, {
		type = "UIGenericButton",
		id = f47_arg0.type .. "_button_" .. f47_arg0.list.buttonCount,
		properties = f47_local1
	} )
	f47_arg0.list.buttonCount = f47_arg0.list.buttonCount + 1
	return f47_local2
end

function OnSafeArea( f49_arg0, f49_arg1 )
	LUI.FlowManager.RequestAddMenu( f49_arg0, "boot_screen_margins", false, f49_arg1.controller, true, {
		linkTo = "controls",
		continueExclusive = true
	} )
end

function ShowOptionsBackground()
	if Engine.IsMultiplayer() and Engine.InFrontend() then
		if Lobby.virtualLobbyStarted or Engine.GetDvarBool( "virtualLobbyActive" ) then
			PersistentBackground.Set( PersistentBackground.Variants.OptionsBackground )
			PersistentBackground.Show( PersistentBackground.Duration )
		elseif PersistentBackground.UseCoopBkg then
			PersistentBackground.PushStackedBackground( CoD.CoopBackground.Options )
		else
			PersistentBackground.ChangeBackground( CoD.Background.DefaultOptionsStatic, CoD.Background.DefaultOptions )
		end
	end
end

function HideOptionsBackground()
	if Engine.InFrontend() then
		if PersistentBackground.IsCurrent( PersistentBackground.Variants.OptionsBackground ) then
			PersistentBackground.Hide( PersistentBackground.Duration )
		elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.MPBackground ) then
			PersistentBackground.ChangeBackground( CoD.Background.DefaultStatic, CoD.Background.Default )
		elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
			PersistentBackground.PopStackedBackground()
		end
	end
end

LUI.Options.new = function ( f52_arg0, f52_arg1 )
	local f52_local0 = LUI.MenuTemplate.new( f52_arg0, {
		menu_title = "@LUA_MENU_OPTIONS_UPPER_CASE",
		menu_width = GenericMenuDims.menu_right_wide - GenericMenuDims.menu_left,
		menu_height = 548
	} )
	f52_local0:setClass( LUI.Options )
	f52_local0.controller = f52_arg1.exclusiveController
	Engine.MenuDvarsSetup( f52_arg1.exclusiveController )
	local f52_local1 = LUI.MenuBuilder.BuildAddChild( f52_local0, brightness_guide() )
	f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Info, "@PLATFORM_UI_THUMBSTICK_LAYOUT", "@PLATFORM_OPTIONS_STICK_LAYOUT_DESC", GetSticksLayoutName, nil, nil, "thumbstick" )
	f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Info, "@MENU_BUTTON_LAYOUT", "@PLATFORM_OPTIONS_BUTTON_LAYOUT_DESC", GetButtonsLayoutName, nil, nil, "buttons" )
	if not Engine.IsMultiplayer() and not Engine.InFrontend() and Engine.GetDvarString( "mapname" ) == "df_fly" then
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_FLIGHT_PITCH_INVERSION", "@LUA_MENU_FLIGHT_PITCH_INVERSION_DESC", GetFlightPitchInversionText, FlightPitchInversionToggle, FlightPitchInversionToggle )
	else
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@MENU_LOOK_INVERSION", "@PLATFORM_OPTIONS_LOOK_INVERSION_DESC", GetLookInversionText, LookInversionToggle, LookInversionToggle )
	end
	f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@MENU_CONTROLLER_VIBRATION", "@PLATFORM_OPTIONS_VIBRATION_DESC", GetVibrationText, VibrationToggle, VibrationToggle )
	f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@MENU_LOOK_SENSITIVITY", "@PLATFORM_OPTIONS_SENSITIVITY_DESC", GetSensitivityText, SensitivityLess, SensitivityMore )
	if not GameX.IsSplitscreen() then
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Info, "@LUA_MENU_SAFE_AREA", "@LUA_MENU_SAFE_AREA_DESC", function ()
			return ""
		end, nil, nil, OnSafeArea )
		f52_local0:AddButton( "@LUA_MENU_SOUND_OPTIONS", "sound_options", nil, nil, nil, {
			desc_text = Engine.Localize( "LUA_MENU_SOUND_OPTIONS_DESC" ),
			zombiesDisableFocusGraphic = true
		} )
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Slider, "@MENU_BRIGHTNESS", "@MENU_BRIGHTNESS_DESC1", GetBrightness, BrightnessLess, BrightnessMore, nil, function ()
			ShowBrightnessGuide( f52_local1 )
		end, function ()
			HideBrightnessGuide( f52_local1 )
		end )
	end
	f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_COLORBLIND_FILTER", "@LUA_MENU_COLOR_BLIND_DESC", GetRenderColorBlindText, RenderColorBlindToggle, RenderColorBlindToggle )
	if Engine.IsMultiplayer() and not Engine.IsZombiesMode() then
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_PAINTBALL", "@LUA_MENU_PAINTBALL_DESC", PaintballText, PaintballToggle, PaintballToggle )
	end
	f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_AUTO_WEAPON_SWITCH", "@LUA_MENU_AUTO_WEAPON_SWITCH_DESC", GetAutoWeaponSwitchText, AutoWeaponSwitchToggle, AutoWeaponSwitchToggle )
	if Engine.IsMultiplayer() then
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_AUTO_MANTLE", "@LUA_MENU_AUTO_MANTLE_DESC", GetAutoMantleText, AutoMantleToggle, AutoMantleToggle )
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_AIM_ASSIST_LOCKON", "@LUA_MENU_AIM_ASSIST_LOCKON_DESC", GetAimAssistLockonText, AimAssistLockonToggle, AimAssistLockonToggle )
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_AIM_ASSIST_SLOWDOWN", "@LUA_MENU_AIM_ASSIST_SLOWDOWN_DESC", GetAimAssistSlowdownText, AimAssistSlowdownToggle, AimAssistSlowdownToggle )
		if not Engine.IsZombiesMode() then
			f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_EXO_SHIELD_DEPLOY", "@LUA_MENU_EXO_SHIELD_DEPLOY_DESC", GetExoShieldHoldText, ExoShieldHoldToggle, ExoShieldHoldToggle )
		end
	else
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@MENU_AIM_ASSIST", "@PLATFORM_OPTIONS_AIM_ASSIST_DESC", GetAimAssistText, AimAssistToggle, AimAssistToggle )
		if Engine.ShouldShowSubtitlesOption() then
			f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@MENU_SUBTITLES", "@PLATFORM_OPTIONS_SUBTITLES_DESC", GetSubtitlesText, SubtitlesToggle, SubtitlesToggle )
		end
	end
	if not Engine.IsXB3() and not Engine.IsPS3() and not Engine.IsPS4() then
		f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Info, "@MENU_SELECT_SAVE_DEVICE", "@PLATFORM_OPTIONS_SAVE_DEVICE_DESC", function ()
			return ""
		end, nil, nil, SelectSaveDeviceAction )
	end
	f52_local0:AddButton( "@PLATFORM_SYSTEM_INFO", "SystemInfo", nil, nil, nil, {
		desc_text = Engine.Localize( "@PLATFORM_SYSTEM_INFO_DESC" ),
		zombiesDisableFocusGraphic = true
	} )
	if Engine.IsConsoleGame() and Engine.IsLanguageChoiceAllowed() then
		local f52_local2 = f52_local0:AddButtonVariant( GenericButtonSettings.Variants.Info, "@LUA_MENU_CHOOSE_LANGUAGE", "@LUA_MENU_CHOOSE_LANGUAGE_DESC", function ()
			return ""
		end, nil, nil, ChooseLanguageAction )
		f52_local2.disabledFunc = function ()
			local f58_local0
			if Engine.InFrontend() then
				f58_local0 = Engine.IsMultiplayer()
			else
				f58_local0 = true
			end
			return f58_local0
		end
		
		LUI.UIButton.RefreshDisabled( f52_local2 )
	end
	if Engine.IsXB3() then
		f52_local0:AddHelpButton()
	end
	f52_local0:AddBottomDescription( f52_local0:InitScrolling() )
	if Engine.InFrontend() and not Engine.IsMultiplayer() then
		PersistentBackground.ProcessEvent( {
			name = "update_sp_persistent_background",
			newImage = RegisterMaterial( CoD.Background.SPOptionsStatic ),
			newVideo = CoD.Background.SPOptions
		} )
	end
	if GameX.IsSplitscreen() then
		GameX.SetOptionState( true )
	end
	f52_local0:AddBackButton( function ( f59_arg0, f59_arg1 )
		Engine.ExecNow( "profile_menuDvarsFinish", f59_arg1.controller )
		Engine.Exec( "updategamerprofile" )
		HideOptionsBackground()
		LUI.FlowManager.RequestLeaveMenu( f59_arg0 )
	end )
	ShowOptionsBackground()
	return f52_local0
end

function OnOptionsPop()
	if GameX.IsSplitscreen() then
		GameX.SetOptionState( false )
	end
end

LUI.MenuBuilder.registerDef( "brightness_guide", brightness_guide )
LUI.MenuBuilder.registerType( "controls", LUI.Options.new )
LUI.FlowManager.RegisterStackPopBehaviour( "controls", OnOptionsPop )
if Engine.InFrontend() and Engine.IsMultiplayer() then
	VLobby.InitMenuMode( "controls", VirtualLobbyModes.LUI_MODE_OBSCURED )
end
LockTable( _M )
