local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
ControllerFont = CoD.TextSettings.TitleFontSmall
debugPlaystation = false
function GetSticksConfig()
	return Engine.GetProfileData( "gpadSticksConfig" )
end

function SetSticksConfig( f2_arg0, f2_arg1 )
	Engine.ExecNow( "profile_setSticksConfig " .. f2_arg0.properties.layout_name, f2_arg1.controller )
end

function GetButtonsConfig()
	return Engine.GetProfileData( "gpadButtonsConfig" )
end

function SetButtonsConfig( f4_arg0, f4_arg1 )
	Engine.ExecNow( "profile_setButtonsConfig " .. f4_arg0.properties.layout_name, f4_arg1.controller )
end

function isSplitScreenPS3()
	if Engine.IsMultiplayer() and not Engine.InFrontend() and GameX.IsSplitscreen() and Engine.IsPS3() then
		return true
	else
		return false
	end
end

stickBoxW = 190
stickBoxH = 140
stickBoxWSplitScreen = 250
stickBoxSplitBuffer = 20
function stick_box_line( f6_arg0, f6_arg1 )
	local f6_local0, f6_local1 = nil
	if isSplitScreenPS3() then
		f6_local0 = ControllerFont.Font
		f6_local1 = ControllerFont.Height
	else
		f6_local0 = ControllerFont.Font
		f6_local1 = ControllerFont.Height
	end
	return {
		type = "UIElement",
		id = "stick_text_box_line" .. f6_arg1,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = 32
			}
		},
		children = {
			{
				type = "UIImage",
				id = "arrow",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = 0,
						bottom = 32,
						left = 0,
						right = 32,
						material = RegisterMaterial( f6_arg0 )
					}
				}
			},
			{
				type = "UIText",
				id = "text",
				properties = {
					text = Engine.Localize( f6_arg1 )
				},
				states = {
					default = {
						font = f6_local0,
						alignment = LUI.Alignment.Left,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = 37,
						right = 0,
						top = 4,
						bottom = 4 + f6_local1
					}
				}
			}
		}
	}
end

