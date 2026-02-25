AAR = {
	Layout = {
		PageContentTop = 130,
		TitleBarHeight = 33,
		SubTitleBarHeight = 31,
		SubTitleBannerWidth = 180,
		SubTitleCapWidth = 20,
		FooterHeight = 38,
		Width = 790,
		LeftColumnLeft = 106,
		LeftColumnTop = 138,
		BorderSize = 2,
		NavTabTop = S1MenuDims.safe_area_vert + 35,
		NavTabWidth = 148,
		NavTabHeight = 28,
		SideHeaderWidgetOffset = 36,
		NewItemsWidth = 226
	},
	PracticeRound = {
		Layout = {
			Width = 650,
			SideSpace = 30,
			TopSpace = 30,
			BottomSpace = 30,
			CurrentIndent = 275,
			BestIndent = 450
		}
	},
	NumUnlocksPerPage = 3,
	Swatch = {
		title = Colors.primary_text_color,
		title_2 = Colors.secondary_text_color,
		background = Colors.grey_14,
		background_2 = Colors.grey_22,
		background_3 = Colors.grey_4,
		background_4 = {
			r = 0.12,
			g = 0.12,
			b = 0.12
		},
		trim = Colors.grey_4,
		subtext = Colors.grey_4,
		table_fill = {
			r = 0,
			g = 0,
			b = 0,
			a = 0.15
		},
		table_div = {
			r = 1,
			g = 1,
			b = 1,
			a = 0.1
		},
		table_field = {
			r = 0.87,
			g = 0.87,
			b = 0.87
		},
		table_header = {
			r = 1,
			g = 1,
			b = 1,
			a = 0.5
		},
		light_fill = {
			r = 1,
			g = 1,
			b = 1,
			a = 0.1
		}
	},
	PlayerdataMaxChallengesCompleted = 20,
	SkipSummaryAnimation = true,
	HasMatchData = false,
	LastMatchDuration = nil,
	GameVictor = nil,
	HasPlayedAMatch = false,
	MatchDataPlayList = nil,
	IsPrivateMatchData = nil,
	ItemsUnlockedLastGame = {},
	ZombiesCharacters = {
		0,
		-1,
		-1,
		-1
	},
	ZombiesRound = 0,
	Layout = AAR.Layout.NavTabTop + AAR.Layout.NavTabHeight,
	Layout = AAR.Layout.NavTabBot + 8
}
if CoD.UseZombiesStyle then
	AAR.Swatch.table_div.a = 0
	AAR.Swatch.table_fill.a = 0.75
end
AwardsTable = {
	File = "mp/awardTable.csv",
	Cols = {
		IsMedal = 0,
		Ref = 1,
		Icon = 2,
		Name = 3,
		Desc = 4,
		Type = 5,
		XpRef = 6
	}
}
ChallengeTable = {
	File = "mp/allChallengesTable.csv",
	Cols = {
		RefName = 0,
		UID = 27
	}
}
FactionTable = {
	File = "mp/factionTable.csv",
	Cols = {
		Ref = 0,
		Name = 1,
		NameInCaps = 20,
		Icon = 5,
		ColorRed = 14,
		ColorGreen = 15,
		ColorBlue = 16
	}
}
XPEventTable = {
	File = "mp/xp_event_table.csv",
	Cols = {
		Ref = 0,
		PlaySplash = 1,
		GiveScore = 2,
		ScoreCallout = 3,
		DmXP = 4,
		WarXP = 5,
		SdXP = 6,
		DomXP = 7,
		ConfXP = 8,
		SrXP = 9,
		InfectXP = 10,
		GunXP = 11,
		CtfXP = 12,
		HordeXP = 13,
		TwarXP = 14,
		HpXP = 15,
		BallXP = 16
	}
}
XPEventModeCols = {
	dm = XPEventTable.Cols.DmXP,
	war = XPEventTable.Cols.WarXP,
	sd = XPEventTable.Cols.SdXP,
	dom = XPEventTable.Cols.DomXP,
	conf = XPEventTable.Cols.ConfXP,
	sr = XPEventTable.Cols.SrXP,
	infect = XPEventTable.Cols.InfectXP,
	gun = XPEventTable.Cols.GunXP,
	ctf = XPEventTable.Cols.CtfXP,
	horde = XPEventTable.Cols.HordeXP,
	twar = XPEventTable.Cols.TwarXP,
	hp = XPEventTable.Cols.HpXP,
	ball = XPEventTable.Cols.BallXP
}
AAR.OnBackFromMatch = function ()
	AAR.HasPlayedAMatch = true
	AAR.HasMatchData = true
	AAR.LastMatchDuration = Game.GetOmnvar( "ui_game_duration" )
	AAR.GameVictor = Game.GetOmnvar( "ui_game_victor" )
	AAR.MatchDataPlayList = Engine.GetDvarInt( "playlist" )
	AAR.IsPrivateMatchData = Engine.GetDvarBool( "xblive_privatematch" )
	if Engine.IsZombiesMode() then
		local f1_local0 = AAR
		local f1_local1 = {}
		local f1_local2 = Game.GetOmnvar( "ui_zm_character_0" )
		local f1_local3 = Game.GetOmnvar( "ui_zm_character_1" )
		local f1_local4 = Game.GetOmnvar( "ui_zm_character_2" )
		local f1_local5 = Game.GetOmnvar( "ui_zm_character_3" )
		f1_local0.ZombiesCharacters = f1_local2
		AAR.ZombiesRound = Game.GetOmnvar( "ui_horde_round_number" )
	end
	AAR.SkipSummaryAnimation = not GameX.IsRankedMatch()
	AAR.ItemsUnlockedLastGame = {}
	if GameX.IsRankedMatch() then
		AAR.InitItemsUnlockedLastGame()
	end
	if Cac.GetSelectedControllerIndex() == nil then
		Cac.SetSelectedControllerIndex( Engine.GetFirstActiveController() )
	end
	LUI.ComScore.LogEndMatch( nil )
