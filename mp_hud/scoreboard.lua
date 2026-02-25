local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0 )
	local f1_local0
	if f1_arg0 ~= Game.GetPlayerClientnum() then
		f1_local0 = Game.CanChangePlayerMute( f1_arg0 )
	else
		f1_local0 = false
	end
	return f1_local0
end

f0_local1 = function ( f2_arg0 )
	if not f2_arg0 or not CoD.TextSettings.TitleFontTinyBold then
		local f2_local0 = ScoreboardShared.CellFont
	end
	if Engine.UsingSplitscreenUpscaling() and Engine.IsCoreMode() then
		local f2_local0 = CoD.TextSettings.BodyFont
	end
	return f2_local0
end

f0_local2 = function ( f3_arg0, f3_arg1, f3_arg2 )
	local f3_local0 = f0_local1( f3_arg0 )
	local f3_local1 = 50
	local f3_local2 = Game.GetNumPlayersOnTeam( f3_arg1 )
	for f3_local3 = 1, f3_local2, 1 do
		local f3_local6 = GameX.GetPlayerScoreInfoAtRankForGameMode( f3_arg1, f3_local3, GameX.GetGameMode() )
		local f3_local7, f3_local8, f3_local9, f3_local10 = GetTextDimensions( f3_local6.name, f3_local0.Font, f3_local0.Height )
		if f3_local1 < f3_local9 then
			f3_local1 = f3_local9
		end
	end
	if GameX.GetGameMode() ~= "horde" and GameX.GetGameMode() ~= "zombies" and f3_arg1 ~= Teams.free then
		local f3_local3 = Game.GetNumPlayersOnTeam( f3_arg2 )
		for f3_local4 = 1, f3_local3, 1 do
			local f3_local7 = GameX.GetPlayerScoreInfoAtRankForGameMode( f3_arg2, f3_local4, GameX.GetGameMode() )
			local f3_local8, f3_local9, f3_local10, f3_local12 = GetTextDimensions( f3_local7.name, f3_local0.Font, f3_local0.Height )
			if f3_local1 < f3_local10 then
				f3_local1 = f3_local10
			end
		end
	end
	return f3_local1
end

maxPlayersOnTeam = GetTeamLimitForMaxPlayers( GetPartyMaxPlayers() )
function baseWidth( f4_arg0 )
	if f4_arg0 then
		return 30
	elseif Engine.UsingSplitscreenUpscaling() and Engine.IsCoreMode() then
		return 500
	elseif Engine.IsZombiesMode() then
		return 270
	else
		return 440
	end
end

function teamHeaderHeight( f5_arg0 )
	if Engine.IsZombiesMode() then
		return 32
	else
		local f5_local0
		if f5_arg0 then
			f5_local0 = 17
			if not f5_local0 then
			
			else
				return f5_local0
			end
		end
	end
	f5_local0 = 35
end

function rowHeight( f6_arg0 )
	if Engine.IsZombiesMode() then
		return 45
	else
		local f6_local0
		if f6_arg0 then
			f6_local0 = 22
			if not f6_local0 then
			
			else
				return f6_local0
			end
		end
	end
	f6_local0 = 28
end

function teamSpacing( f7_arg0 )
	local f7_local0
	if f7_arg0 then
		f7_local0 = 8
		if not f7_local0 then
		
		else
			return f7_local0
		end
	end
	f7_local0 = 0
end

teamEmblems = {
	[Teams.allies] = "s1_ui_icon_logo_sentinel",
	[Teams.axis] = "s1_ui_icon_logo_atlas"
}
practiceRoundStatsListWidth = 588
practiceRoundStatItemHeight = 28
practiceRoundNumStats = 7
practiceRoundStatsListHeight = practiceRoundStatItemHeight * (practiceRoundNumStats + 1)
practiceRoundStatsCol1Width = 360
practiceRoundStatsCol2Width = 106
practiceRoundStatsCol3Width = practiceRoundStatsListWidth - practiceRoundStatsCol1Width - practiceRoundStatsCol2Width
practiceRoundMessageFont = CoD.TextSettings.TitleFontMedium
scoreColumns = {
	kd = {
		width = 65,
		title = "LUA_MENU_KD",
		getter = function ( f8_arg0 )
			return f8_arg0.kills .. "  /  " .. f8_arg0.deaths
		end
	},
	kd_comp = {
		width = 40,
		title = "LUA_MENU_KD_COMPACT",
		getter = function ( f9_arg0 )
			return f9_arg0.kills .. "/" .. f9_arg0.deaths
		end
	},
	kda = {
		width = 65,
		title = "LUA_MENU_KDA",
		getter = function ( f10_arg0 )
			return f10_arg0.kills .. "  /  " .. f10_arg0.deaths .. "  /  " .. f10_arg0.assists
		end
	},
	kdr = {
		width = 70,
		title = "LUA_MENU_KD_RATIO",
		getter = function ( f11_arg0 )
			return string.format( "%01.2f", f11_arg0.kills / math.max( 1, f11_arg0.deaths ) )
		end
	},
	kills = {
		width = 70,
		title = "LUA_MENU_KILLS",
		getter = function ( f12_arg0 )
			return tostring( f12_arg0.kills )
		end
	},
	deaths = {
		width = 70,
		title = "LUA_MENU_DEATHS",
		getter = function ( f13_arg0 )
			return tostring( f13_arg0.deaths )
		end
	},
	assists = {
		width = 70,
		title = "LUA_MENU_ASSISTS",
		getter = function ( f14_arg0 )
			return tostring( f14_arg0.assists )
		end
	},
	score = {
		width = 70,
		title = "LUA_MENU_SCORE",
		getter = function ( f15_arg0 )
			return tostring( f15_arg0.score )
		end
	},
	score_comp = {
		width = 40,
		title = "LUA_MENU_SCORE",
		getter = function ( f16_arg0 )
			return tostring( f16_arg0.score )
		end
	},
	score_ffa = {
		width = 70,
		title = "LUA_MENU_SCORE",
		getter = function ( f17_arg0 )
			return tostring( f17_arg0.extrascore0 )
		end
	},
	captures = {
		width = 90,
		title = "LUA_MENU_CAPTURES",
		getter = function ( f18_arg0 )
			return tostring( f18_arg0.extrascore0 )
		end
	},
	ctfCaptures_comp = {
		width = 25,
		top = 1,
		titleImage = "icon_esports_stats_ctf",
		getter = function ( f19_arg0 )
			return tostring( f19_arg0.extrascore0 )
		end
	},
	hpCaptures_comp = {
		width = 25,
		left = -1,
		titleImage = "icon_esports_stats_hardpoint",
		getter = function ( f20_arg0 )
			return tostring( f20_arg0.extrascore0 )
		end
	},
	captures_comp = {
		width = 40,
		title = "LUA_MENU_CAPTURES_COMP",
		getter = function ( f21_arg0 )
			return tostring( f21_arg0.extrascore0 )
		end
	},
	defends = {
		width = 90,
		title = "LUA_MENU_DEFENDS",
		getter = function ( f22_arg0 )
			return tostring( f22_arg0.extrascore1 )
		end
	},
	defends_comp = {
		width = 40,
		title = "LUA_MENU_DEFENDS_COMP",
		getter = function ( f23_arg0 )
			return tostring( f23_arg0.extrascore1 )
		end
	},
	returns = {
		width = 90,
		title = "LUA_MENU_RETURNS",
		getter = function ( f24_arg0 )
			return tostring( f24_arg0.assists )
		end
	},
	returns_comp = {
		width = 40,
		title = "LUA_MENU_RETURNS_COMP",
		getter = function ( f25_arg0 )
			return tostring( f25_arg0.assists )
		end
	},
	rescues = {
		width = 90,
		title = "LUA_MENU_RESCUES",
		getter = function ( f26_arg0 )
			return tostring( f26_arg0.assists )
		end
	},
	rescues_comp = {
		width = 65,
		title = "LUA_MENU_RESCUES",
		getter = function ( f27_arg0 )
			return tostring( f27_arg0.assists )
		end
	},
	plants = {
		width = 90,
		title = "LUA_MENU_PLANTS",
		getter = function ( f28_arg0 )
			return tostring( f28_arg0.extrascore0 )
		end
	},
	plants_comp = {
		width = 25,
		titleImage = "icon_esports_stats_bomb",
		getter = function ( f29_arg0 )
			return tostring( f29_arg0.extrascore0 )
		end
	},
	defuses = {
		width = 90,
		title = "LUA_MENU_DEFUSES",
		getter = function ( f30_arg0 )
			return tostring( f30_arg0.extrascore1 )
		end
	},
	defuses_comp = {
		width = 65,
		title = "LUA_MENU_DEFUSES",
		getter = function ( f31_arg0 )
			return tostring( f31_arg0.extrascore1 )
		end
	},
	time = {
		width = 90,
		title = "LUA_MENU_TIME",
		getter = function ( f32_arg0 )
			return tostring( f32_arg0.extrascore0 )
		end
	},
	confirms = {
		width = 90,
		title = "LUA_MENU_CONFIRMS",
		getter = function ( f33_arg0 )
			return tostring( f33_arg0.extrascore0 )
		end
	},
	denies = {
		width = 90,
		title = "LUA_MENU_DENIES",
		getter = function ( f34_arg0 )
			return tostring( f34_arg0.extrascore1 )
		end
	},
	gunScore = {
		width = 70,
		title = "LUA_MENU_SCORE",
		getter = function ( f35_arg0 )
			return tostring( f35_arg0.extrascore0 )
		end
	},
	stabs = {
		width = 90,
		title = "LUA_MENU_STABS",
		getter = function ( f36_arg0 )
			return tostring( f36_arg0.assists )
		end
	},
	setbacks = {
		width = 90,
		title = "LUA_MENU_SETBACKS",
		getter = function ( f37_arg0 )
			return tostring( f37_arg0.extrascore1 )
		end
	},
	ping = {
		width = Engine.IsZombiesMode() and 90 or 60,
		title = "LUA_MENU_PING",
		factory = function ( f38_arg0 )
			return pingMeter( f38_arg0 )
		end,
		update = function ( f39_arg0, f39_arg1 )
			assert( f39_arg1.ping )
			f39_arg0:processEvent( {
				name = "refresh_ping",
				ping = f39_arg1.ping
			} )
		end
	},
	ballScore = {
		width = 90,
		title = "LUA_MENU_UPLINKS",
		getter = function ( f40_arg0 )
			return tostring( f40_arg0.extrascore0 )
		end
	},
	ballScore_comp = {
		width = 25,
		left = -0.5,
		titleImage = "icon_esports_stats_uplink",
		getter = function ( f41_arg0 )
			return tostring( f41_arg0.extrascore0 )
		end
	},
	horde_score = {
		width = 70,
		title = "LUA_MENU_SCORE",
		getter = function ( f42_arg0 )
			return tostring( f42_arg0.score * 512 + 511 - f42_arg0.deaths )
		end
	},
	horde_kills = {
		width = 70,
		title = "LUA_MENU_KILLS",
		getter = function ( f43_arg0 )
			return tostring( f43_arg0.kills )
		end
	},
	support_drops = {
		width = 70,
		title = "LUA_MENU_DROPS",
		getter = function ( f44_arg0 )
			return tostring( f44_arg0.extrascore0 )
		end
	},
	revives = {
		width = 70,
		title = "LUA_MENU_REVIVES",
		getter = function ( f45_arg0 )
			return tostring( f45_arg0.assists * 128 + f45_arg0.extrascore1 )
		end
	},
	killstreak = {
		width = 70,
		title = "LUA_MENU_STREAK",
		getter = function ( f46_arg0 )
			return tostring( f46_arg0.killstreakCount )
		end
	},
	killstreak_comp = {
		width = 25,
		titleImage = "icon_esports_stats_streak",
		getter = function ( f47_arg0 )
			return tostring( f47_arg0.killstreakCount )
		end
	},
	zm_kills = {
		width = 90,
		title = "LUA_MENU_KILLS",
		getter = function ( f48_arg0 )
			return tostring( f48_arg0.kills )
		end
	},
	zm_revives = {
		width = 90,
		title = "LUA_MENU_REVIVES",
		getter = function ( f49_arg0 )
			return tostring( f49_arg0.assists )
		end
	},
	zm_score = {
		width = 90,
		title = "LUA_MENU_SCORE",
		getter = function ( f50_arg0 )
			return tostring( f50_arg0.deaths * 65536 + f50_arg0.extrascore0 )
		end
	}
}
function getColumnsForCurrentGameMode( f51_arg0 )
	local f51_local0 = GameX.GetGameMode()
	local f51_local1 = {}
	local f51_local2 = {
		ffa = {
			"score_ffa",
			"kills",
			"deaths"
		},
		ffa_compact = {
			"score_ffa",
			"kd"
		},
		war = {
			"score",
			"kills",
			"deaths",
			"assists"
		},
		war_compact = {
			"score",
			"kda"
		},
		conf = {
			"score",
			"kills",
			"deaths",
			"confirms",
			"denies"
		},
		conf_compact = {
			"score",
			"kd",
			"confirms",
			"denies"
		},
		ctf = {
			"score",
			"kills",
			"deaths",
			"captures",
			"defends",
			"returns"
		},
		ctf_compact = {
			"ctfCaptures_comp",
			"kd_comp",
			"killstreak_comp"
		},
		dom = {
			"score",
			"kills",
			"deaths",
			"captures",
			"defends"
		},
		dom_compact = {
			"score",
			"kd",
			"captures",
			"defends"
		},
		hp = {
			"score",
			"kills",
			"deaths",
			"captures",
			"defends"
		},
		hp_compact = {
			"hpCaptures_comp",
			"kd_comp",
			"killstreak_comp"
		},
		sd = {
			"score",
			"kills",
			"deaths",
			"plants",
			"defuses"
		},
		sd_compact = {
			"plants_comp",
			"kd_comp",
			"killstreak_comp"
		},
		sr = {
			"score",
			"kills",
			"deaths",
			"plants",
			"defuses",
			"rescues"
		},
		sr_compact = {
			"score_comp",
			"kd_comp",
			"plants_comp",
			"defuses_comp",
			"rescues_comp"
		},
		infect = {
			"score",
			"kills",
			"deaths",
			"time"
		},
		infect_compact = {
			"score",
			"kd",
			"time"
		},
		gun = {
			"gunScore",
			"kills",
			"deaths",
			"stabs",
			"setbacks"
		},
		gun_compact = {
			"gunScore",
			"kd",
			"stabs",
			"setbacks"
		},
		ball = {
			"score",
			"kills",
			"deaths",
			"ballScore"
		},
		ball_compact = {
			"ballScore_comp",
			"kd_comp",
			"killstreak_comp"
		},
		twar = {
			"score",
			"kills",
			"deaths",
			"captures"
		},
		twar_compact = {
			"score",
			"kd",
			"captures"
		},
		horde = {
			"horde_score",
			"horde_kills",
			"support_drops",
			"revives"
		},
		horde_compact = {
			"horde_score",
			"horde_kills",
			"support_drops",
			"revives"
		},
		zombies = {
			"zm_kills",
			"zm_revives",
			"zm_score"
		},
		zombies_compact = {
			"zm_kills",
			"zm_revives",
			"zm_score"
		}
	}
	if f51_arg0 then
		f51_local0 = f51_local0 .. "_compact"
	end
	local f51_local3 = f51_local2.ffa
	if f51_local2[f51_local0] then
		f51_local3 = f51_local2[f51_local0]
	end
	for f51_local7, f51_local8 in ipairs( f51_local3 ) do
		assert( scoreColumns[f51_local8] )
		table.insert( f51_local1, scoreColumns[f51_local8] )
	end
	if IsOnlineMatch() and not f51_arg0 and not Engine.IsZombiesMode() then
		assert( scoreColumns.ping )
		table.insert( f51_local1, scoreColumns.ping )
	end
	return f51_local1
