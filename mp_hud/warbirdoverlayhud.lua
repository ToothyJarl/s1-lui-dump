local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = false
f0_local1 = 45
f0_local2 = 0
local f0_local3 = 1
local f0_local4 = 2
local f0_local5 = 3
local f0_local6 = function ( f1_arg0 )
	return function ( f2_arg0, f2_arg1 )
		Engine.SetUI3DWindows( f1_arg0, 0, 0, 1, 1 )
		f2_arg0:setUI3DWindow( f1_arg0 )
	end
	
end

local f0_local7 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0:getChildById( "WarbirdHudFlaresHudId" )
	local f3_local1 = f3_local0:getChildById( "WarbirdHudFlaresIndicatorId" )
	local f3_local2 = f3_local1:getChildById( "WarbirdHudFlare1WhiteId" )
	local f3_local3 = f3_local1:getChildById( "WarbirdHudFlare1BlueId" )
	local f3_local4 = f3_local1:getChildById( "WarbirdHudFlare2WhiteId" )
	local f3_local5 = f3_local1:getChildById( "WarbirdHudFlare2BlueId" )
	local f3_local6 = f3_arg0:getChildById( "WarbirdHudThreatTextId" )
	local f3_local7 = f3_arg0:getChildById( "WarbirdHudThreatIndicatorId" )
	local f3_local8 = f3_arg0:getChildById( "WarbirdHudThreatWarningIndicatorId" )
	local f3_local9 = Game.GetOmnvar( "ui_warbird_flares" )
	if f3_local9 == 0 then
		f3_local0:animateToState( "default", 0 )
		f3_local2:animateToState( "default", 0 )
		f3_local3:processEvent( {
			name = "stop_flashing"
		} )
		f3_local4:animateToState( "default", 0 )
		f3_local5:processEvent( {
			name = "stop_flashing"
		} )
		f3_local6:processEvent( {
			name = "stop_flashing"
		} )
		f3_local7:animateToState( "default", 0 )
		f3_local8:processEvent( {
			name = "stop_flashing"
		} )
	elseif f3_local9 == 1 then
		f3_local0:animateToState( "active", 0 )
		f3_local2:animateToState( "default", 0 )
		f3_local3:processEvent( {
			name = "flashing"
		} )
		f3_local4:animateToState( "active", 0 )
		f3_local5:processEvent( {
			name = "stop_flashing"
		} )
		f3_local6:processEvent( {
			name = "stop_flashing"
		} )
		f3_local7:animateToState( "default", 0 )
		f3_local8:processEvent( {
			name = "stop_flashing"
		} )
	elseif f3_local9 == 2 then
		f3_local0:animateToState( "active", 0 )
		f3_local2:animateToState( "deployed", 0 )
		f3_local3:processEvent( {
			name = "stop_flashing"
		} )
		f3_local4:animateToState( "active", 0 )
		f3_local5:processEvent( {
			name = "flashing"
		} )
		f3_local6:processEvent( {
			name = "stop_flashing"
		} )
		f3_local7:animateToState( "default", 0 )
		f3_local8:processEvent( {
			name = "stop_flashing"
		} )
	elseif f3_local9 == 3 then
		f3_local0:animateToState( "default", 0 )
		f3_local6:processEvent( {
			name = "flashing"
		} )
		f3_local7:animateToState( "active", 0 )
		f3_local8:processEvent( {
			name = "flashing"
		} )
	end
end

local f0_local8 = function ( f4_arg0 )
	f0_local0 = true
	local f4_local0 = 1000
	f4_arg0:dispatchEventToChildren( {
		name = "animate_bootup",
		time = f4_local0,
		dispatchChildren = true
	} )
	local f4_local1 = f4_arg0:getChildById( "WarbirdHudMiscElemsId" )
	local f4_local2 = f4_local1:getChildById( "WarbirdHudWeaponOverlayId" )
	local f4_local3 = f4_local2:getChildById( "WarbirdHudMainMG" )
	local f4_local4 = f4_local3:getChildById( "WarbirdHudMainOverlayHorizonId" )
	local f4_local5 = f4_local3:getChildById( "WarbirdHudMainOverlayCircleId" )
	local f4_local6 = f4_local3:getChildById( "WarbirdHudMainOverlayOuterDotLeftId" )
	local f4_local7 = f4_local3:getChildById( "WarbirdHudMainOverlayOuterDotRightId" )
	local f4_local8 = f4_local3:getChildById( "WarbirdHudMainOverlayOuterDotUpId" )
	local f4_local9 = f4_local3:getChildById( "WarbirdHudMainOverlayOuterDotDownId" )
	local f4_local10 = f4_local3:getChildById( "WarbirdHudMainOverlayCenterDotId" )
	local f4_local11 = f4_local2:getChildById( "WarbirdHudMainOverlayStencilId" )
	local f4_local12 = f4_local2:getChildById( "WarbirdHudMainOverlayDottedArcId" )
	local f4_local13 = f4_local2:getChildById( "WarbirdHudMainOverlayPitchLeftId" )
	local f4_local14 = f4_local2:getChildById( "WarbirdHudMainOverlayPitchRightId" )
	local f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"default",
			0.33 * f4_local0
		}
	} )
	f4_local15( f4_local11 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			0.33 * f4_local0
		},
		{
			"default",
			0.33 * f4_local0
		}
	} )
	f4_local15( f4_local5 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local6 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local7 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local8 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local9 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local10 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"init",
			0
		},
		{
			"init_rotate",
			0.33 * f4_local0
		},
		{
			"init_fullrotate",
			0.33 * f4_local0
		},
		{
			"default",
			0.33 * f4_local0
		}
	} )
	f4_local15( f4_local12 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"bootup_start",
			0
		},
		{
			"bootup_start",
			0.66 * f4_local0
		},
		{
			"bootup_end",
			0.33 * f4_local0
		}
	} )
	f4_local15( f4_local4 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"hidden",
			0
		},
		{
			"hidden",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local13 )
	f4_local15 = MBh.AnimateSequence( {
		{
			"hidden",
			0
		},
		{
			"hidden",
			f4_local0
		},
		{
			"default",
			0.2 * f4_local0
		}
	} )
	f4_local15( f4_local14 )
	f4_arg0:registerEventHandler( "bootup_complete", function ( element, event )
		f0_local0 = false
	end )
	f4_arg0:addElement( LUI.UITimer.new( f4_local0, {
		name = "bootup_complete"
	}, nil, true, f4_arg0, false ) )
