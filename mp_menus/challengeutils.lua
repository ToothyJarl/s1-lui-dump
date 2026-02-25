StandardChallengeColumns = {
	Ref = 0,
	Name = 1,
	Desc = 2,
	Label = 3,
	Weight = 4,
	Filter = 5,
	UnlockLevel = 6,
	ChallengeUnlock = 7,
	PrestigeShopUnlock = 8,
	Target1 = 9,
	XP1 = 10,
	Target2 = 11,
	XP2 = 12,
	Target3 = 13,
	XP3 = 14,
	Target4 = 15,
	XP4 = 16,
	Target5 = 17,
	XP5 = 18,
	Target6 = 19,
	XP6 = 20,
	Target7 = 21,
	XP7 = 22,
	Target8 = 23,
	XP8 = 24,
	Target9 = 25,
	XP9 = 26,
	ChallengeID = 27,
	ItemGUID1 = 28,
	ItemGUID2 = 29,
	ItemGUID3 = 30,
	ItemGUID4 = 31,
	ItemGUID5 = 32,
	ItemGUID6 = 33,
	ItemGUID7 = 34,
	ItemGUID8 = 35,
	ItemGUID9 = 36,
	ItemGUID10 = 37,
	ItemGUID11 = 38,
	ItemGUID12 = 39,
	ItemGUID13 = 40,
	ItemGUID14 = 41
}
AllChallengesTable = {
	File = "mp/allChallengesTable.csv",
	Cols = StandardChallengeColumns
}
DailyChallengesTable = {
	File = "mp/dailyChallengesTable.csv",
	Cols = StandardChallengeColumns
}
WeeklyChallengesTable = {
	File = "mp/weekleyChallengesTable.csv",
	Cols = StandardChallengeColumns
}
ChallengeCategoryNavTable = {
	File = "mp/challengeCategoryNav.csv",
	Cols = {
		Ref = 0,
		Parent = 1,
		Name = 2,
		Filter = 3,
		Image1 = 4,
		Image1Width = 5,
		Image1Height = 6,
		Image2 = 7,
		Image2Width = 8,
		Image2Height = 9,
		HideWhenEmpty = 10
	}
}
TierStrings = {
	"LUA_MENU_ROMAN_ONE",
	"LUA_MENU_ROMAN_TWO",
	"LUA_MENU_ROMAN_THREE",
	"LUA_MENU_ROMAN_FOUR",
	"LUA_MENU_ROMAN_FIVE",
	"LUA_MENU_ROMAN_SIX",
	"LUA_MENU_ROMAN_SEVEN",
	"LUA_MENU_ROMAN_EIGHT",
	"LUA_MENU_ROMAN_NINE"
}
ChallengeStatus = {
	Locked = {
		text = "MENU_LOCKED",
		color = Colors.red,
		animState = "locked"
	},
	Unlocked = {
		text = "",
		color = Colors.white,
		animState = "default"
	},
	Complete = {
		text = "CHALLENGE_COMPLETE",
		color = Colors.green,
		animState = "complete"
	}
}
local f0_local0 = "ch_marksman_iw5_dlcgun12"
GrandMasterPrestigeGUIDMapping = {
	["0x1000274"] = "0x100004E",
	["0x1000237"] = "0x1000120",
	["0x1000238"] = "0x1000065",
	["0x1000239"] = "0x100008E",
	["0x100023A"] = "0x1000084",
	["0x100023B"] = "0x10000C2",
	["0x100023C"] = "0x1000116",
	["0x100023D"] = "0x1000182",
	["0x100023E"] = "0x10001D3",
	["0x100023F"] = "0x10000E9",
	["0x1000240"] = "0x1000058",
	["0x1000241"] = "0x10000FE",
	["0x1000242"] = "0x100014A",
	["0x1000243"] = "0x10000F4",
	["0x100029D"] = "0x10000FD",
	["0x10002B3"] = "0x1000044"
}
function InitChallengeData( f1_arg0, f1_arg1 )
	local f1_local0 = 1
	local f1_local1 = Engine.TableLookupByRow( AllChallengesTable.File, f1_local0, AllChallengesTable.Cols.Ref )
	while f1_local1 and f1_local1 ~= "" do
		local f1_local2 = Engine.TableLookupByRow( AllChallengesTable.File, f1_local0, AllChallengesTable.Cols.UnlockLevel )
		local f1_local3 = Engine.TableLookupByRow( AllChallengesTable.File, f1_local0, AllChallengesTable.Cols.ChallengeUnlock )
		local f1_local4 = Engine.TableLookupByRow( AllChallengesTable.File, f1_local0, AllChallengesTable.Cols.PrestigeShopUnlock )
		local f1_local5 = true
		if f1_local5 then
			if f1_local2 ~= "" and tonumber( f1_local2 ) >= 1 then
				f1_local5 = false
			else
				f1_local5 = true
			end
		end
		if f1_local5 then
			f1_local5 = f1_local3 == ""
		end
		if f1_local5 then
			f1_local5 = f1_local4 == ""
		end
		if f1_local5 and Engine.CheckPlayerDataEx( f1_arg0, CoD.StatsGroup.Ranked, "challengeState", f1_local1 ) then
			local f1_local6 = true
			if f1_arg1 and Engine.GetPlayerDataEx( f1_arg0, CoD.StatsGroup.Ranked, "challengeState", f1_local1 ) ~= 0 then
				f1_local6 = false
			end
			if f1_local6 then
				Engine.SetPlayerDataEx( f1_arg0, CoD.StatsGroup.Ranked, "challengeState", f1_local1, 1 )
			end
		end
		f1_local0 = f1_local0 + 1
		f1_local1 = Engine.TableLookupByRow( AllChallengesTable.File, f1_local0, AllChallengesTable.Cols.Ref )
	end