function stick_box_content( f7_arg0, f7_arg1 )
	local f7_local0 = {
		type = "UIVerticalList",
		id = "vlist_" .. f7_arg0,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 5,
				right = 5,
				top = 5,
				bottom = 5,
				alpha = 0,
				spacing = 0
			},
			visible = {
				alpha = 1
			}
		},
		handlers = {
			hide_texts = MBh.AnimateToState( "default", 0 )
		},
		children = {},
		handlers = MBh.AnimateToState( "visible", 0 )
	}
	local f7_local1 = {
		"cont_arrow_up",
		"cont_arrow_down",
		"cont_arrow_rt",
		"cont_arrow_lt"
	}
	for f7_local5, f7_local6 in ipairs( f7_arg1 ) do
		f7_local0.children[#f7_local0.children + 1] = stick_box_line( f7_local1[f7_local5], f7_local6 )
	end
	return f7_local0
end

function stick_box( f8_arg0, f8_arg1 )
	local f8_local0 = {
		type = "UIElement",
		id = f8_arg0,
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
				id = "sticks_texts_bg",
				states = {
					default = {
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
						alpha = 0.5
					}
				}
			}
		}
	}
	for f8_local4, f8_local5 in ipairs( f8_arg1 ) do
		f8_local0.children[#f8_local0.children + 1] = stick_box_content( f8_local5.name, f8_local5.controls )
	end
	return f8_local0
end

function left_stick_box( f9_arg0, f9_arg1 )
	local f9_local0 = stick_box( "left_stick_box", f9_arg0 )
	f9_local0.states.default = {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false
	}
	if Engine.IsVita( f9_arg1 ) then
		f9_local0.states.default.top = 40
		f9_local0.states.default.left = -190
	elseif debugPlaystation then
		f9_local0.states.default.top = 30
		f9_local0.states.default.left = -175
	elseif Engine.IsPS4() then
		f9_local0.states.default.top = 30
		f9_local0.states.default.left = -175
	elseif Engine.IsPS3() then
		f9_local0.states.default.top = 30
		f9_local0.states.default.left = -175
	elseif Engine.IsWiiU() then
		f9_local0.states.default.top = -150
		f9_local0.states.default.left = -15
	elseif Engine.IsXB3() then
		f9_local0.states.default.top = 15
		f9_local0.states.default.left = -195
	else
		f9_local0.states.default.top = -70
		f9_local0.states.default.left = -195
	end
	if isSplitScreenPS3() then
		f9_local0.states.default.top = 30
		f9_local0.states.default.left = -175 + stickBoxSplitBuffer
		f9_local0.states.default.bottom = f9_local0.states.default.top + stickBoxH
		f9_local0.states.default.right = f9_local0.states.default.left + stickBoxWSplitScreen
	else
		f9_local0.states.default.bottom = f9_local0.states.default.top + stickBoxH
		f9_local0.states.default.right = f9_local0.states.default.left + stickBoxW
	end
	return f9_local0
end

function right_stick_box( f10_arg0, f10_arg1 )
	local f10_local0 = stick_box( "right_stick_box", f10_arg0 )
	f10_local0.states.default = {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true
	}
	if Engine.IsVita( f10_arg1 ) then
		f10_local0.states.default.top = -96
		f10_local0.states.default.left = 0
	elseif debugPlaystation then
		f10_local0.states.default.top = -150
		f10_local0.states.default.left = -15
	elseif Engine.IsPS4() then
		f10_local0.states.default.top = -150
		f10_local0.states.default.left = -15
	elseif Engine.IsPS3() then
		f10_local0.states.default.top = -150
		f10_local0.states.default.left = -15
	elseif Engine.IsWiiU() then
		f10_local0.states.default.top = -150
		f10_local0.states.default.left = -15
	elseif Engine.IsXB3() then
		f10_local0.states.default.top = -95
		f10_local0.states.default.left = 5
	else
		f10_local0.states.default.top = -70
		f10_local0.states.default.left = 5
	end
	if isSplitScreenPS3() then
		f10_local0.states.default.bottom = f10_local0.states.default.top + stickBoxH
		f10_local0.states.default.right = f10_local0.states.default.left + stickBoxWSplitScreen
	else
		f10_local0.states.default.bottom = f10_local0.states.default.top + stickBoxH
		f10_local0.states.default.right = f10_local0.states.default.left + stickBoxW
	end
	return f10_local0
end

function sticks_texts_overlay()
	local f11_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "thumbstick" )
	local f11_local1 = {
		type = "UIElement",
		id = "sticks_texts_overlay",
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
		children = {}
	}
	local f11_local2 = "@MENU_LOOK_UP"
	local f11_local3 = "@MENU_LOOK_DOWN"
	if not f11_local0.exclusiveController then
		DebugPrint( "WARNING: OptionsLayout opened without exclusiveController, this should only happen on LUI Reload" )
		f11_local0.exclusiveController = 0
	end
	if Engine.IsPitchInverted and Engine.IsPitchInverted( f11_local0.exclusiveController ) then
		local f11_local4 = f11_local2
		f11_local2 = f11_local3
		f11_local3 = f11_local4
	end
	f11_local1.children[#f11_local1.children + 1] = left_stick_box( {
		{
			name = "thumbstick_default",
			controls = {
				"@MENU_MOVE_FORWARD",
				"@MENU_MOVE_BACK",
				"@LUA_MENU_STRAFE_RIGHT",
				"@LUA_MENU_STRAFE_LEFT"
			}
		},
		{
			name = "thumbstick_southpaw",
			controls = {
				f11_local2,
				f11_local3,
				"@LUA_MENU_ROTATE_RIGHT",
				"@LUA_MENU_ROTATE_LEFT"
			}
		},
		{
			name = "thumbstick_legacy",
			controls = {
				"@MENU_MOVE_FORWARD",
				"@MENU_MOVE_BACK",
				"@LUA_MENU_ROTATE_RIGHT",
				"@LUA_MENU_ROTATE_LEFT"
			}
		},
		{
			name = "thumbstick_legacysouthpaw",
			controls = {
				f11_local2,
				f11_local3,
				"@LUA_MENU_STRAFE_RIGHT",
				"@LUA_MENU_STRAFE_LEFT"
			}
		}
	}, f11_local0.exclusiveController )
	f11_local1.children[#f11_local1.children + 1] = right_stick_box( {
		{
			name = "thumbstick_default",
			controls = {
				f11_local2,
				f11_local3,
				"@LUA_MENU_ROTATE_RIGHT",
				"@LUA_MENU_ROTATE_LEFT"
			}
		},
		{
			name = "thumbstick_southpaw",
			controls = {
				"@MENU_MOVE_FORWARD",
				"@MENU_MOVE_BACK",
				"@LUA_MENU_STRAFE_RIGHT",
				"@LUA_MENU_STRAFE_LEFT"
			}
		},
		{
			name = "thumbstick_legacy",
			controls = {
				f11_local2,
				f11_local3,
				"@LUA_MENU_STRAFE_RIGHT",
				"@LUA_MENU_STRAFE_LEFT"
			}
		},
		{
			name = "thumbstick_legacysouthpaw",
			controls = {
				"@MENU_MOVE_FORWARD",
				"@MENU_MOVE_BACK",
				"@LUA_MENU_ROTATE_RIGHT",
				"@LUA_MENU_ROTATE_LEFT"
			}
		}
	}, f11_local0.exclusiveController )
	return f11_local1
end

