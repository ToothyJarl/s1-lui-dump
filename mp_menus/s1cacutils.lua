Cac = {
	MenuCache = {
		CacheResults = false,
		ForceCacheRefresh = false,
		IsCustomClassRestrictedCache = {},
		InventoryUtils_GetLootData = {}
	},
	GameModes = {
		Group = {
			Standard = "Standard",
			Classic = "Classic",
			Esports = "Esports",
			Party = "Party"
		},
		Data = {
			Standard = {
				Label = Engine.Localize( "@MPUI_STANDARD_MODES" ),
				List = {
					"dm",
					"war",
					"twar",
					"ball",
					"sd",
					"sr",
					"dom",
					"conf",
					"ctf",
					"hp"
				}
			},
			Classic = {
				Label = Engine.Localize( "@MPUI_CLASSIC_MODES" ),
				List = {
					"war",
					"sd",
					"dom",
					"conf"
				}
			},
			Esports = {
				Label = Engine.Localize( "@MPUI_ESPORTS_MODES" ),
				List = {
					"twar",
					"ball",
					"sd",
					"ctf",
					"hp"
				}
			},
			Party = {
				Label = Engine.Localize( "@MPUI_PARTY_MODES" ),
				List = {
					"infect"
				}
			}
		}
	},
	Settings = {
		DataLoc = {
			customClasses = {
				baseClassSlots = 10,
				maxClassSlots = 60
			},
			privateMatchCustomClasses = {
				baseClassSlots = 10,
				maxClassSlots = 60
			},
			defaultClassesTeam0 = {
				maxClassSlots = 6,
				teamName = "allies",
				hasGameModeSlot = true
			},
			defaultClassesTeam1 = {
				maxClassSlots = 6,
				teamName = "axis",
				hasGameModeSlot = true,
				string = Engine.Localize( "@LUA_MENU_AXIS_CAPS" )
			},
			defaultClassesTeam2 = {
				maxClassSlots = 6,
				teamName = "allies",
				hasGameModeSlot = true,
				string = Engine.Localize( "@LUA_MENU_ALLIES_CAPS" )
			},
			defaultClassesTeam3 = {
				teamName = "spectator"
			}
		},
		minUsableSlots = 4,
		GameModeClassIdx = 5
	},
	PreorderWeaponSuffices = {
		"atlas",
		"gold",
		"ghosts",
		"blops2"
	},
	Weapons = {
		Primary = {
			{
				"weapon_assault",
				{
					{
						"iw5_dlcgun1",
						10,
						"iw5_dlcgun9loot6"
					},
					{
						"iw5_dlcgun6",
						5
					},
					{
						"iw5_dlcgun7loot0",
						0,
						"iw5_dlcgun7loot1",
						"iw5_dlcgun7loot2",
						"iw5_dlcgun7loot3",
						"iw5_dlcgun7loot4",
						"iw5_dlcgun7loot5",
						"iw5_dlcgun43"
					},
					{
						"iw5_dlcgun7loot6",
						0,
						"iw5_dlcgun7loot7",
						"iw5_dlcgun7loot8",
						"iw5_dlcgun7loot9",
						"iw5_dlcgun8",
						"iw5_dlcgun8loot0"
					},
					{
						"iw5_dlcgun23",
						0,
						"iw5_dlcgun24",
						"iw5_dlcgun25",
						"iw5_dlcgun26",
						"iw5_dlcgun27"
					},
					{
						"iw5_dlcgun33",
						0,
						"iw5_dlcgun34",
						"iw5_dlcgun35",
						"iw5_dlcgun36",
						"iw5_dlcgun37"
					},
					{
						"iw5_bal27",
						10,
						"iw5_bal27atlas",
						"iw5_dlcgun8loot6"
					},
					{
						"iw5_ak12",
						10,
						"iw5_ak12ghosts",
						"iw5_dlcgun8loot7"
					},
					{
						"iw5_arx160",
						10,
						"iw5_dlcgun9loot5"
					},
					{
						"iw5_hbra3",
						10,
						"iw5_dlcgun8loot8"
					},
					{
						"iw5_himar",
						10,
						"iw5_dlcgun9loot3"
					},
					{
						"iw5_m182spr",
						10,
						"iw5_dlcgun9loot4"
					}
				},
				"@MENU_ASSAULT_RIFLES_CAPS",
				"weapon_locked_rifle",
				"@LUA_MENU_WEAPTYPE_SINGLE_AR"
			},
			{
				"weapon_smg",
				{
					{
						"iw5_dlcgun18",
						0,
						"iw5_dlcgun19",
						"iw5_dlcgun20",
						"iw5_dlcgun21",
						"iw5_dlcgun22"
					},
					{
						"iw5_dlcgun28",
						0,
						"iw5_dlcgun29",
						"iw5_dlcgun30",
						"iw5_dlcgun31",
						"iw5_dlcgun32"
					},
					{
						"iw5_dlcgun38",
						0,
						"iw5_dlcgun39",
						"iw5_dlcgun40",
						"iw5_dlcgun41",
						"iw5_dlcgun42"
					},
					{
						"iw5_kf5",
						10,
						"iw5_dlcgun8loot5"
					},
					{
						"iw5_mp11",
						10,
						"iw5_dlcgun9loot7"
					},
					{
						"iw5_asm1",
						10,
						"iw5_dlcgun8loot4"
					},
					{
						"iw5_sn6",
						10,
						"iw5_dlcgun9loot8"
					},
					{
						"iw5_sac3",
						10,
						"iw5_dlcgun5loot4",
						"iw5_dlcgun5loot0",
						"iw5_dlcgun5loot1",
						"iw5_dlcgun5loot2",
						"iw5_dlcgun5loot3"
					},
					{
						"iw5_hmr9",
						10,
						"iw5_dlcgun9loot9"
					}
				},
				"@MENU_SMGS_CAPS",
				"weapon_locked_smg",
				"@MPUI_SUB_MACHINE_GUN"
			},
			{
				"weapon_sniper",
				{
					{
						"iw5_dlcgun6loot5",
						0,
						"iw5_dlcgun6loot6",
						"iw5_dlcgun6loot7",
						"iw5_dlcgun6loot8",
						"iw5_dlcgun6loot9",
						"iw5_dlcgun7"
					},
					{
						"iw5_gm6",
						10,
						"iw5_dlcgun10"
					},
					{
						"iw5_mors",
						10,
						"iw5_dlcgun9loot0"
					},
					{
						"iw5_m990",
						10,
						"iw5_dlcgun10loot0"
					},
					{
						"iw5_thor",
						10,
						"iw5_dlcgun10loot1"
					}
				},
				"@MENU_SNIPER_RIFLES_CAPS",
				"weapon_locked_sniper",
				"@LUA_MENU_WEAPTYPE_SINGLE_SNIPER"
			},
			{
				"weapon_shotgun",
				{
					{
						"iw5_dlcgun8loot1",
						0,
						"iw5_dlcgun8loot2",
						"iw5_dlcgun8loot3"
					},
					{
						"iw5_dlcgun4",
						10,
						"iw5_dlcgun5loot6"
					},
					{
						"iw5_uts19",
						10,
						"iw5_dlcgun9loot1"
					},
					{
						"iw5_rhino",
						10,
						"iw5_dlcgun9loot2"
					},
					{
						"iw5_maul",
						10,
						"iw5_dlcgun10loot2"
					}
				},
				"@MENU_SHOTGUNS_CAPS",
				"weapon_locked_shotgun",
				"@LUA_MENU_WEAPTYPE_SINGLE_SHOTGUN"
			},
			{
				"weapon_heavy",
				{
					{
						"iw5_dlcgun2",
						10,
						"iw5_dlcgun10loot3"
					},
					{
						"iw5_em1",
						10,
						"iw5_em1gold",
						"iw5_dlcgun10loot4"
					},
					{
						"iw5_lsat",
						10,
						"iw5_dlcgun9"
					},
					{
						"iw5_exoxmg",
						10,
						"iw5_dlcgun10loot5"
					},
					{
						"iw5_epm3",
						10,
						"iw5_dlcgun10loot6"
					},
					{
						"iw5_asaw",
						10,
						"iw5_dlcgun8loot9"
					}
				},
				"@WEAPON_BEAM_CAPS",
				"weapon_locked_energy",
				"@LUA_MENU_WEAPTYPE_SINGLE_BEAM"
			},
			{
				"weapon_special",
				{
					{
						"iw5_dlcgun3",
						10,
						"iw5_dlcgun5loot5"
					},
					{
						"iw5_riotshieldt6",
						4
					},
					{
						"iw5_microdronelauncher",
						4,
						"iw5_dlcgun11loot1"
					}
				},
				"@MENU_SPECIALS_CAPS",
				"weapon_locked_special",
				"@LUA_MENU_WEAPTYPE_SINGLE_SPECIAL"
			}
		},
		Primary_Attachment = {
			{
				"attachment",
				{},
				"",
				"weapon_locked_pistol"
			}
		},
		Primary_Reticle = {
			{
				"reticle",
				{
					{
						"ret1",
						0
					},
					{
						"ret2",
						0
					},
					{
						"ret3",
						0
					},
					{
						"ret4",
						0
					},
					{
						"ret5",
						0
					},
					{
						"ret6",
						0
					},
					{
						"ret7",
						0
					},
					{
						"ret8",
						0
					},
					{
						"ret9",
						0
					},
					{
						"retdlc01",
						0
					},
					{
						"retdlc02",
						0
					},
					{
						"retdlc03",
						0
					},
					{
						"retdlc04",
						0
					},
					{
						"retdlc05",
						0
					},
					{
						"retdlc06",
						0
					},
					{
						"retdlc07",
						0
					},
					{
						"retdlc08",
						0
					},
					{
						"retdlc09",
						0
					},
					{
						"retdlc10",
						0
					},
					{
						"retdlc11",
						0
					},
					{
						"retdlc12",
						0
					},
					{
						"retdlc13",
						0
					},
					{
						"retdlc14",
						0
					},
					{
						"retdlc15",
						0
					},
					{
						"retdlc16",
						0
					},
					{
						"retdlc17",
						0
					},
					{
						"retdlc18",
						0
					},
					{
						"retdlc19",
						0
					},
					{
						"retdlc20",
						0
					},
					{
						"retdlc21",
						0
					},
					{
						"retdlc22",
						0
					},
					{
						"retdlc23",
						0
					},
					{
						"retdlc24",
						0
					},
					{
						"retdlc25",
						0
					},
					{
						"retdlc26",
						0
					},
					{
						"retdlc27",
						0
					},
					{
						"retdlc28",
						0
					},
					{
						"retdlc29",
						0
					},
					{
						"retdlc30",
						0
					},
					{
						"retdlc31",
						0
					},
					{
						"retdlc32",
						0
					},
					{
						"retdlc33",
						0
					},
					{
						"retdlc34",
						0
					},
					{
						"retdlc35",
						0
					},
					{
						"retdlc36",
						0
					},
					{
						"retdlc37",
						0
					},
					{
						"retdlc38",
						0
					},
					{
						"retdlc39",
						0
					},
					{
						"retdlc40",
						0
					},
					{
						"retdlc41",
						0
					},
					[33] = {
						"retdlc42",
						0
					}
				},
				"@MENU_RETICLE_CAPS",
				"weapon_locked_pistol"
			}
		},
		Secondary_Reticle = {
			{
				"reticle",
				{
					{
						"ret1",
						0
					},
					{
						"ret2",
						0
					},
					{
						"ret3",
						0
					},
					{
						"ret4",
						0
					},
					{
						"ret5",
						0
					},
					{
						"ret6",
						0
					},
					{
						"ret7",
						0
					},
					{
						"ret8",
						0
					},
					{
						"ret9",
						0
					},
					{
						"retdlc01",
						0
					},
					{
						"retdlc02",
						0
					},
					{
						"retdlc03",
						0
					},
					{
						"retdlc04",
						0
					},
					{
						"retdlc05",
						0
					},
					{
						"retdlc06",
						0
					},
					{
						"retdlc07",
						0
					},
					{
						"retdlc08",
						0
					},
					{
						"retdlc09",
						0
					},
					{
						"retdlc10",
						0
					},
					{
						"retdlc11",
						0
					},
					{
						"retdlc12",
						0
					},
					{
						"retdlc13",
						0
					},
					{
						"retdlc14",
						0
					},
					{
						"retdlc15",
						0
					},
					{
						"retdlc16",
						0
					},
					{
						"retdlc17",
						0
					},
					{
						"retdlc18",
						0
					},
					{
						"retdlc19",
						0
					},
					{
						"retdlc20",
						0
					},
					{
						"retdlc21",
						0
					},
					{
						"retdlc22",
						0
					},
					{
						"retdlc23",
						0
					},
					{
						"retdlc24",
						0
					},
					{
						"retdlc25",
						0
					},
					{
						"retdlc26",
						0
					},
					{
						"retdlc27",
						0
					},
					{
						"retdlc28",
						0
					},
					{
						"retdlc29",
						0
					},
					{
						"retdlc30",
						0
					},
					{
						"retdlc31",
						0
					},
					{
						"retdlc32",
						0
					},
					{
						"retdlc33",
						0
					},
					{
						"retdlc34",
						0
					},
					{
						"retdlc35",
						0
					},
					{
						"retdlc36",
						0
					},
					{
						"retdlc37",
						0
					},
					{
						"retdlc38",
						0
					},
					{
						"retdlc39",
						0
					},
					{
						"retdlc40",
						0
					},
					{
						"retdlc41",
						0
					},
					[33] = {
						"retdlc42",
						0
					}
				},
				"@MENU_RETICLE_CAPS",
				"weapon_locked_pistol"
			}
		},
		Primary_Camo = {
			{
				"camo",
				{
					{
						"multicame",
						0
					},
					{
						"multicamd",
						0
					},
					{
						"urban",
						0
					},
					{
						"stranden",
						0
					},
					{
						"wooldand",
						0
					},
					{
						"raid",
						0
					},
					{
						"digital3",
						0
					},
					{
						"highlander",
						0
					},
					{
						"yeti",
						0
					},
					{
						"digital1",
						0
					},
					{
						"concrete",
						0
					},
					{
						"urbanjet",
						0
					},
					{
						"neptune",
						0
					},
					{
						"tiger",
						0
					},
					{
						"carbon",
						0
					},
					{
						"gold",
						0
					},
					{
						"diamond",
						0
					},
					{
						"sentinel",
						0
					},
					{
						"camo01",
						0
					},
					{
						"camo02",
						0
					},
					{
						"camo03",
						0
					},
					{
						"camo04",
						0
					},
					{
						"camo05",
						0
					},
					{
						"camo06",
						0
					},
					{
						"camo07",
						0
					},
					{
						"camo08",
						0
					},
					{
						"camo09",
						0
					},
					{
						"camo10",
						0
					},
					{
						"camo11",
						0
					},
					{
						"camo12",
						0
					},
					{
						"camo13",
						0
					},
					{
						"camo14",
						0
					}
				},
				"@MENU_CAMO_SHORT_CAPS",
				"weapon_locked_pistol"
			}
		},
		Secondary = {
			{
				"weapon_pistol",
				{
					{
						"iw5_dlcgun13",
						0,
						"iw5_dlcgun14",
						"iw5_dlcgun15",
						"iw5_dlcgun16",
						"iw5_dlcgun17"
					},
					{
						"iw5_titan45",
						10,
						"iw5_titan45atlas",
						"iw5_dlcgun10loot7"
					},
					{
						"iw5_rw1",
						10,
						"iw5_dlcgun10loot8"
					},
					{
						"iw5_pbw",
						10,
						"iw5_dlcgun10loot9"
					},
					{
						"iw5_vbr",
						10,
						"iw5_dlcgun11"
					}
				},
				"@MENU_PISTOLS_CAPS",
				"weapon_locked_pistol",
				"@LUA_MENU_WEAPTYPE_SINGLE_HANDGUN"
			},
			{
				"weapon_projectile",
				{
					{
						"iw5_stingerm7",
						4,
						"iw5_dlcgun11loot2"
					},
					{
						"iw5_maaws",
						4,
						"iw5_dlcgun11loot3"
					},
					{
						"iw5_mahem",
						4,
						"iw5_dlcgun11loot4"
					}
				},
				"@MENU_ROCKETS_CAPS",
				"weapon_locked_launcher",
				"@LUA_MENU_WEAPTYPE_SINGLE_LAUNCHER"
			},
			{
				"weapon_sec_special",
				{
					{
						"iw5_exocrossbow",
						4,
						"iw5_exocrossbowblops2",
						"iw5_dlcgun11loot0"
					}
				},
				"@MENU_SPECIALS_CAPS",
				"weapon_locked_special",
				"@LUA_MENU_WEAPTYPE_SINGLE_SPECIAL"
			}
		},
		Secondary_Attachment = {
			{
				"attachment",
				{},
				"",
				"weapon_locked_pistol"
			}
		},
		Secondary_Camo = {
			{
				"camo",
				{
					{
						"multicame",
						0
					},
					{
						"multicamd",
						0
					},
					{
						"urban",
						0
					},
					{
						"stranden",
						0
					},
					{
						"wooldand",
						0
					},
					{
						"raid",
						0
					},
					{
						"digital3",
						0
					},
					{
						"highlander",
						0
					},
					{
						"yeti",
						0
					},
					{
						"digital1",
						0
					},
					{
						"concrete",
						0
					},
					{
						"urbanjet",
						0
					},
					{
						"neptune",
						0
					},
					{
						"tiger",
						0
					},
					{
						"carbon",
						0
					},
					{
						"gold",
						0
					},
					{
						"diamond",
						0
					},
					{
						"sentinel",
						0
					},
					{
						"camo01",
						0
					},
					{
						"camo02",
						0
					},
					{
						"camo03",
						0
					},
					{
						"camo04",
						0
					},
					{
						"camo05",
						0
					},
					{
						"camo06",
						0
					},
					{
						"camo07",
						0
					},
					{
						"camo08",
						0
					},
					{
						"camo09",
						0
					},
					{
						"camo10",
						0
					},
					{
						"camo11",
						0
					},
					{
						"camo12",
						0
					},
					{
						"camo13",
						0
					},
					{
						"camo14",
						0
					}
				},
				"@MENU_CAMO_SHORT_CAPS",
				"weapon_locked_pistol"
			}
		},
		Lethal = {
			{
				"equipment_lethal",
				{
					{
						"frag_grenade_mp",
						0
					},
					{
						"stun_grenade_mp",
						0
					},
					{
						"stun_grenade_var_mp",
						0
					},
					{
						"semtex_mp",
						0
					},
					{
						"tracking_drone_mp",
						0
					},
					{
						"paint_grenade_mp",
						0
					},
					{
						"emp_grenade_mp",
						0
					},
					{
						"smoke_grenade_mp",
						0
					},
					{
						"explosive_drone_mp",
						0
					},
					{
						"exoknife_mp",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		},
		Tactical = {
			{
				"equipment_tactical",
				{
					{
						"exoshield_equipment_mp",
						0
					},
					{
						"adrenaline_mp",
						0
					},
					{
						"exomute_equipment_mp",
						0
					},
					{
						"extra_health_mp",
						0
					},
					{
						"exocloak_equipment_mp",
						0
					},
					{
						"exohover_equipment_mp",
						0
					},
					{
						"exoping_equipment_mp",
						0
					},
					{
						"exorepulsor_equipment_mp",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		},
		Perk_Slot1 = {
			{
				"perk",
				{
					{
						"specialty_class_lightweight",
						0
					},
					{
						"specialty_class_lowprofile",
						0
					},
					{
						"specialty_class_flakjacket",
						0
					},
					{
						"specialty_extended_battery",
						0
					},
					{
						"specialty_class_dangerclose",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		},
		Perk_Slot2 = {
			{
				"perk",
				{
					{
						"specialty_class_peripherals",
						0
					},
					{
						"specialty_class_blindeye",
						0
					},
					{
						"specialty_class_coldblooded",
						0
					},
					{
						"specialty_class_dexterity",
						0
					},
					{
						"specialty_class_fasthands",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		},
		Perk_Slot3 = {
			{
				"perk",
				{
					{
						"specialty_class_hardwired",
						0
					},
					{
						"specialty_class_toughness",
						0
					},
					{
						"specialty_exo_blastsuppressor",
						0
					},
					{
						"specialty_class_scavenger",
						0
					},
					{
						"specialty_class_hardline",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		},
		Streak = {
			{
				"streak",
				{
					{
						"recon_ugv",
						0
					},
					{
						"uav",
						0
					},
					{
						"assault_ugv",
						0
					},
					{
						"orbital_carepackage",
						0
					},
					{
						"remote_mg_sentry_turret",
						0
					},
					{
						"orbital_strike_laser",
						0
					},
					{
						"missile_strike",
						0
					},
					{
						"emp",
						0
					},
					{
						"strafing_run_airstrike",
						0
					},
					{
						"heavy_exosuit",
						0
					},
					{
						"warbird",
						0
					},
					{
						"orbitalsupport",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		},
		StreakModules = {
			{
				"uav",
				{
					{
						"uav_advanced_updates",
						0
					},
					{
						"uav_assist_points",
						0
					},
					{
						"uav_increased_time",
						0
					},
					{
						"uav_scrambler",
						0
					},
					{
						"uav_enemy_direction",
						0
					},
					{
						"uav_paint_outline",
						0
					},
					{
						"uav_orbit",
						0
					},
					{
						"uav_support",
						0
					}
				},
				"UAV",
				"weapon_locked_pistol"
			},
			{
				"orbital_carepackage",
				{
					{
						"orbital_carepackage_drone",
						0
					},
					{
						"orbital_carepackage_fast_pickup",
						0
					},
					{
						"orbital_carepackage_hide",
						0
					},
					{
						"orbital_carepackage_roll",
						0
					},
					{
						"orbital_carepackage_trap",
						0
					},
					{
						"orbital_carepackage_odds",
						0
					},
					{
						"orbital_carepackage_support",
						0
					}
				},
				"Orbital Carepackage",
				"weapon_locked_pistol"
			},
			{
				"missile_strike",
				{
					{
						"missile_strike_cluster",
						0
					},
					{
						"missile_strike_hellfire",
						0
					},
					{
						"missile_strike_extra_1",
						0
					},
					{
						"missile_strike_extra_2",
						0
					},
					{
						"missile_strike_chem",
						0
					}
				},
				"Missile Strike",
				"weapon_locked_pistol"
			},
			{
				"remote_mg_sentry_turret",
				{
					{
						"sentry_rocket_turret",
						0
					},
					{
						"sentry_energy_turret",
						0
					},
					{
						"sentry_360",
						0
					},
					{
						"sentry_rippable",
						0
					},
					{
						"sentry_heavy_resistance",
						0
					},
					{
						"sentry_guardian",
						0
					},
					{
						"sentry_support",
						0
					}
				},
				"Sentry",
				"weapon_locked_pistol"
			},
			{
				"orbital_strike_laser",
				{
					{
						"orbital_strike_laser_width",
						0
					},
					{
						"orbital_strike_laser_duration",
						0
					},
					{
						"orbital_strike_laser_burst1",
						0
					},
					{
						"orbital_strike_laser_burst2",
						0
					},
					{
						"orbital_strike_laser_beam",
						0
					}
				},
				"Orbital Laser",
				"weapon_locked_pistol"
			},
			{
				"orbitalsupport",
				{
					{
						"orbitalsupport_flares",
						0
					},
					{
						"orbitalsupport_ammo",
						0
					},
					{
						"orbitalsupport_rockets",
						0
					},
					{
						"orbitalsupport_coop_offensive",
						0
					},
					{
						"orbitalsupport_time",
						0
					},
					{
						"orbitalsupport_turret",
						0
					}
				},
				"Orbital Support",
				"weapon_locked_pistol"
			},
			{
				"warbird",
				{
					{
						"warbird_ai_attack",
						0
					},
					{
						"warbird_ai_follow",
						0
					},
					{
						"warbird_flares",
						0
					},
					{
						"warbird_cloak",
						0
					},
					{
						"warbird_time",
						0
					},
					{
						"warbird_coop_offensive",
						0
					},
					{
						"warbird_rockets",
						0
					}
				},
				"Warbird",
				"weapon_locked_pistol"
			},
			{
				"heavy_exosuit",
				{
					{
						"heavy_exosuit_radar",
						0
					},
					{
						"heavy_exosuit_trophy",
						0
					},
					{
						"heavy_exosuit_punch",
						0
					},
					{
						"heavy_exosuit_rockets",
						0
					}
				},
				"Heavy Exosuit",
				"weapon_locked_pistol"
			},
			{
				"assault_ugv",
				{
					{
						"assault_ugv_ar_hud",
						0
					},
					{
						"assault_ugv_cloak",
						0
					},
					{
						"assault_ugv_ai",
						0
					},
					{
						"assault_ugv_hardened",
						0
					},
					{
						"assault_ugv_mg",
						0
					},
					{
						"assault_ugv_rockets",
						0
					}
				},
				"Assault UGV",
				"weapon_locked_pistol"
			},
			{
				"emp",
				{
					{
						"emp_equipment_kill",
						0
					},
					{
						"emp_flash",
						0
					},
					{
						"emp_assist",
						0
					},
					{
						"emp_time_1",
						0
					},
					{
						"emp_time_2",
						0
					},
					{
						"emp_exo_kill",
						0
					},
					{
						"emp_streak_kill",
						0
					}
				},
				"EMP",
				"weapon_locked_pistol"
			},
			{
				"recon_ugv",
				{
					{
						"recon_ugv_cloak",
						0
					},
					{
						"recon_ugv_ar_hud",
						0
					},
					{
						"recon_ugv_stun",
						0
					},
					{
						"recon_ugv_emp",
						0
					},
					{
						"recon_ugv_increased_time",
						0
					},
					{
						"recon_ugv_support",
						0
					}
				},
				"Recon UGV",
				"weapon_locked_pistol"
			},
			{
				"strafing_run_airstrike",
				{
					{
						"strafing_run_airstrike_flares",
						0
					},
					{
						"strafing_run_airstrike_stealth",
						0
					},
					{
						"strafing_run_airstrike_two",
						0
					},
					{
						"strafing_run_airstrike_package",
						0
					}
				},
				"Airstrike",
				"weapon_locked_pistol"
			}
		},
		Wildcard = {
			{
				"wildcard",
				{
					{
						"specialty_wildcard_dualprimaries",
						0
					},
					{
						"specialty_wildcard_primaryattachment",
						0
					},
					{
						"specialty_wildcard_secondaryattachment",
						0
					},
					{
						"specialty_wildcard_perkslot1",
						0
					},
					{
						"specialty_wildcard_perkslot2",
						0
					},
					{
						"specialty_wildcard_perkslot3",
						0
					},
					{
						"specialty_wildcard_dualtacticals",
						0
					},
					{
						"specialty_wildcard_duallethals",
						0
					},
					{
						"specialty_wildcard_extrastreak",
						0
					}
				},
				"",
				"weapon_locked_pistol"
			}
		}
	},
	PerkSlotWildcards = {
		Perk_Slot1 = "specialty_wildcard_perkslot1",
		Perk_Slot2 = "specialty_wildcard_perkslot2",
		Perk_Slot3 = "specialty_wildcard_perkslot3"
	},
	StreakSlotWildcards = {
		"specialty_wildcard_extrastreak"
	},
	LimitedWeaponCategories = {
		"Primary",
		"Primary_Attachment",
		"Secondary",
		"Secondary_Attachment",
		"Lethal",
		"Tactical",
		"Perk_Slot1",
		"Perk_Slot2",
		"Perk_Slot3",
		"Streak",
		"Wildcard"
	},
	NullWeaponName_Primary = "iw5_combatknife",
	NullWeaponName_Primary_Attachment = "none",
	NullWeaponName_Primary_Camo = "none",
	NullWeaponName_Primary_Reticle = "none",
	NullWeaponName_Secondary = "iw5_combatknife",
	NullWeaponName_Secondary_Attachment = "none",
	NullWeaponName_Secondary_Camo = "none",
	NullWeaponName_Secondary_Reticle = "none",
	NullWeaponName_Lethal = "specialty_null",
	NullWeaponName_Tactical = "specialty_null",
	NullWeaponName_Perk_Slot1 = "specialty_null",
	NullWeaponName_Perk_Slot2 = "specialty_null",
	NullWeaponName_Perk_Slot3 = "specialty_null",
	NullWeaponName_Streak = "none",
	NullWeaponName_StreakModules = "none",
	NullWeaponName_Wildcard = "specialty_null",
	NullWeaponNames = {
		Primary = "iw5_combatknife",
		Primary_Attachment = "none",
		Primary_Camo = "none",
		Primary_Reticle = "none",
		Secondary = "iw5_combatknife",
		Secondary_Attachment = "none",
		Secondary_Camo = "none",
		Secondary_Reticle = "none",
		Lethal = "specialty_null",
		Tactical = "specialty_null",
		Perk_Slot1 = "specialty_null",
		Perk_Slot2 = "specialty_null",
		Perk_Slot3 = "specialty_null",
		Streak = "none",
		StreakModules = "none",
		Wildcard = "specialty_null"
	},
	BreadcrumbCategoryIndex = {
		Primary = 0,
		Primary_Attachment = 1,
		Primary_Camo = 2,
		Primary_Reticle = 3,
		Secondary = 4,
		Secondary_Attachment = 5,
		Secondary_Camo = 6,
		Secondary_Reticle = 7,
		Lethal = 8,
		Tactical = 9,
		Perk_Slot1 = 10,
		Perk_Slot2 = 11,
		Perk_Slot3 = 12,
		Streak = 13,
		StreakModules = 14,
		Wildcard = 15
	},
	EquipmentSlots = {
		{
			weaponCategory = "Primary",
			weaponIndex = 0
		},
		{
			weaponCategory = "Primary_Attachment",
			weaponIndex = 0
		},
		{
			weaponCategory = "Primary_Attachment",
			weaponIndex = 1
		},
		{
			weaponCategory = "Primary_Attachment",
			weaponIndex = 2
		},
		{
			weaponCategory = "Primary_Camo",
			weaponIndex = 0
		},
		{
			weaponCategory = "Primary_Reticle",
			weaponIndex = 0
		},
		{
			weaponCategory = "Secondary",
			weaponIndex = 0
		},
		{
			weaponCategory = "Secondary_Attachment",
			weaponIndex = 0
		},
		{
			weaponCategory = "Secondary_Attachment",
			weaponIndex = 1
		},
		{
			weaponCategory = "Secondary_Attachment",
			weaponIndex = 2
		},
		{
			weaponCategory = "Secondary_Camo",
			weaponIndex = 0
		},
		{
			weaponCategory = "Secondary_Reticle",
			weaponIndex = 0
		},
		{
			weaponCategory = "Lethal",
			weaponIndex = 0
		},
		{
			weaponCategory = "Lethal",
			weaponIndex = 1
		},
		{
			weaponCategory = "Tactical",
			weaponIndex = 0
		},
		{
			weaponCategory = "Perk_Slot1",
			weaponIndex = 0
		},
		{
			weaponCategory = "Perk_Slot1",
			weaponIndex = 1
		},
		{
			weaponCategory = "Perk_Slot2",
			weaponIndex = 0
		},
		{
			weaponCategory = "Perk_Slot2",
			weaponIndex = 1
		},
		{
			weaponCategory = "Perk_Slot3",
			weaponIndex = 0
		},
		{
			weaponCategory = "Perk_Slot3",
			weaponIndex = 1
		},
		{
			weaponCategory = "Streak",
			weaponIndex = 0
		},
		{
			weaponCategory = "Streak",
			weaponIndex = 1
		},
		{
			weaponCategory = "Streak",
			weaponIndex = 2
		},
		{
			weaponCategory = "Streak",
			weaponIndex = 3
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 0,
			moduleIndex = 0
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 0,
			moduleIndex = 1
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 0,
			moduleIndex = 2
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 1,
			moduleIndex = 0
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 1,
			moduleIndex = 1
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 1,
			moduleIndex = 2
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 2,
			moduleIndex = 0
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 2,
			moduleIndex = 1
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 2,
			moduleIndex = 2
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 3,
			moduleIndex = 0
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 3,
			moduleIndex = 1
		},
		{
			weaponCategory = "StreakModules",
			weaponIndex = 3,
			moduleIndex = 2
		},
		{
			weaponCategory = "Wildcard",
			weaponIndex = 0
		},
		{
			weaponCategory = "Wildcard",
			weaponIndex = 1
		},
		{
			weaponCategory = "Wildcard",
			weaponIndex = 2
		}
	},
	WeaponGridDims = {
		default = {
			3,
			3
		},
		Primary_Camo = {
			3,
			2
		},
		Secondary_Camo = {
			3,
			2
		}
	},
	RarityTypes = {
		MTX = "mtx",
		None = 1,
		Common = 2,
		Special = 3,
		Rare = 4,
		Legendary = 5,
		Retired = 6,
		Missing = 7
	},
	RarityData = {
		mtx = {
			LargeMaterial = RegisterMaterial( "mtl_rarity_mtx_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity_mtx_bg_sm" ),
			Color = Colors.s1.background_rarity_mtx,
			TextColor = Colors.s1.text_rarity_mtx,
			Label = "",
			GlowColor = Colors.s1.text_rarity_mtx
		},
		[1] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity0_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity0_bg_sm" ),
			Color = Colors.s1.background_rarity0,
			TextColor = Colors.s1.text_rarity0,
			Label = "",
			GlowColor = Colors.s1.text_glow_rarity0
		},
		[2] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity1_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity1_bg_sm" ),
			Color = Colors.s1.background_rarity1,
			TextColor = Colors.s1.text_rarity1,
			Label = Engine.Localize( "@MENU_RARITY_STANDARD_LABEL_CAPS" ),
			GlowColor = Colors.s1.text_glow_rarity1
		},
		[3] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity2_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity2_bg_sm" ),
			Color = Colors.s1.background_rarity2,
			TextColor = Colors.s1.text_rarity2,
			Label = Engine.Localize( "@MENU_RARITY_PRO_LABEL_CAPS" ),
			GlowColor = Colors.s1.text_glow_rarity2
		},
		[4] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity3_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity3_bg_sm" ),
			Color = Colors.s1.background_rarity3,
			TextColor = Colors.s1.text_rarity3,
			Label = Engine.Localize( "@MENU_RARITY_OPERATOR_LABEL_CAPS" ),
			GlowColor = Colors.s1.text_glow_rarity3
		},
		[5] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity4_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity4_bg_sm" ),
			Color = Colors.s1.background_rarity4,
			TextColor = Colors.s1.text_rarity4,
			Label = Engine.Localize( "@MENU_RARITY_LEGENDARY_LABEL_CAPS" ),
			GlowColor = Colors.s1.text_glow_rarity4
		},
		[6] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity_retired_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity_retired_bg_sm" ),
			Color = Colors.s1.background_rarity5,
			TextColor = Colors.s1.text_rarity5,
			Label = Engine.Localize( "@MENU_RARITY_RETIRED_LABEL_CAPS" ),
			GlowColor = Colors.s1.text_glow_rarity5
		},
		[7] = {
			LargeMaterial = RegisterMaterial( "mtl_rarity0_bg_lg" ),
			SmallMaterial = RegisterMaterial( "mtl_rarity0_bg_lg" ),
			Color = Colors.white,
			TextColor = Colors.white,
			Label = ""
		}
	},
	ItemLockStatus = {
		Unlocked = 0,
		ChallengeNotCompleted = 1,
		LevelNotReached = 2,
		OnlineDataNotFetched = 3,
		AllLocked = 4,
		InvalidIntenvoryStatus = 5,
		EntitlementNotUnlocked = 6,
		ExtLevelNotReached = 7,
		ExtPrestigeLevelNotReached = 8,
		ExtinctionEscapesNotReached = 9,
		ExtRelicEscapesNotReached = 10,
		ExtKillsNotReached = 11,
		ExtRevivesNotReached = 12,
		PrestigeNotReached = 13,
		GrandMasterPrestigeNotReached = 14,
		DlcRequired = 15,
		RequiredItemNotPresent = 16,
		NotInInventory = 17,
		BaseWeaponKillswitched = 18,
		Unknown = 19
	},
	InventoryItemType = {
		Default = 0,
		Loot = 1,
		MTX = 2,
		Entitlement = 3,
		Challenge = 4
	},
	ExtendedLoadoutUnlockRef = "CustomClasses",
	AttachmentMap = nil,
	SelectedWeaponIndex = 0,
	EditRemove_SelectedCategory = nil,
	EditRemove_SelectedIndex = nil,
	EditRemove_SelectedWeapon = nil,
	inPlayerJoinedTask = false,
	playerJoined_num_retries = nil,
	playerJoined_timer = nil,
	IsAnyCustomClassRestrictedCache = false,
	CustomClassIndexForRestrictCheck = 0
}
UnlockTable = {
	File = "mp/unlockTable.csv",
	Cols = {
		ItemId = 0,
		Type = 1,
		Rank = 2,
		Challenge = 3,
		Unused = 4,
		Tier = 5,
		Weight = 6,
		PrestigeShop = 7,
		PrestigeLevel = 8,
		DlcLevel = 9,
		DlcEarlyAccess = 10,
		RequiredItems = 11
	}
}
ItemTypes = {
	Weapon = "weapon",
	Costume = "costume",
	Reinforcement = "reinforcement",
	Attachment = "weaponAttachment",
	Feature = "feature",
	Camo = "weapon_camo",
	Reticle = "weapon_reticle",
	Playercard = "playercard_title",
	Emblem = "playercard_icon",
	SupplyDrop = "supplydrop"
}
for f0_local11, f0_local12 in pairs( Cac.Weapons ) do
	f0_local12.Selected = {}
	f0_local12.Selected.weaponType = f0_local12[1][1]
	f0_local12.Indices = {}
	f0_local12.Keys = {}
	f0_local12.DisplayNames = {}
	f0_local12.LockedIcons = {}
	f0_local12.DisplayNamesSingle = {}
	for f0_local8, f0_local9 in ipairs( f0_local12 ) do
		if f0_local9[2][1] ~= nil then
			f0_local12.Selected[f0_local9[1]] = f0_local9[2][1][1]
		end
		for f0_local6, f0_local7 in ipairs( f0_local9[2] ) do
			f0_local12.Selected[f0_local7[1]] = f0_local7[1]
		end
		f0_local12[f0_local9[1]] = f0_local9[2]
		f0_local12.Indices[f0_local9[1]] = f0_local8
		f0_local12.Keys[f0_local8] = f0_local9[1]
		f0_local12.DisplayNames[f0_local9[1]] = f0_local9[3]
		f0_local12.LockedIcons[f0_local9[1]] = f0_local9[4]
		f0_local12.DisplayNamesSingle[f0_local9[1]] = f0_local9[5]
		f0_local12[f0_local8] = f0_local9[2]
	end
end
StatsTable = {
	File = "mp/StatsTable.csv",
	Cols = {
		WeaponId = 0,
		Group = 2,
		WeaponRef = 4,
		Ref = 4,
		WeaponClass = 2,
		WeaponName = 3,
		Name = 3,
		WeaponCount = 5,
		WeaponImage = 6,
		Image = 6,
		WeaponDesc = 7,
		FirstWeaponAttachment = 11,
		FirstRequiredWeaponAttachment = 40,
		WeaponAcc = 41,
		WeaponDam = 42,
		WeaponRng = 43,
		WeaponRof = 44,
		WeaponMob = 45,
		WeaponHan = 46,
		WeaponAmm = 47,
		WeaponMag = 48,
		GUID = 49,
		BaseGUID = 50,
		Ignore = 51,
		ItemType = 52,
		ShowInArmory = 53,
		DisplayOrder = 62,
		UIHideStats = 63
	},
	AttachmentCount = 29
}
AttachmentTable = {
	File = "mp/attachmentTable.csv",
	Cols = {
		Group = 1,
		Ref = 3,
		BaseRef = 4,
		Name = 2,
		Image = 5,
		Desc = 6,
		Reticles = 7,
		Perk = 8,
		Acc = 9,
		Dam = 10,
		Rng = 11,
		Rof = 12,
		Mob = 13,
		Han = 14,
		BotDifficulty = 15,
		ImageFull = 16
	}
}
AttachmentComboTable = {
	File = "mp/attachmentCombos.csv",
	Cols = {
		Ref = 0
	}
}
AttachmentMapTable = {
	File = "mp/attachmentmap.csv",
	Cols = {
		WeaponOrType = 0,
		BaseAttachesStart = 1
	}
}
PerkTable = {
	File = "mp/perkTable.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		Name = 2,
		Image = 3,
		Desc = 4,
		Slot = 5,
		Count = 6,
		Type = 7,
		Upgrade = 8,
		UpgradeName = 9,
		FrontendImage = 10
	}
}
CamoTable = {
	File = "mp/camoTable.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		Name = 2,
		Desc = 3,
		Image = 4
	}
}
ReticleTable = {
	File = "mp/reticleTable.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		Name = 2,
		Desc = 3,
		Image = 4
	}
}
KillstreakTable = {
	File = "mp/killstreakTable.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		Name = 2,
		Desc = 3,
		Adrenaline = 4,
		Sound = 6,
		Weapon = 11,
		Image = 13,
		CrateIcon = 14,
		CrateIconPlus1 = 15,
		CrateIconPlus2 = 16,
		CrateIconPlus3 = 17,
		DPadIcon = 18,
		UnearnedIcon = 19,
		EarnedIcon = 20,
		Type = 21,
		AlternateName = 22
	}
}
KillstreakModulesTable = {
	File = "mp/killstreakModules.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		Name = 2,
		Desc = 3,
		BaseStreakRef = 4,
		AddedPoints = 5,
		Slot = 6,
		IsSupport = 7,
		Icon = 8
	}
}
ClassTable = {
	File = "mp/classTable.csv",
	Cols = {
		Lookup = 0,
		Slot1 = 1
	}
}
PracticeRoundClassTable = {
	File = "mp/practiceRoundClassTable.csv",
	Cols = {
		Lookup = 0,
		Slot1 = 1
	}
}
SplashTable = {
	File = "mp/splashTable.csv",
	Cols = {
		Ref = 0,
		Name = 1,
		Desc = 2,
		Image = 3,
		Duration = 4,
		Red = 5,
		Green = 6,
		Blue = 7,
		Alpha = 8,
		Sound = 9,
		DontKnow = 10,
		SplashType = 11
	}
}
GameTypesTable = {
	File = "mp/gametypesTable.csv",
	Cols = {
		Ref = 0,
		Name = 1,
		Desc = 2,
		Image = 3,
		TeamChoice = 4,
		ClassChoice = 5,
		RoundBased = 6,
		GenericMenu = 7,
		ClassicName = 8
	}
}
Cac.EnableMenuCache = function ()
	if Engine.InFrontend() then
		Cac.MenuCache.IsCustomClassRestrictedCache = {}
		Cac.MenuCache.InventoryUtils_GetLootData = {}
		return 
	else
		Cac.MenuCache.CacheResults = true
	end
end

Cac.DisableMenuCache = function ()
	Cac.MenuCache.CacheResults = false
	if Engine.InFrontend() then
		Cac.MenuCache.IsCustomClassRestrictedCache = {}
		Cac.MenuCache.InventoryUtils_GetLootData = {}
	end
end

f0_local0 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0
	for f3_local5, f3_local6 in ipairs( f3_arg1 ) do
		local f3_local4 = f3_local0[f3_local6]
		if f3_local4 == nil then
			f3_local4 = {}
			f3_local0[f3_local6] = f3_local4
		end
		f3_local0 = f3_local4
	end
	return f3_local0
end

Cac.GetCachedData_InventoryUtils_GetLootData = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	if not Cac.MenuCache.CacheResults then
		return 
	end
	local f4_local0 = nil
	if f4_arg3 ~= nil then
		f4_local0 = f0_local0( Cac.MenuCache.InventoryUtils_GetLootData, {
			f4_arg0,
			f4_arg1 or "nil",
			f4_arg2 or "nil",
			f4_arg3.Type,
			f4_arg3.ItemId
		} )
	else
		f4_local0 = f0_local0( Cac.MenuCache.InventoryUtils_GetLootData, {
			f4_arg0,
			f4_arg1 or "nil",
			f4_arg2 or "nil"
		} )
	end
	if #f4_local0 == 0 then
		return false, false
	end
	return true, f4_local0[1], Cac.MenuCache.ForceCacheRefresh
end

Cac.SetCachedData_InventoryUtils_GetLootData = function ( f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4 )
	if not Cac.MenuCache.CacheResults then
		return 
	end
	local f5_local0 = nil
	if f5_arg3 ~= nil then
		f5_local0 = f0_local0( Cac.MenuCache.InventoryUtils_GetLootData, {
			f5_arg0,
			f5_arg1 or "nil",
			f5_arg2 or "nil",
			f5_arg3.Type,
			f5_arg3.ItemId
		} )
	else
		f5_local0 = f0_local0( Cac.MenuCache.InventoryUtils_GetLootData, {
			f5_arg0,
			f5_arg1 or "nil",
			f5_arg2 or "nil"
		} )
	end
	f5_local0[1] = f5_arg4
end

MatchRules.AllowCustomClasses = function ()
	if not MatchRules.IsUsingMatchRulesData() then
		return true
	else
		return MatchRules.GetData( "commonOption", "allowCustomClasses" )
	end
end

Cac.GetCacConfig = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
	assert( f7_arg1 ~= nil, "Class location is a required parameter." )
	if f7_arg2 == nil then
		f7_arg2 = Cac.GetSelectedClassIndex( f7_arg1 )
	end
	if Cac.IsMatchPresetClass( f7_arg1 ) then
		local f7_local0 = Cac.Settings.DataLoc[f7_arg1].teamName
		if not Cac.IsClassInUse( f7_arg1, f7_arg2 ) then
			return Cac.GetDefaultClassConfig( f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
		elseif f7_arg6 ~= nil then
			return MatchRules.GetData( "defaultClasses", f7_local0, f7_arg2, "class", f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
		elseif f7_arg5 ~= nil then
			return MatchRules.GetData( "defaultClasses", f7_local0, f7_arg2, "class", f7_arg3, f7_arg4, f7_arg5 )
		elseif f7_arg4 ~= nil then
			return MatchRules.GetData( "defaultClasses", f7_local0, f7_arg2, "class", f7_arg3, f7_arg4 )
		elseif f7_arg3 ~= nil then
			return MatchRules.GetData( "defaultClasses", f7_local0, f7_arg2, "class", f7_arg3 )
		end
	elseif (f7_arg1 == "customClasses" or f7_arg1 == "privateMatchCustomClasses") and Cac.Settings.DataLoc[f7_arg1].baseClassSlots <= f7_arg2 then
		f7_arg2 = f7_arg2 - Cac.Settings.DataLoc[f7_arg1].baseClassSlots
		if f7_arg6 ~= nil then
			return Engine.GetPlayerDataExtendedEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
		elseif f7_arg5 ~= nil then
			return Engine.GetPlayerDataExtendedEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5 )
		elseif f7_arg4 ~= nil then
			return Engine.GetPlayerDataExtendedEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3, f7_arg4 )
		elseif f7_arg3 ~= nil then
			return Engine.GetPlayerDataExtendedEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3 )
		end
	elseif f7_arg6 ~= nil then
		return Engine.GetPlayerDataEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5, f7_arg6 )
	elseif f7_arg5 ~= nil then
		return Engine.GetPlayerDataEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5 )
	elseif f7_arg4 ~= nil then
		return Engine.GetPlayerDataEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3, f7_arg4 )
	elseif f7_arg3 ~= nil then
		return Engine.GetPlayerDataEx( f7_arg0, CoD.GetStatsGroupForGameMode(), f7_arg1, f7_arg2, f7_arg3 )
	end
	assert( false )
end

Cac.SetCacConfig = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6, f8_arg7 )
	assert( f8_arg1 ~= nil, "Class location is a required parameter." )
	if f8_arg2 == nil then
		f8_arg2 = Cac.GetSelectedClassIndex( f8_arg1 )
	end
	DebugPrint( "Cac.SetCacConfig() controller: " .. f8_arg0 .. " location: " .. f8_arg1 .. " slot: " .. f8_arg2 )
	if Cac.IsMatchPresetClass( f8_arg1 ) then
		local f8_local0 = Cac.Settings.DataLoc[f8_arg1].teamName
		if f8_arg3 ~= "inUse" and not Cac.IsClassInUse( f8_arg1, f8_arg2 ) then
			local f8_local1 = {}
			Cac.CopyClassToObj( f8_arg1, f8_arg2, f8_local1 )
			Cac.SetClassInUse( f8_arg1, f8_arg2 )
			Cac.PasteClassFromObj( f8_arg1, f8_arg2, f8_local1 )
		end
		if f8_arg7 ~= nil then
			return MatchRules.SetData( "defaultClasses", f8_local0, f8_arg2, "class", f8_arg3, f8_arg4, f8_arg5, f8_arg6, f8_arg7 )
		elseif f8_arg6 ~= nil then
			return MatchRules.SetData( "defaultClasses", f8_local0, f8_arg2, "class", f8_arg3, f8_arg4, f8_arg5, f8_arg6 )
		elseif f8_arg5 ~= nil then
			return MatchRules.SetData( "defaultClasses", f8_local0, f8_arg2, "class", f8_arg3, f8_arg4, f8_arg5 )
		elseif f8_arg4 ~= nil then
			return MatchRules.SetData( "defaultClasses", f8_local0, f8_arg2, "class", f8_arg3, f8_arg4 )
		elseif f8_arg3 ~= nil then
			return MatchRules.SetData( "defaultClasses", f8_local0, f8_arg2, "class", f8_arg3 )
		end
	elseif (f8_arg1 == "customClasses" or f8_arg1 == "privateMatchCustomClasses") and Cac.Settings.DataLoc[f8_arg1].baseClassSlots <= f8_arg2 then
		f8_arg2 = f8_arg2 - Cac.Settings.DataLoc[f8_arg1].baseClassSlots
		if f8_arg7 ~= nil then
			return Engine.SetPlayerDataExtendedEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6, f8_arg7 )
		elseif f8_arg6 ~= nil then
			return Engine.SetPlayerDataExtendedEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6 )
		elseif f8_arg5 ~= nil then
			return Engine.SetPlayerDataExtendedEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5 )
		elseif f8_arg4 ~= nil then
			return Engine.SetPlayerDataExtendedEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4 )
		elseif f8_arg3 ~= nil then
			return Engine.SetPlayerDataExtendedEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3 )
		end
	elseif f8_arg7 ~= nil then
		return Engine.SetPlayerDataEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6, f8_arg7 )
	elseif f8_arg6 ~= nil then
		return Engine.SetPlayerDataEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5, f8_arg6 )
	elseif f8_arg5 ~= nil then
		return Engine.SetPlayerDataEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5 )
	elseif f8_arg4 ~= nil then
		return Engine.SetPlayerDataEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3, f8_arg4 )
	elseif f8_arg3 ~= nil then
		return Engine.SetPlayerDataEx( f8_arg0, CoD.GetStatsGroupForGameMode(), f8_arg1, f8_arg2, f8_arg3 )
	end
	assert( false )
