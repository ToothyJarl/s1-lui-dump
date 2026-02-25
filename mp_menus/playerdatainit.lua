local f0_local0 = function ( f1_arg0, f1_arg1, f1_arg2, f1_arg3 )
	if f1_arg2 == nil or f1_arg2 == "privateMatchSquadMembers" then
		return Engine.TableLookup( "mp/classTable.csv", 0, f1_arg1, f1_arg0 % 10 + 1 )
	elseif f1_arg3 == 0 then
		return Engine.TableLookup( "mp/classTableAssault.csv", 0, f1_arg1, 1 )
	elseif f1_arg3 == 1 then
		return Engine.TableLookup( "mp/classTableCQB.csv", 0, f1_arg1, 1 )
	elseif f1_arg3 == 2 then
		return Engine.TableLookup( "mp/classTableAssassin.csv", 0, f1_arg1, 1 )
	elseif f1_arg3 == 3 then
		return Engine.TableLookup( "mp/classTableHeavyGunner.csv", 0, f1_arg1, 1 )
	elseif f1_arg3 == 4 then
		return Engine.TableLookup( "mp/classTableSniper.csv", 0, f1_arg1, 1 )
	else
		return Engine.TableLookup( "mp/classTableAssault.csv", 0, f1_arg1, 1 )
	end
end

local f0_local1 = function ( f2_arg0, f2_arg1, f2_arg2 )
	local f2_local0 = {}
	local f2_local1 = 0
	local f2_local2 = Engine.TableLookupByRow( f2_arg0, f2_local1, f2_arg2 )
	while f2_local2 ~= "" do
		if f2_local2 == f2_arg1 then
			f2_local0[#f2_local0 + 1] = f2_local1
		end
		f2_local1 = f2_local1 + 1
		f2_local2 = Engine.TableLookupByRow( f2_arg0, f2_local1, f2_arg2 )
	end
	return f2_local0
end

local f0_local2 = function ( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5, f3_arg6 )
	local f3_local0 = f0_local0( f3_arg4, "loadout" .. f3_arg6, f3_arg2, f3_arg3 )
	local f3_local1 = f0_local0( f3_arg4, "loadout" .. f3_arg6 .. "Attachment", f3_arg2, f3_arg3 )
	local f3_local2 = f0_local0( f3_arg4, "loadout" .. f3_arg6 .. "Attachment2", f3_arg2, f3_arg3 )
	local f3_local3 = f0_local0( f3_arg4, "loadout" .. f3_arg6 .. "Attachment3", f3_arg2, f3_arg3 )
	local f3_local4 = f0_local0( f3_arg4, "loadout" .. f3_arg6 .. "Camo", f3_arg2, f3_arg3 )
	Engine.SetPlayerDataEx( f3_arg0, f3_arg1, f3_arg2, f3_arg3, "loadouts", f3_arg4, "weaponSetups", f3_arg5, "weapon", f3_local0 )
	Engine.SetPlayerDataEx( f3_arg0, f3_arg1, f3_arg2, f3_arg3, "loadouts", f3_arg4, "weaponSetups", f3_arg5, "attachment", 0, f3_local1 )
	Engine.SetPlayerDataEx( f3_arg0, f3_arg1, f3_arg2, f3_arg3, "loadouts", f3_arg4, "weaponSetups", f3_arg5, "attachment", 1, f3_local2 )
	Engine.SetPlayerDataEx( f3_arg0, f3_arg1, f3_arg2, f3_arg3, "loadouts", f3_arg4, "weaponSetups", f3_arg5, "attachment", 2, f3_local3 )
	Engine.SetPlayerDataEx( f3_arg0, f3_arg1, f3_arg2, f3_arg3, "loadouts", f3_arg4, "weaponSetups", f3_arg5, "camo", f3_local4 )
	Engine.SetPlayerDataEx( f3_arg0, f3_arg1, f3_arg2, f3_arg3, "loadouts", f3_arg4, "weaponSetups", f3_arg5, "reticle", "none" )
end

local f0_local3 = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5, f4_arg6 )
	local f4_local0 = Cac.IsItemUnlocked( f4_arg0, f4_arg2, f4_arg4, f4_arg5 )
	local f4_local1 = Engine.GetPlayerDataEx( f4_arg0, f4_arg1, f4_arg2, f4_arg3, "loadouts", f4_arg4, "weaponSetups", f4_arg5, "weapon" )
	f0_local2( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, 0, "Primary" )
	f0_local2( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, 1, "Secondary" )
