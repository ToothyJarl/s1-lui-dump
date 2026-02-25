FilterDvarName = "ui_lb_filter"
DurationDvarName = "ui_lb_duration"
HardcoreDvarName = "ui_lb_hardcore"
LBVarType = {
	Normal = 1,
	Rank = 2
}
OpLeaderboard = {
	Filters = {
		None = {
			Title = "@LUA_MENU_GHOSTS_LEADERBOARD_ALL_CAPS",
			OptionText = "@LUA_MENU_LB_FILTER_GROUP_ALL",
			Value = "none",
			Key = "None"
		},
		Friends = {
			Title = "@LUA_MENU_GHOSTS_LEADERBOARD_FRIENDS_CAPS",
			OptionText = "@LUA_MENU_LB_FILTER_GROUP_FRIENDS",
			Value = "friends",
			Key = "Friends"
		},
		LobbyMembers = {
			Title = "@LUA_MENU_GHOSTS_LEADERBOARD_LOBBY_CAPS",
			OptionText = "@LUA_MENU_LB_FILTER_GROUP_LOBBY_MEMBERS",
			Value = "lobby_members",
			Key = "LobbyMembers"
		},
		Clan = {
			Title = "@LUA_MENU_GHOSTS_LEADERBOARD_CLAN_CAPS",
			OptionText = "@LUA_MENU_LB_FILTER_GROUP_CLAN",
			Value = "clan",
			Key = "Clan"
		}
	},
	DurationDefs = {
		Alltime = {
			OptionText = "@LUA_MENU_LB_FILTER_DURATION_ALLTIME",
			Duration = "TRK_ALLTIME",
			Key = "Alltime"
		},
		Weekly = {
			OptionText = "@LUA_MENU_LB_FILTER_DURATION_WEEKLY",
			Duration = "TRK_WEEKLY",
			Key = "Weekly"
		},
		Monthly = {
			OptionText = "@LUA_MENU_LB_FILTER_DURATION_MONTHLY",
			Duration = "TRK_MONTHLY",
			Key = "Monthly"
		}
	}
}
DefaultDurationStringkey = OpLeaderboard.DurationDefs.Alltime.Key
OpLeaderboard.CoreModeDefs = {
	Standard = {
		OptionText = "@LUA_MENU_LB_FILTER_COREMODE_STANDARD",
		FileSuffix = "",
		Key = 0
	},
	Hardcore = {
		OptionText = "@LUA_MENU_LB_FILTER_COREMODE_HARDCORE",
		FileSuffix = "_HC",
		Key = 1
	},
	Classic = {
		OptionText = "@LUA_MENU_LB_FILTER_COREMODE_CLASSIC",
		FileSuffix = "_CL",
		Key = 2
	}
}
OpLeaderboard.Boards = {
	NameDataIndex = 3,
	Career = {
		label = "@LUA_MENU_CAREER",
		dynCol = 3,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_AVG_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_GAMES_PLAYED",
				alignment = LUI.Alignment.Left,
				width = 130
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME_PLAYED",
				alignment = LUI.Alignment.Left,
				width = 120
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GB_TOTALXP_AT",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GB_TOTALXP_LT",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GB_TOTALXP_LT",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	TDM = {
		gameType = "war",
		label = "@MPUI_TEAM_DEATHMATCH",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_WEAPPERF_KDR",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_ASSISTS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_WAR",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_WAR",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_WAR",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	FFA = {
		gameType = "dm",
		label = "@MPUI_DEATHMATCH",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_WEAPPERF_KDR",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_WEAPPERF_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_DM",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_DM",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_DM",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	KillConfirmed = {
		gameType = "conf",
		label = "@MPUI_CONF",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_CONFIRMS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DENIES",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_CONF",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_CONF",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_CONF",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	CTF = {
		gameType = "ctf",
		label = "@MPUI_CAPTURE_THE_FLAG",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_CAPTURES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RETURNS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_CTF",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_CTF",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_CTF",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	SearchAndDestroy = {
		gameType = "sd",
		label = "@MPUI_SEARCH_AND_DESTROY",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_PLANTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEFUSES",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_SD",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_SD",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_SD",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	SearchAndRescue = {
		gameType = "sr",
		label = "@LUA_MENU_SR",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_PLANTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEFUSES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RESCUES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 10,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_CONFIRMS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_SR",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_SR",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_SR",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Domination = {
		gameType = "dom",
		label = "@MPUI_DOMINATION",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_CAPTURES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEFENDS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_DOM",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_DOM",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_DOM",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Uplink = {
		gameType = "ball",
		label = "@MPUI_BALL",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_UPLINKS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_BALL",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_BALL",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_BALL",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Momentum = {
		gameType = "twar",
		label = "@MPUI_TWAR",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_CAPTURES",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_TWAR",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_TWAR",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_TWAR",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Hardpoint = {
		gameType = "hp",
		label = "@MPUI_HP",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_CAPTURES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEFENDS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_HP",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_HP",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_HP",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Infected = {
		gameType = "infect",
		label = "@MPUI_INFECT",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_INFECT",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_INFECT",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_INFECT",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	GunGame = {
		gameType = "gun",
		label = "@MPUI_GUN",
		dynCol = 3,
		CoreModeFilterEnabled = true,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Rank,
				text = "@LUA_MENU_LEVEL",
				alignment = LUI.Alignment.Left,
				width = 57
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 95
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEATHS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = DefaultDurationStringkey,
		Durations = {
			Alltime = {
				File = "LB_GM_GUN",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_GUN",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_GUN",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Horde = {
		gameType = "horde",
		label = "@LUA_MENU_CAREER",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@HORDE_OBJECTIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DROPS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			}
		},
		DefaultDurationKey = "LB_GM_HORDE",
		Durations = {
			Alltime = {
				File = "LB_GM_HORDE",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_HORDE",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_HORDE",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	HordeBests = {
		gameType = "horde",
		label = "@HORDE_MATCH",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@HORDE_OBJECTIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DROPS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			}
		},
		DefaultDurationKey = "LB_GM_HORDE_BESTS",
		Durations = {
			Alltime = {
				File = "LB_GM_HORDE_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_HORDE_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_HORDE_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Zombies = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC1_CAREER",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 10,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	ZombiesBests = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC1_MATCH",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = false,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 10,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_BESTS",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Zombies2 = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC2_CAREER",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@ZOMBIES_LB_CIVILIANS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_2",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_2",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_2",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_2",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	ZombiesBests2 = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC2_MATCH",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = false,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@ZOMBIES_LB_CIVILIANS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_2_BESTS",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_2_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_2_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_2_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Zombies3 = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC3_CAREER",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEFUSES",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_3",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_3",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_3",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_3",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	ZombiesBests3 = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC3_MATCH",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = false,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 9,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_DEFUSES",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_3_BESTS",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_3_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_3_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_3_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Zombies4 = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC4_CAREER",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_4",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_4",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_4",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_4",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	ZombiesBests4 = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC4_MATCH",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = false,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_4_BESTS",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_4_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_4_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_4_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	Zombies4X = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC4X_CAREER",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = true,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_4X",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_4X",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_4X",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_4X",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	},
	ZombiesBests4X = {
		gameType = "zombies",
		label = "@ZOMBIES_LB_DLC4X_MATCH",
		dynCol = 2,
		CoreModeFilterEnabled = false,
		DurationFilterEnabled = false,
		leaderboardColumnInfo = {
			{
				dataIndex = 0,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_POSITION",
				alignment = LUI.Alignment.Left,
				width = 90
			},
			{
				dataIndex = 3,
				lbVarType = LBVarType.Normal,
				text = "@PLATFORM_NAME",
				alignment = LUI.Alignment.Left,
				width = 200
			},
			{
				dataIndex = 1,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_SCORE",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 2,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_KILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 4,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_REVIVES",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 5,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_RULES_ROUNDS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 6,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_TIME",
				alignment = LUI.Alignment.Left,
				width = 110
			},
			{
				dataIndex = 7,
				lbVarType = LBVarType.Normal,
				text = "@MPUI_COMBATRECORD_HEADSHOTS",
				alignment = LUI.Alignment.Left,
				width = 100
			},
			{
				dataIndex = 8,
				lbVarType = LBVarType.Normal,
				text = "@LUA_MENU_MELEEKILLS",
				alignment = LUI.Alignment.Left,
				width = 100
			}
		},
		DefaultDurationKey = "LB_GM_ZOMBIES_4X_BESTS",
		Durations = {
			Alltime = {
				File = "LB_GM_ZOMBIES_4X_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Alltime
			},
			Weekly = {
				File = "LB_GM_ZOMBIES_4X_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Weekly
			},
			Monthly = {
				File = "LB_GM_ZOMBIES_4X_BESTS",
				DurationDef = OpLeaderboard.DurationDefs.Monthly
			}
		}
	}
}
OpLeaderboard.CenterPanel = {
	Rect = {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		width = 1150,
		top = 32,
		height = 548
	},
	FilterText = {
		Rect = {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			width = 366,
			top = 0,
			height = 24
		}
	},
	Leaderboard = {
		Rect = {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			width = 1150,
			top = 40,
			height = 502
		},
		Header = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 1150,
				top = 0,
				height = 32
			}
		},
		PlayerLine = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 1150,
				top = 45,
				height = 32
			}
		},
		List = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 1150,
				top = 77,
				height = 430
			},
			RowAndColumnGap = 1,
			NumRowsToDisplay = 13,
			CenterIndex = 7,
			RowInitialXOffset = 2,
			RowTextOffset = 0,
			RowTextHPadding = 4,
			RowSeperatorSkip = 0,
			RowSeperatorHeight = 0,
			RowOffset = 0,
			RowHeight = 32,
			RowVSkip = 25,
			RankIconWidth = 24,
			RankIconHeight = 24,
			RankIconX1 = 4,
			RankIconX2 = 2,
			RankIconY = 3
		},
		Footer = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 1150,
				top = 500,
				height = 40
			},
			Font = CoD.TextSettings.TitleFontSmall,
			TextWidth = 140,
			GapX = 8,
			IconWidth = 32,
			IconHeight = 32
		}
	},
	DebugPanel = {
		Text = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 500,
				top = -90,
				height = 24
			}
		},
		ButtonRenderMode = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 500,
				top = -64,
				height = 36
			}
		}
	}
}
OpLeaderboard.GetLeaderboard = function ( f1_arg0 )
	assert( f1_arg0 )
	return OpLeaderboard.Boards[f1_arg0]