end

function onWarbirdHudInit( f6_arg0, f6_arg1 )
	f6_arg0:dispatchEventToChildren( {
		name = "reset_countdown"
	} )
	f6_arg0:dispatchEventToChildren( {
		name = "set_cloak",
		value = Game.GetOmnvar( "ui_warbird_cloak" )
	} )
	f6_arg0:dispatchEventToChildren( {
		name = "set_weapon",
		value = Game.GetOmnvar( "ui_warbird_weapon" )
	} )
	f6_arg0:dispatchEventToChildren( {
		name = "set_heat_state",
		value = Game.GetOmnvar( "ui_warbird_fire" )
	} )
	f6_arg0:dispatchEventToChildren( {
		name = "set_cloak_state",
		value = Game.GetOmnvar( "ui_warbird_cloaktext" )
	} )
	f6_arg0:dispatchEventToChildren( {
		name = "set_num_missiles",
		value = Game.GetOmnvar( "ui_warbird_missile" )
	} )
	f6_arg0:dispatchEventToChildren( {
		name = "update_flares"
	} )
	f6_arg0:animateToState( "active", 250 )
	f0_local8( f6_arg0 )
end

local f0_local9 = function ()
	return {
		type = "UIElement",
		id = "WarbirdHudMainId",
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
			init_overlay = onWarbirdHudInit,
			omnvar_update = {
				ui_refractionfinalcountdown = onWarbirdHudInit
			}
		},
		children = {
			{
				type = "ScorestreakHUDVignette",
				id = "WarbirdVignette"
			},
			{
				type = "WarbirdHudMiscElems"
			},
			{
				type = "WarbirdHudBuddyElems"
			},
			{
				type = "UITimer",
				id = "warbirdRefreshTimer",
				properties = {
					event = {
						name = "warbird_player_refresh"
					},
					group = "hud",
					interval = 1
				}
			}
		}
	}
end

