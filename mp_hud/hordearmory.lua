local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
DebugPrint( "Registering luitest menu" )
feederType = "class"
descriptionText = "none"
armoryIcon = ""
killstreaks = "uav orbital_strike_laser remote_mg_sentry_turret strafing_run_airstrike assault_ugv missile_strike warbird heavy_exosuit"
classKillstreaks = "uav heavy_exosuit sentry"
currentPlayerClass = ""
currentPlayerWeap = ""
currentPlayerWeapFull = ""
currentPlayerWeapSecondary = ""
playerExoAbility = ""
playerLethal = ""
hordeMenuFile = HordeMenuTable.File
f0_local0 = function ( f1_arg0, f1_arg1 )
	local f1_local0 = table.getn( f1_arg0 )
	for f1_local1 = 0, f1_local0, 1 do
		if f1_arg0[f1_local1] == f1_arg1 then
			return true
		end
	end
	return false
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	LUI.FlowManager.RequestCloseAllMenus( f2_arg0 )
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = Game.GetOmnvar( "ui_horde_armory_type" )
	if f3_local0 ~= "killstreak_armory" and f3_local0 ~= "perk_armory" then
		return 
	else
		local f3_local1 = Engine.GetLuiRoot()
		Engine.NotifyServer( "horde_exo_upgrade", 9999 )
		LUI.FlowManager.RequestCloseAllMenus( f3_arg0 )
		Engine.NotifyServer( "horde_reset_armory", 0 )
		f3_local1.feederType = "none"
	end
end

function horde_drop_cancel_popmenu()
	return {
		type = "generic_yesno_popup",
		id = "horde_drop_cancel_popmenu",
		properties = {
			popup_title = Engine.Localize( "@HORDE_ARMORY_CANCEL_REWARD" ),
			message_text = Engine.Localize( "@HORDE_ARMORY_CANCEL_REWARD_DESC" ),
			yes_action = f0_local2
		},
		handlers = {
			menu_create = updatePointValue,
			omnvar_update = {
				ui_horde_laststand = f0_local1,
				ui_horde_show_armory = f0_local1
			}
		}
	}
end

local f0_local3 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0
	local f5_local1, f5_local2 = nil
	if f5_local0 ~= "none" then
		local f5_local3 = string.find( f5_local0, "_" )
		if f5_local3 ~= nil then
			f5_local1 = string.sub( f5_local0, 1, f5_local3 - 1 )
			if f5_local1 == "iw5" then
				f5_local1 = string.sub( f5_local0, 1, string.find( f5_local0, "_", f5_local3 + 1 ) - 1 )
			end
			if string.find( f5_local1, "loot" ) then
				f5_local1 = string.sub( f5_local0, 1, string.find( f5_local0, "loot" ) - 1 )
			end
		end
		f5_local2 = f5_local1 .. "_mp"
		if string.find( f5_local0, "mors" ) then
			f5_local2 = "iw5_mors_mp_morsscope"
		elseif string.find( f5_local0, "gm6" ) then
			f5_local2 = "iw5_gm6_mp_gm6scope"
		elseif string.find( f5_local0, "thor" ) then
			f5_local2 = "iw5_thor_mp_thorscope"
		elseif string.find( f5_local0, "m990" ) then
			f5_local2 = "iw5_m990_mp_m990scope"
		elseif string.find( f5_local0, "sac3" ) then
			f5_local2 = "iw5_sac3_mp_akimbosac3"
		elseif string.find( f5_local0, "xmg" ) then
			f5_local2 = "iw5_exoxmg_mp_akimboxmg"
		end
		if f5_arg1 then
			return f5_local1
		else
			return f5_local2
		end
	else
		
	end
end

local f0_local4 = function ( f6_arg0, f6_arg1 )
	if (string.find( f6_arg1, "optics" ) or string.find( f6_arg1, "variable" ) or string.find( f6_arg1, "scope" )) and (string.find( f6_arg0, "optics" ) or string.find( f6_arg0, "variable" ) or string.find( f6_arg0, "scope" )) then
		return true
	else
		return false
	end
end

local f0_local5 = function ( f7_arg0, f7_arg1 )
	local f7_local0 = ""
	local f7_local1 = ""
	local f7_local2, f7_local3 = nil
	local f7_local4 = ""
	f7_local2 = string.find( f7_arg0, "_" )
	f7_local4 = string.sub( f7_arg0, f7_local2 + 1, string.find( f7_arg0, "_", f7_local2 + 1 ) - 1 )
	if f7_arg1 == "scopevz" then
		f7_arg1 = f7_local4 .. "scopevz"
	end
	if string.find( f7_arg0, "optics" ) then
		f7_local0 = "optics"
	elseif string.find( f7_arg0, "variable" ) then
		f7_local0 = "variable"
	elseif string.find( f7_arg0, "variable" ) then
		f7_local0 = "variable"
	elseif string.find( f7_arg0, "scope" ) then
		f7_local0 = f7_local4 .. "scope"
	end
	f7_local2 = string.find( f7_arg0, f7_local0 )
	f7_local3 = string.find( f7_arg0, "_", f7_local2 )
	return string.gsub( f7_arg0, string.sub( f7_arg0, f7_local2, f7_local3 and f7_local3 - 1 ), f7_arg1 )
end

local f0_local6 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = Engine.GetLuiRoot()
	local f8_local1 = f8_arg1.value
	if f8_arg1.value ~= 0 then
		f8_local0.currentPlayerWeapSecondary = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f8_local1, HordeMenuTable.Cols.Ref )
	end
end

local f0_local7 = function ( f9_arg0 )
	local f9_local0 = Engine.GetLuiRoot()
	if f9_local0.currentPlayerClass == "heavy" and f9_arg0 == "iw5_pbw_mp" then
		return true
	elseif f9_local0.currentPlayerClass == "support" and f9_arg0 == "iw5_vbr_mp" then
		return true
	else
		return false
	end
end

local f0_local8 = function ( f10_arg0 )
	local f10_local0 = Engine.GetLuiRoot()
	if f10_local0.currentPlayerClass == "light" and f10_arg0 == "frag_grenade_horde_mp" then
		return true
	elseif f10_local0.currentPlayerClass == "heavy" and f10_arg0 == "frag_grenade_horde_mp" then
		return true
	elseif f10_local0.currentPlayerClass == "support" and f10_arg0 == "frag_grenade_horde_mp" then
		return true
	elseif f10_local0.currentPlayerClass == "demolition" and f10_arg0 == "contact_grenade_horde_mp" then
		return true
	else
		return false
	end
end

