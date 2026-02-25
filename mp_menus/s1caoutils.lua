Cao = {
	Types = {
		Gender = "gender",
		Shirt = "shirt",
		Pants = "pants",
		Gear = "gear",
		Head = "head",
		Hat = "hat",
		Eyewear = "eyewear",
		Kneepads = "kneepads",
		Gloves = "gloves",
		Shoes = "shoes",
		Exo = "exo"
	},
	CategoryIndices = {
		Gender = 0,
		Shirt = 1,
		Pants = 2,
		Gear = 3,
		Head = 4,
		Hat = 5,
		Eyewear = 6,
		Kneepads = 7,
		Gloves = 8,
		Shoes = 9,
		Exo = 10
	},
	CustomizationType = {
		Gender = 0,
		Shirt = 1,
		Head = 2,
		Pants = 3,
		Gloves = 4,
		Shoes = 5,
		Kneepads = 6,
		Gear = 7,
		Hat = 8,
		Eyewear = 9,
		Exo = 10
	},
	CustomizationIdx = {
		"gender",
		"shirt",
		"head",
		"pants",
		"gloves",
		"shoes",
		"kneepads",
		"gear",
		"hat",
		"eyewear",
		"exo"
	},
	Gender = {
		Male = 1,
		Female = 2
	},
	Category2Type = {},
	CategoryIndexMap = {},
	Category2GearSetTableCol = {},
	TypeHexIDs = {},
	GlobalFields = {},
	Category2Type = Cao.CustomizationType.Gender,
	Category2Type = Cao.CustomizationType.Shirt,
	Category2Type = Cao.CustomizationType.Head,
	Category2Type = Cao.CustomizationType.Pants,
	Category2Type = Cao.CustomizationType.Gloves,
	Category2Type = Cao.CustomizationType.Shoes,
	Category2Type = Cao.CustomizationType.Kneepads,
	Category2Type = Cao.CustomizationType.Gear,
	Category2Type = Cao.CustomizationType.Hat,
	Category2Type = Cao.CustomizationType.Eyewear,
	Category2Type = Cao.CustomizationType.Exo,
	CategoryIndexMap = Cao.CategoryIndices.Gender,
	CategoryIndexMap = Cao.CategoryIndices.Shirt,
	CategoryIndexMap = Cao.CategoryIndices.Head,
	CategoryIndexMap = Cao.CategoryIndices.Pants,
	CategoryIndexMap = Cao.CategoryIndices.Gloves,
	CategoryIndexMap = Cao.CategoryIndices.Shoes,
	CategoryIndexMap = Cao.CategoryIndices.Kneepads,
	CategoryIndexMap = Cao.CategoryIndices.Gear,
	CategoryIndexMap = Cao.CategoryIndices.Hat,
	CategoryIndexMap = Cao.CategoryIndices.Eyewear,
	CategoryIndexMap = Cao.CategoryIndices.Exo,
	TypeHexIDs = "0x62",
	TypeHexIDs = "0x63",
	TypeHexIDs = "0x64",
	TypeHexIDs = "0x69",
	TypeHexIDs = "0x6a",
	TypeHexIDs = "0x68",
	TypeHexIDs = "0x67",
	TypeHexIDs = "0x66",
	TypeHexIDs = "0x6c",
	TypeHexIDs = "0x6b",
	GlobalFields = true,
	GlobalFields = true
}
CaoMenu = {
	MenuIndex = {
		Head = 1,
		Eyewear = 2,
		Hat = 3,
		Shirt = 4,
		Gear = 5,
		Gloves = 6,
		Pants = 7,
		Kneepads = 8,
		Shoes = 9,
		Exo = 10
	},
	OutfitStartIndex = 2,
	Data = {},
	Data = {
		GearType = Cao.Types.Head,
		Label = "@MPUI_HEAD"
	},
	Data = {
		GearType = Cao.Types.Eyewear,
		Label = "@MPUI_EYEWEAR"
	},
	Data = {
		GearType = Cao.Types.Hat,
		Label = "@MPUI_HELMETS"
	},
	Data = {
		GearType = Cao.Types.Shirt,
		Label = "@MPUI_SHIRT_TOP"
	},
	Data = {
		GearType = Cao.Types.Gear,
		Label = "@MPUI_LOADOUTS"
	},
	Data = {
		GearType = Cao.Types.Gloves,
		Label = "@MPUI_GLOVES"
	},
	Data = {
		GearType = Cao.Types.Pants,
		Label = "@MPUI_PANTS"
	},
	Data = {
		GearType = Cao.Types.Kneepads,
		Label = "@MPUI_KNEEPADS"
	},
	Data = {
		GearType = Cao.Types.Shoes,
		Label = "@MPUI_BOOTS"
	},
	Data = {
		GearType = Cao.Types.Exo,
		Label = "@MPUI_EXO_SUIT"
	}
}
CaoItems = {}
GearTable = {
	File = "mp/CostumeIdTable.csv",
	Cols = {
		Category = 0,
		Index = 1,
		ModelStartIndex = 2,
		Collection = 3,
		Id = 4,
		Name = 5,
		Icon = 6,
		GUID = 7,
		NumOverrides = 8,
		Group0 = 9,
		Group1 = 10,
		Group2 = 11,
		Group3 = 12,
		Group4 = 13,
		Group5 = 14,
		Group6 = 15,
		Group7 = 16,
		Group8 = 17
	}
}
OverrideTable = {
	File = "mp/CostumeOverrideTable.csv",
	Cols = {
		Model = 0,
		Id = 1,
		GUID = 2,
		OverrideMat = 3,
		OverrideViewMat = 4,
		Icon = 5,
		Name = 6
	}
}
if Engine.IsCurrentGen() then
	GearTable.File = "mp/CostumeIdTable_cg.csv"
	OverrideTable.File = "mp/CostumeOverrideTable_cg.csv"