end

function ParseChallengeName( f2_arg0 )
	local f2_local0 = f2_arg0
	local f2_local1 = 1
	if f2_arg0 ~= "" then
		local f2_local2 = string.len( f2_arg0 )
		local f2_local3 = string.sub( f2_arg0, 1, f2_local2 - 2 )
		local f2_local4 = string.sub( f2_arg0, f2_local2 - 1, f2_local2 - 1 )
		local f2_local5 = tonumber( string.sub( f2_arg0, f2_local2 ) )
		if f2_local4 == "_" and TierStrings[f2_local5] ~= nil then
			f2_local1 = f2_local5
			f2_local0 = f2_local3
		else
			DebugPrint( "ref " .. f2_arg0 .. "does not contain valid tier, defaulting to tier 1" )
		end
	end
	return f2_local0, f2_local1
end

function GetFieldForChallenge( f3_arg0, f3_arg1 )
	local f3_local0 = assert
	local f3_local1
	if f3_arg1 < AllChallengesTable.Cols.Ref or f3_arg1 > AllChallengesTable.Cols.ItemGUID14 then
		f3_local1 = false
	else
		f3_local1 = true
	end
	f3_local0( f3_local1, "Invalid column in GetFieldForChallenge( challenge_ref, column )" )
	return Engine.TableLookup( AllChallengesTable.File, AllChallengesTable.Cols.Ref, f3_arg0, f3_arg1 )
end

function GetChallengeName( f4_arg0 )
	local f4_local0 = GetFieldForChallenge( f4_arg0, AllChallengesTable.Cols.Name )
	if f4_local0 == "" then
		DebugPrint( "Warning, challenge " .. f4_arg0 .. " not found in allChallengesTable.csv" )
		return f4_local0
	else
		return Engine.Localize( f4_local0 )
	end
end

function GetChallengeNameWithTier( f5_arg0, f5_arg1 )
	local f5_local0 = GetChallengeName( f5_arg0 )
	if GetChallengeTierCount( f5_arg0 ) > 1 and f5_arg1 > 0 then
		f5_local0 = Engine.Localize( "LUA_MENU_CHALLENGE_AND_TIER", f5_local0, Engine.Localize( TierStrings[f5_arg1] ) )
	end
	return f5_local0
end

function GetChallengeImage( f6_arg0 )
	local f6_local0 = Engine.TableLookup( SplashTable.File, SplashTable.Cols.Ref, f6_arg0, SplashTable.Cols.Image )
	if f6_local0 == "" then
		DebugPrint( "Warning, image for challenge " .. f6_arg0 .. " not found in splashTable.csv, using fallback ui_challenge_unlocked" )
		f6_local0 = "ui_challenge_unlocked"
	end
	return RegisterMaterial( f6_local0 )
end