end

AAR.ClearAAR = function ()
	Engine.SetDvarBool( "ui_opensummary", false )
	AAR.HasMatchData = false
end

AAR.GetFactionName = function ( f3_arg0, f3_arg1 )
	return AAR.GetFactionNameByRef( GameX.GetFactionName( f3_arg0 ), f3_arg1 )
end

AAR.GetFactionNameByRef = function ( f4_arg0, f4_arg1 )
	local f4_local0
	if f4_arg1 then
		f4_local0 = FactionTable.Cols.NameInCaps
		if not f4_local0 then
		
		else
			return Engine.Localize( "@" .. Engine.TableLookup( FactionTable.File, FactionTable.Cols.Ref, f4_arg0, f4_local0 ) )
		end
	end
	f4_local0 = FactionTable.Cols.Name
end

AAR.GetFactionIcon = function ( f5_arg0 )
	return RegisterMaterial( Engine.TableLookup( FactionTable.File, FactionTable.Cols.Ref, f5_arg0, FactionTable.Cols.Icon ) )
end

AAR.GetFactionColorRed = function ( f6_arg0 )
	return Engine.TableLookup( FactionTable.File, FactionTable.Cols.Ref, f6_arg0, FactionTable.Cols.ColorRed )
end

AAR.GetFactionColorGreen = function ( f7_arg0 )
	return Engine.TableLookup( FactionTable.File, FactionTable.Cols.Ref, f7_arg0, FactionTable.Cols.ColorGreen )
end

AAR.GetFactionColorBlue = function ( f8_arg0 )
	return Engine.TableLookup( FactionTable.File, FactionTable.Cols.Ref, f8_arg0, FactionTable.Cols.ColorBlue )
end

AAR.GetRoundMatchXP = function ( f9_arg0 )
	return Engine.GetPlayerDataEx( f9_arg0, CoD.StatsGroup.Common, "round", "matchXp" ) or 0
end

AAR.GetRoundMiscXP = function ( f10_arg0 )
	return Engine.GetPlayerDataEx( f10_arg0, CoD.StatsGroup.Common, "round", "miscXp" ) or 0
end

AAR.GetRoundScoreXP = function ( f11_arg0 )
	return Engine.GetPlayerDataEx( f11_arg0, CoD.StatsGroup.Common, "round", "scoreXp" ) or 0
end

AAR.GetRoundChallengeXP = function ( f12_arg0 )
	return Engine.GetPlayerDataEx( f12_arg0, CoD.StatsGroup.Common, "round", "challengeXp" ) or 0
end

