local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( "Registering " .. _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	if f1_arg1.value == true then
		f1_arg0:animateToState( "active", 250 )
	else
		f1_arg0:animateToState( "default", 0 )
	end
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	f2_arg0:setEndTime( f2_arg1.value )
	f2_arg0:animateToState( "active", 0 )
end

f0_local2 = function ()
	return {
		type = "UIElement",
		id = "DroneSwarmHudMainId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 0,
				left = 0,
				bottom = 0,
				right = 0,
				alpha = 0
			},
			active = {
				alpha = 1
			}
		},
		handlers = {
			omnvar_update = {
				ui_droneswarm_toggle = f0_local0
			}
		},
		children = {
			{
				type = "DroneSwarmHudCountdownTimer"
			}
		}
	}
end

local f0_local3 = function ()
	return {
		type = "UICountdown",
		id = "DroneSwarmHudCountdownTimerId",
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
				alpha = 0,
				alignment = LUI.Alignment.Center
			},
			active = {
				alpha = 1
			}
		},
		handlers = {
			omnvar_update = {
				ui_droneswarm_countdown = f0_local1
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "DroneSwarmHudMain", f0_local2 )
LUI.MenuBuilder.registerDef( "DroneSwarmHudCountdownTimer", f0_local3 )
LockTable( _M )
