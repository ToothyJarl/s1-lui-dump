local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 250
f0_local1 = 150
function InitHudElems( f1_arg0 )
	if not f1_arg0.strMap then
		f1_arg0.strMap = {
			on_you = "@MP_BUDDY_SPAWNED_ON_YOU",
			incoming = "@MP_BUDDY_INCOMING",
			err_combat = "@MP_BUDDY_ERR_COMBAT",
			err_pos = "@MP_BUDDY_ERR_POINT",
			wait_combat = "@MP_BUDDY_WAITING_COMBAT",
			wait_pos = "@MP_BUDDY_WAITING_POINT"
		}
	end
end

function UpdateBattleBuddySpawneeStatus( f2_arg0, f2_arg1 )
	if not Game.GetOmnvar( "ui_battlebuddy_showButtonPrompt" ) and f2_arg1.value ~= "none" then
		local f2_local0 = f2_arg0.strMap[f2_arg1.value]
		if f2_local0 ~= nil then
			_SetText( f2_arg0, f2_local0 )
			return 
		end
	end
	_HideElem( f2_arg0 )
end

function UpdateBattleBuddyStatus( f3_arg0, f3_arg1 )
	if f3_arg1.value ~= "none" then
		local f3_local0 = f3_arg0.strMap[f3_arg1.value]
		if f3_local0 ~= nil then
			_SetText( f3_arg0, f3_local0 )
			return 
		end
	end
	_HideElem( f3_arg0 )
end

function UpdateBattleBuddyTimer( f4_arg0, f4_arg1 )
	if f4_arg1.value > 0 then
		f4_arg0:setEndTime( f4_arg1.value )
		if f4_arg0.current_state ~= "active" then
			f4_arg0:animateToState( "active", f0_local0 )
			f4_arg0.current_state = "active"
		end
	elseif f4_arg0.current_state ~= "default" then
		f4_arg0:animateToState( "default", f0_local0 )
		f4_arg0.current_state = "default"
	end
end

function HideBattleBuddyTimer( f5_arg0, f5_arg1 )
	if f5_arg1.value <= 0 then
		_HideElem( f5_arg0 )
	end
end

function UpdateBattleBuddyCam( f6_arg0, f6_arg1 )
	if f6_arg1.value then
		f6_arg0:processEvent( {
			name = "bbcam_on"
		} )
		f6_arg0:dispatchEventToChildren( {
			name = "bbcam_on"
		} )
	else
		f6_arg0:processEvent( {
			name = "bbcam_off"
		} )
	end
end

function _SetText( f7_arg0, f7_arg1 )
	f7_arg0:animateToState( "active", f0_local1 )
	f7_arg0:setText( Engine.Localize( f7_arg1 ) )
end

function _HideElem( f8_arg0 )
	f8_arg0:animateToState( "default", f0_local1 )
end

function battleBuddyHudDef()
	return {
		type = "UIElement",
		id = "battleBuddyHud",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				alpha = 1
			}
		},
		children = {
			{
				type = "UIText",
				id = "battleBuddyStatusTextId",
				properties = {
					textStyle = CoD.TextStyle.Shadowed,
					text = "Buddy status text: "
				},
				states = {
					default = {
						bottomAnchor = true,
						bottom = -2 * CoD.TextSettings.BodyFont.Height,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Center,
						height = CoD.TextSettings.BodyFont.Height,
						width = 300,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				},
				handlers = {
					menu_create = InitHudElems,
					omnvar_update = {
						ui_battlebuddy_status = UpdateBattleBuddySpawneeStatus
					}
				}
			},
			{
				type = "UIElement",
				id = "battleBuddyCamContainerId",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = true,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				},
				handlers = {
					omnvar_update = {
						ui_battlebuddy_showButtonPrompt = UpdateBattleBuddyCam
					},
					bbcam_on = MBh.AnimateToState( "active", 0 ),
					bbcam_off = MBh.AnimateToState( "default", 0 )
				},
				children = {
					{
						type = "battleBuddyCornersDef"
					},
					{
						type = "battleBuddyTopLeftDef"
					},
					{
						type = "battleBuddyBottomDef"
					},
					{
						type = "battleBuddyDataDef"
					}
				}
			}
		}
	}
end

f0_local2 = function ()
	return {
		type = "UIImage",
		id = "battleBuddyTopLeftId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = false,
				top = 0,
				left = 0,
				height = 256,
				width = 0,
				material = RegisterMaterial( "kk_lowbar" )
			},
			active = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = false,
				top = 0,
				left = 0,
				height = 256,
				width = 512
			},
			opening = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = false,
				top = 0,
				left = 0,
				height = 256,
				width = 552
			}
		},
		handlers = {
			bbcam_on = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"opening",
					f0_local1
				},
				{
					"active",
					f0_local1
				}
			} ),
			omnvar_update = {
				ui_battlebuddy_timer_ms = HideBattleBuddyTimer
			}
		}
	}
end