else
	GearTable.File = "mp/CostumeIdTable.csv"
	OverrideTable.File = "mp/CostumeOverrideTable.csv"
end
CollectionTable = {
	File = "mp/costumeCollectionTable.csv",
	Cols = {
		Id = 0,
		Key = 1,
		Name = 2,
		RankReq = 3
	},
	MaxCollections = 10
}
CharacterGearSetTable = {
	File = "mp/characterGearSetTable.csv",
	Cols = {
		Ref = 0,
		Name = 1,
		Description = 2,
		BonusType = 3,
		Bonus = 4,
		AmtInSet = 5,
		Eyewear = 6,
		Hat = 7,
		Shirt = 8,
		Gear = 9,
		Gloves = 10,
		Pants = 11,
		Kneepads = 12,
		Shoes = 13,
		Exo = 14,
		KillswitchDvar = 15,
		KillswitchValue = 16
	},
	GearItems = 9
}
Cao.Category2GearSetTableCol[Cao.Types.Eyewear] = CharacterGearSetTable.Cols.Eyewear
Cao.Category2GearSetTableCol[Cao.Types.Hat] = CharacterGearSetTable.Cols.Hat
Cao.Category2GearSetTableCol[Cao.Types.Shirt] = CharacterGearSetTable.Cols.Shirt
Cao.Category2GearSetTableCol[Cao.Types.Gear] = CharacterGearSetTable.Cols.Gear
Cao.Category2GearSetTableCol[Cao.Types.Gloves] = CharacterGearSetTable.Cols.Gloves
Cao.Category2GearSetTableCol[Cao.Types.Pants] = CharacterGearSetTable.Cols.Pants
Cao.Category2GearSetTableCol[Cao.Types.Kneepads] = CharacterGearSetTable.Cols.Kneepads
Cao.Category2GearSetTableCol[Cao.Types.Shoes] = CharacterGearSetTable.Cols.Shoes
Cao.Category2GearSetTableCol[Cao.Types.Exo] = CharacterGearSetTable.Cols.Exo
Cao.CostumeFieldIsGlobal = function ( f1_arg0 )
	return Cao.GlobalFields[f1_arg0] == true
end

Cao.GetGlobalCostumeField = function ( f2_arg0 )
	return Engine.GetPlayerDataEx( Cac.GetSelectedControllerIndex(), CoD.StatsGroup.Common, "globalCostume", f2_arg0 )
end

Cao.GetPerCostumeField = function ( f3_arg0, f3_arg1 )
	return Engine.GetPlayerDataEx( Cac.GetSelectedControllerIndex(), CoD.StatsGroup.Common, "costumes", f3_arg1, f3_arg0 )