local f0_local9 = function ( f11_arg0 )
	local f11_local0 = Engine.GetLuiRoot()
	if f11_local0.currentPlayerClass == "light" and f11_arg0 == "exohoverhorde_equipment_mp" then
		return true
	elseif f11_local0.currentPlayerClass == "heavy" and f11_arg0 == "exoshieldhorde_equipment_mp" then
		return true
	elseif f11_local0.currentPlayerClass == "support" and f11_arg0 == "exocloakhorde_equipment_mp" then
		return true
	elseif f11_local0.currentPlayerClass == "demolition" and f11_arg0 == "exorepulsor_equipment_mp" then
		return true
	else
		return false
	end
end

local f0_local10 = function ( f12_arg0 )
	local f12_local0 = {
		"iw5_dlcgun1"
	}
	local f12_local1 = {
		"iw5_dlcgun1_mp"
	}
	local f12_local2, f12_local3, f12_local4, f12_local5, f12_local6 = nil
	for f12_local7 = 1, table.getn( f12_local0 ), 1 do
		f12_local2 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f12_local0[f12_local7], StatsTable.Cols.GUID )
		f12_local1[f12_local1[f12_local7]], f12_local5, f12_local6 = Cac.GetItemLockState( f12_arg0, f12_local2, Engine.LookupStatsTableColumnForGUID( f12_local2, StatsTable.Cols.Ref ), true )
	end
	return f12_local1
end

local f0_local11 = function ()
	if GameX.IsSplitscreen() then
		return -110
	else
		return 0
	end
end

local f0_local12 = function ()
	return {
		type = "UIText",
		properties = {
			text = ""
		},
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = true,
				top = 6,
				left = 60,
				right = -60,
				height = CoD.TextSettings.BodyFont24.Height,
				font = CoD.TextSettings.BodyFont24.Font,
				alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Right )
			}
		}
	}
end

local f0_local13 = function ()
	return {
		type = "UIText",
		properties = {
			text = ""
		},
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = true,
				top = 6,
				left = 280,
				right = -280,
				height = CoD.TextSettings.BodyFont.Height - 6,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Right )
			}
		}
	}
end

local f0_local14 = function ()
	local f16_local0 = {
		type = "UIImage",
		states = {
			default = CoD.ColorizeState( Colors.yellow, {
				topAnchor = true,
				leftAnchor = false,
				bottomAnchor = false,
				top = 2,
				width = 24,
				height = 24,
				material = RegisterMaterial( "upgrade_point_icon" ),
				alpha = 0
			} ),
			active = CoD.ColorizeState( Colors.yellow, {
				alpha = 1
			} ),
			cantafford = CoD.ColorizeState( Colors.red, {
				alpha = 1
			} )
		}
	}
	if Engine.IsRightToLeftLanguage() then
		f16_local0.states.default.leftAnchor = true
		f16_local0.states.default.left = 32
	else
		f16_local0.states.default.rightAnchor = true
		f16_local0.states.default.right = -32
	end
	return f16_local0
end

local f0_local15 = function ( f17_arg0, f17_arg1 )
	return {
		type = "UIHorizontalNetworkedList",
		id = "reward_row" .. f17_arg0,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				height = 84,
				spacing = 16
			}
		},
		childrenFeeder = f17_arg1
	}
end

function hordeRewardButton()
	return {
		type = "UIButton",
		id = "generic_id",
		properties = {
			button_text = "",
			desc = "",
			icon = RegisterMaterial( "white" )
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 90,
				top = 0,
				bottom = 90
			}
		},
		children = {
			{
				type = "UIImage",
				id = "ability_icon",
				states = {
					default = CoD.ColorizeState( Colors.white, {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						width = 64,
						height = 64,
						material = MBh.Property( "icon" ),
						alpha = 1,
						scale = 0
					} ),
					focused = CoD.ColorizeState( Colors.black, {
						scale = 0.1
					} ),
					unfocused = CoD.ColorizeState( Colors.black, {
						scale = 0
					} )
				},
				handlers = {
					button_over = MBh.AnimateSequence( {
						{
							"unfocused",
							0
						},
						{
							"focused",
							100
						},
						{
							"unfocused",
							100
						}
					} ),
					button_up = MBh.AnimateToState( "default", 0 )
				}
			}
		}
	}
end

function ButtonMenuActionMenu( f19_arg0, f19_arg1 )
	local f19_local0 = f19_arg0:getChildById( "infoText" )
	local f19_local1 = f19_arg0.properties.upgrade
	local f19_local2 = Engine.GetLuiRoot()
	if f19_arg0.properties.menu == "ammo" then
		Engine.NotifyServer( "horde_weapon_upgrade", 9 )
	else
		f19_local2.feederType = f19_arg0.properties.menu
		f19_arg0:dispatchEventToRoot( {
			name = "menu_refresh"
		} )
		f19_local2.currentPlayerWeapFull = Game.GetPlayerWeaponName()
		f19_local2.currentPlayerWeap = f0_local3( f19_local2.currentPlayerWeapFull, false )
		Engine.NotifyServer( "horde_reset_armory", 0 )
	end
end

function ButtonMenuActionReward( f20_arg0, f20_arg1 )
	local f20_local0 = Engine.GetLuiRoot()
	Engine.NotifyServer( f20_arg0.properties.upgrade_type, f20_arg0.properties.upgrade_index )
	LUI.FlowManager.RequestLeaveMenu( f20_arg0 )
	Engine.NotifyServer( "horde_reset_armory", 0 )
	f20_local0.feederType = "none"
end

function ButtonMenuActionUpgrade( f21_arg0, f21_arg1 )
	local f21_local0 = Engine.GetLuiRoot()
	f21_local0.purchaseInProgress = true
	f21_local0.unlockBackButtonTime = Game.GetTime() / 1000
	Engine.NotifyServer( f21_arg0.properties.upgrade_type, f21_arg0.properties.upgrade_index )
end

function ButtonMenuOver( f22_arg0, f22_arg1 )
	descriptionText = f22_arg0.properties.desc_text
	local f22_local0 = f22_arg0.properties.icon
	f22_arg0:dispatchEventToRoot( {
		name = "update_description"
	} )
	if f22_local0 and f22_arg0.properties.icon ~= "" then
		armoryIcon = RegisterMaterial( f22_arg0.properties.icon )
	else
		armoryIcon = ""
	end
	f22_arg0:dispatchEventToRoot( {
		name = "update_icon"
	} )
end

