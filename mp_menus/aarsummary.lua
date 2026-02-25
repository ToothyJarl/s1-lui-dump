local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 588
f0_local1 = 28
f0_local2 = 113
local f0_local3 = 120
local f0_local4 = 170
local f0_local5 = 6
local f0_local6 = "--"
local f0_local7 = function ()
	return GameX.IsRankedMatch()
end

function ShowXpBreakdown()
	return GameX.IsRankedMatch()
end

local f0_local8 = function ()
	return Engine.SplitscreenPlayerCount() > 1
end

local f0_local9 = function ()
	if f0_local8() then
		return f0_local0 + f0_local3 + f0_local4
	else
		return f0_local0
	end
end

local f0_local10 = function ( f5_arg0 )
	local f5_local0 = AAR.GetRoundMatchXP( f5_arg0 )
	local f5_local1 = AAR.GetRoundMiscXP( f5_arg0 )
	local f5_local2 = AAR.GetRoundScoreXP( f5_arg0 )
	local f5_local3 = AAR.GetRoundChallengeXP( f5_arg0 )
	local f5_local4 = AAR.GetRoundTotalXP( f5_arg0 )
	local f5_local5 = f5_local2 + f5_local1
	local f5_local6 = AAR.GetRoundClanXP( f5_arg0 )
	local f5_local7 = {
		{
			label = "",
			value = f5_local4
		},
		{
			label = Engine.Localize( "@LUA_MENU_AAR_MATCH_XP" ),
			value = f5_local5
		},
		{
			label = Engine.Localize( "@MPUI_MATCHBONUS" ),
			value = f5_local0
		},
		{
			label = Engine.Localize( "@LUA_MENU_CHALLENGE_BONUS" ),
			value = f5_local3
		}
	}
	if Clan.IsEnabled() then
		table.insert( f5_local7, {
			label = Engine.Localize( "LUA_MENU_CLAN_WARS_BONUS" ),
			value = f5_local6
		} )
	end
	return f5_local7
end