end

Cao.GetActiveOutfitIndex = function ()
	return Engine.GetPlayerDataEx( Cac.GetSelectedControllerIndex(), CoD.StatsGroup.Common, "activeCostume" )
end

Cao.SetActiveOutfitIndex = function ( f5_arg0 )
	if f5_arg0 == Cao.GetActiveOutfitIndex() then
		return 
	else
		local f5_local0 = Cac.GetSelectedControllerIndex()
		Engine.SetPlayerCostumeFieldUpdate( f5_local0 )
		return Engine.SetPlayerDataEx( f5_local0, CoD.StatsGroup.Common, "activeCostume", f5_arg0 )
	end
end

Cao.GetActiveCostume = function ()
	return Cao.GetCostumeByIndex( Cao.GetActiveOutfitIndex() )
end

Cao.GetCostumeByIndex = function ( f7_arg0 )
	return {
		[Cao.Types.Gender] = Cao.GetGlobalCostumeField( Cao.Types.Gender ),
		[Cao.Types.Head] = Cao.GetGlobalCostumeField( Cao.Types.Head ),
		[Cao.Types.Shirt] = Cao.GetPerCostumeField( Cao.Types.Shirt, f7_arg0 ),
		[Cao.Types.Pants] = Cao.GetPerCostumeField( Cao.Types.Pants, f7_arg0 ),
		[Cao.Types.Eyewear] = Cao.GetPerCostumeField( Cao.Types.Eyewear, f7_arg0 ),
		[Cao.Types.Hat] = Cao.GetPerCostumeField( Cao.Types.Hat, f7_arg0 ),
		[Cao.Types.Gear] = Cao.GetPerCostumeField( Cao.Types.Gear, f7_arg0 ),
		[Cao.Types.Kneepads] = Cao.GetPerCostumeField( Cao.Types.Kneepads, f7_arg0 ),
		[Cao.Types.Gloves] = Cao.GetPerCostumeField( Cao.Types.Gloves, f7_arg0 ),
		[Cao.Types.Shoes] = Cao.GetPerCostumeField( Cao.Types.Shoes, f7_arg0 ),
		[Cao.Types.Exo] = Cao.GetPerCostumeField( Cao.Types.Exo, f7_arg0 )
	}
end

Cao.SendCostumesToVLobby = function ()
	local f8_local0 = Cac.GetSelectedControllerIndex()
	local f8_local1 = 4
	local f8_local2 = ""
	for f8_local3 = 0, Engine.GetMaxControllerCount() - 1, 1 do
		if Engine.HasActiveLocalClient( f8_local3 ) then
			Cac.SetSelectedControllerIndex( f8_local3 )
			local f8_local6 = "" .. f8_local3 .. "|" .. Cao.GetActiveOutfitIndex()
			for f8_local7 = 0, f8_local1 - 1, 1 do
				local f8_local10 = Cao.GetCostumeByIndex( f8_local7 )
				f8_local6 = f8_local6 .. "|" .. f8_local7
				for f8_local11 = 1, #Cao.CustomizationIdx, 1 do
					f8_local6 = f8_local6 .. "," .. f8_local10[Cao.CustomizationIdx[f8_local11]]
				end
			end
			if f8_local2 == "" then
				f8_local2 = f8_local6
			else
				f8_local2 = f8_local2 .. "#" .. f8_local6
			end
		end
	end
	DebugPrint( "NotifyServer costumes " .. f8_local2 )
	Cac.NotifyVirtualLobby( "costumes", f8_local2 )
	Cac.SetSelectedControllerIndex( f8_local0 )
end

Cao.SetGlobalCostumeField = function ( f9_arg0, f9_arg1 )
	local f9_local0 = Cac.GetSelectedControllerIndex()
	DebugPrint( "SetGlobalCostumeField() controller: " .. f9_local0 .. " field: " .. f9_arg0 .. " value: " .. f9_arg1 )
	Engine.SetPlayerCostumeFieldUpdate( f9_local0 )
	return Engine.SetPlayerDataEx( f9_local0, CoD.StatsGroup.Common, "globalCostume", f9_arg0, f9_arg1 )
end