local f0_local16 = function ( f23_arg0, f23_arg1 )
	local f23_local0 = Game.GetOmnvar( "horde_first_spawn" )
	local f23_local1 = Game.GetOmnvar( "ui_horde_armory_type" )
	local f23_local2 = Engine.GetLuiRoot()
	if f23_local2.purchaseInProgress and Game.GetTime() / 1000 - f23_local2.unlockBackButtonTime < 2 then
		return 
	end
	f23_local2.purchaseInProgress = false
	if not f23_local0 then
		if f23_local2.feederType == "weapons" or f23_local2.feederType == "equipment" or f23_local2.feederType == "attachments" or f23_local2.feederType == "optics" then
			f23_local2.feederType = "equipment_armory"
			f23_arg0:dispatchEventToRoot( {
				name = "menu_refresh"
			} )
			f23_arg0:dispatchEventToRoot( {
				name = "gain_focus"
			} )
		elseif f23_local2.feederType == "stats" or f23_local2.feederType == "class" or f23_local2.feederType == "abilities" or f23_local2.feederType == "class_ability" then
			f23_local2.feederType = "exo_armory"
			f23_arg0:dispatchEventToRoot( {
				name = "menu_refresh"
			} )
			f23_arg0:dispatchEventToRoot( {
				name = "gain_focus"
			} )
		elseif f23_local2.feederType == "smg" or f23_local2.feederType == "assault" or f23_local2.feederType == "shotgun" or f23_local2.feederType == "sniper" or f23_local2.feederType == "heavy_weapons" or f23_local2.feederType == "pistol" or f23_local2.feederType == "launcher" then
			f23_local2.feederType = "weapons"
			f23_arg0:dispatchEventToRoot( {
				name = "menu_refresh"
			} )
			f23_arg0:dispatchEventToRoot( {
				name = "gain_focus"
			} )
		elseif f23_local2.feederType == "light_abilities" or f23_local2.feederType == "heavy_abilities" or f23_local2.feederType == "support_abilities" or f23_local2.feederType == "drone_abilities" then
			f23_local2.feederType = "class_ability"
			f23_arg0:dispatchEventToRoot( {
				name = "menu_refresh"
			} )
			f23_arg0:dispatchEventToRoot( {
				name = "gain_focus"
			} )
		elseif f23_local2.feederType == "uav" or f23_local2.feederType == "missile" or f23_local2.feederType == "laser" or f23_local2.feederType == "sentry" or f23_local2.feederType == "ugv" or f23_local2.feederType == "strafing_run" or f23_local2.feederType == "warbird" or f23_local2.feederType == "heavy_exosuit" then
			f23_local2.feederType = "class_ability"
			f23_arg0:dispatchEventToRoot( {
				name = "menu_refresh"
			} )
			f23_arg0:dispatchEventToRoot( {
				name = "gain_focus"
			} )
		elseif f23_local1 == "perk_armory" or f23_local1 == "killstreak_armory" then
			LUI.FlowManager.RequestPopupMenu( f23_arg0, "horde_drop_cancel_popmenu", false, f23_arg1.controller )
		else
			LUI.FlowManager.RequestLeaveMenu( f23_arg0 )
			Engine.NotifyServer( "horde_reset_armory", 2 )
			f23_local2.feederType = "none"
		end
	end
end

local f0_local17 = function ( f24_arg0, f24_arg1 )
	f24_arg0:setText( Engine.Localize( Game.GetOmnvar( "ui_horde_player_points" ) ) )
end

local f0_local18 = function ( f25_arg0, f25_arg1 )
	local f25_local0 = Engine.GetLuiRoot()
	if f25_arg1.value == 0 then
		f25_arg0:setText( Engine.Localize( "@HORDE_ARMORY_PURCHASE_FAIL" ) )
	elseif f25_arg1.value == 1 then
		f25_arg0:setText( Engine.Localize( "@HORDE_ARMORY_FAIL_EQUIPPED" ) )
	elseif f25_arg1.value == 2 then
		f25_arg0:setText( Engine.Localize( "@HORDE_ARMORY_FAIL_ATTACHMENTS" ) )
	elseif f25_arg1.value == 3 then
		f25_arg0:setText( Engine.Localize( "@HORDE_STAT_MAXED" ) )
	elseif f25_arg1.value == 4 then
		f25_arg0:setText( Engine.Localize( "@HORDE_ARMORY_FAIL_JAMMED" ) )
	elseif f25_arg1.value == 5 then
		f25_arg0:setText( Engine.Localize( "@HORDE_ARMORY_FAIL_AMMO" ) )
	elseif f25_arg1.value == 6 then
		f25_arg0:setText( Engine.Localize( "@HORDE_ARMORY_FAIL_BATTERY" ) )
	end
	f25_local0.purchaseInProgress = false
	local f25_local1 = MBh.AnimateSequence( {
		{
			"flash",
			0,
			true,
			true
		},
		{
			"default",
			100,
			true,
			true
		},
		{
			"flash",
			100,
			true,
			true
		},
		{
			"flash",
			700,
			true,
			true
		},
		{
			"default",
			100,
			true,
			true
		}
	} )
	f25_local1( f25_arg0, {} )
end

local f0_local19 = function ( f26_arg0, f26_arg1 )
	local f26_local0 = f26_arg0.properties.stat
	local f26_local1 = f26_arg0.properties.stat_max
	local f26_local2 = f26_arg0:getChildById( "statLevel" )
	local f26_local3 = f26_arg0:getChildById( "infoText" )
	local f26_local4 = f26_arg0:getChildById( "costIcon" )
	local f26_local5 = Engine.GetLuiRoot()
	local f26_local6 = Game.GetOmnvar( "ui_horde_flip" )
	if f26_arg1.omnvar == f26_local0 then
		f26_local2:setText( f26_arg1.value )
		if f26_local1 - 1 < tonumber( Game.GetOmnvar( f26_local0 ) ) then
			f26_local2:setRGB( 255, 0, 0 )
			f26_local4:animateToState( "default", 0 )
			f26_local3:setRGB( Colors.red.r, Colors.red.g, Colors.red.b )
			f26_local3:setText( Engine.Localize( "@HORDE_ARMORY_STAT_MAX" ) )
		end
	end
	f26_local5.purchaseInProgress = false
	f26_arg0:dispatchEventToRoot( {
		name = "menu_refresh"
	} )
end

