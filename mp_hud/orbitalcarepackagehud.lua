local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function onCarepackageHudInit( f1_arg0, f1_arg1 )
	f1_arg0:animateToState( "hud_on", 250 )
end

f0_local0 = function ( f2_arg0, f2_arg1 )
	f2_arg0:setText( Engine.Localize( "@" .. Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Index, f2_arg1.value, KillstreakTable.Cols.Name ) ) )
end

f0_local1 = function ( f3_arg0, f3_arg1 )
	if f3_arg1.value == true then
		f3_arg0:animateToState( "safe", 0 )
	else
		f3_arg0:animateToState( "unsafe", 0 )
	end
end

f0_local2 = function ( f4_arg0, f4_arg1 )
	if f4_arg1.value == true then
		f4_arg0:animateToState( "safe", 0 )
	else
		f4_arg0:animateToState( "unsafe", 0 )
	end
end

local f0_local3 = function ( f5_arg0, f5_arg1 )
	if f5_arg1.value == true then
		f5_arg0:animateToState( "safe", 0 )
		f5_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITAL_CAREPACKAGE_SAFE" ) )
	else
		f5_arg0:animateToState( "unsafe", 0 )
		f5_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITAL_CAREPACKAGE_UNSAFE" ) )
	end
end

local f0_local4 = function ( f6_arg0, f6_arg1 )
	if f6_arg1.value == true then
		f6_arg0:animateToState( "hide", 0 )
	else
		f6_arg0:animateToState( "show", 0 )
	end
end

local f0_local5 = function ()
	return {
		type = "UIElement",
		id = "orbitalCarepackageHudDefId",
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
			}
		},
		handlers = {
			init_overlay = onCarepackageHudInit
		},
		children = {
			{
				type = "orbitalCarepackageHudReticleDef"
			}
		}
	}
end

local f0_local6 = function ()
	return {
		type = "UIElement",
		id = "orbitalCarepackageHudShipReticleDefId",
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
				alpha = 1
			}
		},
		children = {
			{
				type = "UIImage",
				id = "orbitalCarepackageOverlayId",
				states = {
					default = {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						top = -360,
						left = -640,
						bottom = 360,
						right = 640,
						red = 1,
						green = 0,
						blue = 0,
						material = RegisterMaterial( "warbird_hud_overlay_cannon" ),
						alpha = 1
					},
					safe = {
						red = 0,
						green = 1,
						blue = 0
					},
					unsafe = {
						red = 1,
						green = 0,
						blue = 0
					}
				},
				handlers = {
					omnvar_update = {
						ui_carepackage_safe = f0_local2
					}
				}
			},
			{
				type = "UIImage",
				id = "orbitalCarepackageOverlayReticleId",
				states = {
					default = {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						top = -16,
						left = -16,
						bottom = 16,
						right = 16,
						material = RegisterMaterial( "warbird_hud_overlay_cannon_boresight" ),
						red = 1,
						green = 0,
						blue = 0,
						alpha = 1
					},
					safe = {
						red = 0,
						green = 1,
						blue = 0
					},
					unsafe = {
						red = 1,
						green = 0,
						blue = 0
					}
				},
				handlers = {
					omnvar_update = {
						ui_carepackage_safe = f0_local1
					}
				}
			},
			{
				type = "UIText",
				id = "orbitalCarepackageExitButtonTextId",
				properties = {
					text = Engine.Localize( "@MP_EARLY_EXIT" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = false,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						bottom = -45,
						alpha = 1,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Middle
					}
				}
			},
			{
				type = "UIText",
				id = "orbitalCarepackageIncomingTextId",
				properties = {
					text = Engine.Localize( "@KILLSTREAKS_INCOMING_DELIVERY" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 210,
						right = 635,
						alpha = 1,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Right
					}
				}
			},
			{
				type = "UIText",
				id = "orbitalCarepackageKillstreakTextId",
				properties = {
					text = "",
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = true,
						top = 210,
						left = -635,
						alpha = 1,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Left
					}
				},
				handlers = {
					omnvar_update = {
						ui_carepackage_ks_index = f0_local0
					}
				}
			},
			{
				type = "UIText",
				id = "orbitalCarepackageSafeDropTextId",
				properties = {
					text = Engine.Localize( "@KILLSTREAKS_ORBITAL_CAREPACKAGE_UNSAFE" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						bottom = 50,
						alpha = 1,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Middle,
						red = 1,
						green = 0,
						blue = 0
					},
					safe = {
						red = 0,
						green = 1,
						blue = 0
					},
					unsafe = {
						red = 1,
						green = 0,
						blue = 0
					}
				},
				handlers = {
					omnvar_update = {
						ui_carepackage_safe = f0_local3
					}
				}
			},
			{
				type = "UIText",
				id = "orbitalCarepackageBoostTextId",
				properties = {
					text = Engine.Localize( "@KILLSTREAKS_MISSILE_STRIKE_BOOST" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = false,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						bottom = -45,
						left = 127,
						alpha = 1,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Left
					},
					show = {
						alpha = 1
					},
					hide = {
						alpha = 0
					}
				},
				handlers = {
					omnvar_update = {
						ui_carepackage_hideboost = f0_local4
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "orbitalCarepackageHudDef", f0_local5 )
LUI.MenuBuilder.registerDef( "orbitalCarepackageHudReticleDef", f0_local6 )
LockTable( _M )