local f0_local10 = function ()
	local f8_local0 = RegisterMaterial( "scorestreak_hud_dotted_background" )
	local f8_local1 = RegisterMaterial( "scorestreak_hud_warning" )
	local f8_local2 = RegisterMaterial( "hud_warbird_indicator_flares" )
	local f8_local3 = RegisterMaterial( "hud_warbird_flare_no1white" )
	local f8_local4 = RegisterMaterial( "hud_warbird_flare_no1blue" )
	local f8_local5 = RegisterMaterial( "hud_warbird_flare_no2white" )
	local f8_local6 = RegisterMaterial( "hud_warbird_flare_no2blue" )
	local f8_local7 = 11
	local f8_local8 = -30
	local f8_local9 = -30
	return {
		type = "UIElement",
		id = "WarbirdHudMiscElemsId",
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
			update_flares = f0_local7,
			omnvar_update = {
				ui_warbird_cloak = function ( f9_arg0, f9_arg1 )
					f9_arg0:dispatchEventToChildren( {
						name = "set_cloak",
						value = f9_arg1.value,
						dispatchChildren = true
					} )
				end
				,
				ui_warbird_weapon = function ( f10_arg0, f10_arg1 )
					f10_arg0:dispatchEventToChildren( {
						name = "set_weapon",
						value = f10_arg1.value,
						dispatchChildren = true
					} )
				end
				,
				ui_warbird_fire = function ( f11_arg0, f11_arg1 )
					f11_arg0:dispatchEventToChildren( {
						name = "set_heat_state",
						value = f11_arg1.value,
						dispatchChildren = true
					} )
				end
				,
				ui_warbird_cloaktext = function ( f12_arg0, f12_arg1 )
					f12_arg0:dispatchEventToChildren( {
						name = "set_cloak_state",
						value = f12_arg1.value,
						dispatchChildren = true
					} )
				end
				,
				ui_warbird_missile = function ( f13_arg0, f13_arg1 )
					f13_arg0:dispatchEventToChildren( {
						name = "set_num_missiles",
						value = f13_arg1.value,
						dispatchChildren = true
					} )
				end
				,
				ui_warbird_flares = f0_local7
			}
		},
		children = {
			{
				type = "UIText",
				id = "WarbirdHudFlirTextId",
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
						top = 155,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Left,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
						hideInKillcam = true
					}
				},
				handlers = {
					omnvar_update = {
						ui_killstreak_optic = function ( f14_arg0, f14_arg1 )
							if f14_arg1.value == true then
								f14_arg0:setTextLocalize( "@MP_ORBITALSUPPORT_OPT", true )
							elseif f14_arg1.value == false then
								f14_arg0:setTextLocalize( "@MP_FLIR", true )
							end
						end
						
					},
					button_config_updated = function ( f15_arg0, f15_arg1 )
						f15_arg0:setText( Engine.Localize( "@MP_FLIR" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "WarbirdHudFireButtonTextId",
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
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
						hideInKillcam = true
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					set_weapon = function ( f16_arg0, f16_arg1 )
						local f16_local0 = f16_arg1.value
						if f16_local0 == f0_local2 then
							f16_arg0:setTextLocalize( "@MP_FIRE", true )
						elseif f16_local0 == f0_local3 then
							f16_arg0:setTextLocalize( "@MP_FIRE", true )
						elseif f16_local0 == f0_local4 then
							f16_arg0:setTextLocalize( "@MP_FIRE_ROCKETS", true )
						elseif f16_local0 == f0_local5 then
							f16_arg0:setTextLocalize( "@MP_FIRE", true )
						end
					end
					,
					set_heat_state = function ( f17_arg0, f17_arg1 )
						if f17_arg1.value == 1 then
							f17_arg0:animateToState( "inactive", 0 )
						elseif f17_arg1.value == 0 then
							f17_arg0:animateToState( "default", 0 )
						elseif f17_arg1.value == 2 then
							f17_arg0:animateToState( "default", 0 )
						end
					end
					,
					button_config_updated = function ( f18_arg0, f18_arg1 )
						f18_arg0:setText( Engine.Localize( "@MP_FIRE" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "WarbirdHudWeaponSwitchTextId",
				properties = {
					text = Engine.Localize( "@LUA_MENU_AC130_CHANGE_WEAPON" ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = true,
						left = -600,
						right = -8,
						bottom = -f0_local1,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Right,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = 0,
						hideInKillcam = true
					},
					active = {
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1
					}
				},
				handlers = {
					set_weapon = function ( f19_arg0, f19_arg1 )
						local f19_local0 = f19_arg1.value
						if f19_local0 == f0_local2 then
							f19_arg0:animateToState( "default", 0 )
						elseif f19_local0 == f0_local3 then
							f19_arg0:animateToState( "active", 0 )
						elseif f19_local0 == f0_local4 then
							f19_arg0:animateToState( "active", 0 )
						elseif f19_local0 == f0_local5 then
							f19_arg0:animateToState( "default", 0 )
						end
					end
					,
					button_config_updated = function ( f20_arg0, f20_arg1 )
						f20_arg0:setText( Engine.Localize( "@LUA_MENU_AC130_CHANGE_WEAPON" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "WarbirdHudExitButtonTextId",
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
						right = 600,
						left = 8,
						bottom = -f0_local1,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Left,
						glow = Scorestreaks.GlowColor.ButtonPrompt,
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
						hideInKillcam = true
					}
				},
				handlers = {
					button_config_updated = function ( f21_arg0, f21_arg1 )
						f21_arg0:setText( Engine.Localize( "@KILLSTREAKS_EXIT" ) )
					end
					
				}
			},
			{
				type = "UIText",
				id = "WarbirdHudZoomButtonTextId",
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
						alpha = Engine.GetDvarBool( "cg_e3TrailerHacks" ) and 0 or 1,
						hideInKillcam = true
					}
				},
				handlers = {
					button_config_updated = function ( f22_arg0, f22_arg1 )
						f22_arg0:setText( Engine.Localize( "@MP_ZOOM" ) )
					end
					
				}
			},
			{
				type = "ScorestreakHUDOverheatMeter",
				id = "WarbirdOverheatMeter",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = 100,
						bottom = 0
					}
				},
				handlers = {
					omnvar_update = {
						ui_warbird_heat = function ( f23_arg0, f23_arg1 )
							f23_arg0:dispatchEventToChildren( {
								name = "set_meter",
								value = f23_arg1.value
							} )
						end
						,
						ui_warbird_fire = function ( f24_arg0, f24_arg1 )
							f24_arg0:dispatchEventToChildren( {
								name = "set_heat_state",
								value = f24_arg1.value
							} )
						end
						
					}
				}
			},
			{
				type = "ScorestreakHUDCloakMeter",
				id = "WarbirdCloakMeter",
				properties = {
					cloakBtnString = "@KILLSTREAKS_WARBIRD_CLOAK_BTN",
					uncloakBtnString = "@KILLSTREAKS_WARBIRD_UNCLOAK_BTN",
					cloakRechargeString = "@KILLSTREAKS_WARBIRD_CLOAK_RECHARGING"
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = -127,
						top = 155,
						bottom = 0
					}
				},
				handlers = {
					omnvar_update = {
						ui_warbird_cloaktime = function ( f25_arg0, f25_arg1 )
							f25_arg0:dispatchEventToChildren( {
								name = "set_meter_time",
								time = f25_arg1.value,
								isCountdown = true,
								dispatchChildren = true
							} )
						end
						,
						ui_warbird_cloakdur = function ( f26_arg0, f26_arg1 )
							f26_arg0:dispatchEventToChildren( {
								name = "set_meter_time",
								time = f26_arg1.value,
								isCountdown = false,
								dispatchChildren = true
							} )
						end
						
					}
				}
			},
			{
				type = "UIElement",
				id = "WarbirdHudFlaresHudId",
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
					}
				},
				children = {
					{
						type = "UIText",
						id = "WarbirdHudFlaresTextId",
						properties = {
							text = Engine.Localize( "@MP_WARBIRD_COUNTER" ),
							textStyle = CoD.TextStyle.Shadowed
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								top = 110,
								height = CoD.TextSettings.BodyFont.Height,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								glow = Scorestreaks.GlowColor.InfoText,
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudFlaresIndicatorId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = true,
								bottomAnchor = false,
								width = 248 * RES_CONVERT,
								bottom = 174,
								height = 64 * RES_CONVERT,
								material = f8_local2,
								alpha = 1
							}
						},
						children = {
							{
								type = "UIImage",
								id = "WarbirdHudFlare1WhiteId",
								states = {
									default = {
										leftAnchor = false,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 12,
										width = 48 * RES_CONVERT,
										top = 5,
										height = 48 * RES_CONVERT,
										material = f8_local3,
										alpha = 1
									},
									deployed = {
										alpha = 0.3
									}
								}
							},
							{
								type = "UIImage",
								id = "WarbirdHudFlare1BlueId",
								states = {
									default = {
										leftAnchor = false,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 12,
										width = 48 * RES_CONVERT,
										top = 5,
										height = 48 * RES_CONVERT,
										material = f8_local4,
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
									stop_flashing = MBh.AnimateToState( "default", 0 )
								}
							},
							{
								type = "UIImage",
								id = "WarbirdHudFlare2WhiteId",
								states = {
									default = {
										leftAnchor = false,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 42,
										width = 48 * RES_CONVERT,
										top = 5,
										height = 48 * RES_CONVERT,
										material = f8_local5,
										alpha = 0
									},
									active = {
										alpha = 1
									},
									deployed = {
										alpha = 0.3
									}
								}
							},
							{
								type = "UIImage",
								id = "WarbirdHudFlare2BlueId",
								states = {
									default = {
										leftAnchor = false,
										rightAnchor = false,
										topAnchor = true,
										bottomAnchor = false,
										left = 42,
										width = 48 * RES_CONVERT,
										top = 5,
										height = 48 * RES_CONVERT,
										material = f8_local6,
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
									stop_flashing = MBh.AnimateToState( "default", 0 )
								}
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "WarbirdHudReloadingContainerId",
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
						hideInKillcam = true
					},
					hidden = {
						alpha = 0
					}
				},
				handlers = {
					set_cloak_state = function ( f27_arg0, f27_arg1 )
						if f27_arg1.value == 0 then
							f27_arg0:animateToState( "default", 0 )
						elseif f27_arg1.value == 1 then
							f27_arg0:animateToState( "default", 0 )
						elseif f27_arg1.value == 2 then
							f27_arg0:animateToState( "hidden", 0 )
						elseif f27_arg1.value == 3 then
							f27_arg0:animateToState( "hidden", 0 )
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "WarbirdHudReloadingIndicatorId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = true,
								width = 224 * RES_CONVERT,
								bottom = -117,
								height = 64 * RES_CONVERT,
								material = f8_local0,
								color = Colors.red,
								alpha = 0
							},
							active = {
								alpha = 1
							}
						},
						handlers = {
							set_num_missiles = function ( f28_arg0, f28_arg1 )
								local f28_local0 = f28_arg1.value
								if f28_arg1.value == 0 then
									f28_arg0:animateToState( "active", 0 )
								else
									f28_arg0:animateToState( "default", 0 )
								end
							end
							
						}
					},
					{
						type = "UIText",
						id = "WarbirdHudMissileReloadTextId",
						properties = {
							text = Engine.Localize( "@MP_WARBIRD_ROCKET_RELOAD" )
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = true,
								bottom = -127,
								height = CoD.TextSettings.BodyFontSmall.Height,
								font = CoD.TextSettings.BodyFontSmall.Font,
								alignment = LUI.Alignment.Middle,
								glow = Scorestreaks.GlowColor.InfoText,
								color = Colors.red,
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
							set_num_missiles = function ( f29_arg0, f29_arg1 )
								if f29_arg1.value == 0 then
									local f29_local0 = MBh.AnimateLoop( {
										{
											"flash1",
											250
										},
										{
											"flash2",
											250
										}
									} )
									f29_local0( f29_arg0 )
								else
									f29_arg0:animateToState( "default", 0 )
								end
							end
							
						}
					}
				}
			},
			{
				type = "UIText",
				id = "WarbirdHudThreatTextId",
				properties = {
					text = Engine.Localize( "@MP_WARBIRD_THREAT" ),
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = 110,
						height = CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Center,
						glow = Scorestreaks.GlowColor.InfoText,
						alpha = 0,
						hideInKillcam = true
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
					stop_flashing = MBh.AnimateToState( "default", 0 )
				}
			},
			{
				type = "UIImage",
				id = "WarbirdHudThreatIndicatorId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						width = 224 * RES_CONVERT,
						bottom = 174,
						height = 64 * RES_CONVERT,
						material = f8_local0,
						color = Colors.red,
						alpha = 0,
						hideInKillcam = true
					},
					active = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "WarbirdHudThreatWarningIndicatorId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						width = 64 * RES_CONVERT,
						bottom = 174,
						height = 64 * RES_CONVERT,
						material = f8_local1,
						color = Colors.red,
						alpha = 0,
						hideInKillcam = true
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
					stop_flashing = MBh.AnimateToState( "default", 0 )
				}
			},
			{
				type = "WarbirdHudWeaponOverlay"
			},
			{
				type = "StreakHudStaticOverlay"
			}
		}
	}
