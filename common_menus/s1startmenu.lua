local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	LUI.FlowManager.RequestAddMenu( f1_arg0, "main_menu", false, f1_arg1.controller, true )
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	if (f2_arg1.button == "start" or f2_arg1.button == "primary") and f2_arg1.down == true then
		LUI.FlowManager.RequestAddMenu( f2_arg0, "main_menu", false, f2_arg1.controller, true )
	end
end

function start_menu()
	return {
		type = "UIElement",
		id = "StartMenu",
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
				id = "StartMenu_exo_bg",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						material = RegisterMaterial( "s1_start_screen_exo_bg" ),
						left = 0,
						right = 0,
						top = 0,
						bottom = 0
					}
				}
			},
			{
				type = "UIImage",
				id = "StartMenu_exo_bg_video",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						material = RegisterMaterial( "cinematic" ),
						left = 0,
						right = 0,
						top = 0,
						bottom = 0
					}
				},
				handlers = {
					menu_create = function ( f4_arg0, f4_arg1 )
						Engine.PlayMenuVideo( CoD.Background.Start, 1 )
					end
					
				}
			},
			{
				type = "UIButton",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						top = -146,
						bottom = -60,
						left = -38,
						right = 48
					}
				},
				children = {
					{
						type = "UIImage",
						id = "StartMenu_startButtonBG",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								top = -43,
								bottom = 43,
								left = -43,
								right = 43,
								material = RegisterMaterial( "s1_start_screen_exo_start_button" )
							},
							on = {
								alpha = 1
							},
							off = {
								alpha = 0
							}
						},
						handlers = {
							menu_create = MBh.AnimateLoop( {
								{
									"on",
									1000,
									true,
									true
								},
								{
									"off",
									500,
									true,
									true
								},
								{
									"off",
									1500,
									true,
									true
								}
							} )
						}
					}
				},
				handlers = {
					state_activated = f0_local0,
					gamepad_button = f0_local1
				}
			},
			{
				type = "UIImage",
				id = "StartMenu_blackFadeOut",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						alpha = 1,
						red = 0,
						green = 0,
						blue = 0
					},
					final_state = {
						alpha = 0
					}
				},
				handlers = {
					menu_create = MBh.AnimateSequence( {
						{
							"default",
							1000
						},
						{
							"final_state",
							3000
						}
					} )
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "start_menu", start_menu )
LockTable( _M )