end

f0_local1 = function ()
	local f9_local0 = Engine.GetLuiRoot()
	if f9_local0 then
		if f9_local0.cacData == nil then
			f9_local0.cacData = {
				SelectedClassIndices = {
					customClasses = 0,
					privateMatchCustomClasses = 0,
					defaultClassesTeam1 = 0,
					defaultClassesTeam2 = 0
				}
			}
		end
		return f9_local0.cacData
	else
		return nil
	end
end

Cac.GetSelectedControllerIndex = function ()
	local f10_local0 = f0_local1()
	if f10_local0 then
		return f10_local0.selectedControllerIndex
	else
		DebugPrint( "LUI WARNING: Cac.GetSelectedControllerIndex(): function called before root is created or cacData is setup." )
		return nil
	end
end

Cac.SetSelectedControllerIndex = function ( f11_arg0 )
	if f11_arg0 == nil then
		DebugPrint( "LUI WARNING: Cac.SetSelectedControllerIndex(): setting controller index to nil, likely not intended." )
		return 
	end
	local f11_local0 = f0_local1()
	if f11_local0 then
		f11_local0.selectedControllerIndex = f11_arg0
	else
		DebugPrint( "LUI WARNING: Cac.SetSelectedControllerIndex(): function called before root is created." )
	end