local f0_local11 = function ( f6_arg0 )
	local f6_local0 = {}
	local f6_local1 = AAR.GetLocalPlayer( f6_arg0 )
	local f6_local2 = 0
	local f6_local3 = 0
	local f6_local4 = 0
	local f6_local5 = 0
	local f6_local6 = 0
	local f6_local7 = 0
	local f6_local8 = 0
	local f6_local9 = 0
	local f6_local10 = 0
	local f6_local11 = 0
	local f6_local12 = 0
	local f6_local13 = 0
	local f6_local14 = 0
	local f6_local15 = 0
	if Engine.IsSurvivalMode() then
		if f0_local8() then
			f6_arg0 = Lobby.GetControllerForSplitScreenSlot( 0 )
		end
		f6_local1 = AAR.GetLocalPlayer( f6_arg0 )
		local f6_local16 = 0
		local f6_local17 = 0
		local f6_local18 = 0
		local f6_local19 = 0
		local f6_local20 = 0
		local f6_local21 = 0
		local f6_local22 = 0
		local f6_local23 = 0
		local f6_local24 = 0
		local f6_local25 = 0
		local f6_local26 = 0
		local f6_local27 = 0
		local f6_local28 = 0
		local f6_local29 = 0
		local f6_local30 = 0
		local f6_local31 = 0
		local f6_local32 = 0
		local f6_local33 = 0
		if f6_local1 then
			f6_local16 = AAR.GetHordeStat( f6_arg0, "roundsTotal" )
			f6_local17 = AAR.GetHordeStat( f6_arg0, "scoreTotal" )
			f6_local18 = AAR.GetHordeStat( f6_arg0, "killsTotal" )
			f6_local19 = AAR.GetHordeStat( f6_arg0, "cratesTotal" )
			f6_local20 = AAR.GetHordeStat( f6_arg0, "revivesTotal" )
			f6_local21 = AAR.GetHordeStat( f6_arg0, "objectivesTotal" )
			f6_local22 = AAR.GetHordeStat( f6_arg0, "meleeKillsTotal" )
			f6_local23 = AAR.GetHordeStat( f6_arg0, "headshotKillsTotal" )
			f6_local24 = AAR.GetHordeStat( f6_arg0, "timePlayedTotal" )
			f6_local25 = AAR.GetHordeStat( f6_arg0, "roundsBest" )
			f6_local26 = AAR.GetHordeStat( f6_arg0, "scoreBest" )
			f6_local27 = AAR.GetHordeStat( f6_arg0, "killsBest" )
			f6_local28 = AAR.GetHordeStat( f6_arg0, "cratesBest" )
			f6_local29 = AAR.GetHordeStat( f6_arg0, "revivesBest" )
			f6_local30 = AAR.GetHordeStat( f6_arg0, "objectivesBest" )
			f6_local31 = AAR.GetHordeStat( f6_arg0, "meleeKillsBest" )
			f6_local32 = AAR.GetHordeStat( f6_arg0, "headshotKillsBest" )
			f6_local33 = AAR.GetHordeStat( f6_arg0, "timePlayedBest" )
			local f6_local34 = 65536
			local f6_local35 = 2147483648
			if f6_local22 < 0 then
				f6_local22 = f6_local34 + f6_local22
			end
			if f6_local23 < 0 then
				f6_local23 = f6_local34 + f6_local23
			end
			if f6_local25 < 0 then
				f6_local25 = f6_local34 + f6_local25
			end
			if f6_local27 < 0 then
				f6_local27 = f6_local34 + f6_local27
			end
			if f6_local28 < 0 then
				f6_local28 = f6_local34 + f6_local28
			end
			if f6_local29 < 0 then
				f6_local29 = f6_local34 + f6_local29
			end
			if f6_local30 < 0 then
				f6_local30 = f6_local34 + f6_local30
			end
			if f6_local31 < 0 then
				f6_local31 = f6_local34 + f6_local31
			end
			if f6_local32 < 0 then
				f6_local32 = f6_local34 + f6_local32
			end
			f6_local24 = Engine.FormatTimeHoursMinutesSeconds( f6_local24 )
			f6_local33 = Engine.FormatTimeHoursMinutesSeconds( f6_local33 )
		end
		if f0_local8() then
			local f6_local34 = Lobby.GetControllerForSplitScreenSlot( 1 )
			f6_local1 = AAR.GetLocalPlayer( f6_local34 )
			local f6_local35 = 0
			local f6_local36 = 0
			local f6_local37 = 0
			local f6_local38 = 0
			local f6_local39 = 0
			local f6_local40 = 0
			local f6_local41 = 0
			local f6_local42 = 0
			local f6_local43 = 0
			local f6_local44 = 0
			local f6_local45 = 0
			local f6_local46 = 0
			local f6_local47 = 0
			local f6_local48 = 0
			local f6_local49 = 0
			local f6_local50 = 0
			local f6_local51 = 0
			local f6_local52 = 0
			if f6_local1 then
				f6_local35 = AAR.GetHordeStat( f6_local34, "roundsTotal" )
				f6_local36 = AAR.GetHordeStat( f6_local34, "scoreTotal" )
				f6_local37 = AAR.GetHordeStat( f6_local34, "killsTotal" )
				f6_local38 = AAR.GetHordeStat( f6_local34, "cratesTotal" )
				f6_local39 = AAR.GetHordeStat( f6_local34, "revivesTotal" )
				f6_local40 = AAR.GetHordeStat( f6_local34, "objectivesTotal" )
				f6_local41 = AAR.GetHordeStat( f6_local34, "meleeKillsTotal" )
				f6_local42 = AAR.GetHordeStat( f6_local34, "headshotKillsTotal" )
				f6_local43 = AAR.GetHordeStat( f6_local34, "timePlayedTotal" )
				f6_local44 = AAR.GetHordeStat( f6_local34, "roundsBest" )
				f6_local45 = AAR.GetHordeStat( f6_local34, "scoreBest" )
				f6_local46 = AAR.GetHordeStat( f6_local34, "killsBest" )
				f6_local47 = AAR.GetHordeStat( f6_local34, "cratesBest" )
				f6_local48 = AAR.GetHordeStat( f6_local34, "revivesBest" )
				f6_local49 = AAR.GetHordeStat( f6_local34, "objectivesBest" )
				f6_local50 = AAR.GetHordeStat( f6_local34, "meleeKillsBest" )
				f6_local51 = AAR.GetHordeStat( f6_local34, "headshotKillsBest" )
				f6_local52 = AAR.GetHordeStat( f6_local34, "timePlayedBest" )
				local f6_local53 = 65536
				local f6_local54 = 2147483648
				if f6_local41 < 0 then
					f6_local41 = f6_local53 + f6_local41
				end
				if f6_local42 < 0 then
					f6_local42 = f6_local53 + f6_local42
				end
				if f6_local44 < 0 then
					f6_local44 = f6_local53 + f6_local44
				end
				if f6_local46 < 0 then
					f6_local46 = f6_local53 + f6_local46
				end
				if f6_local47 < 0 then
					f6_local47 = f6_local53 + f6_local47
				end
				if f6_local48 < 0 then
					f6_local48 = f6_local53 + f6_local48
				end
				if f6_local49 < 0 then
					f6_local49 = f6_local53 + f6_local49
				end
				if f6_local50 < 0 then
					f6_local50 = f6_local53 + f6_local50
				end
				if f6_local51 < 0 then
					f6_local51 = f6_local53 + f6_local51
				end
				f6_local43 = Engine.FormatTimeHoursMinutesSeconds( f6_local43 )
				f6_local52 = Engine.FormatTimeHoursMinutesSeconds( f6_local52 )
			end
			table.insert( f6_local0, {
				label = Engine.Localize( "@HORDE_ARMORY_ROUND" ),
				value = f6_local16,
				best = f6_local25,
				value2 = f6_local35,
				best2 = f6_local44
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_SCORE" ),
				value = f6_local17,
				best = f6_local26,
				value2 = f6_local36,
				best2 = f6_local45
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_KILLS" ),
				value = f6_local18,
				best = f6_local27,
				value2 = f6_local37,
				best2 = f6_local46
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_OBJECTIVES_COMPLETED" ),
				value = f6_local21,
				best = f6_local30,
				value2 = f6_local40,
				best2 = f6_local49
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_SUPPORT_DROPS" ),
				value = f6_local19,
				best = f6_local28,
				value2 = f6_local38,
				best2 = f6_local47
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_REVIVES" ),
				value = f6_local20,
				best = f6_local29,
				value2 = f6_local39,
				best2 = f6_local48
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_MELEEKILLS" ),
				value = f6_local22,
				best = f6_local31,
				value2 = f6_local41,
				best2 = f6_local50
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_HEADSHOTKILLS" ),
				value = f6_local23,
				best = f6_local32,
				value2 = f6_local42,
				best2 = f6_local51
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_TIME" ),
				value = f6_local24,
				best = f6_local33,
				value2 = f6_local43,
				best2 = f6_local52
			} )
		else
			table.insert( f6_local0, {
				label = Engine.Localize( "@HORDE_ARMORY_ROUND" ),
				value = f6_local16,
				best = f6_local25
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_SCORE" ),
				value = f6_local17,
				best = f6_local26
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_KILLS" ),
				value = f6_local18,
				best = f6_local27
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_OBJECTIVES_COMPLETED" ),
				value = f6_local21,
				best = f6_local30
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_SUPPORT_DROPS" ),
				value = f6_local19,
				best = f6_local28
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_REVIVES" ),
				value = f6_local20,
				best = f6_local29
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_MELEEKILLS" ),
				value = f6_local22,
				best = f6_local31
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_HEADSHOTKILLS" ),
				value = f6_local23,
				best = f6_local32
			} )
			table.insert( f6_local0, {
				label = Engine.Localize( "@LUA_MENU_TIME" ),
				value = f6_local24,
				best = f6_local33
			} )
		end
	else
		if f6_local1 then
			f6_local2 = AAR.GetPlayerStat( f6_local1, "score" )
			f6_local3 = AAR.GetPlayerStat( f6_local1, "kills" )
			f6_local4 = AAR.GetPlayerStat( f6_local1, "deaths" )
			f6_local5 = AAR.GetPlayerStat( f6_local1, "assists" )
			f6_local6 = AAR.GetPlayerStat( f6_local1, "extrascore0" )
			f6_local7 = f6_local3
			if f6_local4 > 0 then
				f6_local7 = string.format( "%.2f", tostring( f6_local3 / f6_local4 ) )
			end
			f6_local8 = AAR.GetRoundStat( f6_arg0, "killStreak" )
			f6_local9 = AAR.GetPlayerStat( f6_local1, "headshots" )
			if f0_local7() then
				f6_local10 = string.format( "%.2f", tonumber( AAR.GetPersonalBest( f6_arg0, "kdratio" ) ) / 100 )
				f6_local11 = AAR.GetPersonalBest( f6_arg0, "kills" )
				f6_local12 = AAR.GetPersonalBest( f6_arg0, "deaths" )
				f6_local13 = AAR.GetPersonalBest( f6_arg0, "assists" )
				f6_local14 = AAR.GetPersonalBest( f6_arg0, "longestkillstreak" )
				f6_local15 = AAR.GetPersonalBest( f6_arg0, "headshots" )
			end
		end
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_SCORE" ),
			value = f6_local2,
			best = f0_local6
		} )
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_KD_RATIO" ),
			value = f6_local7,
			best = f6_local10
		} )
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_KILLS" ),
			value = f6_local3,
			best = f6_local11
		} )
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_DEATHS" ),
			value = f6_local4,
			best = f6_local12
		} )
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_ASSISTS" ),
			value = f6_local5,
			best = f6_local13
		} )
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_LONGEST_SCORESTREAK" ),
			value = f6_local8,
			best = f6_local14
		} )
		table.insert( f6_local0, {
			label = Engine.Localize( "@LUA_MENU_WEAPPERF_HEADSHOTS" ),
			value = f6_local9,
			best = f6_local15
		} )
	end
	if Engine.GetDvarBool( "loot_showPlayTime" ) then
		local f6_local16 = Engine.Loot_GetLastReportedPlayTime()
		local f6_local17 = Engine.Loot_GetLastActivityRewards()
		table.insert( f6_local0, {
			label = "Loot PlayTime",
			value = f6_local16,
			best = ""
		} )
		table.insert( f6_local0, {
			label = "Activity Rewards",
			value = f6_local17,
			best = ""
		} )
	end
	return f6_local0