end

function scoreboardMeasurements( f52_arg0, f52_arg1 )
	local f52_local0, f52_local1, f52_local2, f52_local3, f52_local4 = nil
	if GameX.IsPracticeRound() then
		local f52_local5 = 0
		local f52_local6 = 0
		local f52_local7 = 0
		local f52_local8 = practiceRoundStatsListHeight + practiceRoundMessageFont.Height
		f52_local4 = 0
		f52_local3 = f52_local8
		f52_local2 = f52_local7
		f52_local1 = f52_local6
		f52_local0 = f52_local5
	else
		f52_local0 = Game.GetNumPlayersOnTeam( f52_arg0 )
		local f52_local5 = assert
		local f52_local6
		if f52_local0 > 2 * maxPlayersOnTeam or f52_local0 < 0 then
			f52_local6 = false
		else
			f52_local6 = true
		end
		f52_local5( f52_local6 )
		f52_local1 = teamHeaderHeight( f52_arg1 ) + f52_local0 * rowHeight( f52_arg1 )
		f52_local2 = 0
		if f52_arg0 == Teams.allies or f52_arg0 == Teams.axis then
			if f52_arg0 == Teams.allies then
				f52_local5 = Teams.axis
				if not f52_local5 then
				
				else
					f52_local2 = teamHeaderHeight( f52_arg1 ) + Game.GetNumPlayersOnTeam( f52_local5 ) * rowHeight( f52_arg1 )
				end
			end
			f52_local5 = Teams.allies
		end
		if MLG.IsMLGSpectator() then
			local f52_local9 = 17
		end
		f52_local4 = f52_local9 or 0
		f52_local3 = f52_local1 + teamSpacing( f52_arg1 ) + f52_local2
	end
	return f52_local0, f52_local1, f52_local2, f52_local3, f52_local4
end

scoreboardRow_objective_ctf_AnimationStateHandlers = {
	objective_1 = function ( f53_arg0, f53_arg1, f53_arg2, f53_arg3, f53_arg4, f53_arg5, f53_arg6 )
		if f53_arg3 then
			local f53_local0 = f53_arg0
			local f53_local1 = f53_arg0.registerAnimationState
			local f53_local2 = "objective_state"
			local f53_local3 = {
				material = RegisterMaterial( "icon_esports_stats_ctf" )
			}
			local f53_local4 = CoD.GetAtlasColor()
			f53_local3.leftAnchor = false
			f53_local3.rightAnchor = false
			f53_local3.left = -f53_arg5.Height - 2
			f53_local3.width = f53_arg5.Height * 2
			f53_local3.topAnchor = false
			f53_local3.bottomAnchor = false
			f53_local3.top = -f53_arg5.Height + 1
			f53_local3.height = f53_arg5.Height * 2
			f53_local3[1] = f53_local4
			f53_local1( f53_local0, f53_local2, f53_local3 )
		else
			local f53_local0 = f53_arg0
			local f53_local1 = f53_arg0.registerAnimationState
			local f53_local2 = "objective_state"
			local f53_local3 = {
				material = RegisterMaterial( "icon_esports_stats_ctf" )
			}
			local f53_local4 = CoD.GetAtlasColor()
			f53_local3.topAnchor = false
			f53_local3.bottomAnchor = false
			f53_local3.top = -f53_arg5.Height + 3.5
			f53_local3.height = f53_arg5.Height * 2
			f53_local3[1] = f53_local4
			f53_local1( f53_local0, f53_local2, f53_local3 )
		end
	end,
	objective_2 = function ( f54_arg0, f54_arg1, f54_arg2, f54_arg3, f54_arg4, f54_arg5, f54_arg6 )
		if f54_arg3 then
			local f54_local0 = f54_arg0
			local f54_local1 = f54_arg0.registerAnimationState
			local f54_local2 = "objective_state"
			local f54_local3 = {
				material = RegisterMaterial( "icon_esports_stats_ctf" )
			}
			local f54_local4 = CoD.GetSentinelColor()
			f54_local3.leftAnchor = false
			f54_local3.rightAnchor = false
			f54_local3.left = -f54_arg5.Height - 2
			f54_local3.width = f54_arg5.Height * 2
			f54_local3.topAnchor = false
			f54_local3.bottomAnchor = false
			f54_local3.top = -f54_arg5.Height + 1
			f54_local3.height = f54_arg5.Height * 2
			f54_local3[1] = f54_local4
			f54_local1( f54_local0, f54_local2, f54_local3 )
		else
			local f54_local0 = f54_arg0
			local f54_local1 = f54_arg0.registerAnimationState
			local f54_local2 = "objective_state"
			local f54_local3 = {
				material = RegisterMaterial( "icon_esports_stats_ctf" )
			}
			local f54_local4 = CoD.GetSentinelColor()
			f54_local3.topAnchor = false
			f54_local3.bottomAnchor = false
			f54_local3.top = -f54_arg5.Height + 3.5
			f54_local3.height = f54_arg5.Height * 2
			f54_local3[1] = f54_local4
			f54_local1( f54_local0, f54_local2, f54_local3 )
		end
	end
}
scoreboardRow_objective_sdsr_AnimationStateHandlers = {
	objective_1 = function ( f55_arg0, f55_arg1, f55_arg2, f55_arg3, f55_arg4, f55_arg5, f55_arg6 )
		if f55_arg3 then
			f55_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_bomb" ),
				color = CoD.GetSentinelColor(),
				leftAnchor = false,
				rightAnchor = false,
				left = -f55_arg5.Height - 2,
				width = f55_arg5.Height * 2
			} )
		else
			f55_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_bomb" ),
				color = CoD.GetSentinelColor()
			} )
		end
	end,
	objective_2 = function ( f56_arg0, f56_arg1, f56_arg2, f56_arg3, f56_arg4, f56_arg5, f56_arg6 )
		if f56_arg3 then
			f56_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_bomb" ),
				color = CoD.GetAtlasColor(),
				leftAnchor = false,
				rightAnchor = false,
				left = -f56_arg5.Height - 2,
				width = f56_arg5.Height * 2
			} )
		else
			f56_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_bomb" ),
				color = CoD.GetAtlasColor()
			} )
		end
	end,
	objective_3 = function ( f57_arg0, f57_arg1, f57_arg2, f57_arg3, f57_arg4, f57_arg5, f57_arg6 )
		f57_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "scoreboard_dog_tag" )
		} )
	end
}
scoreboardRow_objective_hp_AnimationStateHandlers = {
	objective_1 = function ( f58_arg0, f58_arg1, f58_arg2, f58_arg3, f58_arg4, f58_arg5, f58_arg6 )
		if f58_arg3 then
			f58_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_hardpoint" ),
				leftAnchor = false,
				rightAnchor = false,
				left = -f58_arg5.Height - 2,
				width = f58_arg5.Height * 2,
				topAnchor = false,
				bottomAnchor = false,
				top = -f58_arg5.Height - 1,
				height = f58_arg5.Height * 2
			} )
		elseif f58_arg1 == Teams.allies then
			f58_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_hardpoint" ),
				color = CoD.GetSentinelColor()
			} )
		else
			f58_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_hardpoint" ),
				color = CoD.GetAtlasColor()
			} )
		end
	end,
	objective_2 = function ( f59_arg0, f59_arg1, f59_arg2, f59_arg3, f59_arg4, f59_arg5, f59_arg6 )
		if f59_arg3 then
			f59_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_hardpoint" ),
				leftAnchor = false,
				rightAnchor = false,
				left = -f59_arg5.Height - 2,
				width = f59_arg5.Height * 2,
				topAnchor = false,
				bottomAnchor = false,
				top = -f59_arg5.Height - 1,
				height = f59_arg5.Height * 2
			} )
		else
			f59_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_hardpoint" ),
				color = Colors.white
			} )
		end
	end
}
scoreboardRow_objective_ball_AnimationStateHandlers = {
	objective_1 = function ( f60_arg0, f60_arg1, f60_arg2, f60_arg3, f60_arg4, f60_arg5, f60_arg6 )
		if f60_arg3 then
			f60_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_uplink" ),
				leftAnchor = false,
				rightAnchor = false,
				left = -f60_arg5.Height - 1,
				width = f60_arg5.Height * 2,
				topAnchor = false,
				bottomAnchor = false,
				top = -f60_arg5.Height - 0.5,
				height = f60_arg5.Height * 2
			} )
		else
			f60_arg0:registerAnimationState( "objective_state", {
				material = RegisterMaterial( "icon_esports_stats_uplink" )
			} )
		end
	end
}
scoreboardRow_objective_dom_AnimationStateHandlers = {
	objective_1 = function ( f61_arg0, f61_arg1, f61_arg2, f61_arg3, f61_arg4, f61_arg5, f61_arg6 )
		f61_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_contested_a" )
		} )
	end,
	objective_2 = function ( f62_arg0, f62_arg1, f62_arg2, f62_arg3, f62_arg4, f62_arg5, f62_arg6 )
		f62_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_taking_a" )
		} )
	end,
	objective_3 = function ( f63_arg0, f63_arg1, f63_arg2, f63_arg3, f63_arg4, f63_arg5, f63_arg6 )
		f63_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_taking_a" )
		} )
	end,
	objective_4 = function ( f64_arg0, f64_arg1, f64_arg2, f64_arg3, f64_arg4, f64_arg5, f64_arg6 )
		f64_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_a" )
		} )
	end,
	objective_5 = function ( f65_arg0, f65_arg1, f65_arg2, f65_arg3, f65_arg4, f65_arg5, f65_arg6 )
		f65_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_losing_a" )
		} )
	end,
	objective_6 = function ( f66_arg0, f66_arg1, f66_arg2, f66_arg3, f66_arg4, f66_arg5, f66_arg6 )
		f66_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_a" )
		} )
	end,
	objective_7 = function ( f67_arg0, f67_arg1, f67_arg2, f67_arg3, f67_arg4, f67_arg5, f67_arg6 )
		f67_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_losing_a" )
		} )
	end,
	objective_8 = function ( f68_arg0, f68_arg1, f68_arg2, f68_arg3, f68_arg4, f68_arg5, f68_arg6 )
		f68_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_contested_b" )
		} )
	end,
	objective_9 = function ( f69_arg0, f69_arg1, f69_arg2, f69_arg3, f69_arg4, f69_arg5, f69_arg6 )
		f69_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_taking_b" )
		} )
	end,
	objective_10 = function ( f70_arg0, f70_arg1, f70_arg2, f70_arg3, f70_arg4, f70_arg5, f70_arg6 )
		f70_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_taking_b" )
		} )
	end,
	objective_11 = function ( f71_arg0, f71_arg1, f71_arg2, f71_arg3, f71_arg4, f71_arg5, f71_arg6 )
		f71_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_b" )
		} )
	end,
	objective_12 = function ( f72_arg0, f72_arg1, f72_arg2, f72_arg3, f72_arg4, f72_arg5, f72_arg6 )
		f72_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_losing_b" )
		} )
	end,
	objective_13 = function ( f73_arg0, f73_arg1, f73_arg2, f73_arg3, f73_arg4, f73_arg5, f73_arg6 )
		f73_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_b" )
		} )
	end,
	objective_14 = function ( f74_arg0, f74_arg1, f74_arg2, f74_arg3, f74_arg4, f74_arg5, f74_arg6 )
		f74_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_losing_b" )
		} )
	end,
	objective_15 = function ( f75_arg0, f75_arg1, f75_arg2, f75_arg3, f75_arg4, f75_arg5, f75_arg6 )
		f75_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_contested_c" )
		} )
	end,
	objective_16 = function ( f76_arg0, f76_arg1, f76_arg2, f76_arg3, f76_arg4, f76_arg5, f76_arg6 )
		f76_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_taking_c" )
		} )
	end,
	objective_17 = function ( f77_arg0, f77_arg1, f77_arg2, f77_arg3, f77_arg4, f77_arg5, f77_arg6 )
		f77_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_taking_c" )
		} )
	end,
	objective_18 = function ( f78_arg0, f78_arg1, f78_arg2, f78_arg3, f78_arg4, f78_arg5, f78_arg6 )
		f78_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_c" )
		} )
	end,
	objective_19 = function ( f79_arg0, f79_arg1, f79_arg2, f79_arg3, f79_arg4, f79_arg5, f79_arg6 )
		f79_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_losing_c" )
		} )
	end,
	objective_20 = function ( f80_arg0, f80_arg1, f80_arg2, f80_arg3, f80_arg4, f80_arg5, f80_arg6 )
		f80_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_red_c" )
		} )
	end,
	objective_21 = function ( f81_arg0, f81_arg1, f81_arg2, f81_arg3, f81_arg4, f81_arg5, f81_arg6 )
		f81_arg0:registerAnimationState( "objective_state", {
			material = RegisterMaterial( "waypoint_esports_dom_blue_losing_c" )
		} )
	end
}
scoreboardRow_objective_AnimationStateHandlers = {
	ctf = scoreboardRow_objective_ctf_AnimationStateHandlers,
	sd = scoreboardRow_objective_sdsr_AnimationStateHandlers,
	sr = scoreboardRow_objective_sdsr_AnimationStateHandlers,
	hp = scoreboardRow_objective_hp_AnimationStateHandlers,
	ball = scoreboardRow_objective_ball_AnimationStateHandlers,
	dom = scoreboardRow_objective_dom_AnimationStateHandlers
}
function scoreboardRow_objective_AnimateToState( f82_arg0, f82_arg1, f82_arg2, f82_arg3, f82_arg4, f82_arg5 )
	local f82_local0 = f82_arg1
	local f82_local1 = scoreboardRow_objective_AnimationStateHandlers[f82_arg0.gameMode]
	local f82_local2 = f82_local1 and f82_local1[f82_arg1]
	if f82_local2 then
		if f82_arg0.lastAnimationState ~= f82_arg1 then
			f82_local2( f82_arg0, f82_arg0.team, f82_arg0.rank, f82_arg0.compact, f82_arg0.final, f82_arg0.headerFont, f82_arg0.gameMode )
		end
		f82_local0 = "objective_state"
	end
	f82_arg0.lastAnimationState = f82_arg1
	LUI.UIElement.animateToState( f82_arg0, f82_local0, f82_arg2, f82_arg3, f82_arg4, f82_arg5 )