end

Cac.GetSelectedClassIndex = function ( f12_arg0 )
	assert( f12_arg0 ~= nil, "Class location is a required parameter." )
	local f12_local0 = f0_local1()
	if f12_local0 then
		return f12_local0.SelectedClassIndices[f12_arg0]
	else
		DebugPrint( "LUI WARNING: Cac.GetSelectedClassIndex(): function called before root is created or cacData is setup." )
		return 0
	end
end

Cac.SetSelectedClassIndex = function ( f13_arg0, f13_arg1 )
	assert( f13_arg1 ~= nil, "Class location is a required parameter." )
	local f13_local0 = f0_local1()
	if f13_local0 then
		f13_local0.SelectedClassIndices[f13_arg1] = f13_arg0
	else
		DebugPrint( "LUI WARNING: Cac.SetSelectedClassIndex(): function called before root is created or cacData is setup." )
	end
end

Cac.GetExtendedSlotLootData = function ( f14_arg0 )
	if not Engine.HasExtendedLoadouts( f14_arg0 ) and Engine.GetDvarInt( "extendedLoadoutsKillswitch" ) == 0 then
		local f14_local0 = LUI.InventoryUtils.GetLootData( nil, nil, {
			Type = LUI.InventoryUtils.UnlockTypes.FEATURE,
			ItemId = Cac.ExtendedLoadoutUnlockRef
		} )
		if Engine.InFrontend() and f14_local0 and f14_local0.lockStatus == Cac.ItemLockStatus.DlcRequired and f14_local0.dlcRequirement then
			return f14_local0
		end
	end
	return nil
end

Cac.GetCustomClassCount = function ( f15_arg0 )
	assert( f15_arg0 ~= nil, "Class location is a required parameter." )
	local f15_local0 = Cac.Settings.DataLoc[f15_arg0]
	local f15_local1 = f15_local0.maxClassSlots
	local f15_local2 = Cac.GetSelectedControllerIndex()
	if f15_arg0 == "customClasses" or f15_arg0 == "privateMatchCustomClasses" then
		local f15_local3 = false
		if Engine.GetOnlineGame() and Engine.GetDvarInt( "extendedLoadoutsKillswitch" ) == 0 then
			local f15_local4 = LUI.InventoryUtils.GetLootData( nil, nil, {
				Type = LUI.InventoryUtils.UnlockTypes.FEATURE,
				ItemId = Cac.ExtendedLoadoutUnlockRef
			} )
			if f15_local4 then
				if Engine.InFrontend() and f15_local4.lockStatus == Cac.ItemLockStatus.DlcRequired and f15_local4.dlcRequirement then
					f15_local3 = true
				elseif Engine.HasExtendedLoadouts( f15_local2 ) and f15_local4.lockStatus == Cac.ItemLockStatus.Unlocked then
					f15_local3 = true
				end
			end
		end
		if not f15_local3 then
			f15_local1 = f15_local0.baseClassSlots
		end
	end
	if f15_local0.hasGameModeSlot then
		local f15_local3 = GameX.GetGameMode()
		if f15_local3 ~= "sd" and f15_local3 ~= "sr" and f15_local3 ~= "ctf" then
			if f15_local3 == "infect" then
				if f15_arg0 == "defaultClassesTeam1" then
					f15_local1 = 2
				else
					f15_local1 = 1
				end
			else
				f15_local1 = f15_local1 - 1
			end
		end
	end
	return f15_local1
end

Cac.InPermanentLockingContext = function ()
	return LUI.FlowManager.IsInStackRoot( "menu_unlock_gear" )
end

Cac.IsItemDefaultUnlockable = function ( f17_arg0, f17_arg1 )
	if not Engine.InFrontend() and LUI.CacLayout.ClassLoc ~= nil and Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
		return true
	elseif not (not f17_arg0 or Engine.Inventory_GetItemTypeByGuid( f17_arg0 ) ~= Cac.InventoryItemType.Default) or f17_arg1 and Engine.Inventory_GetItemTypeByReference( f17_arg1 ) == Cac.InventoryItemType.Default then
		if not f17_arg1 then
			f17_arg1 = Engine.LookupStatsTableColumnForGUID( f17_arg0, StatsTable.Cols.Ref )
		end
		if Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f17_arg1, UnlockTable.Cols.RequiredItems ) ~= "" then
			return false
		else
			return true
		end
	else
		return false
	end
end

Cac.GetItemPermanentLockState = function ( f18_arg0, f18_arg1 )
	local f18_local0 = "Locked"
	local f18_local1 = -1
	local f18_local2 = ""
	if not f18_arg1 or not Cac.IsItemDefaultUnlockable( nil, f18_arg1 ) then
		return "Hidden", f18_local1, f18_local2
	end
	local f18_local3 = "ch_prPurchase_" .. f18_arg1
	if f18_local3 ~= nil then
		local f18_local4 = Engine.CheckPlayerDataEx( f18_arg0, CoD.StatsGroup.Ranked, "challengeProgress", f18_local3 )
		local f18_local5 = 0
		if f18_local4 then
			f18_local5 = Engine.GetPlayerDataEx( f18_arg0, CoD.StatsGroup.Ranked, "challengeProgress", f18_local3 )
		end
		local f18_local6 = 0
		local f18_local7 = false
		local f18_local8 = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f18_arg1, UnlockTable.Cols.Rank )
		local f18_local9 = f18_local8 and f18_local8 ~= ""
		if f18_local9 and tonumber( f18_local8 ) <= f18_local6 then
			f18_local7 = true
		end
		if f18_local5 >= 2 or f18_local7 then
			f18_local0 = "Unlocked"
		else
			f18_local0 = "Locked"
			local f18_local10 = 0
			if f18_local9 then
				f18_local10 = tonumber( f18_local8 ) + 1
			end
			f18_local2 = Engine.Localize( "LUA_MP_FRONTEND_PRESTIGE_UNLOCK", f18_local10 )
		end
	end
	return f18_local0, f18_local1, f18_local2
end

Cac.IsItemPermanentlyUnlocked = function ( f19_arg0, f19_arg1 )
	local f19_local0, f19_local1, f19_local2 = Cac.GetItemPermanentLockState( f19_arg0, f19_arg1 )
	return f19_local0 == "Unlocked"
end

Cac.AllDefaultItemsUnlocked = function ()
	if GameX.IsPracticeRound() or Engine.GetDvarBool( "xblive_privatematch" ) or not Engine.GetDvarBool( "onlinegame" ) then
		return true
	elseif LUI.CacLayout.ClassLoc ~= nil and Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
		return true
	else
		return false
	end
end

Cac.IsItemUnlocked = function ( f21_arg0, f21_arg1, f21_arg2 )
	return Cac.GetItemLockState( f21_arg0, nil, f21_arg1, f21_arg2 ) == "Unlocked"
end

Cac.GetUnlockItemRefForCategory = function ( f22_arg0, f22_arg1, f22_arg2 )
	local f22_local0, f22_local1 = nil
	if GameX.IsPracticeRound() then
		f22_local0 = Cac.GetPracticeRoundWeaponName( Cac.GetSelectedControllerIndex(), Cac.GetSelectedClassIndex( f22_arg1 ), f22_arg0 )
	else
		f22_local0 = Cac.GetEquippedWeapon( f22_arg0, 0, f22_arg1 )
	end
	return Cac.GetWeaponNameFromLootName( f22_local0 ) .. " " .. f22_arg2
end

f0_local2 = {
	iw5_dlcgun12loot7_mp = "iw5_dlcgun12loot7"
}
Cac.GetUnlockItemRef = function ( f23_arg0, f23_arg1, f23_arg2 )
	local f23_local0 = f0_local2[f23_arg2] or f23_arg2
	if f23_arg0 then
		if f23_arg1 == "Primary_Attachment" or f23_arg1 == "Primary_Camo" or f23_arg1 == "Primary_Reticle" then
			f23_local0 = Cac.GetUnlockItemRefForCategory( "Primary", f23_arg0, f23_arg2 )
		elseif f23_arg1 == "Secondary_Attachment" or f23_arg1 == "Secondary_Camo" or f23_arg1 == "Secondary_Reticle" then
			f23_local0 = Cac.GetUnlockItemRefForCategory( "Secondary", f23_arg0, f23_arg2 )
		end
	end
	return f23_local0
end

Cac.IsClassItemUnlocked = function ( f24_arg0, f24_arg1, f24_arg2, f24_arg3 )
	local f24_local0 = Cac.GetUnlockItemRef( f24_arg1, f24_arg2, f24_arg3 )
	if Cac.InPermanentLockingContext() then
		return Cac.IsItemPermanentlyUnlocked( f24_arg0, f24_local0 )
	elseif f24_arg2 == "Primary_Camo" or f24_arg2 == "Primary_Reticle" or f24_arg2 == "Secondary_Camo" or f24_arg2 == "Secondary_Reticle" then
		local f24_local1 = Cac.IsItemUnlocked( f24_arg0, f24_local0, true )
		if f24_local1 == true then
			f24_local0 = f24_arg3
		else
			return f24_local1
		end
	end
	return Cac.IsItemUnlocked( f24_arg0, f24_local0 )
end

Cac.GetItemLockState = function ( f25_arg0, f25_arg1, f25_arg2, f25_arg3 )
	if not f25_arg3 and Cac.AllDefaultItemsUnlocked() and Cac.IsItemDefaultUnlockable( f25_arg1, f25_arg2 ) then
		return "Unlocked", 0, ""
	elseif f25_arg1 then
		local f25_local0, f25_local1, f25_local2 = Engine.GetItemLockState( f25_arg0, f25_arg1 )
		if not f25_arg2 then
			f25_arg2 = Engine.LookupStatsTableColumnForGUID( f25_arg1, StatsTable.Cols.Ref )
		end
		if Cac.GetItemType( f25_arg1 ) == ItemTypes.Weapon and f25_local1 == Cac.ItemLockStatus.DlcRequired then
			local f25_local3 = Engine.Inventory_GetItemTypeByGuid( f25_arg1 )
			if f25_local3 == Cac.InventoryItemType.Loot then
				if not Engine.Inventory_IsItemUsableForPlayer( f25_arg0, f25_arg2 ) then
					f25_local0 = "Hidden"
					f25_local1 = Cac.ItemLockStatus.NotInInventory
					f25_local2 = ""
				end
			elseif f25_local3 == Cac.InventoryItemType.Challenge and not Engine.Inventory_IsItemUsableForPlayer( f25_arg0, f25_arg2 ) then
				local f25_local4 = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f25_arg2, UnlockTable.Cols.DlcEarlyAccess )
				if not f25_local4 or f25_local4 == "" then
					f25_local0 = "Hidden"
					f25_local1 = Cac.ItemLockStatus.NotInInventory
					f25_local2 = ""
				end
			end
		end
		return f25_local0, f25_local1, f25_local2
	else
		return Engine.GetItemLockStateByItemRef( f25_arg0, f25_arg2 )
	end
end

Cac.GetClassItemLockState = function ( f26_arg0, f26_arg1, f26_arg2, f26_arg3, f26_arg4 )
	local f26_local0 = Cac.GetUnlockItemRef( f26_arg2, f26_arg3, f26_arg4 )
	if Cac.InPermanentLockingContext() then
		return Cac.GetItemPermanentLockState( f26_arg0, f26_local0 )
	elseif f26_arg3 == "Primary_Camo" or f26_arg3 == "Secondary_Camo" then
		if Cac.IsItemUnlocked( f26_arg0, f26_local0, true ) == true then
			f26_local0 = f26_arg4
		end
		return Cac.GetItemLockState( f26_arg0, f26_arg1, f26_local0, true )
	elseif f26_arg3 == "Primary_Reticle" or f26_arg3 == "Secondary_Reticle" then
		if Cac.IsItemUnlocked( f26_arg0, f26_local0 ) == true then
			f26_local0 = f26_arg4
		end
		return Cac.GetItemLockState( f26_arg0, f26_arg1, f26_local0 )
	else
		return Cac.GetItemLockState( f26_arg0, f26_arg1, f26_local0 )
	end
end

Cac.IsCustomClassWeaponLootRestricted = function ( f27_arg0, f27_arg1 )
	local f27_local0 = false
	if Cac.IsWeaponLootRestricted( Cac.GetEquippedWeapon( "Primary", 0, f27_arg0, f27_arg1 ) ) or Cac.IsWeaponLootRestricted( Cac.GetEquippedWeapon( "Secondary", 0, f27_arg0, f27_arg1 ) ) then
		f27_local0 = true
	end
	return f27_local0
end

Cac.IsCustomClassRestricted_Internal = function ( f28_arg0, f28_arg1 )
	if not Cac.IsMatchPresetClass( f28_arg0 ) then
		if not MatchRules.AllowCustomClasses() then
			return true
		elseif Cac.IsCustomClassWeaponLootRestricted( f28_arg0, f28_arg1 ) then
			return true
		elseif f28_arg1 == nil then
			f28_arg1 = Cac.GetSelectedClassIndex( f28_arg0 )
		end
		if Cac.GetMaxEquippedWeaponCount( f28_arg0 ) < Cac.GetEquippedWeaponCount( f28_arg0, f28_arg1 ) then
			return true
		else
			return MatchRules.CustomClassIsRestricted( Cac.GetSelectedControllerIndex(), CoD.GetStatsGroupForGameMode(), f28_arg0, f28_arg1 )
		end
	else
		return false
	end
end

Cac.IsCustomClassRestricted = function ( f29_arg0, f29_arg1 )
	if Cac.MenuCache.CacheResults or not Engine.InFrontend() then
		local f29_local0 = f0_local0( Cac.MenuCache.IsCustomClassRestrictedCache, {
			Cac.GetSelectedControllerIndex(),
			f29_arg0,
			f29_arg1
		} )
		local f29_local1 = nil
		if #f29_local0 == 0 then
			f29_local1 = Cac.IsCustomClassRestricted_Internal( f29_arg0, f29_arg1 )
			f29_local0[1] = f29_local1
		else
			f29_local1 = f29_local0[1]
		end
		return f29_local1
	else
		return Cac.IsCustomClassRestricted_Internal( f29_arg0, f29_arg1 )
	end
end

function IsAnyCustomClassRestricted_Internal( f30_arg0, f30_arg1, f30_arg2, f30_arg3, f30_arg4 )
	if Cac.IsCustomClassWeaponLootRestricted( f30_arg2, f30_arg3 ) then
		return true
	elseif f30_arg4 < Cac.GetEquippedWeaponCount( f30_arg2, f30_arg3 ) then
		return true
	elseif MatchRules.CustomClassIsRestricted( f30_arg0, f30_arg1, f30_arg2, f30_arg3 ) then
		return true
	else
		return false
	end
end

Cac.IsAnyCustomClassRestricted = function ( f31_arg0 )
	local f31_local0 = Cac.GetCustomClassLoc()
	if not Cac.IsMatchPresetClass( f31_local0 ) then
		if not MatchRules.AllowCustomClasses() then
			return true
		end
		local f31_local1 = Cac.GetCustomClassCount( f31_local0 )
		local f31_local2 = Cac.GetMaxEquippedWeaponCount( f31_local0 )
		local f31_local3 = CoD.GetStatsGroupForGameMode()
		local f31_local4 = Cac.GetSelectedControllerIndex()
		if f31_arg0 then
			if IsAnyCustomClassRestricted_Internal( f31_local4, f31_local3, f31_local0, Cac.CustomClassIndexForRestrictCheck, f31_local2 ) then
				Cac.IsAnyCustomClassRestrictedCache = true
				Cac.CustomClassIndexForRestrictCheck = 0
				return true
			end
			Cac.CustomClassIndexForRestrictCheck = Cac.CustomClassIndexForRestrictCheck + 1
			if Cac.CustomClassIndexForRestrictCheck == f31_local1 then
				Cac.CustomClassIndexForRestrictCheck = 0
				Cac.IsAnyCustomClassRestrictedCache = false
			end
			return Cac.IsAnyCustomClassRestrictedCache
		end
		for f31_local5 = 0, f31_local1 - 1, 1 do
			if IsAnyCustomClassRestricted_Internal( f31_local4, f31_local3, f31_local0, f31_local5, f31_local2 ) then
				return true
			end
		end
	end
	return false
end

Cac.NumScorestreakModuleUnlocked = function ( f32_arg0 )
	local f32_local0 = 0
	for f32_local1 = 1, 3, 1 do
		if Cac.IsItemUnlocked( f32_arg0, "scorestreak_module_" .. f32_local1 ) then
			f32_local0 = f32_local0 + 1
		end
	end
	return f32_local0
end

Cac.IsDefaultClassLocked = function ( f33_arg0, f33_arg1 )
	if GameX.IsPracticeRound() then
		return false
	elseif f33_arg1 == 3 then
		return not Cac.IsItemUnlocked( f33_arg0, "demolitions" )
	elseif f33_arg1 == 4 then
		return not Cac.IsItemUnlocked( f33_arg0, "sniper" )
	else
		return false
	end
end

Cac.IsCustomClassDlcLocked = function ( f34_arg0, f34_arg1, f34_arg2 )
	if not Cac.IsMatchPresetClass( f34_arg1 ) and (f34_arg1 == "customClasses" or f34_arg1 == "privateMatchCustomClasses") and f34_arg2 >= 10 and (not Engine.HasExtendedLoadouts( f34_arg0 ) or not Cac.IsItemUnlocked( f34_arg0, Cac.ExtendedLoadoutUnlockRef )) then
		return true
	else
		return false
	end
end

Cac.IsCustomClassLocked = function ( f35_arg0, f35_arg1, f35_arg2 )
	if not Cac.IsMatchPresetClass( f35_arg1 ) then
		if f35_arg1 ~= "privateMatchCustomClasses" then
			if not Cac.IsItemUnlocked( f35_arg0, "cac" ) then
				return true
			end
			local f35_local0 = Lobby.GetPlayerPrestigeLevel( f35_arg0 )
			assert( f35_local0 ~= -1, "Invalid Prestige Level" )
			if f35_arg2 > 4 and f35_arg2 < 10 and f35_local0 < f35_arg2 - 4 then
				return true
			end
		end
		if Cac.IsCustomClassDlcLocked( f35_arg0, f35_arg1, f35_arg2 ) then
			return true
		end
	end
	return false
end

f0_local11 = {
	Primary = function ( f36_arg0, f36_arg1 )
		return Cac.GetWeaponRestricted( f36_arg0, f36_arg1 )
	end,
	Primary_Attachment = function ( f37_arg0, f37_arg1 )
		return Cac.GetAttachRestricted( f37_arg0 )
	end,
	Primary_Camo = function ( f38_arg0, f38_arg1 )
		return nil
	end,
	Primary_Reticle = function ( f39_arg0, f39_arg1 )
		return nil
	end,
	Secondary = function ( f40_arg0, f40_arg1 )
		return Cac.GetWeaponRestricted( f40_arg0, f40_arg1 )
	end,
	Secondary_Attachment = function ( f41_arg0, f41_arg1 )
		return Cac.GetAttachRestricted( f41_arg0 )
	end,
	Secondary_Camo = function ( f42_arg0, f42_arg1 )
		return nil
	end,
	Secondary_Reticle = function ( f43_arg0, f43_arg1 )
		return nil
	end,
	Lethal = function ( f44_arg0, f44_arg1 )
		return Cac.GetPerkRestricted( f44_arg0 )
	end,
	Tactical = function ( f45_arg0, f45_arg1 )
		return Cac.GetPerkRestricted( f45_arg0 )
	end,
	Perk_Slot1 = function ( f46_arg0, f46_arg1 )
		return Cac.GetPerkRestricted( f46_arg0 )
	end,
	Perk_Slot2 = function ( f47_arg0, f47_arg1 )
		return Cac.GetPerkRestricted( f47_arg0 )
	end,
	Perk_Slot3 = function ( f48_arg0, f48_arg1 )
		return Cac.GetPerkRestricted( f48_arg0 )
	end,
	Streak = function ( f49_arg0, f49_arg1 )
		return Cac.GetStreakRestricted( f49_arg0 )
	end,
	StreakModules = function ( f50_arg0, f50_arg1 )
		return Cac.GetModuleRestricted( f50_arg0 )
	end,
	Wildcard = function ( f51_arg0, f51_arg1 )
		return Cac.GetPerkRestricted( f51_arg0 )
	end
}
Cac.GetItemRestricted = function ( f52_arg0, f52_arg1, f52_arg2 )
	return f0_local11[f52_arg0]( f52_arg1, f52_arg2 )
end

f0_local12 = {
	Primary = function ( f53_arg0, f53_arg1 )
		return Cac.SetWeaponRestricted( f53_arg0, f53_arg1 )
	end,
	Primary_Attachment = function ( f54_arg0, f54_arg1 )
		return Cac.SetAttachRestricted( f54_arg0, f54_arg1 )
	end,
	Primary_Camo = function ( f55_arg0, f55_arg1 )
		return nil
	end,
	Primary_Reticle = function ( f56_arg0, f56_arg1 )
		return nil
	end,
	Secondary = function ( f57_arg0, f57_arg1 )
		return Cac.SetWeaponRestricted( f57_arg0, f57_arg1 )
	end,
	Secondary_Attachment = function ( f58_arg0, f58_arg1 )
		return Cac.SetAttachRestricted( f58_arg0, f58_arg1 )
	end,
	Secondary_Camo = function ( f59_arg0, f59_arg1 )
		return nil
	end,
	Secondary_Reticle = function ( f60_arg0, f60_arg1 )
		return nil
	end,
	Lethal = function ( f61_arg0, f61_arg1 )
		return Cac.SetPerkRestricted( f61_arg0, f61_arg1 )
	end,
	Tactical = function ( f62_arg0, f62_arg1 )
		return Cac.SetPerkRestricted( f62_arg0, f62_arg1 )
	end,
	Perk_Slot1 = function ( f63_arg0, f63_arg1 )
		return Cac.SetPerkRestricted( f63_arg0, f63_arg1 )
	end,
	Perk_Slot2 = function ( f64_arg0, f64_arg1 )
		return Cac.SetPerkRestricted( f64_arg0, f64_arg1 )
	end,
	Perk_Slot3 = function ( f65_arg0, f65_arg1 )
		return Cac.SetPerkRestricted( f65_arg0, f65_arg1 )
	end,
	Streak = function ( f66_arg0, f66_arg1 )
		return Cac.SetStreakRestricted( f66_arg0, f66_arg1 )
	end,
	StreakModules = function ( f67_arg0, f67_arg1 )
		return Cac.SetModuleRestricted( f67_arg0, f67_arg1 )
	end,
	Wildcard = function ( f68_arg0, f68_arg1 )
		return Cac.SetPerkRestricted( f68_arg0, f68_arg1 )
	end
}
Cac.SetItemRestricted = function ( f69_arg0, f69_arg1, f69_arg2 )
	return f0_local12[f69_arg0]( f69_arg1, f69_arg2 )
end

local f0_local13 = {
	Primary = function ( f70_arg0, f70_arg1 )
		return Cac.GetWeaponClassRestricted( f70_arg1 )
	end,
	Primary_Attachment = function ( f71_arg0, f71_arg1 )
		return Cac.GetAttachClassRestricted( f71_arg1 )
	end,
	Primary_Camo = function ( f72_arg0, f72_arg1 )
		return nil
	end,
	Primary_Reticle = function ( f73_arg0, f73_arg1 )
		return nil
	end,
	Secondary = function ( f74_arg0, f74_arg1 )
		return Cac.GetWeaponClassRestricted( f74_arg1 )
	end,
	Secondary_Attachment = function ( f75_arg0, f75_arg1 )
		return Cac.GetAttachClassRestricted( f75_arg1 )
	end,
	Secondary_Camo = function ( f76_arg0, f76_arg1 )
		return nil
	end,
	Secondary_Reticle = function ( f77_arg0, f77_arg1 )
		return nil
	end,
	Lethal = function ( f78_arg0, f78_arg1 )
		return Cac.GetPerkClassRestricted( f78_arg0 )
	end,
	Tactical = function ( f79_arg0, f79_arg1 )
		return Cac.GetPerkClassRestricted( f79_arg0 )
	end,
	Perk_Slot1 = function ( f80_arg0, f80_arg1 )
		return Cac.GetPerkClassRestricted( f80_arg0 )
	end,
	Perk_Slot2 = function ( f81_arg0, f81_arg1 )
		return Cac.GetPerkClassRestricted( f81_arg0 )
	end,
	Perk_Slot3 = function ( f82_arg0, f82_arg1 )
		return Cac.GetPerkClassRestricted( f82_arg0 )
	end,
	Streak = function ( f83_arg0, f83_arg1 )
		return Cac.GetAllStreaksRestricted()
	end,
	StreakModules = function ( f84_arg0, f84_arg1 )
		return Cac.GetModuleClassRestricted( f84_arg1 )
	end,
	Wildcard = function ( f85_arg0, f85_arg1 )
		return Cac.GetPerkClassRestricted( f85_arg0 )
	end
}
Cac.GetItemClassRestricted = function ( f86_arg0, f86_arg1 )
	return f0_local13[f86_arg0]( f86_arg0, f86_arg1 )