end

local f0_local12 = function ( f7_arg0 )
	local f7_local0 = AAR.GetScopedData()
	local f7_local1 = f7_local0.controller
	local f7_local2 = nil
	local f7_local3 = f0_local10( f7_local1 )
	local f7_local4 = {}
	if not ShowXpBreakdown() then
		f7_local2 = Engine.Localize( "@LUA_MENU_MATCH_BREAKDOWN" )
	else
		f7_local2 = Engine.Localize( "@LUA_MENU_XP_MATCH_BREAKDOWN_CAPS" )
		for f7_local5 = 2, #f7_local3, 1 do
			f7_local4[#f7_local4 + 1] = {
				col1Text = f7_local3[f7_local5].label,
				col2Text = f7_local3[f7_local5].value,
				col3Text = f0_local6
			}
		end
		table.insert( f7_local4, {
			col1Text = "",
			col2Text = "",
			col3Text = ""
		} )
	end
	local f7_local5 = f0_local11( f7_local1 )
	for f7_local6 = 1, #f7_local5, 1 do
		table.insert( f7_local4, {
			col1Text = f7_local5[f7_local6].label,
			col2Text = f7_local5[f7_local6].value,
			col3Text = f7_local5[f7_local6].best
		} )
	end
	local f7_local6 = {
		[#f7_local6 + 1] = {
			type = "aar_stats_list_header",
			id = "XpBreakdownListHeaderID",
			properties = {
				col1Text = f7_local2,
				col2Text = Engine.Localize( "@LUA_MENU_MATCH" ),
				col3Text = Engine.Localize( "@LUA_MENU_PERSONAL_BEST" )
			}
		}
	}
	for f7_local7 = 1, #f7_local4, 1 do
		f7_local6[#f7_local6 + 1] = {
			type = "aar_stats_list_item",
			id = "aar_xp_item_" .. f7_local7,
			properties = {
				col1Text = f7_local4[f7_local7].col1Text,
				col2Text = f7_local4[f7_local7].col2Text,
				col3Text = f7_local4[f7_local7].col3Text,
				upIconAlpha = 0,
				downIconAlpha = 0
			}
		}
	end
	return f7_local6
end

