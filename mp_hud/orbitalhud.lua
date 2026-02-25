local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	if f1_arg1.value == 0 then
		f1_arg0:animateToState( "default", 0 )
	elseif f1_arg1.value == 1 then
		f1_arg0:animateToState( "hud_on", 0 )
	elseif f1_arg1.value == 2 then
		f1_arg0:animateToState( "hud_off", 0 )
	end
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	if f2_arg1.value == 0 then
		f2_arg0:animateToState( "default", 0 )
	elseif f2_arg1.value == 1 then
		f2_arg0:animateToState( "hud_on", 0 )
	elseif f2_arg1.value == 2 then
		f2_arg0:animateToState( "hud_off", 0 )
	end
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	if f3_arg1.value == 0 then
		f3_arg0:animateToState( "default", 0 )
	elseif f3_arg1.value == 1 then
		f3_arg0:animateToState( "hud_on", 0 )
	elseif f3_arg1.value == 2 then
		f3_arg0:animateToState( "hud_off", 0 )
	end
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	if f4_arg1.value == 0 then
		f4_arg0:animateToState( "default", 0 )
	elseif f4_arg1.value == 1 then
		f4_arg0:animateToState( "hud_on", 0 )
	elseif f4_arg1.value == 2 then
		f4_arg0:animateToState( "hud_off", 0 )
	end
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	if f5_arg1.value == 0 then
		f5_arg0:animateToState( "default", 0 )
	elseif f5_arg1.value == 1 then
		f5_arg0:animateToState( "off", 0 )
	end
end

local f0_local5 = function ( f6_arg0, f6_arg1 )
	if f6_arg1.value == 0 then
		f6_arg0:animateToState( "default", 0 )
	elseif f6_arg1.value == 1 then
		f6_arg0:animateToState( "off", 0 )
	end
end

local f0_local6 = function ( f7_arg0, f7_arg1 )
	if f7_arg1.value == true then
		f7_arg0.is_dropping = true
	else
		f7_arg0.is_dropping = false
	end
end

local f0_local7 = function ( f8_arg0, f8_arg1 )
	if f8_arg1.value == 0 then
		f8_arg0:animateToState( "default", 0 )
	elseif f8_arg1.value == 1 then
		f8_arg0:animateToState( "red", 0 )
	end
end

local f0_local8 = function ( f9_arg0, f9_arg1 )
	if f9_arg1.value == 0 then
		f9_arg0:processEvent( {
			name = "stop_flashing"
		} )
	elseif f9_arg1.value == 1 then
		f9_arg0:processEvent( {
			name = "flashing"
		} )
	end
end

local f0_local9 = function ( f10_arg0, f10_arg1 )
	if f10_arg1.value == 0 then
		f10_arg0:animateToState( "default", 0 )
	elseif f10_arg1.value == 1 then
		f10_arg0:animateToState( "red", 0.5 )
	end
end

local f0_local10 = function ( f11_arg0, f11_arg1 )
	f11_arg0:setEndTime( f11_arg1.value )
end

local f0_local11 = function ()
	return {
		type = "UIElement",
		id = "orbitalHudDefId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				alpha = 0
			},
			hud_on = {
				alpha = 1
			},
			hud_off = {
				alpha = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_toggle_hud = f0_local0,
				ui_orbital_is_dropping = f0_local6
			}
		},
		children = {
			{
				type = "orbitalHudShipViewDef"
			},
			{
				type = "orbitalHudPodViewDef"
			},
			{
				type = "orbitalHudDropViewDef"
			}
		}
	}
end

local f0_local12 = function ()
	return {
		type = "UICountdown",
		id = "orbitalHudForceSpawnTimerDefId",
		properties = {
			text = "",
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = true,
				top = 170,
				left = 0,
				height = CoD.TextSettings.BodyFont.Height,
				font = CoD.TextSettings.BodyFont.Font,
				red = 1,
				green = 1,
				blue = 1,
				alpha = 1,
				alignment = LUI.Alignment.Center
			},
			red = {
				red = 1,
				green = 0,
				blue = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_toggle_color = f0_local9,
				ui_orbital_timer_time = f0_local10
			}
		}
	}
end

local f0_local13 = function ()
	return {
		type = "UIImage",
		id = "orbitalHudShipReticleDefId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				material = RegisterMaterial( "warbird_hud_overlay_cannon" ),
				red = 1,
				green = 1,
				blue = 1,
				alpha = 0.75
			},
			red = {
				red = 1,
				green = 0,
				blue = 0,
				alpha = 1
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_collision_warn = f0_local7
			}
		}
	}
end

local f0_local14 = function ()
	return {
		type = "UIImage",
		id = "orbitalHudShipReticleCenterDefId",
		states = {
			default = {
				topAnchor = false,
				leftAnchor = false,
				bottomAnchor = false,
				rightAnchor = false,
				height = 128,
				width = 128,
				material = RegisterMaterial( "s1_hud_orbital_reticle_center" ),
				red = 1,
				green = 1,
				blue = 1,
				alpha = 0.75
			},
			red = {
				red = 1,
				green = 0,
				blue = 0,
				alpha = 1
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_collision_warn = f0_local7
			}
		}
	}
end