Cao.SetPerCostumeField = function ( f10_arg0, f10_arg1, f10_arg2 )
	local f10_local0 = Cac.GetSelectedControllerIndex()
	DebugPrint( "SetPerCostumeField() controller: " .. f10_local0 .. " field: " .. f10_arg0 .. " value: " .. f10_arg1 .. " costume: " .. f10_arg2 )
	if f10_arg2 == Cao.GetActiveOutfitIndex() then
		Engine.SetPlayerCostumeFieldUpdate( f10_local0 )
	end
	return Engine.SetPlayerDataEx( f10_local0, CoD.StatsGroup.Common, "costumes", f10_arg2, f10_arg0, f10_arg1 )
end

Cao.SetCostume = function ( f11_arg0, f11_arg1 )
	local f11_local0 = true
	if f11_local0 then
		f11_local0 = Cao.SetGlobalCostumeField( Cao.Types.Gender, f11_arg0.gender )
	end
	if f11_local0 then
		f11_local0 = Cao.SetGlobalCostumeField( Cao.Types.Head, f11_arg0.head )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Shirt, f11_arg0.shirt, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Pants, f11_arg0.pants, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Eyewear, f11_arg0.eyewear, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Hat, f11_arg0.hat, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Gear, f11_arg0.gear, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Kneepads, f11_arg0.kneepads, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Gloves, f11_arg0.gloves, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Shoes, f11_arg0.shoes, f11_arg1 )
	end
	if f11_local0 then
		f11_local0 = Cao.SetPerCostumeField( Cao.Types.Exo, f11_arg0.exo, f11_arg1 )
	end
	return f11_local0
end

Cao.GetHeadGender = function ( f12_arg0 )
	for f12_local0 = GearTable.Cols.Group0, GearTable.Cols.Group8, 1 do
		if Engine.LookupCostumeTableColumnForGUID( f12_arg0, f12_local0 ) == "female" then
			return Cao.Gender.Female
		end
	end
	return Cao.Gender.Male
end

Cao.GetGearGuid = function ( f13_arg0, f13_arg1 )
	local f13_local0 = CaoItems[f13_arg0]
	if f13_local0 then
		for f13_local1 = 1, #f13_local0, 1 do
			if f13_local0[f13_local1].id == f13_arg1 then
				return f13_local0[f13_local1].guid
			end
		end
	end
	return nil
end

Cao.GetCollectionName = function ( f14_arg0 )
	return Engine.TableLookup( CollectionTable.File, CollectionTable.Cols.Id, f14_arg0, CollectionTable.Cols.Name )
end

Cao.IsValidVariant = function ( f15_arg0 )
	local f15_local0 = Engine.LookupStatsTableColumnForGUID( f15_arg0, StatsTable.Cols.Name )
	if f15_local0 and f15_local0 ~= "" then
		return true
	else
		return false
	end
end

Cao.GetGearSet = function ( f16_arg0, f16_arg1 )
	local f16_local0 = ""
	local f16_local1 = Cao.Category2GearSetTableCol[f16_arg1]
	if f16_local1 then
		f16_local0 = Engine.TableLookup( CharacterGearSetTable.File, f16_local1, f16_arg0, CharacterGearSetTable.Cols.Ref )
	end
	return f16_local0
end

Cao.GetGearSetName = function ( f17_arg0 )
	return Engine.TableLookup( CharacterGearSetTable.File, CharacterGearSetTable.Cols.Ref, f17_arg0, CharacterGearSetTable.Cols.Name )
end

Cao.GetGearSetDescription = function ( f18_arg0 )
	return Engine.TableLookup( CharacterGearSetTable.File, CharacterGearSetTable.Cols.Ref, f18_arg0, CharacterGearSetTable.Cols.Description )
end

Cao.GetGearSetKillSwitchDvar = function ( f19_arg0 )
	return "bg_customization_gearSetKillswitch_" .. Engine.TableLookup( CharacterGearSetTable.File, CharacterGearSetTable.Cols.Ref, f19_arg0, CharacterGearSetTable.Cols.KillswitchDvar )
end