local f0_local13 = function ( f8_arg0 )
	local f8_local0 = Engine.Localize( "@LUA_MENU_MATCH_BREAKDOWN" )
	local f8_local1 = {}
	local f8_local2 = AAR.GetScopedData()
	local f8_local3 = f0_local11( f8_local2.controller )
	local f8_local4 = {}
	if f0_local8() then
		for f8_local5 = 1, #f8_local3, 1 do
			table.insert( f8_local1, {
				col1Text = f8_local3[f8_local5].label,
				col2Text = f8_local3[f8_local5].value,
				col3Text = f8_local3[f8_local5].best,
				col4Text = f8_local3[f8_local5].value2,
				col5Text = f8_local3[f8_local5].best2
			} )
		end
		f8_local4[#f8_local4 + 1] = {
			type = "aar_stats_pre_list_header",
			id = "XpBreakdownPreListHeaderID",
			properties = {
				gameModeText = Engine.Localize( "@LUA_MENU_EXO_SURVIVAL_CAPS" ),
				player1Name = Engine.GetUsernameByController( Lobby.GetControllerForSplitScreenSlot( 0 ) ),
				player2Name = Engine.GetUsernameByController( Lobby.GetControllerForSplitScreenSlot( 1 ) )
			}
		}
		f8_local4[#f8_local4 + 1] = {
			type = "aar_stats_list_header",
			id = "XpBreakdownListHeaderID",
			properties = {
				col1Text = f8_local0,
				col2Text = Engine.Localize( "@LUA_MENU_MATCH" ),
				col3Text = Engine.Localize( "@LUA_MENU_PERSONAL_BEST" ),
				col4Text = Engine.Localize( "@LUA_MENU_MATCH" ),
				col5Text = Engine.Localize( "@LUA_MENU_PERSONAL_BEST" )
			}
		}
		for f8_local7 = 1, #f8_local1, 1 do
			f8_local4[#f8_local4 + 1] = {
				type = "aar_stats_list_item",
				id = "aar_xp_item_" .. f8_local7,
				properties = {
					col1Text = f8_local1[f8_local7].col1Text,
					col2Text = f8_local1[f8_local7].col2Text,
					col3Text = f8_local1[f8_local7].col3Text,
					col4Text = f8_local1[f8_local7].col4Text,
					col5Text = f8_local1[f8_local7].col5Text,
					upIconAlpha = 0,
					downIconAlpha = 0
				}
			}
		end
	else
		for f8_local5 = 1, #f8_local3, 1 do
			table.insert( f8_local1, {
				col1Text = f8_local3[f8_local5].label,
				col2Text = f8_local3[f8_local5].value,
				col3Text = f8_local3[f8_local5].best
			} )
		end
		f8_local4[#f8_local4 + 1] = {
			type = "aar_stats_list_header",
			id = "XpBreakdownListHeaderID",
			properties = {
				col1Text = f8_local0,
				col2Text = Engine.Localize( "@LUA_MENU_MATCH" ),
				col3Text = Engine.Localize( "@LUA_MENU_PERSONAL_BEST" )
			}
		}
		for f8_local5 = 1, #f8_local1, 1 do
			f8_local4[#f8_local4 + 1] = {
				type = "aar_stats_list_item",
				id = "aar_xp_item_" .. f8_local5,
				properties = {
					col1Text = f8_local1[f8_local5].col1Text,
					col2Text = f8_local1[f8_local5].col2Text,
					col3Text = f8_local1[f8_local5].col3Text,
					upIconAlpha = 0,
					downIconAlpha = 0
				}
			}
		end
	end
	return f8_local4
end

function aar_match_summary_main()
	local f9_local0 = AAR.SkipSummaryAnimation and 0 or 200
	local f9_local1 = 12
	if Clan.IsEnabled() then
		f9_local1 = f9_local1 + 1
	end
	local f9_local2 = 1
	local f9_local3 = 0
	local f9_local4 = AAR.SkipSummaryAnimation
	if not ShowXpBreakdown() then
		f9_local1 = 8
		f9_local2 = 0
	end
	if Engine.IsSurvivalMode() then
		if f0_local8() then
			return {
				type = "UIElement",
				id = "aar_match_summary_main_container",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true
					}
				},
				properties = {
					controller = 0
				},
				children = {
					{
						type = "aar_shared_elems",
						id = "aar_title_bar_id",
						properties = {
							navTabID = "aar_navigation_tab_summary_id",
							aarType = MBh.Property( "aarType" )
						}
					},
					{
						type = "UIBackgroundPanel",
						id = "aar_match_stats_widget_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = false,
								rightAnchor = false,
								top = AAR.Layout.NavTabBot + 121,
								left = -f0_local9() * 0.5,
								right = f0_local9() * 0.5,
								height = f0_local1 * 11,
								alpha = 1
							}
						},
						children = {
							{
								type = "UIVerticalList",
								id = "aar_match_stats_list_id",
								states = {
									default = {
										topAnchor = true,
										bottomAnchor = true,
										leftAnchor = true,
										rightAnchor = true,
										alpha = 1
									}
								},
								childrenFeeder = f0_local13
							}
						}
					}
				}
			}
		else
			return {
				type = "UIElement",
				id = "aar_match_summary_main_container",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true
					}
				},
				properties = {
					controller = 0
				},
				children = {
					{
						type = "aar_shared_elems",
						id = "aar_title_bar_id",
						properties = {
							navTabID = "aar_navigation_tab_summary_id",
							aarType = MBh.Property( "aarType" )
						}
					},
					{
						type = "UIBackgroundPanel",
						id = "aar_match_stats_widget_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = false,
								rightAnchor = false,
								top = AAR.Layout.NavTabBot + 121,
								left = -f0_local9() * 0.5,
								right = f0_local9() * 0.5,
								height = f0_local1 * 10,
								alpha = 1
							}
						},
						children = {
							{
								type = "UIVerticalList",
								id = "aar_match_stats_list_id",
								states = {
									default = {
										topAnchor = true,
										bottomAnchor = true,
										leftAnchor = true,
										rightAnchor = true,
										alpha = 1
									}
								},
								childrenFeeder = f0_local13
							}
						}
					}
				}
			}
		end
	else
		return {
			type = "UIElement",
			id = "aar_match_summary_main_container",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true
				}
			},
			properties = {
				controller = 0
			},
			handlers = {
				widget_initialized = function ( f10_arg0 )
					if AAR.SkipSummaryAnimation then
						f10_arg0:processEvent( {
							name = "xp_widget_complete",
							dispatchChildren = true
						} )
					end
				end
				,
				widget_sequences_complete = function ( f11_arg0 )
					AAR.SkipSummaryAnimation = true
					f11_arg0:processEvent( {
						name = "xp_widget_complete",
						dispatchChildren = true
					} )
				end
				
			},
			children = {
				{
					type = "aar_shared_elems",
					id = "aar_title_bar_id",
					properties = {
						navTabID = "aar_navigation_tab_summary_id",
						aarType = MBh.Property( "aarType" )
					}
				},
				{
					type = "AARExperienceWidget",
					id = "aar_experience_widget_id",
					states = {
						default = {
							leftAnchor = false,
							topAnchor = false,
							rightAnchor = false,
							bottomAnchor = false,
							height = f0_local2
						},
						xp_widget_complete = {
							leftAnchor = false,
							topAnchor = true,
							rightAnchor = false,
							bottomAnchor = false,
							top = 125,
							height = f0_local2,
							alpha = f9_local2
						}
					},
					handlers = {
						xp_widget_complete = MBh.AnimateToState( "xp_widget_complete", f9_local0 )
					},
					properties = {
						skip_animation = f9_local4,
						experience_bar_width = f0_local0
					}
				},
				{
					type = "UIBackgroundPanel",
					id = "aar_match_stats_widget_id",
					states = {
						default = {
							topAnchor = true,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							top = AAR.Layout.NavTabBot + f0_local2 + 8,
							left = -f0_local0 * 0.5,
							right = f0_local0 * 0.5,
							height = f0_local1 * f9_local1,
							alpha = f9_local3
						},
						xp_widget_complete = {
							alpha = 1
						}
					},
					handlers = {
						xp_widget_complete = MBh.AnimateToState( "xp_widget_complete", f9_local0 )
					},
					children = {
						{
							type = "UIVerticalList",
							id = "aar_match_stats_list_id",
							states = {
								default = {
									topAnchor = true,
									bottomAnchor = true,
									leftAnchor = true,
									rightAnchor = true,
									alpha = 0
								},
								xp_widget_complete = {
									alpha = 1
								}
							},
							handlers = {
								xp_widget_complete = MBh.AnimateToState( "xp_widget_complete", f9_local0 )
							},
							childrenFeeder = f0_local12
						}
					}
				}
			}
		}
	end