end

scoreboardRow_background_AnimationStateHandlers = {
	default = function ( f83_arg0, f83_arg1, f83_arg2, f83_arg3, f83_arg4, f83_arg5, f83_arg6 )
		if not Engine.IsZombiesMode() then
			local f83_local0 = f83_arg0
			local f83_local1 = f83_arg0.registerAnimationState
			local f83_local2 = "default"
			local f83_local3 = {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				height = 1,
				bottom = 0,
				left = 0,
				right = 0,
				material = RegisterMaterial( "white" )
			}
			local f83_local4
			if f83_arg3 then
				f83_local4 = 0.2
				if not f83_local4 then
				
				else
					f83_local3.alpha = f83_local4
					f83_local3.color = Colors.white
					f83_local1( f83_local0, f83_local2, f83_local3 )
				end
			end
			f83_local4 = 0.4
		else
			f83_arg0:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				material = RegisterMaterial( "white" ),
				alpha = Swatches.Scoreboard.DefaultRowBgAlpha,
				color = Swatches.Scoreboard.DefaultRowBG
			} )
		end
	end,
	me = function ( f84_arg0, f84_arg1, f84_arg2, f84_arg3, f84_arg4, f84_arg5, f84_arg6 )
		f84_arg0:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			material = RegisterMaterial( "white" ),
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			alpha = Swatches.Scoreboard.DefaultRowBgAlpha,
			color = Engine.IsZombiesMode() and Swatches.Scoreboard.DefaultRowBG or Swatches.Scoreboard.MyRowBG
		} )
	end,
	compact = function ( f85_arg0, f85_arg1, f85_arg2, f85_arg3, f85_arg4, f85_arg5, f85_arg6 )
		local f85_local0 = f85_arg0
		local f85_local1 = f85_arg0.registerAnimationState
		local f85_local2 = "default"
		local f85_local3 = {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			top = 0,
			bottom = 0,
			left = 0,
			right = 21,
			material = RegisterMaterial( "white" ),
			alpha = Swatches.Scoreboard.DefaultRowBgAlpha
		}
		local f85_local4
		if f85_arg1 == Teams.allies then
			f85_local4 = CoD.GetSentinelColor()
			if not f85_local4 then
			
			else
				f85_local3.color = f85_local4
				f85_local1( f85_local0, f85_local2, f85_local3 )
			end
		end
		f85_local4 = CoD.GetAtlasColor()
	end,
	noncompact = function ( f86_arg0, f86_arg1, f86_arg2, f86_arg3, f86_arg4, f86_arg5, f86_arg6 )
		f86_arg0:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			material = RegisterMaterial( "white" ),
			alpha = Swatches.Scoreboard.DefaultRowBgAlpha,
			color = Swatches.Scoreboard.DefaultRowBG
		} )
	end
}
function scoreboardRow_background_AnimateToState( f87_arg0, f87_arg1, f87_arg2, f87_arg3, f87_arg4, f87_arg5 )
	local f87_local0 = f87_arg1
	local f87_local1 = scoreboardRow_background_AnimationStateHandlers[f87_arg1]
	if f87_local1 then
		if f87_arg0.lastAnimationState ~= f87_arg1 then
			f87_local1( f87_arg0, f87_arg0.team, f87_arg0.rank, f87_arg0.compact, f87_arg0.final, f87_arg0.headerFont, f87_arg0.gameMode )
		end
		f87_local0 = "default"
	end
	f87_arg0.lastAnimationState = f87_arg1
	LUI.UIElement.animateToState( f87_arg0, f87_local0, f87_arg2, f87_arg3, f87_arg4, f87_arg5 )
end

pingMeter_bar_AnimationStateHandlers = {
	default = function ( f88_arg0 )
		f88_arg0:registerAnimationState( "default", {
			red = 0.4,
			green = 0.4,
			blue = 0.4,
			alpha = 0.35
		} )
	end,
	bad = function ( f89_arg0 )
		f89_arg0:registerAnimationState( "default", {
			color = Swatches.HUD.PingBad,
			alpha = 1
		} )
	end,
	medium = function ( f90_arg0 )
		f90_arg0:registerAnimationState( "default", {
			color = Swatches.HUD.PingMedium,
			alpha = 1
		} )
	end,
	good = function ( f91_arg0 )
		f91_arg0:registerAnimationState( "default", {
			color = Swatches.HUD.PingGood,
			alpha = 1
		} )
	end
}
function pingMeter_bar_AnimateToState( f92_arg0, f92_arg1, f92_arg2, f92_arg3, f92_arg4, f92_arg5 )
	local f92_local0 = f92_arg1
	local f92_local1 = pingMeter_bar_AnimationStateHandlers[f92_arg1]
	if f92_local1 then
		if f92_arg0.lastAnimationState ~= f92_arg1 then
			f92_local1( f92_arg0 )
		end
		f92_local0 = "default"
	end
	f92_arg0.lastAnimationState = f92_arg1
	LUI.UIElement.animateToState( f92_arg0, f92_local0, f92_arg2, f92_arg3, f92_arg4, f92_arg5 )
end

function pingMeter( f93_arg0 )
	local f93_local0 = 3
	local f93_local1 = 1
	local f93_local2 = {
		4,
		6,
		9,
		12
	}
	local f93_local3 = #f93_local2
	local f93_local4 = (f93_arg0 - f93_local3 * f93_local0 + f93_local1 * math.max( 0, f93_local3 - 1 )) / 2
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		width = f93_arg0,
		top = 0,
		bottom = Engine.IsZombiesMode() and -16 or -9,
		left = 0
	} )
	self.id = "pingMeter"
	for f93_local6 = 1, f93_local3, 1 do
		local f93_local9 = f93_local6
		local f93_local10 = LUI.UIImage.new( {
			material = RegisterMaterial( "white" ),
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			height = f93_local2[f93_local9],
			bottom = 0,
			left = math.floor( f93_local4 + (f93_local9 - 1) * (f93_local0 + f93_local1) ),
			width = 3
		} )
		f93_local10.animateToState = pingMeter_bar_AnimateToState
		f93_local10.id = "bar_" .. f93_local9
		self:addElement( f93_local10 )
		f93_local10:registerEventHandler( "refresh_ping", function ( element, event )
			assert( event.ping )
			local f94_local0 = f93_local3
			if event.ping > 300 then
				f94_local0 = 1
			elseif event.ping > 200 then
				f94_local0 = 2
			elseif event.ping > 100 then
				f94_local0 = 3
			end
			local f94_local1 = "default"
			if f93_local9 <= f94_local0 then
				if f94_local0 == 1 then
					f94_local1 = "bad"
				elseif f94_local0 == 2 then
					f94_local1 = "medium"
				else
					f94_local1 = "good"
				end
			end
			if element.currentState ~= f94_local1 then
				element:animateToState( f94_local1 )
				element.currentState = f94_local1
			end
		end )
	end
	return self
end

