local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 0
f0_local1 = 1
f0_local2 = 3
local f0_local3 = 4
local f0_local4 = 1
local f0_local5 = 2
local f0_local6 = 3
local f0_local7 = 45
local f0_local8 = function ( f1_arg0, f1_arg1 )
	if f1_arg1.value == true then
		f1_arg0:animateToState( "active", 0 )
	elseif f1_arg1.value == false then
		f1_arg0:animateToState( "default", 0 )
	end
end

local f0_local9 = function ( f2_arg0, f2_arg1 )
	if f2_arg1.value == true then
		f2_arg0:animateToState( "active", 0 )
	elseif f2_arg1.value == false then
		f2_arg0:animateToState( "default", 0 )
	end
end

local f0_local10 = function ( f3_arg0, f3_arg1 )
	f3_arg0:setEndTime( Game.GetOmnvar( "ui_warbird_countdown" ) )
end

local f0_local11 = function ( f4_arg0, f4_arg1 )
	f4_arg0:dispatchEventToChildren( {
		name = "switch_reticle",
		weapon = f4_arg1.value
	} )
end

local f0_local12 = function ( f5_arg0, f5_arg1 )
	if Game.GetOmnvar( "ui_killstreak_optic" ) == true then
		f5_arg0:setTextLocalize( "@MP_ORBITALSUPPORT_OPT", true )
	else
		f5_arg0:setTextLocalize( "@MP_FLIR", true )
	end
end

local f0_local13 = function ( f6_arg0, f6_arg1 )
	f6_arg0:animateToState( math.floor( Game.GetOmnvar( "ui_osp_reload_bitfield" ) / 1 ) % 2 and "active" or "inactive", 0 )
end

local f0_local14 = function ( f7_arg0, f7_arg1 )
	f7_arg0:animateToState( math.floor( Game.GetOmnvar( "ui_osp_reload_bitfield" ) / 4 ) % 2 and "active" or "inactive", 0 )
end

local f0_local15 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = Game.GetOmnvar( "ui_osp_rockets" )
	f8_arg0:setText( "x " .. f8_local0 )
	if f8_local0 > 0 then
		f8_arg0:animateToState( "default" )
	else
		f8_arg0:animateToState( "hidden" )
	end
end

local f0_local16 = function ( f9_arg0, f9_arg1 )
	f9_arg0:animateToState( math.floor( Game.GetOmnvar( "ui_osp_reload_bitfield" ) / 2 ) % 2 and "active" or "inactive", 0 )
end

local f0_local17 = function ( f10_arg0, f10_arg1 )
	if Game.GetOmnvar( "ui_warbird_flares" ) == 3 == true then
		f10_arg0:animateToState( "active", 0 )
	else
		f10_arg0:animateToState( "inactive", 0 )
	end
end

local f0_local18 = function ( f11_arg0, f11_arg1 )
	local f11_local0
	if Game.GetOmnvar( "ui_warbird_flares" ) ~= 1 and Game.GetOmnvar( "ui_warbird_flares" ) ~= 2 then
		f11_local0 = false
	else
		f11_local0 = true
	end
	if f11_local0 == true then
		f11_arg0:animateToState( "active", 0 )
	else
		f11_arg0:animateToState( "inactive", 0 )
	end
end

local f0_local19 = function ( f12_arg0, f12_arg1, f12_arg2, f12_arg3 )
	local f12_local0 = Game.GetOmnvar( "ui_warbird_flares" )
	if f12_local0 == 1 then
		CoD.SetMaterial( f12_arg0, f12_arg2 )
	elseif f12_local0 == 2 then
		CoD.SetMaterial( f12_arg0, f12_arg2 )
	else
		CoD.SetMaterial( f12_arg0, f12_arg3 )
	end
end

local f0_local20 = function ( f13_arg0, f13_arg1, f13_arg2, f13_arg3 )
	local f13_local0 = Game.GetOmnvar( "ui_warbird_flares" )
	if f13_local0 == 1 then
		CoD.SetMaterial( f13_arg0, f13_arg3 )
	elseif f13_local0 == 2 then
		CoD.SetMaterial( f13_arg0, f13_arg2 )
	else
		CoD.SetMaterial( f13_arg0, f13_arg3 )
	end
end

function onOSPHudInit( f14_arg0, f14_arg1 )
	f14_arg0:dispatchEventToChildren( {
		name = "reset_countdown"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_optics"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_big_reload"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_rocket_reload"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_rocket_count"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_medium_reload"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_threat"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_counter_deployed"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_flare_1"
	} )
	f14_arg0:dispatchEventToChildren( {
		name = "update_flare_2"
	} )
	f0_local11( f14_arg0, {
		value = Game.GetOmnvar( "ui_osp_weapon" )
	} )
end

local f0_local21 = function ()
	return {
		type = "UIElement",
		id = "OSPHudMainId",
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
			init_overlay = onOSPHudInit
		},
		children = {
			{
				type = "ScorestreakHUDVignette",
				id = "OSPVignette"
			},
			{
				type = "OSPOwnerHudElems"
			},
			{
				type = "StreakHudStaticOverlay"
			},
			{
				type = "UITimer",
				id = "OSPRefreshTimer",
				properties = {
					event = {
						name = "osp_player_refresh"
					},
					group = "hud",
					interval = 20
				}
			}
		}
	}
