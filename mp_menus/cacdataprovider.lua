require( "LUI.mp_menus.s1CacUtils" )

LUI.CacDataProvider = {}
LUI.CacDataProvider.WeaponRestrictions = {
	{
		name = "no_attachment",
		dataProvider = Cac.GetWeaponRestrictionNoAttachments
	},
	{
		name = "no_optics",
		dataProvider = Cac.GetWeaponRestrictionNoOptics
	},
	{
		name = "no_mods",
		dataProvider = Cac.GetWeaponRestrictionNoMods
	}
}
LUI.CacDataProvider.WeaponStats = {
	{
		name = "damage",
		statBars = true,
		dataProvider = Cac.GetWeaponDamage
	},
	{
		name = "accuracy",
		statBars = true,
		dataProvider = Cac.GetWeaponAccuracy
	},
	{
		name = "firerate",
		statBars = true,
		dataProvider = Cac.GetWeaponFireRate
	},
	{
		name = "range",
		statBars = true,
		dataProvider = Cac.GetWeaponRange
	},
	{
		name = "handling",
		statBars = true,
		dataProvider = Cac.GetWeaponHandling
	},
	{
		name = "mobility",
		statBars = true,
		dataProvider = Cac.GetWeaponMobility
	},
	{
		name = "total_ammo",
		statBars = false,
		dataProvider = Cac.GetWeaponAmmoCount
	},
	{
		name = "magazine",
		statBars = false,
		dataProvider = Cac.GetWeaponMagazineSize
	}
}
LUI.CacDataProvider.AttachmentStats = {
	{
		name = "damage",
		statBars = true,
		dataProvider = Cac.GetAttachmentDamage
	},
	{
		name = "accuracy",
		statBars = true,
		dataProvider = Cac.GetAttachmentAccuracy
	},
	{
		name = "firerate",
		statBars = true,
		dataProvider = Cac.GetAttachmentFireRate
	},
	{
		name = "range",
		statBars = true,
		dataProvider = Cac.GetAttachmentRange
	},
	{
		name = "handling",
		statBars = true,
		dataProvider = Cac.GetAttachmentHandling
	},
	{
		name = "mobility",
		statBars = true,
		dataProvider = Cac.GetAttachmentMobility
	},
	{
		name = "total_ammo",
		statBars = false,
		dataProvider = nil
	},
	{
		name = "magazine",
		statBars = false,
		dataProvider = nil
	},
	{
		name = "attachment",
		statBars = false,
		dataProvider = nil
	}
}
LUI.CacDataProvider.WeaponStatIcon = function ( f1_arg0 )
	return RegisterMaterial( "s1_cac_stats_icon_" .. f1_arg0 )
end

LUI.CacDataProvider.WeaponStatText = function ( f2_arg0 )
	return Engine.Localize( "LUA_MENU_WEAPSTATS_" .. f2_arg0 )
end

LUI.CacDataProvider.GetRestricted = function ( f3_arg0, f3_arg1, f3_arg2 )
	if MatchRules.IsUsingMatchRulesData() then
		if f3_arg1 == "none" or f3_arg1 == "specialty_null" or f3_arg1 == "iw5_combatknife" then
			return false
		elseif Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
			return false
		end
		local f3_local0 = f3_arg1
		local f3_local1 = f3_arg0
		if f3_arg0 == "Primary" or f3_arg0 == "Secondary" then
			f3_local0 = Cac.GetWeaponNameFromLootName( f3_arg1 )
			f3_local1 = Cac.GetWeaponTypeFromWeapon( f3_arg0, f3_local0 )
			local f3_local2 = Cac.GetWeaponRequiredAttachment( f3_arg1 )
			if f3_local2 ~= nil and f3_local2 ~= "" and Cac.GetAttachRestricted( f3_local2 ) then
				return true
			end
		elseif f3_arg0 == "Tactical" and string.find( f3_local0, "iw5_dlcgun12loot7" ) then
			if Cac.GetItemClassRestricted( f3_arg0, f3_local1 ) then
				return true
			else
				return Cac.GetWeaponRestricted( "iw5_dlcgun12loot7", f3_arg1 )
			end
		end
		if Cac.GetItemRestricted( f3_arg0, f3_local0, f3_arg1 ) then
			return true
		elseif f3_arg0 == "Primary_Attachment" or f3_arg0 == "Secondary_Attachment" then
			f3_local1 = Cac.GetAttachmentGroup( f3_arg1 )
		elseif f3_arg0 == "StreakModules" then
			f3_local1 = Cac.GetEquippedWeapon( "Streak", f3_arg2, LUI.CacLayout.ClassLoc )
		end
		if Cac.GetItemClassRestricted( f3_arg0, f3_local1 ) then
			return true
		end
	end
	return false
