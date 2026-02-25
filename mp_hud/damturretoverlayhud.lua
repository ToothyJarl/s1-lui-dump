local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( "Registering " .. _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	f1_arg0:setEndTime( f1_arg1.value )
	f1_arg0:animateToState( "active", 0 )
end

LUI.MenuBuilder.registerDef( "DamTurretHudMain", function ()
	return {
		type = "UIElement",
		id = "DamTurretHudMainId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 0,
				left = 0,
				bottom = 0,
				right = 0
			}
		},
		children = {
			{
				type = "UIText",
				id = "SwitchText",
				properties = {
					text = Engine.Localize( "@MP_DAM_SWITCH_TURRET" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = false,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						bottom = -150,
						left = 75,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alpha = 1,
						alignment = LUI.Alignment.Left
					}
				}
			},
			{
				type = "UIText",
				id = "ExitText",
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
						bottom = -120,
						left = 75,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alpha = 1,
						alignment = LUI.Alignment.Left
					}
				}
			},
			{
				type = "UIImage",
				id = "Reticle",
				properties = {},
				states = {
					default = {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						top = -256,
						bottom = 256,
						left = -256,
						right = 256,
						alpha = 0.5,
						material = RegisterMaterial( "s1_railgun_hud_reticle_center" )
					}
				}
			},
			{
				type = "UIImage",
				properties = {},
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = -192,
						bottom = -128,
						left = -512,
						right = 0,
						alpha = 0.5,
						material = RegisterMaterial( "s1_railgun_hud_inner_frame_edge" )
					}
				}
			},
			{
				type = "UIImage",
				properties = {},
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = -192,
						bottom = -128,
						left = 0,
						right = 512,
						alpha = 0.5,
						material = RegisterMaterial( "s1_railgun_hud_inner_frame_edge_right" )
					}
				}
			},
			{
				type = "UIImage",
				properties = {},
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = 128,
						bottom = 192,
						left = -512,
						right = 0,
						alpha = 0.5,
						zRot = 180,
						material = RegisterMaterial( "s1_railgun_hud_inner_frame_edge_right" )
					}
				}
			},
			{
				type = "UIImage",
				properties = {},
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = 128,
						bottom = 192,
						left = 0,
						right = 512,
						alpha = 0.5,
						zRot = 180,
						material = RegisterMaterial( "s1_railgun_hud_inner_frame_edge" )
					}
				}
			}
		}
	}
end )
LockTable( _M )