local f0_local20 = function ( f27_arg0, f27_arg1 )
	local f27_local0 = tonumber( f27_arg0.properties.upgrade_index )
	local f27_local1 = f27_arg0.properties.upgrade_type
	local f27_local2 = f27_arg0.properties.upgrade
	local f27_local3 = f27_arg0:getChildById( "infoText" )
	local f27_local4 = f27_arg0:getChildById( "costIcon" )
	local f27_local5 = Game.GetPlayerWeaponName()
	local f27_local6 = Game.GetOmnvar( "ui_horde_allow_classchange" )
	local f27_local7 = Engine.GetLuiRoot()
	local f27_local8 = ""
	local f27_local9 = ""
	if f27_arg1.value == f27_local0 then
		f27_local3:setText( Engine.Localize( "@HORDE_ARMORY_EQUIPPED" ) )
		f27_local3:setRGB( Colors.yellow.r, Colors.yellow.g, Colors.yellow.b )
		f27_local4:animateToState( "default", 0 )
		if (f27_local2 == "light" or f27_local2 == "heavy" or f27_local2 == "support" or f27_local2 == "demolition") and f27_local6 then
			f27_local7.currentPlayerClass = f27_local2
		end
		if f27_local1 == "horde_ability_upgrade" then
			if string.find( killstreaks, f27_local7.feederType ) then
				f27_local7.hordeScorestreakUpgrades[#f27_local7.hordeScorestreakUpgrades + 1] = f27_local2
				if f27_local2 == "sentry_machinegun_turret" or f27_local2 == "sentry_energy_turret" or f27_local2 == "sentry_rocket_turret" then
					if f27_local2 == "sentry_machinegun_turret" then
						f27_local8 = "sentry_machinegun_turret"
						for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
							if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 then
								table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
							end
						end
						f27_local8 = "sentry_energy_turret"
						for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
							if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 then
								table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
							end
						end
						f27_local8 = "sentry_rocket_turret"
						for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
							if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 then
								table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
							end
						end
					elseif f27_local2 == "sentry_energy_turret" then
						f27_local8 = "sentry_rocket_turret"
						for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
							if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 then
								table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
							end
						end
					elseif f27_local2 == "sentry_rocket_turret" then
						f27_local8 = "sentry_energy_turret"
						for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
							if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 then
								table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
							end
						end
					end
				elseif f27_local2 == "warbird_ai_attack" or f27_local2 == "warbird_ai_follow" then
					if f27_local2 == "warbird_ai_attack" then
						f27_local8 = "warbird_ai_follow"
					elseif f27_local2 == "warbird_ai_follow" then
						f27_local8 = "warbird_ai_attack"
					end
					for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
						if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 then
							table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
						end
					end
				elseif f27_local2 == "missile_strike_cluster" or f27_local2 == "missile_strike_hellfire" or f27_local2 == "missile_strike_chem" then
					if f27_local2 == "missile_strike_cluster" then
						f27_local8 = "missile_strike_hellfire"
						f27_local9 = "missile_strike_chem"
					elseif f27_local2 == "missile_strike_hellfire" then
						f27_local8 = "missile_strike_cluster"
						f27_local9 = "missile_strike_chem"
					elseif f27_local2 == "missile_strike_chem" then
						f27_local8 = "missile_strike_cluster"
						f27_local9 = "missile_strike_hellfire"
					end
					for f27_local10 = 1, table.getn( f27_local7.hordeScorestreakUpgrades ), 1 do
						if f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local8 or f27_local7.hordeScorestreakUpgrades[f27_local10] == f27_local9 then
							table.remove( f27_local7.hordeScorestreakUpgrades, f27_local10 )
						end
					end
				end
			end
		elseif f27_local1 == "horde_weapon_upgrade" then
			if string.find( f27_local2, "iw5_" ) then
				f27_local7.currentPlayerWeap = f0_local3( f27_local2, false )
				f27_local7.currentPlayerWeapFull = f27_local7.currentPlayerWeap
			elseif f0_local4( f27_local2, f27_local7.currentPlayerWeapFull ) then
				f27_local7.currentPlayerWeapFull = f0_local5( f27_local7.currentPlayerWeapFull, f27_local2 )
			else
				f27_local7.currentPlayerWeapFull = f27_local7.currentPlayerWeapFull .. "_" .. f27_local2
			end
		elseif f27_local1 == "horde_exo_upgrade" then
			f27_local7.playerExoAbility = f27_local2
		elseif f27_local1 == "horde_equipment_upgrade" then
			f27_local7.playerLethal = f27_local2
		end
	end
	f27_local7.purchaseInProgress = false
	f27_arg0:dispatchEventToRoot( {
		name = "menu_refresh"
	} )
end

local f0_local21 = function ( f28_arg0, f28_arg1 )
	if armoryIcon ~= "" then
		local f28_local0, f28_local1 = GetMaterialDimensions( armoryIcon )
		if f28_local0 > 256 then
			f28_arg0:animateToState( "wide", 0 )
		else
			f28_arg0:animateToState( "small", 0 )
		end
		CoD.SetMaterial( f28_arg0, armoryIcon )
		Engine.CacheMaterial( armoryIcon )
	else
		f28_arg0:animateToState( "default", 0 )
	end
end

local f0_local22 = function ( f29_arg0, f29_arg1 )
	local f29_local0 = Engine.GetLuiRoot()
	if armoryIcon ~= "" then
		local f29_local1, f29_local2 = GetMaterialDimensions( armoryIcon )
		if f29_local1 > 256 then
			f29_arg0:animateToState( "default", 0 )
		else
			f29_arg0:animateToState( "wide", 0 )
		end
	else
		f29_arg0:animateToState( "wide_no_icon", 0 )
	end
	f29_arg0:setText( Engine.Localize( descriptionText ) )
end

local f0_local23 = function ( f30_arg0, f30_arg1 )
	if f30_arg1 == "sentry_machinegun_turret" then
		if f0_local0( f30_arg0, "sentry_energy_turret" ) then
			return false
		elseif f0_local0( f30_arg0, "sentry_rocket_turret" ) then
			return false
		else
			return true
		end
	else
		return f0_local0( f30_arg0, f30_arg1 )
	end
end

local f0_local24 = function ( f31_arg0 )
	local f31_local0 = Engine.GetLuiRoot()
	if f31_local0.currentPlayerClass and (f31_arg0 == "light" or f31_arg0 == "heavy" or f31_arg0 == "support" or f31_arg0 == "demolition") and f31_arg0 == f31_local0.currentPlayerClass then
		return true
	elseif f31_local0.currentPlayerWeapFull and string.find( f31_local0.currentPlayerWeapFull, f31_arg0 ) then
		return true
	elseif f31_local0.currentPlayerWeap and f31_arg0 == f31_local0.currentPlayerWeap then
		return true
	elseif f31_local0.currentPlayerWeapSecondary and string.find( f31_local0.currentPlayerWeapSecondary, f31_arg0 ) then
		return true
	elseif f0_local23( f31_local0.hordeScorestreakUpgrades, f31_arg0 ) then
		return true
	elseif f31_local0.playerLethal and f31_arg0 == f31_local0.playerLethal then
		return true
	elseif f31_local0.playerExoAbility and f31_arg0 == f31_local0.playerExoAbility then
		return true
	else
		return false
	end
end

function buttonDisabledFunc( f32_arg0, f32_arg1 )
	local f32_local0 = Engine.GetDvarInt( "horde_unlock_all" )
	local f32_local1 = Game.GetOmnvar( "ui_horde_round_number_unlock" )
	local f32_local2 = Game.GetOmnvar( "ui_horde_player_points" )
	local f32_local3 = Game.GetOmnvar( "ui_horde_flip" )
	local f32_local4 = f32_arg0:getChildById( "infoText" )
	local f32_local5 = f32_arg0:getChildById( "costIcon" )
	local f32_local6 = f32_arg0.properties.stat
	local f32_local7 = tonumber( f32_arg0.properties.stat_max )
	local f32_local8 = f32_arg0.properties.upgrade
	local f32_local9 = f32_arg0:getChildById( "statLevel" )
	local f32_local10 = tonumber( f32_arg0.properties.cost )
	local f32_local11 = tonumber( f32_arg0.properties.unlock_wave )
	local f32_local12 = 0
	local f32_local13 = Engine.GetLuiRoot()
	if not f32_local13.hordeScorestreakUpgrades then
		f32_local13.hordeScorestreakUpgrades = {}
	end
	if f32_local0 == 1 then
		return false
	elseif f32_local13.currentPlayerWeap and f32_local8 and (f32_local13.feederType == "optics" or f32_local13.feederType == "attachments") and not string.find( Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Ref, f32_local13.currentPlayerWeap, HordeMenuTable.Cols.Modules ), f32_local8, nil, true ) then
		f32_local4:setText( Engine.Localize( "@HORDE_ARMORY_NA" ) )
		return true
	elseif f32_local1 < f32_local11 and f32_local3 < 1 and not f0_local7( f32_local8 ) and not f0_local8( f32_local8 ) and not f0_local9( f32_local8 ) then
		f32_local4:setText( Engine.Localize( "@HORDE_ARMORY_ROUND_N", f32_arg0.properties.unlock_wave ) )
		f32_local4:setRGB( Colors.red.r, Colors.red.g, Colors.red.b )
		f32_local5:animateToState( "default", 0 )
		return true
	elseif f32_local8 and f0_local24( f32_local8 ) then
		f32_local4:setText( Engine.Localize( "@HORDE_ARMORY_EQUIPPED" ) )
		f32_local4:setRGB( Colors.yellow.r, Colors.yellow.g, Colors.yellow.b )
		f32_local5:animateToState( "default", 0 )
		if f32_local8 == f32_local13.currentPlayerWeapSecondary then
			f32_local4:setText( Engine.Localize( "@HORDE_ARMORY_OWNED" ) )
			f32_local4:setRGB( Colors.red.r, Colors.red.g, Colors.red.b )
		end
	elseif f32_local10 and f32_local10 > 0 then
		if f32_local6 then
			local f32_local14 = Game.GetOmnvar( f32_local6 )
			if f32_local14 > 9 then
				f32_local10 = 10 + math.floor( (f32_local14 - 10) * 0.5, 1 )
			elseif f32_local14 > 7 then
				f32_local10 = f32_local10 + 3
			elseif f32_local14 > 5 then
				f32_local10 = f32_local10 + 2
			elseif f32_local14 > 2 then
				f32_local10 = f32_local10 + 1
			end
		end
		f32_local4:setText( f32_local10 )
		if f32_local2 < f32_local10 then
			f32_local5:animateToState( "cantafford", 0 )
			f32_local4:setRGB( Colors.red.r, Colors.red.g, Colors.red.b )
		else
			f32_local4:setRGB( Colors.white.r, Colors.white.g, Colors.white.b )
			f32_local5:animateToState( "active", 0 )
		end
	end
	if f32_local6 then
		f32_local9:setText( Game.GetOmnvar( f32_local6 ) )
		if f32_local7 - 1 < tonumber( Game.GetOmnvar( f32_local6 ) ) then
			f32_local9:setRGB( 255, 0, 0 )
			f32_local5:animateToState( "default", 0 )
			f32_local4:setRGB( Colors.red.r, Colors.red.g, Colors.red.b )
			f32_local4:setText( Engine.Localize( "@HORDE_ARMORY_STAT_MAX" ) )
		end
	end
	return false