end

local f0_local14 = function ( f12_arg0, f12_arg1 )
	local f12_local0 = f12_arg1.prevPercent
	if f12_local0 == nil or f12_local0 <= 0 then
		f12_local0 = 0
	end
	local f12_local1 = f12_arg1.currPercent
	if f12_local1 == nil or f12_local1 <= 0 then
		f12_local1 = 0
	end
	local f12_local2 = f12_local1 - f12_local0
	local f12_local3 = f12_arg0:getChildById( "PrevXPBarID" )
	f12_local3.properties.defaultState.width = f12_arg0.properties.xpBarFillWidth * f12_local0
	f12_local3:registerAnimationState( "default", f12_local3.properties.defaultState )
	f12_local3:animateToState( "default", 0 )
	local f12_local4 = f12_local3.properties.defaultState.left + f12_local3.properties.defaultState.width
	local f12_local5 = f12_arg0.properties.xpBarFillWidth * f12_local2
	local f12_local6 = f12_arg0:getChildById( "XPGainedBarID" )
	f12_local6.properties.defaultState.left = f12_local4
	f12_local6.properties.defaultState.width = f12_local5
	f12_local6:registerAnimationState( "default", f12_local6.properties.defaultState )
	f12_local6:animateToState( "default" )
	local f12_local7 = f12_arg0:getChildById( "XPNeededValueID" )
	f12_local7:setText( f12_arg1.xpNeededForNext )
	local f12_local8 = f12_arg0:getChildById( "total_xp_text" )
	f12_local8:setText( "TOTAL XP: " .. f12_arg1.careerXP )
	local f12_local9 = f12_arg0:getChildById( "gainedXpValueID" )
	f12_local9:setText( f12_arg1.totalMatchXP )
	f12_local9.properties.defaultState.left = f12_local4 + (f12_local5 - f12_local9.properties.defaultState.width) * 0.5
	f12_local9:registerAnimationState( "default", f12_local9.properties.defaultState )
	f12_local9:animateToState( "default", 0 )
end

local f0_local15 = function ()
	if f0_local7() then
		return -f0_local4
	else
		return 0
	end
end

local f0_local16 = function ()
	if f0_local7() then
		return f0_local0 - f0_local3 - f0_local4
	else
		return f0_local0 - f0_local3
	end
end

local f0_local17 = function ()
	if f0_local8() then
		return -(f0_local4 * 2 + f0_local3)
	else
		return -f0_local4
	end
end

local f0_local18 = function ()
	if f0_local8() then
		return f0_local9() - f0_local3 * 2 - f0_local4 * 2
	else
		return f0_local9() - f0_local3 - f0_local4
	end
end

local f0_local19 = function ()
	return f0_local9() - f0_local3 - f0_local4 * 2
end

local f0_local20 = function ()
	if f0_local8() then
		return -(f0_local4 + f0_local3)
	else
		return 0
	end
end