end

local f0_local22 = function ( f16_arg0, f16_arg1 )
	local f16_local0 = f16_arg1.playerIsZoomingIn or false
	local f16_local1 = f16_arg1.zoomTime or 0
	if f16_local0 then
		f16_arg0:animateToState( "zoomed", f16_local1 )
	else
		f16_arg0:animateToState( "default", f16_local1 )
	end
end

local f0_local23 = function ( f17_arg0, f17_arg1 )
	local f17_local0 = f17_arg0.playerADS or 0
	local f17_local1 = f17_arg0.playerIsZoomingIn or false
	local f17_local2 = f17_arg0.playerIsZoomingOut or false
	local f17_local3 = Game.PlayerADS( 1 )
	local f17_local4 = f17_local0 < f17_local3
	local f17_local5 = f17_local3 < f17_local0
	if f17_arg0.properties.isBooting == true then
		return 
	end
	f17_arg0.playerADS = f17_local3
	f17_arg0.playerIsZoomingIn = f17_local4
	f17_arg0.playerIsZoomingOut = f17_local5
	f17_arg0:dispatchEventToChildren( {
		name = "set_pitch",
		playerADS = 0
	} )
	if not (f17_local3 ~= 1 or f17_local0 == 1) or f17_local3 == 0 and f17_local0 ~= 0 then
		f17_arg0:dispatchEventToChildren( {
			name = "timer_animate",
			playerIsZoomingIn = f17_local4
		} )
	end
	if f17_local0 == f17_local3 or f17_local1 == f17_local4 and f17_local2 == f17_local5 then
		return 
	end
	local f17_local6 = f17_local3
	if f17_local4 then
		f17_local6 = 1 - f17_local3
	end
	f17_arg0:dispatchEventToChildren( {
		name = "ads_zoom",
		zoomTime = 125 * f17_local6,
		playerIsZoomingIn = f17_local4,
		dispatchChildren = true
	} )
end

local f0_local24 = function ( f18_arg0, f18_arg1 )
	local f18_local0 = 866.67
	f18_arg0.properties.isBooting = true
	f18_arg0:dispatchEventToChildren( {
		name = "bootup_overlay",
		bootupTime = f18_local0,
		dispatchChildren = true
	} )
	f18_arg0:registerEventHandler( "bootup_complete", function ( element, event )
		element.properties.isBooting = false
	end )
	f18_arg0:addElement( LUI.UITimer.new( f18_local0, {
		name = "bootup_complete"
	}, nil, true, f18_arg0, false ) )
end