function scoreboardHeader( f95_arg0, f95_arg1 )
	local f95_local0 = nil
	if Engine.UsingSplitscreenUpscaling() and Engine.IsCoreMode() then
		f95_local0 = CoD.TextSettings.BodyFont
	else
		f95_local0 = CoD.TextSettings.TitleFontMedium
	end
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "header"
	if not f95_arg0 then
		local f95_local2 = LUI.UICountdown.new()
		f95_local2:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			bottom = -f95_local0.Height,
			right = 0,
			height = f95_local0.Height,
			alignment = LUI.Alignment.Center,
			font = f95_local0.Font,
			alpha = 0
		} )
		f95_local2:animateToState( "default" )
		f95_local2.id = "gameTimer"
		self:addElement( f95_local2 )
		f95_local2:registerEventHandler( "timeout", function ( element, event )
			element:hide()
		end )
		f95_local2:registerEventHandler( "timeReset", function ( element, event )
			element:show()
		end )
	end
	local f95_local2 = nil
	local f95_local3 = Game.GetOmnvar( "ui_game_duration" )
	if not f95_arg0 and Engine.IsCoreMode() then
		f95_local2 = Engine.Localize( "LUA_MENU_SCOREBOARD_MAP_MODE", GetMapName(), GetGameModeName() )
	else
		assert( f95_local3 )
		if Engine.IsZombiesMode() then
			f95_local2 = GetZombiesHeaderString( f95_local3 )
		else
			f95_local2 = Engine.Localize( "LUA_MENU_SCOREBOARD_MAP_MODE_TIME", GetMapName(), GetGameModeName(), Engine.FormatTimeHoursMinutesSeconds( f95_local3 / 1000 ) )
		end
	end
	local f95_local4 = 0
	if Engine.IsZombiesMode() then
		f95_local4 = 200
	end
	local f95_local5 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = -f95_local4,
		bottom = 0,
		right = f95_local4,
		height = f95_local0.Height,
		alignment = LUI.Alignment.Center,
		font = f95_local0.Font
	} )
	f95_local5.id = "headerText"
	f95_local5:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f95_local5:setText( f95_local2 )
	self:addElement( f95_local5 )
	if not Engine.IsCoreMode() then
		f95_local5:registerOmnvarHandler( "ui_game_duration", updateTimeString )
	end
	self:registerEventHandler( "refresh_scoreboard", function ( element, event )
		local f98_local0 = Game.GetPlayerTeam()
		if MLG.IsMLGSpectator() or f98_local0 == Teams.spectator then
			f98_local0 = Teams.allies
		end
		local f98_local1, f98_local2, f98_local3, f98_local4, f98_local5 = scoreboardMeasurements( f98_local0, f95_arg1 )
		local f98_local6 = -f98_local4 / 2 + f98_local5
		if element.bottom ~= f98_local6 then
			element:registerAnimationState( "default", {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				bottom = f98_local6,
				right = 0,
				height = 0
			} )
			element:animateToState( "default" )
			element.bottom = f98_local6
		end
	end )
	return self
end

function GetZombiesHeaderString( f99_arg0 )
	return Engine.Localize( "ZOMBIES_SCOREBOARD_INFO", GetGameModeName(), GetMapName(), math.max( 1, Game.GetOmnvar( "ui_horde_round_number" ) ), Engine.FormatTimeDaysHoursMinutesSecondsTight( f99_arg0 / 1000 ) )
end

function updateTimeString( f100_arg0, f100_arg1 )
	local f100_local0 = Game.GetOmnvar( "ui_game_duration" )
	assert( f100_local0 )
	local f100_local1 = nil
	if Engine.IsZombiesMode() then
		f100_local1 = GetZombiesHeaderString( f100_local0 )
	else
		f100_local1 = Engine.Localize( "LUA_MENU_SCOREBOARD_MAP_MODE_TIME", GetMapName(), GetGameModeName(), Engine.FormatTimeHoursMinutesSeconds( f100_local0 / 1000 ) )
	end
	f100_arg0:setText( f100_local1 )
end

function UpdateZombiesRoundTime( f101_arg0, f101_arg1 )
	if Game.GetOmnvar( "ui_horde_round_number" ) < 1 then
		return 
	else
		local f101_local0 = (f101_arg1 - Game.GetOmnvar( "ui_zm_round_start" )) / 1000
		if f101_local0 < 1 then
			return 
		else
			f101_arg0:setText( Engine.FormatTimeDaysHoursMinutesSecondsTight( f101_local0 ) )
		end
	end
end

function MakeZombiesRoundTime()
	local f102_local0 = CoD.TextSettings.TitleFontTiny
	local self = LUI.UIText.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 28,
		left = 115,
		height = f102_local0.Height,
		width = 500,
		alignment = LUI.Alignment.Left,
		font = f102_local0.Font,
		color = Colors.white,
		alpha = 1
	} )
	self:registerOmnvarHandler( "ui_game_duration", function ( f103_arg0, f103_arg1 )
		UpdateZombiesRoundTime( self, f103_arg1.value )
	end )
	UpdateZombiesRoundTime( self, Game.GetOmnvar( "ui_game_duration" ) )
	return self
end