function sticks_overlay( f12_arg0 )
	local f12_local0 = nil
	if Engine.IsVita( f12_arg0 ) then
		f12_local0 = RegisterMaterial( "cont_lines_stick_vita" )
	elseif Engine.IsPS4() then
		f12_local0 = RegisterMaterial( "cont_ps4_lines_stick" )
	elseif Engine.IsXB3() then
		f12_local0 = RegisterMaterial( "cont_xb3_lines_stick" )
	else
		f12_local0 = RegisterMaterial( "cont_lines_stick" )
	end
	local f12_local1 = {
		type = "UIImage",
		id = "controller_lines",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				material = f12_local0
			}
		}
	}
	local f12_local2 = {}
	f12_local1.children = sticks_texts_overlay()
	if Engine.IsVita( f12_arg0 ) then
		f12_local1.states.default.top = 240
		f12_local1.states.default.left = 24
	elseif debugPlaystation then
		f12_local1.states.default.top = 280
		f12_local1.states.default.left = 25
	elseif Engine.IsPS4() then
		f12_local1.states.default.top = 280
		f12_local1.states.default.left = 25
	elseif Engine.IsPS3() then
		f12_local1.states.default.top = 280
		f12_local1.states.default.left = 25
	elseif Engine.IsWiiU() then
		f12_local1.states.default.top = 280
		f12_local1.states.default.left = 25
	elseif Engine.IsXB3() then
		f12_local1.states.default.top = 255
		f12_local1.states.default.left = 0
	else
		f12_local1.states.default.top = 220
		f12_local1.states.default.left = 5
	end
	if Engine.IsVita( f12_arg0 ) then
		f12_local1.states.default.bottom = f12_local1.states.default.top + 140
		f12_local1.states.default.right = f12_local1.states.default.left + 558
	else
		f12_local1.states.default.bottom = f12_local1.states.default.top + 188
		f12_local1.states.default.right = f12_local1.states.default.left + 512
	end
	return f12_local1
end

function button_text_overlay( f13_arg0, f13_arg1, f13_arg2 )
	local f13_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "buttons" )
	if Engine.IsVita( f13_local0.exclusiveController ) then
		f13_arg2 = f13_arg2.vita
	elseif debugPlaystation then
		f13_arg2 = f13_arg2.ps3
	elseif Engine.IsPS3() then
		f13_arg2 = f13_arg2.ps3
	elseif Engine.IsPS4() then
		f13_arg2 = f13_arg2.ps4
	elseif Engine.IsXB3() then
		f13_arg2 = f13_arg2.xb3
	elseif Engine.IsWiiU() then
		f13_arg2 = f13_arg2.wiiu
	else
		f13_arg2 = f13_arg2.xbox
	end
	local f13_local1 = nil
	if isSplitScreenPS3() then
		f13_local1 = ControllerFont.Font
	else
		f13_local1 = ControllerFont.Font
	end
	local f13_local2 = {
		type = "UIText",
		id = f13_arg0,
		properties = {
			text = ""
		},
		states = {
			default = {
				font = f13_local1,
				alignment = f13_arg2.alignment,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = f13_arg2.left,
				right = f13_arg2.right,
				top = f13_arg2.top,
				bottom = f13_arg2.bottom,
				red = 1,
				green = 1,
				blue = 1
			}
		},
		handlers = {}
	}
	for f13_local6, f13_local7 in ipairs( f13_arg1 ) do
		f13_local2.handlers["show_" .. f13_local7.name] = function ( f14_arg0, f14_arg1 )
			f14_arg0:setText( Engine.Localize( f13_local7.text ) )
		end
		
	end
	return f13_local2
end