local f0_local25 = function ()
	local f20_local0 = 418
	local f20_local1 = 360 / 110 * f20_local0
	local f20_local2 = RegisterMaterial( "scorestreak_hud_compass" )
	local f20_local3 = RegisterMaterial( "scorestreak_hud_dotted_background" )
	local f20_local4 = RegisterMaterial( "scorestreak_hud_arrow_sm" )
	local f20_local5 = RegisterMaterial( "mtl_osp_hud_activeweapon_icon" )
	local f20_local6 = RegisterMaterial( "scorestreak_hud_icon_missile" )
	local f20_local7 = RegisterMaterial( "mtl_osp_hud_rockets_icon" )
	local f20_local8 = RegisterMaterial( "mtl_osp_hud_mgturret_icon" )
	local f20_local9 = RegisterMaterial( "mtl_osp_hud_flare_icon" )
	local f20_local10 = RegisterMaterial( "mtl_osp_hud_flare_no1blue" )
	local f20_local11 = RegisterMaterial( "mtl_osp_hud_flare_no1white" )
	local f20_local12 = RegisterMaterial( "mtl_osp_hud_flare_no2blue" )
	local f20_local13 = RegisterMaterial( "mtl_osp_hud_flare_no2white" )
	local f20_local14 = RegisterMaterial( "mtl_osp_hud_inner_compass" )
	local f20_local15 = RegisterMaterial( "scorestreak_hud_arc_ticked" )
	local f20_local16 = RegisterMaterial( "mtl_osp_hud_outer_ring" )
	local f20_local17 = RegisterMaterial( "mtl_osp_hud_outer_ring_bottom" )
	local f20_local18 = RegisterMaterial( "mtl_osp_hud_outer_ring_lines" )
	local f20_local19 = RegisterMaterial( "scorestreak_hud_arc_dotted" )
	local f20_local20 = RegisterMaterial( "mtl_osp_hud_horizon_dots" )
	local f20_local21 = RegisterMaterial( "mtl_osp_hud_timer_bracket" )
	local f20_local22 = RegisterMaterial( "scorestreak_hud_pitch_bracket" )
	local f20_local23 = Engine.Localize( "@KILLSTREAKS_TIME_LEFT" )
	local f20_local24 = CoD.TextSettings.BodyFontSmall
	local f20_local25 = 215
	local f20_local26, f20_local27, f20_local28, f20_local29 = GetTextDimensions( f20_local23, f20_local24.Font, f20_local24.Height )
	local f20_local30 = f20_local28 - f20_local26
	local f20_local31 = 84 * RES_CONVERT
	local f20_local32 = 32 * RES_CONVERT
	local f20_local33 = 48 * RES_CONVERT
	local f20_local34 = 48 * RES_CONVERT
	local f20_local35 = 48 * RES_CONVERT
	local f20_local36 = 48 * RES_CONVERT
	local f20_local37 = 224 * RES_CONVERT
	local f20_local38 = 64 * RES_CONVERT
	return {
		type = "UIElement",
		id = "OSPOwnerHudElemsId",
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
			init_overlay = f0_local24,
			osp_player_refresh = f0_local23,
			omnvar_update = {
				ui_osp_weapon = f0_local11
			}
		},
		children = {
			{
				type = "UIElement",
				id = "OSPOwnerButtonPromptBootupId",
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
					bootup_overlay = function ( f21_arg0, f21_arg1 )
						local f21_local0 = f21_arg1.bootupTime
						local f21_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.42 * f21_local0
							},
							{
								"active",
								0.38 * f21_local0
							}
						} )
						f21_local1( f21_arg0 )
					end
					
				},
				children = {
					{
						type = "UIText",
						id = "OSPFLIRTextId",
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
								glow = Scorestreaks.GlowColor.ButtonPrompt,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						},
						handlers = {
							update_optics = f0_local12,
							omnvar_update = {
								ui_killstreak_optic = f0_local12
							},
							button_config_updated = function ( f22_arg0, f22_arg1 )
								f22_arg0:setText( Engine.Localize( "@MP_FLIR" ) )
							end
							
						}
					},
					{
						type = "UIText",
						id = "OSPZoomButtonTextId",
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
								bottom = -f0_local7,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.ButtonPrompt,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						},
						handlers = {
							button_config_updated = function ( f23_arg0, f23_arg1 )
								f23_arg0:setText( Engine.Localize( "@MP_ZOOM" ) )
							end
							
						}
					},
					{
						type = "UIText",
						id = "OSPFireButtonTextId",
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
								bottom = -f0_local7,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Right,
								glow = Scorestreaks.GlowColor.ButtonPrompt,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						},
						handlers = {
							button_config_updated = function ( f24_arg0, f24_arg1 )
								f24_arg0:setText( Engine.Localize( "@MP_FIRE" ) )
							end
							
						}
					},
					{
						type = "UIText",
						id = "OSPExitTextId",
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
								bottom = -f0_local7,
								height = CoD.TextSettings.TitleFontSmall.Height,
								font = CoD.TextSettings.TitleFontSmall.Font,
								alignment = LUI.Alignment.Center,
								glow = Scorestreaks.GlowColor.ButtonPrompt,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						},
						handlers = {
							button_config_updated = function ( f25_arg0, f25_arg1 )
								f25_arg0:setText( Engine.Localize( "@KILLSTREAKS_EXIT" ) )
							end
							
						},
						children = {
							{
								type = "UIText",
								id = "OSPOwnerSwitchTextId",
								properties = {
									text = Engine.Localize( "@MP_SWITCH_ORBITALSUPPORT" ),
									textStyle = CoD.TextStyle.ForceUpperCase
								},
								states = {
									default = {
										leftAnchor = false,
										rightAnchor = true,
										topAnchor = false,
										bottomAnchor = true,
										left = 0,
										width = 300,
										bottom = 0,
										height = CoD.TextSettings.TitleFontSmall.Height,
										font = CoD.TextSettings.TitleFontSmall.Font,
										alignment = LUI.Alignment.Left,
										glow = Scorestreaks.GlowColor.ButtonPrompt,
										alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
									},
									hidden = {
										alpha = 0
									}
								},
								handlers = {
									button_config_updated = function ( f26_arg0, f26_arg1 )
										f26_arg0:setText( Engine.Localize( "@MP_SWITCH_ORBITALSUPPORT" ) )
									end
									,
									init_overlay = function ( f27_arg0, f27_arg1 )
										local f27_local0 = Game.GetOmnvar( "ui_osp_avail_weapons" )
										if not hasbit( f27_local0, bit( f0_local5 ) ) and not hasbit( f27_local0, bit( f0_local6 ) ) then
											f27_arg0:animateToState( "hidden", 0 )
										else
											f27_arg0:animateToState( "default", 0 )
										end
									end
									
								}
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerInnerCompassId",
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
						material = f20_local14,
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
					bootup_overlay = function ( f28_arg0, f28_arg1 )
						local f28_local0 = f28_arg1.bootupTime
						local f28_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"bootup_rotate",
								0.38 * f28_local0
							},
							{
								"default",
								0.23 * f28_local0
							}
						} )
						f28_local1( f28_arg0 )
					end
					
				}
			},
			{
				type = "UIStencil",
				id = "OSPTimerBracketStencilId",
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
					bootup_overlay = function ( f29_arg0, f29_arg1 )
						local f29_local0 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"default",
								0.38 * f29_arg1.bootupTime
							}
						} )
						f29_local0( f29_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerTimerBracketLeftId",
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
								material = f20_local21,
								zRot = 180
							}
						}
					},
					{
						type = "ScorestreakHUDTimer",
						id = "OSPOwnerTimerId",
						properties = {
							xOffset = 145
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerTimerBracketRightId",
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
								material = f20_local21
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "OSPOuterCompassStencilId",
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
					bootup_overlay = function ( f30_arg0, f30_arg1 )
						local f30_local0 = f30_arg1.bootupTime
						local f30_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"init",
								0.23 * f30_local0
							},
							{
								"default",
								0.31 * f30_local0
							}
						} )
						f30_local1( f30_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerOuterCompassLeftId",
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
								material = f20_local15
							}
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerOuterCompassRightId",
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
								material = f20_local15,
								zRot = 180
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerDottedLinesId",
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
						material = f20_local19,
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
					bootup_overlay = function ( f31_arg0, f31_arg1 )
						local f31_local0 = f31_arg1.bootupTime
						local f31_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"bootup_rotate",
								0.38 * f31_local0
							},
							{
								"default",
								0.23 * f31_local0
							}
						} )
						f31_local1( f31_arg0 )
					end
					
				}
			},
			{
				type = "UIImage",
				id = "OSPOwner105MMReloadBgId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 64,
						width = f20_local37,
						top = -235,
						height = f20_local38,
						material = f20_local3,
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
					update_big_reload = f0_local13,
					omnvar_update = {
						ui_osp_reload_bitfield = f0_local13
					}
				},
				children = {
					{
						type = "UIText",
						id = "OSPOwner105MMReloadTextId",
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
				type = "UIElement",
				id = "OSPOwner105MMIconArrowBootupId",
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
						alpha = 1
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f32_arg0, f32_arg1 )
						local f32_local0 = f32_arg1.bootupTime
						local f32_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.69 * f32_local0
							},
							{
								"active",
								0.04 * f32_local0
							}
						} )
						f32_local1( f32_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwner105MMIconArrowId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 95,
								width = 24,
								top = -180,
								height = 22,
								material = f20_local5,
								zRot = 330,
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
							switch_reticle = function ( f33_arg0, f33_arg1 )
								local f33_local0 = f33_arg1.weapon
								if not hasbit( Game.GetOmnvar( "ui_osp_avail_weapons" ), bit( f0_local5 ) ) then
									f33_arg0:animateToState( "default", 0 )
								elseif f33_local0 == f0_local0 then
									f33_arg0:animateToState( "active", 0 )
								else
									f33_arg0:animateToState( "inactive", 0 )
								end
							end
							
						}
					},
					{
						type = "UIImage",
						id = "OSPOwner105MMIconId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 90,
								width = 120 * RES_CONVERT,
								top = -200,
								height = 36 * RES_CONVERT,
								material = f20_local6,
								alpha = 0
							},
							active = {
								alpha = 1
							},
							inactive = {
								alpha = 0.5
							}
						},
						handlers = {
							switch_reticle = function ( f34_arg0, f34_arg1 )
								local f34_local0 = f34_arg1.weapon
								if not hasbit( Game.GetOmnvar( "ui_osp_avail_weapons" ), bit( f0_local5 ) ) then
									f34_arg0:animateToState( "default", 0 )
								elseif f34_local0 == f0_local0 then
									f34_arg0:animateToState( "active", 0 )
								else
									f34_arg0:animateToState( "inactive", 0 )
								end
							end
							
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketsReloadBgId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -69,
						width = f20_local37,
						top = -260,
						height = f20_local38,
						material = f20_local3,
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
					update_rocket_reload = f0_local14,
					omnvar_update = {
						ui_osp_reload_bitfield = f0_local14
					}
				},
				children = {
					{
						type = "UIText",
						id = "OSPOwnerRocketReloadTextId",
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
				type = "UIElement",
				id = "OSPOwnerRocketsIconArrowBootupId",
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
						alpha = 1
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f35_arg0, f35_arg1 )
						local f35_local0 = f35_arg1.bootupTime
						local f35_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.69 * f35_local0
							},
							{
								"active",
								0.04 * f35_local0
							}
						} )
						f35_local1( f35_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerRocketsIconArrowId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -12,
								width = 24,
								top = -205,
								height = 22,
								material = f20_local5,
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
							switch_reticle = function ( f36_arg0, f36_arg1 )
								local f36_local0 = f36_arg1.weapon
								if not hasbit( Game.GetOmnvar( "ui_osp_avail_weapons" ), bit( f0_local6 ) ) then
									f36_arg0:animateToState( "default", 0 )
								elseif f36_local0 == f0_local2 then
									f36_arg0:animateToState( "active", 0 )
								else
									f36_arg0:animateToState( "inactive", 0 )
								end
							end
							
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerRocketsIconId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -48,
								width = 96,
								top = -225,
								height = 24,
								material = f20_local7,
								alpha = 0
							},
							active = {
								alpha = 1
							},
							inactive = {
								alpha = 0.5
							}
						},
						handlers = {
							switch_reticle = function ( f37_arg0, f37_arg1 )
								local f37_local0 = f37_arg1.weapon
								if not hasbit( Game.GetOmnvar( "ui_osp_avail_weapons" ), bit( f0_local6 ) ) then
									f37_arg0:animateToState( "default", 0 )
								elseif f37_local0 == f0_local2 then
									f37_arg0:animateToState( "active", 0 )
								else
									f37_arg0:animateToState( "inactive", 0 )
								end
							end
							
						},
						children = {
							{
								type = "UIText",
								id = "OSPOwnerRocketCountTextId",
								properties = {
									text = "x"
								},
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = true,
										topAnchor = true,
										bottomAnchor = false,
										left = 0,
										right = 0,
										bottom = 0,
										height = CoD.TextSettings.BodyFontSmall.Height,
										font = CoD.TextSettings.BodyFontSmall.Font,
										alignment = LUI.Alignment.Center,
										glow = Scorestreaks.GlowColor.InfoText,
										alpha = 1
									},
									hidden = {
										alpha = 0
									}
								},
								handlers = {
									update_rocket_count = f0_local15,
									omnvar_update = {
										ui_osp_rockets = f0_local15
									}
								}
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerMgTurretReloadBgId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -64,
						width = f20_local37,
						top = -235,
						height = f20_local38,
						material = f20_local3,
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
					update_medium_reload = f0_local16,
					omnvar_update = {
						ui_osp_reload_bitfield = f0_local16
					}
				},
				children = {
					{
						type = "UIText",
						id = "OSPOwnerMgTurretReloadTextId",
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
				type = "UIElement",
				id = "OSPOwnerMgTurretIconArrowBootupId",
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
						alpha = 1
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					bootup_overlay = function ( f38_arg0, f38_arg1 )
						local f38_local0 = f38_arg1.bootupTime
						local f38_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.69 * f38_local0
							},
							{
								"active",
								0.04 * f38_local0
							}
						} )
						f38_local1( f38_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerMgTurretIconArrowId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -95,
								width = 24,
								top = -180,
								height = 22,
								material = f20_local5,
								zRot = 30,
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
							switch_reticle = function ( f39_arg0, f39_arg1 )
								local f39_local0 = f39_arg1.weapon
								if not hasbit( Game.GetOmnvar( "ui_osp_avail_weapons" ), bit( f0_local4 ) ) then
									f39_arg0:animateToState( "default", 0 )
								elseif f39_local0 == f0_local1 then
									f39_arg0:animateToState( "active", 0 )
								else
									f39_arg0:animateToState( "inactive", 0 )
								end
							end
							
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerMgTurretIconId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -90,
								width = 86,
								top = -200,
								height = 24,
								material = f20_local8,
								alpha = 0
							},
							active = {
								alpha = 1
							},
							inactive = {
								alpha = 0.5
							}
						},
						handlers = {
							switch_reticle = function ( f40_arg0, f40_arg1 )
								local f40_local0 = f40_arg1.weapon
								if not hasbit( Game.GetOmnvar( "ui_osp_avail_weapons" ), bit( f0_local4 ) ) then
									f40_arg0:animateToState( "default", 0 )
								elseif f40_local0 == f0_local1 then
									f40_arg0:animateToState( "active", 0 )
								else
									f40_arg0:animateToState( "inactive", 0 )
								end
							end
							
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "OSPOuterRingStencilId",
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
					bootup_overlay = function ( f41_arg0, f41_arg1 )
						local f41_local0 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"default",
								0.38 * f41_arg1.bootupTime
							}
						} )
						f41_local0( f41_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerOuterRingId",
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
								material = f20_local16
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "OSPOuterRingBottomStencilId",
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
					bootup_overlay = function ( f42_arg0, f42_arg1 )
						local f42_local0 = f42_arg1.bootupTime
						local f42_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"init",
								0.38 * f42_local0
							},
							{
								"default",
								0.23 * f42_local0
							}
						} )
						f42_local1( f42_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerOuterRingBottomId",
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
								material = f20_local17
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerIncomingThreatBgId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f20_local37,
						width = f20_local37,
						top = 230,
						height = f20_local38,
						material = f20_local3,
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
					update_threat = f0_local17,
					omnvar_update = {
						ui_warbird_flares = f0_local17
					}
				},
				children = {
					{
						type = "UIText",
						id = "OSPOwnerIncomingThreatTextId",
						properties = {
							text = Engine.Localize( "@MP_WARBIRD_THREAT" ),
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
				type = "UIText",
				id = "OSPOwnerCounterDeployedTextId",
				properties = {
					text = Engine.Localize( "@MP_WARBIRD_COUNTER" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -69,
						width = 139,
						top = 230,
						height = CoD.TextSettings.BodyFontSmall.Height,
						font = CoD.TextSettings.BodyFontSmall.Font,
						glow = Scorestreaks.GlowColor.InfoText,
						alignment = LUI.Alignment.Center,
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
					update_counter_deployed = f0_local18,
					omnvar_update = {
						ui_warbird_flares = f0_local18
					}
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerFlareBgId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = true,
								left = -0.5 * f20_local37,
								width = f20_local37,
								top = 0,
								height = f20_local38,
								material = f20_local3
							}
						},
						children = {
							{
								type = "UIImage",
								id = "OSPOwnerFlareIconId",
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = false,
										topAnchor = false,
										bottomAnchor = false,
										left = 10,
										width = f20_local31,
										top = -0.5 * f20_local32,
										height = f20_local32,
										material = f20_local9
									}
								},
								children = {
									{
										type = "UIImage",
										id = "OSPOwnerFlareNo1Id",
										states = {
											default = {
												leftAnchor = false,
												rightAnchor = true,
												topAnchor = false,
												bottomAnchor = false,
												left = 3,
												width = f20_local33,
												top = -0.5 * f20_local34,
												height = f20_local34,
												material = f20_local10
											}
										},
										handlers = {
											update_flare_1 = function ( f43_arg0, f43_arg1 )
												f0_local19( f43_arg0, f43_arg1, f20_local10, f20_local11 )
											end
											,
											omnvar_update = {
												ui_warbird_flares = function ( f44_arg0, f44_arg1 )
													f0_local19( f44_arg0, f44_arg1, f20_local10, f20_local11 )
												end
												
											}
										},
										children = {
											{
												type = "UIImage",
												id = "OSPOwnerFlareNo2Id",
												states = {
													default = {
														leftAnchor = false,
														rightAnchor = true,
														topAnchor = false,
														bottomAnchor = false,
														left = 3,
														width = f20_local35,
														top = -0.5 * f20_local36,
														height = f20_local36,
														material = f20_local13
													}
												},
												handlers = {
													update_flare_2 = function ( f45_arg0, f45_arg1 )
														f0_local20( f45_arg0, f45_arg1, f20_local12, f20_local13 )
													end
													,
													omnvar_update = {
														ui_warbird_flares = function ( f46_arg0, f46_arg1 )
															f0_local20( f46_arg0, f46_arg1, f20_local12, f20_local13 )
														end
														
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "OSPOwnerOuterInfoBootupId",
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
					bootup_overlay = function ( f47_arg0, f47_arg1 )
						local f47_local0 = f47_arg1.bootupTime
						local f47_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.31 * f47_local0
							},
							{
								"active",
								0.35 * f47_local0
							}
						} )
						f47_local1( f47_arg0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerOuterRingLinesLeftId",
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
								material = f20_local18
							}
						}
					},
					{
						type = "UIText",
						id = "OSPPaladinTextId",
						properties = {
							text = Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT" ),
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
								glow = Scorestreaks.GlowColor.InfoText,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						}
					},
					{
						type = "UIText",
						id = "OSPElevationTextId",
						properties = {
							text = Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT_ELEVATION" ),
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = -215,
								width = 200,
								top = -90,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Right,
								glow = Scorestreaks.GlowColor.InfoText,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerOuterRingLinesRightId",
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
								material = f20_local18
							}
						}
					},
					{
						type = "UIText",
						id = "OSPWeaponTextId",
						properties = {
							text = Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT_WEAPON_CAPS" ),
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 200,
								width = 200,
								top = -120,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.InfoText,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
							}
						},
						handlers = {
							switch_reticle = function ( f48_arg0, f48_arg1 )
								local f48_local0 = f48_arg1.weapon
								if f48_local0 == f0_local0 then
									f48_arg0:setTextStyle( CoD.TextStyle.None )
									f48_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT_TURRET" ) )
								elseif f48_local0 == f0_local1 then
									f48_arg0:setTextStyle( CoD.TextStyle.ForceUpperCase )
									f48_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT_WEAPON_CAPS" ) )
								elseif f48_local0 == f0_local2 then
									f48_arg0:setTextStyle( CoD.TextStyle.ForceUpperCase )
									f48_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT_ROCKETS" ) )
								elseif f48_local0 == f0_local3 then
									f48_arg0:setTextStyle( CoD.TextStyle.ForceUpperCase )
									f48_arg0:setText( Engine.Localize( "@KILLSTREAKS_ORBITALSUPPORT_RECON" ) )
								end
							end
							
						}
					},
					{
						type = "UIText",
						id = "OSPTimeLeftTextId",
						properties = {
							text = f20_local23,
							textStyle = CoD.TextStyle.ForceUpperCase
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = f20_local25,
								width = 200,
								top = -90,
								height = f20_local24.Height,
								font = f20_local24.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.InfoText,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
								hideInKillcam = true
							}
						}
					},
					{
						type = "UICountdown",
						id = "OSPTimeLeftCountdownTimerId",
						properties = {
							text = ""
						},
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = f20_local25 + f20_local30 + 15,
								width = 200,
								top = -90,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Left,
								glow = Scorestreaks.GlowColor.InfoText,
								alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
								hideInKillcam = true
							}
						},
						handlers = {
							reset_countdown = f0_local10,
							omnvar_update = {
								ui_warbird_countdown = f0_local10
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerHorizonDotsLeftId",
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
						material = f20_local20
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerHorizonDotsRightId",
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
						material = f20_local20
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerPitchArrowLeftId",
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
						material = f20_local4,
						zRot = 90,
						hideInKillcam = true
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerPitchArrowRightId",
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
						material = f20_local4,
						zRot = 270,
						hideInKillcam = true
					}
				}
			},
			{
				type = "UIStencil",
				id = "OSPPitchStencilId",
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
					bootup_overlay = function ( f49_arg0, f49_arg1 )
						local f49_local0 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"default",
								0.42 * f49_arg1.bootupTime
							}
						} )
						f49_local0( f49_arg0 )
					end
					
				},
				children = {
					{
						type = "ScorestreakHUDPitchIndicator",
						id = "OSPOwnerPitchLeftId",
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
						id = "OSPOwnerPitchRightId",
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
						id = "OSPOwnerPitchBracketLeftId",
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
								material = f20_local22,
								zRot = 180
							}
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerPitchBracketRightId",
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
								material = f20_local22
							}
						}
					}
				}
			},
			{
				type = "UIStencil",
				id = "OSPCompassStencilId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -0.5 * f20_local0,
						width = f20_local0,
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
					bootup_overlay = function ( f50_arg0, f50_arg1 )
						local f50_local0 = f50_arg1.bootupTime
						local f50_local1 = MBh.AnimateSequence( {
							{
								"init",
								0
							},
							{
								"init",
								0.42 * f50_local0
							},
							{
								"default",
								0.35 * f50_local0
							}
						} )
						f50_local1( f50_arg0 )
					end
					
				},
				children = {
					{
						type = "UICompass",
						id = "OSPCompassId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = true,
								bottomAnchor = false,
								left = -0.5 * f20_local1,
								width = f20_local1,
								top = 0,
								height = 32,
								material = f20_local2,
								alpha = 1
							}
						},
						children = {
							{
								type = "UIImage",
								id = "OSPOwnerCompassArrowId",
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
										material = f20_local4
									}
								}
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "OSPOwnerReticleBootupId",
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
					bootup_overlay = function ( f51_arg0, f51_arg1 )
						local f51_local0 = f51_arg1.bootupTime
						local f51_local1 = MBh.AnimateSequence( {
							{
								"inactive",
								0
							},
							{
								"inactive",
								0.58 * f51_local0
							},
							{
								"active",
								0.42 * f51_local0
							}
						} )
						f51_local1( f51_arg0 )
					end
					
				},
				children = {
					{
						type = "OSPWeaponBigTurret"
					},
					{
						type = "OSPWeaponMediumTurret"
					},
					{
						type = "OSPWeaponRocketTurret"
					},
					{
						type = "OSPWeaponReconTurret"
					}
				}
			},
			{
				type = "ScorestreakHUDPrimaryPlayerInfo",
				id = "OSPOwnerPrimaryPlayerInfo",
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
					init_overlay = function ( f52_arg0, f52_arg1 )
						if f52_arg1.value == 2 then
							f52_arg0:animateToState( "active", 0 )
						else
							f52_arg0:animateToState( "default", 0 )
						end
					end
					
				}
			}
		}
	}
