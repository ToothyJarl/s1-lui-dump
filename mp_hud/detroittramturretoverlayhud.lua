local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = false
f0_local1 = 45
f0_local2 = function ( f1_arg0 )
	return function ( f2_arg0, f2_arg1 )
		Engine.SetUI3DWindows( f1_arg0, 0, 0, 1, 1 )
		f2_arg0:setUI3DWindow( f1_arg0 )
	end
	
end

local f0_local3 = function ( f3_arg0 )
	f0_local0 = true
	local f3_local0 = 1000
	f3_arg0:dispatchEventToChildren( {
		name = "animate_bootup",
		time = f3_local0,
		dispatchChildren = true
	} )
	local f3_local1 = f3_arg0:getChildById( "TramTurretHudMiscElemsId" )
	local f3_local2 = f3_local1:getChildById( "TramTurretHudWeaponOverlayId" )
	local f3_local3 = f3_local2:getChildById( "TramTurretHudMainMG" )
	local f3_local4 = f3_local3:getChildById( "TramTurretHudMainOverlayHorizonId" )
	local f3_local5 = f3_local3:getChildById( "TramTurretHudMainOverlayCircleId" )
	local f3_local6 = f3_local3:getChildById( "TramTurretHudMainOverlayOuterDotLeftId" )
	local f3_local7 = f3_local3:getChildById( "TramTurretHudMainOverlayOuterDotRightId" )
	local f3_local8 = f3_local3:getChildById( "TramTurretHudMainOverlayOuterDotUpId" )
	local f3_local9 = f3_local3:getChildById( "TramTurretHudMainOverlayOuterDotDownId" )
	local f3_local10 = f3_local3:getChildById( "TramTurretHudMainOverlayCenterDotId" )
	local f3_local11 = f3_local2:getChildById( "TramTurretHudMainOverlayStencilId" )
	local f3_local12 = f3_local2:getChildById( "TramTurretHudMainOverlayDottedArcId" )
	local f3_local13 = f3_local2:getChildById( "TramTurretHudMainOverlayPitchLeftId" )
	local f3_local14 = f3_local2:getChildById( "TramTurretHudMainOverlayPitchRightId" )
	local f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"default",
			0.33 * f3_local0
		}
	} )
	f3_local15( f3_local11 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			0.33 * f3_local0
		},
		{
			"default",
			0.33 * f3_local0
		}
	} )
	f3_local15( f3_local5 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local6 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local7 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local8 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local9 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local10 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init_rotate",
			0.33 * f3_local0
		},
		{
			"init_fullrotate",
			0.33 * f3_local0
		},
		{
			"default",
			0.33 * f3_local0
		}
	} )
	f3_local15( f3_local12 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"bootup_start",
			0
		},
		{
			"bootup_start",
			0.66 * f3_local0
		},
		{
			"bootup_end",
			0.33 * f3_local0
		}
	} )
	f3_local15( f3_local4 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"hidden",
			0
		},
		{
			"hidden",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local13 )
	f3_local15 = MBh.AnimateSequence( {
		{
			"hidden",
			0
		},
		{
			"hidden",
			f3_local0
		},
		{
			"default",
			0.2 * f3_local0
		}
	} )
	f3_local15( f3_local14 )
	f3_arg0:registerEventHandler( "bootup_complete", function ( element, event )
		f0_local0 = false
	end )
	f3_arg0:addElement( LUI.UITimer.new( f3_local0, {
		name = "bootup_complete"
	}, nil, true, f3_arg0, false ) )
end

function onTramTurretHudInit( f5_arg0, f5_arg1 )
	f5_arg0:dispatchEventToChildren( {
		name = "reset_countdown"
	} )
	f5_arg0:animateToState( "active", 250 )
	f0_local3( f5_arg0 )
end