end

local f0_local4 = function ( f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4 )
	local f5_local0 = Engine.GetPlayerDataEx( f5_arg0, f5_arg1, f5_arg2, f5_arg3, "loadouts", f5_arg4, "perks", Cac.Indices.Grenade.Primary )
	local f5_local1 = Engine.GetPlayerDataEx( f5_arg0, f5_arg1, f5_arg2, f5_arg3, "loadouts", f5_arg4, "perks", Cac.Indices.Grenade.Secondary )
	Engine.SetPlayerDataEx( f5_arg0, f5_arg1, f5_arg2, f5_arg3, "loadouts", f5_arg4, "perks", Cac.Indices.Grenade.Primary, f0_local0( f5_arg4, "loadoutEquipment", f5_arg2, f5_arg3 ) )
	Engine.SetPlayerDataEx( f5_arg0, f5_arg1, f5_arg2, f5_arg3, "loadouts", f5_arg4, "perks", Cac.Indices.Grenade.Secondary, f0_local0( f5_arg4, "loadoutOffhand", f5_arg2, f5_arg3 ) )
end

local f0_local5 = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4 )
	for f6_local0 = 1, 8, 1 do
		local f6_local3 = f0_local0( f6_arg4, "loadoutPerk" .. f6_local0, f6_arg2, f6_arg3 )
		if f6_local3 ~= nil then
			if f6_local3 == "" then
				break
			end
			Engine.SetPlayerDataEx( f6_arg0, f6_arg1, f6_arg2, f6_arg3, "loadouts", f6_arg4, "abilitiesPicked", string.sub( f6_local3, 1, 1 ) + 0 - 1, string.sub( f6_local3, 2, 2 ) + 0 - 1, true )
		end
	end
end

local f0_local6 = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4 )
	for f7_local0 = 0, 5, 1 do
		local f7_local3 = f0_local0( f7_arg4, "loadoutStreak" .. f7_local0, f7_arg2, f7_arg3 )
		local f7_local4 = "assaultStreaks"
		local f7_local5 = f7_local0
		if f7_local0 > 2 then
			f7_local4 = "supportStreaks"
			f7_local5 = f7_local0 - 3
		end
		Engine.SetPlayerDataEx( f7_arg0, f7_arg1, f7_arg2, f7_arg3, "loadouts", f7_arg4, f7_local4, f7_local5, f7_local3 )
	end
end

local f0_local7 = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3 )
	for f8_local0 = 0, Cac.GetNumCustomSlots( "loadouts" ) - 1, 1 do
		Engine.SetPlayerDataEx( f8_arg0, f8_arg1, f8_arg2, f8_arg3, "loadouts", f8_local0, "name", Engine.Localize( f0_local0( f8_local0, "loadoutName" ) ) )
		f0_local3( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_local0, 0, "Primary" )
		f0_local3( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_local0, 1, "Secondary" )
		f0_local4( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_local0 )
		f0_local5( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_local0 )
		f0_local6( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_local0 )
	end
end

local f0_local8 = function ( f9_arg0, f9_arg1 )
	Engine.SetPlayerDataEx( f9_arg0, f9_arg1, "challengeState", "ch_prestige", 1 )
	Engine.SetPlayerDataEx( f9_arg0, f9_arg1, "challengeProgress", "ch_prestige", 0 )