end

local f0_local26 = function ()
	local f53_local0 = RegisterMaterial( "mtl_osp_105mm_hud_reticle" )
	local f53_local1 = RegisterMaterial( "mtl_osp_105mm_hud_reticle_hexagon" )
	local f53_local2 = RegisterMaterial( "mtl_osp_105mm_hud_dotted_crosshair" )
	local f53_local3 = RegisterMaterial( "mtl_osp_105mm_hud_side_icon" )
	local f53_local4 = RegisterMaterial( "scorestreak_hud_arrow_lg" )
	local f53_local5 = RegisterMaterial( "scorestreak_hud_arrow_md" )
	local f53_local6 = RegisterMaterial( "scorestreak_hud_arrow_sm" )
	return {
		type = "UIElement",
		id = "OSPOwnerBigReticleId",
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
			},
			active = {
				alpha = 1
			},
			inactive = {
				alpha = 0
			}
		},
		handlers = {
			switch_reticle = function ( f54_arg0, f54_arg1 )
				if f54_arg1.weapon == f0_local0 then
					f54_arg0:animateToState( "active", 0 )
				else
					f54_arg0:animateToState( "inactive", 0 )
				end
			end
			
		},
		children = {
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleDotId",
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
						material = f53_local0
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleHexagonId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -48,
						width = 96,
						top = -52,
						height = 104,
						material = f53_local1
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -9,
						width = 18,
						top = -10,
						height = 20
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleCrosshairId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -80,
						width = 160,
						top = -25,
						height = 50,
						material = f53_local2
					}
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerBigReticleCrosshairArrowLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								width = 18,
								top = -7,
								height = 14,
								material = f53_local6,
								zRot = 90
							}
						}
					},
					{
						type = "UIImage",
						id = "OSPOwnerBigReticleCrosshairArrowRightId",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								right = 0,
								width = 18,
								top = -7,
								height = 14,
								material = f53_local6,
								zRot = 270
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleTopArrowXLId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -44,
						width = 88,
						bottom = -80,
						height = 32,
						material = RegisterMaterial( "mtl_osp_hud_arrow_xl" )
					},
					zoomed = {
						topAnchor = false,
						bottomAnchor = false,
						bottom = -25,
						height = 32
					}
				},
				handlers = {
					ads_zoom = f0_local22
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerBigReticleTopArrowSmId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = true,
								bottomAnchor = false,
								left = -9,
								width = 18,
								bottom = 0,
								height = 13,
								material = f53_local6,
								zRot = 180
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleBottomArrowLgId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -25,
						width = 50,
						top = 63,
						height = 29,
						material = f53_local4
					},
					zoomed = {
						topAnchor = false,
						bottomAnchor = false,
						top = 25,
						height = 29
					}
				},
				handlers = {
					ads_zoom = f0_local22
				},
				children = {
					{
						type = "UIImage",
						id = "OSPOwnerBigReticleBottomArrowMdId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = true,
								left = -16,
								width = 32,
								top = 0,
								height = 18,
								material = f53_local5
							}
						},
						children = {
							{
								type = "UIImage",
								id = "OSPOwnerBigReticleBottomArrowSmId",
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
										material = f53_local6
									}
								}
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleSideIconLeftId",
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
						material = f53_local3
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						right = -320,
						width = 75
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerBigReticleSideIconRightId",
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
						material = f53_local3,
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
					ads_zoom = f0_local22
				}
			}
		}
	}