AAR.GetRoundDoubleXP = function ( f13_arg0 )
	return Engine.GetPlayerDataEx( f13_arg0, CoD.StatsGroup.Common, "round", "entitlementXp" ) or 0
end

AAR.GetRoundClanXP = function ( f14_arg0 )
	return Engine.GetPlayerDataEx( f14_arg0, CoD.StatsGroup.Common, "round", "clanWarsXp" ) or 0
end

AAR.GetTotalUnlockPoints = function ( f15_arg0 )
	return Engine.GetPlayerDataEx( f15_arg0, CoD.StatsGroup.Ranked, "unlockPoints" ) or 0
end

AAR.GetRoundTotalXP = function ( f16_arg0 )
	if Engine.IsAliensMode() then
		return Aliens.GetSessionXP( f16_arg0 )
	else
		return Engine.GetPlayerDataEx( f16_arg0, CoD.StatsGroup.Common, "round", "totalXp" ) or 0
	end
end

AAR.GetRankForXP = function ( f17_arg0 )
	if Engine.IsAliensMode() then
		return Lobby.GetAlienRankForXP( f17_arg0 )
	else
		return Lobby.GetRankForXP( f17_arg0 )
	end
end

AAR.GetCareerExperience = function ( f18_arg0 )
	if Engine.IsAliensMode() then
		return Aliens.getAliensExperience( f18_arg0 )
	else
		return Engine.GetPlayerDataMPXP( f18_arg0 ) or 0
	end
end

AAR.PrestigeToGrandMasterPrestigeLevel = function ( f19_arg0 )
	return f19_arg0 - Rank.GetMasterPrestigeLevel()
end

AAR.GetPrestigeLevel = function ( f20_arg0 )
	if Engine.IsAliensMode() then
		return Aliens.getAliensPrestigeLevel( f20_arg0 )
	else
		return Engine.GetPlayerDataEx( f20_arg0, CoD.StatsGroup.Ranked, "prestige" ) or 0
	end
end