Cao.GetGearSetKillSwitchValue = function ( f20_arg0 )
	local f20_local0 = Engine.TableLookup( CharacterGearSetTable.File, CharacterGearSetTable.Cols.Ref, f20_arg0, CharacterGearSetTable.Cols.KillswitchValue )
	if f20_local0 == nil or f20_local0 == "" then
		f20_local0 = 0
	else
		f20_local0 = tonumber( f20_local0 )
	end
	return f20_local0
end

Cao.GetGearSetItems = function ( f21_arg0 )
	local f21_local0 = {}
	local f21_local1 = nil
	for f21_local2 = CharacterGearSetTable.Cols.Eyewear, CharacterGearSetTable.Cols.Exo, 1 do
		f21_local1 = Engine.TableLookup( CharacterGearSetTable.File, CharacterGearSetTable.Cols.Ref, f21_arg0, f21_local2 )
		if f21_local1 ~= "" then
			f21_local0[#f21_local0 + 1] = f21_local1
		end
	end
	return f21_local0
end

Cao.GetDisplayOrder = function ( f22_arg0 )
	return tonumber( Engine.LookupStatsTableColumnForGUID( f22_arg0, StatsTable.Cols.DisplayOrder ) )
end

Cao.GearNameRaw = function ( f23_arg0 )
	return Engine.LookupStatsTableColumnForGUID( f23_arg0, StatsTable.Cols.Name )
end

Cao.GearName = function ( f24_arg0 )
	return Engine.Localize( "@" .. Cao.GearNameRaw( f24_arg0 ) )
end

Cao.GetGearReference = function ( f25_arg0 )
	return Engine.LookupStatsTableColumnForGUID( f25_arg0, StatsTable.Cols.WeaponRef )
end

Cao.GetGearImageRaw = function ( f26_arg0 )
	return Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.Image )
end

Cao.GetGearImage = function ( f27_arg0 )
	return RegisterMaterial( Cao.GetGearImageRaw( f27_arg0 ) )
end

Cao.GetGearCategory = function ( f28_arg0 )
	local f28_local0 = Lobby.GetCostumeGuidVariant( f28_arg0 )
	return Engine.LookupCostumeTableColumnForGUID( Lobby.GetCostumeGuid( f28_arg0, 0 ), GearTable.Cols.Category )
end

Cao.GetBaseGUID = function ( f29_arg0 )
	return Lobby.GetCostumeGuid( f29_arg0, 0 )
end

Cao.FixGearGuid = function ( f30_arg0, f30_arg1 )
	if f30_arg1 == 0 then
		return f30_arg0
	else
		return Lobby.GetCostumeGuid( f30_arg0, f30_arg1 )
	end
end

Cao.GearId = function ( f31_arg0, f31_arg1 )
	local f31_local0 = Lobby.GetCostumeGuidVariant( f31_arg0 )
	local f31_local1 = tonumber( Engine.LookupCostumeTableColumnForGUID( f31_arg1, GearTable.Cols.Id ) )
	if f31_local0 ~= 0 then
		return Lobby.GetCostumeId( f31_local1, f31_local0 )
	else
		return f31_local1
	end
end

Cao.CategoryToIndex = function ( f32_arg0 )
	local f32_local0 = Cao.CategoryIndexMap[f32_arg0]
	if f32_local0 ~= nil then
		return f32_local0
	else
		return 0
	end
end

Cao.GetCategoryNameSingle = function ( f33_arg0 )
	return Engine.Localize( "@LUA_MENU_GEARTYPE_SINGLE_" .. f33_arg0 )
end

Cao.VLobbyPreviewCostume = function ( f34_arg0, f34_arg1, f34_arg2, f34_arg3 )
	local f34_local0 = f34_arg0 or Engine.GetFirstActiveController()
	if f34_arg2 == nil then
		f34_arg2 = "none"
		f34_arg3 = 0
	end
	Cac.NotifyVirtualLobby( "costume_preview", f34_local0 .. ":" .. f34_arg1 .. "," .. f34_arg2 .. "," .. f34_arg3 )
end

Cao.VLobbySaveCostume = function ( f35_arg0, f35_arg1, f35_arg2, f35_arg3 )
	Cac.NotifyVirtualLobby( "costume_apply", (f35_arg0 or Engine.GetFirstActiveController()) .. ":" .. f35_arg1 .. "," .. f35_arg2 .. "," .. f35_arg3 )
end