end

local f0_local27 = function ()
	local f55_local0 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f55_local1 = RegisterMaterial( "mtl_osp_mgturret_hud_half_circle" )
	local f55_local2 = RegisterMaterial( "mtl_osp_mgturret_hud_circle_shapes" )
	local f55_local3 = RegisterMaterial( "mtl_osp_mgturret_hud_crosshairs" )
	local f55_local4 = RegisterMaterial( "mtl_osp_mgturret_hud_side_icon" )
	return {
		type = "UIElement",
		id = "OSPOwnerMediumReticleId",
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
			},
			active = {
				alpha = 1
			},
			inactive = {
				alpha = 0
			}
		},
		handlers = {
			switch_reticle = function ( f56_arg0, f56_arg1 )
				if f56_arg1.weapon == f0_local1 then
					f56_arg0:animateToState( "active", 0 )
				else
					f56_arg0:animateToState( "inactive", 0 )
				end
			end
			
		},
		children = {
			{
				type = "UIImage",
				id = "OSPOwnerMediumReticleDotId",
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
						material = f55_local0
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerMediumReticleHalfCircleId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -35,
						width = 70,
						top = -35,
						height = 40,
						material = f55_local1
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 0,
						width = 0,
						top = 0,
						height = 0
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerMediumReticleCircleShapesId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -153,
						width = 306,
						top = -155,
						height = 218,
						material = f55_local2
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -102,
						width = 204,
						top = -104,
						height = 146
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerMediumReticleCrosshairsId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -84,
						width = 168,
						top = -88,
						height = 240,
						material = f55_local3
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -56,
						width = 112,
						top = -58,
						height = 160
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerMediumReticleSideIconLeftId",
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
						material = f55_local4
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						right = -320,
						width = 75
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerMediumReticleSideIconRightId",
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
						material = f55_local4,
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
					ads_zoom = f0_local22
				}
			}
		}
	}