function scoreboardRow( f104_arg0, f104_arg1, f104_arg2, f104_arg3, f104_arg4 )
	local f104_local0 = MLG.IsMLGSpectator()
	local f104_local1 = GameX.GetGameMode()
	local f104_local2 = f0_local1( f104_arg2 )
	if not f104_arg2 or not 3 then
		local f104_local3 = 6
	end
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		height = rowHeight( f104_arg2 ),
		left = 0,
		right = 0
	} )
	self.id = "row_" .. f104_arg1
	self:setPriority( f104_arg1 )
	local f104_local5 = LUI.UIImage.new()
	f104_local5.animateToState = scoreboardRow_background_AnimateToState
	f104_local5.team = f104_arg0
	f104_local5.rank = f104_arg1
	f104_local5.compact = f104_arg2
	f104_local5.final = f104_arg3
	f104_local5.headerFont = f104_arg4
	f104_local5.gameMode = f104_local1
	f104_local5.id = "background"
	self:addElement( f104_local5 )
	local f104_local6 = LUI.UIHorizontalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 4,
		right = 0,
		alignment = LUI.HorizontalAlignment.Left,
		spacing = 2
	} )
	f104_local6.id = "lhs"
	self:addElement( f104_local6 )
	local f104_local7 = LUI.UIHorizontalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alignment = LUI.HorizontalAlignment.Right
	} )
	f104_local7.id = "rhs"
	self:addElement( f104_local7 )
	local f104_local8, f104_local9 = nil
	if not Engine.IsZombiesMode() then
		local f104_local10 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			top = 0,
			height = 21,
			left = 0,
			width = 21
		} )
		f104_local10.id = "status"
		f104_local6:addElement( f104_local10 )
		local f104_local11 = LUI.UIImage.new
		local f104_local12 = {
			material = RegisterMaterial( "hud_scoreboard_dead_marker" ),
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false
		}
		local f104_local13
		if f104_arg2 then
			f104_local13 = 0
			if not f104_local13 then
			
			else
				f104_local12.top = f104_local13
				f104_local12.height = 21
				if f104_arg2 then
					f104_local13 = -1
					if not f104_local13 then
					
					else
						f104_local12.left = f104_local13
						f104_local12.width = 21
						f104_local12.alpha = 0
						f104_local8 = f104_local11( f104_local12 )
						f104_local8.id = "deathIcon"
						f104_local10:addElement( f104_local8 )
						if (f104_local0 or f104_local1 == "sr") and not f104_arg3 then
							if f104_arg2 then
								f104_local9 = LUI.UIImage.new( {
									topAnchor = false,
									bottomAnchor = false,
									top = -f104_arg4.Height,
									height = f104_arg4.Height * 2,
									leftAnchor = false,
									rightAnchor = false,
									left = -f104_arg4.Height - 1,
									width = f104_arg4.Height * 2,
									alpha = 0
								} )
							else
								f104_local9 = LUI.UIImage.new( {
									topAnchor = false,
									bottomAnchor = false,
									top = -f104_arg4.Height + 2.5,
									height = f104_arg4.Height * 2,
									leftAnchor = false,
									rightAnchor = false,
									left = -f104_arg4.Height + 3,
									width = f104_arg4.Height * 2,
									alpha = 0
								} )
							end
							f104_local9.animateToState = scoreboardRow_objective_AnimateToState
							f104_local9.team = f104_arg0
							f104_local9.rank = f104_arg1
							f104_local9.compact = f104_arg2
							f104_local9.final = f104_arg3
							f104_local9.headerFont = f104_arg4
							f104_local9.gameMode = f104_local1
							f104_local9.id = "objective"
							f104_local10:addElement( f104_local9 )
						end
					end
				end
				f104_local13 = 3
			end
		end
		f104_local13 = 3
	end
	if not f104_arg2 then
		local f104_local10 = Engine.GetOnlineGame()
		if f104_local10 then
			f104_local10 = not Engine.GetDvarBool( "xblive_privatematch" )
		end
		if f104_local10 and not IsMLGMatch() and GameX.GetGameMode() ~= "horde" and GameX.GetGameMode() ~= "zombies" then
			self.rankIcon = LUI.UIImage.new( {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				height = 21,
				left = 0,
				width = 21
			} )
			self.rankIcon.id = "rankIcon"
			f104_local6:addElement( self.rankIcon )
			self.rankNumber = LUI.UIText.new( {
				alignment = LUI.Alignment.Center,
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 16,
				height = f104_local2.Height,
				font = f104_local2.Font
			} )
			self.rankNumber.id = "rankNumber"
			f104_local6:addElement( self.rankNumber )
		end
		if Engine.IsZombiesMode() then
			self.charIcon = LUI.UIImage.new( {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				height = 40,
				width = 40,
				left = 8
			} )
			self.charIcon.id = "charIcon"
			f104_local6:addElement( self.charIcon )
			local f104_local11 = 40
			f104_local8 = LUI.UIImage.new( {
				material = RegisterMaterial( "hud_playerdown_splatter" ),
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = 0,
				left = 0,
				height = f104_local11,
				width = f104_local11,
				alpha = 0
			} )
			f104_local8.id = "deathIcon"
			self.charIcon:addElement( f104_local8 )
		end
		self.voiceIcon = LUI.UIImage.new( {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			height = 21,
			left = 0,
			width = 21
		} )
		self.voiceIcon.id = "voiceIcon"
		f104_local6:addElement( self.voiceIcon )
	end
	local f104_local10 = LUI.UIText.new
	local f104_local11 = {
		alignment = LUI.Alignment.Left,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0
	}
	local f104_local12
	if f104_arg2 then
		f104_local12 = -f104_local2.Height / 2 - 1
		if not f104_local12 then
		
		else
			f104_local11.top = f104_local12
			f104_local11.height = f104_local2.Height
			f104_local11.font = f104_local2.Font
			f104_local12 = ScoreboardShared.CellColor
			f104_local11.alpha = ScoreboardShared.CellAlpha
			f104_local11[1] = f104_local12
			f104_local10 = f104_local10( f104_local11 )
			f104_local10.id = "gamertag"
			f104_local6:addElement( f104_local10 )
			f104_local11 = getColumnsForCurrentGameMode( f104_arg2 )
			f104_local12 = 0
			self.dynamicColumns = {}
			for f104_local18, f104_local19 in ipairs( f104_local11 ) do
				assert( f104_local19.width )
				local f104_local17 = nil
				if f104_arg2 then
					local f104_local16 = nil
					if f104_arg0 == Teams.allies then
						if f104_local12 % 2 == 0 then
							f104_local16 = CoD.GetDarkerSentinelColor()
						else
							f104_local16 = CoD.GetSentinelColor()
						end
					elseif f104_local12 % 2 == 0 then
						f104_local16 = CoD.GetDarkerAtlasColor()
					else
						f104_local16 = CoD.GetAtlasColor()
					end
					f104_local17 = LUI.UIImage.new( {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = false,
						left = 0,
						width = f104_local19.width,
						alignment = LUI.Alignment.Center,
						material = RegisterMaterial( "white" ),
						color = f104_local16,
						alpha = Swatches.Scoreboard.DefaultRowBgAlpha
					} )
				else
					f104_local17 = LUI.UIElement.new( {
						alpha = 1,
						alignment = LUI.Alignment.Center,
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = false,
						left = 0,
						width = f104_local19.width
					} )
				end
				f104_local17.id = "container" .. f104_local18
				f104_local17:setPriority( -f104_local18 )
				f104_local7:addElement( f104_local17 )
				local f104_local16 = nil
				if f104_local19.factory then
					f104_local16 = f104_local19.factory( f104_local19.width )
					f104_local16.id = "columnElement" .. f104_local18
					f104_local17:addElement( f104_local16 )
					f104_local17.columnElement = f104_local16
				end
				table.insert( self.dynamicColumns, {
					source = f104_local19,
					instance = f104_local17
				} )
				f104_local12 = f104_local12 + 1
			end
			f104_local13 = LUI.UIImage.new( {
				material = RegisterMaterial( "white" ),
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				alpha = 0
			} )
			f104_local14 = Engine.IsZombiesMode() and 0.1 or 0.5
			f104_local13.id = "cursor"
			self:addElement( f104_local13 )
			f104_local13:registerEventHandler( "hilite_scoreboard_row", function ( element, event )
				local f105_local0
				if event.rank ~= f104_arg1 or event.team ~= f104_arg0 then
					f105_local0 = false
				else
					f105_local0 = true
				end
				if element.visible ~= f105_local0 then
					local f105_local1 = element
					local f105_local2 = element.setAlpha
					local f105_local3
					if f105_local0 then
						f105_local3 = f104_local14
						if not f105_local3 then
						
						else
							f105_local2( f105_local1, f105_local3 )
							element.visible = f105_local0
						end
					end
					f105_local3 = 0
				end
			end )
			if MLG.IsMLGSpectator() then
				f104_local15 = LUI.UIBorder.new( {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = 0,
					left = 0,
					right = 0,
					color = Swatches.Scoreboard.SpectatedPlayerHL,
					alpha = 0,
					borderThickness = 2
				} )
				f104_local15:registerAnimationState( "visible", {
					alpha = 1
				} )
				f104_local15.id = "currentPlayer"
				self:addElement( f104_local15 )
				f104_local15:registerEventHandler( "refresh_scoreboard_mlg", function ( element, event )
					local f106_local0 = self.client == MLG.GetFollowedClientNum()
					if element.followed ~= f106_local0 then
						if f106_local0 then
							element:animateToState( "visible", 0 )
						else
							element:animateToState( "default", 100 )
						end
						element.followed = f106_local0
					end
				end )
			end
			self:registerEventHandler( "refresh_row", function ( element, event )
				local f107_local0 = GameX.GetPlayerScoreInfoAtRankForGameMode( f104_arg0, f104_arg1, f104_local1 )
				assert( f107_local0.client )
				element.client = f107_local0.client
				local f107_local1
				if f107_local0.isDead == true then
					f107_local1 = not f104_arg3
				else
					f107_local1 = false
				end
				local f107_local2 = f107_local0.client == Game.GetPlayerClientnum()
				local f107_local3 = f107_local0.client == Game.GetPlayerstateClientnum()
				local f107_local4 = Game.IsInMyParty( f107_local0.client )
				if f104_arg2 then
					f104_local5:animateToState( "compact" )
					local f107_local5 = Game.GetPlayerTeam()
					if MLG.IsMLGSpectator() or f107_local5 == Teams.spectator then
						f107_local5 = Teams.allies
					end
					f104_local5:registerAnimationState( "resize", {
						leftAnchor = true,
						rightAnchor = false,
						left = 0,
						right = calculateFirstColumnWidth( f104_arg2, f107_local5, GameX.GetPlayerOpposingTeam( f107_local5 ) )
					} )
					f104_local5:animateToState( "resize" )
				else
					f104_local5:animateToState( "noncompact" )
					if f104_local5.isMe ~= f107_local2 then
						f104_local5.isMe = f107_local2
						local f107_local5 = f104_local5
						local f107_local6 = f107_local5
						f107_local5 = f107_local5.animateToState
						local f107_local7
						if f107_local2 then
							f107_local7 = "me"
							if not f107_local7 then
							
							else
								f107_local5( f107_local6, f107_local7 )
							end
						end
						f107_local7 = "default"
					end
				end
				if f104_local8.isDead ~= f107_local1 or f104_local9 and f104_local9.current ~= f107_local0.objective then
					f104_local8.isDead = f107_local1
					local f107_local5
					if f107_local0.objective ~= 3 or f104_local1 ~= "sr" then
						f107_local5 = false
					else
						f107_local5 = true
					end
					local f107_local6
					if not f104_arg3 then
						local f107_local8 = f107_local1
						f107_local6 = not f107_local5
					else
						f107_local6 = false
					end
					local f107_local7 = f104_local9
					if f107_local7 then
						if not f104_local0 then
							local f107_local9 = f107_local5
						end
						if f104_arg3 or f107_local6 or f107_local0.objective <= 0 then
							f107_local7 = false
						else
							f107_local7 = f107_local9 and true
						end
					end
					local f107_local10 = f104_local8
					local f107_local11 = f107_local10
					f107_local10 = f107_local10.setAlpha
					local f107_local12
					if f107_local6 then
						f107_local12 = 1
						if not f107_local12 then
						
						else
							f107_local10( f107_local11, f107_local12 )
							if f104_local9 then
								f107_local10 = f104_local9
								f107_local11 = f107_local10
								f107_local10 = f107_local10.setAlpha
								if f107_local7 then
									f107_local12 = 1
									if not f107_local12 then
									
									else
										f107_local10( f107_local11, f107_local12 )
									end
								end
								f107_local12 = 0
							end
						end
					end
					f107_local12 = 0
				end
				assert( f107_local0.objective )
				if f104_local9 and f104_local9.current ~= f107_local0.objective then
					f104_local9.current = f107_local0.objective
					f104_local9:animateToState( "objective_" .. f107_local0.objective )
				end
				assert( f107_local0.rankIcon )
				if self.rankIcon and self.rankIcon.current ~= f107_local0.rankIcon then
					self.rankIcon:setImage( f107_local0.rankIcon )
					self.rankIcon.current = f107_local0.rankIcon
				end
				if 1 == Engine.GetDvarInt( "scr_game_division" ) then
					assert( f107_local0.division ~= nil )
					if self.rankNumber and self.rankNumber.current ~= f107_local0.division then
						self.rankNumber:setText( tostring( RankedPlay.GetNormalizedDP( f107_local0.division ) ) )
						self.rankNumber.current = f107_local0.division
					end
				else
					assert( f107_local0.rank )
					if self.rankNumber and self.rankNumber.current ~= f107_local0.rank then
						self.rankNumber:setText( Rank.GetRankDisplay( f107_local0.rank ) )
						self.rankNumber.current = f107_local0.rank
					end
				end
				if Engine.IsZombiesMode() then
					local f107_local5 = {}
					local f107_local6 = Game.GetOmnvar( "ui_zm_character_0" )
					local f107_local7 = Game.GetOmnvar( "ui_zm_character_1" )
					local f107_local10 = Game.GetOmnvar( "ui_zm_character_2" )
					local f107_local11 = Game.GetOmnvar( "ui_zm_character_3" )
					f107_local5 = f107_local6
					f107_local7 = GetZombiesCharIcons( Engine.GetDvarString( "ui_mapname" ) )
					for f107_local10 = 1, #f107_local5, 1 do
						if f107_local5[f107_local10] == f107_local0.client then
							if self.charIcon.assignedChar ~= f107_local10 then
								self.charIcon.assignedChar = f107_local10
								self.charIcon:setImage( RegisterMaterial( f107_local7[f107_local10] ) )
								break
							end
						end
					end
				end
				assert( f107_local0.name )
				if f104_local10.current ~= f107_local0.name or f104_local10.isMyClient ~= f107_local3 then
					local f107_local5
					if f107_local2 or f104_local0 and f107_local3 then
						f107_local5 = Swatches.HUD.HighlightAlt
						if not f107_local5 then
							if f107_local4 then
								f107_local5 = Swatches.HUD.Party
								if not f107_local5 then
								
								else
									f104_local10:registerAnimationState( "default", {
										color = f107_local5
									} )
									f104_local10:animateToState( "default" )
									local f107_local6 = f107_local0.name
									if Engine.IsZombiesMode() and not Engine.IsConsoleGame() then
										f107_local6 = ScoreboardTruncate( f107_local6, 240, 14 )
									end
									f104_local10:setText( f107_local6 )
									f104_local10.current = f107_local0.name
									f104_local10.isMyClient = f107_local3
								end
							end
							f107_local5 = Swatches.HUD.Normal
						end
					else
						if f107_local4 then
							f107_local5 = Swatches.HUD.Party
							if not f107_local5 then
							
							else
								f104_local10:registerAnimationState( "default", {
									color = f107_local5
								} )
								f104_local10:animateToState( "default" )
								local f107_local6 = f107_local0.name
								if Engine.IsZombiesMode() and not Engine.IsConsoleGame() then
									f107_local6 = ScoreboardTruncate( f107_local6, 240, 14 )
								end
								f104_local10:setText( f107_local6 )
								f104_local10.current = f107_local0.name
								f104_local10.isMyClient = f107_local3
							end
						end
						f107_local5 = Swatches.HUD.Normal
					end
					f104_local10:registerAnimationState( "default", {
						color = f107_local5
					} )
					f104_local10:animateToState( "default" )
					local f107_local6 = f107_local0.name
					if Engine.IsZombiesMode() and not Engine.IsConsoleGame() then
						f107_local6 = ScoreboardTruncate( f107_local6, 240, 14 )
					end
					f104_local10:setText( f107_local6 )
					f104_local10.current = f107_local0.name
					f104_local10.isMyClient = f107_local3
				end
				if self.voiceIcon then
					local f107_local5 = nil
					local f107_local6 = Game.IsPlayerMuted( f107_local0.client )
					local f107_local7 = Game.IsPlayerTalking( f107_local0.client )
					if f107_local6 then
						if f107_local7 then
							local f107_local13 = "icon_online_chat_mute"
						end
						f107_local5 = f107_local13 or "icon_online_chat_mute_quiet"
					else
						if f107_local7 then
							local f107_local14 = "icon_online_chat"
						end
						f107_local5 = f107_local14 or "icon_online_chat_quiet"
					end
					if self.voiceIcon.current ~= f107_local5 then
						self.voiceIcon:setImage( RegisterMaterial( f107_local5 ) )
						self.voiceIcon.current = f107_local5
					end
					if not f107_local7 and not f107_local6 then
						self.voiceIcon:hide()
					else
						self.voiceIcon:show()
					end
				end
				self:processEvent( {
					name = "refresh_scoreboard_mlg"
				} )
				for f107_local10, f107_local11 in ipairs( element.dynamicColumns ) do
					assert( f107_local11.source )
					assert( f107_local11.instance )
					if f107_local11.source.update then
						f107_local11.source.update( f107_local11.instance, f107_local0 )
					end
					if f107_local11.source.getter then
						local f107_local12 = f107_local11.source.getter( f107_local0 )
						if f107_local11.instance.currentValue ~= f107_local12 then
							f107_local11.instance.currentValue = f107_local12
						end
					end
				end
			end )
			return self
		end
	end
	f104_local12 = -f104_local2.Height / 2
end