end

local f0_local11 = function ( f30_arg0 )
	local f30_local0 = Game.PlayerVehicleRoll() * -1 or f30_arg0.lastHorizonAngle or 0
	f30_arg0.lastHorizonAngle = f30_local0
	local f30_local1 = f30_arg0:getChildById( "WarbirdHudMainMG" )
	local f30_local2 = f30_local1:getChildById( "WarbirdHudMainOverlayHorizonId" )
	f30_local2:registerAnimationState( "horizonAngle", {
		zRot = f30_local0
	} )
	f30_local2:animateToState( "horizonAngle", 1 )
	local f30_local3 = f30_arg0:getChildById( "WarbirdHudMainRocket" )
	local f30_local4 = f30_local3:getChildById( "WarbirdHudMainOverlayRocketHorizonId" )
	f30_local4:registerAnimationState( "horizonAngle", {
		zRot = f30_local0
	} )
	f30_local4:animateToState( "horizonAngle", 1 )
end

local f0_local12 = function ( f31_arg0, f31_arg1 )
	local f31_local0 = f31_arg0.playerADS or 0
	local f31_local1 = f31_arg0.playerIsZoomingIn or false
	local f31_local2 = f31_arg0.playerIsZoomingOut or false
	local f31_local3 = Game.PlayerADS( 1 )
	local f31_local4 = f31_local0 < f31_local3
	local f31_local5 = f31_local3 < f31_local0
	f31_arg0.playerADS = f31_local3
	f31_arg0.playerIsZoomingIn = f31_local4
	f31_arg0.playerIsZoomingOut = f31_local5
	if f0_local0 then
		return 
	end
	f0_local11( f31_arg0 )
	f31_arg0:dispatchEventToChildren( {
		name = "set_pitch",
		playerADS = f31_local3
	} )
	if not (f31_local3 ~= 1 or f31_local0 == 1) or f31_local3 == 0 and f31_local0 ~= 0 then
		f31_arg0:dispatchEventToChildren( {
			name = "timer_animate",
			playerIsZoomingIn = f31_local4
		} )
	end
	if f31_local0 == f31_local3 or f31_local1 == f31_local4 and f31_local2 == f31_local5 then
		return 
	end
	local f31_local6 = f31_local3
	if f31_local4 then
		f31_local6 = 1 - f31_local3
	end
	local f31_local7 = 125 * f31_local6
	f31_arg0:dispatchEventToChildren( {
		name = "ads_zoom",
		zoomTime = f31_local7,
		playerIsZoomingIn = f31_local4,
		dispatchChildren = true
	} )
	local f31_local8 = f31_arg0:getChildById( "WarbirdHudMainOverlayStencilId" )
	local f31_local9 = f31_local8:getChildById( "WarbirdHudMainOverlayId" )
	local f31_local10 = f31_arg0:getChildById( "WarbirdHudMainOverlayDottedArcId" )
	local f31_local11 = f31_arg0:getChildById( "WarbirdHudMainMG" )
	local f31_local12 = f31_local11:getChildById( "WarbirdHudMainOverlayHorizonId" )
	local f31_local13 = f31_local11:getChildById( "WarbirdHudMainOverlayCircleId" )
	local f31_local14 = f31_local11:getChildById( "WarbirdHudMainOverlayCircleZoomId" )
	local f31_local15 = f31_local11:getChildById( "WarbirdHudMainOverlayOuterDotLeftId" )
	local f31_local16 = f31_local11:getChildById( "WarbirdHudMainOverlayOuterDotRightId" )
	local f31_local17 = f31_local11:getChildById( "WarbirdHudMainOverlayOuterDotUpId" )
	local f31_local18 = f31_local11:getChildById( "WarbirdHudMainOverlayOuterDotDownId" )
	local f31_local19 = f31_arg0:getChildById( "WarbirdHudMainRocket" )
	local f31_local20 = f31_local19:getChildById( "WarbirdHudMainOverlayRocketId" )
	local f31_local21 = f31_local19:getChildById( "WarbirdHudMainOverlayRocketHorizonId" )
	local f31_local22 = f31_local19:getChildById( "WarbirdHudMainOverlayRocketOuterCircleId" )
	local f31_local23 = f31_local19:getChildById( "WarbirdHudMainOverlayRocketInnerCircleId" )
	local f31_local24 = f31_local19:getChildById( "WarbirdHudMainOverlayRocketInnerBracketsId" )
	local f31_local25 = f31_arg0:getChildById( "WarbirdHudMainOverlayPitchLeftId" )
	local f31_local26 = f31_arg0:getChildById( "WarbirdHudMainOverlayPitchRightId" )
	if f31_local4 then
		f31_local8:animateToState( "zoomed", f31_local7 )
		f31_local9:animateToState( "zoomed", f31_local7 )
		f31_local10:animateToState( "zoomed", f31_local7 )
		f31_local15:animateToState( "zoomed", f31_local7 )
		f31_local16:animateToState( "zoomed", f31_local7 )
		f31_local17:animateToState( "zoomed", f31_local7 )
		f31_local18:animateToState( "zoomed", f31_local7 )
		f31_local12:animateToState( "zoomed", f31_local7 )
		f31_local13:animateToState( "zoomed", f31_local7 )
		f31_local14:animateToState( "zoomed", f31_local7 )
		f31_local20:animateToState( "zoomed", f31_local7 )
		f31_local21:animateToState( "zoomed", f31_local7 )
		f31_local22:animateToState( "zoomed", f31_local7 )
		f31_local24:animateToState( "zoomed", f31_local7 )
		f31_local25:animateToState( "zoomed", f31_local7 )
		f31_local26:animateToState( "zoomed", f31_local7 )
	else
		f31_local8:animateToState( "default", f31_local7 )
		f31_local9:animateToState( "default", f31_local7 )
		f31_local10:animateToState( "default", f31_local7 )
		f31_local15:animateToState( "default", f31_local7 )
		f31_local16:animateToState( "default", f31_local7 )
		f31_local17:animateToState( "default", f31_local7 )
		f31_local18:animateToState( "default", f31_local7 )
		f31_local12:animateToState( "default", f31_local7 )
		f31_local13:animateToState( "default", f31_local7 )
		f31_local14:animateToState( "default", f31_local7 )
		f31_local20:animateToState( "default", f31_local7 )
		f31_local21:animateToState( "default", f31_local7 )
		f31_local22:animateToState( "default", f31_local7 )
		f31_local24:animateToState( "default", f31_local7 )
		f31_local25:animateToState( "default", f31_local7 )
		f31_local26:animateToState( "default", f31_local7 )
	end