end

function buttonDisabledMenu( f33_arg0, f33_arg1 )
	local f33_local0 = f33_arg0.properties.menu
	local f33_local1 = Game.GetOmnvar( "ui_horde_player_class" )
	local f33_local2 = f33_arg0.properties.classRestriction
	local f33_local3 = f33_arg0:getChildById( "infoText" )
	local f33_local4 = f33_arg0:getChildById( "costIcon" )
	local f33_local5 = tonumber( f33_arg0.properties.cost )
	local f33_local6 = Game.GetOmnvar( "ui_horde_player_points" )
	local f33_local7 = MatchRules.GetData( "hordeData", "supportDropsOff" )
	local f33_local8 = Engine.GetLuiRoot()
	if f33_local8.feederType == "weapons" and not string.find( f33_local2, f33_local1 ) and Game.GetOmnvar( "horde_has_weaponsfree" ) == 0 then
		return true
	elseif f33_local7 and f33_local8.feederType == "class_ability" and not string.find( classKillstreaks, f33_local0 ) then
		return true
	elseif f33_local8.currentPlayerClass == f33_arg0.properties.upgrade then
		f33_local3:setText( Engine.Localize( "@HORDE_ARMORY_EQUIPPED" ) )
		f33_local3:setRGB( Colors.yellow.r, Colors.yellow.g, Colors.yellow.b )
		f33_local4:animateToState( "default", 0 )
	elseif f33_local5 and f33_local5 > 0 then
		if f33_local6 < f33_local5 then
			f33_local4:animateToState( "cantafford", 0 )
			f33_local3:setText( f33_local5 )
			f33_local3:setRGB( Colors.red.r, Colors.red.g, Colors.red.b )
		else
			f33_local3:setRGB( Colors.white.r, Colors.white.g, Colors.white.b )
			f33_local3:setText( f33_local5 )
			f33_local4:animateToState( "active", 0 )
		end
	else
		f33_local3:setText( "" )
	end
	return false
end