function aar_stats_pre_list_header()
	local f19_local0 = CoD.TextSettings.TitleFontTiny
	local f19_local1 = AAR.Swatch.table_header
	local f19_local2 = 6
	local f19_local3 = {}
	f19_local3 = {
		{
			type = "UIImage",
			id = "aar_stats_pre_header_bkg",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					color = AAR.Swatch.light_fill,
					alpha = AAR.Swatch.light_fill.a
				}
			}
		},
		{
			type = "UIImage",
			id = "aar_stats_pre_header_divider1_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = true,
					left = f0_local18(),
					width = 1,
					bottom = -1,
					alpha = 0.3
				}
			}
		},
		{
			type = "UIImage",
			id = "aar_stats_pre_header_bottom_divider_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = false,
					bottomAnchor = true,
					height = 1.1,
					bottom = 0,
					alpha = 0.3
				}
			}
		},
		{
			type = "UIText",
			id = "aar_stats_pre_header_col1_label_id",
			properties = {
				text = MBh.Property( "gameModeText" )
			},
			states = {
				default = {
					font = f19_local0.Font,
					alignment = LUI.Alignment.Left,
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = f0_local5,
					top = f19_local2,
					right = f0_local18(),
					height = f19_local0.Height,
					color = f19_local1,
					alpha = f19_local1.a
				}
			}
		},
		{
			type = "UIText",
			id = "aar_stats_pre_header_col2_label_id",
			properties = {
				text = MBh.Property( "player1Name" )
			},
			states = {
				default = {
					font = f19_local0.Font,
					alignment = LUI.Alignment.Center,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = f0_local18(),
					top = f19_local2,
					right = -(f0_local3 + f0_local4),
					height = f19_local0.Height,
					color = f19_local1,
					alpha = f19_local1.a
				}
			}
		},
		[#f19_local3 + 1] = {
			type = "UIImage",
			id = "aar_stats_pre_header_divider3_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = true,
					left = f0_local19() + f0_local4,
					width = 1,
					bottom = -1,
					alpha = 0.3
				}
			}
		},
		[#f19_local3 + 1] = {
			type = "UIText",
			id = "aar_stats_pre_header_col4_label_id",
			properties = {
				text = MBh.Property( "player2Name" )
			},
			states = {
				default = {
					font = f19_local0.Font,
					alignment = LUI.Alignment.Center,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = f0_local19() + f0_local4,
					top = f19_local2,
					right = 0,
					height = f19_local0.Height,
					color = f19_local1,
					alpha = f19_local1.a
				}
			}
		}
	}
	return {
		type = "UIElement",
		id = "aar_stats_pre_header_id",
		properties = {
			col1Text = "",
			col2Text = "",
			col3Text = ""
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				top = 0,
				width = f0_local9(),
				height = f0_local1
			}
		},
		children = f19_local3
	}
end