end

local f0_local28 = function ()
	local f57_local0 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f57_local1 = RegisterMaterial( "mtl_osp_rockets_hud_reticle_diamond" )
	local f57_local2 = RegisterMaterial( "mtl_osp_rockets_hud_bracket" )
	local f57_local3 = RegisterMaterial( "scorestreak_hud_doublearrow" )
	local f57_local4 = RegisterMaterial( "mtl_osp_rockets_hud_side_icon" )
	return {
		type = "UIElement",
		id = "OSPOwnerRocketReticleId",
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
			},
			active = {
				alpha = 1
			},
			inactive = {
				alpha = 0
			}
		},
		handlers = {
			switch_reticle = function ( f58_arg0, f58_arg1 )
				if f58_arg1.weapon == f0_local2 then
					f58_arg0:animateToState( "active", 0 )
				else
					f58_arg0:animateToState( "inactive", 0 )
				end
			end
			
		},
		children = {
			{
				type = "UIImage",
				id = "OSPOwnerRocketReticleDotId",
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
						material = f57_local0
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketReticleDiamondId",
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
						material = f57_local1
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketDoubleArrowsTopId",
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
						material = f57_local3
					},
					zoomed = {
						topAnchor = false,
						bottomAnchor = false,
						bottom = -25,
						height = 53
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketDoubleArrowsBottomId",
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
						material = f57_local3,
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
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketBracketLeftId",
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
						material = f57_local2,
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
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketBracketRightId",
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
						material = f57_local2
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						left = 30,
						width = 21
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketReticleSideIconLeftId",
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
						material = f57_local4
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						right = -320,
						width = 75
					}
				},
				handlers = {
					ads_zoom = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "OSPOwnerRocketReticleSideIconRightId",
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
						material = f57_local4,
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
					ads_zoom = f0_local22
				}
			}
		}
	}