end

LUI.CacDataProvider.Default = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	return {
		unlockRef = Cac.GetUnlockItemRef( LUI.CacLayout.ClassLoc, f4_arg0, f4_arg2 ),
		weaponCategory = f4_arg1,
		storageCategory = f4_arg0,
		id = f4_arg2,
		index = f4_arg3,
		buttonLocked = Cac.IsWeaponRequired( f4_arg0, f4_arg2, LUI.CacLayout.ClassLoc ),
		hasNew = LUI.InventoryUtils.GetCategoryNewStickerState( f4_arg1 ),
		restricted = LUI.CacDataProvider.GetRestricted( f4_arg1, f4_arg2 )
	}
end

LUI.CacDataProvider.WildcardShortcutData = function ( f5_arg0, f5_arg1, f5_arg2 )
	f5_arg0.wildcardNeeded = f5_arg1
	local f5_local0
	if f5_arg2 == nil or f5_arg2.wildcard1 ~= f5_arg0.wildcardNeeded and f5_arg2.wildcard2 ~= f5_arg0.wildcardNeeded and f5_arg2.wildcard3 ~= f5_arg0.wildcardNeeded then
		f5_local0 = false
	else
		f5_local0 = true
	end
	f5_arg0.wildcardEquipped = f5_local0
	f5_arg0.wildcardLocked = not Cac.IsItemUnlocked( Cac.GetSelectedControllerIndex(), f5_arg0.wildcardNeeded )
	if f5_arg0.wildcardLocked then
		f5_arg0.elementDisabled = true
	end
end