function aar_stats_list_header()
	local f20_local0 = CoD.TextSettings.TitleFontTiny
	local f20_local1 = AAR.Swatch.table_header
	local f20_local2 = 7
	local f20_local3 = f0_local16()
	local f20_local4 = {}
	if Engine.IsSurvivalMode() then
		f20_local2 = 6
		f20_local4 = {
			{
				type = "UIImage",
				id = "aar_stats_header_bkg",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						color = AAR.Swatch.light_fill,
						alpha = AAR.Swatch.light_fill.a
					}
				}
			},
			{
				type = "UIImage",
				id = "aar_stats_header_divider1_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = f0_local18(),
						width = 1,
						bottom = -1,
						alpha = 0.3
					}
				}
			},
			{
				type = "UIImage",
				id = "aar_stats_header_bottom_divider_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = true,
						height = 1.1,
						bottom = 0,
						alpha = 0.3
					}
				}
			},
			{
				type = "UIText",
				id = "aar_stats_header_col1_label_id",
				properties = {
					text = MBh.Property( "col1Text" )
				},
				states = {
					default = {
						font = f20_local0.Font,
						alignment = LUI.Alignment.Left,
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local5,
						top = f20_local2,
						right = f0_local18(),
						height = f20_local0.Height,
						color = f20_local1,
						alpha = f20_local1.a
					}
				}
			},
			{
				type = "UIText",
				id = "aar_stats_header_col2_label_id",
				properties = {
					text = MBh.Property( "col2Text" )
				},
				states = {
					default = {
						font = f20_local0.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local18(),
						top = f20_local2,
						right = f0_local17(),
						height = f20_local0.Height,
						color = f20_local1,
						alpha = f20_local1.a
					}
				}
			},
			[#f20_local4 + 1] = {
				type = "UIImage",
				id = "aar_stats_header_divider2_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = f0_local18() + f0_local3,
						width = 1,
						bottom = -1,
						alpha = 0.3
					}
				}
			},
			[#f20_local4 + 1] = {
				type = "UIText",
				id = "aar_stats_header_col3_label_id",
				properties = {
					text = MBh.Property( "col3Text" )
				},
				states = {
					default = {
						font = f20_local0.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local18() + f0_local3,
						right = f0_local20(),
						top = f20_local2,
						height = f20_local0.Height,
						color = f20_local1,
						alpha = f20_local1.a
					}
				}
			}
		}
		if f0_local8() then
			f20_local4[#f20_local4 + 1] = {
				type = "UIImage",
				id = "aar_stats_header_divider3_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = f0_local19() + f0_local4,
						width = 1,
						bottom = -1,
						alpha = 0.3
					}
				}
			}
			f20_local4[#f20_local4 + 1] = {
				type = "UIText",
				id = "aar_stats_header_col4_label_id",
				properties = {
					text = MBh.Property( "col4Text" )
				},
				states = {
					default = {
						font = f20_local0.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local19() + f0_local4,
						top = f20_local2,
						right = -f0_local4,
						height = f20_local0.Height,
						color = f20_local1,
						alpha = f20_local1.a
					}
				}
			}
			f20_local4[#f20_local4 + 1] = {
				type = "UIImage",
				id = "aar_stats_header_divider4_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = f0_local19() + f0_local3 + f0_local4,
						width = 1,
						bottom = -1,
						alpha = 0.3
					}
				}
			}
			f20_local4[#f20_local4 + 1] = {
				type = "UIText",
				id = "aar_stats_header_col5_label_id",
				properties = {
					text = MBh.Property( "col5Text" )
				},
				states = {
					default = {
						font = f20_local0.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local19() + f0_local3 + f0_local4,
						right = 0,
						top = f20_local2,
						height = f20_local0.Height,
						color = f20_local1,
						alpha = f20_local1.a
					}
				}
			}
			return {
				type = "UIElement",
				id = "aar_stats_header_id",
				properties = {
					col1Text = "",
					col2Text = "",
					col3Text = ""
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						top = 0,
						width = f0_local9(),
						height = f0_local1
					}
				},
				children = f20_local4
			}
		else
			return {
				type = "UIElement",
				id = "aar_stats_header_id",
				properties = {
					col1Text = "",
					col2Text = "",
					col3Text = ""
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						top = 0,
						width = f0_local9(),
						height = f0_local1
					}
				},
				children = f20_local4
			}
		end
	end
	f20_local4 = {
		{
			type = "UIImage",
			id = "aar_stats_header_bkg",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					color = AAR.Swatch.light_fill,
					alpha = AAR.Swatch.light_fill.a
				}
			}
		},
		{
			type = "UIImage",
			id = "aar_stats_header_divider1_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = true,
					left = f20_local3,
					width = 1,
					bottom = -1,
					alpha = 0.3
				}
			}
		},
		{
			type = "UIImage",
			id = "aar_stats_header_bottom_divider_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = false,
					bottomAnchor = true,
					height = 1.1,
					bottom = 0,
					alpha = 0.3
				}
			}
		},
		{
			type = "UIText",
			id = "aar_stats_header_col1_label_id",
			properties = {
				text = MBh.Property( "col1Text" )
			},
			states = {
				default = {
					font = f20_local0.Font,
					alignment = LUI.Alignment.Left,
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = f0_local5,
					top = f20_local2,
					right = f20_local3,
					height = f20_local0.Height,
					color = f20_local1,
					alpha = f20_local1.a
				}
			}
		},
		{
			type = "UIText",
			id = "aar_stats_header_col2_label_id",
			properties = {
				text = MBh.Property( "col2Text" )
			},
			states = {
				default = {
					font = f20_local0.Font,
					alignment = LUI.Alignment.Center,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = f20_local3,
					top = f20_local2,
					right = f0_local15(),
					height = f20_local0.Height,
					color = f20_local1,
					alpha = f20_local1.a
				}
			}
		}
	}
	if f0_local7() then
		f20_local4[#f20_local4 + 1] = {
			type = "UIImage",
			id = "aar_stats_header_divider2_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = true,
					left = f20_local3 + f0_local3,
					width = 1,
					bottom = -1,
					alpha = 0.3
				}
			}
		}
		f20_local4[#f20_local4 + 1] = {
			type = "UIText",
			id = "aar_stats_header_col3_label_id",
			properties = {
				text = MBh.Property( "col3Text" )
			},
			states = {
				default = {
					font = f20_local0.Font,
					alignment = LUI.Alignment.Center,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = f20_local3 + f0_local3,
					right = 0,
					top = f20_local2,
					height = f20_local0.Height,
					color = f20_local1,
					alpha = f20_local1.a
				}
			}
		}
	end
	return {
		type = "UIElement",
		id = "aar_stats_header_id",
		properties = {
			col1Text = "",
			col2Text = "",
			col3Text = ""
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				top = 0,
				width = f0_local0,
				height = f0_local1
			}
		},
		children = f20_local4
	}
end