function GetChallengeTierCount( f7_arg0 )
	local f7_local0 = 0
	local f7_local1 = 9
	for f7_local2 = 1, f7_local1, 1 do
		if GetFieldForChallenge( f7_arg0, AllChallengesTable.Cols.Target1 + (f7_local2 - 1) * 2 ) == "" then
			break
		end
		f7_local0 = f7_local0 + 1
	end
	return f7_local0
end

function GetChallengeStatus( f8_arg0, f8_arg1, f8_arg2, f8_arg3 )
	if f8_arg1 < 1 then
		return ChallengeStatus.Locked
	elseif f8_arg1 <= GetChallengeTierCount( f8_arg0 ) then
		if f8_arg3 <= f8_arg2 then
			return ChallengeStatus.Complete
		else
			return ChallengeStatus.Unlocked
		end
	else
		return ChallengeStatus.Complete
	end
end

function GetChallengeReward( f9_arg0, f9_arg1 )
	if f9_arg1 < 1 then
		f9_arg1 = 1
	end
	local f9_local0 = nil
	if f9_arg1 > 0 then
		f9_local0 = GetFieldForChallenge( f9_arg0, AllChallengesTable.Cols.ItemGUID1 + f9_arg1 - 1 )
	else
		f9_local0 = GetFieldForChallenge( f9_arg0, AllChallengesTable.Cols.ItemGUID1 )
	end
	if GrandMasterPrestigeGUIDMapping[f9_local0] then
		f9_local0 = GrandMasterPrestigeGUIDMapping[f9_local0]
	end
	return f9_local0
end

function GetChallengeXPReward( f10_arg0, f10_arg1 )
	if f10_arg1 < 1 then
		f10_arg1 = 1
	end
	local f10_local0 = nil
	if f10_arg1 > 0 then
		f10_local0 = GetFieldForChallenge( f10_arg0, AllChallengesTable.Cols.XP1 + (f10_arg1 - 1) * 2 )
	else
		f10_local0 = GetFieldForChallenge( f10_arg0, AllChallengesTable.Cols.XP1 )
	end
	if f10_local0 and f10_local0 ~= "" then
		f10_local0 = tonumber( f10_local0 )
	end
	return f10_local0
end

function GetChallengeXPRewardByRow( f11_arg0, f11_arg1 )
	if f11_arg1 < 1 then
		f11_arg1 = 1
	end
	local f11_local0 = Engine.TableLookupByRow( AllChallengesTable.File, f11_arg0, AllChallengesTable.Cols.XP1 + (f11_arg1 - 1) * 2 )
	if f11_local0 and f11_local0 ~= "" then
		f11_local0 = tonumber( f11_local0 )
	end
	return f11_local0
end

function GetChallengeState( f12_arg0, f12_arg1 )
	if IsDailyChallenge( f12_arg1 ) then
		return Engine.GetPlayerDataEx( f12_arg0, CoD.StatsGroup.Ranked, "challengeState", f0_local0 )
	end
	local f12_local0 = Engine.GetChallengeState( f12_arg0, f12_arg1 )
	if f12_local0 == 0 and Engine.InFrontend() and GetFieldForChallenge( f12_arg1, AllChallengesTable.Cols.Ref ) then
		f12_local0 = 1
		Engine.SetPlayerDataEx( f12_arg0, CoD.StatsGroup.Ranked, "challengeState", f12_arg1, f12_local0 )
	end
	return f12_local0
end

function GetChallengeProgress( f13_arg0, f13_arg1 )
	if IsDailyChallenge( f13_arg1 ) then
		return Engine.GetPlayerDataEx( f13_arg0, CoD.StatsGroup.Ranked, "challengeProgress", f0_local0 )
	else
		return Engine.GetChallengeProgress( f13_arg0, f13_arg1 )
	end
end

function IsDailyChallenge( f14_arg0 )
	return string.sub( f14_arg0, 1, 9 ) == "ch_daily_"
end

function GetDailyChallengeRef( f15_arg0 )
	return string.format( "ch_daily_%02d", f15_arg0 )
end

function GetChallengeTarget( f16_arg0, f16_arg1 )
	if f16_arg1 < 1 then
		f16_arg1 = 1
	end
	return tonumber( GetFieldForChallenge( f16_arg0, AllChallengesTable.Cols.Target1 + (f16_arg1 - 1) * 2 ) ) or 0
end