local f0_local3 = function ()
	return {
		type = "UIImage",
		id = "battleBuddyBottomId",
		states = {
			default = {
				topAnchor = false,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				bottom = 200,
				height = 128,
				material = RegisterMaterial( "kk_lowbar" )
			},
			active = {
				topAnchor = false,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				bottom = -20,
				height = 128
			},
			opening = {
				topAnchor = false,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				bottom = 20,
				height = 128
			}
		},
		handlers = {
			bbcam_on = function ( f12_arg0, f12_arg1 )
				local f12_local0 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"opening",
						f0_local1
					},
					{
						"active",
						f0_local1
					}
				} )
				f12_local0( f12_arg0 )
				f12_arg0:dispatchEventToChildren( {
					name = "bbcam_on"
				} )
			end
			
		},
		children = {
			{
				type = "UIText",
				id = "battleBuddyCamStatusTextId",
				properties = {
					textStyle = CoD.TextStyle.Shadowed,
					text = "Buddy status text: "
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						top = 10 + CoD.TextSettings.BodyFont.Height,
						height = CoD.TextSettings.BodyFont.Height,
						width = 256,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Center,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				},
				handlers = {
					menu_create = InitHudElems,
					omnvar_update = {
						ui_battlebuddy_status = UpdateBattleBuddyStatus
					}
				}
			},
			{
				type = "UIText",
				id = "battleBuddyRandomSpawnTextId",
				properties = {
					textStlye = CoD.TextStyle.Shadowed,
					text = Engine.Localize( "@MP_BUDDY_PRESS_TO_RESPAWN" )
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = false,
						top = 2 * (10 + CoD.TextSettings.BodyFont.Height),
						height = CoD.TextSettings.BodyFont.Height,
						width = 256,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Center,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				},
				handlers = {
					bbcam_on = MBh.AnimateSequence( {
						{
							"default",
							0
						},
						{
							"active",
							f0_local0
						}
					} )
				}
			}
		}
	}
end

local f0_local4 = function ()
	local f13_local0 = RegisterMaterial( "hud_killcam_corner" )
	return {
		type = "UIElement",
		id = "battleBuddyCornersId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true
			}
		},
		children = {
			{
				type = "UIImage",
				id = "topLeftCornerId",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 0,
						left = 0,
						height = 512,
						width = 512,
						material = f13_local0,
						alpha = 1,
						zRot = 0
					}
				}
			},
			{
				type = "UIImage",
				id = "bottomLeftCornerId",
				states = {
					default = {
						topAnchor = false,
						leftAnchor = true,
						bottomAnchor = true,
						rightAnchor = false,
						bottom = 0,
						left = 0,
						height = 512,
						width = 512,
						material = f13_local0,
						alpha = 1,
						zRot = 90
					}
				}
			},
			{
				type = "UIImage",
				id = "bottomRightCornerId",
				states = {
					default = {
						topAnchor = false,
						leftAnchor = false,
						bottomAnchor = true,
						rightAnchor = true,
						bottom = 0,
						right = 0,
						height = 512,
						width = 512,
						material = f13_local0,
						alpha = 1,
						zRot = 180
					}
				}
			},
			{
				type = "UIImage",
				id = "topRightCornerId",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						bottomAnchor = false,
						rightAnchor = true,
						top = 0,
						right = 0,
						height = 512,
						width = 512,
						material = f13_local0,
						alpha = 1,
						zRot = 270
					}
				}
			}
		}
	}
end

local f0_local5 = function ()
	return {
		type = "UIElement",
		id = "battleBuddyDataId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true
			}
		},
		children = {
			{
				type = "UIText",
				id = "battleBuddyTimerTitleId",
				properties = {
					text = Engine.Localize( "@MP_BUDDY_TIME_UNTIL_SPAWN" )
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 32,
						left = -200,
						height = CoD.TextSettings.BodyFont.Height,
						width = 512,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Right,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				},
				handlers = {
					bbcam_on = MBh.AnimateSequence( {
						{
							"default",
							0
						},
						{
							"active",
							f0_local0
						}
					} ),
					omnvar_update = {
						ui_battlebuddy_timer_ms = HideBattleBuddyTimer
					}
				}
			},
			{
				type = "UICountdown",
				id = "battleBuddyTimerId",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = false,
						top = 53,
						left = -200,
						height = CoD.TextSettings.BodyFont.Height + 30,
						width = 512,
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.Alignment.Right,
						alpha = 0
					},
					active = {
						alpha = 1
					}
				},
				handlers = {
					omnvar_update = {
						ui_battlebuddy_timer_ms = UpdateBattleBuddyTimer
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "battleBuddyHudDef", battleBuddyHudDef )
LUI.MenuBuilder.registerDef( "battleBuddyTopLeftDef", f0_local2 )
LUI.MenuBuilder.registerDef( "battleBuddyBottomDef", f0_local3 )
LUI.MenuBuilder.registerDef( "battleBuddyCornersDef", f0_local4 )
LUI.MenuBuilder.registerDef( "battleBuddyDataDef", f0_local5 )
LockTable( _M )