function scoreboardTeam( f108_arg0, f108_arg1, f108_arg2 )
	local f108_local0 = MLG.IsMLGSpectator()
	local f108_local1 = Engine.GetDvarString( "ui_gametype" )
	local f108_local2 = assert
	local self
	if f108_arg0 ~= Teams.allies and f108_arg0 ~= Teams.axis and f108_arg0 ~= Teams.free then
		self = false
	else
		self = true
	end
	f108_local2( self )
	f108_local2 = nil
	if f108_local1 == "infect" then
		f108_local2 = {
			[Teams.allies] = {
				name = "MPUI_ROGUES",
				playing = "LUA_MENU_SCOREBOARD_SURVIVORS",
				lost = "LUA_MENU_SCOREBOARD_SURVIVORS_LOST",
				won = "LUA_MENU_SCOREBOARD_SURVIVORS_WON"
			},
			[Teams.axis] = {
				name = "MPUI_MERCS",
				playing = "LUA_MENU_SCOREBOARD_INFECTED",
				lost = "LUA_MENU_SCOREBOARD_INFECTED_LOST",
				won = "LUA_MENU_SCOREBOARD_INFECTED_WON"
			}
		}
	elseif f108_local1 == "horde" then
		f108_local2 = {
			[Teams.allies] = {
				name = "MPUI_ROGUES",
				playing = "LUA_MENU_SCOREBOARD_SURVIVORS_HORDE",
				lost = "LUA_MENU_SCOREBOARD_SURVIVORS_LOST_HORDE",
				won = "LUA_MENU_SCOREBOARD_SURVIVORS_WON_HORDE"
			},
			[Teams.axis] = {
				name = "MPUI_MERCS",
				playing = "LUA_MENU_SCOREBOARD_SURVIVORS_HORDE",
				lost = "LUA_MENU_SCOREBOARD_SURVIVORS_LOST_HORDE",
				won = "LUA_MENU_SCOREBOARD_INFECTED_WON_HORDE"
			}
		}
	elseif f108_local1 == "zombies" then
		f108_local2 = {
			[Teams.allies] = {
				name = "MENU_PLAYERS",
				playing = "MENU_PLAYERS",
				lost = "MENU_PLAYERS",
				won = "MENU_PLAYERS"
			},
			[Teams.axis] = {
				name = "MENU_PLAYERS",
				playing = "MENU_PLAYERS",
				lost = "MENU_PLAYERS",
				won = "MENU_PLAYERS"
			}
		}
	else
		f108_local2 = {
			[Teams.allies] = {
				name = "LUA_MENU_ALLIES",
				playing = "LUA_MENU_SCOREBOARD_SENTINEL",
				lost = "LUA_MENU_SCOREBOARD_SENTINEL_LOST",
				won = "LUA_MENU_SCOREBOARD_SENTINEL_WON"
			},
			[Teams.axis] = {
				name = "LUA_MENU_AXIS",
				playing = "LUA_MENU_SCOREBOARD_ATLAS",
				lost = "LUA_MENU_SCOREBOARD_ATLAS_LOST",
				won = "LUA_MENU_SCOREBOARD_ATLAS_WON"
			}
		}
	end
	self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "team_" .. f108_arg0
	local f108_local4, f108_local5 = nil
	if not Engine.IsZombiesMode() then
		local f108_local6 = LUI.UIBackgroundPanel.new
		local f108_local7 = {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			height = 0,
			left = 0,
			right = 0,
			alpha = 1
		}
		local f108_local8 = {}
		local f108_local9
		if f108_arg2 then
			f108_local9 = 0
			if not f108_local9 then
			
			else
				f108_local8.borderAlpha = f108_local9
				f108_local4 = f108_local6( f108_local7, f108_local8 )
				f108_local4.id = "teamBackground"
				self:addElement( f108_local4 )
				f108_local6 = LUI.UIImage.new
				f108_local7 = {}
				if f108_arg0 == Teams.allies then
					f108_local8 = RegisterMaterial( "s1_ui_icon_logo_sentinel" )
					if not f108_local8 then
					
					else
						f108_local7.material = f108_local8
						f108_local7.color = Colors.white
						f108_local7.alpha = 0.15
						f108_local7.topAnchor = true
						f108_local7.bottomAnchor = true
						f108_local7.leftAnchor = true
						f108_local7.rightAnchor = true
						f108_local7.top = teamHeaderHeight( f108_arg2 )
						f108_local7.bottom = 0
						f108_local7.left = 0
						f108_local7.right = 0
						f108_local7.alpha = 0
						f108_local5 = f108_local6( f108_local7 )
						f108_local5.id = "backgroundImage"
						self:addElement( f108_local5 )
					end
				end
				f108_local8 = RegisterMaterial( "s1_ui_icon_logo_atlas" )
			end
		end
		f108_local9 = 0.65
	end
	local f108_local6 = LUI.UIImage.new
	local f108_local7 = {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = teamHeaderHeight( f108_arg2 ),
		left = 0,
		right = 0
	}
	local f108_local8
	if f108_local0 then
		f108_local8 = CoD.GetSentinelColor()
		if not f108_local8 then
		
		else
			f108_local7.color = f108_local8
			f108_local7.alpha = Swatches.HUD.AlliesAlpha
			f108_local6 = f108_local6( f108_local7 )
			f108_local8 = f108_local6
			f108_local7 = f108_local6.registerAnimationState
			local f108_local9 = "enemy"
			local f108_local10 = {}
			local f108_local11
			if f108_local0 then
				f108_local11 = CoD.GetAtlasColor()
				if not f108_local11 then
				
				else
					f108_local10.color = f108_local11
					f108_local10.alpha = Swatches.HUD.EnemiesAlpha
					f108_local7( f108_local8, f108_local9, f108_local10 )
					f108_local6:registerAnimationState( "black", {
						color = Colors.black,
						alpha = 0.5
					} )
					f108_local6.id = "headerTint"
					f108_local6.friendly = true
					self:addElement( f108_local6 )
					f108_local7, f108_local8 = nil
					if f108_arg0 ~= Teams.free then
						if not f108_arg2 then
							if not Engine.IsZombiesMode() then
								f108_local9 = LUI.UIImage.new( {
									material = RegisterMaterial( "white" ),
									topAnchor = true,
									bottomAnchor = false,
									leftAnchor = true,
									rightAnchor = false,
									top = 0,
									height = teamHeaderHeight( f108_arg2 ),
									left = 0,
									width = teamHeaderHeight( f108_arg2 ),
									material = RegisterMaterial( teamEmblems[f108_arg0] )
								} )
								f108_local9.id = "logo"
								self:addElement( f108_local9 )
							end
							f108_local8 = f108_local2[f108_arg0].playing
							if f108_arg1 then
								f108_local9 = Game.GetOmnvar( "ui_game_victor" )
								if f108_local9 == Teams.allies or f108_local9 == Teams.axis then
									if f108_local9 == f108_arg0 then
										f108_local8 = f108_local2[f108_arg0].won
									else
										f108_local8 = f108_local2[f108_arg0].lost
									end
								end
							end
							if f108_arg2 then
								f108_local9 = ScoreboardShared.TeamScoreFontBold
								if not f108_local9 then
								
								else
									f108_local10 = teamHeaderHeight( f108_arg2 ) + 8
									f108_local11 = 2
									if Engine.IsZombiesMode() then
										f108_local10 = 9
										f108_local11 = 6
									end
									f108_local7 = LUI.UIText.new( {
										alignment = LUI.Alignment.Left,
										font = f108_local9.Font,
										topAnchor = true,
										bottomAnchor = false,
										leftAnchor = true,
										rightAnchor = true,
										left = f108_local10,
										right = 0,
										top = f108_local11,
										height = f108_local9.Height
									} )
									f108_local7.id = "teamScore"
									self:addElement( f108_local7 )
								end
							end
							f108_local9 = ScoreboardShared.TeamScoreFont
						else
							f108_local9 = function ( f109_arg0, f109_arg1 )
								if LUI.mp_hud.MLGHud.MLGHud_isMLGIconClearEnabled() then
									f109_arg0:hide()
								else
									f109_arg0:show()
								end
							end
							
							f108_local10 = f108_local2[f108_arg0].name
							f108_local11 = LUI.UIText.new
							local f108_local12 = {
								alignment = LUI.Alignment.Left
							}
							local f108_local13
							if f108_arg2 then
								f108_local13 = CoD.TextSettings.TitleFontTinyBold.Font
								if not f108_local13 then
								
								else
									f108_local12.font = f108_local13
									f108_local12.topAnchor = true
									f108_local12.bottomAnchor = false
									f108_local12.leftAnchor = true
									f108_local12.rightAnchor = true
									f108_local12.left = 4
									if f108_arg2 then
										f108_local13 = -0.5
										if not f108_local13 then
										
										else
											f108_local12.top = f108_local13
											f108_local12.right = 0
											f108_local12.height = CoD.TextSettings.TitleFontTiny.Height
											f108_local12.alpha = 0
											f108_local11 = f108_local11( f108_local12 )
											f108_local11:registerEventHandler( "mlg_icon_clear_enabled_change", f108_local9 )
											f108_local11.id = "teamName"
											f108_local11:setTextStyle( CoD.TextStyle.ForceUpperCase )
											f108_local11:setText( Engine.Localize( f108_local10 ) )
											self:addElement( f108_local11 )
											f108_local9( f108_local11, nil )
										end
									end
									f108_local13 = 0
								end
							end
							f108_local13 = CoD.TextSettings.TitleFontTiny.Font
						end
					end
					f108_local9 = getColumnsForCurrentGameMode( f108_arg2 )
					if f108_arg2 then
						f108_local10 = CoD.TextSettings.TitleFontTinyBold
						if not f108_local10 then
						
						else
							f108_local11 = LUI.UIHorizontalList.new( {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								height = f108_local10.Height,
								bottom = teamHeaderHeight( f108_arg2 ),
								left = 0,
								right = 0,
								alignment = LUI.HorizontalAlignment.Right
							} )
							f108_local11.id = "tableHeaders"
							self:addElement( f108_local11 )
							for f108_local19, f108_local20 in ipairs( f108_local9 ) do
								assert( f108_local20.width )
								assert( f108_local20.title or f108_local20.titleImage )
								if f108_local20.title ~= nil then
									local f108_local15 = -3
									if f108_arg2 then
										f108_local15 = 0.5
									elseif Engine.IsZombiesMode() then
										f108_local15 = -5
									end
									local f108_local16 = LUI.UIText.new( {
										font = f108_local10.Font,
										alignment = LUI.HorizontalAlignment.Center,
										topAnchor = true,
										bottomAnchor = false,
										leftAnchor = true,
										rightAnchor = false,
										left = 0,
										top = f108_local15,
										width = f108_local20.width,
										height = f108_local10.Height,
										color = ScoreboardShared.HeaderColor,
										alpha = ScoreboardShared.HeaderAlpha
									} )
									f108_local16.id = "header_" .. f108_local19
									f108_local16:setPriority( -f108_local19 )
									local f108_local17 = Engine.Localize( f108_local20.title )
									if Engine.IsZombiesMode() then
										f108_local17 = Engine.ToUpperCase( f108_local17 )
									end
									f108_local16:setText( f108_local17 )
									f108_local11:addElement( f108_local16 )
								end
								local f108_local15, f108_local16 = nil
								if f108_arg2 and f108_local20.left ~= nil then
									f108_local15 = f108_local20.left - f108_local10.Height
								else
									f108_local15 = -f108_local10.Height
								end
								if f108_arg2 and f108_local20.top ~= nil then
									f108_local16 = f108_local20.top - f108_local10.Height
								else
									f108_local16 = -f108_local10.Height
								end
								local f108_local17 = LUI.UIElement.new( {
									topAnchor = true,
									bottomAnchor = false,
									leftAnchor = true,
									rightAnchor = false,
									left = 0,
									top = 0,
									width = f108_local20.width,
									height = f108_local10.Height
								} )
								f108_local17.id = "header_container_" .. f108_local19
								f108_local17:setPriority( -f108_local19 )
								f108_local11:addElement( f108_local17 )
								local f108_local18 = LUI.UIImage.new( {
									material = RegisterMaterial( f108_local20.titleImage ),
									alignment = LUI.HorizontalAlignment.Center,
									topAnchor = false,
									bottomAnchor = false,
									leftAnchor = false,
									rightAnchor = false,
									left = f108_local15,
									top = f108_local16,
									width = f108_local10.Height * 2,
									height = f108_local10.Height * 2,
									color = Colors.white,
									alpha = ScoreboardShared.HeaderAlpha
								} )
								f108_local18.id = "header_" .. f108_local19
								f108_local17:addElement( f108_local18 )
							end
							f108_local12 = Engine.IsZombiesMode() and 2 or 0
							f108_local13 = LUI.UIVerticalList.new( {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = teamHeaderHeight( f108_arg2 ) + f108_local12,
								bottom = 0,
								left = 0,
								right = 0,
								spacing = f108_local12
							} )
							f108_local13.id = "players"
							self:addElement( f108_local13 )
							f108_local14 = LUI.UIHorizontalList.new( {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = teamHeaderHeight( f108_arg2 ) + f108_local12,
								bottom = 0,
								left = 0,
								right = 0,
								alignment = LUI.HorizontalAlignment.Right
							} )
							f108_local14.id = "rhs"
							self:addElement( f108_local14 )
							f108_local19 = f0_local1( f108_arg2 )
							local f108_local20, f108_local15 = nil
							f108_local20 = f108_local12 + rowHeight( f108_arg2 ) - f108_local19.Height
							f108_local15 = (rowHeight( f108_arg2 ) - f108_local19.Height) / 2
							self.dynamicColumnStrings = {}
							for f108_local22, f108_local23 in ipairs( f108_local9 ) do
								assert( f108_local23.width )
								local f108_local24 = LUI.UIElement.new( {
									alpha = 1,
									alignment = LUI.Alignment.Center,
									topAnchor = true,
									bottomAnchor = false,
									leftAnchor = true,
									rightAnchor = false,
									top = f108_local15,
									left = 0,
									width = f108_local23.width,
									height = f108_local19.Height
								} )
								f108_local24.id = "container" .. f108_local22
								f108_local24:setPriority( -f108_local22 )
								f108_local14:addElement( f108_local24 )
								if not f108_local23.factory then
									local f108_local21 = LUI.UIText.new( {
										alignment = LUI.Alignment.Center,
										topAnchor = false,
										bottomAnchor = false,
										leftAnchor = true,
										rightAnchor = false,
										left = 0,
										top = -f108_local19.Height / 2,
										width = f108_local23.width,
										height = f108_local19.Height,
										font = f108_local19.Font,
										color = ScoreboardShared.CellColor,
										alpha = ScoreboardShared.CellAlpha,
										spacing = f108_local20
									} )
									f108_local21.id = "columnElement" .. f108_local22
									f108_local24:addElement( f108_local21 )
									self.dynamicColumnStrings[f108_local22] = {
										weak_textElement = setmetatable( {
											value = f108_local21
										}, {
											__mode = "v"
										} ),
										values = {},
										changed = true
									}
								end
							end
							self:registerEventHandler( "refresh_scoreboard", function ( element, event )
								local f110_local0 = Game.GetPlayerTeam()
								if MLG.IsMLGSpectator() or f110_local0 == Teams.spectator then
									f110_local0 = Teams.allies
								end
								local f110_local1 = f108_arg0 == f110_local0
								local f110_local2, f110_local3, f110_local4, f110_local5, f110_local6 = scoreboardMeasurements( f108_arg0, f108_arg2 )
								if f108_local13:getNumChildren() ~= f110_local2 then
									for f110_local10, f110_local11 in pairs( element.dynamicColumnStrings ) do
										f110_local11.values = {}
										f110_local11.changed = true
									end
								end
								while f110_local2 < f108_local13:getNumChildren() and f108_local13:getNumChildren() > 0 do
									local f110_local7 = f108_local13:getLastChild()
									f110_local7:close()
								end
								while f108_local13:getNumChildren() < f110_local2 do
									f108_local13:addElement( scoreboardRow( f108_arg0, f108_local13:getNumChildren() + 1, f108_arg2, f108_arg1, f108_local10 ) )
								end
								f108_local13:processEvent( {
									name = "refresh_row"
								} )
								local f110_local7 = f108_arg2 and 0 or -f110_local5 / 2 + f110_local6
								if f110_local1 then
									if element.top ~= f110_local7 then
										element:registerAnimationState( "default", {
											topAnchor = f108_arg2,
											bottomAnchor = false,
											leftAnchor = true,
											rightAnchor = true,
											top = f110_local7,
											height = f110_local3,
											left = 0,
											right = 0
										} )
										element:animateToState( "default" )
										element.top = f110_local7
									end
								else
									f110_local7 = f110_local7 + teamSpacing( f108_arg2 ) + f110_local4
									if element.top ~= f110_local7 then
										element:registerAnimationState( "default", {
											topAnchor = f108_arg2,
											bottomAnchor = false,
											leftAnchor = true,
											rightAnchor = true,
											top = f110_local7,
											height = f110_local3,
											left = 0,
											right = 0
										} )
										element:animateToState( "default" )
										element.top = f110_local7
									end
								end
								if f108_local4 ~= nil then
									if f108_arg2 then
										local f110_local8, f110_local9, f110_local10, f110_local11, f110_local12 = scoreboardMeasurements( f108_arg0, f108_arg2 )
										if f110_local8 == 0 then
											f108_local5:hide()
										else
											f108_local5:setAlpha( 0.15 )
											local f110_local13 = 256
											local f110_local14 = 160
											local f110_local15 = 48
											local f110_local16 = f110_local8 * rowHeight( f108_arg2 ) / f110_local14 * f110_local13
											f108_local5:registerAnimationState( "resize", {
												leftAnchor = false,
												rightAnchor = false,
												left = -f110_local16 / 2,
												right = f110_local16 / 2,
												topAnchor = true,
												rightAnchor = false,
												top = teamHeaderHeight( f108_arg2 ) - f110_local16 / f110_local13 * f110_local15,
												height = f110_local16
											} )
											f108_local5:animateToState( "resize" )
										end
									else
										f108_local5:hide()
									end
									if f110_local3 ~= f108_local4.boardHeight then
										f108_local4:registerAnimationState( "default", {
											topAnchor = true,
											bottomAnchor = false,
											leftAnchor = true,
											rightAnchor = true,
											top = 0,
											height = f110_local3,
											left = 0,
											right = 0
										} )
										f108_local4:animateToState( "default" )
										f108_local4.height = f110_local3
									end
								end
								if f108_arg2 then
									if f108_local6.friendly ~= nil then
										f108_local6:animateToState( "black" )
										f108_local6.friendly = nil
									end
								elseif f108_local6.friendly ~= f110_local1 then
									local f110_local8 = f108_local6
									local f110_local9 = f110_local8
									f110_local8 = f110_local8.animateToState
									local f110_local10
									if f110_local1 then
										f110_local10 = "default"
										if not f110_local10 then
										
										else
											f110_local8( f110_local9, f110_local10 )
											f108_local6.friendly = f110_local1
										end
									end
									f110_local10 = "enemy"
								end
								local f110_local8
								if f110_local1 then
									f110_local8 = "TeamScoreFriendly"
									if not f110_local8 then
									
									else
										if f108_local7 and f108_local8 and f108_local7.binding ~= f110_local8 then
											local f110_local9 = Engine.Localize( f108_local8 )
											if Engine.IsZombiesMode() then
												f110_local9 = Engine.ToUpperCase( f110_local9 )
											end
											f108_local7:setupUIBindText( f110_local8, f110_local9 )
											f108_local7.binding = f110_local8
										end
										local f110_local9 = 1
										local f110_local10 = f108_local13:getFirstChild()
										while f110_local10 ~= nil do
											for f110_local14, f110_local15 in ipairs( f110_local10.dynamicColumns ) do
												assert( f110_local15.source )
												assert( f110_local15.instance )
												local f110_local16 = element.dynamicColumnStrings[f110_local14]
												if f110_local15.instance.currentValue and f110_local16 and f110_local16.values[f110_local9] ~= f110_local15.instance.currentValue then
													f110_local16.values[f110_local9] = f110_local15.instance.currentValue
													f110_local16.changed = true
												end
											end
											f110_local10 = f110_local10:getNextSibling()
											f110_local9 = f110_local9 + 1
										end
										for f110_local14, f110_local15 in pairs( element.dynamicColumnStrings ) do
											if f110_local15.changed and f110_local15.weak_textElement.value ~= nil then
												local f110_local16 = ""
												for f110_local17 = 1, #f110_local15.values, 1 do
													f110_local16 = f110_local16 .. f110_local15.values[f110_local17] .. "\n"
												end
												f110_local15.weak_textElement.value:setText( f110_local16 )
												f110_local15.changed = false
											end
										end
									end
								end
								f110_local8 = "TeamScoreEnemy"
							end )
							if not f108_arg1 then
								self:processEvent( {
									name = "refresh_scoreboard"
								} )
								f108_local16 = LUI.UITimer.new( 250, {
									name = "refresh_scoreboard"
								}, nil, false, self, false )
								f108_local16.id = "refreshTimer"
								self:addElement( f108_local16 )
							end
							return self
						end
					end
					f108_local10 = ScoreboardShared.HeaderFont
				end
			end
			f108_local11 = Swatches.HUD.Enemies
		end
	end
	f108_local8 = Swatches.HUD.Allies