end

local f0_local9 = function ( f10_arg0, f10_arg1 )
	local f10_local0 = 5
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "numTrends", 0 )
	for f10_local1 = 1, f10_local0, 1 do
		Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "trend", f10_local1 - 1, "timestamp", 0 )
		Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "trend", f10_local1 - 1, "kills", 0 )
		Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "trend", f10_local1 - 1, "deaths", 0 )
	end
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "war", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "war", "deaths", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "war", "kills", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "war", "bestkdr", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "war", "mostkills", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "ctf", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "ctf", "captures", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "ctf", "returns", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "ctf", "mostcaptures", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "ctf", "mostreturns", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dm", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dm", "deaths", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dm", "kills", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dm", "bestkdr", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dm", "mostkills", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dom", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dom", "captures", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dom", "defends", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dom", "mostcaptures", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "dom", "mostdefends", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "conf", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "conf", "confirms", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "conf", "denies", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "conf", "mostconfirms", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "conf", "mostdenies", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "sd", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "sd", "plants", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "sd", "defuses", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "sd", "mostplants", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "sd", "mostdefuses", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "hp", "numMatches", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "hp", "captures", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "hp", "defends", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "hp", "mostcaptures", 0 )
	Engine.SetPlayerDataEx( f10_arg0, f10_arg1, "combatRecord", "hp", "mostdefends", 0 )
end

function InitPlayerData( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg1.controller or 0
	f0_local8( f11_local0, CoD.StatsGroup.Ranked )
	f0_local9( f11_local0, CoD.StatsGroup.Ranked )
	Engine.SetPlayerDataEx( f11_local0, CoD.StatsGroup.Common, "enableBattleBuddy", false )
	InitChallengeData( f11_local0 )
	LUI.MOTD.ResetMOTDCounters( f11_local0 )
end

function InitPlayerDataExtended( f12_arg0, f12_arg1 )
	DebugPrint( "InitPlayerDataExtended" )
	local f12_local0 = f12_arg1.controller or 0
	for f12_local1 = CoD.StatsGroup.Ranked, CoD.StatsGroup.Private, 1 do
		local f12_local4 = 12
		local f12_local5 = "customClasses"
		if f12_local1 == CoD.StatsGroup.Private then
			f12_local5 = "privateMatchCustomClasses"
		end
		local f12_local6 = 0
		local f12_local7 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutPrimary", f12_local4 )
		local f12_local8 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutPrimary" .. "Attachment", f12_local4 )
		local f12_local9 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutPrimary" .. "Attachment2", f12_local4 )
		local f12_local10 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutPrimary" .. "Attachment3", f12_local4 )
		local f12_local11 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutPrimary" .. "Camo", f12_local4 )
		for f12_local12 = 0, 49, 1 do
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "weapon", f12_local7 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "attachment", 0, f12_local8 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "attachment", 1, f12_local9 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "attachment", 2, f12_local10 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "camo", f12_local11 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "reticle", "none" )
		end
		f12_local6 = 1
		f12_local7 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutSecondary", f12_local4 )
		f12_local8 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutSecondary" .. "Attachment", f12_local4 )
		f12_local9 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutSecondary" .. "Attachment2", f12_local4 )
		f12_local10 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutSecondary" .. "Attachment3", f12_local4 )
		f12_local11 = Engine.TableLookup( "mp/classTable.csv", 0, "loadoutSecondary" .. "Camo", f12_local4 )
		for f12_local12 = 0, 49, 1 do
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "weapon", f12_local7 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "attachment", 0, f12_local8 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "attachment", 1, f12_local9 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "attachment", 2, f12_local10 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "camo", f12_local11 )
			Engine.SetPlayerDataExtendedEx( f12_local0, f12_local1, f12_local5, f12_local12, "weaponSetups", f12_local6, "reticle", "none" )
		end
	end
end