Cao.VLobbySaveCostumeSet = function ( f36_arg0, f36_arg1, f36_arg2 )
	local f36_local0 = (f36_arg0 or Engine.GetFirstActiveController()) .. ":" .. f36_arg1 .. ":"
	local f36_local1 = ""
	local f36_local2 = nil
	for f36_local3 = 1, #f36_arg2, 1 do
		f36_local2 = f36_arg2[f36_local3]
		if f36_local3 > 1 then
			f36_local1 = f36_local1 .. "|"
		end
		f36_local1 = f36_local1 .. f36_local2.gearType .. "," .. f36_local2.gearID
	end
	Cac.NotifyVirtualLobby( "costume_set_apply", f36_local0 .. f36_local1 )
end

Cao.GetCallingCard = function ( f37_arg0 )
	return Engine.GetPlayerDataEx( f37_arg0, CoD.StatsGroup.Common, "callingCardIndex" )
end

Cao.SetCallingCard = function ( f38_arg0, f38_arg1 )
	Engine.SetPlayerDataEx( f38_arg0, CoD.StatsGroup.Common, "callingCardIndex", f38_arg1 )
end

function ParseCaoItems()
	CaoItems = {}
	local f39_local0 = 0
	while true do
		local f39_local1 = Engine.TableLookupByRow( GearTable.File, f39_local0, 0 )
		if f39_local1 == "" then
			
		elseif CaoItems[f39_local1] == nil then
			CaoItems[f39_local1] = {}
		end
		local f39_local2 = Engine.TableLookupByRow( GearTable.File, f39_local0, GearTable.Cols.NumOverrides )
		local f39_local3 = Engine.TableLookupByRow( GearTable.File, f39_local0, GearTable.Cols.GUID )
		local f39_local4 = Engine.TableLookupByRow( GearTable.File, f39_local0, GearTable.Cols.Id )
		local f39_local5 = Engine.TableLookupByRow( GearTable.File, f39_local0, GearTable.Cols.Icon )
		local f39_local6 = Engine.TableLookupByRow( GearTable.File, f39_local0, GearTable.Cols.Name )
		CaoItems[f39_local1][#CaoItems[f39_local1] + 1] = {
			category = f39_local1,
			guid = f39_local3,
			baseGuid = f39_local3,
			id = Cao.GearId( f39_local3, f39_local3 ),
			name = Cao.GearName( f39_local3 ),
			nameDebug = Cao.GearNameRaw( f39_local3 ),
			image = Cao.GetGearImage( f39_local3 ),
			imageDebug = Cao.GetGearImageRaw( f39_local3 ),
			lootRarity = Cac.GetLootRarity( f39_local3 ) + 1,
			lootType = ItemTypes.Costume,
			displayOrder = Cao.GetDisplayOrder( f39_local3 )
		}
		if f39_local2 ~= "" then
			local f39_local7 = tonumber( f39_local2 )
			local f39_local8 = 1
			while f39_local7 > 0 and f39_local8 < 128 do
				local f39_local9 = Cao.FixGearGuid( f39_local3, f39_local8 )
				if (f39_local9 == "0x6B0C001" or f39_local9 == "0x6b0c001") and not Engine.IsXbox360() and not Engine.IsXB3() then
					f39_local7 = f39_local7 - 1
				elseif Cao.IsValidVariant( f39_local9 ) then
					local f39_local10 = {
						category = f39_local1,
						baseGuid = f39_local3,
						guid = f39_local9,
						id = Cao.GearId( f39_local9, f39_local3 ),
						name = Cao.GearName( f39_local9 ),
						nameDebug = Cao.GearNameRaw( f39_local9 ),
						image = Cao.GetGearImage( f39_local9 ),
						imageDebug = Cao.GetGearImageRaw( f39_local9 ),
						lootRarity = Cac.GetLootRarity( f39_local10.guid ) + 1,
						lootType = ItemTypes.Costume,
						displayOrder = Cao.GetDisplayOrder( f39_local9 )
					}
					CaoItems[f39_local1][#CaoItems[f39_local1] + 1] = f39_local10
					f39_local7 = f39_local7 - 1
				end
				f39_local8 = f39_local8 + 1
			end
		end
		f39_local0 = f39_local0 + 1
	end
end

ParseCaoItems()
