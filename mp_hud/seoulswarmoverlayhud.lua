local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0, f1_arg1 )
	f1_arg0:setEndTime( Game.GetOmnvar( "ui_warbird_countdown" ) )
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	if Game.GetOmnvar( "ui_killstreak_optic" ) == true then
		f2_arg0:setTextLocalize( "@MP_ORBITALSUPPORT_OPT", true )
	else
		f2_arg0:setTextLocalize( "@MP_FLIR", true )
	end
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	f3_arg0:animateToState( math.floor( Game.GetOmnvar( "ui_osp_reload_bitfield" ) / 4 ) % 2 and "active" or "inactive", 0 )
end

function onSwarmHudInit( f4_arg0, f4_arg1 )
	f4_arg0:dispatchEventToChildren( {
		name = "reset_countdown"
	} )
	f4_arg0:dispatchEventToChildren( {
		name = "update_optics"
	} )
	f4_arg0:dispatchEventToChildren( {
		name = "update_rocket_reload"
	} )
end

local f0_local4 = function ()
	return {
		type = "UIElement",
		id = "seoulSwarmOverlayDefId",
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
			init_overlay = onSwarmHudInit
		},
		children = {
			{
				type = "ScorestreakHUDVignette",
				id = "SwarmVignette"
			},
			{
				type = "seoulSwarmOwnerHudElems"
			},
			{
				type = "StreakHudStaticOverlay"
			},
			{
				type = "UITimer",
				id = "SwarmRefreshTimer",
				properties = {
					event = {
						name = "swarm_player_refresh"
					},
					group = "hud",
					interval = 20
				}
			}
		}
	}
end

local f0_local5 = function ( f6_arg0, f6_arg1 )
	local f6_local0 = f6_arg1.playerIsZoomingIn or false
	local f6_local1 = f6_arg1.zoomTime or 0
	if f6_local0 then
		f6_arg0:animateToState( "zoomed", f6_local1 )
	else
		f6_arg0:animateToState( "default", f6_local1 )
	end
end