end

local f0_local14 = {
	Primary = function ( f87_arg0, f87_arg1, f87_arg2 )
		return Cac.SetWeaponClassRestricted( f87_arg1, f87_arg2 )
	end,
	Primary_Attachment = function ( f88_arg0, f88_arg1, f88_arg2 )
		return Cac.SetAttachClassRestricted( f88_arg1, f88_arg2 )
	end,
	Primary_Camo = function ( f89_arg0, f89_arg1, f89_arg2 )
		return nil
	end,
	Primary_Reticle = function ( f90_arg0, f90_arg1, f90_arg2 )
		return nil
	end,
	Secondary = function ( f91_arg0, f91_arg1, f91_arg2 )
		return Cac.SetWeaponClassRestricted( f91_arg1, f91_arg2 )
	end,
	Secondary_Attachment = function ( f92_arg0, f92_arg1, f92_arg2 )
		return Cac.SetAttachClassRestricted( f92_arg1, f92_arg2 )
	end,
	Secondary_Camo = function ( f93_arg0, f93_arg1, f93_arg2 )
		return nil
	end,
	Secondary_Reticle = function ( f94_arg0, f94_arg1, f94_arg2 )
		return nil
	end,
	Lethal = function ( f95_arg0, f95_arg1, f95_arg2 )
		return Cac.SetPerkClassRestricted( f95_arg0, f95_arg2 )
	end,
	Tactical = function ( f96_arg0, f96_arg1, f96_arg2 )
		return Cac.SetPerkClassRestricted( f96_arg0, f96_arg2 )
	end,
	Perk_Slot1 = function ( f97_arg0, f97_arg1, f97_arg2 )
		return Cac.SetPerkClassRestricted( f97_arg0, f97_arg2 )
	end,
	Perk_Slot2 = function ( f98_arg0, f98_arg1, f98_arg2 )
		return Cac.SetPerkClassRestricted( f98_arg0, f98_arg2 )
	end,
	Perk_Slot3 = function ( f99_arg0, f99_arg1, f99_arg2 )
		return Cac.SetPerkClassRestricted( f99_arg0, f99_arg2 )
	end,
	Streak = function ( f100_arg0, f100_arg1, f100_arg2 )
		return Cac.SetAllStreaksRestricted( f100_arg2 )
	end,
	StreakModules = function ( f101_arg0, f101_arg1, f101_arg2 )
		return Cac.SetModuleClassRestricted( f101_arg1, f101_arg2 )
	end,
	Wildcard = function ( f102_arg0, f102_arg1, f102_arg2 )
		return Cac.SetPerkClassRestricted( f102_arg0, f102_arg2 )
	end
}
Cac.SetItemClassRestricted = function ( f103_arg0, f103_arg1, f103_arg2 )
	return f0_local14[f103_arg0]( f103_arg0, f103_arg1, f103_arg2 )
end

Cac.GetWeaponClassRestricted = function ( f104_arg0 )
	return MatchRules.GetData( "commonOption", "weaponClassRestricted", f104_arg0 )
end

Cac.SetWeaponClassRestricted = function ( f105_arg0, f105_arg1 )
	MatchRules.SetData( "commonOption", "weaponClassRestricted", f105_arg0, f105_arg1 )
end

Cac.GetWeaponRestricted = function ( f106_arg0, f106_arg1 )
	if Cac.IsWeaponLootRestricted( f106_arg1 ) then
		return true
	else
		return MatchRules.GetData( "commonOption", "weaponRestricted", f106_arg0 )
	end
end

Cac.SetWeaponRestricted = function ( f107_arg0, f107_arg1 )
	MatchRules.SetData( "commonOption", "weaponRestricted", f107_arg0, f107_arg1 )
end

Cac.GetAttachClassRestricted = function ( f108_arg0 )
	return MatchRules.GetData( "commonOption", "attachmentClassRestricted", f108_arg0 )
end

Cac.SetAttachClassRestricted = function ( f109_arg0, f109_arg1 )
	MatchRules.SetData( "commonOption", "attachmentClassRestricted", f109_arg0, f109_arg1 )
end

Cac.GetAttachRestricted = function ( f110_arg0 )
	return MatchRules.GetData( "commonOption", "attachmentRestricted", f110_arg0 )
end

Cac.SetAttachRestricted = function ( f111_arg0, f111_arg1 )
	MatchRules.SetData( "commonOption", "attachmentRestricted", f111_arg0, f111_arg1 )
end

Cac.GetPerkClassRestricted = function ( f112_arg0 )
	return MatchRules.GetData( "commonOption", "perkClassRestricted", f112_arg0 )
end

Cac.SetPerkClassRestricted = function ( f113_arg0, f113_arg1 )
	return MatchRules.SetData( "commonOption", "perkClassRestricted", f113_arg0, f113_arg1 )
end

Cac.GetPerkRestricted = function ( f114_arg0 )
	return MatchRules.GetData( "commonOption", "perkRestricted", f114_arg0 )
end

Cac.SetPerkRestricted = function ( f115_arg0, f115_arg1 )
	MatchRules.SetData( "commonOption", "perkRestricted", f115_arg0, f115_arg1 )
end

Cac.GetAllStreaksRestricted = function ()
	return MatchRules.GetData( "commonOption", "allStreaksRestricted" )
end

Cac.SetAllStreaksRestricted = function ( f117_arg0 )
	return MatchRules.SetData( "commonOption", "allStreaksRestricted", f117_arg0 )
end

Cac.GetStreakRestricted = function ( f118_arg0 )
	return MatchRules.GetData( "commonOption", "killstreakRestricted", f118_arg0 )
end

Cac.SetStreakRestricted = function ( f119_arg0, f119_arg1 )
	MatchRules.SetData( "commonOption", "killstreakRestricted", f119_arg0, f119_arg1 )
end

Cac.GetModuleClassRestricted = function ( f120_arg0 )
	return MatchRules.GetData( "commonOption", "moduleClassRestricted", f120_arg0 )
end

Cac.SetModuleClassRestricted = function ( f121_arg0, f121_arg1 )
	return MatchRules.SetData( "commonOption", "moduleClassRestricted", f121_arg0, f121_arg1 )
end

Cac.GetModuleRestricted = function ( f122_arg0 )
	return MatchRules.GetData( "commonOption", "moduleRestricted", f122_arg0 )
end

Cac.SetModuleRestricted = function ( f123_arg0, f123_arg1 )
	MatchRules.SetData( "commonOption", "moduleRestricted", f123_arg0, f123_arg1 )
end

Cac.GetCustomClassLoc = function ()
	local f124_local0 = "customClasses"
	if (not GameX.IsRankedMatch() or Engine.GetSystemLink()) and not Engine.GetDvarBool( "force_ranking" ) then
		f124_local0 = "privateMatchCustomClasses"
	end
	return f124_local0
end

Cac.DefaultClassLocations = {
	defaultClassesTeam0 = true,
	defaultClassesTeam1 = true,
	defaultClassesTeam2 = true,
	defaultClassesTeam3 = true
}
Cac.IsMatchPresetClass = function ( f125_arg0 )
	assert( f125_arg0 ~= nil, "Class location is a required parameter." )
	return Cac.DefaultClassLocations[f125_arg0]
end

Cac.IsClassInUse = function ( f126_arg0, f126_arg1 )
	if not Cac.IsMatchPresetClass( f126_arg0 ) then
		return true
	else
		return MatchRules.GetData( "defaultClasses", Cac.Settings.DataLoc[f126_arg0].teamName, f126_arg1, "class", "inUse" )
	end
end

Cac.SetClassInUse = function ( f127_arg0, f127_arg1, f127_arg2 )
	if f127_arg2 == nil then
		f127_arg2 = true
	end
	return Cac.SetCacConfig( Cac.GetSelectedControllerIndex(), f127_arg0, f127_arg1, "inUse", f127_arg2 )
end

Cac.HasCustomClasses = function ( f128_arg0 )
	local f128_local0 = false
	for f128_local1 = 0, Cac.GetCustomClassCount( f128_arg0 ) - 1, 1 do
		if Cac.IsClassInUse( f128_arg0, f128_local1 ) then
			f128_local0 = true
			break
		end
	end
	return f128_local0
end

Cac.GetCustomClassName = function ( f129_arg0, f129_arg1 )
	local f129_local0 = Cac.GetSelectedControllerIndex()
	if f129_arg1 == nil then
		f129_arg1 = Cac.GetSelectedClassIndex( f129_arg0 )
	end
	local f129_local1 = Cac.GetCacConfig( f129_local0, f129_arg0, f129_arg1, "name" )
	if f129_local1 == "" then
		f129_local1 = Engine.Localize( "@LUA_MENU_LOADOUT_DEFAULT_NAME", f129_arg1 + 1 )
	end
	return f129_local1
end

Cac.SetCustomClassName = function ( f130_arg0, f130_arg1, f130_arg2 )
	assert( f130_arg0 )
	Cac.SetCacConfig( Cac.GetSelectedControllerIndex(), f130_arg1, f130_arg2, "name", f130_arg0 )
end

Cac.GenerateCustomClassIndex = function ( f131_arg0, f131_arg1, f131_arg2 )
	return f131_arg0
end

Cac.GenerateDefaultClassIndex = function ( f132_arg0, f132_arg1, f132_arg2 )
	if Cac.IsClassInUse( f132_arg1, f132_arg0 ) then
		local f132_local0 = 1
		if f132_arg1 == "defaultClassesTeam1" then
			f132_local0 = 0
		end
		return f132_arg0 + 200 + 6 * f132_local0
	else
		return f132_arg0 + 100
	end
end

Cac.GetDefaultClassCount = function ()
	return 5
end

Cac.GetDefaultClassName = function ( f134_arg0 )
	local f134_local0 = nil
	return Engine.Localize( "@" .. Engine.TableLookup( ClassTable.File, ClassTable.Cols.Lookup, "loadoutName", ClassTable.Cols.Slot1 + f134_arg0 ) )
end

Cac.GetDefaultClassLoadoutItem = function ( f135_arg0, f135_arg1 )
	return Engine.TableLookup( ClassTable.File, ClassTable.Cols.Lookup, f135_arg0, ClassTable.Cols.Slot1 + f135_arg1 )
end

Cac.InfectSurvivorsClass = {
	loadoutPrimary = "iw5_maul",
	loadoutSecondary = "iw5_combatknife",
	loadoutEquipment = "explosive_drone_mp",
	loadoutEquipment2 = "explosive_drone_mp",
	loadoutOffHand = "exoshield_equipment_mp",
	loadoutOffHand2 = "specialty_null",
	loadoutPerk1 = "specialty_class_scavenger",
	loadoutPerk2 = "specialty_null",
	loadoutPerk3 = "specialty_null",
	loadoutPerk4 = "specialty_null",
	loadoutPerk5 = "specialty_null",
	loadoutPerk6 = "specialty_null",
	loadoutWildcard1 = "specialty_null",
	loadoutWildcard2 = "specialty_null",
	loadoutWildcard3 = "specialty_null"
}
Cac.InfectInfectedClass = {
	loadoutPrimary = "iw5_combatknife",
	loadoutSecondary = "iw5_combatknife",
	loadoutEquipment = "exoknife_mp",
	loadoutEquipment2 = "specialty_null",
	loadoutOffHand = "s1_tactical_insertion_device_mp",
	loadoutOffHand2 = "specialty_null",
	loadoutPerk1 = "specialty_null",
	loadoutPerk2 = "specialty_null",
	loadoutPerk3 = "specialty_null",
	loadoutPerk4 = "specialty_null",
	loadoutPerk5 = "specialty_null",
	loadoutPerk6 = "specialty_null",
	loadoutWildcard1 = "specialty_null",
	loadoutWildcard2 = "specialty_null",
	loadoutWildcard3 = "specialty_null"
}
Cac.InfectInitialInfectedClass = {
	loadoutPrimary = "iw5_rw1",
	loadoutSecondary = "iw5_combatknife",
	loadoutEquipment = "exoknife_mp",
	loadoutEquipment2 = "specialty_null",
	loadoutOffHand = "s1_tactical_insertion_device_mp",
	loadoutOffHand2 = "specialty_null",
	loadoutPerk1 = "specialty_null",
	loadoutPerk2 = "specialty_null",
	loadoutPerk3 = "specialty_null",
	loadoutPerk4 = "specialty_null",
	loadoutPerk5 = "specialty_null",
	loadoutPerk6 = "specialty_null",
	loadoutWildcard1 = "specialty_null",
	loadoutWildcard2 = "specialty_null",
	loadoutWildcard3 = "specialty_null"
}
Cac.GetInfectSurvivorsClassItem = function ( f136_arg0, f136_arg1 )
	return Cac.InfectSurvivorsClass[f136_arg0] or "none"
end

Cac.GetInfectInfectedClassItem = function ( f137_arg0, f137_arg1 )
	return Cac.InfectInfectedClass[f137_arg0] or "none"
end

Cac.GetInfectInitialInfectedClassItem = function ( f138_arg0, f138_arg1 )
	return Cac.InfectInitialInfectedClass[f138_arg0] or "none"
end

Cac.GetDefaultClassConfig = function ( f139_arg0, f139_arg1, f139_arg2, f139_arg3, f139_arg4, f139_arg5 )
	local f139_local0 = GameX.GetGameMode()
	if f139_arg2 == "name" then
		if f139_arg1 >= Cac.GetDefaultClassCount() then
			if f139_local0 == "sd" or f139_local0 == "sr" then
				return Engine.Localize( "@MPUI_BOMB_CARRIER" )
			elseif f139_local0 == "ctf" then
				return Engine.Localize( "@MPUI_FLAG_CARRIER" )
			end
		elseif f139_local0 == "infect" then
			if f139_arg0 == "defaultClassesTeam2" then
				return Engine.Localize( "@MPUI_SURVIVOR" )
			elseif f139_arg1 == 1 then
				return Engine.Localize( "@MPUI_INFECT_SPECIAL_CLASS" )
			else
				return Engine.Localize( "@MPUI_MERCS" )
			end
		end
		return Cac.GetDefaultClassName( f139_arg1 )
	end
	local f139_local1 = Cac.GetDefaultClassLoadoutItem
	if f139_local0 == "infect" then
		if f139_arg0 == "defaultClassesTeam1" then
			if f139_arg1 == 1 then
				f139_local1 = Cac.GetInfectInitialInfectedClassItem
			else
				f139_local1 = Cac.GetInfectInfectedClassItem
			end
		else
			f139_local1 = Cac.GetInfectSurvivorsClassItem
		end
	end
	if f139_arg2 == "weaponSetups" then
		if f139_arg3 == 0 then
			if f139_arg4 == "weapon" then
				return f139_local1( "loadoutPrimary", f139_arg1 )
			elseif f139_arg4 == "attachment" then
				if f139_arg5 == 0 then
					return f139_local1( "loadoutPrimaryAttachment", f139_arg1 )
				elseif f139_arg5 == 1 then
					return f139_local1( "loadoutPrimaryAttachment2", f139_arg1 )
				elseif f139_arg5 == 2 then
					return f139_local1( "loadoutPrimaryAttachment3", f139_arg1 )
				end
			elseif f139_arg4 == "camo" then
				return f139_local1( "loadoutPrimaryCamo", f139_arg1 )
			elseif f139_arg4 == "reticle" then
				return f139_local1( "loadoutPrimaryReticle", f139_arg1 )
			end
		elseif f139_arg3 == 1 then
			if f139_arg4 == "weapon" then
				return f139_local1( "loadoutSecondary", f139_arg1 )
			elseif f139_arg4 == "attachment" then
				if f139_arg5 == 0 then
					return f139_local1( "loadoutSecondaryAttachment", f139_arg1 )
				elseif f139_arg5 == 1 then
					return f139_local1( "loadoutSecondaryAttachment2", f139_arg1 )
				elseif f139_arg5 == 2 then
					return f139_local1( "loadoutSecondaryAttachment3", f139_arg1 )
				end
			elseif f139_arg4 == "camo" then
				return f139_local1( "loadoutSecondaryCamo", f139_arg1 )
			elseif f139_arg4 == "reticle" then
				return f139_local1( "loadoutSecondaryReticle", f139_arg1 )
			end
		end
	elseif f139_arg2 == "equipmentSetups" then
		if f139_arg3 == 0 then
			if f139_arg4 == "equipment" then
				return f139_local1( "loadoutEquipment", f139_arg1 )
			elseif f139_arg4 == "extra" then
				return f139_local1( "loadoutEquipment2", f139_arg1 ) ~= Cac.NullWeaponName_Lethal
			end
		elseif f139_arg3 == 1 then
			if f139_arg4 == "equipment" then
				return f139_local1( "loadoutOffHand", f139_arg1 )
			elseif f139_arg4 == "extra" then
				return f139_local1( "loadoutOffHand2", f139_arg1 ) ~= Cac.NullWeaponName_Tactical
			end
		end
	elseif f139_arg2 == "perkSlots" then
		if f139_arg3 == 0 then
			return f139_local1( "loadoutPerk1", f139_arg1 )
		elseif f139_arg3 == 1 then
			return f139_local1( "loadoutPerk2", f139_arg1 )
		elseif f139_arg3 == 2 then
			return f139_local1( "loadoutPerk3", f139_arg1 )
		elseif f139_arg3 == 3 then
			return f139_local1( "loadoutPerk4", f139_arg1 )
		elseif f139_arg3 == 4 then
			return f139_local1( "loadoutPerk5", f139_arg1 )
		elseif f139_arg3 == 5 then
			return f139_local1( "loadoutPerk6", f139_arg1 )
		end
	elseif f139_arg2 == "wildcardSlots" then
		if f139_arg3 == 0 then
			return f139_local1( "loadoutWildcard1", f139_arg1 )
		elseif f139_arg3 == 1 then
			return f139_local1( "loadoutWildcard2", f139_arg1 )
		elseif f139_arg3 == 2 then
			return f139_local1( "loadoutWildcard3", f139_arg1 )
		end
	elseif f139_arg2 == "assaultStreaks" then
		if f139_arg3 == 0 then
			if f139_arg4 == "streak" then
				return f139_local1( "loadoutStreak1", f139_arg1 )
			elseif f139_arg4 == "modules" then
				if f139_arg5 == 0 then
					return f139_local1( "loadoutStreakModule1a", f139_arg1 )
				elseif f139_arg5 == 1 then
					return f139_local1( "loadoutStreakModule1b", f139_arg1 )
				elseif f139_arg5 == 2 then
					return f139_local1( "loadoutStreakModule1c", f139_arg1 )
				end
			end
		elseif f139_arg3 == 1 then
			if f139_arg4 == "streak" then
				return f139_local1( "loadoutStreak2", f139_arg1 )
			elseif f139_arg4 == "modules" then
				if f139_arg5 == 0 then
					return f139_local1( "loadoutStreakModule2a", f139_arg1 )
				elseif f139_arg5 == 1 then
					return f139_local1( "loadoutStreakModule2b", f139_arg1 )
				elseif f139_arg5 == 2 then
					return f139_local1( "loadoutStreakModule2c", f139_arg1 )
				end
			end
		elseif f139_arg3 == 2 then
			if f139_arg4 == "streak" then
				return f139_local1( "loadoutStreak3", f139_arg1 )
			elseif f139_arg4 == "modules" then
				if f139_arg5 == 0 then
					return f139_local1( "loadoutStreakModule3a", f139_arg1 )
				elseif f139_arg5 == 1 then
					return f139_local1( "loadoutStreakModule3b", f139_arg1 )
				elseif f139_arg5 == 2 then
					return f139_local1( "loadoutStreakModule3c", f139_arg1 )
				end
			end
		elseif f139_arg3 == 3 then
			if f139_arg4 == "streak" then
				return f139_local1( "loadoutStreak4", f139_arg1 )
			elseif f139_arg4 == "modules" then
				if f139_arg5 == 0 then
					return f139_local1( "loadoutStreakModule4a", f139_arg1 )
				elseif f139_arg5 == 1 then
					return f139_local1( "loadoutStreakModule4b", f139_arg1 )
				elseif f139_arg5 == 2 then
					return f139_local1( "loadoutStreakModule4c", f139_arg1 )
				end
			end
		end
	end
	return nil
end

Cac.GetPracticeRoundRandomClassChoiceCount = function ()
	return 5
end

Cac.GetPracticeRoundWeaponName = function ( f141_arg0, f141_arg1, f141_arg2 )
	local f141_local0 = Engine.GetPlayerDataEx( f141_arg0, CoD.GetStatsGroupForGameMode(), "practiceRoundClassMap", f141_arg1 )
	local f141_local1 = "loadoutPrimary"
	if f141_arg2 == "Secondary" then
		f141_local1 = "loadoutSecondary"
	end
	return Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, f141_local1, PracticeRoundClassTable.Cols.Slot1 + f141_local0 )
end

