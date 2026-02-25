Armory = {
	Type = {
		Redeemable = 1,
		NonRedeemable = 2,
		TimeLimited = 3,
		All = 4
	},
	SortType = {
		Rarity = 1,
		Type = 2,
		Alpha = 3,
		ReverseAlpha = 4
	},
	SortByTypeOrder = {
		weapon_assault = 1,
		weapon_smg = 100,
		weapon_sniper = 200,
		weapon_shotgun = 300,
		weapon_heavy = 400,
		weapon_special = 500,
		weapon_pistol = 600,
		weapon_projectile = 700,
		weapon_sec_special = 800,
		WeaponOther = 900,
		head = 1000,
		eyewear = 1100,
		hat = 1200,
		shirt = 1300,
		gear = 1400,
		gloves = 1500,
		pants = 1600,
		kneepads = 1700,
		shoes = 1800,
		exo = 1900,
		GearOther = 2000,
		Other = 2100
	},
	EnableMenuCache = function ()
		Cac.MenuCache.CacheResults = true
	end,
	DisableMenuCache = function ()
		Cac.MenuCache.CacheResults = false
		Cac.MenuCache.ForceCacheRefresh = false
		Cac.MenuCache.IsCustomClassRestrictedCache = {}
		Cac.MenuCache.InventoryUtils_GetLootData = {}
		collectgarbage( "collect" )
	end,
	SetRefreshCache = function ()
		Cac.MenuCache.ForceCacheRefresh = true
	end,
	ClearRefreshCache = function ()
		Cac.MenuCache.ForceCacheRefresh = false
	end
}
local f0_local0 = {
	[LUI.InventoryCurrency.XP] = function ( f5_arg0, f5_arg1, f5_arg2 )
		return Engine.Inventory_ConvertItemToXP( f5_arg0, f5_arg1, f5_arg2 )
	end,
	[LUI.InventoryCurrency.CoDPoints] = function ( f6_arg0, f6_arg1, f6_arg2 )
		return Engine.Inventory_ConvertItemToCoDPoints( f6_arg0, f6_arg1, f6_arg2 )
	end
}
Armory.RedeemItemForCurrency = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3 )
	local f7_local0 = f0_local0[f7_arg3]
	if f7_local0 ~= nil then
		return f7_local0( f7_arg0, f7_arg1, f7_arg2 )
	else
		
	end
end

Armory.GetRedeemType = function ( f8_arg0 )
	local f8_local0 = Armory.Type.NonRedeemable
	if f8_arg0 and f8_arg0.guid and Engine.Inventory_IsPawnableItem( f8_arg0.guid ) then
		f8_local0 = Armory.Type.Redeemable
	end
	if f8_arg0.expirationType ~= LUI.InventoryUtils.ExpirationType.Consumable and (f8_arg0.expiryDuration or f8_arg0.expireDateTime) then
		f8_local0 = Armory.Type.TimeLimited
	end
	return f8_local0
end

Armory.SetSortByTypeOrder = function ( f9_arg0 )
	local f9_local0 = Armory.SortByTypeOrder.Other
	if f9_arg0.lootType == ItemTypes.Costume then
		f9_local0 = Armory.SortByTypeOrder.GearOther
		local f9_local1 = Armory.SortByTypeOrder[Cao.GetGearCategory( f9_arg0.guid )]
		if f9_local1 ~= nil then
			f9_local0 = f9_local1
		end
	elseif f9_arg0.lootType == ItemTypes.Weapon then
		f9_local0 = Armory.SortByTypeOrder.WeaponOther
		local f9_local2 = Armory.SortByTypeOrder[f9_arg0.weaponType]
		if f9_local2 ~= nil then
			f9_local0 = f9_local2
		end
	end
	f9_arg0.sortByTypeOrder = f9_local0
end

Armory.FilterItem = function ( f10_arg0, f10_arg1 )
	if f10_arg0 == Armory.Type.All then
		return false
	else
		return f10_arg0 ~= Armory.GetRedeemType( f10_arg1 )
	end
end

Armory.CanEquip = function ( f11_arg0, f11_arg1 )
	if f11_arg1 then
		local f11_local0
		if not LUI.InventoryUtils.IsOverflowLoot( f11_arg0, f11_arg1.guid ) then
			local f11_local1 = f11_arg1
			if f11_arg1.lockState == "Locked" then
				f11_local0 = false
			end
			f11_local0 = f11_local1 and true
		end
		f11_local0 = false
	else
		
	end
end

Armory.PrintItemsWithDuplicates = function ( f12_arg0 )
	DebugPrint( "PrintItemsWithDuplicates START" )
	for f12_local0 = 1, #f12_arg0, 1 do
		local f12_local3 = f12_arg0[f12_local0]
		if f12_local3 then
			DebugPrint( "item guid: " .. f12_local3.guid .. " duplicateQuantity: " .. f12_local3.duplicateQuantity )
		else
			DebugPrint( "item is nil" )
		end
	end
	DebugPrint( "PrintItemsWithDuplicates END" )
end

Armory.GetTotalDuplicateQuantity = function ( f13_arg0 )
	local f13_local0 = 0
	local f13_local1 = nil
	for f13_local2 = 1, #f13_arg0, 1 do
		f13_local0 = f13_local0 + f13_arg0[f13_local2].duplicateQuantity
	end
	return f13_local0
end

Armory.GetTotalDuplicateXP = function ( f14_arg0 )
	local f14_local0 = 0
	local f14_local1, f14_local2 = nil
	for f14_local3 = 1, #f14_arg0, 1 do
		f14_local1 = f14_arg0[f14_local3]
		f14_local0 = f14_local0 + Cac.GetCurrencyRedeemValue( f14_local1.guid, LUI.InventoryCurrency.XP ) * f14_local1.duplicateQuantity
	end
	return f14_local0