function GetChallengeTargetByRow( f17_arg0, f17_arg1 )
	if f17_arg1 < 1 then
		f17_arg1 = 1
	end
	return tonumber( Engine.TableLookupByRow( AllChallengesTable.File, f17_arg0, AllChallengesTable.Cols.Target1 + (f17_arg1 - 1) * 2 ) ) or 0
end

function IsUnlockItem( f18_arg0 )
	local f18_local0 = false
	if f18_arg0 and f18_arg0 ~= "" then
		if Engine.InFrontend() and CaoItems ~= nil and CaoItems[f18_arg0] then
			f18_local0 = true
		elseif f18_arg0 == "weaponCamo" then
			f18_local0 = true
		elseif f18_arg0 == "attachmentUnlock" or f18_arg0 == "weaponAttachment" or f18_arg0 == "attachmentUnlockSpecial" then
			f18_local0 = true
		elseif f18_arg0 == "title" then
			f18_local0 = true
		elseif f18_arg0 == "icon" then
			f18_local0 = true
		elseif f18_arg0 == "loot" or f18_arg0 == "gear" then
			f18_local0 = true
		end
	end
	return f18_local0
end

function GetNameForUnlockItem( f19_arg0, f19_arg1 )
	assert( IsUnlockItem( f19_arg0 ) )
	local f19_local0 = nil
	if f19_arg0 == "weaponCamo" then
		f19_local0 = Engine.Localize( Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, GetCamoRefForUnlock( f19_arg1 ), CamoTable.Cols.Name ) )
	elseif f19_arg0 == "attachmentUnlock" or f19_arg0 == "weaponAttachment" or f19_arg0 == "attachmentUnlockSpecial" then
		local f19_local1 = f19_arg1
		local f19_local2, f19_local3 = string.find( f19_local1, " " )
		if f19_local3 then
			f19_local1 = string.sub( f19_arg1, f19_local3 + 1 )
		end
		f19_local0 = Engine.Localize( Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.BaseRef, f19_local1, AttachmentTable.Cols.Name ) )
	elseif f19_arg0 == "title" then
		
	elseif f19_arg0 == "icon" then
		f19_local0 = Engine.Localize( "MENU_PLAYERCARD_ICON" )
	elseif f19_arg0 == "loot" then
		f19_local0 = Engine.Localize( Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f19_arg1, StatsTable.Cols.Name ) )
	elseif CaoItems[f19_arg0] then
		for f19_local1 = 1, #CaoItems[f19_arg0], 1 do
			local f19_local4 = CaoItems[f19_arg0][f19_local1]
			if f19_arg1 == f19_local4.guid then
				f19_local0 = f19_local4.name
			end
		end
	end
	return f19_local0
end

function GetImageForUnlockItem( f20_arg0, f20_arg1, f20_arg2 )
	assert( IsUnlockItem( f20_arg1 ) )
	local f20_local0 = nil
	if Cac.GetItemLockState( f20_arg0, nil, f20_arg2 ) == "Hidden" then
		return RegisterMaterial( "weapon_locked_pistol" )
	elseif f20_arg1 == "weaponCamo" then
		f20_local0 = RegisterMaterial( Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, GetCamoRefForUnlock( f20_arg2 ), CamoTable.Cols.Image ) )
	elseif f20_arg1 == "attachmentUnlock" or f20_arg1 == "weaponAttachment" or f20_arg1 == "attachmentUnlockSpecial" then
		local f20_local1 = f20_arg2
		local f20_local2, f20_local3 = string.find( f20_local1, " " )
		if f20_local3 then
			f20_local1 = string.sub( f20_arg2, f20_local3 + 1 )
		end
		f20_local0 = RegisterMaterial( Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.BaseRef, f20_local1, AttachmentTable.Cols.Image ) )
	elseif f20_arg1 == "title" then
		f20_local0 = RegisterMaterial( f20_arg2 )
	elseif f20_arg1 == "icon" then
		local f20_local1 = f20_arg2
		if f20_local1 and f20_local1 ~= "" then
			f20_local0 = f20_local1
		end
	elseif f20_arg1 == "loot" then
		if Cac.GetItemType( Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f20_arg2, StatsTable.Cols.GUID ) ) == ItemTypes.Weapon or ItemTypes.Costume then
			f20_local0 = RegisterMaterial( Cac.GetImageNameFromStatsTable( f20_arg2 ) )
		end
	elseif CaoItems[f20_arg1] then
		for f20_local1 = 1, #CaoItems[f20_arg1], 1 do
			local f20_local4 = CaoItems[f20_arg1][f20_local1]
			if f20_arg2 == f20_local4.guid then
				f20_local0 = f20_local4.image
			end
		end
	end
	return f20_local0