Cac.GetPracticeRoundRandomClassName = function ( f142_arg0, f142_arg1 )
	local f142_local0 = Engine.GetPlayerDataEx( f142_arg0, CoD.GetStatsGroupForGameMode(), "practiceRoundClassMap", f142_arg1 )
	local f142_local1 = nil
	return Engine.Localize( "@" .. Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutName", PracticeRoundClassTable.Cols.Slot1 + f142_local0 ) )
end

Cac.GetPracticeRoundRandomClassLoadout = function ( f143_arg0, f143_arg1 )
	local f143_local0 = Engine.GetPlayerDataEx( f143_arg0, CoD.GetStatsGroupForGameMode(), "practiceRoundClassMap", f143_arg1 )
	return {
		primary = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPrimary", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		primaryAttachment1 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPrimaryAttachment", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		primaryAttachment2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPrimaryAttachment2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		primaryAttachment3 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPrimaryAttachment3", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		primaryCamo = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPrimaryCamo", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		secondary = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutSecondary", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		secondaryAttachment1 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutSecondaryAttachment", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		secondaryAttachment2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutSecondaryAttachment2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		secondaryCamo = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutSecondaryCamo", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		lethal = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutEquipment", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		lethal2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutEquipment2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		tactical = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutOffHand", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		tactical2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutOffHand2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		perk1 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPerk1", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		perk2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPerk2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		perk3 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPerk3", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		perk4 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPerk4", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		perk5 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPerk5", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		perk6 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutPerk6", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		wildcard1 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutWildcard1", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		wildcard2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutWildcard2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		wildcard3 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutWildcard3", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreak1 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreak1", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule1a = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule1a", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule1b = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule1b", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule1c = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule1c", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreak2 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreak2", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule2a = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule2a", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule2b = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule2b", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule2c = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule2c", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreak3 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreak3", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule3a = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule3a", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule3b = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule3b", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule3c = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule3c", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreak4 = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreak4", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule4a = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule4a", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule4b = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule4b", PracticeRoundClassTable.Cols.Slot1 + f143_local0 ),
		killstreakModule4c = Engine.TableLookup( PracticeRoundClassTable.File, PracticeRoundClassTable.Cols.Lookup, "loadoutStreakModule4c", PracticeRoundClassTable.Cols.Slot1 + f143_local0 )
	}
end

Cac.StripMPSuffix = function ( f144_arg0 )
	local f144_local0 = f144_arg0
	local f144_local1 = string.len( f144_arg0 )
	if string.sub( f144_arg0, f144_local1 - 2 ) == "_mp" then
		f144_local0 = string.sub( f144_arg0, 0, f144_local1 - 3 )
	end
	return f144_local0
end

Cac.GetGameModeList = function ( f145_arg0 )
	assert( Cac.GameModes.Data[f145_arg0].List )
	return Cac.GameModes.Data[f145_arg0].List
end

Cac.GetWeaponIterator = function ( f146_arg0, f146_arg1, f146_arg2, f146_arg3 )
	local f146_local0 = {}
	local f146_local1 = false
	f146_local0.weaponNameArray = {}
	if f146_arg0 and #f146_arg0 > 0 then
		for f146_local18, f146_local19 in pairs( f146_arg0 ) do
			for f146_local13, f146_local14 in ipairs( f146_local19 ) do
				for f146_local8, f146_local9 in pairs( f146_local14 ) do
					local f146_local11 = f146_local9[1]
					local f146_local12 = f146_local9[2]
					if not f146_arg3 or f146_arg3 == f146_local11 then
						f146_local0.weaponNameArray[#f146_local0.weaponNameArray + 1] = f146_local11
						if f146_local12 and f146_local12 > 0 and not f146_arg1 then
							for f146_local5 = 0, f146_local12 - 1, 1 do
								f146_local0.weaponNameArray[#f146_local0.weaponNameArray + 1] = f146_local11 .. "loot" .. f146_local5
							end
						end
						if f146_arg2 and #f146_local9 > 2 then
							for f146_local5 = 3, #f146_local9, 1 do
								f146_local0.weaponNameArray[#f146_local0.weaponNameArray + 1] = f146_local9[f146_local5]
							end
						end
						if f146_arg3 then
							f146_local1 = true
						end
					end
				end
				if f146_local1 then
					
				end
			end
			if f146_local1 then
				
			end
		end
	end
	f146_local0.index = 0
	f146_local0.weaponName = nil
	if #f146_local0.weaponNameArray > 0 then
		f146_local0.index = 1
		f146_local0.weaponName = f146_local0.weaponNameArray[f146_local0.index]
	end
	f146_local0.GetWeaponName = function ( f147_arg0 )
		return f147_arg0.weaponName
	end
	
	f146_local0.Advance = function ( f148_arg0 )
		if f148_arg0.index > 0 then
			f148_arg0.index = f148_arg0.index + 1
			if #f148_arg0.weaponNameArray < f148_arg0.index then
				f148_arg0.done = true
				f148_arg0.weaponName = nil
			else
				f148_arg0.weaponName = f148_arg0.weaponNameArray[f148_arg0.index]
			end
		end
	end
	
	return f146_local0
end

Cac.IsWeaponLootRestricted = function ( f149_arg0 )
	local f149_local0 = nil
	local f149_local1 = false
	if f149_arg0 and false then
		f149_local1 = f149_arg0 ~= Cac.GetWeaponNameFromLootName( f149_arg0 )
	end
	return f149_local1
end

Cac.GetWeaponNameFromLootName = function ( f150_arg0 )
	return Engine.GetLootWeaponBaseName( f150_arg0 )
end

Cac.GetWeaponTypeFromWeapon = function ( f151_arg0, f151_arg1 )
	local f151_local0 = Cac.GetWeaponNameFromLootName( f151_arg1 )
	for f151_local7, f151_local8 in ipairs( Cac.Weapons[f151_arg0] ) do
		for f151_local4, f151_local5 in pairs( f151_local8 ) do
			if f151_local0 == f151_local5[1] then
				return Cac.Weapons[f151_arg0].Keys[f151_local7]
			end
		end
	end
	f151_local1, f151_local2, f151_local3 = ipairs( Cac.Weapons[f151_arg0] )
	f151_local7, f151_local8 = f151_local1( f151_local2, f151_local3 )
	if f151_local7 ~= nil then
		f151_local3 = f151_local7
		return Cac.Weapons[f151_arg0].Keys[f151_local7]
	else
		
	end
end

Cac.GetWeaponTypeDisplayName = function ( f152_arg0, f152_arg1, f152_arg2 )
	if f152_arg2 == "iw5_combatknife" then
		return ""
	elseif Cac.Weapons[f152_arg0] and Cac.Weapons[f152_arg0].DisplayNamesSingle and Cac.Weapons[f152_arg0].DisplayNamesSingle[f152_arg1] then
		return Engine.Localize( Cac.Weapons[f152_arg0].DisplayNamesSingle[f152_arg1] )
	else
		return ""
	end
end

Cac.GetWeaponCategoryFromWeapon = function ( f153_arg0, f153_arg1 )
	for f153_local11, f153_local12 in pairs( Cac.Weapons ) do
		for f153_local6, f153_local7 in ipairs( f153_local12 ) do
			for f153_local3, f153_local4 in pairs( f153_local7 ) do
				if f153_arg0 == f153_local4[1] then
					return f153_local11
				end
			end
		end
	end
	if f153_arg1 then
		return nil
	else
		return "Primary"
	end
end

Cac.NotPreorderWeapon = function ( f154_arg0 )
	for f154_local3, f154_local4 in pairs( Cac.PreorderWeaponSuffices ) do
		if string.find( f154_arg0[1], f154_local4 ) ~= nil then
			return false
		end
	end
	return true
end

Cac.GetAllDefinedAndValidWeapons = function ( f155_arg0, f155_arg1, f155_arg2, f155_arg3, f155_arg4, f155_arg5 )
	if f155_arg0 == "Primary_Attachment" or f155_arg0 == "Secondary_Attachment" then
		local f155_local0 = nil
		if f155_arg0 == "Primary_Attachment" then
			f155_local0 = Cac.GetEquippedWeapon( "Primary", 0, f155_arg2, f155_arg3 )
		else
			f155_local0 = Cac.GetEquippedWeapon( "Secondary", 0, f155_arg2, f155_arg3 )
		end
		local f155_local1 = {}
		for f155_local2 = 1, StatsTable.AttachmentCount, 1 do
			local f155_local5 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f155_local0, StatsTable.Cols.FirstWeaponAttachment + f155_local2 - 1 )
			if f155_local5 ~= nil and f155_local5 ~= "" then
				f155_local1[#f155_local1 + 1] = {
					f155_local5,
					0
				}
			end
		end
		return f155_local1
	else
		assert( Cac.Weapons[f155_arg0][f155_arg1] )
		local f155_local0 = function ( f156_arg0 )
			if Engine.Inventory_GetItemTypeByReference( f156_arg0[1] ) == Cac.InventoryItemType.Entitlement then
				local f156_local0, f156_local1, f156_local2 = Cac.GetItemLockState( f155_arg5, nil, f156_arg0[1] )
				if not Engine.Inventory_IsItemUsableForPlayer( f155_arg5, f156_arg0[1] ) and f156_local1 ~= Cac.ItemLockStatus.DlcRequired then
					return false
				end
			end
			return true
		end
		
		local f155_local1 = function ( f157_arg0 )
			local f157_local0, f157_local1, f157_local2 = Cac.GetItemLockState( f155_arg5, nil, f157_arg0[1], true )
			if f157_local0 == "Hidden" then
				return false
			else
				return true
			end
		end
		
		local f155_local2 = nil
		local f155_local3 = Cac.Weapons[f155_arg0][f155_arg1]
		local f155_local4 = {}
		for f155_local6 = 1, #f155_local3, 1 do
			f155_local2 = true
			if f155_arg4 and not f155_arg4( f155_local3[f155_local6] ) then
				f155_local2 = false
			end
			if f155_local2 and not f155_local1( f155_local3[f155_local6] ) then
				f155_local2 = false
			end
			if f155_local2 and not f155_local0( f155_local3[f155_local6] ) then
				f155_local2 = false
			end
			if f155_local2 then
				table.insert( f155_local4, f155_local3[f155_local6] )
			end
		end
		return f155_local4
	end
end

Cac.WeaponHasAttachmentsAvailable = function ( f158_arg0 )
	for f158_local0 = 1, StatsTable.AttachmentCount, 1 do
		local f158_local3 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f158_arg0, StatsTable.Cols.FirstWeaponAttachment + f158_local0 - 1 )
		if f158_local3 ~= nil and f158_local3 ~= "" then
			return true
		end
	end
	return false
end

Cac.WeaponHasOpticsAttachmentsAvailable = function ( f159_arg0 )
	for f159_local0 = 1, StatsTable.AttachmentCount, 1 do
		local f159_local3 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f159_arg0, StatsTable.Cols.FirstWeaponAttachment + f159_local0 - 1 )
		if f159_local3 ~= nil and f159_local3 ~= "" then
			local f159_local4 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f159_local3, AttachmentTable.Cols.Group )
			if f159_local4 ~= nil and f159_local4 == "rail" then
				return true
			end
		end
	end
	return false
end

local f0_local10 = {
	firerate = true,
	xmags = true,
	dualmag = true,
	heatsink = true,
	tactical = true,
	akimbo = true,
	stock = true,
	longrange = true,
	silencersniper = true,
	silencerpistol = true,
	silencer01 = true,
	quickdraw = true
}
Cac.WeaponHasModAttachmentsAvailable = function ( f160_arg0 )
	for f160_local0 = 1, StatsTable.AttachmentCount, 1 do
		if f0_local10[Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f160_arg0, StatsTable.Cols.FirstWeaponAttachment + f160_local0 - 1 )] then
			return true
		end
	end
	return false
end

local f0_local8 = {
	Primary = function ( f161_arg0, f161_arg1 )
		return 1
	end,
	Primary_Attachment = function ( f162_arg0, f162_arg1 )
		if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_primaryattachment", f162_arg0, f162_arg1 ) then
			return 3
		else
			return 2
		end
	end,
	Primary_Camo = function ( f163_arg0, f163_arg1 )
		return 1
	end,
	Primary_Reticle = function ( f164_arg0, f164_arg1 )
		return 1
	end,
	Secondary = function ( f165_arg0, f165_arg1 )
		return 1
	end,
	Secondary_Attachment = function ( f166_arg0, f166_arg1 )
		if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_secondaryattachment", f166_arg0, f166_arg1 ) then
			return 2
		else
			return 1
		end
	end,
	Secondary_Camo = function ( f167_arg0, f167_arg1 )
		return 1
	end,
	Secondary_Reticle = function ( f168_arg0, f168_arg1 )
		return 1
	end,
	Lethal = function ( f169_arg0, f169_arg1 )
		return 2
	end,
	Tactical = function ( f170_arg0, f170_arg1 )
		return 1
	end,
	Perk_Slot1 = function ( f171_arg0, f171_arg1 )
		if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_perkslot1", f171_arg0, f171_arg1 ) then
			return 2
		else
			return 1
		end
	end,
	Perk_Slot2 = function ( f172_arg0, f172_arg1 )
		if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_perkslot2", f172_arg0, f172_arg1 ) then
			return 2
		else
			return 1
		end
	end,
	Perk_Slot3 = function ( f173_arg0, f173_arg1 )
		if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_perkslot3", f173_arg0, f173_arg1 ) then
			return 2
		else
			return 1
		end
	end,
	Streak = function ( f174_arg0, f174_arg1 )
		if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_extrastreak", f174_arg0, f174_arg1 ) then
			return 4
		else
			return 3
		end
	end,
	StreakModules = function ( f175_arg0, f175_arg1 )
		return 3
	end,
	Wildcard = function ( f176_arg0, f176_arg1 )
		return 3
	end
}
Cac.GetWeaponSlotCount = function ( f177_arg0, f177_arg1, f177_arg2 )
	return f0_local8[f177_arg0]( f177_arg1, f177_arg2 )
end

Cac.GetEquippedWeaponCount = function ( f178_arg0, f178_arg1 )
	local f178_local0 = 0
	for f178_local6, f178_local7 in pairs( Cac.LimitedWeaponCategories ) do
		local f178_local8 = Cac.GetWeaponSlotCount( f178_local7, f178_arg0, f178_arg1 )
		for f178_local5 = 0, f178_local8 - 1, 1 do
			local f178_local4 = Cac.GetEquippedWeapon( f178_local7, f178_local5, f178_arg0, f178_arg1 )
			if f178_local4 ~= nil and f178_local4 ~= Cac.NullWeaponNames[f178_local7] and not Cac.IsWeaponRequired( f178_local7, f178_local4, f178_arg0, f178_arg1 ) then
				f178_local0 = f178_local0 + 1
			end
		end
	end
	return f178_local0
end

Cac.GetMaxEquippedWeaponCount = function ( f179_arg0 )
	if Cac.IsMatchPresetClass( f179_arg0 ) then
		return 20
	elseif MatchRules.IsUsingMatchRulesData() then
		return MatchRules.GetData( "commonOption", "classPickCount" )
	else
		return 13
	end
end