local f0_local6 = function ( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg0.playerADS or 0
	local f7_local1 = f7_arg0.playerIsZoomingIn or false
	local f7_local2 = f7_arg0.playerIsZoomingOut or false
	local f7_local3 = Game.PlayerADS( 1 )
	local f7_local4 = f7_local0 < f7_local3
	local f7_local5 = f7_local3 < f7_local0
	if f7_arg0.properties.isBooting == true then
		return 
	end
	f7_arg0.playerADS = f7_local3
	f7_arg0.playerIsZoomingIn = f7_local4
	f7_arg0.playerIsZoomingOut = f7_local5
	f7_arg0:dispatchEventToChildren( {
		name = "set_pitch",
		playerADS = 0
	} )
	if not (f7_local3 ~= 1 or f7_local0 == 1) or f7_local3 == 0 and f7_local0 ~= 0 then
		f7_arg0:dispatchEventToChildren( {
			name = "timer_animate",
			playerIsZoomingIn = f7_local4
		} )
	end
	if f7_local0 == f7_local3 or f7_local1 == f7_local4 and f7_local2 == f7_local5 then
		return 
	end
	local f7_local6 = f7_local3
	if f7_local4 then
		f7_local6 = 1 - f7_local3
	end
	f7_arg0:dispatchEventToChildren( {
		name = "ads_zoom",
		zoomTime = 125 * f7_local6,
		playerIsZoomingIn = f7_local4,
		dispatchChildren = true
	} )
end

local f0_local7 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = 866.67
	f8_arg0.properties.isBooting = true
	f8_arg0:dispatchEventToChildren( {
		name = "bootup_overlay",
		bootupTime = f8_local0,
		dispatchChildren = true
	} )
	f8_arg0:registerEventHandler( "bootup_complete", function ( element, event )
		element.properties.isBooting = false
	end )
	f8_arg0:addElement( LUI.UITimer.new( f8_local0, {
		name = "bootup_complete"
	}, nil, true, f8_arg0, false ) )
end

local f0_local8 = function ()
	local f10_local0 = 418
	local f10_local1 = 360 / 110 * f10_local0
	local f10_local2 = RegisterMaterial( "scorestreak_hud_compass" )
	local f10_local3 = RegisterMaterial( "scorestreak_hud_dotted_background" )
	local f10_local4 = RegisterMaterial( "scorestreak_hud_arrow_sm" )
	local f10_local5 = RegisterMaterial( "mtl_osp_hud_inner_compass" )
	local f10_local6 = RegisterMaterial( "scorestreak_hud_arc_ticked" )
	local f10_local7 = RegisterMaterial( "mtl_osp_hud_outer_ring" )
	local f10_local8 = RegisterMaterial( "mtl_osp_hud_outer_ring_bottom" )
	local f10_local9 = RegisterMaterial( "mtl_osp_hud_outer_ring_lines" )
	local f10_local10 = RegisterMaterial( "scorestreak_hud_arc_dotted" )
	local f10_local11 = RegisterMaterial( "mtl_osp_hud_horizon_dots" )
	local f10_local12 = RegisterMaterial( "mtl_osp_hud_timer_bracket" )
	local f10_local13 = RegisterMaterial( "scorestreak_hud_pitch_bracket" )
	local f10_local14 = Engine.Localize( "@KILLSTREAKS_TIME_LEFT" )
	local f10_local15 = CoD.TextSettings.BodyFontSmall
	local f10_local16 = 200
	local f10_local17, f10_local18, f10_local19, f10_local20 = GetTextDimensions( f10_local14, f10_local15.Font, f10_local15.Height )
	return {
		type = "UIElement",
		id = "seoulSwarmOwnerHudElemsId",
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
			init_overlay = f0_local7,
			swarm_player_refresh = f0_local6
		},
		children = {
			{
				type = "UIElement",
				id = "SwarmOwnerButtonPromptBootupId",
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
						alpha = 0,
						hideInKillcam = true
					},
					active = {
						alpha = 1,
						hideInKillcam = true
					},
					inactive = {
						alpha = 0,
						hideInKillcam = true
					}
				},
				handlers = {
					bootup_overlay = function ( f11_arg0, f11_arg1 )
						local f11_local0 = f11_arg1.bootupTime
						local f11_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.42 * f11_local0
							},
							{
								"active",
								0.38 * f11_local0
							}
						} )
						f11_local1( f11_arg0 )
					end
					
				},
				children = {
					{
						type = "UIText",
						id = "SwarmFLIRTextId",
						properties = {
							text = Engine.Localize( "@MP_FLIR" ),
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								left = 127,
								right = 0,
								top = 125,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.ButtonPrompt
							}
						},
						handlers = {
							update_optics = f0_local2,
							omnvar_update = {
								ui_killstreak_optic = f0_local2
							},
							button_config_updated = function ( f12_arg0, f12_arg1 )
								f12_arg0:setText( Engine.Localize( "@MP_FLIR" ) )
							end
							
						}
					},
					{
						type = "UIText",
						id = "SwarmZoomButtonTextId",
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
								right = 0,
								bottom = -f0_local0,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.ButtonPrompt
							}
						},
						handlers = {
							button_config_updated = function ( f13_arg0, f13_arg1 )
								f13_arg0:setText( Engine.Localize( "@MP_ZOOM" ) )
							end
							
						}
					},
					{
						type = "UIText",
						id = "SwarmFireButtonTextId",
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
								left = 0,
								right = -127,
								bottom = -f0_local0,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Right,
								glow = Scorestreaks.GlowColor.ButtonPrompt
							}
						},
						handlers = {
							button_config_updated = function ( f14_arg0, f14_arg1 )
								f14_arg0:setText( Engine.Localize( "@MP_FIRE" ) )
							end
							
						}
					},
					{
						type = "UIText",
						id = "SwarmExitTextId",
						properties = {
							text = Engine.Localize( "@KILLSTREAKS_EXIT" ),
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = true,
								left = -90,
								width = 180,
								bottom = -f0_local0,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Center,
								glow = Scorestreaks.GlowColor.ButtonPrompt
							}
						},
						handlers = {
							button_config_updated = function ( f15_arg0, f15_arg1 )
								f15_arg0:setText( Engine.Localize( "@KILLSTREAKS_EXIT" ) )
							end
							
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerInnerCompassId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -170,
						width = 340,
						top = -166,
						height = 332,
						material = f10_local5,
						zRot = 0,
						scale = 0,
						hideInKillcam = true
					},
					init = {
						zRot = 90,
						scale = -0.1
					},
					bootup_rotate = {
						zRot = 0,
						scale = -0.1
					}
				},
				handlers = {
					bootup_overlay = function ( f16_arg0, f16_arg1 )
						local f16_local0 = f16_arg1.bootupTime
						local f16_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"bootup_rotate",
								0.38 * f16_local0
							},
							{
								"default",
								0.23 * f16_local0
							}
						} )
						f16_local1( f16_arg0 )
					end
					
				}
			},
			{
				type = "UIStencil",
				id = "SwarmTimerBracketStencilId",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						left = 0,
						right = 0,
						top = -147,
						height = 294,
						hideInKillcam = true
					},
					init = {
						topAnchor = false,
						bottomAnchor = false,
						top = 0,
						height = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f17_arg0, f17_arg1 )
						local f17_local0 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"default",
								0.38 * f17_arg1.bootupTime
							}
						} )
						f17_local0( f17_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "SwarmOwnerTimerBracketLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -100,
								width = 85,
								top = -147,
								height = 294,
								material = f10_local12,
								zRot = 180
							}
						}
					},
					{
						type = "ScorestreakHUDTimer",
						id = "SwarmOwnerTimerId",
						properties = {
							xOffset = 145
						}
					},
					{
						type = "UIImage",
						id = "SwarmOwnerTimerBracketRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 100,
								width = 85,
								top = -147,
								height = 294,
								material = f10_local12
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "SwarmOuterCompassStencilId",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						left = 0,
						right = 0,
						top = -153,
						height = 306,
						hideInKillcam = true
					},
					init = {
						topAnchor = false,
						bottomAnchor = false,
						top = 0,
						height = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f18_arg0, f18_arg1 )
						local f18_local0 = f18_arg1.bootupTime
						local f18_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"init",
								0.23 * f18_local0
							},
							{
								"default",
								0.31 * f18_local0
							}
						} )
						f18_local1( f18_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "SwarmOwnerOuterCompassLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -110,
								width = 90,
								top = -153,
								height = 306,
								material = f10_local6
							}
						}
					},
					{
						type = "UIImage",
						id = "SwarmOwnerOuterCompassRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 110,
								width = 90,
								top = -153,
								height = 306,
								material = f10_local6,
								zRot = 180
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerDottedLinesId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -108,
						width = 216,
						top = -183,
						height = 366,
						material = f10_local10,
						zRot = 0,
						scale = 0
					},
					init = {
						zRot = -90,
						scale = -0.1
					},
					bootup_rotate = {
						zRot = 0,
						scale = -0.1
					}
				},
				handlers = {
					bootup_overlay = function ( f19_arg0, f19_arg1 )
						local f19_local0 = f19_arg1.bootupTime
						local f19_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"bootup_rotate",
								0.38 * f19_local0
							},
							{
								"default",
								0.23 * f19_local0
							}
						} )
						f19_local1( f19_arg0 )
					end
					
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketsReloadBgId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -73,
						width = 224 * RES_CONVERT,
						top = -237,
						height = 64 * RES_CONVERT,
						material = f10_local3,
						color = Colors.red,
						alpha = 0,
						hideInKillcam = true
					},
					active = {
						alpha = 1
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					update_rocket_reload = f0_local3,
					omnvar_update = {
						ui_osp_reload_bitfield = f0_local3
					}
				},
				children = {
					{
						type = "UIText",
						id = "SwarmOwnerRocketReloadTextId",
						properties = {
							text = Engine.Localize( "@MP_RELOAD_ORBITALSUPPORT" ),
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = -0.5 * CoD.TextSettings.BodyFontSmall.Height,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								color = Colors.red,
								alignment = LUI.Alignment.Center
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "SwarmOuterRingStencilId",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						left = 0,
						right = 0,
						bottom = 221,
						height = 376
					},
					init = {
						topAnchor = false,
						bottomAnchor = false,
						bottom = 221,
						height = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f20_arg0, f20_arg1 )
						local f20_local0 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"default",
								0.38 * f20_arg1.bootupTime
							}
						} )
						f20_local0( f20_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "SwarmOwnerOuterRingId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = true,
								left = -224,
								width = 448,
								bottom = 0,
								height = 376,
								material = f10_local7
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "SwarmOuterRingBottomStencilId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = -47,
						width = 94,
						top = 0,
						bottom = 0
					},
					init = {
						leftAnchor = false,
						rightAnchor = false,
						left = 0,
						width = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f21_arg0, f21_arg1 )
						local f21_local0 = f21_arg1.bootupTime
						local f21_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"init",
								0.38 * f21_local0
							},
							{
								"default",
								0.23 * f21_local0
							}
						} )
						f21_local1( f21_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "SwarmOwnerOuterRingBottomId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -47,
								width = 94,
								top = 211,
								height = 16,
								material = f10_local8
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "SwarmOwnerOuterInfoBootupId",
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
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f22_arg0, f22_arg1 )
						local f22_local0 = f22_arg1.bootupTime
						local f22_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.31 * f22_local0
							},
							{
								"active",
								0.35 * f22_local0
							}
						} )
						f22_local1( f22_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "SwarmOwnerOuterRingLinesLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -177,
								right = -321,
								top = -108,
								height = 114,
								material = f10_local9
							}
						}
					},
					{
						type = "UIText",
						id = "DroneSwarmTextId",
						properties = {
							text = Engine.Localize( "@MP_SEOUL2_MAP_KILLSTREAK" ),
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -200,
								width = 200,
								top = -120,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Right,
								glow = Scorestreaks.GlowColor.InfoText
							}
						}
					},
					{
						type = "UIImage",
						id = "SwarmOwnerOuterRingLinesRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 177,
								width = 144,
								top = -108,
								height = 114,
								material = f10_local9
							}
						}
					},
					{
						type = "UIText",
						id = "SwarmTimeLeftTextId",
						properties = {
							text = f10_local14,
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = f10_local16,
								width = 200,
								top = -120,
								height = f10_local15.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.InfoText,
								hideInKillcam = true
							}
						}
					},
					{
						type = "UICountdown",
						id = "SwarmTimeLeftCountdownTimerId",
						properties = {
							text = ""
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = f10_local16 + f10_local19 - f10_local17 + 11,
								width = 200,
								top = -120,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.InfoText,
								hideInKillcam = true
							}
						},
						handlers = {
							reset_countdown = f0_local1,
							omnvar_update = {
								ui_warbird_countdown = f0_local1
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerHorizonDotsLeftId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -400,
						width = 64,
						top = -5,
						height = 10,
						material = f10_local11
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerHorizonDotsRightId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 400,
						width = 64,
						top = -5,
						height = 10,
						material = f10_local11
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerPitchArrowLeftId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -460,
						width = 18,
						top = -7,
						height = 14,
						material = f10_local4,
						zRot = 90,
						hideInKillcam = true
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerPitchArrowRightId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 460,
						width = 18,
						top = -7,
						height = 14,
						material = f10_local4,
						zRot = 270,
						hideInKillcam = true
					}
				}
			},
			{
				type = "UIStencil",
				id = "SwarmPitchStencilId",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						left = 0,
						right = 0,
						top = -191,
						height = 382,
						hideInKillcam = true
					},
					init = {
						topAnchor = false,
						bottomAnchor = false,
						top = 0,
						height = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f23_arg0, f23_arg1 )
						local f23_local0 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"default",
								0.42 * f23_arg1.bootupTime
							}
						} )
						f23_local0( f23_arg0 )
					end
					
				},
				children = {
					{
						type = "ScorestreakHUDPitchIndicator",
						id = "SwarmOwnerPitchLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -480,
								width = 50,
								top = -170,
								height = 340
							}
						}
					},
					{
						type = "ScorestreakHUDPitchIndicator",
						id = "SwarmOwnerPitchRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 480,
								width = 50,
								top = -170,
								height = 340
							}
						}
					},
					{
						type = "UIImage",
						id = "SwarmOwnerPitchBracketLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -530,
								width = 24,
								top = -191,
								height = 382,
								material = f10_local13,
								zRot = 180
							}
						}
					},
					{
						type = "UIImage",
						id = "SwarmOwnerPitchBracketRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 530,
								width = 24,
								top = -191,
								height = 382,
								material = f10_local13
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "SwarmCompassStencilId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -0.5 * f10_local0,
						width = f10_local0,
						top = 70,
						height = 50,
						hideInKillcam = true
					},
					init = {
						leftAnchor = false,
						rightAnchor = false,
						left = 0,
						width = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f24_arg0, f24_arg1 )
						local f24_local0 = f24_arg1.bootupTime
						local f24_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"init",
								0.42 * f24_local0
							},
							{
								"default",
								0.35 * f24_local0
							}
						} )
						f24_local1( f24_arg0 )
					end
					
				},
				children = {
					{
						type = "UICompass",
						id = "SwarmCompassId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = true,
								bottomAnchor = false,
								left = -0.5 * f10_local1,
								width = f10_local1,
								top = 0,
								height = 32,
								material = f10_local2,
								alpha = 1
							}
						},
						children = {
							{
								type = "UIImage",
								id = "SwarmOwnerCompassArrowId",
								states = {
									default = {
										leftAnchor = false,
										rightAnchor = false,
										topAnchor = false,
										bottomAnchor = true,
										left = -9,
										width = 18,
										top = 0,
										height = 13,
										material = f10_local4
									}
								}
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "SwarmOwnerReticleBootupId",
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
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f25_arg0, f25_arg1 )
						local f25_local0 = f25_arg1.bootupTime
						local f25_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.58 * f25_local0
							},
							{
								"active",
								0.42 * f25_local0
							}
						} )
						f25_local1( f25_arg0 )
					end
					
				},
				children = {
					{
						type = "seoulSwarmWeaponRocketTurret"
					}
				}
			},
			{
				type = "ScorestreakHUDPrimaryPlayerInfo",
				id = "SwarmOwnerPrimaryPlayerInfo",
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
						alpha = 0,
						hideInKillcam = true
					},
					active = {
						alpha = 1,
						hideInKillcam = true
					}
				},
				handlers = {
					init_overlay = function ( f26_arg0, f26_arg1 )
						if f26_arg1.value == 2 then
							f26_arg0:animateToState( "active", 0 )
						else
							f26_arg0:animateToState( "default", 0 )
						end
					end
					
				}
			}
		}
	}