local f0_local4 = function ()
	return {
		type = "UIElement",
		id = "TramTurretHudMainId",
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
				alpha = 0
			},
			active = {
				alpha = 1
			}
		},
		handlers = {
			init_overlay = onTramTurretHudInit,
			omnvar_update = {
				ui_refractionfinalcountdown = onTramTurretHudInit
			}
		},
		children = {
			{
				type = "ScorestreakHUDVignette",
				id = "TramTurretVignette"
			},
			{
				type = "TramTurretHudMiscElems"
			},
			{
				type = "UITimer",
				id = "tramturretRefreshTimer",
				properties = {
					event = {
						name = "tramturret_player_refresh"
					},
					group = "hud",
					interval = 1
				}
			}
		}
	}
end

local f0_local5 = function ()
	local f7_local0 = RegisterMaterial( "scorestreak_hud_dotted_background" )
	local f7_local1 = RegisterMaterial( "scorestreak_hud_warning" )
	return {
		type = "UIElement",
		id = "TramTurretHudMiscElemsId",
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
		handlers = {
			omnvar_update = {}
		},
		children = {
			{
				type = "UIText",
				id = "TramTurretHudFireButtonTextId",
				properties = {
					text = Engine.Localize( "@MP_FIRE" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = true,
						right = -127,
						bottom = -f0_local1,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Right,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					button_config_updated = function ( f8_arg0, f8_arg1 )
						f8_arg0:setText( Engine.Localize( "@MP_FIRE" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "TramTurretHudWeaponSwitchTextId",
				properties = {
					text = Engine.Localize( "@LUA_MENU_AC130_CHANGE_WEAPON" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = true,
						left = -687,
						bottom = -f0_local1,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Left,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = 0
					},
					active = {
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
					}
				},
				handlers = {
					button_config_updated = function ( f9_arg0, f9_arg1 )
						f9_arg0:setText( Engine.Localize( "@LUA_MENU_AC130_CHANGE_WEAPON" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "TramTurretHudExitButtonTextId",
				properties = {
					text = Engine.Localize( "@KILLSTREAKS_EXIT" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = true,
						right = 581,
						bottom = -f0_local1,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Right,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
					}
				},
				handlers = {
					button_config_updated = function ( f10_arg0, f10_arg1 )
						f10_arg0:setText( Engine.Localize( "@KILLSTREAKS_EXIT" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "TramTurretHudZoomButtonTextId",
				properties = {
					text = Engine.Localize( "@MP_ZOOM" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = true,
						left = 127,
						bottom = -f0_local1,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Left,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
					}
				},
				handlers = {
					button_config_updated = function ( f11_arg0, f11_arg1 )
						f11_arg0:setText( Engine.Localize( "@MP_ZOOM" ) )
					end
					
				}
			},
			{
				type = "TramTurretHudWeaponOverlay"
			},
			{
				type = "StreakHudStaticOverlay"
			}
		}
	}
end

local f0_local6 = function ( f12_arg0 )
	local f12_local0 = Game.PlayerVehicleRoll() * -1 or f12_arg0.lastHorizonAngle or 0
	f12_arg0.lastHorizonAngle = f12_local0
	local f12_local1 = f12_arg0:getChildById( "TramTurretHudMainMG" )
	local f12_local2 = f12_local1:getChildById( "TramTurretHudMainOverlayHorizonId" )
	f12_local2:registerAnimationState( "horizonAngle", {
		zRot = f12_local0
	} )
	f12_local2:animateToState( "horizonAngle", 1 )
end

local f0_local7 = function ( f13_arg0, f13_arg1 )
	local f13_local0 = f13_arg0.playerADS or 0
	local f13_local1 = f13_arg0.playerIsZoomingIn or false
	local f13_local2 = f13_arg0.playerIsZoomingOut or false
	local f13_local3 = Game.PlayerADS( 1 )
	local f13_local4 = f13_local0 < f13_local3
	local f13_local5 = f13_local3 < f13_local0
	f13_arg0.playerADS = f13_local3
	f13_arg0.playerIsZoomingIn = f13_local4
	f13_arg0.playerIsZoomingOut = f13_local5
	if f0_local0 then
		return 
	end
	f0_local6( f13_arg0 )
	f13_arg0:dispatchEventToChildren( {
		name = "set_pitch",
		playerADS = f13_local3
	} )
	if not (f13_local3 ~= 1 or f13_local0 == 1) or f13_local3 == 0 and f13_local0 ~= 0 then
		f13_arg0:dispatchEventToChildren( {
			name = "timer_animate",
			playerIsZoomingIn = f13_local4
		} )
	end
	if f13_local0 == f13_local3 or f13_local1 == f13_local4 and f13_local2 == f13_local5 then
		return 
	end
	local f13_local6 = f13_local3
	if f13_local4 then
		f13_local6 = 1 - f13_local3
	end
	local f13_local7 = 125 * f13_local6
	f13_arg0:dispatchEventToChildren( {
		name = "ads_zoom",
		zoomTime = f13_local7,
		playerIsZoomingIn = f13_local4,
		dispatchChildren = true
	} )
	local f13_local8 = f13_arg0:getChildById( "TramTurretHudMainOverlayStencilId" )
	local f13_local9 = f13_local8:getChildById( "TramTurretHudMainOverlayId" )
	local f13_local10 = f13_arg0:getChildById( "TramTurretHudMainOverlayDottedArcId" )
	local f13_local11 = f13_arg0:getChildById( "TramTurretHudMainMG" )
	local f13_local12 = f13_local11:getChildById( "TramTurretHudMainOverlayHorizonId" )
	local f13_local13 = f13_local11:getChildById( "TramTurretHudMainOverlayCircleId" )
	local f13_local14 = f13_local11:getChildById( "TramTurretHudMainOverlayCircleZoomId" )
	local f13_local15 = f13_local11:getChildById( "TramTurretHudMainOverlayOuterDotLeftId" )
	local f13_local16 = f13_local11:getChildById( "TramTurretHudMainOverlayOuterDotRightId" )
	local f13_local17 = f13_local11:getChildById( "TramTurretHudMainOverlayOuterDotUpId" )
	local f13_local18 = f13_local11:getChildById( "TramTurretHudMainOverlayOuterDotDownId" )
	local f13_local19 = f13_arg0:getChildById( "TramTurretHudMainOverlayPitchLeftId" )
	local f13_local20 = f13_arg0:getChildById( "TramTurretHudMainOverlayPitchRightId" )
	if f13_local4 then
		f13_local8:animateToState( "zoomed", f13_local7 )
		f13_local9:animateToState( "zoomed", f13_local7 )
		f13_local10:animateToState( "zoomed", f13_local7 )
		f13_local15:animateToState( "zoomed", f13_local7 )
		f13_local16:animateToState( "zoomed", f13_local7 )
		f13_local17:animateToState( "zoomed", f13_local7 )
		f13_local18:animateToState( "zoomed", f13_local7 )
		f13_local12:animateToState( "zoomed", f13_local7 )
		f13_local13:animateToState( "zoomed", f13_local7 )
		f13_local14:animateToState( "zoomed", f13_local7 )
		f13_local19:animateToState( "zoomed", f13_local7 )
		f13_local20:animateToState( "zoomed", f13_local7 )
	else
		f13_local8:animateToState( "default", f13_local7 )
		f13_local9:animateToState( "default", f13_local7 )
		f13_local10:animateToState( "default", f13_local7 )
		f13_local15:animateToState( "default", f13_local7 )
		f13_local16:animateToState( "default", f13_local7 )
		f13_local17:animateToState( "default", f13_local7 )
		f13_local18:animateToState( "default", f13_local7 )
		f13_local12:animateToState( "default", f13_local7 )
		f13_local13:animateToState( "default", f13_local7 )
		f13_local14:animateToState( "default", f13_local7 )
		f13_local19:animateToState( "default", f13_local7 )
		f13_local20:animateToState( "default", f13_local7 )
	end
end

local f0_local8 = function ()
	local f14_local0 = RegisterMaterial( "hud_warbird_staticelements" )
	local f14_local1 = RegisterMaterial( "scorestreak_hud_arc_dotted" )
	local f14_local2 = RegisterMaterial( "hud_warbird_reticle_centerdot" )
	local f14_local3 = RegisterMaterial( "hud_warbird_reticle_outerdot" )
	local f14_local4 = RegisterMaterial( "hud_warbird_horizongfx" )
	local f14_local5 = RegisterMaterial( "hud_warbird_centercircle" )
	local f14_local6 = RegisterMaterial( "hud_warbird_centercircle_zoom" )
	local f14_local7 = 400 * RES_CONVERT
	local f14_local8 = 300 * RES_CONVERT
	local f14_local9 = 324 * RES_CONVERT
	local f14_local10 = 548 * RES_CONVERT
	local f14_local11 = f14_local9 * 0.82
	local f14_local12 = f14_local10 * 0.82
	local f14_local13 = 98 * RES_CONVERT
	local f14_local14 = 70 * RES_CONVERT
	local f14_local15 = 260 * RES_CONVERT
	local f14_local16 = 12 * RES_CONVERT
	local f14_local17 = 8 * RES_CONVERT
	local f14_local18 = 25
	local f14_local19 = 15
	local f14_local20 = 300 * RES_CONVERT
	local f14_local21 = 50 * RES_CONVERT
	local f14_local22 = GetPercentageNoZoom()
	return {
		type = "UIElement",
		id = "TramTurretHudWeaponOverlayId",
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
				alpha = 1
			}
		},
		handlers = {
			tramturret_player_refresh = f0_local7
		},
		children = {
			{
				type = "UIStencil",
				id = "TramTurretHudMainOverlayStencilId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -f14_local7 * f14_local22,
						right = f14_local7 * f14_local22,
						top = -f14_local8 * f14_local22,
						bottom = f14_local8 * f14_local22
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -f14_local7,
						right = f14_local7,
						top = -f14_local8,
						bottom = f14_local8
					},
					init = {
						topAnchor = false,
						bottomAnchor = false,
						top = 0,
						bottom = 0
					}
				},
				children = {
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayId",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = -1 * f14_local8 * f14_local22,
								bottom = f14_local8 * f14_local22,
								material = f14_local0,
								alpha = 1
							},
							zoomed = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = -1 * f14_local8,
								bottom = f14_local8
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "TramTurretHudMainOverlayDottedArcId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f14_local9 * f14_local22,
						right = 0.5 * f14_local9 * f14_local22,
						top = -0.5 * f14_local10 * f14_local22,
						bottom = 0.5 * f14_local10 * f14_local22,
						material = f14_local1,
						alpha = 1
					},
					init = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f14_local11 * f14_local22,
						right = 0.5 * f14_local11 * f14_local22,
						top = -0.5 * f14_local12 * f14_local22,
						bottom = 0.5 * f14_local12 * f14_local22,
						zRot = 0
					},
					init_rotate = {
						zRot = 180
					},
					init_fullrotate = {
						zRot = 360
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f14_local9,
						right = 0.5 * f14_local9,
						top = -0.5 * f14_local10,
						bottom = 0.5 * f14_local10
					}
				}
			},
			{
				type = "ScorestreakHUDTimer",
				id = "TramTurretHudMainOverlayTimerId",
				properties = {
					hasADSZoom = true,
					xOffset = 145
				}
			},
			{
				type = "ScorestreakHUDPitchIndicator",
				id = "TramTurretHudMainOverlayPitchLeftId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -f14_local20 * f14_local22,
						width = f14_local21 * f14_local22,
						top = -f14_local8 * f14_local22,
						bottom = f14_local8 * f14_local22,
						alpha = 1
					},
					hidden = {
						alpha = 0
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -f14_local20,
						width = f14_local21,
						top = -f14_local8,
						bottom = f14_local8
					}
				}
			},
			{
				type = "ScorestreakHUDPitchIndicator",
				id = "TramTurretHudMainOverlayPitchRightId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = f14_local20 * f14_local22,
						width = f14_local21 * f14_local22,
						top = -f14_local8 * f14_local22,
						bottom = f14_local8 * f14_local22,
						alpha = 1
					},
					hidden = {
						alpha = 0
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = f14_local20,
						width = f14_local21,
						top = -f14_local8,
						bottom = f14_local8
					}
				}
			},
			{
				type = "UIElement",
				id = "TramTurretHudMainMG",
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
						alpha = 1
					}
				},
				handlers = {},
				children = {
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayCircleId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f14_local13 * f14_local22,
								right = f14_local13 * f14_local22,
								top = -f14_local13 * f14_local22,
								bottom = f14_local13 * f14_local22,
								material = f14_local5,
								alpha = 1,
								scale = 0
							},
							init = {
								scale = -1,
								alpha = 0
							},
							zoomed = {
								alpha = 0
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayCircleZoomId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f14_local14,
								right = f14_local14,
								top = -f14_local14,
								bottom = f14_local14,
								material = f14_local6,
								alpha = 0
							},
							zoomed = {
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayHorizonId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f14_local15 * f14_local22,
								right = f14_local15 * f14_local22,
								top = -f14_local15 * f14_local22,
								bottom = f14_local15 * f14_local22,
								material = f14_local4,
								alpha = 1
							},
							bootup_start = {
								zRot = 60,
								alpha = 0
							},
							bootup_end = {
								zRot = 0,
								alpha = 1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f14_local15,
								right = f14_local15,
								top = -f14_local15,
								bottom = f14_local15
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayCenterDotId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local16,
								right = f14_local16,
								top = -1 * f14_local16,
								bottom = f14_local16,
								material = f14_local2,
								alpha = 1,
								scale = 0
							},
							init = {
								scale = -1,
								alpha = 0
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayOuterDotLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17 - f14_local18,
								right = f14_local17 - f14_local18,
								top = -1 * f14_local17,
								bottom = f14_local17,
								material = f14_local3,
								alpha = 1,
								scale = 0
							},
							init = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = 0,
								bottom = 0,
								alpha = 0,
								scale = -1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17 - f14_local19,
								right = f14_local17 - f14_local19,
								top = -1 * f14_local17,
								bottom = f14_local17
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayOuterDotRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17 + f14_local18,
								right = f14_local17 + f14_local18,
								top = -1 * f14_local17,
								bottom = f14_local17,
								material = f14_local3,
								alpha = 1,
								scale = 0
							},
							init = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = 0,
								bottom = 0,
								alpha = 0,
								scale = -1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17 + f14_local19,
								right = f14_local17 + f14_local19,
								top = -1 * f14_local17,
								bottom = f14_local17
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayOuterDotUpId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17,
								right = f14_local17,
								top = -1 * f14_local17 - f14_local18,
								bottom = f14_local17 - f14_local18,
								material = f14_local3,
								alpha = 1,
								scale = 0
							},
							init = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = 0,
								bottom = 0,
								alpha = 0,
								scale = -1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17,
								right = f14_local17,
								top = -1 * f14_local17 - f14_local19,
								bottom = f14_local17 - f14_local19
							}
						}
					},
					{
						type = "UIImage",
						id = "TramTurretHudMainOverlayOuterDotDownId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17,
								right = f14_local17,
								top = -1 * f14_local17 + f14_local18,
								bottom = f14_local17 + f14_local18,
								material = f14_local3,
								alpha = 1,
								scale = 0
							},
							init = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = 0,
								bottom = 0,
								alpha = 0,
								scale = -1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f14_local17,
								right = f14_local17,
								top = -1 * f14_local17 + f14_local19,
								bottom = f14_local17 + f14_local19
							}
						}
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "TramTurretHudMain", f0_local4 )
LUI.MenuBuilder.registerDef( "TramTurretHudMiscElems", f0_local5 )
LUI.MenuBuilder.registerDef( "TramTurretHudWeaponOverlay", f0_local8 )
LockTable( _M )