Cac.GetAllEquippedWeapons = function ( f180_arg0, f180_arg1, f180_arg2 )
	local f180_local0 = {}
	local f180_local1 = Cac.GetWeaponSlotCount( f180_arg0, f180_arg1, f180_arg2 )
	if f180_arg0 == "StreakModules" then
		local f180_local2 = Cac.GetWeaponSlotCount( "Streak", f180_arg1, f180_arg2 )
		for f180_local3 = 0, f180_local2 - 1, 1 do
			for f180_local6 = 0, f180_local1 - 1, 1 do
				f180_local0[#f180_local0 + 1] = Cac.GetEquippedWeapon( f180_arg0, f180_local3, f180_arg1, f180_arg2, false, f180_local6 )
			end
		end
	else
		for f180_local2 = 0, f180_local1 - 1, 1 do
			f180_local0[#f180_local0 + 1] = Cac.GetEquippedWeapon( f180_arg0, f180_local2, f180_arg1, f180_arg2 )
		end
	end
	return f180_local0
end

local f0_local9 = {
	Primary = function ( f181_arg0, f181_arg1, f181_arg2, f181_arg3, f181_arg4 )
		return Cac.GetCacConfig( f181_arg0, f181_arg1, f181_arg2, "weaponSetups", 0, "weapon" )
	end,
	Primary_Attachment = function ( f182_arg0, f182_arg1, f182_arg2, f182_arg3, f182_arg4 )
		return Cac.GetCacConfig( f182_arg0, f182_arg1, f182_arg2, "weaponSetups", 0, "attachment", f182_arg3 )
	end,
	Primary_Camo = function ( f183_arg0, f183_arg1, f183_arg2, f183_arg3, f183_arg4 )
		assert( f183_arg3 == 0 )
		return Cac.GetCacConfig( f183_arg0, f183_arg1, f183_arg2, "weaponSetups", 0, "camo" )
	end,
	Primary_Reticle = function ( f184_arg0, f184_arg1, f184_arg2, f184_arg3, f184_arg4 )
		assert( f184_arg3 == 0 )
		return Cac.GetCacConfig( f184_arg0, f184_arg1, f184_arg2, "weaponSetups", 0, "reticle" )
	end,
	Secondary = function ( f185_arg0, f185_arg1, f185_arg2, f185_arg3, f185_arg4 )
		return Cac.GetCacConfig( f185_arg0, f185_arg1, f185_arg2, "weaponSetups", 1, "weapon" )
	end,
	Secondary_Attachment = function ( f186_arg0, f186_arg1, f186_arg2, f186_arg3, f186_arg4 )
		return Cac.GetCacConfig( f186_arg0, f186_arg1, f186_arg2, "weaponSetups", 1, "attachment", f186_arg3 )
	end,
	Secondary_Camo = function ( f187_arg0, f187_arg1, f187_arg2, f187_arg3, f187_arg4 )
		assert( f187_arg3 == 0 )
		return Cac.GetCacConfig( f187_arg0, f187_arg1, f187_arg2, "weaponSetups", 1, "camo" )
	end,
	Secondary_Reticle = function ( f188_arg0, f188_arg1, f188_arg2, f188_arg3, f188_arg4 )
		assert( f188_arg3 == 0 )
		return Cac.GetCacConfig( f188_arg0, f188_arg1, f188_arg2, "weaponSetups", 1, "reticle" )
	end,
	Lethal = function ( f189_arg0, f189_arg1, f189_arg2, f189_arg3 )
		if f189_arg3 == 1 then
			if Cac.GetCacConfig( f189_arg0, f189_arg1, f189_arg2, "equipmentSetups", 0, "extra" ) then
				return Cac.GetCacConfig( f189_arg0, f189_arg1, f189_arg2, "equipmentSetups", 0, "equipment" )
			else
				return "specialty_null"
			end
		else
			return Cac.GetCacConfig( f189_arg0, f189_arg1, f189_arg2, "equipmentSetups", 0, "equipment" )
		end
	end,
	Tactical = function ( f190_arg0, f190_arg1, f190_arg2, f190_arg3 )
		if f190_arg3 == 1 then
			if Cac.GetCacConfig( f190_arg0, f190_arg1, f190_arg2, "equipmentSetups", 1, "extra" ) then
				return Cac.GetCacConfig( f190_arg0, f190_arg1, f190_arg2, "equipmentSetups", 1, "equipment" )
			else
				return "specialty_null"
			end
		else
			return Cac.GetCacConfig( f190_arg0, f190_arg1, f190_arg2, "equipmentSetups", 1, "equipment" )
		end
	end,
	Perk_Slot1 = function ( f191_arg0, f191_arg1, f191_arg2, f191_arg3, f191_arg4 )
		return Cac.GetCacConfig( f191_arg0, f191_arg1, f191_arg2, "perkSlots", f191_arg3 )
	end,
	Perk_Slot2 = function ( f192_arg0, f192_arg1, f192_arg2, f192_arg3, f192_arg4 )
		return Cac.GetCacConfig( f192_arg0, f192_arg1, f192_arg2, "perkSlots", f192_arg3 + 2 )
	end,
	Perk_Slot3 = function ( f193_arg0, f193_arg1, f193_arg2, f193_arg3, f193_arg4 )
		return Cac.GetCacConfig( f193_arg0, f193_arg1, f193_arg2, "perkSlots", f193_arg3 + 4 )
	end,
	Streak = function ( f194_arg0, f194_arg1, f194_arg2, f194_arg3, f194_arg4 )
		return Cac.GetCacConfig( f194_arg0, f194_arg1, f194_arg2, "assaultStreaks", f194_arg3, "streak" )
	end,
	StreakModules = function ( f195_arg0, f195_arg1, f195_arg2, f195_arg3, f195_arg4 )
		return Cac.GetCacConfig( f195_arg0, f195_arg1, f195_arg2, "assaultStreaks", f195_arg3, "modules", f195_arg4 or 0 )
	end,
	Wildcard = function ( f196_arg0, f196_arg1, f196_arg2, f196_arg3, f196_arg4 )
		return Cac.GetCacConfig( f196_arg0, f196_arg1, f196_arg2, "wildcardSlots", f196_arg3 )
	end
}
Cac.GetEquippedWeapon = function ( f197_arg0, f197_arg1, f197_arg2, f197_arg3, f197_arg4, f197_arg5 )
	assert( f197_arg1 ~= nil )
	if f197_arg0 == Cac.EditRemove_SelectedCategory and (f197_arg4 == nil or f197_arg4 == true) and f197_arg1 == Cac.EditRemove_SelectedIndex then
		return Cac.EditRemove_SelectedWeapon
	else
		return f0_local9[f197_arg0]( Cac.GetSelectedControllerIndex(), f197_arg2, f197_arg3, f197_arg1, f197_arg5 )
	end
end

Cac.HasEquippedWeapon = function ( f198_arg0, f198_arg1, f198_arg2, f198_arg3 )
	if f198_arg1 then
		local f198_local0 = Cac.GetWeaponSlotCount( f198_arg0, f198_arg2, f198_arg3 )
		for f198_local1 = 0, f198_local0 - 1, 1 do
			if Cac.GetEquippedWeapon( f198_arg0, f198_local1, f198_arg2, f198_arg3 ) == f198_arg1 then
				return true
			end
		end
	end
	return false
end

local f0_local3, f0_local4, f0_local5 = nil
local f0_local6 = function ( f199_arg0, f199_arg1, f199_arg2, f199_arg3, f199_arg4 )
	local f199_local0 = Cac.GetWeaponSlotCount( f199_arg0, f199_arg3, f199_arg4 )
	for f199_local1 = 0, f199_local0 - 1, 1 do
		local f199_local4 = Cac.GetEquippedWeapon( f199_arg0, f199_local1, f199_arg3, f199_arg4, false )
		if f199_local4 == f199_arg2 or not Cac.AreAttachmentsCompatible( f199_arg2, f199_local4 ) then
			return false
		end
	end
	if Cac.GetEquippedWeapon( f199_arg0, f199_arg1, f199_arg3, f199_arg4, false ) == Cac.NullWeaponNames[f199_arg0] and not Cac.IsWeaponRequired( f199_arg0, f199_arg2, f199_arg3, f199_arg4 ) then
		return true
	end
	return false
end

local f0_local7 = function ( f200_arg0, f200_arg1, f200_arg2, f200_arg3 )
	if Cac.GetEquippedWeapon( "Lethal", f200_arg0, f200_arg2, f200_arg3 ) == Cac.NullWeaponName_Lethal and f200_arg1 ~= Cac.NullWeaponName_Lethal then
		return true
	else
		return false
	end
end

local f0_local15 = function ( f201_arg0, f201_arg1, f201_arg2, f201_arg3 )
	if Cac.GetEquippedWeapon( "Tactical", f201_arg0, f201_arg2, f201_arg3 ) == Cac.NullWeaponName_Tactical and f201_arg1 ~= Cac.NullWeaponName_Tactical then
		return true
	else
		return false
	end
end

local f0_local16 = function ( f202_arg0, f202_arg1, f202_arg2, f202_arg3 )
	local f202_local0 = Cac.GetPerkSlot( f202_arg1 )
	if f202_local0 == "none" then
		return false
	elseif Cac.GetEquippedWeapon( f202_local0, f202_arg0, f202_arg2, f202_arg3 ) == Cac.NullWeaponNames[f202_local0] then
		return true
	else
		return false
	end
end

local f0_local17 = function ( f203_arg0, f203_arg1, f203_arg2, f203_arg3 )
	local f203_local0 = Cac.GetWeaponSlotCount( "Streak", f203_arg2, f203_arg3 )
	for f203_local1 = 0, f203_local0 - 1, 1 do
		if Cac.GetEquippedWeapon( "Streak", f203_local1, f203_arg2, f203_arg3, false ) == f203_arg1 then
			return false
		end
	end
	if Cac.NullWeaponName_Streak ~= Cac.GetEquippedWeapon( "Streak", f203_arg0, f203_arg2, f203_arg3, false ) then
		return false
	end
	return true
end

local f0_local18 = function ( f204_arg0, f204_arg1, f204_arg2 )
	return false
end

local f0_local19 = function ( f205_arg0, f205_arg1, f205_arg2, f205_arg3 )
	local f205_local0 = Cac.GetWeaponSlotCount( "Wildcard", f205_arg2, f205_arg3 )
	for f205_local1 = 0, f205_local0 - 1, 1 do
		local f205_local4 = Cac.GetEquippedWeapon( "Wildcard", f205_local1, f205_arg2, f205_arg3, false )
		if f205_local4 == f205_arg0 or not Cac.AreAttachmentsCompatible( f205_arg0, f205_local4 ) then
			return false
		end
	end
	if Cac.GetEquippedWeapon( "Wildcard", f205_arg1, f205_arg2, f205_arg3, false ) == Cac.NullWeaponName_Wildcard then
		return true
	end
	return false
end

local f0_local20 = {
	Primary = function ( f206_arg0, f206_arg1, f206_arg2, f206_arg3, f206_arg4 )
		return Cac.GetEquippedWeapon( f206_arg0, 0, f206_arg3, f206_arg4, false ) == Cac.NullWeaponNames[f206_arg0]
	end,
	Primary_Attachment = function ( f207_arg0, f207_arg1, f207_arg2, f207_arg3, f207_arg4 )
		return f0_local6( f207_arg0, f207_arg1, f207_arg2, f207_arg3, f207_arg4 )
	end,
	Primary_Camo = function ( f208_arg0, f208_arg1, f208_arg2, f208_arg3, f208_arg4 )
		return false
	end,
	Primary_Reticle = function ( f209_arg0, f209_arg1, f209_arg2, f209_arg3, f209_arg4 )
		return false
	end,
	Secondary = function ( f210_arg0, f210_arg1, f210_arg2, f210_arg3, f210_arg4 )
		return Cac.GetEquippedWeapon( f210_arg0, 0, f210_arg3, f210_arg4, false ) == Cac.NullWeaponNames[f210_arg0]
	end,
	Secondary_Attachment = function ( f211_arg0, f211_arg1, f211_arg2, f211_arg3, f211_arg4 )
		return f0_local6( f211_arg0, f211_arg1, f211_arg2, f211_arg3, f211_arg4 )
	end,
	Secondary_Camo = function ( f212_arg0, f212_arg1, f212_arg2, f212_arg3, f212_arg4 )
		return false
	end,
	Secondary_Reticle = function ( f213_arg0, f213_arg1, f213_arg2, f213_arg3, f213_arg4 )
		return false
	end,
	Lethal = function ( f214_arg0, f214_arg1, f214_arg2, f214_arg3, f214_arg4 )
		return f0_local7( f214_arg1, f214_arg2, f214_arg3, f214_arg4 )
	end,
	Tactical = function ( f215_arg0, f215_arg1, f215_arg2, f215_arg3, f215_arg4 )
		return f0_local15( f215_arg1, f215_arg2, f215_arg3, f215_arg4 )
	end,
	Perk_Slot1 = function ( f216_arg0, f216_arg1, f216_arg2, f216_arg3, f216_arg4 )
		return f0_local16( f216_arg1, f216_arg2, f216_arg3, f216_arg4 )
	end,
	Perk_Slot2 = function ( f217_arg0, f217_arg1, f217_arg2, f217_arg3, f217_arg4 )
		return f0_local16( f217_arg1, f217_arg2, f217_arg3, f217_arg4 )
	end,
	Perk_Slot3 = function ( f218_arg0, f218_arg1, f218_arg2, f218_arg3, f218_arg4 )
		return f0_local16( f218_arg1, f218_arg2, f218_arg3, f218_arg4 )
	end,
	Streak = function ( f219_arg0, f219_arg1, f219_arg2, f219_arg3, f219_arg4 )
		return f0_local17( f219_arg1, f219_arg2, f219_arg3, f219_arg4 )
	end,
	StreakModules = function ( f220_arg0, f220_arg1, f220_arg2, f220_arg3, f220_arg4 )
		return f0_local18( f220_arg2, f220_arg3, f220_arg4 )
	end,
	Wildcard = function ( f221_arg0, f221_arg1, f221_arg2, f221_arg3, f221_arg4 )
		return f0_local19( f221_arg2, f221_arg1, f221_arg3, f221_arg4 )
	end
}
local f0_local21 = function ( f222_arg0, f222_arg1, f222_arg2, f222_arg3, f222_arg4 )
	return f0_local20[f222_arg0]( f222_arg0, f222_arg1, f222_arg2, f222_arg3, f222_arg4 )
end

local f0_local22 = {
	Primary = function ( f223_arg0, f223_arg1, f223_arg2, f223_arg3, f223_arg4, f223_arg5 )
		Cac.SetCacConfig( f223_arg0, f223_arg3, f223_arg4, "weaponSetups", 0, "weapon", f223_arg2 )
	end,
	Primary_Attachment = function ( f224_arg0, f224_arg1, f224_arg2, f224_arg3, f224_arg4, f224_arg5 )
		Cac.SetCacConfig( f224_arg0, f224_arg3, f224_arg4, "weaponSetups", 0, "attachment", f224_arg1, f224_arg2 )
	end,
	Primary_Camo = function ( f225_arg0, f225_arg1, f225_arg2, f225_arg3, f225_arg4, f225_arg5 )
		Cac.SetCacConfig( f225_arg0, f225_arg3, f225_arg4, "weaponSetups", 0, "camo", f225_arg2 )
	end,
	Primary_Reticle = function ( f226_arg0, f226_arg1, f226_arg2, f226_arg3, f226_arg4, f226_arg5 )
		Cac.SetCacConfig( f226_arg0, f226_arg3, f226_arg4, "weaponSetups", 0, "reticle", f226_arg2 )
	end,
	Secondary = function ( f227_arg0, f227_arg1, f227_arg2, f227_arg3, f227_arg4, f227_arg5 )
		Cac.SetCacConfig( f227_arg0, f227_arg3, f227_arg4, "weaponSetups", 1, "weapon", f227_arg2 )
	end,
	Secondary_Attachment = function ( f228_arg0, f228_arg1, f228_arg2, f228_arg3, f228_arg4, f228_arg5 )
		Cac.SetCacConfig( f228_arg0, f228_arg3, f228_arg4, "weaponSetups", 1, "attachment", f228_arg1, f228_arg2 )
	end,
	Secondary_Camo = function ( f229_arg0, f229_arg1, f229_arg2, f229_arg3, f229_arg4, f229_arg5 )
		Cac.SetCacConfig( f229_arg0, f229_arg3, f229_arg4, "weaponSetups", 1, "camo", f229_arg2 )
	end,
	Secondary_Reticle = function ( f230_arg0, f230_arg1, f230_arg2, f230_arg3, f230_arg4, f230_arg5 )
		Cac.SetCacConfig( f230_arg0, f230_arg3, f230_arg4, "weaponSetups", 1, "reticle", f230_arg2 )
	end,
	Lethal = function ( f231_arg0, f231_arg1, f231_arg2, f231_arg3, f231_arg4, f231_arg5 )
		if f231_arg1 == 1 then
			if f231_arg2 == Cac.NullWeaponName_Lethal then
				Cac.SetCacConfig( f231_arg0, f231_arg3, f231_arg4, "equipmentSetups", 0, "extra", false )
			else
				Cac.SetCacConfig( f231_arg0, f231_arg3, f231_arg4, "equipmentSetups", 0, "extra", true )
			end
		else
			Cac.SetCacConfig( f231_arg0, f231_arg3, f231_arg4, "equipmentSetups", 0, "equipment", f231_arg2 )
		end
	end,
	Tactical = function ( f232_arg0, f232_arg1, f232_arg2, f232_arg3, f232_arg4, f232_arg5 )
		if f232_arg1 == 1 then
			if f232_arg2 == Cac.NullWeaponName_Tactical then
				Cac.SetCacConfig( f232_arg0, f232_arg3, f232_arg4, "equipmentSetups", 1, "extra", false )
			else
				Cac.SetCacConfig( f232_arg0, f232_arg3, f232_arg4, "equipmentSetups", 1, "extra", true )
			end
		else
			Cac.SetCacConfig( f232_arg0, f232_arg3, f232_arg4, "equipmentSetups", 1, "equipment", f232_arg2 )
		end
	end,
	Perk_Slot1 = function ( f233_arg0, f233_arg1, f233_arg2, f233_arg3, f233_arg4, f233_arg5 )
		Cac.SetCacConfig( f233_arg0, f233_arg3, f233_arg4, "perkSlots", f233_arg1, f233_arg2 )
	end,
	Perk_Slot2 = function ( f234_arg0, f234_arg1, f234_arg2, f234_arg3, f234_arg4, f234_arg5 )
		Cac.SetCacConfig( f234_arg0, f234_arg3, f234_arg4, "perkSlots", f234_arg1 + 2, f234_arg2 )
	end,
	Perk_Slot3 = function ( f235_arg0, f235_arg1, f235_arg2, f235_arg3, f235_arg4, f235_arg5 )
		Cac.SetCacConfig( f235_arg0, f235_arg3, f235_arg4, "perkSlots", f235_arg1 + 4, f235_arg2 )
	end,
	Streak = function ( f236_arg0, f236_arg1, f236_arg2, f236_arg3, f236_arg4, f236_arg5 )
		Cac.SetCacConfig( f236_arg0, f236_arg3, f236_arg4, "assaultStreaks", f236_arg1, "streak", f236_arg2 )
	end,
	StreakModules = function ( f237_arg0, f237_arg1, f237_arg2, f237_arg3, f237_arg4, f237_arg5 )
		Cac.SetCacConfig( f237_arg0, f237_arg3, f237_arg4, "assaultStreaks", f237_arg1, "modules", f237_arg5, f237_arg2 )
	end,
	Wildcard = function ( f238_arg0, f238_arg1, f238_arg2, f238_arg3, f238_arg4, f238_arg5 )
		Cac.SetCacConfig( f238_arg0, f238_arg3, f238_arg4, "wildcardSlots", f238_arg1, f238_arg2 )
	end
}
local f0_local23 = function ( f239_arg0, f239_arg1, f239_arg2, f239_arg3, f239_arg4, f239_arg5 )
	f0_local22[f239_arg0]( Cac.GetSelectedControllerIndex(), f239_arg1, f239_arg2, f239_arg3, f239_arg4, f239_arg5 )
end

local f0_local24 = function ( f240_arg0, f240_arg1, f240_arg2 )
	local f240_local0 = Cac.NullWeaponNames[f240_arg0]
	for f240_local1 = 0, Cac.GetWeaponSlotCount( f240_arg0, f240_arg1, f240_arg2 ) - 1, 1 do
		f0_local23( f240_arg0, f240_local1, f240_local0, f240_arg1, f240_arg2 )
	end
end

local f0_local25 = function ( f241_arg0, f241_arg1, f241_arg2, f241_arg3 )
	if Cac.GetEquippedWeapon( f241_arg0, 0, f241_arg2, f241_arg3 ) ~= f241_arg1 then
		f0_local23( f241_arg0, 0, f241_arg1, f241_arg2, f241_arg3 )
		local f241_local0 = f241_arg0 .. "_Attachment"
		local f241_local1 = Cac.NullWeaponNames[f241_local0]
		for f241_local2 = 0, Cac.GetWeaponSlotCount( f241_local0, f241_arg2, f241_arg3 ) - 1, 1 do
			f0_local23( f241_local0, f241_local2, f241_local1, f241_arg2, f241_arg3 )
		end
		local f241_local2 = f241_arg0 .. "_Camo"
		f241_local1 = Cac.NullWeaponNames[f241_local2]
		for f241_local3 = 0, Cac.GetWeaponSlotCount( f241_local2, f241_arg2, f241_arg3 ) - 1, 1 do
			f0_local23( f241_local2, f241_local3, f241_local1, f241_arg2, f241_arg3 )
		end
		f0_local24( f241_arg0 .. "_Reticle", f241_arg2, f241_arg3 )
		local f241_local3 = "specialty_wildcard_primaryattachment"
		if f241_arg0 == "Secondary" then
			f241_local3 = "specialty_wildcard_secondaryattachment"
		end
		f241_local1 = Cac.NullWeaponName_Wildcard
		for f241_local4 = 0, Cac.GetWeaponSlotCount( "Wildcard", f241_arg2, f241_arg3 ) - 1, 1 do
			if Cac.GetEquippedWeapon( "Wildcard", f241_local4, f241_arg2 ) == f241_local3 then
				f0_local23( "Wildcard", f241_local4, f241_local1, f241_arg2, f241_arg3 )
			end
		end
		if Cac.EditRemove_SelectedCategory == f241_local0 and Cac.GetEquippedWeaponCount( f241_arg2, f241_arg3 ) <= Cac.GetMaxEquippedWeaponCount( f241_arg2 ) then
			Cac.ClearEditRemoveWeapon()
		end
		local f241_local4 = Cac.GetWeaponRequiredAttachment( f241_arg1 )
		if f241_local4 ~= nil and f241_local4 ~= "" then
			Cac.SelectEquippedWeapon( f241_local0, 0, f241_local4, f241_arg2, f241_arg3 )
		end
	end
end

local f0_local26 = function ( f242_arg0, f242_arg1, f242_arg2, f242_arg3, f242_arg4 )
	local f242_local0 = Cac.GetWeaponSlotCount( f242_arg0, f242_arg3, f242_arg4 )
	local f242_local1 = Cac.NullWeaponNames[f242_arg0]
	local f242_local2 = "Primary_Reticle"
	if f242_arg0 == "Secondary_Attachment" then
		f242_local2 = "Secondary_Reticle"
	end
	if f242_arg2 ~= f242_local1 then
		for f242_local3 = 0, f242_local0 - 1, 1 do
			local f242_local6 = Cac.GetEquippedWeapon( f242_arg0, f242_local3, f242_arg3, f242_arg4, false )
			if f242_local6 == f242_arg2 then
				if f242_local3 == f242_arg1 and Cac.IsWeaponRequired( f242_arg0, f242_local6, f242_arg3, f242_arg4 ) then
					return 
				end
				f0_local23( f242_arg0, f242_local3, f242_local1, f242_arg3, f242_arg4 )
				f0_local23( f242_arg0, f242_arg1, f242_local6, f242_arg3, f242_arg4 )
				return 
			end
		end
		for f242_local3 = 0, f242_local0 - 1, 1 do
			local f242_local6 = Cac.GetEquippedWeapon( f242_arg0, f242_local3, f242_arg3, f242_arg4, false )
			if not Cac.AreAttachmentsCompatible( f242_arg2, f242_local6 ) then
				if Cac.IsWeaponRequired( f242_arg0, f242_local6, f242_arg3, f242_arg4 ) then
					return 
				end
				f0_local23( f242_arg0, f242_local3, f242_local1, f242_arg3, f242_arg4 )
				if Cac.DoesAttachmentAllowReticles( f242_local6 ) and not Cac.DoesAttachmentAllowReticles( f242_arg2 ) then
					f0_local24( f242_local2, f242_arg3, f242_arg4 )
				end
			end
		end
	end
	local f242_local3 = Cac.GetEquippedWeapon( f242_arg0, f242_arg1, f242_arg3, f242_arg4, false )
	if not Cac.IsWeaponRequired( f242_arg0, f242_local3, f242_arg3, f242_arg4 ) then
		f0_local23( f242_arg0, f242_arg1, f242_arg2, f242_arg3, f242_arg4 )
		if Cac.DoesAttachmentAllowReticles( f242_local3 ) and not Cac.DoesAttachmentAllowReticles( f242_arg2 ) then
			f0_local24( f242_local2, f242_arg3, f242_arg4 )
		end
	end
end

local f0_local27 = function ( f243_arg0, f243_arg1, f243_arg2, f243_arg3, f243_arg4 )
	local f243_local0 = Cac.NullWeaponNames[f243_arg0]
	f0_local23( f243_arg0, f243_arg1, f243_arg2, f243_arg3, f243_arg4 )
end

local f0_local28 = function ( f244_arg0, f244_arg1, f244_arg2, f244_arg3 )
	local f244_local0 = Cac.NullWeaponName_Lethal
	if f244_arg0 == 0 then
		if not Cac.AreGrenadesCompatible( f244_arg1, Cac.GetEquippedWeapon( "Tactical", 0, f244_arg2, f244_arg3 ) ) then
			local f244_local1 = Cac.NullWeaponName_Tactical
			f0_local23( "Tactical", 0, f244_local1, f244_arg2, f244_arg3 )
			f0_local23( "Tactical", 1, f244_local1, f244_arg2, f244_arg3 )
		end
		if Cac.GetEquippedWeapon( "Lethal", 0, f244_arg2, f244_arg3 ) == f244_arg1 then
			
		else
			f0_local23( "Lethal", 0, f244_arg1, f244_arg2, f244_arg3 )
			f0_local23( "Lethal", 1, f244_local0, f244_arg2, f244_arg3 )
		end
	else
		f0_local23( "Lethal", f244_arg0, f244_arg1, f244_arg2, f244_arg3 )
	end
end

local f0_local29 = function ( f245_arg0, f245_arg1, f245_arg2, f245_arg3 )
	local f245_local0 = Cac.NullWeaponName_Tactical
	if f245_arg0 == 0 then
		if not Cac.AreGrenadesCompatible( f245_arg1, Cac.GetEquippedWeapon( "Lethal", 0, f245_arg2, f245_arg3 ) ) then
			local f245_local1 = Cac.NullWeaponName_Lethal
			f0_local23( "Lethal", 0, f245_local1, f245_arg2, f245_arg3 )
			f0_local23( "Lethal", 1, f245_local1, f245_arg2, f245_arg3 )
		end
		if Cac.GetEquippedWeapon( "Tactical", 0, f245_arg2, f245_arg3 ) == f245_arg1 then
			
		else
			f0_local23( "Tactical", 0, f245_arg1, f245_arg2, f245_arg3 )
			f0_local23( "Tactical", 1, f245_local0, f245_arg2, f245_arg3 )
		end
	else
		f0_local23( "Tactical", f245_arg0, f245_arg1, f245_arg2, f245_arg3 )
	end
end

local f0_local30 = function ( f246_arg0, f246_arg1, f246_arg2, f246_arg3 )
	local f246_local0 = Cac.GetWeaponSlotCount( "StreakModules", f246_arg2, f246_arg3 )
	for f246_local1 = 0, f246_local0 - 1, 1 do
		f0_local23( "StreakModules", f246_arg1, Cac.GetEquippedWeapon( "StreakModules", f246_arg0, f246_arg2, f246_arg3, false, f246_local1 ), f246_arg2, f246_arg3, f246_local1 )
		f0_local23( "StreakModules", f246_arg0, Cac.NullWeaponName_StreakModules, f246_arg2, f246_arg3, f246_local1 )
	end
end

local f0_local31 = function ( f247_arg0, f247_arg1, f247_arg2 )
	local f247_local0 = Cac.GetWeaponSlotCount( "StreakModules", f247_arg1, f247_arg2 )
	for f247_local1 = 0, f247_local0 - 1, 1 do
		f0_local23( "StreakModules", f247_arg0, Cac.NullWeaponName_StreakModules, f247_arg1, f247_arg2, f247_local1 )
	end
end

local f0_local32 = function ( f248_arg0 )
	return Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f248_arg0, KillstreakModulesTable.Cols.BaseStreakRef )
end

local f0_local33 = function ( f249_arg0, f249_arg1, f249_arg2 )
	local f249_local0 = Cac.GetWeaponSlotCount( "Streak", f249_arg1, f249_arg2 )
	for f249_local1 = 0, f249_local0 - 1, 1 do
		if Cac.GetEquippedWeapon( "Streak", f249_local1, f249_arg1, f249_arg2, false ) == f249_arg0 then
			return f249_local1
		end
	end
	assert( nil, "GetKillstreakIndexFromName: Killstreak " .. killstreakname( " not equipped!" ) )
end

local f0_local34 = function ( f250_arg0, f250_arg1, f250_arg2, f250_arg3 )
	local f250_local0 = Cac.GetWeaponSlotCount( "Streak", f250_arg2, f250_arg3 )
	local f250_local1 = Cac.NullWeaponName_Streak
	for f250_local2 = 0, f250_local0 - 1, 1 do
		if Cac.GetEquippedWeapon( "Streak", f250_local2, f250_arg2, f250_arg3, false ) == f250_arg1 then
			if f250_local2 == f250_arg0 then
				return false
			end
			f0_local23( "Streak", f250_local2, f250_local1, f250_arg2, f250_arg3 )
			f0_local31( f250_local2, f250_arg2, f250_arg3 )
		end
	end
	f0_local23( "Streak", f250_arg0, f250_arg1, f250_arg2, f250_arg3 )
	f0_local31( f250_arg0, f250_arg2, f250_arg3 )
	return true
end

local f0_local35 = function ( f251_arg0, f251_arg1, f251_arg2, f251_arg3 )
	local f251_local0 = Cac.NumScorestreakModuleUnlocked( Cac.GetSelectedControllerIndex() )
	local f251_local1 = f0_local33( f0_local32( f251_arg1 ), f251_arg2, f251_arg3 )
	local f251_local2 = Cac.NullWeaponName_StreakModules
	for f251_local3 = 0, f251_local0 - 1, 1 do
		if Cac.GetEquippedWeapon( "StreakModules", f251_local1, f251_arg2, f251_arg3, false, f251_local3 ) == f251_arg1 then
			for f251_local6 = f251_local3 + 1, f251_local0 - 1, 1 do
				f0_local23( "StreakModules", f251_local1, Cac.GetEquippedWeapon( "StreakModules", f251_local1, f251_arg2, f251_arg3, false, f251_local6 ), f251_arg2, f251_arg3, f251_local6 - 1 )
			end
			f0_local23( "StreakModules", f251_local1, f251_local2, f251_arg2, f251_arg3, f251_local0 - 1 )
			return false
		end
	end
	local f251_local3 = f251_local0 - 1
	for f251_local4 = 0, f251_local3, 1 do
		local f251_local6 = Cac.GetEquippedWeapon( "StreakModules", f251_local1, f251_arg2, f251_arg3, false, f251_local4 )
		if f251_local6 == f251_arg1 or f251_local6 == f251_local2 then
			f0_local23( "StreakModules", f251_local1, f251_arg1, f251_arg2, f251_arg3, f251_local4 )
			return true
		end
	end
	f0_local23( "StreakModules", f251_local1, f251_arg1, f251_arg2, f251_arg3, f251_local0 - 1 )
	return true
end

local f0_local36 = function ( f252_arg0, f252_arg1, f252_arg2, f252_arg3 )
	local f252_local0 = Cac.GetWeaponSlotCount( "Wildcard", f252_arg2, f252_arg3 )
	local f252_local1 = Cac.NullWeaponName_Wildcard
	if f252_arg1 ~= f252_local1 then
		for f252_local2 = 0, f252_local0 - 1, 1 do
			if Cac.GetEquippedWeapon( "Wildcard", f252_local2, f252_arg2, f252_arg3, false ) == f252_arg1 then
				if f252_local2 ~= f252_arg0 then
					f0_local23( "Wildcard", f252_local2, f252_local1, f252_arg2, f252_arg3 )
					f0_local5( Cac.GetEquippedWeapon( "Wildcard", f252_arg0, f252_arg2, f252_arg3, false ), f252_arg2, f252_arg3 )
					f0_local23( "Wildcard", f252_arg0, f252_arg1, f252_arg2, f252_arg3 )
				end
				return 
			end
		end
		for f252_local2 = 0, f252_local0 - 1, 1 do
			local f252_local5 = Cac.GetEquippedWeapon( "Wildcard", f252_local2, f252_arg2, f252_arg3, false )
			if not Cac.AreWildcardsCompatible( f252_arg1, f252_local5 ) then
				f0_local5( f252_local5, f252_arg2, f252_arg3 )
				f0_local23( "Wildcard", f252_local2, f252_local1, f252_arg2, f252_arg3 )
			end
		end
	end
	f0_local5( Cac.GetEquippedWeapon( "Wildcard", f252_arg0, f252_arg2, f252_arg3, false ), f252_arg2, f252_arg3 )
	f0_local23( "Wildcard", f252_arg0, f252_arg1, f252_arg2, f252_arg3 )
	f0_local4( f252_arg1, f252_arg2, f252_arg3 )
end

local f0_local37 = {
	Primary = function ( f253_arg0, f253_arg1, f253_arg2, f253_arg3, f253_arg4 )
		f0_local25( f253_arg0, f253_arg2, f253_arg3, f253_arg4 )
		return true
	end,
	Primary_Attachment = function ( f254_arg0, f254_arg1, f254_arg2, f254_arg3, f254_arg4 )
		f0_local26( f254_arg0, f254_arg1, f254_arg2, f254_arg3, f254_arg4 )
		return true
	end,
	Primary_Camo = function ( f255_arg0, f255_arg1, f255_arg2, f255_arg3, f255_arg4 )
		f0_local23( f255_arg0, f255_arg1, f255_arg2, f255_arg3, f255_arg4 )
		return true
	end,
	Primary_Reticle = function ( f256_arg0, f256_arg1, f256_arg2, f256_arg3, f256_arg4 )
		f0_local23( f256_arg0, f256_arg1, f256_arg2, f256_arg3, f256_arg4 )
		return true
	end,
	Secondary = function ( f257_arg0, f257_arg1, f257_arg2, f257_arg3, f257_arg4 )
		f0_local25( f257_arg0, f257_arg2, f257_arg3, f257_arg4 )
		return true
	end,
	Secondary_Attachment = function ( f258_arg0, f258_arg1, f258_arg2, f258_arg3, f258_arg4 )
		f0_local26( f258_arg0, f258_arg1, f258_arg2, f258_arg3, f258_arg4 )
		return true
	end,
	Secondary_Camo = function ( f259_arg0, f259_arg1, f259_arg2, f259_arg3, f259_arg4 )
		f0_local23( f259_arg0, f259_arg1, f259_arg2, f259_arg3, f259_arg4 )
		return true
	end,
	Secondary_Reticle = function ( f260_arg0, f260_arg1, f260_arg2, f260_arg3, f260_arg4 )
		f0_local23( f260_arg0, f260_arg1, f260_arg2, f260_arg3, f260_arg4 )
		return true
	end,
	Lethal = function ( f261_arg0, f261_arg1, f261_arg2, f261_arg3, f261_arg4 )
		f0_local28( f261_arg1, f261_arg2, f261_arg3, f261_arg4 )
		return true
	end,
	Tactical = function ( f262_arg0, f262_arg1, f262_arg2, f262_arg3, f262_arg4 )
		f0_local29( f262_arg1, f262_arg2, f262_arg3, f262_arg4 )
		return true
	end,
	Perk_Slot1 = function ( f263_arg0, f263_arg1, f263_arg2, f263_arg3, f263_arg4 )
		f0_local27( f263_arg0, f263_arg1, f263_arg2, f263_arg3, f263_arg4 )
		return true
	end,
	Perk_Slot2 = function ( f264_arg0, f264_arg1, f264_arg2, f264_arg3, f264_arg4 )
		f0_local27( f264_arg0, f264_arg1, f264_arg2, f264_arg3, f264_arg4 )
		return true
	end,
	Perk_Slot3 = function ( f265_arg0, f265_arg1, f265_arg2, f265_arg3, f265_arg4 )
		f0_local27( f265_arg0, f265_arg1, f265_arg2, f265_arg3, f265_arg4 )
		return true
	end,
	Streak = function ( f266_arg0, f266_arg1, f266_arg2, f266_arg3, f266_arg4 )
		return f0_local34( f266_arg1, f266_arg2, f266_arg3, f266_arg4 )
	end,
	StreakModules = function ( f267_arg0, f267_arg1, f267_arg2, f267_arg3, f267_arg4 )
		return f0_local35( f267_arg1, f267_arg2, f267_arg3, f267_arg4 )
	end,
	Wildcard = function ( f268_arg0, f268_arg1, f268_arg2, f268_arg3, f268_arg4 )
		f0_local36( f268_arg1, f268_arg2, f268_arg3, f268_arg4 )
		return true
	end
}
local f0_local38 = function ( f269_arg0, f269_arg1, f269_arg2, f269_arg3, f269_arg4 )
	return f0_local37[f269_arg0]( f269_arg0, f269_arg1, f269_arg2, f269_arg3, f269_arg4 )
end

Cac.SelectEquippedWeapon = function ( f270_arg0, f270_arg1, f270_arg2, f270_arg3, f270_arg4 )
	local f270_local0 = false
	if f0_local21( f270_arg0, f270_arg1, f270_arg2, f270_arg3, f270_arg4 ) == false or Cac.GetEquippedWeaponCount( f270_arg3, f270_arg4 ) < Cac.GetMaxEquippedWeaponCount( f270_arg3 ) then
		f270_local0 = f0_local38( f270_arg0, f270_arg1, f270_arg2, f270_arg3, f270_arg4 )
	else
		Cac.EditRemove_SelectedCategory = f270_arg0
		Cac.EditRemove_SelectedIndex = f270_arg1
		Cac.EditRemove_SelectedWeapon = f270_arg2
	end
	if f270_local0 == true then
		local f270_local1 = CoD.SFX.CaC[f270_arg2]
		if f270_local1 == nil then
			local f270_local2 = Cac.GetWeaponTypeFromWeapon( f270_arg0, f270_arg2 )
			if f270_local2 ~= nil then
				f270_local1 = CoD.SFX.CaC[f270_local2]
			end
		end
		if f270_local1 ~= nil then
			Engine.PlaySound( f270_local1 )
		end
	end
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		Cac.SetVirtualLobbyLoadout( Cac.GetSelectedControllerIndex() )
	end
	return f270_local0
end

local f0_local39 = function ( f271_arg0, f271_arg1, f271_arg2, f271_arg3 )
	local f271_local0 = Cac.NullWeaponNames[f271_arg0]
	local f271_local1 = false
	if f271_arg1 == nil then
		for f271_local2 = 0, Cac.GetWeaponSlotCount( f271_arg0, f271_arg2, f271_arg3 ) - 1, 1 do
			if Cac.GetEquippedWeapon( f271_arg0, f271_local2, f271_arg2, f271_arg3 ) ~= f271_local0 then
				f0_local38( f271_arg0, f271_local2, f271_local0, f271_arg2, f271_arg3 )
				f271_local1 = true
			end
		end
	elseif Cac.GetEquippedWeapon( f271_arg0, f271_arg1, f271_arg2, f271_arg3 ) ~= f271_local0 then
		f0_local38( f271_arg0, f271_arg1, f271_local0, f271_arg2, f271_arg3 )
		f271_local1 = true
	end
	return f271_local1
end

local f0_local40 = function ( f272_arg0, f272_arg1, f272_arg2, f272_arg3 )
	local f272_local0 = Cac.NullWeaponNames[f272_arg0]
	local f272_local1 = Cac.GetEquippedWeapon( f272_arg0, f272_arg1, f272_arg2, f272_arg3 )
	local f272_local2 = false
	if f272_arg1 == 0 and Cac.GetEquippedWeapon( f272_arg0, 1, f272_arg2, f272_arg3 ) ~= f272_local0 then
		if f272_arg0 == Cac.EditRemove_SelectedCategory and Cac.EditRemove_SelectedIndex == 1 then
			Cac.ClearEditRemoveWeapon()
		end
		f0_local23( f272_arg0, 1, f272_local0, f272_arg2, f272_arg3 )
		f272_local2 = true
	end
	if f272_local1 ~= f272_local0 then
		f0_local23( f272_arg0, f272_arg1, f272_local0, f272_arg2, f272_arg3 )
		f272_local2 = true
	end
	return f272_local2
end

local f0_local41 = {
	Primary = function ( f273_arg0, f273_arg1, f273_arg2, f273_arg3 )
		return f0_local39( f273_arg0, f273_arg1, f273_arg2, f273_arg3 )
	end,
	Primary_Attachment = function ( f274_arg0, f274_arg1, f274_arg2, f274_arg3 )
		return f0_local39( f274_arg0, f274_arg1, f274_arg2, f274_arg3 )
	end,
	Primary_Camo = function ( f275_arg0, f275_arg1, f275_arg2, f275_arg3 )
		return f0_local39( f275_arg0, f275_arg1, f275_arg2, f275_arg3 )
	end,
	Primary_Reticle = function ( f276_arg0, f276_arg1, f276_arg2, f276_arg3 )
		return f0_local39( f276_arg0, f276_arg1, f276_arg2, f276_arg3 )
	end,
	Secondary = function ( f277_arg0, f277_arg1, f277_arg2, f277_arg3 )
		return f0_local39( f277_arg0, f277_arg1, f277_arg2, f277_arg3 )
	end,
	Secondary_Attachment = function ( f278_arg0, f278_arg1, f278_arg2, f278_arg3 )
		return f0_local39( f278_arg0, f278_arg1, f278_arg2, f278_arg3 )
	end,
	Secondary_Camo = function ( f279_arg0, f279_arg1, f279_arg2, f279_arg3 )
		return f0_local39( f279_arg0, f279_arg1, f279_arg2, f279_arg3 )
	end,
	Secondary_Reticle = function ( f280_arg0, f280_arg1, f280_arg2, f280_arg3 )
		return f0_local39( f280_arg0, f280_arg1, f280_arg2, f280_arg3 )
	end,
	Lethal = function ( f281_arg0, f281_arg1, f281_arg2, f281_arg3 )
		return f0_local40( f281_arg0, f281_arg1, f281_arg2, f281_arg3 )
	end,
	Tactical = function ( f282_arg0, f282_arg1, f282_arg2, f282_arg3 )
		return f0_local40( f282_arg0, f282_arg1, f282_arg2, f282_arg3 )
	end,
	Perk_Slot1 = function ( f283_arg0, f283_arg1, f283_arg2, f283_arg3 )
		return f0_local39( f283_arg0, f283_arg1, f283_arg2, f283_arg3 )
	end,
	Perk_Slot2 = function ( f284_arg0, f284_arg1, f284_arg2, f284_arg3 )
		return f0_local39( f284_arg0, f284_arg1, f284_arg2, f284_arg3 )
	end,
	Perk_Slot3 = function ( f285_arg0, f285_arg1, f285_arg2, f285_arg3 )
		return f0_local39( f285_arg0, f285_arg1, f285_arg2, f285_arg3 )
	end,
	Streak = function ( f286_arg0, f286_arg1, f286_arg2, f286_arg3 )
		return f0_local39( f286_arg0, f286_arg1, f286_arg2, f286_arg3 )
	end,
	StreakModules = function ( f287_arg0, f287_arg1, f287_arg2, f287_arg3 )
		return true
	end,
	Wildcard = function ( f288_arg0, f288_arg1, f288_arg2, f288_arg3 )
		return f0_local39( f288_arg0, f288_arg1, f288_arg2, f288_arg3 )
	end
}
f0_local3 = function ( f289_arg0, f289_arg1, f289_arg2, f289_arg3 )
	local f289_local0 = false
	if f289_arg0 == Cac.EditRemove_SelectedCategory and f289_arg1 == Cac.EditRemove_SelectedIndex then
		Cac.ClearEditRemoveWeapon()
		f289_local0 = true
	else
		f289_local0 = f0_local41[f289_arg0]( f289_arg0, f289_arg1, f289_arg2, f289_arg3 )
	end
	if Cac.EditRemove_SelectedCategory and Cac.GetEquippedWeaponCount( f289_arg2, f289_arg3 ) <= Cac.GetMaxEquippedWeaponCount( f289_arg2 ) then
		local f289_local1 = Cac.EditRemove_SelectedCategory
		local f289_local2 = Cac.EditRemove_SelectedIndex
		local f289_local3 = Cac.EditRemove_SelectedWeapon
		Cac.ClearEditRemoveWeapon()
		f0_local38( f289_local1, f289_local2, f289_local3, f289_arg2, f289_arg3 )
	end
	return f289_local0
end

Cac.HasCopyData = function ()
	return Cac.CopyClassData ~= nil
end

Cac.ClearCopyData = function ()
	Cac.CopyClassData = nil
end

Cac.GetCopyDataClassName = function ()
	local f292_local0 = ""
	if Cac.CopyClassData then
		for f292_local4, f292_local5 in pairs( Cac.CopyClassData ) do
			if f292_local5.dataType == "className" then
				f292_local0 = f292_local5.srcClassName
				break
			end
		end
	end
	return f292_local0
end

Cac.CopyClass = function ( f293_arg0, f293_arg1 )
	Cac.CopyClassData = {}
	Cac.CopyClassToObj( f293_arg0, f293_arg1, Cac.CopyClassData )
end

Cac.CopyClassToObj = function ( f294_arg0, f294_arg1, f294_arg2 )
	for f294_local3, f294_local4 in pairs( Cac.EquipmentSlots ) do
		f294_arg2[f294_local3] = {
			dataType = "cacItem",
			weaponCategory = f294_local4.weaponCategory,
			weaponIndex = f294_local4.weaponIndex,
			moduleIndex = f294_local4.moduleIndex,
			newWeapon = Cac.GetEquippedWeapon( f294_local4.weaponCategory, f294_local4.weaponIndex, f294_arg0, f294_arg1, false, f294_local4.moduleIndex )
		}
	end
	f294_arg2[#f294_arg2 + 1] = {
		dataType = "className",
		srcClassName = Cac.GetCustomClassName( f294_arg0, f294_arg1 )
	}
end

Cac.PasteClass = function ( f295_arg0, f295_arg1 )
	if Cac.HasCopyData() then
		Cac.PasteClassFromObj( f295_arg0, f295_arg1, Cac.CopyClassData )
	else
		DebugPrint( "Cac.PasteClass() : no paste data" )
	end
end

Cac.PasteClassFromObj = function ( f296_arg0, f296_arg1, f296_arg2 )
	Cac.ClearClass( f296_arg0, f296_arg1, false )
	for f296_local3, f296_local4 in pairs( f296_arg2 ) do
		if f296_local4.dataType == "cacItem" then
			f0_local23( f296_local4.weaponCategory, f296_local4.weaponIndex, f296_local4.newWeapon, f296_arg0, f296_arg1, f296_local4.moduleIndex )
		end
		if f296_local4.dataType == "className" then
			Cac.SetCustomClassName( f296_local4.srcClassName, f296_arg0, f296_arg1 )
		end
	end
end

Cac.ClearClass = function ( f297_arg0, f297_arg1 )
	for f297_local3, f297_local4 in pairs( Cac.EquipmentSlots ) do
		Cac.ClearEquippedWeapon( f297_local4.weaponCategory, f297_local4.weaponIndex, f297_arg0, f297_arg1, false )
	end
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		Cac.SetVirtualLobbyLoadout( Cac.GetSelectedControllerIndex() )
	end
end

Cac.ClearEquippedWeapon = function ( f298_arg0, f298_arg1, f298_arg2, f298_arg3, f298_arg4 )
	local f298_local0 = f0_local3( f298_arg0, f298_arg1, f298_arg2, f298_arg3 )
	local f298_local1 = Engine.GetDvarBool( "virtualLobbyActive" )
	if f298_arg4 ~= nil then
		f298_local1 = f298_arg4
	end
	if f298_local1 then
		Cac.SetVirtualLobbyLoadout( Cac.GetSelectedControllerIndex() )
	end
	return f298_local0
end

Cac.ClearEditRemoveWeapon = function ()
	Cac.EditRemove_SelectedCategory = nil
	Cac.EditRemove_SelectedIndex = nil
	Cac.EditRemove_SelectedWeapon = nil
end

local f0_local42 = {
	specialty_wildcard_dualprimaries = function ( f300_arg0, f300_arg1 )
		f0_local3( "Secondary", 0, f300_arg0, f300_arg1 )
	end,
	specialty_wildcard_dualtacticals = function ( f301_arg0, f301_arg1 )
		f0_local3( "Lethal", 1, f301_arg0, f301_arg1 )
		f0_local3( "Lethal", 0, f301_arg0, f301_arg1 )
	end,
	specialty_wildcard_duallethals = function ( f302_arg0, f302_arg1 )
		f0_local3( "Tactical", 0, f302_arg0, f302_arg1 )
	end
}
f0_local4 = function ( f303_arg0, f303_arg1, f303_arg2 )
	local f303_local0 = f0_local42[f303_arg0]
	if f303_local0 ~= nil then
		f303_local0( f303_arg1, f303_arg2 )
	end
end

local f0_local43 = {
	specialty_wildcard_perkslot1 = function ( f304_arg0, f304_arg1 )
		f0_local3( "Perk_Slot1", 1, f304_arg0, f304_arg1 )
	end,
	specialty_wildcard_perkslot2 = function ( f305_arg0, f305_arg1 )
		f0_local3( "Perk_Slot2", 1, f305_arg0, f305_arg1 )
	end,
	specialty_wildcard_perkslot3 = function ( f306_arg0, f306_arg1 )
		f0_local3( "Perk_Slot3", 1, f306_arg0, f306_arg1 )
	end,
	specialty_wildcard_primaryattachment = function ( f307_arg0, f307_arg1 )
		f0_local3( "Primary_Attachment", 2, f307_arg0, f307_arg1 )
	end,
	specialty_wildcard_secondaryattachment = function ( f308_arg0, f308_arg1 )
		f0_local3( "Secondary_Attachment", 1, f308_arg0, f308_arg1 )
	end,
	specialty_wildcard_dualprimaries = function ( f309_arg0, f309_arg1 )
		f0_local3( "Secondary", 0, f309_arg0, f309_arg1 )
	end,
	specialty_wildcard_dualtacticals = function ( f310_arg0, f310_arg1 )
		f0_local3( "Lethal", 0, f310_arg0, f310_arg1 )
		f0_local3( "Lethal", 1, f310_arg0, f310_arg1 )
	end,
	specialty_wildcard_duallethals = function ( f311_arg0, f311_arg1 )
		f0_local3( "Tactical", 0, f311_arg0, f311_arg1 )
	end,
	specialty_wildcard_extrastreak = function ( f312_arg0, f312_arg1 )
		f0_local3( "Streak", 3, f312_arg0, f312_arg1 )
	end
}
f0_local5 = function ( f313_arg0, f313_arg1, f313_arg2 )
	local f313_local0 = f0_local43[f313_arg0]
	if f313_local0 ~= nil then
		f313_local0( f313_arg1, f313_arg2 )
	end
end

Cac.GetNameFromStatsTable = function ( f314_arg0 )
	return Engine.Localize( "@" .. Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f314_arg0, StatsTable.Cols.WeaponName ) )