AAR.GetLastMatchChallenges = function ( f21_arg0 )
	local f21_local0 = {}
	local f21_local1 = math.min( Engine.GetPlayerDataEx( f21_arg0, CoD.StatsGroup.Common, "round", "challengeNumCompleted" ), AAR.PlayerdataMaxChallengesCompleted )
	for f21_local2 = 1, f21_local1, 1 do
		local f21_local5 = Engine.GetPlayerDataEx( f21_arg0, CoD.StatsGroup.Common, "round", "challengesCompleted", f21_local2 - 1 )
		if f21_local5 and f21_local5 ~= 0 then
			f21_local0[#f21_local0 + 1] = Engine.TableLookup( ChallengeTable.File, ChallengeTable.Cols.UID, f21_local5, ChallengeTable.Cols.RefName )
		end
	end
	return f21_local0
end

AAR.GetLastMatchMedals = function ( f22_arg0 )
	local f22_local0 = {}
	local f22_local1 = 0
	local f22_local2 = Engine.TableLookupByRow( AwardsTable.File, f22_local1, AwardsTable.Cols.Ref )
	while f22_local2 do
		if f22_local2 == "" then
			break
		elseif AAR.GetAwardIsMedal( f22_local2 ) then
			local f22_local3 = AAR.GetAccolade( f22_arg0, f22_local2 )
			if f22_local3 and f22_local3 ~= "" and 0 < f22_local3 then
				f22_local0[#f22_local0 + 1] = {
					id = f22_local2,
					count = f22_local3
				}
			end
		end
		f22_local1 = f22_local1 + 1
		f22_local2 = Engine.TableLookupByRow( AwardsTable.File, f22_local1, AwardsTable.Cols.Ref )
	end
	return f22_local0
end

AAR.GetAccolade = function ( f23_arg0, f23_arg1 )
	return Engine.GetPlayerDataEx( f23_arg0, CoD.StatsGroup.Common, "round", "awards", f23_arg1 )
end

AAR.GetAwardIsMedal = function ( f24_arg0 )
	local f24_local0 = Engine.TableLookup( AwardsTable.File, AwardsTable.Cols.Ref, f24_arg0, AwardsTable.Cols.IsMedal )
	return f24_local0 and f24_local0 == "1"
end

AAR.GetAwardIcon = function ( f25_arg0 )
	return Engine.TableLookup( AwardsTable.File, AwardsTable.Cols.Ref, f25_arg0, AwardsTable.Cols.Icon )
end

AAR.GetAwardName = function ( f26_arg0 )
	return Engine.TableLookup( AwardsTable.File, AwardsTable.Cols.Ref, f26_arg0, AwardsTable.Cols.Name )
end

AAR.GetAwardDesc = function ( f27_arg0 )
	return Engine.TableLookup( AwardsTable.File, AwardsTable.Cols.Ref, f27_arg0, AwardsTable.Cols.Desc )
end

AAR.GetAwardXpRef = function ( f28_arg0 )
	return Engine.TableLookup( AwardsTable.File, AwardsTable.Cols.Ref, f28_arg0, AwardsTable.Cols.XpRef )
end

AAR.GetAwardXP = function ( f29_arg0, f29_arg1 )
	local f29_local0 = 0
	local f29_local1 = AAR.GetAwardXpRef( f29_arg0 )
	if f29_local1 and f29_local1 ~= "" then
		f29_local0 = Engine.TableLookup( XPEventTable.File, XPEventTable.Cols.Ref, f29_local1, XPEventModeCols[f29_arg1] )
	end
	if not f29_local0 or f29_local0 == "" then
		f29_local0 = 0
	end
	return f29_local0
end

AAR.GetAwardType = function ( f30_arg0 )
	return Engine.TableLookup( AwardsTable.File, AwardsTable.Cols.Ref, f30_arg0, AwardsTable.Cols.Type )
end

AAR.GetScopedData = function ()
	return LUI.FlowManager.GetMenuScopedDataByMenuName( "aar_summary_main" )
end

AAR.GetScoreboardType = function ( f32_arg0 )
	return Engine.GetPlayerDataEx( f32_arg0, CoD.StatsGroup.Common, "round", "scoreboardType" )
end

AAR.GetGameMode = function ( f33_arg0 )
	return Engine.GetPlayerDataEx( f33_arg0, CoD.StatsGroup.Common, "round", "gameMode" )
end

AAR.GetRoundStat = function ( f34_arg0, f34_arg1 )
	return Engine.GetPlayerDataEx( f34_arg0, CoD.StatsGroup.Common, "round", f34_arg1 )
end

AAR.GetRoundBest = function ( f35_arg0, f35_arg1 )
	return Engine.GetPlayerDataEx( f35_arg0, CoD.StatsGroup.Common, "round", "awards", f35_arg1 )
end

AAR.GetLifetimeBest = function ( f36_arg0, f36_arg1 )
	return Engine.GetPlayerDataEx( f36_arg0, CoD.StatsGroup.Common, "awards", f36_arg1 )
end

AAR.GetPersonalBest = function ( f37_arg0, f37_arg1 )
	return Engine.GetPlayerDataEx( f37_arg0, CoD.StatsGroup.Common, "bests", f37_arg1 )
end

AAR.GetRankedMatchStat = function ( f38_arg0, f38_arg1 )
	return Engine.GetPlayerDataEx( f38_arg0, CoD.StatsGroup.Ranked, f38_arg1 )
end

AAR.GetHordeStat = function ( f39_arg0, f39_arg1 )
	return Engine.GetPlayerDataEx( f39_arg0, CoD.StatsGroup.Horde, f39_arg1 )
end

AAR.GetZombiesStat = function ( f40_arg0, f40_arg1 )
	return Engine.GetPlayerDataEx( f40_arg0, CoD.StatsGroup.Coop, f40_arg1 )
end

AAR.GetPlayerCount = function ()
	return Engine.GetClientMatchData( "scoreboardPlayerCount" )
end

AAR.GetPlayerId = function ( f42_arg0, f42_arg1 )
	return Engine.GetClientMatchData( "scoreboards", f42_arg0, f42_arg1 )
end

AAR.GetPlayerName = function ( f43_arg0 )
	return Engine.GetClientMatchData( "players", f43_arg0, "name" )
end

AAR.GetPlayerXUID = function ( f44_arg0 )
	return Engine.GetClientMatchData( "players", f44_arg0, "xuid" )
end

AAR.GetPlayerTeam = function ( f45_arg0 )
	return Engine.GetClientMatchData( "players", f45_arg0, "team" )
end

AAR.GetPlayerDivision = function ( f46_arg0 )
	return Engine.GetClientMatchData( "players", f46_arg0, "division" )
end

AAR.GetPlayerStat = function ( f47_arg0, f47_arg1 )
	return Engine.GetClientMatchData( "players", f47_arg0, f47_arg1 )
end

AAR.GetGameModeName = function ( f48_arg0 )
	return Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f48_arg0, GameTypesTable.Cols.Name ) )
