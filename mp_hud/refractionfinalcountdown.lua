local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0 )
	return function ( f2_arg0, f2_arg1 )
		Engine.SetUI3DWindows( f1_arg0, 0, 0, 1, 1 )
		f2_arg0:setUI3DWindow( f1_arg0 )
	end
	
end

f0_local1 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0:getChildById( "Refraction3DCountdownId" )
	local f3_local1 = f3_arg0:getChildById( "Refraction3DImageId" )
	if f3_arg1.value == 0 then
		f3_local0:animateToState( "default", 0 )
		f3_local1:animateToState( "default", 0 )
	elseif f3_arg1.value == 1 then
		f3_local0:animateToState( "red", 0 )
		f3_local1:animateToState( "default", 0 )
	else
		f3_local0:animateToState( "inactive", 0 )
		f3_local1:animateToState( "active", 500 )
	end
end

f0_local2 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg0:getChildById( "Refraction3DCountdownId" )
	local f4_local1 = Game.GetOmnvar( "ui_ascend_countdown" )
	f4_arg0:animateToState( "active", 0 )
	f4_local0:setEndTime( f4_local1 )
	f0_local1( f4_arg0, {
		value = Engine.GetDvarInt( "ui_ascend_screen" )
	} )
end

local f0_local3 = function ()
	return {
		type = "UIElement",
		id = "RefractionFinalCountdownMainId",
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
				alpha = 1,
				ui3DWindow = 1
			},
			hud_off = {
				alpha = 0
			},
			hud_on = {
				alpha = 1
			}
		},
		handlers = {
			omnvar_update = {
				ui_warbird_toggle = function ( f6_arg0, f6_arg1 )
					if f6_arg1.value == 1 or f6_arg1.value == 2 then
						f6_arg0:animateToState( "hud_off" )
					else
						f6_arg0:animateToState( "hud_on" )
					end
				end
				
			}
		},
		children = {
			{
				type = "UIElement",
				id = "RefractionFinalCountdownChildId",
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
					init_overlay = f0_local2,
					omnvar_update = {
						ui_ascend_countdown = f0_local2
					},
					dvar_update = {
						ui_ascend_screen = f0_local1
					}
				},
				children = {
					{
						type = "Refraction3DCountdown"
					},
					{
						type = "Refraction3DImage"
					}
				}
			}
		}
	}
end

local f0_local4 = function ()
	return {
		type = "UICountdown",
		id = "Refraction3DCountdownId",
		properties = {
			text = "",
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 395,
				left = 150,
				bottom = 15,
				right = 0,
				font = CoD.TextSettings.TitleFontBold.Font,
				red = 0,
				green = 0,
				blue = 0,
				alpha = 0.9,
				alignment = LUI.Alignment.Left
			},
			red = {
				red = 1,
				green = 0,
				blue = 0
			},
			inactive = {
				alpha = 0
			}
		}
	}
end

local f0_local5 = function ()
	return {
		type = "UIImage",
		id = "Refraction3DImageId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = false,
				left = 100,
				top = 420,
				width = 400,
				height = 64,
				material = RegisterMaterial( "mtl_ref_finalcountdown_hud_02" ),
				alpha = 0
			},
			active = {
				alpha = 1
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "RefractionFinalCountdownMain", f0_local3 )
LUI.MenuBuilder.registerDef( "Refraction3DCountdown", f0_local4 )
LUI.MenuBuilder.registerDef( "Refraction3DImage", f0_local5 )
LockTable( _M )