end

function GetCamoRefForUnlock( f21_arg0 )
	local f21_local0 = f21_arg0
	local f21_local1, f21_local2 = string.find( f21_local0, " " )
	if f21_local2 then
		f21_local0 = string.sub( f21_arg0, f21_local2 + 1 )
	end
	return f21_local0
end

function GetUnlocksByChallenge( f22_arg0, f22_arg1 )
	if f22_arg1 == 0 then
		f22_arg1 = 1
	end
	local f22_local0 = f22_arg0 .. "_" .. f22_arg1
	local f22_local1 = {}
	local f22_local2 = ""
	local f22_local3 = ""
	local f22_local4 = ""
	local f22_local5 = 0
	while true do
		f22_local3 = Engine.TableLookupByRow( UnlockTable.File, f22_local5, UnlockTable.Cols.ItemId )
		f22_local2 = Engine.TableLookupByRow( UnlockTable.File, f22_local5, UnlockTable.Cols.Challenge )
		if f22_local3 == "" then
			return f22_local1
		elseif f22_local2 == f22_local0 then
			table.insert( f22_local1, {
				row = f22_local5,
				item = f22_local3,
				type = Engine.TableLookupByRow( UnlockTable.File, f22_local5, UnlockTable.Cols.Type )
			} )
		end
		f22_local5 = f22_local5 + 1
	end
end

function GetChallengeDataOverrideTargetAndProgress( f23_arg0, f23_arg1, f23_arg2 )
	local f23_local0 = f23_arg1 or 0
	if f23_arg0 == "ch_exomech_frontier" then
		if 0 < f23_arg1 then
			f23_local0 = string.format( "%.1f", math.floor( f23_arg1 / 528 * 10 + 0.5 ) / 10 )
		end
		f23_arg2 = 62
	end
	return f23_arg1, f23_arg2, f23_local0
end

function GetChallengeData( f24_arg0, f24_arg1, f24_arg2, f24_arg3 )
	local f24_local0 = {
		Ref = f24_arg1,
		Name = "",
		Desc = "",
		Label = "",
		Image = "",
		Progress = 0,
		MaxProgress = 0,
		PercentProgress = 0,
		RewardXP = 0,
		RewardCurrency = 0,
		RewardName = nil,
		RewardImage = nil,
		RewardType = nil,
		ExtraRewardImages = nil,
		ExtraRewardTypes = nil,
		ProgressText = "",
		NumTiers = 0,
		ActiveTier = 0,
		Completed = false,
		Status = ChallengeStatus.Locked,
		Name = GetChallengeName( f24_arg1 ),
		Image = GetChallengeImage( f24_arg1 )
	}
	if f24_local0.Name ~= "" then
		f24_local0.NumTiers = GetChallengeTierCount( f24_arg1 )
		local f24_local1 = GetChallengeState( f24_arg0, f24_arg1 )
		if f24_arg2 then
			f24_local0.ActiveTier = math.min( f24_local0.NumTiers, f24_local1 - 1 )
		elseif f24_arg3 ~= nil then
			f24_local0.ActiveTier = math.min( f24_local0.NumTiers, f24_arg3 )
		else
			f24_local0.ActiveTier = math.min( f24_local0.NumTiers, f24_local1 )
		end
		f24_local0.Progress = GetChallengeProgress( f24_arg0, f24_arg1 )
		f24_local0.Name = GetChallengeNameWithTier( f24_arg1, f24_local0.ActiveTier )
		f24_local0.RewardXP = GetChallengeXPReward( f24_arg1, f24_local0.ActiveTier )
		local f24_local2 = GetChallengeTarget( f24_arg1, f24_local0.ActiveTier )
		f24_local0.Desc = Engine.Localize( GetFieldForChallenge( f24_arg1, AllChallengesTable.Cols.Desc ), f24_local2 )
		if f24_local0.ActiveTier > 0 then
			if f24_local0.NumTiers < f24_local1 then
				f24_local0.Status = ChallengeStatus.Complete
			else
				local f24_local3
				if f24_local2 <= f24_local0.Progress then
					f24_local3 = ChallengeStatus.Complete
					if not f24_local3 then
					
					else
						f24_local0.Status = f24_local3
					end
				end
				f24_local3 = ChallengeStatus.Unlocked
			end
		end
		f24_local0.Completed = f24_local0.Status == ChallengeStatus.Complete
		local f24_local3 = GetUnlocksByChallenge( f24_arg1, f24_local0.ActiveTier )
		if #f24_local3 > 0 then
			if IsUnlockItem( f24_local3[1].type ) then
				local f24_local4 = GetImageForUnlockItem( f24_arg0, f24_local3[1].type, f24_local3[1].item )
				f24_local0.RewardName = GetNameForUnlockItem( f24_local3[1].type, f24_local3[1].item )
				f24_local0.RewardImage = f24_local4
				f24_local0.RewardType = f24_local3[1].type
				table.remove( f24_local3, 1 )
			end
			for f24_local4 = 1, #f24_local3, 1 do
				if IsUnlockItem( f24_local3[f24_local4].type ) then
					if not f24_local0.ExtraRewardImages then
						f24_local0.ExtraRewardImages = {}
						f24_local0.ExtraRewardTypes = {}
					end
					table.insert( f24_local0.ExtraRewardImages, GetImageForUnlockItem( f24_arg0, f24_local3[f24_local4].type, f24_local3[f24_local4].item ) )
					table.insert( f24_local0.ExtraRewardTypes, f24_local3[f24_local4].type )
				end
			end
		end
	end
	return f24_local0