end

function refreshPracticeRoundStat( f111_arg0, f111_arg1 )
	local f111_local0 = Engine.GetFirstActiveController()
	local f111_local1 = HudGetRoundBestStat( f111_arg0.properties.stat )
	f111_arg0.currentBest:setText( f111_local1 )
	local f111_local2 = HudGetPersonalBestStat( f111_arg0.properties.stat )
	f111_arg0.allTimeBest:setText( f111_local2 )
	if f111_local1 > 0 and f111_local2 <= f111_local1 then
		f111_arg0.currentBest:animateToState( "newBest" )
	else
		f111_arg0.currentBest:animateToState( "default" )
	end
end

function practiceRoundStatsBoardHeader()
	local f112_local0 = CoD.TextSettings.TitleFontTiny
	local f112_local1 = 6
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = 0,
		width = practiceRoundStatsListWidth,
		height = practiceRoundStatItemHeight
	} )
	self:addElement( LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		color = {
			r = 1,
			g = 1,
			b = 1
		},
		alpha = 0.1
	} ) )
	self:addElement( LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = true,
		left = practiceRoundStatsCol1Width,
		width = 1,
		bottom = -1,
		alpha = 0.3
	} ) )
	self:addElement( LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = true,
		left = practiceRoundStatsCol1Width + practiceRoundStatsCol2Width,
		width = 1,
		bottom = -1,
		alpha = 0.3
	} ) )
	self:addElement( LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		height = 1.1,
		bottom = 0,
		alpha = 0.3
	} ) )
	local f112_local3 = LUI.UIText.new( {
		font = f112_local0.Font,
		alignment = LUI.Alignment.Left,
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 5,
		top = f112_local1,
		right = practiceRoundStatsCol1Width,
		height = f112_local0.Height,
		color = {
			r = 1,
			g = 1,
			b = 1
		},
		alpha = 0.5
	} )
	f112_local3:setText( Engine.Localize( "@LUA_MENU_MATCH_BREAKDOWN" ) )
	self:addElement( f112_local3 )
	local f112_local4 = LUI.UIText.new( {
		font = f112_local0.Font,
		alignment = LUI.Alignment.Center,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = practiceRoundStatsCol1Width,
		top = f112_local1,
		right = -practiceRoundStatsCol3Width,
		height = f112_local0.Height,
		color = {
			r = 1,
			g = 1,
			b = 1
		},
		alpha = 0.5
	} )
	f112_local4:setText( Engine.Localize( "@LUA_MENU_MATCH" ) )
	self:addElement( f112_local4 )
	local f112_local5 = LUI.UIText.new( {
		font = f112_local0.Font,
		alignment = LUI.Alignment.Center,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = practiceRoundStatsCol1Width + practiceRoundStatsCol2Width,
		right = 0,
		top = f112_local1,
		height = f112_local0.Height,
		color = {
			r = 1,
			g = 1,
			b = 1
		},
		alpha = 0.5
	} )
	f112_local5:setText( Engine.Localize( "@LUA_MENU_PERSONAL_BEST" ) )
	self:addElement( f112_local5 )
	return self
end

function practiceRoundStatsBoardRow( f113_arg0, f113_arg1 )
	local f113_local0 = CoD.TextSettings.TitleFontSmall
	local f113_local1 = 3
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		top = 0,
		width = practiceRoundStatsListWidth,
		height = practiceRoundStatItemHeight
	} )
	if self.properties == nil then
		self.properties = {}
	end
	self.properties.stat = f113_arg1
	self:addElement( LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		color = {
			r = 0,
			g = 0,
			b = 0
		},
		alpha = 0.15,
		left = 0,
		right = -0.5
	} ) )
	self:addElement( LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -1,
		bottom = 0,
		color = {
			r = 1,
			g = 1,
			b = 1
		},
		alpha = 0.1
	} ) )
	local f113_local3 = LUI.UIText.new( {
		font = f113_local0.Font,
		alignment = LUI.Alignment.Left,
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 5,
		top = f113_local1,
		right = practiceRoundStatsCol1Width,
		height = f113_local0.Height,
		color = {
			r = 0.87,
			g = 0.87,
			b = 0.87
		}
	} )
	f113_local3:setText( f113_arg0 )
	self:addElement( f113_local3 )
	
	local currentBest = LUI.UIText.new( {
		font = f113_local0.Font,
		alignment = LUI.Alignment.Center,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = practiceRoundStatsCol1Width,
		top = f113_local1,
		right = -practiceRoundStatsCol3Width,
		height = f113_local0.Height,
		color = {
			r = 0.87,
			g = 0.87,
			b = 0.87
		}
	} )
	self:addElement( currentBest )
	self.currentBest = currentBest
	
	self.currentBest:registerAnimationState( "newBest", {
		color = Colors.s1.text_focused
	} )
	
	local allTimeBest = LUI.UIText.new( {
		font = f113_local0.Font,
		alignment = LUI.Alignment.Center,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = practiceRoundStatsCol1Width + practiceRoundStatsCol2Width,
		right = 0,
		top = f113_local1,
		height = f113_local0.Height,
		color = {
			r = 0.87,
			g = 0.87,
			b = 0.87
		}
	} )
	self:addElement( allTimeBest )
	self.allTimeBest = allTimeBest
	
	refreshPracticeRoundStat( self )
	self:registerEventHandler( "refresh_scoreboard", refreshPracticeRoundStat )
	return self
end