LUI.CacDataProvider.Weapon = function ( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = f6_arg2 or {}
	local f6_local1 = Cac.GetWeaponNameFromLootName( f6_arg1 )
	if f6_arg1 == Cac.NullWeaponNames[f6_arg0] then
		f6_local0.label = ""
		f6_local0.weaponType = ""
	else
		f6_local0.label = Cac.GetWeaponName( f6_arg0, f6_arg1 )
		f6_local0.weaponType = Cac.GetWeaponTypeDisplayName( f6_arg0, Cac.GetWeaponTypeFromWeapon( f6_arg0, f6_local1 ), f6_local1 )
	end
	f6_local0.stats = {}
	if f6_local1 ~= f6_arg1 then
		local f6_local2, f6_local3 = nil
		for f6_local7, f6_local8 in pairs( LUI.CacDataProvider.WeaponStats ) do
			f6_local2 = f6_local8.dataProvider( f6_local1 )
			f6_local3 = f6_local8.dataProvider( f6_arg1 )
			if f6_local2 ~= f6_local3 then
				f6_local0.stats[#f6_local0.stats + 1] = {
					name = f6_local8.name,
					upgrade = f6_local2 < f6_local3
				}
			end
		end
	end
	return f6_local0
end

LUI.CacDataProvider.Primary = function ( f7_arg0 )
	local f7_local0 = "Primary"
	local f7_local1 = LUI.CacDataProvider.Default( f7_local0, f7_local0, f7_arg0.primary, 0 )
	LUI.CacDataProvider.Weapon( f7_local0, f7_arg0.primary, f7_local1 )
	if Engine.InFrontend() then
		if f7_arg0.primaryCamo and f7_arg0.primaryCamo ~= Cac.NullWeaponName_Primary_Camo then
			f7_local1.camoImage = Cac.GetWeaponImage( "Primary_Camo", f7_arg0.primaryCamo )
		end
		if f7_arg0.primaryReticle and f7_arg0.primaryReticle ~= Cac.NullWeaponName_Primary_Reticle then
			f7_local1.reticleImage = Cac.GetWeaponImage( "Primary_Reticle", f7_arg0.primaryReticle )
		end
	end
	return f7_local1
end

LUI.CacDataProvider.PrimaryAttachment = function ( f8_arg0, f8_arg1, f8_arg2 )
	local f8_local0 = "Primary_Attachment"
	local f8_local1 = LUI.CacDataProvider.Default( f8_local0, f8_local0, f8_arg0["primaryAttachment" .. f8_arg1 + 1], f8_arg1 )
	if not Cac.WeaponHasAttachmentsAvailable( f8_arg0.primary ) then
		f8_local1.elementDisabled = true
	end
	if f8_arg1 == 2 and not f8_arg2 then
		LUI.CacDataProvider.WildcardShortcutData( f8_local1, "specialty_wildcard_primaryattachment", f8_arg0 )
	end
	if f8_local1.hasNew then
		local f8_local2 = false
		if f8_arg0.primary then
			for f8_local6, f8_local7 in pairs( Cac.GetAllDefinedAndValidWeapons( "Primary_Attachment", nil, LUI.CacLayout.ClassLoc, nil, Cac.NotPreorderWeapon, Cac.GetSelectedControllerIndex() ) ) do
				if LUI.InventoryUtils.GetItemNewStickerState( Cac.GetWeaponNameFromLootName( f8_arg0.primary ) .. " " .. f8_local7[1] ) then
					f8_local2 = true
					break
				end
			end
		end
		f8_local1.hasNew = f8_local2
	end
	if Cac.NullWeaponNames[f8_local1.weaponCategory] == f8_local1.id then
		f8_local1.label = ""
		if f8_local1.elementDisabled and f8_arg1 == 0 then
			f8_local1.label = Engine.Localize( "@LUA_MENU_NO_ATTACHMENTS_AVAILABLE" )
		end
	else
		f8_local1.label = Cac.GetWeaponName( f8_local1.weaponCategory, f8_local1.id )
	end
	return f8_local1
end

LUI.CacDataProvider.Secondary = function ( f9_arg0 )
	local f9_local0 = Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_dualprimaries", LUI.CacLayout.ClassLoc )
	local f9_local1 = "Secondary"
	local f9_local2
	if f9_local0 then
		f9_local2 = "Primary"
		if not f9_local2 then
		
		else
			local f9_local3 = LUI.CacDataProvider.Default( f9_local1, f9_local2, f9_arg0.secondary, 0 )
			LUI.CacDataProvider.Weapon( f9_local2, f9_arg0.secondary, f9_local3 )
			if Engine.InFrontend() then
				if f9_arg0.secondaryCamo and f9_arg0.secondaryCamo ~= Cac.NullWeaponName_Secondary_Camo then
					f9_local3.camoImage = Cac.GetWeaponImage( "Secondary_Camo", f9_arg0.secondaryCamo )
				end
				if f9_arg0.secondaryReticle and f9_arg0.secondaryReticle ~= Cac.NullWeaponName_Secondary_Reticle then
					f9_local3.reticleImage = Cac.GetWeaponImage( "Secondary_Reticle", f9_arg0.secondaryReticle )
				end
			end
			return f9_local3
		end
	end
	f9_local2 = "Secondary"
end

LUI.CacDataProvider.SecondaryAttachment = function ( f10_arg0, f10_arg1, f10_arg2 )
	local f10_local0 = Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_dualprimaries", LUI.CacLayout.ClassLoc )
	local f10_local1 = "Secondary_Attachment"
	local f10_local2
	if f10_local0 then
		f10_local2 = "Primary_Attachment"
		if not f10_local2 then
		
		else
			local f10_local3 = LUI.CacDataProvider.Default( f10_local1, f10_local2, f10_arg0["secondaryAttachment" .. f10_arg1 + 1], f10_arg1 )
			if not Cac.WeaponHasAttachmentsAvailable( f10_arg0.secondary ) then
				f10_local3.elementDisabled = true
			end
			if f10_arg1 == 1 and not f10_arg2 then
				LUI.CacDataProvider.WildcardShortcutData( f10_local3, "specialty_wildcard_secondaryattachment", f10_arg0 )
			end
			if f10_local3.hasNew then
				local f10_local4 = false
				if f10_arg0.secondary then
					for f10_local8, f10_local9 in pairs( Cac.GetAllDefinedAndValidWeapons( "Secondary_Attachment", nil, LUI.CacLayout.ClassLoc, nil, Cac.NotPreorderWeapon, Cac.GetSelectedControllerIndex() ) ) do
						if LUI.InventoryUtils.GetItemNewStickerState( Cac.GetWeaponNameFromLootName( f10_arg0.secondary ) .. " " .. f10_local9[1] ) then
							f10_local4 = true
							break
						end
					end
				end
				f10_local3.hasNew = f10_local4
			end
			if Cac.NullWeaponNames[f10_local3.weaponCategory] == f10_local3.id then
				f10_local3.label = ""
				if f10_local3.elementDisabled and f10_arg1 == 0 then
					f10_local3.label = Engine.Localize( "@LUA_MENU_NO_ATTACHMENTS_AVAILABLE" )
				end
			else
				f10_local3.label = Cac.GetWeaponName( f10_local3.weaponCategory, f10_local3.id )
			end
			return f10_local3
		end
	end
	f10_local2 = "Secondary_Attachment"
end

LUI.CacDataProvider.Wildcard = function ( f11_arg0, f11_arg1, f11_arg2 )
	local f11_local0 = "Wildcard"
	local f11_local1 = f11_arg0["wildcard" .. f11_arg1 + 1]
	local f11_local2 = nil
	if f11_local1 ~= "specialty_null" then
		local f11_local3 = Cac.GetWeaponImageName( f11_local0, f11_local1 )
		local f11_local4
		if f11_arg2 then
			f11_local4 = "_wide"
			if not f11_local4 then
			
			else
				f11_local2 = RegisterMaterial( f11_local3 .. f11_local4 )
			end
		end
		f11_local4 = "_preview"
	else
		f11_local2 = Cac.GetWeaponImage( f11_local0, f11_local1 )
	end
	local f11_local3 = LUI.CacDataProvider.Default( f11_local0, f11_local0, f11_local1, f11_arg1 )
	f11_local3.material = f11_local2
	f11_local3.label = Engine.Localize( "@MENU_WILDCARD_SLOT_LABEL", f11_arg1 + 1 )
	if Cac.NullWeaponNames[f11_local3.weaponCategory] == f11_local3.id then
		f11_local3.subtitle = ""
	else
		f11_local3.subtitle = Cac.GetWeaponName( f11_local3.weaponCategory, f11_local3.id )
	end
	return f11_local3
end

LUI.CacDataProvider.Tactical = function ( f12_arg0 )
	local f12_local0 = Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_duallethals", LUI.CacLayout.ClassLoc )
	local f12_local1 = "Tactical"
	local f12_local2
	if f12_local0 then
		f12_local2 = "Lethal"
		if not f12_local2 then
		
		else
			if not Engine.InFrontend() and Engine.GetDvarBool( "scr_game_grappling_hook" ) then
				f12_arg0.tactical = "iw5_dlcgun12loot7_mp"
			end
			local f12_local3 = LUI.CacDataProvider.Default( f12_local1, f12_local2, f12_arg0.tactical, 0 )
			if Cac.NullWeaponNames[f12_local3.weaponCategory] == f12_local3.id then
				f12_local3.label = ""
			else
				f12_local3.label = Cac.GetWeaponName( f12_local3.weaponCategory, f12_local3.id )
			end
			return f12_local3
		end
	end
	f12_local2 = "Tactical"
end

LUI.CacDataProvider.Lethal = function ( f13_arg0, f13_arg1 )
	local f13_local0 = Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_dualtacticals", LUI.CacLayout.ClassLoc )
	local f13_local1 = "Lethal"
	local f13_local2
	if f13_local0 then
		f13_local2 = "Tactical"
		if not f13_local2 then
		
		else
			local f13_local3 = nil
			if f13_arg1 > 0 then
				f13_local3 = f13_arg0["lethal" .. f13_arg1 + 1]
			else
				f13_local3 = f13_arg0.lethal
			end
			local f13_local4 = LUI.CacDataProvider.Default( f13_local1, f13_local2, f13_local3, f13_arg1 )
			if f13_local0 then
				if f13_arg1 == 0 then
					f13_local4.elementExpanded = true
				else
					f13_local4.elementHidden = true
				end
			end
			if f13_arg1 > 0 and (f13_local0 or f13_arg0.lethal == Cac.NullWeaponNames[f13_local4.weaponCategory]) then
				f13_local4.elementDisabled = true
			end
			if Cac.NullWeaponNames[f13_local4.weaponCategory] == f13_local4.id then
				f13_local4.label = ""
			elseif f13_arg1 > 0 then
				f13_local4.label = "x2"
			else
				f13_local4.label = Cac.GetWeaponName( f13_local4.weaponCategory, f13_local4.id )
			end
			return f13_local4
		end
	end
	f13_local2 = "Lethal"
end

LUI.CacDataProvider.Perk = function ( f14_arg0, f14_arg1, f14_arg2, f14_arg3 )
	local f14_local0 = (f14_arg1 - 1) * 2 + f14_arg2 + 1
	local f14_local1 = "Perk_Slot" .. f14_arg1
	local f14_local2 = LUI.CacDataProvider.Default( f14_local1, f14_local1, f14_arg0["perk" .. f14_local0], f14_arg2 )
	if f14_arg2 > 0 and not f14_arg3 then
		LUI.CacDataProvider.WildcardShortcutData( f14_local2, "specialty_wildcard_perkslot" .. f14_arg1, f14_arg0 )
	end
	if Cac.NullWeaponNames[f14_local2.weaponCategory] == f14_local2.id then
		f14_local2.label = ""
	else
		f14_local2.label = Cac.GetWeaponName( f14_local2.weaponCategory, f14_local2.id )
	end
	return f14_local2
end

LUI.CacDataProvider.Streak = function ( f15_arg0, f15_arg1, f15_arg2 )
	local f15_local0 = "Streak"
	local f15_local1 = LUI.CacDataProvider.Default( f15_local0, f15_local0, f15_arg0["killstreak" .. f15_arg1 + 1], f15_arg1 )
	f15_local1.label = Engine.Localize( "@MENU_SCORESTREAK_SLOT_LABEL", f15_arg1 + 1 )
	f15_local1.modules = {}
	f15_local1.modules[1] = f15_arg0["killstreakModule" .. f15_arg1 + 1 .. "a"]
	f15_local1.modules[2] = f15_arg0["killstreakModule" .. f15_arg1 + 1 .. "b"]
	f15_local1.modules[3] = f15_arg0["killstreakModule" .. f15_arg1 + 1 .. "c"]
	if Cac.NullWeaponNames[f15_local1.weaponCategory] == f15_local1.id then
		f15_local1.streakName = ""
		f15_local1.streakCost = ""
	else
		f15_local1.streakName = Cac.GetWeaponName( f15_local1.weaponCategory, f15_local1.id )
		f15_local1.streakCost = Cac.GetStreakCost( f15_local1.id ) + Cac.GetStreakModuleCost( f15_local1.modules[1] ) + Cac.GetStreakModuleCost( f15_local1.modules[2] ) + Cac.GetStreakModuleCost( f15_local1.modules[3] )
	end
	if f15_arg1 == 3 and not f15_arg2 then
		LUI.CacDataProvider.WildcardShortcutData( f15_local1, "specialty_wildcard_extrastreak", f15_arg0 )
	end
	f15_local1.moduleRestricted = {}
	f15_local1.haveRestrictedModules = false
	for f15_local2 = 1, 3, 1 do
		local f15_local5 = LUI.CacDataProvider.GetRestricted( "StreakModules", f15_local1.modules[f15_local2], f15_arg1 )
		f15_local1.moduleRestricted[f15_local2] = f15_local5
		f15_local1.haveRestrictedModules = f15_local1.haveRestrictedModules or f15_local5
	end
	return f15_local1
end