end

local f0_local1 = function ( f25_arg0, f25_arg1 )
	local f25_local0 = {}
	local f25_local1 = ""
	local f25_local2 = ""
	local f25_local3 = 0
	while true do
		f25_local1 = Engine.TableLookupByRow( UnlockTable.File, f25_local3, UnlockTable.Cols.ItemId )
		if f25_local1 == "" then
			
		elseif Engine.TableLookupByRow( UnlockTable.File, f25_local3, UnlockTable.Cols.Type ) == "title" and f25_local1 == f25_arg1 then
			local f25_local4 = Engine.TableLookupByRow( UnlockTable.File, f25_local3, UnlockTable.Cols.Challenge )
			local f25_local5, f25_local6 = ParseChallengeName( f25_local4 )
			f25_local0.target = GetChallengeTarget( f25_local5, f25_local6 )
			if f25_local4 == "ch_prestige_max" then
				f25_local0.name = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX" )
				f25_local0.desc = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX_DESC" )
			elseif f25_local4 == "ch_prestige_max_2" then
				f25_local0.name = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX2" )
				f25_local0.desc = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX2_DESC" )
			else
				f25_local0.name = GetChallengeNameWithTier( f25_local5, f25_local6 )
				f25_local0.desc = Engine.Localize( GetFieldForChallenge( f25_local5, AllChallengesTable.Cols.Desc ), f25_local0.target )
			end
			f25_local0.progress = GetChallengeProgress( f25_arg0, f25_local5 )
			f25_local0.progressString = f25_local0.progress
			f25_local0.progress, f25_local0.target, f25_local0.progressString = GetChallengeDataOverrideTargetAndProgress( f25_local5, f25_local0.progress, f25_local0.target )
			if f25_local5 and f25_local5 ~= "" then
				local f25_local7 = GetChallengeState( f25_arg0, f25_local5 )
				if f25_local7 < f25_local6 or f25_local7 == f25_local6 and f25_local0.progress < f25_local0.target then
					f25_local0.lockedByChallenge = true
				end
			end
			local f25_local7 = Engine.TableLookup( AllChallengesTable.File, AllChallengesTable.Cols.Ref, f25_local5, AllChallengesTable.Cols.Name )
			if f25_local7 == "MPUI_MVP" or f25_local7 == "MPUI_WINS" then
				local f25_local8 = Engine.TableLookup( AllChallengesTable.File, AllChallengesTable.Cols.Ref, f25_local5, AllChallengesTable.Cols.Filter )
				if f25_local8 == "ffa" then
					f25_local8 = "dm"
				end
				if f25_local8 == "tdm" then
					f25_local8 = "war"
				end
				f25_local0.gameMode = Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f25_local8, GameTypesTable.Cols.Name ) )
			end
		else
			f25_local3 = f25_local3 + 1
			goto basicblock_2:
		end
		return f25_local0
	end