end

AAR.GetMapRefName = function ( f49_arg0 )
	return Engine.GetPlayerDataEx( f49_arg0, CoD.StatsGroup.Common, "round", "map" )
end

AAR.GetMapName = function ( f50_arg0 )
	return Lobby.GetMapName( AAR.GetMapRefName( f50_arg0 ) )
end

AAR.GetGameDuration = function ()
	return Engine.FormatTimeHoursMinutesSeconds( AAR.LastMatchDuration / 1000 )
end

AAR.GetAlliesScore = function ()
	return Engine.GetClientMatchData( "alliesScore" )
end

AAR.GetAxisScore = function ()
	return Engine.GetClientMatchData( "axisScore" )
end

AAR.IsLocalPlayerMLGSpectator = function ( f54_arg0 )
	local f54_local0 = Engine.GetXUIDByController( f54_arg0 )
	local f54_local1 = Lobby.GetCurrentMemberCount( Lobby.MemberListStates.Lobby )
	if f54_local1 ~= nil and f54_local1 > 0 then
		for f54_local2 = 1, f54_local1, 1 do
			if Lobby.GetMemberXuid( f54_local2 - 1, f54_arg0 ) == f54_local0 then
				return Lobby.IsMemberMLGSpectator( f54_local2 - 1, f54_arg0 )
			end
		end
	end
	return false
end

AAR.GetLocalPlayer = function ( f55_arg0 )
	local f55_local0 = Engine.GetXUIDByController( f55_arg0 )
	local f55_local1 = Engine.PlatformXUIDToHexXUID( f55_local0 )
	local f55_local2 = AAR.GetScoreboardType( f55_arg0 )
	local f55_local3 = AAR.GetPlayerCount()
	if f55_local3 ~= nil and f55_local3 > 0 then
		for f55_local4 = 1, f55_local3, 1 do
			local f55_local7 = AAR.GetPlayerId( f55_local2, f55_local4 - 1 )
			if f55_local7 >= 0 then
				local f55_local8 = AAR.GetPlayerXUID( f55_local7 )
				if f55_local8 == f55_local1 or f55_local8 == f55_local0 then
					return f55_local7
				end
			end
		end
	end
	return nil
end

function GetCSDItemReward( f56_arg0 )
	if Engine.GetDvarInt( "csdRewardMasterKillswitch" ) > 0 then
		return 
	end
	local f56_local0 = GetChallengeReward( "ch_rank_csd", 1 )
	if f56_local0 ~= nil and f56_local0 ~= "" then
		f56_arg0[#f56_arg0 + 1] = {
			Guid = f56_local0
		}
	end
end

AAR.GetItemsUnlockedAtRank = function ( f57_arg0 )
	local f57_local0 = {}
	if not Engine.IsAliensMode() then
		local f57_local1 = 0
	end
	return f57_local0
end

AAR.GetItemsUnlockedAtPrestige = function ( f58_arg0 )
	local f58_local0 = {}
	if not Engine.IsAliensMode() then
		local f58_local1 = 0
	end
	return f58_local0
end

AAR.UpdateNewItemBreadcrumbs = function ( f59_arg0 )
	local f59_local0 = AAR.ItemsUnlockedLastGame[Engine.GetXUIDByController( f59_arg0 )]
	if f59_local0 then
		for f59_local1 = 1, #f59_local0, 1 do
			local f59_local4 = LUI.InventoryUtils.GetLootData( nil, nil, f59_local0[f59_local1] )
			if f59_local4 and f59_local4.category ~= "" and (f59_local4.image ~= nil or f59_local4.emblem ~= nil) then
				LUI.InventoryUtils.SetNewStickerState( f59_arg0, f59_local4.unlockTableRef, f59_local4.weaponCategory, true )
			end
		end
	end
end

AAR.GetItemsUnlockedLastGame = function ( f60_arg0 )
	return AAR.ItemsUnlockedLastGame[Engine.GetXUIDByController( f60_arg0 )]