local f0_local25 = function ( f34_arg0, f34_arg1 )
	local f34_local0 = Engine.GetLuiRoot()
	f34_local0.currentPlayerWeapFull = Game.GetPlayerWeaponName()
	f34_local0.currentPlayerWeap = f0_local3( f34_local0.currentPlayerWeapFull, false )
	f34_local0.currentPlayerClass = Game.GetOmnvar( "ui_horde_player_class" )
	f34_local0.playerExoAbility = Game.GetPlayerSmokeWeapon()
	f34_local0.playerLethal = Game.GetPlayerFragWeapon()
	f34_local0.purchaseInProgress = false
	f34_local0.dlcGunUnlockStatus = f0_local10( f34_arg1.controller )
	if not f34_local0.currentPlayerWeapSecondary then
		f34_local0.currentPlayerWeapSecondary = ""
	end
	if not f34_local0.hordePlayerPerks then
		f34_local0.hordePlayerPerks = {}
	end
	if Engine.IsSurvivalMode() then
		local f34_local1 = Engine.GetLuiRoot()
		if f34_local1 and f34_local1.hudManager and f34_local1.hudManager.hud then
			local f34_local2 = f34_local1.hudManager.hud.scoreboard
			if f34_local2 then
				f34_local2:processEvent( {
					name = "close_scoreboard"
				} )
			end
		end
	end
	Engine.NotifyServer( "ui_horde_secondary_index", -1 )
	f34_arg0:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 120 + f0_local11(),
		bottom = GenericTitleBarDims.TitleBarHeight + 480 + f0_local11(),
		left = 460,
		right = 940
	} )
	f34_arg0:animateToState( "default", 0 )
end

local f0_local26 = function ( f35_arg0, f35_arg1 )
	local f35_local0 = Engine.GetLuiRoot()
	f35_local0.purchaseInProgress = false
	if f35_local0.feedertype ~= "none" then
		Engine.NotifyServer( "horde_reset_armory", 2 )
		f35_local0.feederType = "none"
	end
end

local f0_local27 = function ( f36_arg0, f36_arg1 )
	local f36_local0 = Engine.GetLuiRoot()
	f36_local0.purchaseInProgress = false
	if f36_arg1.value == 0 then
		LUI.FlowManager.RequestLeaveMenu( f36_arg0 )
		f36_local0.feederType = "none"
	end
end

local f0_local28 = function ( f37_arg0 )
	local f37_local0 = Game.GetPlayerWeaponClass( 1 )
	local f37_local1 = Game.GetPlayerWeaponName()
	local f37_local2 = Game.GetOmnvar( "ui_horde_armory_type" )
	local f37_local3 = Game.GetOmnvar( "ui_horde_player_class" )
	local f37_local4 = Game.GetOmnvar( "horde_has_weaponsfree" )
	local f37_local5 = Game.GetOmnvar( "ui_horde_round_number" )
	local f37_local6 = Game.GetOmnvar( "ui_horde_flip" )
	local f37_local7 = 8
	local f37_local8 = Engine.GetLuiRoot()
	if not f37_local8.feederType then
		f37_local8.feederType = feederType
	end
	if f37_local5 > 8 or f37_local6 > 0 then
		f37_local7 = 9
	end
	if f37_local2 == "class" then
		f37_local8.feederType = "class"
	end
	if not f37_local8.hordePlayerPerks then
		f37_local8.hordePlayerPerks = {}
	end
	if f37_local2 == "exo_armory" or f37_local8.feederType == "exo_armory" then
		Engine.NotifyServer( "horde_reset_armory", 0 )
		return armoryFeeder( 1, 4 )
	elseif f37_local2 == "equipment_armory" or f37_local8.feederType == "equipment_armory" then
		Engine.NotifyServer( "horde_reset_armory", 0 )
		return armoryFeeder( 5, 9 )
	elseif f37_local2 == "killstreak_armory" then
		return rewardCrateFeeder( 1000, 1007 )
	elseif f37_local2 == "perk_armory" then
		if table.getn( f37_local8.hordePlayerPerks ) < f37_local7 then
			if f37_local5 > 14 or f37_local6 > 0 then
				return rewardCrateFeeder( 2000, 2008 )
			else
				return rewardCrateFeeder( 2000, 2007 )
			end
		else
			return rewardCrateFeeder( 2010, 2010 )
		end
	elseif f37_local8.feederType == "class" then
		return upgradeFeeder( 100, 103 )
	elseif f37_local8.feederType == "weapons" then
		return armoryFeeder( 20, 26 )
	elseif f37_local8.feederType == "class_ability" then
		return armoryFeeder( 4000, 4006 )
	elseif f37_local8.feederType == "uav" then
		return upgradeFeeder( 5000, 5001 )
	elseif f37_local8.feederType == "laser" then
		return upgradeFeeder( 5100, 5102 )
	elseif f37_local8.feederType == "sentry" then
		return upgradeFeeder( 5200, 5204 )
	elseif f37_local8.feederType == "missile" then
		return upgradeFeeder( 5300, 5303 )
	elseif f37_local8.feederType == "strafing_run" then
		return upgradeFeeder( 5400, 5400 )
	elseif f37_local8.feederType == "ugv" then
		return upgradeFeeder( 5500, 5501 )
	elseif f37_local8.feederType == "warbird" then
		return upgradeFeeder( 5600, 5603 )
	elseif f37_local8.feederType == "heavy_exosuit" then
		return upgradeFeeder( 5700, 5703 )
	elseif f37_local8.feederType == "optics" then
		return upgradeFeeder( 300, 305 )
	elseif f37_local8.feederType == "attachments" then
		return upgradeFeeder( 350, 356 )
	elseif f37_local8.feederType == "pistol" then
		return upgradeFeeder( 220, 223 )
	elseif f37_local8.feederType == "smg" then
		return upgradeFeeder( 230, 235 )
	elseif f37_local8.feederType == "assault" then
		return upgradeFeeder( 240, 246 )
	elseif f37_local8.feederType == "shotgun" then
		return upgradeFeeder( 250, 252 )
	elseif f37_local8.feederType == "sniper" then
		return upgradeFeeder( 260, 263 )
	elseif f37_local8.feederType == "heavy_weapons" then
		return upgradeFeeder( 270, 274 )
	elseif f37_local8.feederType == "launcher" then
		return upgradeFeeder( 280, 283 )
	elseif f37_local8.feederType == "abilities" then
		return upgradeFeeder( 400, 404 )
	elseif f37_local8.feederType == "equipment" then
		return upgradeFeeder( 500, 505 )
	elseif f37_local8.feederType == "stats" then
		return exoUpgradeFeeder( 3000, 3002 )
	else
		return armoryFeeder( 1, 6 )
	end
end