end

function GetClanEntitlementDataForCard( f26_arg0, f26_arg1 )
	local f26_local0 = {}
	local f26_local1 = Engine.TableLookupByRow( CallingCardTable.File, f26_arg1, CallingCardTable.Cols.ClanEntitlement )
	if f26_local1 and f26_local1 ~= "" then
		local f26_local2 = true
		if Clan.IsEnabled() and Clan.AlreadyMember( f26_arg0 ) and Clan.IsEntitlementUnlocked( f26_arg0, f26_local1 ) then
			f26_local2 = false
		end
		f26_local0.lockedByClanEntitlement = f26_local2
	end
	return f26_local0
end

function GetCallingcards( f27_arg0, f27_arg1 )
	local f27_local0 = 0
	local f27_local1 = 1
	local f27_local2 = {}
	while Engine.TableLookupByRow( CallingCardTable.File, f27_local0, 0 ) ~= "" do
		if Engine.TableLookupByRow( CallingCardTable.File, f27_local0, CallingCardTable.Cols.Category ) == f27_arg1 then
			local f27_local3 = {}
			local f27_local4 = true
			f27_local3.cardIndex = Engine.TableLookupByRow( CallingCardTable.File, f27_local0, CallingCardTable.Cols.Ref )
			local f27_local5 = Engine.TableLookupByRow( CallingCardTable.File, f27_local0, CallingCardTable.Cols.Image )
			f27_local3.image = f27_local5
			f27_local3.challengeData = f0_local1( f27_arg0, f27_local5 )
			local f27_local6 = GetClanEntitlementDataForCard( f27_arg0, f27_local0 )
			f27_local3.clanEntitlementData = f27_local6
			if f27_local6.lockedByClanEntitlement and not Clan.IsEnabled() then
				f27_local4 = false
			end
			local f27_local7, f27_local8, f27_local9 = Cac.GetItemLockState( f27_arg0, nil, f27_local5, true )
			if Engine.Inventory_GetItemTypeByReference( f27_local5 ) == Cac.InventoryItemType.Entitlement then
				if Engine.IsItemUnlocked( f27_arg0, f27_local5 ) or f27_local8 == Cac.ItemLockStatus.DlcRequired then
					f27_local3.challengeData = {}
					f27_local4 = true
				else
					f27_local4 = false
				end
			end
			f27_local3.unlockData = {
				lockState = f27_local7,
				lockStatus = f27_local8,
				unlockMessage = f27_local9,
				unlockRank = tonumber( Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f27_local5, UnlockTable.Cols.Rank ) ),
				unlockPrestigeLevel = tonumber( Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f27_local5, UnlockTable.Cols.PrestigeLevel ) ),
				unlockChallenge = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f27_local5, UnlockTable.Cols.Challenge )
			}
			if f27_local8 == Cac.ItemLockStatus.DlcRequired then
				f27_local3.unlockData.dlcRequirement = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f27_local5, UnlockTable.Cols.DlcLevel )
				f27_local3.unlockData.dlcEarlyAccess = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f27_local5, UnlockTable.Cols.DlcEarlyAccess ) == "1"
			end
			if f27_local4 == true then
				f27_local2[f27_local1] = f27_local3
				f27_local1 = f27_local1 + 1
			end
			local f27_local10
			if f27_local3.clanEntitlementData.lockedByClanEntitlement or f27_local3.unlockData.lockState == "Locked" then
				f27_local10 = not Engine.GetDvarBool( "unlockAllItems" )
			else
				f27_local10 = false
			end
			f27_local3.locked = f27_local10
			if f27_local3.locked then
				f27_local3.displayStatus = "locked"
			else
				f27_local3.displayStatus = "visible"
			end
		end
		f27_local0 = f27_local0 + 1
	end
	return f27_local2
end

function GetActiveDailyChallenge( f28_arg0 )
	if Engine.GetDvarInt( "dailychallenge_killswitch" ) == 0 and Engine.GetDvarInt( "dailychallenge_killswitch2" ) == 0 then
		return nil
	else
		local f28_local0 = Engine.GetPlayerDataEx( f28_arg0, CoD.StatsGroup.Ranked, "dailyChallengeId", 0 )
		if f28_local0 > 0 then
			return GetDailyChallengeRef( f28_local0 )
		else
			return nil
		end
	end
end