local f0_local15 = function ()
	return {
		type = "UIImage",
		id = "orbitalHudCollisionWarnDefId",
		states = {
			default = {
				topAnchor = false,
				leftAnchor = false,
				bottomAnchor = false,
				rightAnchor = false,
				width = 256,
				height = 64,
				top = -128,
				material = RegisterMaterial( "s1_hud_orbital_collision_warn" ),
				alpha = 0
			},
			flash1 = {
				alpha = 1
			},
			flash2 = {
				alpha = 0.25
			}
		},
		handlers = {
			flashing = MBh.AnimateLoop( {
				{
					"flash1",
					250
				},
				{
					"flash2",
					250
				}
			} ),
			stop_flashing = MBh.AnimateToState( "default", 0 ),
			omnvar_update = {
				ui_orbital_collision_warn = f0_local8
			}
		}
	}
end

local f0_local16 = function ()
	return {
		type = "UIElement",
		id = "orbitalHudShipViewDefId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				alpha = 0
			},
			hud_on = {
				alpha = 1
			},
			hud_off = {
				alpha = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_toggle_ship_view = f0_local1
			}
		},
		children = {
			{
				type = "orbitalHudReticleDef"
			},
			{
				type = "orbitalHudSwitchToPodDef"
			},
			{
				type = "orbitalHudTextLaunchDef"
			},
			{
				type = "orbitalHudReticleCenterDef"
			},
			{
				type = "orbitalHudForceSpawnTimerDef"
			},
			{
				type = "orbitalHudCollisionWarnDef"
			}
		}
	}
end

local f0_local17 = function ()
	return {
		type = "UIText",
		id = "orbitalHudSwitchToPodDefId",
		properties = {
			text = Engine.Localize( "@MP_ORBITAL_SWITCH_TO_POD" ),
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = false,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = false,
				bottom = -140,
				right = 500,
				alpha = 1,
				height = CoD.TextSettings.BodyFont.Height,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Right
			},
			off = {
				alpha = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_toggle_switch = f0_local4
			}
		}
	}
end

local f0_local18 = function ()
	return {
		type = "UIText",
		id = "orbitalHudTextLaunchDefId",
		properties = {
			text = Engine.Localize( "@MP_ORBITAL_LAUNCH_POD" ),
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = false,
				leftAnchor = false,
				bottomAnchor = true,
				rightAnchor = true,
				bottom = -140,
				left = -500,
				alpha = 1,
				height = CoD.TextSettings.BodyFont.Height,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Left
			}
		}
	}
end

local f0_local19 = function ()
	return {
		type = "UIElement",
		id = "orbitalHudPodViewDefId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				alpha = 0
			},
			hud_on = {
				alpha = 1
			},
			hud_off = {
				alpha = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_toggle_pod_view = f0_local2
			}
		},
		children = {
			{
				type = "orbitalHudReticleDef"
			},
			{
				type = "orbitalHudSwitchToShipDef"
			},
			{
				type = "orbitalHudTextSpawnPodDef"
			},
			{
				type = "orbitalHudForceSpawnTimerDef"
			}
		}
	}
end

local f0_local20 = function ()
	return {
		type = "UIText",
		id = "orbitalHudSwitchToShipDefId",
		properties = {
			text = Engine.Localize( "@MP_ORBITAL_SWITCH_TO_SHIP" ),
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = false,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = false,
				bottom = -140,
				right = 500,
				alpha = 1,
				height = CoD.TextSettings.BodyFont.Height,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Right
			}
		}
	}
end

local f0_local21 = function ()
	return {
		type = "UIText",
		id = "orbitalHudTextSpawnPodDefId",
		properties = {
			text = Engine.Localize( "@MP_ORBITAL_SPAWN_AT_POD" ),
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = false,
				leftAnchor = false,
				bottomAnchor = true,
				rightAnchor = true,
				bottom = -140,
				left = -500,
				alpha = 1,
				height = CoD.TextSettings.BodyFont.Height,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Left
			}
		}
	}
end

local f0_local22 = function ()
	return {
		type = "UIElement",
		id = "orbitalHudDropViewDefId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				alpha = 0
			},
			hud_on = {
				alpha = 1
			},
			hud_off = {
				alpha = 0
			}
		},
		handlers = {
			omnvar_update = {
				ui_orbital_toggle_drop_view = f0_local3
			}
		},
		children = {
			{
				type = "orbitalHudReticleDef"
			},
			{
				type = "orbitalHudReticleCenterDef"
			},
			{
				type = "orbitalHudCollisionWarnDef"
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "orbitalHudDef", f0_local11 )
LUI.MenuBuilder.registerDef( "orbitalHudShipViewDef", f0_local16 )
LUI.MenuBuilder.registerDef( "orbitalHudReticleDef", f0_local13 )
LUI.MenuBuilder.registerDef( "orbitalHudSwitchToPodDef", f0_local17 )
LUI.MenuBuilder.registerDef( "orbitalHudSwitchToShipDef", f0_local20 )
LUI.MenuBuilder.registerDef( "orbitalHudTextLaunchDef", f0_local18 )
LUI.MenuBuilder.registerDef( "orbitalHudPodViewDef", f0_local19 )
LUI.MenuBuilder.registerDef( "orbitalHudTextSpawnPodDef", f0_local21 )
LUI.MenuBuilder.registerDef( "orbitalHudDropViewDef", f0_local22 )
LUI.MenuBuilder.registerDef( "orbitalHudReticleCenterDef", f0_local14 )
LUI.MenuBuilder.registerDef( "orbitalHudForceSpawnTimerDef", f0_local12 )
LUI.MenuBuilder.registerDef( "orbitalHudCollisionWarnDef", f0_local15 )
LockTable( _M )