end

Cac.GetNameFromStatsTableGUID = function ( f315_arg0 )
	return Engine.Localize( "@" .. Engine.LookupStatsTableColumnForGUID( f315_arg0, StatsTable.Cols.WeaponName ) )
end

local f0_local44 = {
	Primary = function ( f316_arg0, f316_arg1 )
		if f316_arg1 == Cac.NullWeaponNames[f316_arg0] then
			return ""
		else
			return Cac.GetNameFromStatsTable( f316_arg1 )
		end
	end,
	Primary_Attachment = function ( f317_arg0, f317_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f317_arg1, AttachmentTable.Cols.Name ) )
	end,
	Primary_Camo = function ( f318_arg0, f318_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f318_arg1, CamoTable.Cols.Name ) )
	end,
	Primary_Reticle = function ( f319_arg0, f319_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f319_arg1, ReticleTable.Cols.Name ) )
	end,
	Secondary = function ( f320_arg0, f320_arg1 )
		if f320_arg1 == Cac.NullWeaponNames[f320_arg0] then
			return ""
		else
			return Cac.GetNameFromStatsTable( f320_arg1 )
		end
	end,
	Secondary_Attachment = function ( f321_arg0, f321_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f321_arg1, AttachmentTable.Cols.Name ) )
	end,
	Secondary_Camo = function ( f322_arg0, f322_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f322_arg1, CamoTable.Cols.Name ) )
	end,
	Secondary_Reticle = function ( f323_arg0, f323_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f323_arg1, ReticleTable.Cols.Name ) )
	end,
	Lethal = function ( f324_arg0, f324_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f324_arg1, PerkTable.Cols.Name ) )
	end,
	Tactical = function ( f325_arg0, f325_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f325_arg1, PerkTable.Cols.Name ) )
	end,
	Perk_Slot1 = function ( f326_arg0, f326_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f326_arg1, PerkTable.Cols.Name ) )
	end,
	Perk_Slot2 = function ( f327_arg0, f327_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f327_arg1, PerkTable.Cols.Name ) )
	end,
	Perk_Slot3 = function ( f328_arg0, f328_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f328_arg1, PerkTable.Cols.Name ) )
	end,
	Streak = function ( f329_arg0, f329_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f329_arg1, KillstreakTable.Cols.Name ) )
	end,
	StreakModules = function ( f330_arg0, f330_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f330_arg1, KillstreakModulesTable.Cols.Name ) )
	end,
	Wildcard = function ( f331_arg0, f331_arg1 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f331_arg1, PerkTable.Cols.Name ) )
	end
}
Cac.GetWeaponName = function ( f332_arg0, f332_arg1 )
	return f0_local44[f332_arg0]( f332_arg0, f332_arg1 )
end

Cac.GetRewardImageUsingLanguage = function ( f333_arg0 )
	local f333_local0 = f333_arg0
	local f333_local1 = Languages[Engine.GetCurrentLanguage()]
	if f333_local1 == "LANGUAGE_FRENCH" or f333_local1 == "LANGUAGE_GERMAN" or f333_local1 == "LANGUAGE_ITALIAN" or f333_local1 == "LANGUAGE_POLISH" or f333_local1 == "LANGUAGE_SPANISH" or f333_local1 == "LANGUAGE_SPANISHNA" then
		f333_local0 = f333_local0 .. string.lower( string.sub( f333_local1, string.find( f333_local1, "_" ) ) )
	end
	return f333_local0
end

Cac.GetXpImage = function ( f334_arg0, f334_arg1 )
	local f334_local0 = "item_usage_reward_double_xp"
	local f334_local1 = "item_usage_reward_quadruple_xp"
	local f334_local2 = nil
	f334_arg0 = tonumber( f334_arg0 )
	if f334_arg0 and f334_arg0 > 0 then
		if f334_arg1 <= 1 then
			f334_local2 = Cac.GetRewardImageUsingLanguage( f334_local0 )
		else
			f334_local2 = Cac.GetRewardImageUsingLanguage( f334_local1 )
		end
	elseif f334_arg1 >= 2 then
		f334_local2 = Cac.GetRewardImageUsingLanguage( f334_local0 )
	end
	return f334_local2
end

Cac.GetImageNameFromStatsTable = function ( f335_arg0 )
	return Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f335_arg0, StatsTable.Cols.WeaponImage )
end

Cac.GetImageNameFromStatsTableGUID = function ( f336_arg0 )
	return Engine.LookupStatsTableColumnForGUID( f336_arg0, StatsTable.Cols.WeaponImage )
end

local f0_local45 = {
	Primary = function ( f337_arg0, f337_arg1 )
		if f337_arg1 == Cac.NullWeaponNames[f337_arg0] then
			return "ui_transparent"
		else
			return Cac.GetImageNameFromStatsTable( f337_arg1 )
		end
	end,
	Primary_Attachment = function ( f338_arg0, f338_arg1 )
		return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f338_arg1, AttachmentTable.Cols.Image )
	end,
	Primary_Camo = function ( f339_arg0, f339_arg1 )
		return Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f339_arg1, CamoTable.Cols.Image )
	end,
	Primary_Reticle = function ( f340_arg0, f340_arg1 )
		return Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f340_arg1, ReticleTable.Cols.Image )
	end,
	Secondary = function ( f341_arg0, f341_arg1 )
		if f341_arg1 == Cac.NullWeaponNames[f341_arg0] then
			return "ui_transparent"
		else
			return Cac.GetImageNameFromStatsTable( f341_arg1 )
		end
	end,
	Secondary_Attachment = function ( f342_arg0, f342_arg1 )
		return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f342_arg1, AttachmentTable.Cols.Image )
	end,
	Secondary_Camo = function ( f343_arg0, f343_arg1 )
		return Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f343_arg1, CamoTable.Cols.Image )
	end,
	Secondary_Reticle = function ( f344_arg0, f344_arg1 )
		return Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f344_arg1, ReticleTable.Cols.Image )
	end,
	Lethal = function ( f345_arg0, f345_arg1 )
		return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f345_arg1, PerkTable.Cols.FrontendImage )
	end,
	Tactical = function ( f346_arg0, f346_arg1 )
		return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f346_arg1, PerkTable.Cols.FrontendImage )
	end,
	Perk_Slot1 = function ( f347_arg0, f347_arg1 )
		return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f347_arg1, PerkTable.Cols.Image )
	end,
	Perk_Slot2 = function ( f348_arg0, f348_arg1 )
		return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f348_arg1, PerkTable.Cols.Image )
	end,
	Perk_Slot3 = function ( f349_arg0, f349_arg1 )
		return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f349_arg1, PerkTable.Cols.Image )
	end,
	Streak = function ( f350_arg0, f350_arg1 )
		return Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f350_arg1, KillstreakTable.Cols.Image )
	end,
	StreakModules = function ( f351_arg0, f351_arg1 )
		return Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f351_arg1, KillstreakModulesTable.Cols.Icon )
	end,
	Wildcard = function ( f352_arg0, f352_arg1 )
		return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f352_arg1, PerkTable.Cols.Image )
	end
}
Cac.GetWeaponImageName = function ( f353_arg0, f353_arg1 )
	return f0_local45[f353_arg0]( f353_arg0, f353_arg1 )
end

Cac.GetWeaponImage = function ( f354_arg0, f354_arg1 )
	return RegisterMaterial( Cac.GetWeaponImageName( f354_arg0, f354_arg1 ) )
end

Cac.GetWeaponLockedIcon = function ( f355_arg0, f355_arg1 )
	local f355_local0 = "s1_icon_locked_full"
	if f355_arg0 and f355_arg1 and Cac.Weapons[f355_arg0] and Cac.Weapons[f355_arg0].LockedIcons[f355_arg1] then
		f355_local0 = Cac.Weapons[f355_arg0].LockedIcons[f355_arg1]
	end
	return RegisterMaterial( f355_local0 )
end

Cac.GetStreakModuleCost = function ( f356_arg0 )
	local f356_local0 = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f356_arg0, KillstreakModulesTable.Cols.AddedPoints )
	if tonumber( f356_local0 ) == nil then
		assert( false, "Cac.GetStreakModuleCost(): cost for streak module [" .. f356_arg0 .. "] not found or not a number." )
		f356_local0 = 0
	end
	return f356_local0
end

Cac.GetStreakCost = function ( f357_arg0 )
	local f357_local0 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f357_arg0, KillstreakTable.Cols.Adrenaline )
	if tonumber( f357_local0 ) == nil then
		assert( false, "Cac.GetStreakCost(): cost for streak [" .. f357_arg0 .. "] not found or not a number." )
		f357_local0 = 0
	end
	return f357_local0
end

Cac.GetEquippedStreakAndModuleCost = function ( f358_arg0, f358_arg1, f358_arg2 )
	return Cac.GetStreakCost( Cac.GetEquippedWeapon( "Streak", f358_arg0, f358_arg1, f358_arg2 ) ) + Cac.GetStreakModuleCost( Cac.GetEquippedWeapon( "StreakModules", f358_arg0, f358_arg1, f358_arg2, false, 0 ) ) + Cac.GetStreakModuleCost( Cac.GetEquippedWeapon( "StreakModules", f358_arg0, f358_arg1, f358_arg2, false, 1 ) ) + Cac.GetStreakModuleCost( Cac.GetEquippedWeapon( "StreakModules", f358_arg0, f358_arg1, f358_arg2, false, 2 ) )
end

local f0_local46 = function ( f359_arg0 )
	return Engine.Localize( "@" .. Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f359_arg0, KillstreakModulesTable.Cols.Desc ) ) .. "\n\n" .. Engine.Localize( "@LUA_MENU_SCORESTREAK_MODULE_COST" ) .. ": " .. Cac.GetStreakModuleCost( f359_arg0 )
end

local f0_local47 = function ( f360_arg0 )
	return Engine.Localize( "@" .. Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f360_arg0, KillstreakTable.Cols.Desc ) ) .. "\n\n" .. Engine.Localize( "@LUA_MENU_SCORESTREAK_COST" ) .. ": " .. Cac.GetStreakCost( f360_arg0 )
end

Cac.GetDescFromStatsTable = function ( f361_arg0 )
	return Engine.Localize( "@" .. Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f361_arg0, StatsTable.Cols.WeaponDesc ) )
end

Cac.GetDescFromStatsTableGUID = function ( f362_arg0 )
	return Engine.Localize( "@" .. Engine.LookupStatsTableColumnForGUID( f362_arg0, StatsTable.Cols.WeaponDesc ) )
end

Cac.GetBaseGUIDFromStatsTableGUID = function ( f363_arg0 )
	return Engine.LookupStatsTableColumnForGUID( f363_arg0, StatsTable.Cols.BaseGUID )
end

local f0_local48 = {
	Primary = function ( f364_arg0 )
		return Cac.GetDescFromStatsTable( f364_arg0 )
	end,
	Primary_Attachment = function ( f365_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f365_arg0, AttachmentTable.Cols.Desc ) )
	end,
	Primary_Camo = function ( f366_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f366_arg0, CamoTable.Cols.Desc ) )
	end,
	Primary_Reticle = function ( f367_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f367_arg0, ReticleTable.Cols.Desc ) )
	end,
	Secondary = function ( f368_arg0 )
		return Cac.GetDescFromStatsTable( f368_arg0 )
	end,
	Secondary_Attachment = function ( f369_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f369_arg0, AttachmentTable.Cols.Desc ) )
	end,
	Secondary_Camo = function ( f370_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f370_arg0, CamoTable.Cols.Desc ) )
	end,
	Secondary_Reticle = function ( f371_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f371_arg0, ReticleTable.Cols.Desc ) )
	end,
	Lethal = function ( f372_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f372_arg0, PerkTable.Cols.Desc ) )
	end,
	Tactical = function ( f373_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f373_arg0, PerkTable.Cols.Desc ) )
	end,
	Perk_Slot1 = function ( f374_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f374_arg0, PerkTable.Cols.Desc ) )
	end,
	Perk_Slot2 = function ( f375_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f375_arg0, PerkTable.Cols.Desc ) )
	end,
	Perk_Slot3 = function ( f376_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f376_arg0, PerkTable.Cols.Desc ) )
	end,
	Streak = function ( f377_arg0 )
		return f0_local47( f377_arg0 )
	end,
	StreakModules = function ( f378_arg0 )
		return f0_local46( f378_arg0 )
	end,
	Wildcard = function ( f379_arg0 )
		return Engine.Localize( "@" .. Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f379_arg0, PerkTable.Cols.Desc ) )
	end
}
Cac.GetWeaponDescription = function ( f380_arg0, f380_arg1 )
	return f0_local48[f380_arg0]( f380_arg1 )
end

Cac.GetWeaponGuid = function ( f381_arg0, f381_arg1 )
	if f381_arg0 == "Primary" or f381_arg0 == "Secondary" then
		local f381_local0 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f381_arg1, StatsTable.Cols.GUID )
		if f381_local0 and f381_local0 ~= "" then
			return f381_local0
		end
	end
	return nil
end

Cac.GetWeaponIgnored = function ( f382_arg0 )
	if weaponCategory == "Primary" or weaponCategory == "Secondary" then
		if Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f382_arg0, StatsTable.Cols.Ignore ) == "" then
			return nil
		else
			return true
		end
	else
		return nil
	end
end

Cac.LookupWeaponRefByID = function ( f383_arg0 )
	return Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponId, f383_arg0, StatsTable.Cols.WeaponRef )
end

Cac.IsWeaponEquippedInOtherSlot = function ( f384_arg0, f384_arg1, f384_arg2, f384_arg3 )
	local f384_local0 = nil
	if f384_arg0 == "Primary" then
		f384_local0 = "Secondary"
	elseif f384_arg0 == "Secondary" then
		f384_local0 = "Primary"
	else
		return false
	end
	return Cac.GetWeaponNameFromLootName( f384_arg1 ) == Cac.GetWeaponNameFromLootName( Cac.GetEquippedWeapon( f384_local0, 0, f384_arg2, f384_arg3 ) )
end

Cac.StreakHasModule = function ( f385_arg0 )
	if f385_arg0 == "none" then
		return false
	end
	local f385_local0 = 0
	local f385_local1 = nil
	while Engine.TableLookupByRow( KillstreakModulesTable.File, f385_local0, KillstreakModulesTable.Cols.Ref ) ~= "" do
		if Engine.TableLookupByRow( KillstreakModulesTable.File, f385_local0, KillstreakModulesTable.Cols.BaseStreakRef ) == f385_arg0 then
			return true
		end
		f385_local0 = f385_local0 + 1
	end
	return false
end