end

local f0_local13 = function ()
	local f32_local0 = RegisterMaterial( "scorestreak_hud_icon_missile" )
	local f32_local1 = RegisterMaterial( "scorestreak_hud_recon_reticle_dotfield" )
	local f32_local2 = RegisterMaterial( "hud_warbird_staticelements" )
	local f32_local3 = RegisterMaterial( "scorestreak_hud_arc_dotted" )
	local f32_local4 = RegisterMaterial( "hud_warbird_reticle_centerdot" )
	local f32_local5 = RegisterMaterial( "hud_warbird_reticle_outerdot" )
	local f32_local6 = RegisterMaterial( "hud_warbird_horizongfx" )
	local f32_local7 = RegisterMaterial( "hud_warbird_centercircle" )
	local f32_local8 = RegisterMaterial( "hud_warbird_centercircle_zoom" )
	local f32_local9 = RegisterMaterial( "hud_warbird_rockets_reticle_rect" )
	local f32_local10 = RegisterMaterial( "hud_warbird_rockets_reticle_dot" )
	local f32_local11 = RegisterMaterial( "hud_warbird_rockets_horizonelements" )
	local f32_local12 = RegisterMaterial( "hud_warbird_rockets_outercircle" )
	local f32_local13 = RegisterMaterial( "hud_warbird_rockets_innercircle" )
	local f32_local14 = RegisterMaterial( "hud_warbird_rockets_innerbrackets" )
	local f32_local15 = 400 * RES_CONVERT
	local f32_local16 = 300 * RES_CONVERT
	local f32_local17 = 324 * RES_CONVERT
	local f32_local18 = 548 * RES_CONVERT
	local f32_local19 = f32_local17 * 0.82
	local f32_local20 = f32_local18 * 0.82
	local f32_local21 = 98 * RES_CONVERT
	local f32_local22 = 70 * RES_CONVERT
	local f32_local23 = 260 * RES_CONVERT
	local f32_local24 = 12 * RES_CONVERT
	local f32_local25 = 8 * RES_CONVERT
	local f32_local26 = 25
	local f32_local27 = 15
	local f32_local28 = 62 * RES_CONVERT
	local f32_local29 = 10 * RES_CONVERT
	local f32_local30 = 218 * RES_CONVERT
	local f32_local31 = 110 * RES_CONVERT
	local f32_local32 = 300 * RES_CONVERT
	local f32_local33 = 50 * RES_CONVERT
	local f32_local34 = 120 * RES_CONVERT
	local f32_local35 = 36 * RES_CONVERT
	local f32_local36 = 384 * RES_CONVERT
	local f32_local37 = 384 * RES_CONVERT
	local f32_local38 = GetPercentageNoZoom()
	return {
		type = "UIElement",
		id = "WarbirdHudWeaponOverlayId",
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
			},
			cloaked = {
				alpha = 0.3
			}
		},
		handlers = {
			warbird_player_refresh = f0_local12,
			set_cloak = function ( f33_arg0, f33_arg1 )
				if f33_arg1.value == true then
					f33_arg0:animateToState( "cloaked", 250 )
				else
					f33_arg0:animateToState( "default", 250 )
				end
			end
			
		},
		children = {
			{
				type = "UIStencil",
				id = "WarbirdHudMainOverlayStencilId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -f32_local15 * f32_local38,
						right = f32_local15 * f32_local38,
						top = -f32_local16 * f32_local38,
						bottom = f32_local16 * f32_local38
					},
					zoomed = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -f32_local15,
						right = f32_local15,
						top = -f32_local16,
						bottom = f32_local16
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
						id = "WarbirdHudMainOverlayId",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = -1 * f32_local16 * f32_local38,
								bottom = f32_local16 * f32_local38,
								material = f32_local2,
								alpha = 1
							},
							zoomed = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = -1 * f32_local16,
								bottom = f32_local16
							}
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "WarbirdHudMainOverlayDottedArcId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f32_local17 * f32_local38,
						right = 0.5 * f32_local17 * f32_local38,
						top = -0.5 * f32_local18 * f32_local38,
						bottom = 0.5 * f32_local18 * f32_local38,
						material = f32_local3,
						alpha = 1
					},
					init = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = -0.5 * f32_local19 * f32_local38,
						right = 0.5 * f32_local19 * f32_local38,
						top = -0.5 * f32_local20 * f32_local38,
						bottom = 0.5 * f32_local20 * f32_local38,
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
						left = -0.5 * f32_local17,
						right = 0.5 * f32_local17,
						top = -0.5 * f32_local18,
						bottom = 0.5 * f32_local18
					}
				}
			},
			{
				type = "ScorestreakHUDTimer",
				id = "WarbirdHudMainOverlayTimerId",
				properties = {
					hasADSZoom = true,
					xOffset = 145
				}
			},
			{
				type = "ScorestreakHUDPitchIndicator",
				id = "WarbirdHudMainOverlayPitchLeftId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						right = -f32_local32 * f32_local38,
						width = f32_local33 * f32_local38,
						top = -f32_local16 * f32_local38,
						bottom = f32_local16 * f32_local38,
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
						right = -f32_local32,
						width = f32_local33,
						top = -f32_local16,
						bottom = f32_local16
					}
				}
			},
			{
				type = "ScorestreakHUDPitchIndicator",
				id = "WarbirdHudMainOverlayPitchRightId",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = f32_local32 * f32_local38,
						width = f32_local33 * f32_local38,
						top = -f32_local16 * f32_local38,
						bottom = f32_local16 * f32_local38,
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
						left = f32_local32,
						width = f32_local33,
						top = -f32_local16,
						bottom = f32_local16
					}
				}
			},
			{
				type = "UIElement",
				id = "WarbirdHudMainMG",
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
					},
					hidden = {
						alpha = 0
					},
					shown = {
						alpha = 1
					}
				},
				handlers = {
					set_weapon = function ( f34_arg0, f34_arg1 )
						local f34_local0 = f34_arg1.value
						if f34_local0 == f0_local2 or f34_local0 == f0_local3 then
							f34_arg0:animateToState( "shown", 0 )
						else
							f34_arg0:animateToState( "hidden", 0 )
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayCircleId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local21 * f32_local38,
								right = f32_local21 * f32_local38,
								top = -f32_local21 * f32_local38,
								bottom = f32_local21 * f32_local38,
								material = f32_local7,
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
						id = "WarbirdHudMainOverlayCircleZoomId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local22,
								right = f32_local22,
								top = -f32_local22,
								bottom = f32_local22,
								material = f32_local8,
								alpha = 0
							},
							zoomed = {
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayHorizonId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local23 * f32_local38,
								right = f32_local23 * f32_local38,
								top = -f32_local23 * f32_local38,
								bottom = f32_local23 * f32_local38,
								material = f32_local6,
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
								left = -f32_local23,
								right = f32_local23,
								top = -f32_local23,
								bottom = f32_local23
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayCenterDotId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local24,
								right = f32_local24,
								top = -1 * f32_local24,
								bottom = f32_local24,
								material = f32_local4,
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
						id = "WarbirdHudMainOverlayOuterDotLeftId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local25 - f32_local26,
								right = f32_local25 - f32_local26,
								top = -1 * f32_local25,
								bottom = f32_local25,
								material = f32_local5,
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
								left = -1 * f32_local25 - f32_local27,
								right = f32_local25 - f32_local27,
								top = -1 * f32_local25,
								bottom = f32_local25
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayOuterDotRightId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local25 + f32_local26,
								right = f32_local25 + f32_local26,
								top = -1 * f32_local25,
								bottom = f32_local25,
								material = f32_local5,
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
								left = -1 * f32_local25 + f32_local27,
								right = f32_local25 + f32_local27,
								top = -1 * f32_local25,
								bottom = f32_local25
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayOuterDotUpId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local25,
								right = f32_local25,
								top = -1 * f32_local25 - f32_local26,
								bottom = f32_local25 - f32_local26,
								material = f32_local5,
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
								left = -1 * f32_local25,
								right = f32_local25,
								top = -1 * f32_local25 - f32_local27,
								bottom = f32_local25 - f32_local27
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayOuterDotDownId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local25,
								right = f32_local25,
								top = -1 * f32_local25 + f32_local26,
								bottom = f32_local25 + f32_local26,
								material = f32_local5,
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
								left = -1 * f32_local25,
								right = f32_local25,
								top = -1 * f32_local25 + f32_local27,
								bottom = f32_local25 + f32_local27
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "WarbirdHudMainRocketCounter",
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
						alpha = 0.5
					},
					hidden = {
						alpha = 0
					}
				},
				handlers = {
					set_weapon = function ( f35_arg0, f35_arg1 )
						local f35_local0 = f35_arg1.value
						if f35_local0 == f0_local3 then
							f35_arg0:animateToState( "inactive", 0 )
						elseif f35_local0 == f0_local4 then
							f35_arg0:animateToState( "active", 0 )
						else
							f35_arg0:animateToState( "hidden", 0 )
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "RocketIcon",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = 127,
								width = f32_local34,
								top = 150,
								height = f32_local35,
								material = f32_local0
							}
						},
						children = {
							{
								type = "UIText",
								id = "RocketCountText",
								properties = {
									text = "x 0"
								},
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = true,
										topAnchor = true,
										bottomAnchor = false,
										left = 0,
										right = 0,
										bottom = -2,
										height = CoD.TextSettings.BodyFontSmall.Height,
										font = CoD.TextSettings.BodyFontSmall.Font,
										alignment = LUI.Alignment.Center,
										glow = Scorestreaks.GlowColor.InfoText
									}
								},
								handlers = {
									set_num_missiles = function ( f36_arg0, f36_arg1 )
										f36_arg0:setText( "x " .. f36_arg1.value )
									end
									
								}
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "WarbirdHudMainRocket",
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
					shown = {
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				handlers = {
					set_weapon = function ( f37_arg0, f37_arg1 )
						if f37_arg1.value == f0_local4 then
							f37_arg0:animateToState( "shown", 0 )
						else
							f37_arg0:animateToState( "hidden", 0 )
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayRocketId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local28 * f32_local38,
								right = f32_local28 * f32_local38,
								top = -1 * f32_local28 * f32_local38,
								bottom = f32_local28 * f32_local38,
								material = f32_local9,
								alpha = 1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local28,
								right = f32_local28,
								top = -1 * f32_local28,
								bottom = f32_local28
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayRocketDotId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local29,
								right = f32_local29,
								top = -1 * f32_local29,
								bottom = f32_local29,
								material = f32_local10,
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayRocketHorizonId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local23 * f32_local38,
								right = f32_local23 * f32_local38,
								top = -f32_local23 * f32_local38,
								bottom = f32_local23 * f32_local38,
								material = f32_local11,
								alpha = 1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local23,
								right = f32_local23,
								top = -f32_local23,
								bottom = f32_local23
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayRocketOuterCircleId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local30 * f32_local38,
								right = f32_local30 * f32_local38,
								top = -f32_local30 * f32_local38,
								bottom = f32_local30 * f32_local38,
								material = f32_local12,
								alpha = 1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local30,
								right = f32_local30,
								top = -f32_local30,
								bottom = f32_local30
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayRocketInnerCircleId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local31 * f32_local38,
								right = f32_local31 * f32_local38,
								top = -f32_local31 * f32_local38,
								bottom = f32_local31 * f32_local38,
								material = f32_local13,
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayRocketInnerBracketsId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local21 * f32_local38,
								right = f32_local21 * f32_local38,
								top = -f32_local21 * f32_local38,
								bottom = f32_local21 * f32_local38,
								material = f32_local14,
								alpha = 1
							},
							zoomed = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -f32_local21,
								right = f32_local21,
								top = -f32_local21,
								bottom = f32_local21
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "WarbirdHudMainRecon",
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
					shown = {
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				handlers = {
					set_weapon = function ( f38_arg0, f38_arg1 )
						if f38_arg1.value == f0_local5 then
							f38_arg0:animateToState( "shown", 0 )
						else
							f38_arg0:animateToState( "hidden", 0 )
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayReconId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -0.5 * f32_local36,
								right = 0.5 * f32_local36,
								top = -0.5 * f32_local37,
								bottom = 0.5 * f32_local37,
								material = f32_local1,
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayReconDotId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local29,
								right = f32_local29,
								top = -1 * f32_local29,
								bottom = f32_local29,
								material = f32_local10,
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayReconUpperOuterDotId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local25,
								right = f32_local25,
								top = -1 * f32_local25 - 125,
								bottom = f32_local25 - 125,
								material = f32_local5
							}
						}
					},
					{
						type = "UIImage",
						id = "WarbirdHudMainOverlayReconLowerOuterDotId",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = -1 * f32_local25,
								right = f32_local25,
								top = -1 * f32_local25 + 125,
								bottom = f32_local25 + 125,
								material = f32_local5
							}
						}
					}
				}
			}
		}
	}
end

local f0_local14 = function ( f39_arg0, f39_arg1 )
	local f39_local0 = 32
	local f39_local1 = 32
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		alpha = 0
	} )
	self.id = "WarbirdHudBuddyElems"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", function ( element, event )
		if event.value == 2 then
			element:animateToState( "active", 0 )
		else
			element:animateToState( "default", 0 )
		end
	end )
	local f39_local3 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDPrimaryPlayerInfo", {} )
	f39_local3.id = "warbirdprimaryPlayerInfo"
	self:addElement( f39_local3 )
	return self
end

LUI.MenuBuilder.registerDef( "WarbirdHudMain", f0_local9 )
LUI.MenuBuilder.registerDef( "WarbirdHudMiscElems", f0_local10 )
LUI.MenuBuilder.registerType( "WarbirdHudBuddyElems", f0_local14 )
LUI.MenuBuilder.registerDef( "WarbirdHudWeaponOverlay", f0_local13 )
LockTable( _M )