function buttons_texts_overlay()
	local f15_local0 = not Engine.IsMultiplayer()
	local f15_local1
	if f15_local0 then
		f15_local1 = "@WEAPON_VARIABLE_GRENADE_LETHAL"
		if not f15_local1 then
		
		else
			local f15_local2
			if f15_local0 then
				f15_local2 = "@WEAPON_VARIABLE_GRENADE_TACTICAL"
				if not f15_local2 then
				
				else
					local f15_local3
					if f15_local0 then
						f15_local3 = "@MENU_THROW_SPECIAL_GRENADE"
						if not f15_local3 then
						
						else
							local f15_local4
							if f15_local0 then
								f15_local4 = "@LUA_MENU_NOT_USED"
								if not f15_local4 then
								
								else
									local f15_local5 = "@MENU_OBJECTIVES_MENU"
									local f15_local6 = {
										type = "UIElement",
										id = "buttons_texts_overlay",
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
										children = {}
									}
									local f15_local7 = {
										{
											name = "buttons_default",
											text = "@MENU_SPRINT_HOLD_BREATH"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_SPRINT_HOLD_BREATH"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_MELEE_HOLD_BREATH"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_SPRINT_CHANGE_ZOOM"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_SPRINT_CHANGE_ZOOM"
										}
									}
									local f15_local8 = {
										{
											name = "buttons_default",
											text = f15_local2
										},
										{
											name = "buttons_tactical",
											text = f15_local2
										},
										{
											name = "buttons_lefty",
											text = f15_local1
										},
										{
											name = "buttons_nomad",
											text = f15_local2
										},
										{
											name = "buttons_nomad_tactical",
											text = f15_local2
										}
									}
									local f15_local9 = {
										{
											name = "buttons_default",
											text = "@MENU_AIM_DOWN_SIGHT"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_AIM_DOWN_SIGHT"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_FIRE_WEAPON"
										},
										{
											name = "buttons_nomad",
											text = f15_local1
										},
										{
											name = "buttons_nomad_tactical",
											text = f15_local1
										}
									}
									local f15_local10 = {
										{
											name = "buttons_default",
											text = "@MENU_MELEE_CHANGE_ZOOM"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_CROUCH_PRONE"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_SPRINT_CHANGE_ZOOM"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_MELEE_HOLD_BREATH"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_CROUCH_PRONE"
										}
									}
									local f15_local11 = {
										{
											name = "buttons_default",
											text = f15_local1
										},
										{
											name = "buttons_tactical",
											text = f15_local1
										},
										{
											name = "buttons_lefty",
											text = f15_local2
										},
										{
											name = "buttons_nomad",
											text = "@MENU_TOGGLE_AIM_DOWN_SIGHT"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_TOGGLE_AIM_DOWN_SIGHT"
										}
									}
									local f15_local12 = {
										{
											name = "buttons_default",
											text = "@MENU_FIRE_WEAPON"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_FIRE_WEAPON"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_AIM_DOWN_SIGHT"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_FIRE_WEAPON"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_FIRE_WEAPON"
										}
									}
									local f15_local13 = {
										{
											name = "buttons_default",
											text = "@MENU_SWITCH_WEAPON"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_SWITCH_WEAPON"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_SWITCH_WEAPON"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_SWITCH_WEAPON"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_SWITCH_WEAPON"
										}
									}
									local f15_local14 = {
										{
											name = "buttons_default",
											text = "@MENU_CROUCH_PRONE"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_MELEE_CHANGE_ZOOM"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_CROUCH_PRONE"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_CROUCH_PRONE"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_MELEE_HOLD_BREATH"
										}
									}
									local f15_local15 = {
										{
											name = "buttons_default",
											text = "@MENU_USE_RELOAD"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_USE_RELOAD"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_USE_RELOAD"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_USE_RELOAD"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_USE_RELOAD"
										}
									}
									local f15_local16 = {
										{
											name = "buttons_default",
											text = "@MENU_JUMP"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_JUMP"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_JUMP"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_JUMP"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_JUMP"
										}
									}
									local f15_local17 = {
										{
											name = "buttons_default",
											text = f15_local3
										},
										{
											name = "buttons_tactical",
											text = f15_local3
										},
										{
											name = "buttons_lefty",
											text = f15_local3
										},
										{
											name = "buttons_nomad",
											text = f15_local3
										},
										{
											name = "buttons_nomad_tactical",
											text = f15_local3
										}
									}
									local f15_local18 = {
										{
											name = "buttons_default",
											text = "@MENU_UNDERBARREL"
										},
										{
											name = "buttons_tactical",
											text = "@MENU_UNDERBARREL"
										},
										{
											name = "buttons_lefty",
											text = "@MENU_UNDERBARREL"
										},
										{
											name = "buttons_nomad",
											text = "@MENU_UNDERBARREL"
										},
										{
											name = "buttons_nomad_tactical",
											text = "@MENU_UNDERBARREL"
										}
									}
									local f15_local19 = {
										{
											name = "buttons_default",
											text = f15_local4
										},
										{
											name = "buttons_tactical",
											text = f15_local4
										},
										{
											name = "buttons_lefty",
											text = f15_local4
										},
										{
											name = "buttons_nomad",
											text = f15_local4
										},
										{
											name = "buttons_nomad_tactical",
											text = f15_local4
										}
									}
									local f15_local20 = {
										{
											name = "buttons_default",
											text = f15_local5
										},
										{
											name = "buttons_tactical",
											text = f15_local5
										},
										{
											name = "buttons_lefty",
											text = f15_local5
										},
										{
											name = "buttons_nomad",
											text = f15_local5
										},
										{
											name = "buttons_nomad_tactical",
											text = f15_local5
										}
									}
									for f15_local32, f15_local31 in ipairs( {
										f15_local7,
										f15_local8,
										f15_local9,
										f15_local10,
										f15_local11,
										f15_local12,
										f15_local13,
										f15_local14,
										f15_local15,
										f15_local16,
										f15_local17,
										f15_local18,
										f15_local19,
										f15_local20
									} ) do
										local f15_local24 = f15_local31
										if f15_local31 == f15_local9 then
											f15_local24 = f15_local8
										elseif f15_local31 == f15_local12 then
											f15_local24 = f15_local11
										elseif f15_local31 == f15_local8 then
											f15_local24 = f15_local9
										elseif f15_local31 == f15_local11 then
											f15_local24 = f15_local12
										end
										local f15_local25 = {}
										for f15_local29, f15_local30 in ipairs( f15_local24 ) do
											table.insert( f15_local25, {
												name = f15_local30.name .. "_alt",
												text = f15_local30.text
											} )
										end
										f15_local31 = LUI.ConcatenateToTable( f15_local31, f15_local25 )
									end
									if Engine.IsPS3() or debugPlaystation then
										f15_local21 = f15_local12
										f15_local12 = f15_local11
										f15_local11 = f15_local21
										f15_local22 = f15_local9
										f15_local9 = f15_local8
										f15_local8 = f15_local22
									end
									if IsCurrentSticksLayoutSouthpaw() or IsCurrentSticksLayoutLegacySouthpaw() then
										f15_local21 = f15_local10
										f15_local10 = f15_local7
										f15_local7 = f15_local21
									end
									if isSplitScreenPS3() then
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "LS", f15_local7, {
											ps3 = {
												left = -100,
												right = 200,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "LB", f15_local8, {
											ps3 = {
												left = -207,
												right = 93,
												top = 120 - 2 * ControllerFont.Height,
												bottom = 120 - ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "LT", f15_local9, {
											ps3 = {
												left = -158,
												right = 142,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "RS", f15_local10, {
											ps3 = {
												left = 381,
												right = 681,
												top = 476,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "RT", f15_local12, {
											ps3 = {
												left = 437,
												right = 737,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "RB", f15_local11, {
											ps3 = {
												left = 484,
												right = 784,
												top = 120 - 2 * ControllerFont.Height,
												bottom = 120 - ControllerFont.Height,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "Y", f15_local13, {
											ps3 = {
												left = 572,
												right = 827,
												top = 285 - ControllerFont.Height / 2,
												bottom = 285 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "B", f15_local14, {
											ps3 = {
												left = 572,
												right = 872,
												top = 325 - ControllerFont.Height / 2,
												bottom = 325 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "X", f15_local15, {
											ps3 = {
												left = 572,
												right = 782,
												top = 369 - ControllerFont.Height / 2,
												bottom = 369 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "A", f15_local16, {
											ps3 = {
												left = 572,
												right = 782,
												top = 405 - ControllerFont.Height / 2,
												bottom = 405 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "DPAD", f15_local17, {
											ps3 = {
												left = -278,
												right = 22,
												top = 340,
												bottom = 340 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "back", f15_local19, {
											ps3 = {
												left = 90,
												right = 390,
												top = 78 - ControllerFont.Height,
												bottom = 78,
												alignment = LUI.Alignment.Center
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "start", f15_local20, {
											ps3 = {
												left = 182,
												right = 497,
												top = 112 - ControllerFont.Height,
												bottom = 112,
												alignment = LUI.Alignment.Center
											}
										} )
									else
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "LS", f15_local7, {
											xbox = {
												left = -200,
												right = -5,
												top = 294,
												bottom = 294 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											xb3 = {
												left = -200,
												right = -5,
												top = 300,
												bottom = 300 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps3 = {
												left = -100,
												right = 200,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps4 = {
												left = -100,
												right = 200,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											vita = {
												left = -250,
												right = 0,
												top = 436,
												bottom = 436 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											wiiu = {
												left = -100,
												right = 200,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "LB", f15_local8, {
											xbox = {
												left = -23,
												right = 87,
												top = 105 - 2 * ControllerFont.Height,
												bottom = 105 - ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											xb3 = {
												left = -10,
												right = 100,
												top = 105 - 2 * ControllerFont.Height,
												bottom = 105 - ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps3 = {
												left = -17,
												right = 93,
												top = 86 - 2 * ControllerFont.Height,
												bottom = 86 - ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps4 = {
												left = -17,
												right = 93,
												top = 86 - 2 * ControllerFont.Height,
												bottom = 86 - ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											vita = {
												left = -250,
												right = 0,
												top = 338,
												bottom = 338 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											wiiu = {
												left = -17,
												right = 93,
												top = 86 - 2 * ControllerFont.Height,
												bottom = 86 - ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "LT", f15_local9, {
											xbox = {
												left = -155,
												right = 145,
												top = 43 - ControllerFont.Height,
												bottom = 43,
												alignment = LUI.Alignment.Right
											},
											xb3 = {
												left = -167,
												right = 133,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Right
											},
											ps3 = {
												left = -158,
												right = 142,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Right
											},
											ps4 = {
												left = -158,
												right = 142,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Right
											},
											vita = {
												left = -259,
												right = 41,
												top = 90 - ControllerFont.Height,
												bottom = 90,
												alignment = LUI.Alignment.Right
											},
											wiiu = {
												left = -158,
												right = 142,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "RS", f15_local10, {
											xbox = {
												left = 223,
												right = 523,
												top = 467,
												bottom = 467 + ControllerFont.Height,
												alignment = LUI.Alignment.Center
											},
											xb3 = {
												left = 223,
												right = 523,
												top = 472,
												bottom = 472 + ControllerFont.Height,
												alignment = LUI.Alignment.Center
											},
											ps3 = {
												left = 381,
												right = 681,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 381,
												right = 681,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 230,
												right = 400,
												top = 438,
												bottom = 438 + ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 381,
												right = 681,
												top = 473,
												bottom = 473 + ControllerFont.Height,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "RT", f15_local12, {
											xbox = {
												left = 437,
												right = 737,
												top = 43 - ControllerFont.Height,
												bottom = 43,
												alignment = LUI.Alignment.Left
											},
											xb3 = {
												left = 456,
												right = 756,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Left
											},
											ps3 = {
												left = 437,
												right = 737,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 437,
												right = 737,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 536,
												right = 836,
												top = 90 - ControllerFont.Height,
												bottom = 90,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 437,
												right = 737,
												top = 40 - ControllerFont.Height,
												bottom = 40,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "RB", f15_local11, {
											xbox = {
												left = 495,
												right = 605,
												top = 105 - 2 * ControllerFont.Height,
												bottom = 105 - ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											xb3 = {
												left = 489,
												right = 599,
												top = 105 - 2 * ControllerFont.Height,
												bottom = 105 - ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											ps3 = {
												left = 484,
												right = 594,
												top = 86 - 2 * ControllerFont.Height,
												bottom = 86 - ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 484,
												right = 594,
												top = 86 - 2 * ControllerFont.Height,
												bottom = 86 - ControllerFont.Height,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 572,
												right = 782,
												top = 354 - ControllerFont.Height / 2,
												bottom = 354 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 484,
												right = 594,
												top = 86 - 2 * ControllerFont.Height,
												bottom = 86 - ControllerFont.Height,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "Y", f15_local13, {
											xbox = {
												left = 578,
												right = 733,
												top = 260 - ControllerFont.Height / 2,
												bottom = 260 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											xb3 = {
												left = 578,
												right = 733,
												top = 270 - ControllerFont.Height / 2,
												bottom = 270 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps3 = {
												left = 572,
												right = 782,
												top = 285 - ControllerFont.Height / 2,
												bottom = 285 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 572,
												right = 782,
												top = 285 - ControllerFont.Height / 2,
												bottom = 285 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 572,
												right = 782,
												top = 114 - ControllerFont.Height / 2,
												bottom = 114 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 572,
												right = 782,
												top = 285 - ControllerFont.Height / 2,
												bottom = 285 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "B", f15_local14, {
											xbox = {
												left = 578,
												right = 733,
												top = 300 - ControllerFont.Height / 2,
												bottom = 300 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											xb3 = {
												left = 578,
												right = 733,
												top = 310 - ControllerFont.Height / 2,
												bottom = 310 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps3 = {
												left = 572,
												right = 727,
												top = 325 - ControllerFont.Height / 2,
												bottom = 325 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 572,
												right = 727,
												top = 325 - ControllerFont.Height / 2,
												bottom = 325 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 572,
												right = 727,
												top = 200 - ControllerFont.Height / 2,
												bottom = 200 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 572,
												right = 727,
												top = 325 - ControllerFont.Height / 2,
												bottom = 325 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "X", f15_local15, {
											xbox = {
												left = 578,
												right = 733,
												top = 344 - ControllerFont.Height / 2,
												bottom = 344 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											xb3 = {
												left = 578,
												right = 733,
												top = 354 - ControllerFont.Height / 2,
												bottom = 354 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps3 = {
												left = 572,
												right = 782,
												top = 369 - ControllerFont.Height / 2,
												bottom = 369 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 572,
												right = 782,
												top = 369 - ControllerFont.Height / 2,
												bottom = 369 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 572,
												right = 782,
												top = 254 - ControllerFont.Height / 2,
												bottom = 254 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 572,
												right = 782,
												top = 369 - ControllerFont.Height / 2,
												bottom = 369 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "A", f15_local16, {
											xbox = {
												left = 578,
												right = 733,
												top = 380 - ControllerFont.Height / 2,
												bottom = 380 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											xb3 = {
												left = 578,
												right = 733,
												top = 390 - ControllerFont.Height / 2,
												bottom = 390 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps3 = {
												left = 572,
												right = 782,
												top = 405 - ControllerFont.Height / 2,
												bottom = 405 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											ps4 = {
												left = 572,
												right = 782,
												top = 405 - ControllerFont.Height / 2,
												bottom = 405 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											vita = {
												left = 572,
												right = 782,
												top = 306 - ControllerFont.Height / 2,
												bottom = 306 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 572,
												right = 782,
												top = 405 - ControllerFont.Height / 2,
												bottom = 405 + ControllerFont.Height / 2,
												alignment = LUI.Alignment.Left
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "DPAD", f15_local17, {
											xbox = {
												left = 56,
												right = 356,
												top = 467,
												bottom = 467 + ControllerFont.Height,
												alignment = LUI.Alignment.Center
											},
											xb3 = {
												left = 56,
												right = 356,
												top = 472,
												bottom = 472 + ControllerFont.Height,
												alignment = LUI.Alignment.Center
											},
											ps3 = {
												left = -300,
												right = -5,
												top = 370,
												bottom = 370 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps4 = {
												left = -300,
												right = -5,
												top = 370,
												bottom = 370 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											vita = {
												left = -300,
												right = 0,
												top = 256,
												bottom = 256 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											wiiu = {
												left = -300,
												right = 0,
												top = 295,
												bottom = 295 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "DPADLEFT", f15_local18, {
											xbox = {
												left = -200,
												right = -5,
												top = 369,
												bottom = 369 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											xb3 = {
												left = -200,
												right = -5,
												top = 375,
												bottom = 375 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps3 = {
												left = -300,
												right = -5,
												top = 260,
												bottom = 260 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											ps4 = {
												left = -300,
												right = -5,
												top = 260,
												bottom = 260 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											vita = {
												left = -300,
												right = 0,
												top = 202,
												bottom = 202 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											},
											wiiu = {
												left = -300,
												right = 0,
												top = 295,
												bottom = 295 + ControllerFont.Height,
												alignment = LUI.Alignment.Right
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "back", f15_local19, {
											xbox = {
												left = 84,
												right = 384,
												top = 75 - ControllerFont.Height,
												bottom = 75,
												alignment = LUI.Alignment.Center
											},
											xb3 = {
												left = 92,
												right = 392,
												top = 80 - ControllerFont.Height,
												bottom = 80,
												alignment = LUI.Alignment.Center
											},
											ps3 = {
												left = 90,
												right = 390,
												top = 78 - ControllerFont.Height,
												bottom = 78,
												alignment = LUI.Alignment.Center
											},
											ps4 = {
												left = 90,
												right = 390,
												top = 78 - ControllerFont.Height,
												bottom = 78,
												alignment = LUI.Alignment.Center
											},
											vita = {
												left = -127,
												right = 709,
												top = 229,
												bottom = 154 + ControllerFont.Height + 75,
												alignment = LUI.Alignment.Center
											},
											wiiu = {
												left = 90,
												right = 390,
												top = 78 - ControllerFont.Height,
												bottom = 78,
												alignment = LUI.Alignment.Center
											}
										} )
										f15_local6.children[#f15_local6.children + 1] = button_text_overlay( "start", f15_local20, {
											xbox = {
												left = 194,
												right = 494,
												top = 107 - ControllerFont.Height,
												bottom = 107,
												alignment = LUI.Alignment.Center
											},
											xb3 = {
												left = 195,
												right = 495,
												top = 112 - ControllerFont.Height,
												bottom = 112,
												alignment = LUI.Alignment.Center
											},
											ps3 = {
												left = 197,
												right = 497,
												top = 112 - ControllerFont.Height,
												bottom = 112,
												alignment = LUI.Alignment.Center
											},
											ps4 = {
												left = 197,
												right = 497,
												top = 112 - ControllerFont.Height,
												bottom = 112,
												alignment = LUI.Alignment.Center
											},
											vita = {
												left = 520,
												right = 670,
												top = 452 - ControllerFont.Height,
												bottom = 452,
												alignment = LUI.Alignment.Left
											},
											wiiu = {
												left = 197,
												right = 497,
												top = 112 - ControllerFont.Height,
												bottom = 112,
												alignment = LUI.Alignment.Center
											}
										} )
									end
									return f15_local6
								end
							end
							f15_local4 = "@MENU_SCOREBOARD"
						end
					end
					f15_local3 = "@MENU_INVENTORY"
				end
			end
			f15_local2 = "@MENU_THROW_SPECIAL_GRENADE"
		end
	end
	f15_local1 = "@MENU_USE_EQUIPMENT"
end

function buttons_overlay( f16_arg0 )
	local f16_local0 = nil
	if Engine.IsVita( f16_arg0 ) then
		f16_local0 = RegisterMaterial( "cont_lines_btn_vita" )
	elseif Engine.IsPS4() then
		f16_local0 = RegisterMaterial( "cont_ps4_lines_btn" )
	elseif Engine.IsXB3() then
		f16_local0 = RegisterMaterial( "cont_xb3_lines_btn" )
	else
		f16_local0 = RegisterMaterial( "cont_lines_btn" )
	end
	local f16_local1 = {
		type = "UIImage",
		id = "controller_lines",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				material = f16_local0
			}
		}
	}
	local f16_local2 = {}
	f16_local1.children = buttons_texts_overlay()
	if Engine.IsVita( f16_arg0 ) then
		f16_local1.states.default.top = 0
		f16_local1.states.default.left = 13
	elseif debugPlaystation then
		f16_local1.states.default.top = -38
		f16_local1.states.default.left = 13
	elseif Engine.IsPS4() then
		f16_local1.states.default.top = -38
		f16_local1.states.default.left = 13
	elseif Engine.IsPS3() then
		f16_local1.states.default.top = -38
		f16_local1.states.default.left = 13
	elseif Engine.IsWiiU() then
		f16_local1.states.default.top = -38
		f16_local1.states.default.left = 55
	elseif Engine.IsXB3() then
		f16_local1.states.default.top = -30
		f16_local1.states.default.left = 9
	else
		f16_local1.states.default.top = -40
		f16_local1.states.default.left = 12
	end
	f16_local1.states.default.bottom = f16_local1.states.default.top + 512
	f16_local1.states.default.right = f16_local1.states.default.left + 572
	return f16_local1
end

function menu_base( f17_arg0, f17_arg1, f17_arg2, f17_arg3 )
	local f17_local0 = LUI.MenuTemplate.new( f17_arg0, {
		menu_title = f17_arg2,
		scrollInSplitScreen = true
	} )
	f17_local0:AddBackButton()
	local f17_local1 = nil
	if Engine.IsVita( f17_arg1.exclusiveController ) then
		f17_local1 = RegisterMaterial( "cont_vita" )
	elseif Engine.IsPS4() then
		f17_local1 = RegisterMaterial( "cont_ps4" )
	elseif Engine.IsXB3() then
		f17_local1 = RegisterMaterial( "cont_xb3" )
	else
		f17_local1 = RegisterMaterial( "cont" )
	end
	local f17_local2, f17_local3 = nil
	if Engine.UsingSplitscreenUpscaling() then
		f17_local3 = 0.65
		local self = 606 * f17_local3
		local f17_local5 = {}
		f17_local5 = GameX.GetSafeZoneSize()
		if isSplitScreenPS3() then
			f17_local2 = {
				leftAnchor = false,
				rightAnchor = true,
				topAnchor = false,
				bottomAnchor = false,
				top = (f17_local5[4] + f17_local5[2]) / 2,
				right = f17_local5[3] - self / 2 - 220,
				height = 0,
				width = 0
			}
		else
			f17_local2 = {
				leftAnchor = false,
				rightAnchor = true,
				topAnchor = false,
				bottomAnchor = false,
				top = (f17_local5[4] + f17_local5[2]) / 2,
				right = f17_local5[3] - self / 2 - 130,
				height = 0,
				width = 0
			}
		end
	else
		f17_local3 = 1
		if Engine.IsPS3() then
			f17_local2 = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 653,
				top = 356,
				height = 0,
				width = 0
			}
		else
			f17_local2 = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 703,
				top = 356,
				height = 0,
				width = 0
			}
		end
	end
	local self = LUI.UIElement.new( f17_local2 )
	f17_local0:addElement( self )
	local f17_local5 = CoD.CreateState( -303, -256, 303, 256, CoD.AnchorTypes.None )
	f17_local5.scale = f17_local3 - 1
	local f17_local6 = LUI.UIElement.new( f17_local5 )
	self:addElement( f17_local6 )
	local f17_local7 = CoD.CreateState( 0, 0, 606, 512, CoD.AnchorTypes.TopLeft )
	f17_local7.material = f17_local1
	f17_local6:addElement( LUI.UIImage.new( f17_local7 ) )
	LUI.MenuBuilder.BuildAddChild( f17_local6, f17_arg3( f17_arg1.exclusiveController ) )
	return f17_local0
end

function AddButtons( f18_arg0, f18_arg1, f18_arg2, f18_arg3 )
	local f18_local0 = f18_arg1()
	for f18_local4, f18_local5 in ipairs( f18_arg3 ) do
		local f18_local6 = LUI.MenuBuilder.BuildAddChild
		local f18_local7 = f18_arg0.list
		local f18_local8 = {
			type = "UIGenericButton",
			id = f18_local5.name .. "_layout_button_id",
			listDefaultFocus = f18_local5.name == f18_local0
		}
		local f18_local9 = {
			style = LUI.MenuTemplate.ButtonStyle,
			text_align_without_content = LUI.Alignment.Left,
			layout_name = f18_local5.name,
			button_text = Engine.Localize( f18_local5.display_name )
		}
		local f18_local10 = MBh.DoMultiple
		local f18_local11 = {}
		local f18_local12 = f18_arg2
		local f18_local13 = MBh.LeaveMenu()
		f18_local9.button_action_func = f18_local10( f18_local12 )
		f18_local10 = MBh.DoMultiple
		f18_local11 = {}
		f18_local12 = MBh.EmitEventToRoot( "hide_texts" )
		f18_local13 = MBh.EmitEventToRoot( "show_" .. f18_local5.name )
		f18_local9.button_over_func = f18_local10( f18_local12 )
		f18_local8.properties = f18_local9
		f18_local6( f18_local7, f18_local8 )
	end
end

function sticks_layout( f19_arg0, f19_arg1 )
	local f19_local0 = menu_base( f19_arg0, f19_arg1, "@PLATFORM_UI_STICK_LAYOUT_CAP", sticks_overlay )
	AddButtons( f19_local0, GetSticksConfig, SetSticksConfig, {
		{
			name = "thumbstick_default",
			display_name = "MENU_DEFAULT"
		},
		{
			name = "thumbstick_southpaw",
			display_name = "MENU_SOUTHPAW"
		},
		{
			name = "thumbstick_legacy",
			display_name = "MENU_LEGACY"
		},
		{
			name = "thumbstick_legacysouthpaw",
			display_name = "MENU_LEGACY_SOUTHPAW"
		}
	} )
	return f19_local0
end

function buttons_layout( f20_arg0, f20_arg1 )
	local f20_local0 = menu_base( f20_arg0, f20_arg1, "@MENU_BUTTON_LAYOUT_CAP", buttons_overlay )
	local f20_local1 = {
		{
			name = "buttons_default",
			display_name = "MENU_DEFAULT"
		},
		{
			name = "buttons_tactical",
			display_name = "MENU_TACTICAL"
		},
		{
			name = "buttons_lefty",
			display_name = "MENU_LEFTY"
		},
		{
			name = "buttons_nomad",
			display_name = "MENU_NOMAD"
		},
		{
			name = "buttons_nomad_tactical",
			display_name = "MENU_NOMAD_TACTICAL"
		}
	}
	if Engine.IsPS3() or Engine.IsPS4() or debugPlaystation then
		f20_local1[#f20_local1 + 1] = {
			name = "buttons_default_alt",
			display_name = "MENU_DEFAULT_ALT"
		}
		f20_local1[#f20_local1 + 1] = {
			name = "buttons_tactical_alt",
			display_name = "MENU_TACTICAL_ALT"
		}
		f20_local1[#f20_local1 + 1] = {
			name = "buttons_lefty_alt",
			display_name = "MENU_LEFTY_ALT"
		}
		f20_local1[#f20_local1 + 1] = {
			name = "buttons_nomad_alt",
			display_name = "MENU_NOMAD_ALT"
		}
		f20_local1[#f20_local1 + 1] = {
			name = "buttons_nomad_tactical_alt",
			display_name = "MENU_NOMAD_TACTICAL_ALT"
		}
	end
	AddButtons( f20_local0, GetButtonsConfig, SetButtonsConfig, f20_local1 )
	return f20_local0
end

LUI.MenuBuilder.registerType( "thumbstick", sticks_layout )
LUI.MenuBuilder.registerType( "buttons", buttons_layout )
LockTable( _M )