end

local f0_local29 = function ()
	local f59_local0 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f59_local1 = RegisterMaterial( "scorestreak_hud_recon_reticle_dotfield" )
	local f59_local2 = 384 * RES_CONVERT
	local f59_local3 = 384 * RES_CONVERT
	return {
		type = "UIElement",
		id = "OSPOwnerReconReticleId",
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
			},
			active = {
				alpha = 1
			},
			inactive = {
				alpha = 0
			}
		},
		handlers = {
			switch_reticle = function ( f60_arg0, f60_arg1 )
				if f60_arg1.weapon == f0_local3 then
					f60_arg0:animateToState( "active", 0 )
				else
					f60_arg0:animateToState( "inactive", 0 )
				end
			end
			
		},
		children = {
			{
				type = "UIImage",
				id = "OSPOwnerReconReticleDotId",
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
						material = f59_local0
					}
				}
			},
			{
				type = "UIImage",
				id = "OSPBuddyReconReticleId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f59_local2,
						width = f59_local2,
						top = -0.5 * f59_local3,
						height = f59_local3,
						material = f59_local1
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "OSPHudMain", f0_local21 )
LUI.MenuBuilder.registerDef( "OSPOwnerHudElems", f0_local25 )
LUI.MenuBuilder.registerDef( "OSPWeaponBigTurret", f0_local26 )
LUI.MenuBuilder.registerDef( "OSPWeaponMediumTurret", f0_local27 )
LUI.MenuBuilder.registerDef( "OSPWeaponRocketTurret", f0_local28 )
LUI.MenuBuilder.registerDef( "OSPWeaponReconTurret", f0_local29 )
LockTable( _M )