function practiceRoundMessages( f114_arg0 )
	local f114_local0 = ""
	local f114_local1 = 0
	if f114_arg0 then
		local f114_local2 = {
			{
				label = Engine.Localize( "@LUA_MENU_KILLS" ),
				stat = "kills"
			},
			{
				label = Engine.Localize( "@LUA_MENU_ASSISTS" ),
				stat = "assists"
			},
			{
				label = Engine.Localize( "@LUA_MENU_WEAPPERF_HEADSHOTS" ),
				stat = "headshots"
			},
			{
				label = Engine.Localize( "@LUA_MENU_HIGHEST_SCORE" ),
				stat = "totalGameScore"
			},
			{
				label = Engine.Localize( "@LUA_MENU_SCORE_PER_MINUTE" ),
				stat = "scorePerMinute"
			},
			{
				label = Engine.Localize( "@LUA_MENU_LONGEST_SCORESTREAK" ),
				stat = "mostScorePerLife"
			},
			{
				label = Engine.Localize( "@LUA_MENU_HIGHEST_KILLSTREAK" ),
				stat = "longestkillstreak"
			}
		}
		local f114_local3 = -1
		local f114_local4 = nil
		for f114_local9, f114_local10 in ipairs( f114_local2 ) do
			local f114_local11 = HudGetRoundBestStat( f114_local10.stat )
			local f114_local12 = HudGetPersonalBestStat( f114_local10.stat )
			if f114_local11 > 0 and f114_local12 <= f114_local11 then
				f114_local1 = f114_local1 + 1
			end
			local f114_local8 = 0
			if f114_local12 > 0 then
				f114_local8 = f114_local11 / f114_local12
			end
			if f114_local3 < f114_local8 then
				f114_local3 = f114_local8
				f114_local4 = f114_local9
			end
		end
		if f114_local1 > 1 then
			f114_local0 = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_NEW_RECORDS", f114_local1 )
		elseif f114_local1 > 0 then
			f114_local0 = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_NEW_RECORD" )
		elseif f114_local1 == 0 and f114_local3 > 0.7 then
			f114_local0 = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_NO_NEW_RECORD", f114_local2[f114_local4].label, HudGetPersonalBestStat( f114_local2[f114_local4].stat ) )
		end
	end
	return f114_local0
end

function practiceRoundStatsBoard( menu, controller )
	local self = LUI.UIElement.new()
	if not controller then
		local f115_local1 = 0
		if Engine.UsingSplitscreenUpscaling() and Engine.IsCoreMode() then
			f115_local1 = -0.4
		end
		self:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = false,
			top = 0,
			bottom = 0,
			left = -practiceRoundStatsListWidth / 2,
			width = practiceRoundStatsListWidth,
			scale = f115_local1
		} )
	else
		self:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			right = 0,
			width = practiceRoundStatsListWidth
		} )
	end
	self:animateToState( "default" )
	self.id = "practiceRoundStatsBoard"
	if not controller then
		self:addElement( scoreboardHeader( menu, controller ) )
	end
	local f115_local1 = practiceRoundMessages( menu )
	local f115_local2 = practiceRoundMessageFont.Height
	local f115_local3 = LUI.UIText.new( {
		font = practiceRoundMessageFont.Font,
		color = Colors.s1.text_focused,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -(practiceRoundStatsListHeight + f115_local2) * 0.5,
		height = practiceRoundMessageFont.Height
	} )
	self:addElement( f115_local3 )
	f115_local3:setText( f115_local1 )
	local f115_local4 = LUI.UIBackgroundPanel.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		height = practiceRoundStatsListHeight,
		top = -(practiceRoundStatsListHeight + f115_local2) * 0.5 + f115_local2
	} )
	self:addElement( f115_local4 )
	local f115_local5 = LUI.UIVerticalList.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f115_local4:addElement( f115_local5 )
	f115_local5:addElement( practiceRoundStatsBoardHeader() )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_KILLS" ), "kills" ) )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_ASSISTS" ), "assists" ) )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_WEAPPERF_HEADSHOTS" ), "headshots" ) )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_HIGHEST_SCORE" ), "totalGameScore" ) )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_SCORE_PER_MINUTE" ), "scorePerMinute" ) )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_LONGEST_SCORESTREAK" ), "mostScorePerLife" ) )
	f115_local5:addElement( practiceRoundStatsBoardRow( Engine.Localize( "@LUA_MENU_HIGHEST_KILLSTREAK" ), "longestkillstreak" ) )
	self:processEvent( {
		name = "refresh_scoreboard"
	} )
	local f115_local6 = LUI.UITimer.new( 250, {
		name = "refresh_scoreboard"
	}, nil, false, self, false )
	f115_local6.id = "refreshTimer"
	self:addElement( f115_local6 )
	return self
end

function calculateFirstColumnWidth( f116_arg0, f116_arg1, f116_arg2 )
	local f116_local0 = baseWidth( f116_arg0 )
	if f116_arg0 then
		f116_local0 = f116_local0 * 2 + f0_local2( f116_arg0, f116_arg1, f116_arg2 )
	end
	return f116_local0
end

function calculateScoreboardWidth( f117_arg0, f117_arg1, f117_arg2 )
	local f117_local0 = calculateFirstColumnWidth( f117_arg0, f117_arg1, f117_arg2 )
	for f117_local4, f117_local5 in ipairs( getColumnsForCurrentGameMode( f117_arg0 ) ) do
		assert( f117_local5.width )
		f117_local0 = f117_local0 + f117_local5.width
	end
	return f117_local0
end

function scoreboardInternal( f118_arg0, f118_arg1 )
	local f118_local0 = Game.GetPlayerTeam()
	if MLG.IsMLGSpectator() or f118_local0 == Teams.spectator then
		f118_local0 = Teams.allies
	end
	local f118_local1 = GameX.GetPlayerOpposingTeam( f118_local0 )
	local f118_local2 = calculateScoreboardWidth( f118_arg1, f118_local0, f118_local1 )
	local self = LUI.UIElement.new()
	if not f118_arg1 then
		local f118_local4 = 0
		if Engine.UsingSplitscreenUpscaling() and Engine.IsCoreMode() then
			f118_local4 = -0.4
		end
		self:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = false,
			top = 0,
			bottom = 0,
			left = -f118_local2 / 2,
			width = f118_local2,
			scale = f118_local4
		} )
	else
		self:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			right = 0,
			width = f118_local2
		} )
		self:registerEventHandler( "refresh_scoreboard", function ( element, event )
			local f119_local0 = true
			local f119_local1 = Game.GetPlayerTeam()
			if MLG.IsMLGSpectator() or f119_local1 == Teams.spectator then
				f119_local1 = Teams.allies
			end
			element:registerAnimationState( "refresh", {
				leftAnchor = false,
				rightAnchor = true,
				right = 0,
				width = calculateScoreboardWidth( f119_local0, f119_local1, GameX.GetPlayerOpposingTeam( f119_local1 ) )
			} )
			element:animateToState( "refresh", 0 )
		end )
	end
	self:animateToState( "default" )
	self.id = "scoreboardInternal"
	if not f118_arg1 then
		self:addElement( scoreboardHeader( f118_arg0, f118_arg1 ) )
	end
	self:addElement( scoreboardTeam( f118_local0, f118_arg0, f118_arg1 ) )
	if GameX.GetGameMode() ~= "horde" and GameX.GetGameMode() ~= "zombies" then
		local f118_local5 = nil
		if f118_local0 ~= Teams.free then
			self:addElement( scoreboardTeam( f118_local1, f118_arg0, f118_arg1 ) )
		end
	end
	self:registerEventHandler( "playerstate_client_changed", MBh.EmitEvent( "refresh_scoreboard" ) )
	self:processEvent( {
		name = "refresh_scoreboard"
	} )
	if not f118_arg0 then
		local f118_local5 = LUI.UITimer.new( 250, {
			name = "refresh_scoreboard"
		}, nil, false, self, false )
		f118_local5.id = "refreshTimer"
		self:addElement( f118_local5 )
	end
	if not f118_arg0 and not MLG.IsMLGSpectator() then
		local f118_local5 = function ( f120_arg0, f120_arg1 )
			f120_arg0.focus.rank = f120_arg0.focus.rank + f120_arg1
			local f120_local0 = f120_arg0.focus
			local f120_local1 = f120_arg0.focus
			f120_local0.team, f120_local1.rank = SanitizeTeamAndRank( f120_arg0.focus.team, f120_arg0.focus.rank )
			f120_arg0:processEvent( {
				name = "hilite_scoreboard_row",
				team = f120_arg0.focus.team,
				rank = f120_arg0.focus.rank
			} )
		end
		
		self:registerEventHandler( "gamepad_button", function ( element, event )
			if not event.down then
				return 
			elseif event.qualifier == "dpad" or not Engine.IsGamepadEnabled() then
				if event.button == "up" then
					f118_local5( element, -1 )
				elseif event.button == "down" then
					f118_local5( element, 1 )
				end
			elseif event.button == "alt1" then
				local f121_local0 = Game.GetPlayerScoreInfoAtRank( element.focus.team, element.focus.rank )
				if f121_local0 and f121_local0.client and f0_local0( f121_local0.client ) then
					Game.TogglePlayerMute( f121_local0.client )
				end
			end
		end )
		self.focus = {}
		local f118_local6 = self.focus
		local f118_local7 = self.focus
		local f118_local8 = GameX.gameModeIsFFA() and Teams.free or Teams.allies
		f118_local7.rank = 1
		f118_local6.team = f118_local8
		f118_local5( self, 0 )
		f118_local6 = table.insert
		f118_local7 = Engine.GetLuiRoot()
		f118_local6( f118_local7.inputHungryElements, self )
	end
	return self
end

function scoreboard( f122_arg0, f122_arg1 )
	if not f122_arg1 then
		f122_arg1 = {}
	end
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "scoreboard"
	self.isScoreboardOpen = function ( f123_arg0 )
		return f123_arg0.scoreboard ~= nil
	end
	
	local f122_local1 = function ( f124_arg0, f124_arg1 )
		local f124_local0 = true
		if Engine.IsSurvivalMode() then
			local f124_local1 = Engine.GetLuiRoot()
			if f124_local1 then
				f124_local0 = not f124_local1:IsMenuOpenAndVisible( "hordeArmoryDef" )
			end
		end
		if not f124_arg0.scoreboard and f124_local0 then
			if GameX.IsPracticeRound() then
				f124_arg0.scoreboard = practiceRoundStatsBoard( f122_arg1.final, false )
			else
				local f124_local1 = scoreboardInternal
				local f124_local2 = f122_arg1.final
				local f124_local3 = MLG.IsMLGSpectator()
				if f124_local3 then
					if not f122_arg1.final then
						if f124_arg1 then
							f124_local3 = not f124_arg1.showLargeScoreboard
						else
							f124_local3 = true
						end
					else
						f124_local3 = false
					end
				end
				f124_arg0.scoreboard = f124_local1( f124_local2, f124_local3 )
			end
			f124_arg0:addElement( f124_arg0.scoreboard )
			if Engine.IsZombiesMode() then
				f124_arg0.zmRoundTime = MakeZombiesRoundTime()
				f124_arg0:addElement( f124_arg0.zmRoundTime )
			end
		end
	end
	
	local f122_local2 = function ( f125_arg0 )
		if f125_arg0.scoreboard then
			f125_arg0.scoreboard:close()
			f125_arg0.scoreboard = nil
			if Engine.IsZombiesMode() then
				f125_arg0.zmRoundTime:close()
				f125_arg0.zmRoundTime = nil
			end
		end
	end
	
	if f122_arg1.final then
		local f122_local3 = 0.5
		if Engine.IsZombiesMode() then
			f122_local3 = 0.2
		end
		local f122_local4 = LUI.UIImage.new( {
			material = RegisterMaterial( "white" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			color = Colors.black,
			alpha = f122_local3
		} )
		f122_local4.id = "darken"
		self:addElement( f122_local4 )
		f122_local1( self )
	else
		self:registerEventHandler( "open_scoreboard", f122_local1 )
		self:registerEventHandler( "close_scoreboard", f122_local2 )
		self:registerEventHandler( "toggle_scoreboard", function ( element, event )
			if not CoD.UsingController() or not event.keyUp then
				if element.scoreboard then
					f122_local2( element )
				else
					f122_local1( element )
				end
				element:dispatchEventToRoot( {
					name = "toggle_cam_header",
					scoreboardExists = element.scoreboard ~= nil
				} )
			end
		end )
	end
	return self
end

LUI.MenuBuilder.registerType( "scoreboard", scoreboard )
LUI.FlowManager.RegisterStackPushBehaviour( "scoreboard", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "scoreboard", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LockTable( _M )