function armoryFeeder( f38_arg0, f38_arg1 )
	local f38_local0 = {}
	for f38_local1 = f38_arg0, f38_arg1, 1 do
		f38_local0[#f38_local0 + 1] = {
			type = "UIGenericButton",
			id = "exobutton" .. f38_local1,
			disabledFunc = buttonDisabledMenu,
			properties = {
				menu = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Ref ),
				button_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Text ) ),
				desc_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Desc ) ),
				classRestriction = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Modules ),
				upgrade = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Ref ),
				icon = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Icon ),
				cost = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f38_local1, HordeMenuTable.Cols.Cost ),
				style = GenericButtonSettings.Styles.GlassButton,
				button_action_func = ButtonMenuActionMenu,
				button_over_func = ButtonMenuOver,
				defaultDuration = 3000
			},
			children = {
				{
					type = "buttonInfoText",
					id = "infoText",
					properties = {
						text = ""
					}
				},
				{
					type = "buttonCostIcon",
					id = "costIcon"
				}
			}
		}
	end
	return f38_local0
end

function upgradeFeeder( f39_arg0, f39_arg1 )
	local f39_local0 = {}
	local f39_local1 = Engine.GetLuiRoot()
	for f39_local2 = f39_arg0, f39_arg1, 1 do
		local f39_local5 = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Ref )
		if not string.find( f39_local5, "dlcgun" ) or f39_local1.dlcGunUnlockStatus[f39_local5] == "Unlocked" then
			f39_local0[#f39_local0 + 1] = {
				type = "UIGenericButton",
				id = "exobutton" .. f39_local2,
				disabledFunc = buttonDisabledFunc,
				properties = {
					upgrade_type = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Type ),
					upgrade_index = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Index ),
					upgrade = f39_local5,
					button_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Text ) ),
					desc_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Desc ) ),
					icon = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Icon ),
					cost = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Cost ),
					unlock_wave = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Unlock ),
					attachments = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f39_local2, HordeMenuTable.Cols.Modules ),
					style = GenericButtonSettings.Styles.GlassButton,
					button_action_func = ButtonMenuActionUpgrade,
					button_over_func = ButtonMenuOver,
					text_align_with_content = LUI.Alignment.Left,
					text_padding_with_content = 10,
					text_align_without_content = LUI.Alignment.Left,
					defaultDuration = 3000
				},
				children = {
					{
						type = "buttonInfoText",
						id = "infoText",
						properties = {
							text = ""
						}
					},
					{
						type = "buttonCostIcon",
						id = "costIcon"
					}
				},
				handlers = {
					omnvar_update = {
						ui_horde_armory_purchase = f0_local20
					},
					button_over_disable = ButtonMenuOver
				}
			}
		end
	end
	return f39_local0
end

function exoUpgradeFeeder( f40_arg0, f40_arg1 )
	local f40_local0 = {}
	for f40_local1 = f40_arg0, f40_arg1, 1 do
		f40_local0[#f40_local0 + 1] = {
			type = "UIGenericButton",
			id = "exobutton" .. f40_local1,
			disabledFunc = buttonDisabledFunc,
			properties = {
				upgrade_type = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Type ),
				upgrade_index = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Index ),
				button_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Text ) ),
				desc_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Desc ) ),
				cost = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Cost ),
				unlock_wave = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Unlock ),
				stat = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Ref ),
				stat_max = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f40_local1, HordeMenuTable.Cols.Modules ),
				style = GenericButtonSettings.Styles.GlassButton,
				button_action_func = ButtonMenuActionUpgrade,
				button_over_func = ButtonMenuOver,
				text_align_with_content = LUI.Alignment.Left,
				text_padding_with_content = 10,
				text_align_without_content = LUI.Alignment.Left,
				defaultDuration = 3000
			},
			children = {
				{
					type = "statLevelText",
					id = "statLevel",
					properties = {
						text = ""
					}
				},
				{
					type = "buttonInfoText",
					id = "infoText",
					properties = {
						text = "",
						right = 300
					}
				},
				{
					type = "buttonCostIcon",
					id = "costIcon"
				}
			},
			handlers = {
				menu_create = f0_local17,
				omnvar_update = {
					horde_weapon_proficiency = f0_local19,
					horde_armor = f0_local19,
					horde_exo_battery = f0_local19
				},
				button_over_disable = ButtonMenuOver
			}
		}
	end
	return f40_local0
end

function rewardCrateFeeder( f41_arg0, f41_arg1 )
	local f41_local0 = Engine.GetLuiRoot()
	local f41_local1 = {}
	local f41_local2, f41_local3 = nil
	for f41_local4 = f41_arg0, f41_arg1, 1 do
		f41_local1[#f41_local1 + 1] = f41_local4
	end
	for f41_local4 = 1, f41_arg1 + 1 - f41_arg0, 1 do
		f41_local3 = math.random( 1, f41_arg1 + 1 - f41_arg0 )
		f41_local2 = f41_local1[f41_local4]
		f41_local1[f41_local4] = f41_local1[f41_local3]
		f41_local1[f41_local3] = f41_local2
	end
	local f41_local4 = table.getn( f41_local1 )
	local f41_local5 = {}
	for f41_local6 = 1, f41_local4, 1 do
		if not f0_local0( f41_local0.hordePlayerPerks, Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f41_local1[f41_local6], HordeMenuTable.Cols.Ref ) ) then
			f41_local5[#f41_local5 + 1] = {
				type = "UIGenericButton",
				id = "exobutton" .. f41_local6,
				properties = {
					upgrade_type = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f41_local1[f41_local6], HordeMenuTable.Cols.Type ),
					upgrade_index = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f41_local1[f41_local6], HordeMenuTable.Cols.Index ),
					button_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f41_local1[f41_local6], HordeMenuTable.Cols.Text ) ),
					desc_text = Engine.Localize( "@" .. Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f41_local1[f41_local6], HordeMenuTable.Cols.Desc ) ),
					icon = Engine.TableLookup( hordeMenuFile, HordeMenuTable.Cols.Index, f41_local1[f41_local6], HordeMenuTable.Cols.Icon ),
					style = GenericButtonSettings.Styles.GlassButton,
					button_action_func = ButtonMenuActionReward,
					button_over_func = ButtonMenuOver,
					text_align_with_content = LUI.Alignment.Left,
					text_padding_with_content = 10,
					text_align_without_content = LUI.Alignment.Left,
					defaultDuration = 3000
				}
			}
		end
		if table.getn( f41_local5 ) > 3 then
			break
		end
	end
	return f41_local5
end

local f0_local29 = function ()
	local f42_local0 = nil
	if Engine.IsPS3() then
		f42_local0 = CoD.TextSettings.BodyFont24.Height - 8
	elseif Engine.IsXbox360() then
		f42_local0 = CoD.TextSettings.BodyFont24.Height - 2
	else
		f42_local0 = CoD.TextSettings.BodyFont24.Height - 4
	end
	return f42_local0