end

local f0_local9 = function ()
	local f27_local0 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f27_local1 = RegisterMaterial( "mtl_osp_rockets_hud_reticle_diamond" )
	local f27_local2 = RegisterMaterial( "mtl_osp_rockets_hud_bracket" )
	local f27_local3 = RegisterMaterial( "scorestreak_hud_doublearrow" )
	local f27_local4 = RegisterMaterial( "mtl_osp_rockets_hud_side_icon" )
	return {
		type = "UIElement",
		id = "SwarmOwnerRocketReticleId",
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
				id = "SwarmOwnerRocketReticleDotId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -5,
						width = 10,
						top = -5,
						height = 10,
						material = f27_local0
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketReticleDiamondId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -18,
						width = 36,
						top = -18,
						height = 36,
						material = f27_local1
					}
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketDoubleArrowsTopId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -33,
						width = 66,
						bottom = -90,
						height = 53,
						material = f27_local3
					},
					zoomed = {
						topAnchor = false,
						bottomAnchor = false,
						bottom = -25,
						height = 53
					}
				},
				handlers = {
					ads_zoom = f0_local5
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketDoubleArrowsBottomId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -33,
						width = 66,
						top = 90,
						height = 53,
						material = f27_local3,
						zRot = 180
					},
					zoomed = {
						topAnchor = false,
						bottomAnchor = false,
						top = 25,
						height = 53
					}
				},
				handlers = {
					ads_zoom = f0_local5
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketBracketLeftId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -100,
						width = 21,
						top = -33,
						height = 66,
						material = f27_local2,
						zRot = 180
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						right = -30,
						width = 21
					}
				},
				handlers = {
					ads_zoom = f0_local5
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketBracketRightId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 100,
						width = 21,
						top = -33,
						height = 66,
						material = f27_local2
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						left = 30,
						width = 21
					}
				},
				handlers = {
					ads_zoom = f0_local5
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketReticleSideIconLeftId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -300,
						width = 75,
						top = -33,
						height = 66,
						material = f27_local4
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						right = -320,
						width = 75
					}
				},
				handlers = {
					ads_zoom = f0_local5
				}
			},
			{
				type = "UIImage",
				id = "SwarmOwnerRocketReticleSideIconRightId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 300,
						width = 75,
						top = -33,
						height = 66,
						material = f27_local4,
						zRot = 180
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						left = 320,
						width = 75
					}
				},
				handlers = {
					ads_zoom = f0_local5
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "seoulSwarmOverlayDef", f0_local4 )
LUI.MenuBuilder.registerDef( "seoulSwarmOwnerHudElems", f0_local8 )
LUI.MenuBuilder.registerDef( "seoulSwarmWeaponRocketTurret", f0_local9 )
LockTable( _M )