end

Armory.GetTotalDuplicateCoDPoints = function ( f15_arg0 )
	local f15_local0 = 0
	local f15_local1, f15_local2 = nil
	for f15_local3 = 1, #f15_arg0, 1 do
		f15_local1 = f15_arg0[f15_local3]
		f15_local0 = f15_local0 + Cac.GetCurrencyRedeemValue( f15_local1.guid, LUI.InventoryCurrency.CoDPoints ) * f15_local1.duplicateQuantity
	end
	return f15_local0
end

Armory.CountValidCurrencyItems = function ( f16_arg0, f16_arg1 )
	local f16_local0 = 0
	local f16_local1 = nil
	for f16_local2 = 1, #f16_arg0, 1 do
		f16_local1 = f16_arg0[f16_local2]
		if 0 < Cac.GetCurrencyRedeemValue( f16_local1.guid, f16_arg1 ) then
			f16_local0 = f16_local0 + f16_local1.duplicateQuantity
		end
	end
	return f16_local0
end

Armory.ExcludeZeroCurrencyItems = function ( f17_arg0, f17_arg1 )
	local f17_local0 = #f17_arg0
	for f17_local1 = f17_local0, 1, -1 do
		if Cac.GetCurrencyRedeemValue( f17_arg0[f17_local1].guid, f17_arg1 ) <= 0 then
			table.remove( f17_arg0, f17_local1 )
		end
	end
	return f17_local0 ~= #f17_arg0
end

Armory.GetConsumableInventoryItemsWithDuplicates = function ( f18_arg0 )
	local f18_local0 = 100
	local f18_local1 = 0
	local f18_local2 = f18_local0
	local f18_local3 = {}
	local f18_local4, f18_local5, f18_local6, f18_local7, f18_local8 = nil
	local f18_local9 = 0
	local f18_local10 = 0
	local f18_local11 = Engine.GetDvarInt( "lui_loot_duplicateredemption_max_allowed" )
	while f18_local2 == f18_local0 do
		local f18_local12 = Engine.Inventory_GetArmoryItems( f18_arg0, f18_local0, f18_local1 )
		f18_local2 = #f18_local12
		f18_local1 = f18_local1 + f18_local2
		for f18_local13 = 1, #f18_local12, 1 do
			if f18_local12[f18_local13].expirationType == LUI.InventoryUtils.ExpirationType.Consumable then
				f18_local6 = f18_local12[f18_local13].quantity
				if f18_local6 > 1 then
					f18_local4 = f18_local12[f18_local13].guid
					f18_local7 = LUI.InventoryUtils.GetLootData( f18_local4 )
					if f18_local7 and f18_local7.lockState ~= "Hidden" then
						if not Armory.FilterItem( Armory.Type.Redeemable, f18_local7 ) then
							f18_local9 = f18_local6 - 1
							if f18_local11 < f18_local10 + f18_local9 then
								f18_local9 = f18_local11 - f18_local10
							end
							f18_local10 = f18_local10 + f18_local9
							f18_local3[#f18_local3 + 1] = {
								guid = f18_local4,
								duplicateQuantity = f18_local9,
								lootRarity = f18_local7.lootRarity
							}
							if f18_local10 == f18_local11 then
								return f18_local3
							end
						end
					end
					DebugPrint( "Couldn't get loot data for " .. f18_local4 )
				end
			end
		end
	end
	return f18_local3
end

Armory.GetInventoryItems = function ( f19_arg0, f19_arg1 )
	local f19_local0 = 100
	local f19_local1 = 0
	local f19_local2 = f19_local0
	local f19_local3 = {}
	while f19_local2 == f19_local0 do
		local f19_local4 = Engine.Inventory_GetArmoryItems( f19_arg1, f19_local0, f19_local1 )
		f19_local2 = #f19_local4
		f19_local1 = f19_local1 + f19_local2
		for f19_local5 = 1, #f19_local4, 1 do
			local f19_local8 = f19_local4[f19_local5].guid
			local f19_local9 = f19_local4[f19_local5].type
			local f19_local10 = 1
			local f19_local11, f19_local12 = nil
			local f19_local13 = f19_local4[f19_local5].expirationType
			if f19_local13 == LUI.InventoryUtils.ExpirationType.Consumable then
				f19_local10 = f19_local4[f19_local5].quantity
			elseif f19_local13 == LUI.InventoryUtils.ExpirationType.UsageDuration then
				f19_local11 = f19_local4[f19_local5].usageDuration
			elseif f19_local13 == LUI.InventoryUtils.ExpirationType.RentalDuration then
				f19_local11 = f19_local4[f19_local5].rentalDuration
			elseif f19_local13 == LUI.InventoryUtils.ExpirationType.DateTime then
				f19_local12 = f19_local4[f19_local5].expireDateTime
			end
			local f19_local14 = LUI.InventoryUtils.GetLootData( f19_local8 )
			if f19_local14 and f19_local14.lockState ~= "Hidden" then
				f19_local14.itemQuantity = f19_local10
				f19_local14.expiryDuration = f19_local11
				f19_local14.expireDateTime = f19_local12
				f19_local14.expirationType = f19_local13
				f19_local14.inventoryItemType = f19_local9
				Armory.SetSortByTypeOrder( f19_local14 )
				if not Armory.FilterItem( f19_arg0, f19_local14 ) then
					for f19_local15 = 1, f19_local10, 1 do
						local f19_local18 = f19_local15
						f19_local3[#f19_local3 + 1] = f19_local14
					end
				end
			end
			DebugPrint( "Couldn't get loot data for " .. f19_local8 )
		end
	end
	Armory.ClearRefreshCache()
	return f19_local3
end