end

LUI.MenuBuilder.registerDef( "hordeArmoryDef", function ()
	return {
		type = "UIElement",
		id = "hordeArmoryDef",
		focusable = true,
		feederType = "weapons",
		handlers = {},
		children = {
			{
				type = "UIImage",
				id = "black_bg_temp",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						top = 0,
						material = RegisterMaterial( "black" ),
						width = 480,
						height = GenericTitleBarDims.TitleBarHeight + 360,
						alpha = 0.5
					}
				}
			},
			{
				type = "UIBindButton",
				id = "back_button",
				handlers = {
					button_secondary = f0_local16
				}
			},
			{
				type = "generic_menu_titlebar",
				id = "armory_window_title_id",
				properties = {
					font = CoD.TextSettings.BoldFont,
					title_bar_text = Engine.Localize( "@HORDE_ARMORY_CHOOSE_UPGRADES" ),
					title_bar_text_indent = GenericTitleBarDims.TitleBarLCapWidth,
					title_bar_alignment = LUI.Alignment.Left,
					fill_alpha = 1,
					border_alpha = 1
				},
				handlers = {
					menu_create = MBh.EmitEventToParent( "options_window_title_update" )
				}
			},
			{
				type = "generic_menu_background",
				id = "armory_background",
				properties = {
					fill_alpha = 1,
					border_alpha = 1
				},
				handlers = {
					window_resize = OptionsWindowBGResize
				}
			},
			{
				type = "UIVerticalList",
				id = "armory_content",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + PCOptionsMenuDimensions.Padding + 80,
						bottom = GenericTitleBarDims.TitleBarHeight + 568,
						left = PCOptionsMenuDimensions.Padding,
						right = -PCOptionsMenuDimensions.Padding,
						spacing = PCOptionsMenuDimensions.Spacing
					}
				},
				handlers = {
					omnvar_update = {
						ui_horde_laststand = f0_local2,
						ui_horde_show_armory = f0_local2
					}
				},
				childrenFeeder = f0_local28
			},
			{
				type = "UIOwnerdraw",
				id = "indicator_owner_draw",
				properties = {
					ownerDraw = CoD.Ownerdraw.UIRecordLevel
				},
				states = {
					default = {
						alpha = 0
					},
					visible = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = true,
						left = 22,
						right = 169,
						top = -29,
						bottom = -17,
						alpha = 1
					}
				},
				handlers = {}
			},
			{
				type = "UIImage",
				id = "pointIcon",
				states = {
					default = CoD.ColorizeState( Colors.yellow, {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						left = 54,
						bottom = GenericTitleBarDims.TitleBarHeight + 338,
						width = 24,
						height = 24,
						material = RegisterMaterial( "upgrade_point_icon" ),
						alpha = 1
					} )
				}
			},
			{
				type = "UIText",
				id = "pointText",
				properties = {
					text = ""
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						left = 0,
						bottom = GenericTitleBarDims.TitleBarHeight + 358,
						width = 50,
						height = CoD.TextSettings.TitleFont.Height - 6,
						font = CoD.TextSettings.TitleFont.Font,
						alignment = LUI.Alignment.Right,
						red = Colors.primary_text_color.r,
						green = Colors.primary_text_color.g,
						blue = Colors.primary_text_color.b,
						alpha = 1
					}
				},
				handlers = {
					menu_create = f0_local17,
					omnvar_update = {
						ui_horde_player_points = f0_local17
					}
				}
			},
			{
				type = "UIText",
				id = "purchaseFailText",
				properties = {
					text = "This is what happens when purchase fails",
					textStyle = CoD.TextStyle.Shadowed
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						left = 96,
						bottom = 400,
						width = 360,
						height = CoD.TextSettings.TitleFontSmall.Height + 2,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Center,
						red = Colors.red.r,
						green = Colors.red.g,
						blue = Colors.red.b,
						alpha = 0
					},
					flash = {
						alpha = 1
					}
				},
				handlers = {
					omnvar_update = {
						ui_horde_armory_purchase_fail = f0_local18
					}
				}
			},
			{
				type = "UIText",
				id = "descText",
				properties = {
					text = ""
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + 4,
						left = 12,
						right = -172,
						height = f0_local29(),
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
						red = Colors.primary_text_color.r,
						green = Colors.primary_text_color.g,
						blue = Colors.primary_text_color.b
					},
					wide = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + 4,
						left = 12,
						right = -84,
						height = f0_local29(),
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
						red = Colors.primary_text_color.r,
						green = Colors.primary_text_color.g,
						blue = Colors.primary_text_color.b
					},
					wide_no_icon = {
						topAnchor = true,
						leftAnchor = true,
						bottomAnchor = false,
						rightAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + 4,
						left = 12,
						right = -12,
						height = f0_local29(),
						font = CoD.TextSettings.BodyFont.Font,
						alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
						red = Colors.primary_text_color.r,
						green = Colors.primary_text_color.g,
						blue = Colors.primary_text_color.b
					}
				},
				handlers = {
					update_description = f0_local22
				}
			},
			{
				type = "UIImage",
				id = "icon",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = GenericTitleBarDims.TitleBarHeight,
						right = -8,
						width = 120,
						height = 60,
						alpha = 0
					},
					small = {
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = GenericTitleBarDims.TitleBarHeight + 8,
						right = -8,
						width = 64,
						height = 64,
						alpha = 1
					},
					wide = {
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = GenericTitleBarDims.TitleBarHeight,
						right = -8,
						width = 154,
						height = 77,
						alpha = 1
					}
				},
				handlers = {
					update_icon = f0_local21
				}
			}
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = 120,
				bottom = GenericTitleBarDims.TitleBarHeight + 480,
				left = 460,
				right = 940
			}
		},
		handlers = {
			menu_create = f0_local25,
			menu_close = f0_local26,
			omnvar_update = {
				ui_horde_show_armory = f0_local27,
				ui_horde_secondary_index = f0_local6
			}
		}
	}
end )
LUI.MenuBuilder.registerDef( "hordeRewardButton", hordeRewardButton )
LUI.MenuBuilder.registerDef( "buttonInfoText", f0_local12 )
LUI.MenuBuilder.registerDef( "statLevelText", f0_local13 )
LUI.MenuBuilder.registerDef( "buttonCostIcon", f0_local14 )
LUI.MenuBuilder.registerDef( "horde_drop_cancel_popmenu", horde_drop_cancel_popmenu )
LockTable( _M )
