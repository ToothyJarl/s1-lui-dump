Survival = Survival or {}
Survival.levelTitles = {
	"LAB2",
	"VENUS",
	"DETROIT",
	"REFRACTION",
	"LEVITY",
	"COMEBACK",
	"TERRACE",
	"INSTINCT",
	"GREENBAND",
	"SOLAR",
	"RECOVERY",
	"LASER2",
	"PRISON_Z"
}
Survival.levelGroup = {
	1,
	1,
	1,
	1,
	2,
	2,
	2,
	2,
	3,
	3,
	3,
	3,
	4
}
Survival.LevelGroupsTable = {
	File = "mp/survival_level_groups.csv",
	Cols = {
		Group = 0,
		Wave = 1,
		All = 2
	}
}
Survival.IsStandardMap = function ( f1_arg0 )
	return Survival.FindMapIndexByName( f1_arg0 ) > 0
end

Survival.HighestLevelGroup = function ()
	return Survival.levelGroup[#Survival.levelGroup]
end

Survival.UnlockedSurvivalTier = function ( f3_arg0 )
	local f3_local0 = 0
	if AAR.GetLocalPlayer( f3_arg0 ) ~= nil then
		local f3_local1 = Survival.FindMapIndexByName( AAR.GetMapRefName( f3_arg0 ) )
		if 0 < f3_local1 then
			local f3_local2 = AAR.GetHordeStat( f3_arg0, "roundsTotal" )
			if 0 < f3_local2 then
				f3_local2 = f3_local2 - 1
			end
			local f3_local3 = Survival.GetWavesCompletedForLevel( f3_arg0, f3_local1 - 1 ) - f3_local2
			local f3_local4 = Survival.GetLevelGroup( f3_local1 )
			local f3_local5 = f3_local4 + 1
			if f3_local5 <= Survival.levelGroup[#Survival.levelGroup] then
				local f3_local6 = Survival.GetWavesNeededToUnlock( f3_local5 )
				if Survival.IsPriorSumOfWavesCompletedForGroup( f3_arg0, f3_local1, f3_local3, f3_local6 ) == false and Survival.IsSumOfWavesCompletedForGroup( f3_arg0, f3_local4, f3_local6 ) == true then
					f3_local0 = f3_local5
				end
			end
		end
	end
	return f3_local0
end

Survival.IsMapUnlocked = function ( f4_arg0 )
	return Survival.IsGroupUnlocked( Survival.GetLevelGroup( Survival.FindMapIndexByName( f4_arg0 ) ) )
end

Survival.FindMapIndexByName = function ( f5_arg0 )
	local f5_local0 = 0
	local f5_local1 = nil
	for f5_local2 = 1, #Survival.levelGroup, 1 do
		if f5_arg0 == "mp_" .. string.lower( Survival.levelTitles[f5_local2] ) then
			f5_local0 = f5_local2
		end
	end
	return f5_local0
end

Survival.IsPriorSumOfWavesCompletedForGroup = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3 )
	local f6_local0 = Survival.SumOfWavesForGroup( f6_arg0, Survival.GetLevelGroup( f6_arg1 ) ) - Survival.GetWavesCompletedForLevel( f6_arg0, f6_arg1 - 1 ) + f6_arg2
	local f6_local1 = false
	if f6_arg3 <= f6_local0 then
		f6_local1 = true
	end
	return f6_local1
end

Survival.SumOfWavesForGroup = function ( f7_arg0, f7_arg1 )
	local f7_local0 = 0
	for f7_local1 = 1, #Survival.levelGroup, 1 do
		if Survival.GetLevelGroup( f7_local1 ) == f7_arg1 then
			f7_local0 = f7_local0 + Survival.GetWavesCompletedForLevel( f7_arg0, f7_local1 - 1 )
		end
	end
	return f7_local0
end

Survival.IsSumOfWavesCompletedForGroup = function ( f8_arg0, f8_arg1, f8_arg2 )
	local f8_local0 = false
	if f8_arg2 <= Survival.SumOfWavesForGroup( f8_arg0, f8_arg1 ) then
		f8_local0 = true
	end
	return f8_local0
end

Survival.IsHighestWaveCompletedForGroup = function ( f9_arg0, f9_arg1, f9_arg2 )
	local f9_local0 = true
	for f9_local1 = 1, #Survival.levelGroup, 1 do
		if Survival.GetLevelGroup( f9_local1 ) == f9_arg1 and Survival.GetHighestWaveCompletedForLevel( f9_arg0, f9_local1 - 1 ) < f9_arg2 then
			f9_local0 = false
		end
	end
	return f9_local0
end

Survival.ConvertHighestWaveToRoundAndFlips = function ( f10_arg0 )
	local f10_local0 = 25
	local f10_local1 = 1
	local f10_local2 = 0
	if f10_arg0 > 0 then
		f10_local1 = math.ceil( f10_arg0 / f10_local0 )
		f10_local2 = f10_arg0 - f10_local0 * (f10_local1 - 1)
	end
	return {
		round = f10_local2,
		flips = f10_local1
	}
end

Survival.GetLevelGroup = function ( f11_arg0 )
	return Survival.levelGroup[f11_arg0]
end

Survival.GetWavesNeededToUnlock = function ( f12_arg0 )
	return tonumber( Engine.TableLookup( Survival.LevelGroupsTable.File, Survival.LevelGroupsTable.Cols.Group, f12_arg0, Survival.LevelGroupsTable.Cols.Wave ) )
end

Survival.GetWaveForAll = function ( f13_arg0 )
	return tonumber( Engine.TableLookup( Survival.LevelGroupsTable.File, Survival.LevelGroupsTable.Cols.Group, f13_arg0, Survival.LevelGroupsTable.Cols.All ) )
end

Survival.GetHighestWaveDataFromGroups = function ( f14_arg0 )
	local f14_local0 = 0
	local f14_local1 = 0
	local f14_local2 = 0
	for f14_local3 = 1, #Survival.levelGroup, 1 do
		f14_local2 = Engine.GetPlayerDataEx( f14_arg0, CoD.StatsGroup.Horde, "highestWave", f14_local3 - 1 )
		if f14_local0 <= f14_local2 then
			f14_local0 = f14_local2
			f14_local1 = f14_local3
		end
	end
	return {
		globalHighestWave = f14_local0,
		globalHighestWaveIdx = f14_local1
	}
end

Survival.GetHighestWaveCompletedForLevel = function ( f15_arg0, f15_arg1 )
	return Engine.GetPlayerDataEx( f15_arg0, CoD.StatsGroup.Horde, "highestWave", f15_arg1 )
end

Survival.GetWavesCompletedForLevel = function ( f16_arg0, f16_arg1 )
	local f16_local0 = Engine.GetPlayerDataEx( f16_arg0, CoD.StatsGroup.Horde, "highestWave", f16_arg1 )
	local f16_local1 = Engine.GetPlayerDataEx( f16_arg0, CoD.StatsGroup.Horde, "numWavesCompleted", f16_arg1 )
	if f16_local1 < f16_local0 then
		return f16_local0
	else
		return f16_local1
	end
end

Survival.OptionChange = function ( f17_arg0, f17_arg1, f17_arg2, f17_arg3 )
	MatchRules.SetData( f17_arg0, f17_arg1, (MatchRules.GetData( f17_arg0, f17_arg1 ) + f17_arg3) % f17_arg2 )
end

Survival.DifficultyButtonChangeLeft = function ()
	Survival.OptionChange( "hordeData", "difficulty", 3, -1 )
end

Survival.DifficultyButtonChangeRight = function ()
	Survival.OptionChange( "hordeData", "difficulty", 3, 1 )
end

Survival.StartingWaveButtonChangeLeft = function ()
	Survival.OptionChange( "hordeData", "startingWave", 5, -1 )
end

Survival.StartingWaveButtonChangeRight = function ()
	Survival.OptionChange( "hordeData", "startingWave", 5, 1 )
end

Survival.DifficultyButtonText = function ()
	local f22_local0 = MatchRules.GetData( "hordeData", "difficulty" ) or 0
	if f22_local0 == 0 then
		return Engine.Localize( "@LUA_MENU_BOTS_REGULAR" )
	elseif f22_local0 == 1 then
		return Engine.Localize( "@LUA_MENU_BOTS_HARDENED" )
	elseif f22_local0 == 2 then
		return Engine.Localize( "@LUA_MENU_BOTS_VETERAN" )
	else
		
	end
end

Survival.StartingWaveButtonText = function ()
	local f23_local0 = MatchRules.GetData( "hordeData", "startingWave" ) or 0
	if f23_local0 == 0 then
		return Engine.Localize( "@LUA_MENU_1" )
	elseif f23_local0 == 1 then
		return Engine.Localize( "@LUA_MENU_5" )
	elseif f23_local0 == 2 then
		return Engine.Localize( "@LUA_MENU_10" )
	elseif f23_local0 == 3 then
		return Engine.Localize( "@LUA_MENU_15" )
	elseif f23_local0 == 4 then
		return Engine.Localize( "@LUA_MENU_20" )
	else
		
	end
end

Survival.SupportDropsButtonText = function ()
	local f24_local0 = MatchRules.GetData( "hordeData", "supportDropsOff" )
	local f24_local1 = "@LUA_MENU_ENABLED"
	if f24_local0 then
		f24_local1 = "@LUA_MENU_DISABLED"
	end
	return Engine.Localize( f24_local1 )
end

Survival.SupportDropsButtonChange = function ()
	MatchRules.SetData( "hordeData", "supportDropsOff", not MatchRules.GetData( "hordeData", "supportDropsOff" ) )
end

Survival.UpdateMapName = function ()
	local f26_local0 = Engine.GetDvarString( "ui_mapname" )
	local f26_local1 = 1
	for f26_local2 = 1, #Survival.levelTitles, 1 do
		if f26_local0 == string.lower( "mp_" .. Survival.levelTitles[f26_local2] ) then
			f26_local1 = Survival.GetLevelGroup( Survival.FindMapIndexByName( f26_local0 ) )
			break
		end
	end
	if not Survival.IsGroupUnlocked( f26_local1 ) then
		Engine.SetDvarString( "ui_mapname", string.lower( "mp_" .. Survival.levelTitles[1] ) )
	end
end