end

OpLeaderboard.GetLabel = function ( f2_arg0 )
	local f2_local0 = OpLeaderboard.GetLeaderboard( f2_arg0 )
	return f2_local0.label
end

OpLeaderboard.GetLeaderboardDefaultDurationKey = function ( f3_arg0 )
	local f3_local0 = OpLeaderboard.GetLeaderboard( f3_arg0 )
	return f3_local0.DefaultDurationKey
end

OpLeaderboard.IsCoreModeFilterEnabled = function ( f4_arg0 )
	local f4_local0 = OpLeaderboard.GetLeaderboard( f4_arg0 )
	return f4_local0.CoreModeFilterEnabled
end

OpLeaderboard.GetDynamicColumnIndex = function ( f5_arg0 )
	local f5_local0 = OpLeaderboard.GetLeaderboard( f5_arg0 )
	return f5_local0.dynCol
end

OpLeaderboard.GetDurationFile = function ( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = OpLeaderboard.GetLeaderboard( f6_arg0 )
	return f6_local0.Durations[f6_arg1].File .. OpLeaderboard.GetCoreModeFileSuffix( f6_arg0, f6_arg2 )
end

OpLeaderboard.GetDurationDef = function ( f7_arg0, f7_arg1 )
	local f7_local0 = OpLeaderboard.GetLeaderboard( f7_arg0 )
	return f7_local0.Durations[f7_arg1].DurationDef
end

OpLeaderboard.IsDurationFilterEnabled = function ( f8_arg0 )
	local f8_local0 = OpLeaderboard.GetLeaderboard( f8_arg0 )
	return f8_local0.DurationFilterEnabled
end

OpLeaderboard.GetFilter = function ( f9_arg0 )
	return OpLeaderboard.Filters[f9_arg0]
end

OpLeaderboard.GetFilterTitle = function ( f10_arg0 )
	local f10_local0 = OpLeaderboard.GetFilter( f10_arg0 )
	return f10_local0.Title
end

OpLeaderboard.GetFilterOptionText = function ( f11_arg0 )
	local f11_local0 = OpLeaderboard.GetFilter( f11_arg0 )
	return f11_local0.OptionText
end

OpLeaderboard.GetFilterValue = function ( f12_arg0 )
	local f12_local0 = OpLeaderboard.GetFilter( f12_arg0 )
	return f12_local0.Value
end

OpLeaderboard.GetCoreModeFilterOptionText = function ( f13_arg0, f13_arg1 )
	if not OpLeaderboard.IsCoreModeFilterEnabled( f13_arg0 ) then
		return ""
	end
	for f13_local3, f13_local4 in pairs( OpLeaderboard.CoreModeDefs ) do
		if f13_arg1 == f13_local4.Key then
			return f13_local4.OptionText
		end
	end
end

OpLeaderboard.GetCoreModeFileSuffix = function ( f14_arg0, f14_arg1 )
	if not OpLeaderboard.IsCoreModeFilterEnabled( f14_arg0 ) then
		return ""
	end
	for f14_local3, f14_local4 in pairs( OpLeaderboard.CoreModeDefs ) do
		if f14_arg1 == f14_local4.Key then
			return f14_local4.FileSuffix
		end
	end
end

if Engine.IsSurvivalMode() then
	OpLeaderboardMenu = {
		menu = 0,
		SelectedIndex = 0,
		Options = {
			{
				categoryId = "Horde",
				categoryImage = "icon_pl_cat_survival"
			},
			{
				categoryId = "HordeBests",
				categoryImage = "icon_pl_cat_survival"
			}
		}
	}
elseif Engine.IsZombiesMode() then
	OpLeaderboardMenu = {
		menu = 0,
		SelectedIndex = 0,
		Options = {
			{
				categoryId = "Zombies",
				categoryImage = "icon_pl_cat_zombies"
			},
			{
				categoryId = "ZombiesBests",
				categoryImage = "icon_pl_cat_zombies"
			},
			{
				categoryId = "Zombies2",
				categoryImage = "icon_pl_cat_zombies_brg",
				dlcReleaseReq = 2
			},
			{
				categoryId = "ZombiesBests2",
				categoryImage = "icon_pl_cat_zombies_brg",
				dlcReleaseReq = 2
			},
			{
				categoryId = "Zombies3",
				categoryImage = "icon_pl_cat_zombies_ark",
				dlcReleaseReq = 3
			},
			{
				categoryId = "ZombiesBests3",
				categoryImage = "icon_pl_cat_zombies_ark",
				dlcReleaseReq = 3
			},
			{
				categoryId = "Zombies4",
				categoryImage = "icon_pl_cat_zombies_h2o",
				dlcReleaseReq = 4
			},
			{
				categoryId = "ZombiesBests4",
				categoryImage = "icon_pl_cat_zombies_h2o",
				dlcReleaseReq = 4
			},
			{
				categoryId = "Zombies4X",
				categoryImage = "icon_pl_cat_zombies_h2o",
				dlcReleaseReq = 4
			},
			{
				categoryId = "ZombiesBests4X",
				categoryImage = "icon_pl_cat_zombies_h2o",
				dlcReleaseReq = 4
			}
		}
	}
else
	OpLeaderboardMenu = {
		menu = 0,
		SelectedIndex = 0,
		Options = {
			{
				categoryId = "Career",
				categoryImage = "icon_pl_cat_exo"
			},
			{
				categoryId = "TDM",
				categoryImage = "icon_pl_exo_team_deathmatch"
			},
			{
				categoryId = "FFA",
				categoryImage = "icon_pl_exo_free_for_all"
			},
			{
				categoryId = "KillConfirmed",
				categoryImage = "icon_pl_exo_kill_confirmed"
			},
			{
				categoryId = "CTF",
				categoryImage = "icon_pl_exo_capture_the_flag"
			},
			{
				categoryId = "Uplink",
				categoryImage = "icon_pl_exo_uplink"
			},
			{
				categoryId = "Momentum",
				categoryImage = "icon_pl_exo_momentum"
			},
			{
				categoryId = "SearchAndDestroy",
				categoryImage = "icon_pl_exo_search_and_destroy"
			},
			{
				categoryId = "SearchAndRescue",
				categoryImage = "icon_pl_exo_search_and_rescue"
			},
			{
				categoryId = "Domination",
				categoryImage = "icon_pl_exo_domination"
			},
			{
				categoryId = "Hardpoint",
				categoryImage = "icon_pl_exo_hardpoint"
			},
			{
				categoryId = "Infected",
				categoryImage = "icon_pl_exo_infected"
			},
			{
				categoryId = "GunGame",
				categoryImage = "icon_pl_exo_gun_game"
			}
		}
	}
end
OpLeaderboardDataController = {
	filterType = "None",
	durationKey = DefaultDurationStringkey,
	coreMode = OpLeaderboard.CoreModeDefs.Standard.Key,
	GetScoped = function ( f15_arg0 )
		local f15_local0 = nil
		if buttonIn then
			f15_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f15_arg0 )
		else
			f15_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "OpLeaderboardInfo" )
		end
		return f15_local0
	end,
	OnMenuCreate = function ( f16_arg0, f16_arg1 )
		
	end,
	OnMenuClose = function ( f17_arg0, f17_arg1 )
		
	end,
	ChangeFilterAndDuration = function ( f18_arg0, f18_arg1, f18_arg2 )
		local f18_local0 = OpLeaderboardDataController.GetScoped()
		OpLeaderboardDataController.filterType = f18_arg0
		OpLeaderboardDataController.durationKey = f18_arg1
		OpLeaderboardDataController.coreMode = f18_arg2
		OpLeaderboardDataController.Init( f18_local0.categoryId )
		OpLeaderboardDataController.Fetch()
	end,
	Init = function ( f19_arg0 )
		local f19_local0 = OpLeaderboardDataController.GetScoped()
		local f19_local1 = OpLeaderboard.GetLeaderboard( f19_arg0 )
		local f19_local2 = OpLeaderboardMenu.controllerIndex
		local f19_local3 = OpLeaderboardDataController.filterType
		local f19_local4 = OpLeaderboardDataController.durationKey
		local f19_local5 = OpLeaderboardDataController.coreMode
		if FilterDvarName ~= nil and Engine.GetDvarString( FilterDvarName ) ~= nil then
			f19_local3 = Engine.GetDvarString( FilterDvarName )
		end
		if nil ~= DurationDvarName and nil ~= Engine.GetDvarString( DurationDvarName ) then
			f19_local4 = Engine.GetDvarString( DurationDvarName )
		end
		if nil ~= HardcoreDvarName and nil ~= Engine.GetDvarString( HardcoreDvarName ) then
			f19_local5 = Engine.GetDvarInt( HardcoreDvarName )
		end
		local f19_local6 = OpLeaderboard.GetDurationDef( f19_arg0, f19_local4 )
		local f19_local7 = OpLeaderboard.GetDurationFile( f19_arg0, f19_local4, f19_local5 )
		f19_local0.controller = f19_local2
		f19_local0.categoryId = f19_arg0
		f19_local0.filterType = f19_local3
		f19_local0.durationKey = f19_local4
		f19_local0.coreMode = f19_local5
		f19_local0.durationDef = f19_local6
		f19_local0.file = f19_local7
		f19_local0.initialFetch = true
		f19_local0.readDelayFail = false
		f19_local0.readDelayTime = 0
		f19_local0.gotLeaderboardData = false
		f19_local0.columnInfo = {}
		for f19_local11, f19_local12 in ipairs( f19_local1.leaderboardColumnInfo ) do
			f19_local0.columnInfo[#f19_local0.columnInfo + 1] = f19_local12
		end
		f19_local0.leaderboardPageTop = 0
		f19_local0.leaderboardPageRow = 1
	end,
	Fetch = function ()
		local f20_local0 = OpLeaderboardDataController.GetScoped()
		OpLeaderboardDataController.FixCoords( f20_local0 )
		f20_local0.readDelayFail = false
		f20_local0.readDelayTime = 0
		f20_local0.gotLeaderboardData = false
		Engine.SetDvarInt( "lb_maxrows", OpLeaderboard.CenterPanel.Leaderboard.List.NumRowsToDisplay * 3 )
		local f20_local1 = f20_local0.durationDef
		local f20_local2 = f20_local0.file
		Leaderboards.Clear()
		Leaderboards.Open( f20_local2, f20_local1.Duration )
		Leaderboards.Refresh()
		Engine.SetDvarString( "lb_filter", OpLeaderboard.GetFilterValue( f20_local0.filterType ) )
		Leaderboards.UpdateLeaderboard( f20_local0.controller, f20_local0.leaderboardPageTop + f20_local0.leaderboardPageRow - 1 )
	end,
	SelectPrev = function ()
		OpLeaderboardDataController.SelectDelta( -1 )
	end,
	SelectNext = function ()
		OpLeaderboardDataController.SelectDelta( 1 )
	end,
	SelectPagePrev = function ()
		OpLeaderboardDataController.SelectDelta( -OpLeaderboard.CenterPanel.Leaderboard.List.NumRowsToDisplay )
	end,
	SelectPageNext = function ()
		OpLeaderboardDataController.SelectDelta( OpLeaderboard.CenterPanel.Leaderboard.List.NumRowsToDisplay )
	end,
	SelectRow = function ( f25_arg0 )
		local f25_local0 = OpLeaderboardDataController.GetScoped()
		f25_local0.leaderboardPageRow = f25_arg0
		OpLeaderboardDataController.SelectDelta( 0 )
	end,
	FixCoords = function ( f26_arg0 )
		if not Leaderboards.IsUpdating() and f26_arg0.gotLeaderboardData == true then
			local f26_local0 = Leaderboards.GetPlayerCount()
			local f26_local1 = f26_arg0.leaderboardPageTop
			local f26_local2 = f26_arg0.leaderboardPageRow
			local f26_local3 = OpLeaderboard.CenterPanel.Leaderboard.List.NumRowsToDisplay
			local f26_local4 = OpLeaderboard.CenterPanel.Leaderboard.List.CenterIndex
			local f26_local5 = true
			if Leaderboards.GetPlayerCount() <= OpLeaderboard.CenterPanel.Leaderboard.List.NumRowsToDisplay then
				f26_local5 = false
			end
			local f26_local6 = true
			if f26_local5 == true then
				local f26_local7 = f26_local1 + f26_local2
				if f26_local0 < f26_local7 then
					f26_local7 = f26_local0
				elseif f26_local7 < 1 then
					f26_local7 = 1
				end
				f26_local1 = f26_local7 - f26_local4
				f26_local2 = f26_local7 - f26_local1
				if f26_local6 == true then
					if f26_local3 <= f26_local0 and f26_local0 - f26_local4 < f26_local7 then
						f26_local1 = f26_local0 - f26_local3
						f26_local2 = f26_local7 - f26_local1
						while f26_local1 < 0 do
							f26_local1 = f26_local1 + 1
							f26_local2 = f26_local2 - 1
						end
					end
				end
			else
				while f26_local3 < f26_local2 do
					f26_local2 = f26_local2 - f26_local3
					f26_local1 = f26_local1 + f26_local3
				end
				while f26_local2 < 1 do
					f26_local2 = f26_local2 + f26_local3
					f26_local1 = f26_local1 - f26_local3
				end
				if f26_local1 < 0 or f26_local0 < 1 then
					f26_local1 = 0
					f26_local2 = 1
				elseif f26_local0 < f26_local1 + f26_local2 then
					f26_local1 = 0
					f26_local2 = f26_local0
					while f26_local3 < f26_local2 do
						f26_local1 = f26_local1 + f26_local3
						f26_local2 = f26_local2 - f26_local3
					end
				end
			end
			f26_arg0.leaderboardPageTop = f26_local1
			f26_arg0.leaderboardPageRow = f26_local2
		end
	end,
	SelectDelta = function ( f27_arg0 )
		local f27_local0 = OpLeaderboardDataController.GetScoped()
		f27_local0.leaderboardPageRow = f27_local0.leaderboardPageRow + f27_arg0
		OpLeaderboardDataController.FixCoords( f27_local0 )
		Leaderboards.UpdateCurrentIndex( f27_local0.controller, f27_local0.leaderboardPageTop + f27_local0.leaderboardPageRow - 1 )
		if OpLeaderboardDataController.uiitemList and OpLeaderboardMenu.menu.list:getFirstInFocus() ~= nil then
			OpLeaderboardDataController.uiitemList:processEvent( {
				name = "lose_focus"
			} )
		end
		local f27_local1 = OpLeaderboardDataController.uiitemList:getFirstDescendentById( "opleaderboard_row_button_" .. tostring( f27_local0.leaderboardPageRow ) )
		local f27_local2 = OpLeaderboardDataController.uiitemList:getFirstInFocus()
		if f27_local2 and f27_local1 ~= f27_local2 then
			f27_local2:processEvent( {
				name = "lose_focus"
			} )
		end
		if f27_local1 and f27_local1 ~= f27_local2 then
			f27_local1:processEvent( {
				name = "gain_focus"
			} )
		end
		if OpLeaderboardDataController.uiitemPanel then
			OpLeaderboardDataController.uiitemPanel:processEvent( {
				name = "opleaderboard_selection_changed",
				dispatchChildren = true
			} )
			OpLeaderboardDataController.uiitemPanel:processEvent( {
				name = "opleaderboard_update_elements",
				dispatchChildren = true
			} )
		end
	end,
	SelectByItem = function ( f28_arg0 )
		local f28_local0 = tonumber( string.sub( f28_arg0.id, 26 ) )
		local f28_local1 = OpLeaderboardDataController.GetScoped()
		f28_local1.leaderboardPageRow = f28_local0
		OpLeaderboardDataController.FixCoords( f28_local1 )
		Leaderboards.UpdateCurrentIndex( f28_local1.controller, f28_local1.leaderboardPageTop + f28_local1.leaderboardPageRow - 1 )
		if OpLeaderboardDataController.uiitemList and OpLeaderboardMenu.menu.list:getFirstInFocus() ~= nil then
			OpLeaderboardDataController.uiitemList:processEvent( {
				name = "lose_focus"
			} )
		end
		local f28_local2 = OpLeaderboardDataController.uiitemList:getFirstDescendentById( "opleaderboard_row_button_" .. tostring( f28_local1.leaderboardPageRow ) )
		local f28_local3 = OpLeaderboardDataController.uiitemList:getFirstInFocus()
		if f28_local3 and f28_local2 ~= f28_local3 then
			f28_local3:processEvent( {
				name = "lose_focus"
			} )
		end
		if f28_local2 and f28_local2 ~= f28_local3 then
			f28_local2:processEvent( {
				name = "gain_focus"
			} )
		end
		if OpLeaderboardDataController.uiitemPanel then
			OpLeaderboardDataController.uiitemPanel:processEvent( {
				name = "opleaderboard_selection_changed",
				dispatchChildren = true
			} )
			OpLeaderboardDataController.uiitemPanel:processEvent( {
				name = "opleaderboard_update_elements",
				dispatchChildren = true
			} )
		end
	end
}