Cac.IsWeaponRequired = function ( f386_arg0, f386_arg1, f386_arg2, f386_arg3 )
	if f386_arg0 == "Primary_Attachment" or f386_arg0 == "Secondary_Attachment" then
		local f386_local0 = nil
		if f386_arg0 == "Primary_Attachment" then
			f386_local0 = "Primary"
		else
			f386_local0 = "Secondary"
		end
		return Cac.GetWeaponRequiredAttachment( Cac.GetEquippedWeapon( f386_local0, 0, f386_arg2, f386_arg3 ) ) == f386_arg1
	else
		return false
	end
end

Cac.GetWeaponShouldHideStats = function ( f387_arg0 )
	return Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f387_arg0, StatsTable.Cols.UIHideStats ) == "1"
end

Cac.GetWeaponRequiredAttachment = function ( f388_arg0 )
	return Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f388_arg0, StatsTable.Cols.FirstRequiredWeaponAttachment )
end

Cac.GetWeaponAccuracy = function ( f389_arg0 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f389_arg0, StatsTable.Cols.WeaponAcc ) ) or 0
end

Cac.GetWeaponDamage = function ( f390_arg0 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f390_arg0, StatsTable.Cols.WeaponDam ) ) or 0
end

Cac.GetWeaponRange = function ( f391_arg0 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f391_arg0, StatsTable.Cols.WeaponRng ) ) or 0
end

Cac.GetWeaponFireRate = function ( f392_arg0 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f392_arg0, StatsTable.Cols.WeaponRof ) ) or 0
end

Cac.GetWeaponMobility = function ( f393_arg0 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f393_arg0, StatsTable.Cols.WeaponMob ) ) or 0
end

Cac.GetWeaponHandling = function ( f394_arg0 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f394_arg0, StatsTable.Cols.WeaponHan ) ) or 0
end

Cac.GetWeaponAmmoCount = function ( f395_arg0, f395_arg1 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f395_arg0, StatsTable.Cols.WeaponAmm ) ) or 0
end

Cac.GetWeaponMagazineSize = function ( f396_arg0, f396_arg1 )
	return tonumber( Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f396_arg0, StatsTable.Cols.WeaponMag ) ) or 0
end

Cac.GetWeaponRestrictionNoAttachments = function ( f397_arg0, f397_arg1 )
	return Cac.WeaponHasAttachmentsAvailable( f397_arg1 ) and not Cac.WeaponHasAttachmentsAvailable( f397_arg0 )
end

Cac.GetWeaponRestrictionNoOptics = function ( f398_arg0, f398_arg1 )
	if Cac.GetWeaponRestrictionNoAttachments( f398_arg0, f398_arg1 ) then
		return false
	end
	local f398_local0 = Cac.GetWeaponRequiredAttachment( f398_arg0 )
	if f398_local0 then
		local f398_local1 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f398_local0, AttachmentTable.Cols.Group )
		if f398_local1 ~= nil and f398_local1 == "rail" then
			return false
		end
	end
	return Cac.WeaponHasOpticsAttachmentsAvailable( f398_arg1 ) and not Cac.WeaponHasOpticsAttachmentsAvailable( f398_arg0 )
end

Cac.GetWeaponRestrictionNoMods = function ( f399_arg0, f399_arg1 )
	if Cac.GetWeaponRestrictionNoAttachments( f399_arg0, f399_arg1 ) then
		return false
	end
	return Cac.WeaponHasModAttachmentsAvailable( f399_arg1 ) and not Cac.WeaponHasModAttachmentsAvailable( f399_arg0 )
end

Cac.GetAttachmentAccuracy = function ( f400_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f400_arg0, AttachmentTable.Cols.Acc )
end

Cac.GetAttachmentDamage = function ( f401_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f401_arg0, AttachmentTable.Cols.Dam )
end

Cac.GetAttachmentRange = function ( f402_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f402_arg0, AttachmentTable.Cols.Rng )
end

Cac.GetAttachmentFireRate = function ( f403_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f403_arg0, AttachmentTable.Cols.Rof )
end

Cac.GetAttachmentMobility = function ( f404_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f404_arg0, AttachmentTable.Cols.Mob )
end

Cac.GetAttachmentHandling = function ( f405_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f405_arg0, AttachmentTable.Cols.Han )
end

Cac.InitAttachmentMap = function ()
	if Cac.AttachmentMap ~= nil then
		return 
	end
	Cac.AttachmentMap = {}
	local f406_local0 = {}
	local f406_local1 = 1
	while true do
		local f406_local2 = Engine.TableLookupByRow( AttachmentMapTable.File, f406_local1, AttachmentMapTable.Cols.WeaponOrType )
		if f406_local2 == "" then
			f406_local2 = AttachmentMapTable.Cols.BaseAttachesStart
			while true do
				local f406_local3 = Engine.TableLookupByRow( AttachmentMapTable.File, 0, f406_local2 )
				if f406_local3 == "" then
					return 
				end
				local f406_local4 = {}
				Cac.AttachmentMap[f406_local3] = f406_local4
				for f406_local5 = 1, #f406_local0, 1 do
					local f406_local8 = Engine.TableLookupByRow( AttachmentMapTable.File, f406_local5, f406_local2 )
					if f406_local8 ~= "" then
						f406_local4[f406_local0[f406_local5]] = f406_local8
					end
				end
				f406_local2 = f406_local2 + 1
			end
		end
		f406_local0[f406_local1] = f406_local2
		f406_local1 = f406_local1 + 1
	end
end

Cac.GetAttachmentBaseRef = function ( f407_arg0, f407_arg1, f407_arg2 )
	Cac.InitAttachmentMap()
	for f407_local3, f407_local4 in pairs( Cac.AttachmentMap ) do
		if Cac.AttachmentMap[f407_local4] ~= nil then
			if Cac.AttachmentMap[f407_local4][f407_arg1] == f407_arg0 then
				return f407_local4
			elseif Cac.AttachmentMap[f407_local4][f407_arg2] == f407_arg0 then
				return f407_local4
			end
		end
	end
	return f407_arg0
end

Cac.GetAttachmentUniqueRef = function ( f408_arg0, f408_arg1, f408_arg2 )
	Cac.InitAttachmentMap()
	if Cac.AttachmentMap[f408_arg0] ~= nil then
		local f408_local0 = Cac.AttachmentMap[f408_arg0][f408_arg1]
		if f408_local0 ~= nil then
			return f408_local0
		end
		local f408_local1 = Cac.AttachmentMap[f408_arg0][f408_arg2]
		if f408_local1 ~= nil then
			return f408_local1
		end
	end
	return f408_arg0
end

Cac.GetAttachmentsByGroup = function ( f409_arg0 )
	local f409_local0 = 0
	local f409_local1 = {}
	local f409_local2 = {}
	while true do
		local f409_local3 = Engine.TableLookupByRow( AttachmentTable.File, f409_local0, AttachmentTable.Cols.Group )
		if f409_local3 == "" then
			return f409_local1
		elseif f409_local3 == f409_arg0 then
			local f409_local4 = Engine.TableLookupByRow( AttachmentTable.File, f409_local0, AttachmentTable.Cols.BaseRef )
			if not f409_local2[f409_local4] then
				f409_local1[#f409_local1 + 1] = f409_local4
				f409_local2[f409_local4] = true
			end
		end
		f409_local0 = f409_local0 + 1
	end
end

Cac.GetAttachmentGroup = function ( f410_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.BaseRef, f410_arg0, AttachmentTable.Cols.Group )
end

Cac.GetPerkSlot = function ( f411_arg0 )
	return Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f411_arg0, PerkTable.Cols.Slot )
end

Cac.GetLootRarity = function ( f412_arg0 )
	local f412_local0 = 0
	f412_local0 = Engine.Inventory_GetItemRarity( f412_arg0 )
	if f412_local0 == nil then
		f412_local0 = 0
	else
		f412_local0 = f412_local0 + 1
	end
	return f412_local0
end

Cac.GetCurrencyRedeemValue = function ( f413_arg0, f413_arg1 )
	local f413_local0 = Engine.Inventory_GetItemRarity( f413_arg0 )
	if f413_local0 >= 0 then
		return Engine.LootConfig_GetCurrencyValueForRarity( f413_local0, f413_arg1 )
	else
		return 0
	end
end

Cac.GetItemRefName = function ( f414_arg0 )
	return Engine.LookupStatsTableColumnForGUID( f414_arg0, StatsTable.Cols.Ref )
end

Cac.GetItemType = function ( f415_arg0 )
	local f415_local0 = Engine.LookupStatsTableColumnForGUID( f415_arg0, StatsTable.Cols.Group )
	if f415_local0 == ItemTypes.Costume then
		return ItemTypes.Costume
	end
	for f415_local4, f415_local5 in pairs( ItemTypes ) do
		if f415_local0 == f415_local5 then
			return f415_local5
		end
	end
	f415_local1 = ItemTypes.Weapon
	if string.sub( f415_local0, 1, string.len( f415_local1 ) ) == f415_local1 then
		return ItemTypes.Weapon
	end
	return nil
end

Cac.IsReinforcement = function ( f416_arg0 )
	local f416_local0 = false
	local f416_local1 = "reinforcement"
	if f416_arg0 then
		if f416_arg0.lootType == ItemTypes.Reinforcement then
			f416_local0 = true
		elseif f416_arg0.lootName and string.sub( f416_arg0.lootName, 1, string.len( f416_local1 ) ) == f416_local1 then
			f416_local0 = true
		end
	end
	return f416_local0
end

Cac.AreAttachmentsCompatible = function ( f417_arg0, f417_arg1 )
	local f417_local0 = Engine.TableLookupGetRowNum( AttachmentComboTable.File, AttachmentComboTable.Cols.Ref, f417_arg1 )
	local f417_local1 = true
	if f417_arg1 ~= "none" and f417_arg0 ~= "none" and Engine.TableLookup( AttachmentComboTable.File, AttachmentComboTable.Cols.Ref, f417_arg0, f417_local0 ) == "no" then
		f417_local1 = false
	end
	return f417_local1
end

Cac.AreGrenadesCompatible = function ( f418_arg0, f418_arg1 )
	if f418_arg0 == f418_arg1 then
		return false
	else
		return true
	end
end

Cac.AreWildcardsCompatible = function ( f419_arg0, f419_arg1 )
	if f419_arg0 == "specialty_wildcard_duallethals" then
		if f419_arg1 == "specialty_wildcard_dualtacticals" then
			return false
		end
	elseif f419_arg0 == "specialty_wildcard_dualtacticals" and (f419_arg1 == "specialty_wildcard_duallethals" or f419_arg1 == "specialty_exo_shoulderlauncher") then
		return false
	end
	return true
end

Cac.AreKillstreakModulesCompatible = function ( f420_arg0, f420_arg1 )
	if f420_arg0 == "none" or f420_arg1 == "none" then
		return true
	elseif f0_local32( f420_arg0 ) ~= f0_local32( f420_arg1 ) then
		return true
	else
		local f420_local0 = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f420_arg0, KillstreakModulesTable.Cols.Slot )
		if f420_local0 == "" then
			return true
		else
			local f420_local1 = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f420_arg1, KillstreakModulesTable.Cols.Slot )
			if f420_local1 == "" then
				return true
			elseif f420_local0 == f420_local1 then
				return false
			else
				return true
			end
		end
	end
end

Cac.ArePerksCompatible = function ( f421_arg0, f421_arg1 )
	if f421_arg0 == "specialty_null" or f421_arg1 == "specialty_null" then
		return true
	elseif f421_arg0 == f421_arg1 then
		return false
	else
		return true
	end
end

Cac.DoesAttachmentAllowReticles = function ( f422_arg0 )
	return Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f422_arg0, AttachmentTable.Cols.Reticles ) == "TRUE"
end

function SendEventIfChanged( f423_arg0, f423_arg1 )
	if f423_arg0.current_state ~= f423_arg1 then
		f423_arg0:processEvent( {
			name = f423_arg1
		} )
		f423_arg0.current_state = f423_arg1
	end
end

function AnimateToStateIfChanged( f424_arg0, f424_arg1, f424_arg2 )
	if f424_arg0.current_state ~= f424_arg1 then
		f424_arg0:animateToState( f424_arg1, f424_arg2 )
		f424_arg0.current_state = f424_arg1
	end
end

Cac.GetLoadout = function ( f425_arg0, f425_arg1 )
	return {
		primary = Cac.GetEquippedWeapon( "Primary", 0, f425_arg0, f425_arg1 ),
		primaryAttachment1 = Cac.GetEquippedWeapon( "Primary_Attachment", 0, f425_arg0, f425_arg1 ),
		primaryAttachment2 = Cac.GetEquippedWeapon( "Primary_Attachment", 1, f425_arg0, f425_arg1 ),
		primaryAttachment3 = Cac.GetEquippedWeapon( "Primary_Attachment", 2, f425_arg0, f425_arg1 ),
		primaryCamo = Cac.GetEquippedWeapon( "Primary_Camo", 0, f425_arg0, f425_arg1 ),
		primaryReticle = Cac.GetEquippedWeapon( "Primary_Reticle", 0, f425_arg0, f425_arg1 ),
		secondary = Cac.GetEquippedWeapon( "Secondary", 0, f425_arg0, f425_arg1 ),
		secondaryAttachment1 = Cac.GetEquippedWeapon( "Secondary_Attachment", 0, f425_arg0, f425_arg1 ),
		secondaryAttachment2 = Cac.GetEquippedWeapon( "Secondary_Attachment", 1, f425_arg0, f425_arg1 ),
		secondaryCamo = Cac.GetEquippedWeapon( "Secondary_Camo", 0, f425_arg0, f425_arg1 ),
		secondaryReticle = Cac.GetEquippedWeapon( "Secondary_Reticle", 0, f425_arg0, f425_arg1 ),
		lethal = Cac.GetEquippedWeapon( "Lethal", 0, f425_arg0, f425_arg1 ),
		lethal2 = Cac.GetEquippedWeapon( "Lethal", 1, f425_arg0, f425_arg1 ),
		tactical = Cac.GetEquippedWeapon( "Tactical", 0, f425_arg0, f425_arg1 ),
		tactical2 = Cac.GetEquippedWeapon( "Tactical", 1, f425_arg0, f425_arg1 ),
		perk1 = Cac.GetEquippedWeapon( "Perk_Slot1", 0, f425_arg0, f425_arg1 ),
		perk2 = Cac.GetEquippedWeapon( "Perk_Slot1", 1, f425_arg0, f425_arg1 ),
		perk3 = Cac.GetEquippedWeapon( "Perk_Slot2", 0, f425_arg0, f425_arg1 ),
		perk4 = Cac.GetEquippedWeapon( "Perk_Slot2", 1, f425_arg0, f425_arg1 ),
		perk5 = Cac.GetEquippedWeapon( "Perk_Slot3", 0, f425_arg0, f425_arg1 ),
		perk6 = Cac.GetEquippedWeapon( "Perk_Slot3", 1, f425_arg0, f425_arg1 ),
		wildcard1 = Cac.GetEquippedWeapon( "Wildcard", 0, f425_arg0, f425_arg1 ),
		wildcard2 = Cac.GetEquippedWeapon( "Wildcard", 1, f425_arg0, f425_arg1 ),
		wildcard3 = Cac.GetEquippedWeapon( "Wildcard", 2, f425_arg0, f425_arg1 ),
		killstreak1 = Cac.GetEquippedWeapon( "Streak", 0, f425_arg0, f425_arg1 ),
		killstreakModule1a = Cac.GetEquippedWeapon( "StreakModules", 0, f425_arg0, f425_arg1, false, 0 ),
		killstreakModule1b = Cac.GetEquippedWeapon( "StreakModules", 0, f425_arg0, f425_arg1, false, 1 ),
		killstreakModule1c = Cac.GetEquippedWeapon( "StreakModules", 0, f425_arg0, f425_arg1, false, 2 ),
		killstreak2 = Cac.GetEquippedWeapon( "Streak", 1, f425_arg0, f425_arg1 ),
		killstreakModule2a = Cac.GetEquippedWeapon( "StreakModules", 1, f425_arg0, f425_arg1, false, 0 ),
		killstreakModule2b = Cac.GetEquippedWeapon( "StreakModules", 1, f425_arg0, f425_arg1, false, 1 ),
		killstreakModule2c = Cac.GetEquippedWeapon( "StreakModules", 1, f425_arg0, f425_arg1, false, 2 ),
		killstreak3 = Cac.GetEquippedWeapon( "Streak", 2, f425_arg0, f425_arg1 ),
		killstreakModule3a = Cac.GetEquippedWeapon( "StreakModules", 2, f425_arg0, f425_arg1, false, 0 ),
		killstreakModule3b = Cac.GetEquippedWeapon( "StreakModules", 2, f425_arg0, f425_arg1, false, 1 ),
		killstreakModule3c = Cac.GetEquippedWeapon( "StreakModules", 2, f425_arg0, f425_arg1, false, 2 ),
		killstreak4 = Cac.GetEquippedWeapon( "Streak", 3, f425_arg0, f425_arg1 ),
		killstreakModule4a = Cac.GetEquippedWeapon( "StreakModules", 3, f425_arg0, f425_arg1, false, 0 ),
		killstreakModule4b = Cac.GetEquippedWeapon( "StreakModules", 3, f425_arg0, f425_arg1, false, 1 ),
		killstreakModule4c = Cac.GetEquippedWeapon( "StreakModules", 3, f425_arg0, f425_arg1, false, 2 )
	}
end

Cac.ConvertLoadoutToIDs = function ( f426_arg0 )
	return {
		primary = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f426_arg0.primary, 0 ),
		primaryAttachment1 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f426_arg0.primaryAttachment1, 0 ),
		primaryAttachment2 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f426_arg0.primaryAttachment2, 0 ),
		primaryAttachment3 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f426_arg0.primaryAttachment3, 0 ),
		primaryCamo = Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f426_arg0.primaryCamo, 0 ),
		secondary = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f426_arg0.secondary, 0 ),
		secondaryAttachment1 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f426_arg0.secondaryAttachment1, 0 ),
		secondaryAttachment2 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f426_arg0.secondaryAttachment2, 0 ),
		secondaryCamo = Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f426_arg0.secondaryCamo, 0 ),
		primaryReticle = Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f426_arg0.primaryReticle, 0 ),
		secondaryReticle = Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f426_arg0.secondaryReticle, 0 ),
		lethal = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.lethal, 0 ),
		lethal2 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.lethal2, 0 ),
		tactical = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.tactical, 0 ),
		tactical2 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.tactical2, 0 ),
		perk1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.perk1, 0 ),
		perk2 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.perk2, 0 ),
		perk3 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.perk3, 0 ),
		perk4 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.perk4, 0 ),
		perk5 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.perk5, 0 ),
		perk6 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.perk6, 0 ),
		wildcard1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.wildcard1, 0 ),
		wildcard2 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.wildcard2, 0 ),
		wildcard3 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f426_arg0.wildcard3, 0 ),
		killstreak1 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f426_arg0.killstreak1, 0 ),
		killstreakModule1a = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule1a, 0 ),
		killstreakModule1b = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule1b, 0 ),
		killstreakModule1c = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule1c, 0 ),
		killstreak2 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f426_arg0.killstreak2, 0 ),
		killstreakModule2a = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule2a, 0 ),
		killstreakModule2b = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule2b, 0 ),
		killstreakModule2c = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule2c, 0 ),
		killstreak3 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f426_arg0.killstreak3, 0 ),
		killstreakModule3a = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule3a, 0 ),
		killstreakModule3b = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule3b, 0 ),
		killstreakModule3c = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule3c, 0 ),
		killstreak4 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f426_arg0.killstreak4, 0 ),
		killstreakModule4a = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule4a, 0 ),
		killstreakModule4b = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule4b, 0 ),
		killstreakModule4c = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f426_arg0.killstreakModule4c, 0 )
	}
end

Cac.BroadcastCurrentClass = function ()
	return Cac.SetVirtualLobbyLoadout( -1, true )
end

Cac.PlayerJoinedEvent = function ( f428_arg0, f428_arg1 )
	if not Engine.GetDvarBool( "virtualLobbyActive" ) then
		return 
	elseif Cac.BroadcastCurrentClass() == true or Cac.playerJoined_num_retries ~= nil and Cac.playerJoined_num_retries <= 0 then
		Cac.playerJoined_num_retries = nil
		Cac.inPlayerJoinedTask = false
		if Cac.playerJoined_timer ~= nil then
			local playerJoined_timer = f428_arg0:getRootParent()
			playerJoined_timer:removeElement( Cac.playerJoined_timer )
			Cac.playerJoined_timer:close()
			Cac.playerJoined_timer = nil
		end
	else
		Cac.inPlayerJoinedTask = true
		if Cac.playerJoined_timer == nil then
			local playerJoined_timer = LUI.UITimer.new( 500, {
				name = "player_joined"
			} )
			playerJoined_timer.id = "PlayerJoinedTimer"
			local f428_local1 = f428_arg0:getRootParent()
			f428_local1:addElement( playerJoined_timer )
			Cac.playerJoined_timer = playerJoined_timer
			
			Cac.playerJoined_num_retries = 10
		else
			Cac.playerJoined_num_retries = Cac.playerJoined_num_retries - 1
		end
	end
end

Cac.RemoveDLCRestrictedCallingCard = function ( f429_arg0 )
	local f429_local0, f429_local1, f429_local2 = Cac.GetItemLockState( f429_arg0, nil, Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Ref, Cao.GetCallingCard( f429_arg0 ), CallingCardTable.Cols.Image ), true )
	if f429_local1 == Cac.ItemLockStatus.DlcRequired then
		Cao.SetCallingCard( f429_arg0, 0 )
	end
end

Cac.RemoveDLCRestrictedLoadoutItem = function ( f430_arg0 )
	local f430_local0 = {}
	local f430_local1 = Cac.GetCustomClassLoc()
	local f430_local2 = Cac.GetSelectedControllerIndex()
	Cac.SetSelectedControllerIndex( f430_arg0 )
	local f430_local3 = Cac.GetCustomClassCount( f430_local1 ) - 1
	for f430_local4 = 0, f430_local3, 1 do
		for f430_local10, f430_local11 in pairs( Cac.EquipmentSlots ) do
			local f430_local12, f430_local13, f430_local14 = Cac.GetItemLockState( f430_arg0, nil, Cac.GetEquippedWeapon( f430_local11.weaponCategory, f430_local11.weaponIndex, f430_local1, f430_local4, false, f430_local11.moduleIndex ) )
			if f430_local13 == Cac.ItemLockStatus.DlcRequired then
				f430_local0[#f430_local0 + 1] = {
					weaponCategory = f430_local11.weaponCategory,
					weaponIndex = f430_local11.weaponIndex,
					moduleIndex = f430_local11.moduleIndex
				}
			end
		end
		for f430_local10, f430_local11 in ipairs( f430_local0 ) do
			f0_local23( f430_local11.weaponCategory, f430_local11.weaponIndex, Cac.NullWeaponNames[f430_local11.weaponCategory], f430_local1, f430_local4, f430_local11.moduleIndex )
		end
	end
	if f430_local2 then
		Cac.SetSelectedControllerIndex( f430_local2 )
	end
end

Cac.SetVirtualLobbyLoadout = function ( f431_arg0, f431_arg1 )
	local f431_local0, f431_local1 = nil
	local f431_local2 = Engine.GetDvarBool( "virtualLobbyActive" )
	local f431_local3 = nil
	local f431_local4 = 2
	local f431_local5 = Engine.GetSystemLink()
	if not f431_local5 then
		f431_local5 = Engine.GetSplitScreen()
		if not f431_local5 then
			f431_local5 = Engine.GetOnlineGame()
		end
	end
	if not Engine.IsCoreMode() then
		return true
	elseif not f431_local5 then
		return true
	elseif Engine.IsPC() then
		f431_local4 = 1
	end
	local f431_local6 = Cac.GetSelectedControllerIndex()
	local f431_local7 = true
	local f431_local8 = 0
	local f431_local9 = Engine.GetMaxControllerCount()
	for f431_local10 = 0, f431_local9 - 1, 1 do
		if Engine.HasActiveLocalClient( f431_local10 ) then
			Cac.RemoveDLCRestrictedLoadoutItem( f431_local10 )
			Cac.RemoveDLCRestrictedCallingCard( f431_local10 )
			if f431_arg0 < 0 or f431_arg0 == f431_local10 then
				Cac.SetSelectedControllerIndex( f431_local10 )
				f431_local0 = Cac.GetLoadout( Cac.GetCustomClassLoc() )
				if f431_local0.primary then
					if f431_local0.primary == "none" then
						
					end
					f431_local1 = Cac.ConvertLoadoutToIDs( f431_local0 )
					f431_local8 = f431_local8 + 1
					if f431_arg1 then
						f431_local7 = Lobby.BroadcastLoadout( f431_local1, f431_local10 ) and f431_local7
					else
						f431_local7 = Lobby.SetVirtualLobbyLoadout( f431_local1, f431_local10 ) and f431_local7
					end
				end
			end
		end
	end
	if f431_local8 == 0 then
		f431_local7 = false
	end
	if f431_local6 then
		Cac.SetSelectedControllerIndex( f431_local6 )
	end
	return f431_local7
end

Cac.NotifyVirtualLobby = function ( f432_arg0, f432_arg1 )
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		if type( f432_arg1 ) == "string" then
			Engine.NotifyServerString( f432_arg0, f432_arg1 )
		else
			Engine.NotifyServer( f432_arg0, f432_arg1 )
		end
	end
end

Cac.SetLoadoutOverloaded = function ( f433_arg0 )
	Cac.loadoutOverloaded = f433_arg0
end

Cac.IsLoadoutOverloaded = function ()
	return Cac.loadoutOverloaded or false
end

Cac.currentFocusedButton = nil
Cac.DepthFromViewZ = function ( f435_arg0, f435_arg1 )
	local f435_local0 = Engine.DepthFromViewZ( f435_arg0, f435_arg1 )
	if f435_local0 == 1 and f435_arg1 > 0 then
		f435_local0 = 1 / 4 * f435_arg1
	end
	return f435_local0
end