function aar_stats_list_item()
	local f21_local0 = CoD.TextSettings.TitleFontSmall
	local f21_local1 = CoD.TextSettings.TitleFontSmallBold
	local f21_local2 = f0_local1 - 4
	local f21_local3 = 4
	local f21_local4 = 2
	local f21_local5 = f0_local16()
	local f21_local6 = {}
	if Engine.IsSurvivalMode() then
		f21_local6 = {
			{
				type = "UIImage",
				id = "aar_stats_item_bg_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						color = AAR.Swatch.table_fill,
						alpha = AAR.Swatch.table_fill.a,
						left = 0,
						right = -0.5
					}
				}
			},
			{
				type = "UIImage",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = -1,
						bottom = 0,
						color = AAR.Swatch.table_div,
						alpha = AAR.Swatch.table_div.a
					}
				}
			},
			{
				type = "UIText",
				id = "aar_stats_item_col1_label_id",
				properties = {
					text = MBh.Property( "col1Text" )
				},
				states = {
					default = {
						font = f21_local0.Font,
						alignment = LUI.Alignment.Left,
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local5,
						top = f21_local3,
						right = f0_local18(),
						height = f21_local0.Height,
						color = AAR.Swatch.table_field
					}
				}
			},
			{
				type = "UIText",
				id = "aar_stats_item_col2_label_id",
				properties = {
					text = MBh.Property( "col2Text" ),
					textColor = MBh.PropertyOrDefault( "col2Color", AAR.Swatch.table_field )
				},
				states = {
					default = {
						font = f21_local1.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local18(),
						top = f21_local4,
						right = f0_local17(),
						height = f21_local1.Height,
						color = MBh.Property( "textColor" )
					}
				}
			},
			{
				type = "UIImage",
				id = "aar_stats_item_up_icon_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = f0_local18() + f0_local3 - f21_local2 - 4,
						width = f21_local2,
						height = f21_local2,
						material = RegisterMaterial( "s1_icon_up" ),
						alpha = MBh.Property( "upIconAlpha" )
					}
				}
			},
			{
				type = "UIImage",
				id = "aar_stats_item_down_icon_id",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = f0_local18() + f0_local3 - f21_local2 - 4,
						width = f21_local2,
						height = f21_local2,
						material = RegisterMaterial( "s1_icon_down" ),
						alpha = MBh.Property( "downIconAlpha" )
					}
				}
			},
			[#f21_local6 + 1] = {
				type = "UIText",
				id = "aar_stats_item_col3_label_id",
				properties = {
					text = MBh.Property( "col3Text" ),
					textColor = MBh.PropertyOrDefault( "col3Color", AAR.Swatch.table_field )
				},
				states = {
					default = {
						font = f21_local1.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local18() + f0_local3,
						right = f0_local20(),
						top = f21_local4,
						height = f21_local1.Height,
						color = MBh.Property( "textColor" )
					}
				}
			}
		}
		if f0_local8() then
			f21_local6[#f21_local6 + 1] = {
				type = "UIText",
				id = "aar_stats_item_col4_label_id",
				properties = {
					text = MBh.Property( "col4Text" ),
					textColor = MBh.PropertyOrDefault( "col2Color", AAR.Swatch.table_field )
				},
				states = {
					default = {
						font = f21_local1.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local19() + f0_local4,
						top = f21_local4,
						right = -f0_local4,
						height = f21_local1.Height,
						color = MBh.Property( "textColor" )
					}
				}
			}
			f21_local6[#f21_local6 + 1] = {
				type = "UIText",
				id = "aar_stats_item_col5_label_id",
				properties = {
					text = MBh.Property( "col5Text" ),
					textColor = MBh.PropertyOrDefault( "col3Color", AAR.Swatch.table_field )
				},
				states = {
					default = {
						font = f21_local1.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = f0_local19() + f0_local4 + f0_local3,
						right = 0,
						top = f21_local4,
						height = f21_local1.Height,
						color = MBh.Property( "textColor" )
					}
				}
			}
		end
		return {
			type = "UIElement",
			properties = {
				col1Text = "",
				col2Text = "",
				col3Text = "",
				upIconAlpha = 0,
				downIconAlpha = 0
			},
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = 0,
					top = 0,
					width = f0_local9(),
					height = f0_local1
				}
			},
			children = f21_local6
		}
	end
	f21_local6 = {
		{
			type = "UIImage",
			id = "aar_stats_item_bg_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					color = AAR.Swatch.table_fill,
					alpha = AAR.Swatch.table_fill.a,
					left = 0,
					right = -0.5
				}
			}
		},
		{
			type = "UIImage",
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					top = -1,
					bottom = 0,
					color = AAR.Swatch.table_div,
					alpha = AAR.Swatch.table_div.a
				}
			}
		},
		{
			type = "UIText",
			id = "aar_stats_item_col1_label_id",
			properties = {
				text = MBh.Property( "col1Text" )
			},
			states = {
				default = {
					font = f21_local0.Font,
					alignment = LUI.Alignment.Left,
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = f0_local5,
					top = f21_local3,
					right = f21_local5,
					height = f21_local0.Height,
					color = AAR.Swatch.table_field
				}
			}
		},
		{
			type = "UIText",
			id = "aar_stats_item_col2_label_id",
			properties = {
				text = MBh.Property( "col2Text" ),
				textColor = MBh.PropertyOrDefault( "col2Color", AAR.Swatch.table_field )
			},
			states = {
				default = {
					font = f21_local1.Font,
					alignment = LUI.Alignment.Center,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = f21_local5,
					top = f21_local4,
					right = f0_local15(),
					height = f21_local1.Height,
					color = MBh.Property( "textColor" )
				}
			}
		},
		{
			type = "UIImage",
			id = "aar_stats_item_up_icon_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = false,
					bottomAnchor = false,
					left = f21_local5 + f0_local3 - f21_local2 - 4,
					width = f21_local2,
					height = f21_local2,
					material = RegisterMaterial( "s1_icon_up" ),
					alpha = MBh.Property( "upIconAlpha" )
				}
			}
		},
		{
			type = "UIImage",
			id = "aar_stats_item_down_icon_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = false,
					bottomAnchor = false,
					left = f21_local5 + f0_local3 - f21_local2 - 4,
					width = f21_local2,
					height = f21_local2,
					material = RegisterMaterial( "s1_icon_down" ),
					alpha = MBh.Property( "downIconAlpha" )
				}
			}
		}
	}
	if f0_local7() then
		f21_local6[#f21_local6 + 1] = {
			type = "UIText",
			id = "aar_stats_item_col3_label_id",
			properties = {
				text = MBh.Property( "col3Text" ),
				textColor = MBh.PropertyOrDefault( "col3Color", AAR.Swatch.table_field )
			},
			states = {
				default = {
					font = f21_local1.Font,
					alignment = LUI.Alignment.Center,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = f21_local5 + f0_local3,
					right = 0,
					top = f21_local4,
					height = f21_local1.Height,
					color = MBh.Property( "textColor" )
				}
			}
		}
	end
	return {
		type = "UIElement",
		properties = {
			col1Text = "",
			col2Text = "",
			col3Text = "",
			upIconAlpha = 0,
			downIconAlpha = 0
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				top = 0,
				width = f0_local0,
				height = f0_local1
			}
		},
		children = f21_local6
	}
end

LUI.MenuBuilder.registerDef( "aar_match_summary_main", aar_match_summary_main )
LUI.MenuBuilder.registerDef( "aar_stats_pre_list_header", aar_stats_pre_list_header )
LUI.MenuBuilder.registerDef( "aar_stats_list_header", aar_stats_list_header )
LUI.MenuBuilder.registerDef( "aar_stats_list_item", aar_stats_list_item )
LockTable( _M )