end

AAR.InitItemsUnlockedLastGame = function ()
	for f61_local0 = 0, Engine.GetMaxControllerCount() - 1, 1 do
		if Engine.HasActiveLocalClient( f61_local0 ) then
			local f61_local3 = Engine.GetXUIDByController( f61_local0 )
			if not AAR.ItemsUnlockedLastGame[f61_local3] then
				local f61_local4 = {}
				local f61_local5 = Lobby.GetItemsUnlockedLastGame( f61_local0 )
				local f61_local6 = {}
				if f61_local5 then
					local f61_local7 = nil
					for f61_local8 = 1, #f61_local5, 1 do
						f61_local7 = f61_local5[f61_local8]
						local f61_local11 = Engine.TableLookupByRow( UnlockTable.File, f61_local7, UnlockTable.Cols.ItemId )
						local f61_local12 = Engine.TableLookupByRow( UnlockTable.File, f61_local7, UnlockTable.Cols.Type )
						if f61_local11 ~= "" then
							if f61_local12 == "" then
								break
							end
							local f61_local13, f61_local14, f61_local15 = Cac.GetItemLockState( f61_local0, nil, f61_local11 )
							if f61_local13 == "Unlocked" then
								local f61_local16 = tonumber( Engine.TableLookupByRow( UnlockTable.File, f61_local7, UnlockTable.Cols.Rank ) )
								local f61_local17 = Engine.TableLookupByRow( UnlockTable.File, f61_local7, UnlockTable.Cols.Challenge )
								local f61_local18 = tonumber( Engine.TableLookupByRow( UnlockTable.File, f61_local7, UnlockTable.Cols.PrestigeLevel ) )
								if f61_local17 == "" then
									f61_local17 = nil
								end
								local f61_local19 = true
								if f61_local17 and #f61_local17 then
									f61_local19 = f61_local6[f61_local17] ~= true
								end
								if f61_local19 then
									f61_local4[#f61_local4 + 1] = {
										ItemId = f61_local11,
										Type = f61_local12,
										Rank = f61_local16,
										Challenge = f61_local17,
										Prestige = f61_local18
									}
								end
							end
						end
					end
				end
				AAR.ItemsUnlockedLastGame[f61_local3] = f61_local4
				AAR.UpdateNewItemBreadcrumbs( f61_local0 )
			end
		end
	end
end

AAR.GetMatchTeamSuccessString = function ( f62_arg0 )
	local f62_local0 = Engine.Localize( "@LUA_MENU_RANKED_YOUR_TEAM_DRAW" )
	local f62_local1 = AAR.GetLocalPlayer( f62_arg0 )
	if f62_local1 then
		local f62_local2 = AAR.GetPlayerTeam( f62_local1 )
		local f62_local3 = nil
		if f62_local2 == "allies" then
			f62_local3 = Teams.allies
		elseif f62_local2 == "axis" then
			f62_local3 = Teams.axis
		end
		if not (not f62_local3 or AAR.GameVictor ~= Teams.allies) or AAR.GameVictor == Teams.axis then
			if f62_local3 == AAR.GameVictor then
				f62_local0 = Engine.Localize( "@LUA_MENU_RANKED_YOUR_TEAM_WON" )
			else
				f62_local0 = Engine.Localize( "@LUA_MENU_RANKED_YOUR_TEAM_LOST" )
			end
		end
	end
	return f62_local0
end

AAR.GetMatchPlayers = function ( f63_arg0 )
	local f63_local0 = {}
	local f63_local1 = AAR.GetScoreboardType( f63_arg0 )
	local f63_local2 = AAR.GetPlayerCount()
	if f63_local2 ~= nil and f63_local2 > 0 then
		for f63_local3 = 1, f63_local2, 1 do
			local f63_local6 = AAR.GetPlayerId( f63_local1, f63_local3 - 1 )
			if f63_local6 >= 0 then
				f63_local0[#f63_local0 + 1] = {
					id = f63_local6,
					gamertag = AAR.GetPlayerName( f63_local6 ),
					team = AAR.GetPlayerTeam( f63_local6 ),
					division = AAR.GetPlayerDivision( f63_local6 )
				}
			end
		end
	end
	return f63_local0
end

