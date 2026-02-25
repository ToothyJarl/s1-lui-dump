local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.InventoryCard = {}
LUI.InventoryTitle = {}
LUI.InventoryStatImagesContainer = {}
LUI.InventoryStat = {}
LUI.InventoryStatArrow = {}
LUI.InventoryImageContainer = {}
LUI.InventoryImage = {}
LUI.InventoryEmblemImage = {}
LUI.InventoryLockedIcon = {}
LUI.InventoryNewSticker = {}
LUI.InventoryRestrictedIcon = {}
LUI.WeaponCamoIcon = {}
LUI.WeaponReticleIcon = {}
LUI.InventoryExpiration = {}
LUI.LootDetailsPanel = {}
LUI.LootDetailsStat = {}
LUI.RarityBkg = {}
LUI.InventoryUtils = {}
DetailsStatHeight = 28
DetailsStatBubbleStride = 7
NumStatBubbles = 20
LUI.InventoryEventType = {
	ItemExpired = 0,
	ReinforcementReceived = 1,
	InventoryModified = 2,
	ProductsUpdated = 3,
	TaskCompleted = 4
}
LUI.InventoryTaskType = {
	Invalid = 0,
	GetBalance = 1,
	GetInventory = 2,
	ConsumeItems = 3,
	UpdateItemData = 4,
	RedeemCoupons = 5,
	GetCoupons = 6,
	GetPendingCoupons = 7,
	ClaimCoupons = 8,
	TransferCoupons = 9,
	GetProducst = 10,
	DeleteCoupons = 11,
	GetEntitlements = 12,
	DeleteExpiredItems = 13,
	PawnItems = 14,
	GetExpiredItems = 15,
	DEV_ReportUsageTime = 16,
	StartExchangeEntitlement = 17,
	ExecuteExchangeEntitlement = 18,
	GetUniqueCouponMetadata_RewardRolls = 19,
	GetUniqueCouponMetadata_MTXRewardRolls = 20,
	GetUniqueCouponMetadata_TimeRewardRolls = 21,
	GetUniqueCouponMetadata_ActivityRewardRolls = 22,
	GetSkus = 23,
	PurchaseSkus = 24
}
LUI.InventoryCurrency = {
	XP = 1,
	CoDPoints = 2
}
LUI.LootOrigin = {
	INVALID = 0,
	bdReward = 1,
	RewardRoll = 2,
	ActivityReward = 3,
	MTX = 4
}
LUI.InventoryCard.Style = {
	ArmoryCard = 1,
	NewItemCard = 2,
	CacLayoutWeaponCard = 3,
	CacLayoutElement = 4,
	CacLayoutWildcardElement = 5,
	CacSelectWeaponCard = 6,
	CaoSelectGearCard = 7,
	LobbyLoadoutItemCard = 8,
	TitlelessButtonContent = 9,
	LobbyLoadoutGearSetPanel = 10,
	CoDPointStoreCard = 11
}
LUI.LootDetailsPanel.Style = {
	ArmoryPanel = 1,
	NewItemPanel = 2,
	SelectWeaponPanel = 3,
	CamoPanel = 4,
	CacWeaponAttachmentPanel = 5,
	LobbyPanel = 6,
	CoDPointStorePanel = 7
}
LUI.InventoryTitle.Style = {
	None = 0,
	Standard = 1,
	ArmoryCard = 2,
	DetailsPanel = 3,
	OperatorCard = 4,
	CacSelectWeaponCard = 5
}
LUI.InventoryImage.Style = {
	Standard = 1,
	Fill = 2,
	CacWeaponImage = 3,
	CacLayoutElement = 4,
	ItemPanel = 5
}
LUI.InventoryNewSticker.Style = {
	Standard = 1,
	CacSelectWeaponCard = 2
}
LUI.InventoryImageContainer.StateHandlers = {
	default = function ( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4, f1_arg5 )
		f1_arg0:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			alpha = 0
		} )
	end,
	square = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5 )
		f2_arg0:registerAnimationState( "default", {
			topAnchor = f2_arg2,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = f2_arg4,
			top = f2_arg3,
			width = f2_arg1,
			height = f2_arg1,
			right = f2_arg5,
			alpha = 1
		} )
	end,
	gearset = function ( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5 )
		f3_arg0:registerAnimationState( "default", {
			topAnchor = f3_arg2,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = f3_arg4,
			top = f3_arg3,
			width = f3_arg1 * 1.5,
			height = f3_arg1 * 1.5,
			right = f3_arg5,
			alpha = 1
		} )
	end,
	fill = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5 )
		f4_arg0:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			alpha = 1
		} )
	end,
	landscape = function ( f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5 )
		f5_arg0:registerAnimationState( "default", {
			topAnchor = f5_arg2,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = f5_arg4,
			top = f5_arg3,
			width = 2 * f5_arg1,
			height = f5_arg1,
			right = f5_arg5,
			alpha = 1
		} )
	end,
	supply_drop = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5 )
		f6_arg0:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = f6_arg4,
			top = nil,
			width = 2 * f6_arg1,
			height = f6_arg1,
			right = f6_arg5,
			alpha = 1
		} )
	end,
	panel_costume = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4, f7_arg5 )
		f7_arg0:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = f7_arg4,
			width = 1.5 * f7_arg1,
			height = 1.5 * f7_arg1,
			right = f7_arg5,
			alpha = 1
		} )
	end,
	panel_4x2 = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4, f8_arg5 )
		f8_arg0:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = f8_arg4,
			width = 4 * f8_arg1,
			height = 2 * f8_arg1,
			right = f8_arg5,
			alpha = 1
		} )
	end
}
LUI.InventoryImageContainer.ImageLayerStateHandlers = {
	default = function ( f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4, f9_arg5 )
		f9_arg0:registerAnimationState( "default", CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	end
}
LUI.InventoryImageContainer.IconLayerStateHandlers = {
	default = function ( f10_arg0, f10_arg1, f10_arg2, f10_arg3, f10_arg4, f10_arg5 )
		f10_arg0:registerAnimationState( "default", CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	end,
	panel_4x2 = function ( f11_arg0, f11_arg1, f11_arg2, f11_arg3, f11_arg4, f11_arg5 )
		f11_arg0:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			width = 2 * f11_arg1,
			height = 2 * f11_arg1,
			alpha = 1
		} )
	end
}
LUI.InventoryCard.StateHandlers = {
	default = function ( f12_arg0 )
		f12_arg0:registerAnimationState( "default", {
			topAnchor = f12_arg0.topAnchor,
			bottomAnchor = f12_arg0.bottomAnchor,
			leftAnchor = f12_arg0.leftAnchor,
			rightAnchor = f12_arg0.rightAnchor,
			left = f12_arg0.left,
			width = f12_arg0.width,
			height = f12_arg0.height
		} )
	end,
	gear_set = function ( f13_arg0 )
		f13_arg0:registerAnimationState( "default", {
			topAnchor = f13_arg0.topAnchor,
			bottomAnchor = f13_arg0.bottomAnchor,
			leftAnchor = f13_arg0.leftAnchor,
			rightAnchor = f13_arg0.rightAnchor,
			left = f13_arg0.left,
			width = f13_arg0.width,
			height = 435
		} )
	end
}
LUI.InventoryStat.Style = {
	None = 0,
	ArmoryCard = 1,
	CacWeaponCard = 2
}
LUI.InventoryExpiration.Style = {
	None = 0,
	Standard = 1,
	OperatorCard = 2
}
LUI.InventoryUtils.ExpirationType = {
	Invalid = 0,
	Consumable = 1,
	UsageDuration = 2,
	RentalDuration = 3,
	DateTime = 4
}
LUI.InventoryUtils.UnlockTypes = {
	PERK = "perk",
	FEATURE = "feature",
	PROFILE_FEATURE = "profileFeature",
	TITLE = "title",
	ICON = "icon",
	KILLSTREAK = "killstreak",
	CHALLENGE = "challenge",
	PRESTIGE = "prestige",
	WEAPON = "weapon",
	WEAPON_ATTACHMENT = "weaponAttachment",
	WEAPON_CAMO = "weaponCamo",
	WEAPON_BUFF = "weaponBuff",
	WEAPON_RETICLE = "weaponReticle"
}
LUI.InventoryUtils.ArmoryPagesPerPurchase = 10
function IsLocked( f14_arg0 )
	return f14_arg0.lockState == "Locked"
end

function IsRestricted( f15_arg0 )
	return f15_arg0.isRestricted
end

function IsNew( f16_arg0 )
	return f16_arg0.isNew
end

function GetLockIcon( f17_arg0 )
	if f17_arg0.lockStatus == Cac.ItemLockStatus.DlcRequired and f17_arg0.dlcRequirement then
		return RegisterMaterial( "weapon_locked_dlc_64" )
	elseif f17_arg0.lootType == ItemTypes.Playercard or f17_arg0.lootType == ItemTypes.Emblem or f17_arg0.lootType == ItemTypes.Costume or f17_arg0.unlockType ~= nil then
		return RegisterMaterial( "weapon_locked_pistol" )
	else
		return Cac.GetWeaponLockedIcon( f17_arg0.weaponCategory, f17_arg0.weaponType )
	end
end

function GetRestrictedIcon( f18_arg0 )
	return RegisterMaterial( CoD.Material.RestrictedIcon )
end

function GetNewStickerIcon( f19_arg0 )
	return RegisterMaterial( CoD.Material.NewSticker )
end

function GetWeaponStatsData( f20_arg0, f20_arg1 )
	local f20_local0 = {}
	for f20_local1 = 1, #LUI.CacDataProvider.WeaponStats, 1 do
		local f20_local4 = LUI.CacDataProvider.WeaponStats[f20_local1].dataProvider
		if f20_local4 then
			f20_local0[f20_local1] = {
				name = LUI.CacDataProvider.WeaponStats[f20_local1].name or "error",
				statBars = LUI.CacDataProvider.WeaponStats[f20_local1].statBars or false,
				compareVal = f20_local4( f20_arg1 ) or 0,
				selfVal = f20_local4( f20_arg0 ) or 0
			}
		end
	end
	return f20_local0
end

function GetWeaponRestrictions( f21_arg0, f21_arg1 )
	local f21_local0 = {}
	for f21_local1 = 1, #LUI.CacDataProvider.WeaponRestrictions, 1 do
		local f21_local4 = LUI.CacDataProvider.WeaponRestrictions[f21_local1].dataProvider
		if f21_local4 then
			f21_local0[f21_local1] = {
				name = LUI.CacDataProvider.WeaponRestrictions[f21_local1].name or "error",
				isRestricted = f21_local4( f21_arg0, f21_arg1 ) or false
			}
		end
	end
	return f21_local0
end

function GetWeaponVsAttachmentStatsData( f22_arg0, f22_arg1 )
	local f22_local0 = {}
	local f22_local1 = f22_arg0.lootName
	local f22_local2 = f22_arg0.currentAttachments
	local f22_local3 = f22_arg0.selectedAttach
	for f22_local4 = 1, #LUI.CacDataProvider.WeaponStats, 1 do
		local f22_local7 = LUI.CacDataProvider.WeaponStats[f22_local4].dataProvider
		local f22_local8 = LUI.CacDataProvider.AttachmentStats[f22_local4].dataProvider
		if f22_local7 and f22_local8 then
			local f22_local9 = f22_local7( f22_local1 )
			local f22_local10 = false
			for f22_local14, f22_local15 in pairs( f22_local2 ) do
				f22_local9 = f22_local9 + (tonumber( f22_local8( f22_local15 ) ) or 0)
				if f22_local15 == f22_arg1 then
					f22_local10 = true
				end
			end
			f22_local11 = f22_local9
			f22_local12 = tonumber( f22_local8( f22_arg1 ) )
			if not f22_local12 then
				f22_local12 = 0
			end
			if f22_local10 then
				if f22_local3 ~= nil and f22_local3 ~= f22_arg1 then
					f22_local13 = tonumber( f22_local8( f22_local3 ) )
					if not f22_local13 then
						f22_local13 = 0
					end
					f22_local11 = f22_local9 - f22_local13
				else
					f22_local11 = f22_local9
				end
			elseif f22_local3 ~= nil then
				f22_local13 = tonumber( f22_local8( f22_local3 ) )
				if not f22_local13 then
					f22_local13 = 0
				end
				f22_local11 = f22_local9 - f22_local13 + f22_local12
			else
				f22_local11 = f22_local11 + f22_local12
			end
			f22_local0[f22_local4] = {
				name = LUI.CacDataProvider.AttachmentStats[f22_local4].name,
				statBars = LUI.CacDataProvider.AttachmentStats[f22_local4].statBars,
				compareVal = f22_local9,
				selfVal = f22_local11
			}
		end
	end
	return f22_local0
end

f0_local0 = {
	Primary = LUI.InventoryUtils.UnlockTypes.WEAPON,
	Primary_Attachment = LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT,
	Primary_Camo = LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO,
	Primary_Reticle = LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE,
	Secondary = LUI.InventoryUtils.UnlockTypes.WEAPON,
	Secondary_Attachment = LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT,
	Secondary_Camo = LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO,
	Secondary_Reticle = LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE,
	Lethal = LUI.InventoryUtils.UnlockTypes.PERK,
	Tactical = LUI.InventoryUtils.UnlockTypes.WEAPON,
	Perk_Slot1 = LUI.InventoryUtils.UnlockTypes.PERK,
	Perk_Slot2 = LUI.InventoryUtils.UnlockTypes.PERK,
	Perk_Slot3 = LUI.InventoryUtils.UnlockTypes.PERK,
	Streak = LUI.InventoryUtils.UnlockTypes.KILLSTREAK,
	StreakModules = LUI.InventoryUtils.UnlockTypes.KILLSTREAK,
	Wildcard = LUI.InventoryUtils.UnlockTypes.PERK
}
LUI.InventoryUtils.GetUnlockTypeFromWeaponCategory = function ( f23_arg0 )
	return f0_local0[f23_arg0]
end

LUI.InventoryUtils.IsInvalidUnlockItemId = function ( f24_arg0, f24_arg1 )
	if string.find( f24_arg1, "cardtitle_" ) then
		return true
	else
		return false
	end
end

LUI.InventoryUtils.GetUnlockItemLootData = function ( f25_arg0, f25_arg1 )
	if not f25_arg0 or not f25_arg1 or f25_arg0 == "" or f25_arg1 == "" then
		DebugPrint( "Must provide a Type and ItemId" )
		return nil
	elseif LUI.InventoryUtils.IsInvalidUnlockItemId( f25_arg0, f25_arg1 ) then
		return nil
	end
	local f25_local0 = {}
	if f25_arg0 == LUI.InventoryUtils.UnlockTypes.WEAPON then
		local f25_local1 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f25_arg1, StatsTable.Cols.GUID )
		if not f25_local1 or f25_local1 == "" then
			f25_local0.unlockType = LUI.InventoryUtils.UnlockTypes.PERK
			f25_local0.name = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Name ) or ""
			f25_local0.desc = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Desc ) or ""
			f25_local0.category = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Type ) or ""
			f25_local0.image = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Image )
			if f25_local0.category then
				local f25_local2 = f25_local0.category
				local f25_local3 = f25_local0.category
			end
			f25_local0.category = f25_local2 and f25_local3 or "@LUA_MENU_EXO_ABILITY_CAPS"
			f25_local0.weaponCategory = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Slot ) or ""
			if f25_local0.weaponCategory == "flash" then
				f25_local0.weaponCategory = "Tactical"
			end
			f25_local0.weaponName = f25_arg1
		else
			return LUI.InventoryUtils.GetLootData( f25_local1 )
		end
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.FEATURE then
		local f25_local1 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.WeaponRef, f25_arg1, StatsTable.Cols.GUID )
		if not f25_local1 or f25_local1 == "" then
			f25_local0.name = ""
			f25_local0.desc = ""
			f25_local0.category = ""
			f25_local0.image = nil
			f25_local0.weaponName = f25_arg1
		else
			return LUI.InventoryUtils.GetLootData( f25_local1 )
		end
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.PERK then
		local f25_local1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Name )
		if not f25_local1 then
			f25_local1 = ""
		end
		f25_local0.name = f25_local1
		f25_local1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Desc )
		if not f25_local1 then
			f25_local1 = ""
		end
		f25_local0.desc = f25_local1
		f25_local1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Type )
		if not f25_local1 then
			f25_local1 = ""
		end
		f25_local0.category = f25_local1
		f25_local0.image = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Image )
		f25_local1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f25_arg1, PerkTable.Cols.Slot )
		if not f25_local1 then
			f25_local1 = ""
		end
		f25_local0.weaponCategory = f25_local1
		if f25_local0.weaponCategory ~= "" and f25_local0.weaponCategory ~= "Perk_Slot1" and f25_local0.weaponCategory ~= "Perk_Slot2" and f25_local0.weaponCategory ~= "Perk_Slot3" and f25_local0.weaponCategory ~= "Wildcard" and f25_local0.weaponCategory ~= "Tactical" then
			f25_local0.weaponCategory = "Lethal"
		end
		f25_local0.weaponName = f25_arg1
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.TITLE then
		f25_local0.cardIndex = tonumber( Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Image, f25_arg1, CallingCardTable.Cols.Ref ) )
		local f25_local1 = Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Image, f25_arg1, CallingCardTable.Cols.Name )
		if not f25_local1 then
			f25_local1 = ""
		end
		f25_local0.name = f25_local1
		f25_local0.desc = ""
		f25_local0.category = "@LUA_MENU_PLAYERCARD_CAPS"
		f25_local0.image = f25_arg1
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.ICON then
		local f25_local1 = Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.Image, f25_arg1, EmblemIconTable.Cols.Name )
		if not f25_local1 then
			f25_local1 = ""
		end
		f25_local0.name = f25_local1
		f25_local0.desc = ""
		f25_local0.category = "@MENU_EMBLEM_CAPS"
		f25_local0.emblem = f25_arg1
		if f25_local0.name then
			local f25_local4 = f25_local0.name
			local f25_local5 = f25_local0.name
		end
		f25_local0.name = f25_local4 and f25_local5 or "@LUA_MP_FRONTEND_NEW_EMBLEM"
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.KILLSTREAK then
		local f25_local1 = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.Index )
		if f25_local1 and f25_local1 ~= "" then
			f25_local0.moduleIndex = f25_local1
			local f25_local6 = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.Name )
			if not f25_local6 then
				f25_local6 = ""
			end
			f25_local0.name = f25_local6
			f25_local6 = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.Desc )
			if not f25_local6 then
				f25_local6 = ""
			end
			f25_local0.desc = f25_local6
			f25_local0.category = "@LUA_MENU_SCORESTREAK_MODULE_CAPS"
			f25_local0.image = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.Icon )
			f25_local0.streakRef = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.BaseStreakRef )
			f25_local0.cost = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.AddedPoints )
			f25_local0.isSupport = Engine.TableLookup( KillstreakModulesTable.File, KillstreakModulesTable.Cols.Ref, f25_arg1, KillstreakModulesTable.Cols.IsSupport )
			f25_local0.weaponCategory = "StreakModules"
		else
			local f25_local6 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f25_arg1, KillstreakTable.Cols.Name )
			if not f25_local6 then
				f25_local6 = ""
			end
			f25_local0.name = f25_local6
			f25_local6 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f25_arg1, KillstreakTable.Cols.Desc )
			if not f25_local6 then
				f25_local6 = ""
			end
			f25_local0.desc = f25_local6
			f25_local0.category = "@LUA_MENU_SCORESTREAK_CAPS"
			f25_local0.image = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f25_arg1, KillstreakTable.Cols.Image )
			f25_local0.weaponCategory = "Streak"
		end
		f25_local0.weaponName = f25_arg1
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT or f25_arg0 == "attachmentUnlock" or f25_arg0 == "attachmentUnlockSpecial" then
		local f25_local1 = string.find( f25_arg1, " " )
		local f25_local6 = string.sub( f25_arg1, 0, f25_local1 - 1 )
		local f25_local7 = string.sub( f25_arg1, f25_local1 + 1 )
		local f25_local8 = Cac.GetWeaponCategoryFromWeapon( f25_local6 )
		local f25_local9 = Cac.GetWeaponTypeFromWeapon( f25_local8, f25_local6 )
		local f25_local10 = Cac.GetAttachmentBaseRef( f25_local7, f25_local6, f25_local9 )
		local f25_local11 = f25_local8 .. "_Attachment"
		f25_local0.unlockType = LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT
		local f25_local12 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f25_local10, AttachmentTable.Cols.Name )
		if not f25_local12 then
			f25_local12 = ""
		end
		f25_local0.name = f25_local12
		f25_local12 = Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f25_local10, AttachmentTable.Cols.Desc )
		if not f25_local12 then
			f25_local12 = ""
		end
		f25_local0.desc = f25_local12
		f25_local0.category = "@LUA_MENU_ATTACHMENT_CAPS"
		f25_local0.image = Cac.GetWeaponImageName( f25_local11, f25_local10 )
		f25_local0.weaponName = f25_local7
		f25_local0.lootName = f25_local7
		f25_local0.baseRef = f25_local10
		f25_local0.weaponCategory = f25_local11
		f25_local0.gunData = {
			weaponName = f25_local6,
			lootName = f25_local6,
			weaponCategory = f25_local8,
			weaponType = f25_local9
		}
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO or f25_arg0 == "camo" then
		local f25_local1 = string.find( f25_arg1, " " )
		local f25_local6 = string.sub( f25_arg1, 0, f25_local1 - 1 )
		local f25_local7 = string.sub( f25_arg1, f25_local1 + 1 )
		local f25_local8 = Cac.GetWeaponCategoryFromWeapon( f25_local6 )
		local f25_local9 = Cac.GetWeaponTypeFromWeapon( f25_local8, f25_local6 )
		local f25_local10 = f25_local8 .. "_Camo"
		local f25_local11 = Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f25_local7, CamoTable.Cols.Name )
		if not f25_local11 then
			f25_local11 = ""
		end
		f25_local0.name = f25_local11
		f25_local11 = Engine.TableLookup( CamoTable.File, CamoTable.Cols.Ref, f25_local7, CamoTable.Cols.Desc )
		if not f25_local11 then
			f25_local11 = ""
		end
		f25_local0.desc = f25_local11
		f25_local0.category = "@MENU_CAMO_SHORT_CAPS"
		f25_local0.image = Cac.GetWeaponImageName( f25_local10, f25_local7 )
		f25_local0.weaponName = f25_local7
		f25_local0.lootName = f25_local7
		f25_local0.weaponCategory = f25_local10
		f25_local0.gunData = {
			weaponName = f25_local6,
			lootName = f25_local6,
			weaponCategory = f25_local8,
			weaponType = f25_local9
		}
	elseif f25_arg0 == LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE or f25_arg0 == "reticle" then
		local f25_local1 = string.find( f25_arg1, " " )
		local f25_local6 = string.sub( f25_arg1, 0, f25_local1 - 1 )
		local f25_local7 = string.sub( f25_arg1, f25_local1 + 1 )
		local f25_local8 = Cac.GetWeaponCategoryFromWeapon( f25_local6 )
		local f25_local9 = Cac.GetWeaponTypeFromWeapon( f25_local8, f25_local6 )
		local f25_local10 = f25_local8 .. "_Reticle"
		local f25_local11 = Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f25_arg1, ReticleTable.Cols.Name )
		if not f25_local11 then
			f25_local11 = ""
		end
		f25_local0.name = f25_local11
		f25_local11 = Engine.TableLookup( ReticleTable.File, ReticleTable.Cols.Ref, f25_arg1, ReticleTable.Cols.Desc )
		if not f25_local11 then
			f25_local11 = ""
		end
		f25_local0.desc = f25_local11
		f25_local0.category = "@MENU_RETICLE_CAPS"
		f25_local0.image = Cac.GetWeaponImageName( f25_local10, f25_local7 )
		f25_local0.weaponName = f25_local7
		f25_local0.lootName = f25_local7
		f25_local0.weaponCategory = f25_local10
		f25_local0.gunData = {
			weaponName = f25_local6,
			lootName = f25_local6,
			weaponCategory = f25_local8,
			weaponType = f25_local9
		}
	elseif f25_arg0 == "none" and string.find( f25_arg1, "scorestreak_module_" ) then
		f25_local0.unlockType = LUI.InventoryUtils.UnlockTypes.KILLSTREAK
		f25_local0.name = "@LUA_MENU_" .. f25_arg1
		f25_local0.desc = ""
		f25_local0.category = "@LUA_MENU_SCORESTREAK_MODULE_CAPS"
		f25_local0.image = "ks_mod_generic"
		f25_local0.weaponCategory = "StreakModules"
		f25_local0.weaponName = f25_arg1
	else
		DebugPrint( "Unknown Type : " .. f25_arg0 )
		return nil
	end
	f25_local0.ItemId = f25_arg1
	if f25_local0.unlockType then
		local f25_local13 = f25_local0.unlockType
		local f25_local14 = f25_local0.unlockType
	end
	f25_local0.unlockType = f25_local13 and f25_local14 or f25_arg0
	local f25_local1 = f25_local0.lootRarity
	if not f25_local1 then
		f25_local1 = 1
	end
	f25_local0.lootRarity = f25_local1
	if f25_local0.name then
		local f25_local15 = f25_local0.name
		local f25_local16 = Engine.Localize( f25_local0.name )
	end
	f25_local0.name = f25_local15 and f25_local16 or ""
	if f25_local0.category then
		local f25_local17 = f25_local0.category
		local f25_local18 = Engine.Localize( f25_local0.category )
	end
	f25_local0.category = f25_local17 and f25_local18 or ""
	if f25_local0.image then
		local f25_local19 = f25_local0.image
		local f25_local20 = RegisterMaterial( f25_local0.image )
	end
	f25_local0.image = f25_local19 and f25_local20 or nil
	if f25_local0.desc then
		local f25_local21 = f25_local0.desc
		local f25_local22 = Engine.Localize( f25_local0.desc )
	end
	f25_local0.desc = f25_local21 and f25_local22 or ""
	if not f25_local0.lockState and not f25_local0.lockStatus and not f25_local0.unlockMessage then
		local f25_local1, f25_local6, f25_local7 = nil
		if f25_local0.weaponCategory and f25_local0.weaponCategory ~= "" then
			f25_local1, f25_local6, f25_local7 = Cac.GetClassItemLockState( Cac.GetSelectedControllerIndex(), nil, nil, f25_local0.weaponCategory, f25_arg1 )
		else
			f25_local1, f25_local6, f25_local7 = Cac.GetItemLockState( Cac.GetSelectedControllerIndex(), nil, f25_arg1 )
		end
		f25_local0.lockStatus = f25_local6
		f25_local0.lockState = f25_local1
		f25_local0.unlockMessage = f25_local7
	end
	if f25_local0.lockStatus == Cac.ItemLockStatus.Unlocked and f25_local0.lootName then
		local f25_local1, f25_local6, f25_local7 = Cac.GetItemLockState( Cac.GetSelectedControllerIndex(), nil, f25_local0.lootName )
		if f25_local6 ~= Cac.ItemLockStatus.Unlocked then
			local f25_local8 = f25_local1
			local f25_local9 = f25_local6
			f25_local0.unlockMessage = f25_local7
			f25_local0.lockStatus = f25_local9
			f25_local0.lockState = f25_local8
			f25_local0.ItemId = f25_local0.lootName
		end
	end
	return f25_local0
end

LUI.InventoryUtils.GetLootData = function ( f26_arg0, f26_arg1, f26_arg2 )
	if f26_arg0 == nil and f26_arg2 == nil then
		DebugPrint( "GetLootData: nil args" )
		return nil
	end
	local f26_local0 = {}
	local f26_local1 = Cac.GetSelectedControllerIndex()
	local f26_local2, f26_local3, f26_local4 = Cac.GetCachedData_InventoryUtils_GetLootData( f26_local1, f26_arg0, f26_arg1, f26_arg2 )
	if f26_local2 then
		if f26_local4 then
			f26_local0 = f26_local3
		else
			return f26_local3
		end
	end
	if f26_arg0 then
		f26_local0.lootType = f26_arg1 or Cac.GetItemType( f26_arg0 )
		if f26_local0.lootType == nil then
			DebugPrint( "GetLootData: no lootType for " .. f26_arg0 )
			if Engine.IsCurrentGen() then
				f26_local0.guid = f26_arg0
				f26_local0.lootName = Engine.Localize( "XBOXLIVE_ITEM_NEXT_GEN_ONLY_TITLE" )
				if Engine.IsPS3() then
					f26_local0.image = RegisterMaterial( "icon_item_unavailable" )
				else
					f26_local0.image = RegisterMaterial( "icon_item_unavailable" )
				end
				f26_local0.name = Engine.Localize( "XBOXLIVE_ITEM_NEXT_GEN_ONLY_TITLE" )
				f26_local0.lootRarity = 7
				f26_local0.desc = Engine.Localize( "XBOXLIVE_ITEM_NEXT_GEN_ONLY_DESC" )
				return f26_local0
			else
				return nil
			end
		end
		f26_local0.guid = f26_arg0
		f26_local0.isOverflow = LUI.InventoryUtils.IsOverflowLoot( f26_local1, f26_arg0 )
		if f26_local0.lootType == ItemTypes.Reticle then
			local f26_local5 = Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.Ref )
			if f26_local5 and f26_local5 ~= "" then
				local f26_local6 = Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.WeaponName )
				if not f26_local6 or f26_local6 == "" then
					f26_local6 = f26_local5
				end
				f26_arg1 = f26_local0.lootType
				f26_arg2 = {
					lootName = f26_local5,
					weaponName = f26_local6,
					weaponCategory = "Primary_Reticle",
					classLoc = Cac.GetCustomClassLoc()
				}
			end
		elseif f26_local0.lootType == ItemTypes.Camo then
			local f26_local5 = Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.Ref )
			if f26_local5 and f26_local5 ~= "" then
				local f26_local6 = Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.WeaponName )
				if not f26_local6 or f26_local6 == "" then
					f26_local6 = f26_local5
				end
				f26_arg1 = f26_local0.lootType
				f26_arg2 = {
					lootName = f26_local5,
					weaponName = f26_local6,
					weaponCategory = "Primary_Camo",
					classLoc = Cac.GetCustomClassLoc()
				}
			end
		elseif f26_local0.lootType == ItemTypes.Playercard then
			local f26_local5 = Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.WeaponImage )
			if f26_local5 and f26_local5 ~= "" then
				local f26_local6, f26_local7, f26_local8 = Cac.GetItemLockState( f26_local1, f26_arg0 )
				f26_arg1 = f26_local0.lootType
				f26_arg2 = {
					callingCardImage = f26_local5,
					lockStatus = f26_local7,
					lockState = f26_local6,
					unlockMessage = f26_local8
				}
			end
		elseif f26_local0.lootType == ItemTypes.Emblem then
			local f26_local5 = Engine.LookupStatsTableColumnForGUID( f26_arg0, StatsTable.Cols.WeaponImage )
			if f26_local5 and f26_local5 ~= "" then
				local f26_local6, f26_local7, f26_local8 = Cac.GetItemLockState( f26_local1, f26_arg0 )
				f26_arg1 = f26_local0.lootType
				f26_arg2 = {
					emblemName = f26_local5,
					lockStatus = f26_local7,
					lockState = f26_local6,
					unlockMessage = f26_local8
				}
			end
		end
	end
	if f26_arg1 == ItemTypes.SupplyDrop and f26_arg2.origin then
		if f26_arg2.origin == LUI.LootOrigin.INVALID then
			return nil
		end
		f26_local0.spid = f26_arg2.spid
		f26_local0.origin = f26_arg2.origin
		f26_local0.lootType = ItemTypes.SupplyDrop
		f26_local0.category = ""
		if f26_local0.origin == LUI.LootOrigin.MTX then
			f26_local0.name = Engine.Localize( "@LUA_MENU_SUPPLY_DROP_MTX" )
			f26_local0.image = RegisterMaterial( "s1_supply_drop_mtx" )
			f26_local0.quantity = Engine.Loot_GetUnopenedMTXSupplyPackageCount( f26_local1 )
			f26_local0.lootRarity = "mtx"
		else
			f26_local0.name = Engine.Localize( "@LUA_MENU_SUPPLY_DROP" )
			f26_local0.image = RegisterMaterial( "s1_supply_drop" )
			f26_local0.quantity = 1
			f26_local0.lootRarity = 1
		end
	elseif f26_arg1 == ItemTypes.Attachment and f26_arg2 then
		f26_local0.lootType = f26_arg1
		f26_local0.lootRarity = 1
		f26_local0.lootName = f26_arg2.attachUniqueRef
		f26_local0.weaponName = f26_arg2.attachUniqueRef
		f26_local0.baseRef = f26_arg2.weaponName
		f26_local0.weaponCategory = f26_arg2.weaponCategory
		f26_local0.gunData = f26_arg2.gunData
		f26_local0.classLoc = f26_arg2.classLoc
	elseif f26_arg1 == ItemTypes.Camo and f26_arg2 then
		f26_local0.lootType = f26_arg1
		f26_local0.lootRarity = 1
		f26_local0.lootName = f26_arg2.lootName
		f26_local0.weaponName = f26_arg2.weaponName
		f26_local0.weaponCategory = f26_arg2.weaponCategory
		f26_local0.classLoc = f26_arg2.classLoc
	elseif f26_arg1 == ItemTypes.Reticle and f26_arg2 then
		f26_local0.lootType = f26_arg1
		f26_local0.lootRarity = 1
		f26_local0.lootName = f26_arg2.lootName
		f26_local0.weaponName = f26_arg2.weaponName
		f26_local0.weaponCategory = f26_arg2.weaponCategory
		f26_local0.classLoc = f26_arg2.classLoc
	elseif f26_arg1 == ItemTypes.Playercard and f26_arg2 then
		f26_local0.lootType = f26_arg1
		f26_local0.lootRarity = 1
		f26_local0.name = Engine.Localize( Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Image, f26_arg2.callingCardImage, CallingCardTable.Cols.Name ) or "" )
		f26_local0.image = RegisterMaterial( f26_arg2.callingCardImage )
		f26_local0.desc = ""
		f26_local0.lootName = f26_arg2.callingCardImage
		f26_local0.cardIndex = tonumber( Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Image, f26_arg2.callingCardImage, CallingCardTable.Cols.Ref ) )
	elseif f26_arg1 == ItemTypes.Emblem and f26_arg2 then
		f26_local0.lootType = f26_arg1
		f26_local0.lootRarity = 1
		f26_local0.name = Engine.Localize( Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.Image, f26_arg2.emblemName, EmblemIconTable.Cols.Name ) or "" )
		f26_local0.emblem = f26_arg2.emblemName
		f26_local0.desc = ""
		f26_local0.lootName = f26_arg2.emblemName
	elseif f26_arg2 and f26_arg2.Type and f26_arg2.ItemId then
		local f26_local5 = LUI.InventoryUtils.GetUnlockItemLootData( f26_arg2.Type, f26_arg2.ItemId )
		if f26_local5 then
			for f26_local9, f26_local10 in pairs( f26_local5 ) do
				f26_local0[f26_local9] = f26_local10
			end
		else
			return nil
		end
	else
		f26_local0.lootRarity = Cac.GetLootRarity( f26_arg0 ) + 1
		if Cac.RarityData[f26_local0.lootRarity] == nil then
			f26_local0.lootRarity = 1
		end
		LUI.InventoryUtils.GetLootData_AppendInventoryType( f26_local1, f26_arg0, f26_local0 )
		if f26_local0.lootType == ItemTypes.Costume then
			f26_local0.baseGuid = Cao.GetBaseGUID( f26_arg0 )
			f26_local0.id = Cao.GearId( f26_arg0, f26_local0.baseGuid )
			f26_local0.name = Cao.GearName( f26_arg0 )
			f26_local0.image = Cao.GetGearImage( f26_arg0 )
			f26_local0.lootName = Cao.GetGearReference( f26_arg0 )
			f26_local0.desc = ""
			f26_local0.category = Cao.GetGearCategory( f26_arg0 )
			if Engine.GetDvarBool( "bg_customization_gearSetBonusEnabled" ) then
				f26_local0.gearSet = Cao.GetGearSet( f26_arg0, f26_local0.category )
			end
		elseif f26_local0.lootType == ItemTypes.Feature then
			f26_local0.name = Cac.GetNameFromStatsTableGUID( f26_arg0 )
			f26_local0.lootName = Cac.GetItemRefName( f26_arg0 )
			f26_local0.weaponName = Cac.GetWeaponNameFromLootName( f26_local0.lootName )
			local f26_local5 = Cac.GetImageNameFromStatsTableGUID( f26_arg0 )
			local f26_local6 = f26_local5
			if f26_local5 == "feature_double_xp" then
				f26_local6 = Cac.GetRewardImageUsingLanguage( f26_local5 )
			end
			if f26_local5 == "feature_double_xp" or f26_local5 == "feature_double_lp" then
				local f26_local7 = Cac.GetBaseGUIDFromStatsTableGUID( f26_arg0 )
				if f26_local7 and f26_local7 ~= "" then
					LUI.InventoryUtils.GetLootData_AppendInventoryType( f26_local1, f26_local7, f26_local0 )
				end
			end
			if f26_local6 ~= "" then
				f26_local0.image = RegisterMaterial( f26_local6 )
			end
			f26_local0.desc = Cac.GetDescFromStatsTableGUID( f26_arg0 )
			local f26_local7 = string.lower( f26_arg0 )
			if f26_local7 == "0x100022c" then
				f26_local0.category = Engine.Localize( "@LUA_MENU_SUPPLY_DROP_MTX" )
				f26_local0.lootType = ItemTypes.SupplyDrop
				f26_local0.origin = LUI.LootOrigin.MTX
				f26_local0.lootRarity = "mtx"
			elseif f26_local7 == "0x100019d" then
				f26_local0.category = Engine.Localize( "@LUA_MENU_SUPPLY_DROP" )
				f26_local0.lootType = ItemTypes.SupplyDrop
				f26_local0.lootRarity = 1
			end
		elseif f26_local0.lootType == ItemTypes.Weapon or f26_local0.lootType == ItemTypes.Reinforcement then
			f26_local0.lootName = Cac.GetItemRefName( f26_arg0 )
			f26_local0.weaponName = Cac.GetWeaponNameFromLootName( f26_local0.lootName )
			f26_local0.weaponCategory = Cac.GetWeaponCategoryFromWeapon( f26_local0.weaponName )
			if Cac.IsReinforcement( f26_local0 ) then
				f26_local0.lootType = ItemTypes.Reinforcement
			end
		else
			assert( nil, "Unhandled guid-based lootType: " .. (f26_local0.lootType and "'" .. f26_local0.lootType .. "'" or "nil") )
		end
	end
	if f26_local0.weaponCategory and f26_local0.lootName and not f26_local0.ItemId then
		f26_local0.name = Cac.GetWeaponName( f26_local0.weaponCategory, f26_local0.lootName )
		f26_local0.image = Cac.GetWeaponImage( f26_local0.weaponCategory, f26_local0.lootName )
		f26_local0.desc = Cac.GetWeaponDescription( f26_local0.weaponCategory, f26_local0.lootName )
	end
	if f26_local0.lootType ~= ItemTypes.Reinforcement and f26_local0.lootType ~= ItemTypes.SupplyDrop then
		if nil ~= Cac.SelectedWeaponIndex and f26_local0.weaponCategory and (f26_local0.baseRef or f26_local0.lootName or f26_local0.weaponName) and nil ~= LUI.CacLayout.ClassLoc then
			local f26_local5 = LUI.CacDataProvider.GetRestricted
			local f26_local6 = f26_local0.weaponCategory
			local f26_local7 = f26_local0.baseRef
			if not f26_local7 then
				f26_local7 = f26_local0.lootName
				if not f26_local7 then
					f26_local7 = f26_local0.weaponName
				end
			end
			f26_local0.isRestricted = f26_local5( f26_local6, f26_local7, Cac.SelectedWeaponIndex )
		end
		if f26_local0.weaponCategory and f26_local0.weaponName and not f26_local0.ItemId then
			f26_local0.weaponType = Cac.GetWeaponTypeFromWeapon( f26_local0.weaponCategory, f26_local0.weaponName )
			if f26_local0.weaponType then
				f26_local0.category = Engine.ToUpperCase( Cac.GetWeaponTypeDisplayName( f26_local0.weaponCategory, f26_local0.weaponType, f26_local0.weaponName ) )
			end
		end
		local f26_local5, f26_local6, f26_local7, f26_local8 = nil
		if (f26_local0.lootType == ItemTypes.Playercard or f26_local0.unlockType == LUI.InventoryUtils.UnlockTypes.TITLE) and f26_local0.cardIndex then
			local f26_local9 = Engine.TableLookupGetRowNum( CallingCardTable.File, CallingCardTable.Cols.Ref, f26_local0.cardIndex )
			if f26_local9 ~= -1 then
				f26_local8 = Engine.TableLookupByRow( CallingCardTable.File, f26_local9, CallingCardTable.Cols.Image )
				f26_local5, f26_local6, f26_local7 = Cac.GetItemLockState( f26_local1, f26_arg0, f26_local8, true )
				if nil ~= GetClanEntitlementDataForCard then
					local f26_local10 = GetClanEntitlementDataForCard( f26_local1, f26_local9 )
					if f26_local10 then
						f26_local0.lockedByClanEntitlement = f26_local10.lockedByClanEntitlement
					end
				end
			end
		elseif f26_local0.lootType == ItemTypes.Playercard or f26_local0.lootType == ItemTypes.Emblem or f26_local0.lootType == ItemTypes.Feature then
			f26_local5, f26_local6, f26_local7 = Cac.GetItemLockState( f26_local1, f26_arg0, f26_local0.lootName )
			f26_local8 = f26_local0.lootName
		elseif f26_local0.lootType == ItemTypes.Costume then
			f26_local5, f26_local6, f26_local7 = Cac.GetItemLockState( f26_local1, f26_arg0 )
			f26_local8 = f26_local0.lootName
		elseif f26_local0.lootType == ItemTypes.Attachment then
			local f26_local9
			if f26_local0.gunData ~= nil then
				f26_local9 = Cac.GetWeaponShouldHideStats( f26_local0.gunData.lootName )
			else
				f26_local9 = true
			end
			f26_local0.hideStats = f26_local9
			f26_local0.statsData = GetWeaponVsAttachmentStatsData( f26_local0.gunData, f26_local0.lootName )
			f26_local5, f26_local6, f26_local7 = Cac.GetClassItemLockState( f26_local1, nil, f26_local0.classLoc, f26_local0.weaponCategory, f26_local0.baseRef )
			f26_local8 = Cac.GetUnlockItemRef( f26_local0.classLoc, f26_local0.weaponCategory, f26_local0.baseRef )
		elseif f26_local0.lootType == ItemTypes.Reticle or f26_local0.lootType == ItemTypes.Camo then
			f26_local0.statsData = nil
			f26_local8 = Cac.GetUnlockItemRef( f26_local0.classLoc, f26_local0.weaponCategory, f26_local0.lootName )
			f26_local5, f26_local6, f26_local7 = Cac.GetClassItemLockState( f26_local1, nil, f26_local0.classLoc, f26_local0.weaponCategory, f26_local8 )
			if f26_local6 == Cac.ItemLockStatus.Unlocked then
				local f26_local9, f26_local10, f26_local11 = Cac.GetItemLockState( f26_local1, f26_arg0, f26_local0.lootName )
				if f26_local10 ~= Cac.ItemLockStatus.Unlocked then
					local f26_local12 = f26_local9
					local f26_local13 = f26_local10
					f26_local7 = f26_local11
					f26_local6 = f26_local13
					f26_local5 = f26_local12
					f26_local8 = f26_local0.lootName
				end
			end
		elseif f26_local0.ItemId and (f26_local0.lockState or f26_local0.lockStatus or f26_local0.unlockMessage) then
			local f26_local9 = f26_local0.lockState
			local f26_local10 = f26_local0.lockStatus
			local f26_local11 = f26_local0.unlockMessage
			f26_local8 = f26_local0.ItemId
			f26_local7 = f26_local11
			f26_local6 = f26_local10
			f26_local5 = f26_local9
		else
			f26_local0.hideStats = Cac.GetWeaponShouldHideStats( f26_local0.lootName )
			f26_local0.statsData = GetWeaponStatsData( f26_local0.lootName, f26_local0.weaponName )
			f26_local0.restrictions = GetWeaponRestrictions( f26_local0.lootName, f26_local0.weaponName )
			local f26_local9 = Cac.GetWeaponRequiredAttachment( f26_local0.lootName )
			if f26_local9 and f26_local9 ~= "" then
				f26_local0.requiredAttachment = f26_local9
			end
			f26_local5, f26_local6, f26_local7 = Cac.GetClassItemLockState( f26_local1, f26_arg0, nil, f26_local0.weaponCategory, f26_local0.lootName )
			f26_local8 = Cac.GetUnlockItemRef( nil, f26_local0.weaponCategory, f26_local0.lootName )
		end
		if f26_local0.lockedByClanEntitlement and not Engine.GetDvarBool( "unlockAllItems" ) then
			if not Clan.IsEnabled() then
				local f26_local9 = "Hidden"
				local f26_local10 = Cac.ItemLockStatus.NotInInventory
				f26_local7 = ""
				f26_local6 = f26_local10
				f26_local5 = f26_local9
			else
				local f26_local9 = "Locked"
				local f26_local10 = Cac.ItemLockStatus.EntitlementNotUnlocked
				f26_local7 = Engine.Localize( "CLANS_UNLOCKED_VIA_CLAN_PROGRESSION" )
				f26_local6 = f26_local10
				f26_local5 = f26_local9
			end
		end
		local f26_local9 = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f26_local8, UnlockTable.Cols.Challenge )
		local f26_local10 = f26_local9 and f26_local9 ~= ""
		if f26_local6 == Cac.ItemLockStatus.DlcRequired then
			f26_local0.dlcRequirement = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f26_local8, UnlockTable.Cols.DlcLevel )
			f26_local0.dlcEarlyAccess = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f26_local8, UnlockTable.Cols.DlcEarlyAccess ) == "1"
			if not f26_local0.dlcRequirement or f26_local0.dlcRequirement == "" then
				f26_local0.dlcRequirement = 0
			end
		elseif f26_local6 == Cac.ItemLockStatus.LevelNotReached or f26_local6 == Cac.ItemLockStatus.PrestigeNotReached then
			f26_local0.rankRequirement = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f26_local8, UnlockTable.Cols.Rank )
			f26_local0.prestigeRequirement = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f26_local8, UnlockTable.Cols.PrestigeLevel )
			if not f26_local0.rankRequirement or f26_local0.rankRequirement == "" then
				f26_local0.rankRequirement = 0
			end
			if not f26_local0.prestigeRequirement or f26_local0.prestigeRequirement == "" then
				f26_local0.prestigeRequirement = 0
			end
		elseif f26_local6 == Cac.ItemLockStatus.ChallengeNotCompleted or f26_local10 then
			local f26_local11 = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f26_local8, UnlockTable.Cols.Challenge )
			if f26_local11 and f26_local11 ~= "" then
				local f26_local12 = string.len( f26_local11 )
				local f26_local13 = f26_local11
				local f26_local14 = nil
				if f26_local12 > 2 then
					local f26_local15 = string.sub( f26_local11, f26_local12 - 1, f26_local12 - 1 )
					local f26_local16 = tonumber( string.sub( f26_local11, f26_local12 ) )
					if f26_local15 == "_" and f26_local16 ~= nil then
						f26_local13 = string.sub( f26_local11, 0, f26_local12 - 2 )
						f26_local14 = f26_local16
					end
				end
				f26_local0.challengeRequirement = f26_local13
				f26_local0.challengeTier = f26_local14
				f26_local0.challengeData = GetChallengeData( f26_local1, f26_local0.challengeRequirement, false, f26_local0.challengeTier )
				if f26_local11 == "ch_prestige_max" then
					f26_local0.challengeData.Name = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX" )
					f26_local0.challengeData.Desc = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX_DESC" )
				end
				if f26_local11 == "ch_prestige_max_2" then
					f26_local0.challengeData.Name = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX2" )
					f26_local0.challengeData.Desc = Engine.Localize( "@CHALLENGE_PRESTIGE_MAX2_DESC" )
				end
			end
		end
		f26_local0.unlockTableRef = f26_local8
		f26_local0.isNew = LUI.InventoryUtils.GetItemNewStickerState( f26_local0.unlockTableRef )
		f26_local0.lockState = f26_local5
		f26_local0.lockStatus = f26_local6
		f26_local0.unlockMessage = f26_local7
	end
	Cac.SetCachedData_InventoryUtils_GetLootData( f26_local1, f26_arg0, f26_arg1, f26_arg2, f26_local0 )
	return f26_local0
end

LUI.InventoryUtils.GetLootData_AppendInventoryType = function ( f27_arg0, f27_arg1, f27_arg2 )
	f27_arg2.inventoryItemType = Engine.Inventory_GetItemTypeByGuid( f27_arg1 )
	f27_arg2.expirationType = Engine.Inventory_GetItemExpirationType( f27_arg0, f27_arg1 )
	if f27_arg2.expirationType == LUI.InventoryUtils.ExpirationType.Consumable then
		f27_arg2.itemQuantity = Engine.Inventory_GetItemQuantity( f27_arg0, f27_arg1, false )
	elseif f27_arg2.expirationType == LUI.InventoryUtils.ExpirationType.UsageDuration then
		f27_arg2.expiryDuration = Engine.Inventory_GetItemExpiryDuration( f27_arg0, f27_arg1 )
	elseif f27_arg2.expirationType == LUI.InventoryUtils.ExpirationType.RentalDuration then
		f27_arg2.expiryDuration = Engine.Inventory_GetItemExpiryDuration( f27_arg0, f27_arg1 )
	elseif f27_arg2.expirationType == LUI.InventoryUtils.ExpirationType.DateTime then
		f27_arg2.expireDateTime = Engine.Inventory_GetItemExpirationDateTime( f27_arg0, f27_arg1 )
	end
end

LUI.InventoryUtils.GetAnyItemNewStickerState = function ()
	if Engine.InFrontend() then
		return Engine.GetAnyNewItemBreadcrumbState( Cac.GetSelectedControllerIndex() )
	else
		return false
	end
end

LUI.InventoryUtils.GetCategoryNewStickerState = function ( f29_arg0 )
	if Engine.InFrontend() then
		local f29_local0 = Cac.BreadcrumbCategoryIndex[f29_arg0]
		if f29_local0 then
			return Engine.GetNewItemCategoryBreadcrumbState( Cac.GetSelectedControllerIndex(), f29_local0 )
		end
	end
	return false
end

LUI.InventoryUtils.GetItemNewStickerState = function ( f30_arg0 )
	if Engine.InFrontend() then
		local f30_local0 = Engine.TableLookupGetRowNum( UnlockTable.File, UnlockTable.Cols.ItemId, f30_arg0 )
		if f30_local0 ~= -1 then
			local f30_local1, f30_local2, f30_local3 = Cac.GetItemLockState( Cac.GetSelectedControllerIndex(), nil, f30_arg0, true )
			if f30_local2 == Cac.ItemLockStatus.Unlocked then
				return Engine.GetNewItemBreadcrumbState( Cac.GetSelectedControllerIndex(), f30_local0 )
			end
		end
	end
	return false
end

LUI.InventoryUtils.SetNewStickerState = function ( f31_arg0, f31_arg1, f31_arg2, f31_arg3 )
	if Engine.InFrontend() then
		local f31_local0 = Engine.TableLookupGetRowNum( UnlockTable.File, UnlockTable.Cols.ItemId, f31_arg1 )
		local f31_local1 = Cac.BreadcrumbCategoryIndex[f31_arg2]
		if f31_local0 ~= -1 and f31_local1 then
			local f31_local2, f31_local3, f31_local4 = Cac.GetItemLockState( Cac.GetSelectedControllerIndex(), nil, f31_arg1, true )
			if f31_local3 == Cac.ItemLockStatus.Unlocked and Cac.GetWeaponNameFromLootName( f31_arg1 ) == f31_arg1 then
				Engine.SetNewItemBreadcrumbState( f31_arg0, f31_local0, f31_local1, f31_arg3 )
			end
		end
	end
end

LUI.InventoryUtils.GetMaxArmorySlotsPurchaseable = function ( f32_arg0 )
	return Engine.GetDvarInt( "armory_contentpacks_enabled" )
end

LUI.InventoryUtils.GetNumPurchasedArmoryMDLC = function ( f33_arg0 )
	local f33_local0 = 0
	local f33_local1 = nil
	return math.min( math.min( Engine.GetAmtPurchasedArmorySlots( f33_arg0 ), Engine.Inventory_GetItemQuantity( f33_arg0, "0x1000206", false ) ), LUI.InventoryUtils.GetMaxArmorySlotsPurchaseable( f33_arg0 ) )
end

LUI.InventoryUtils.GetNumPurchasedArmoryMDLCSlots = function ( f34_arg0 )
	return LUI.InventoryUtils.GetNumPurchasedArmoryMDLC( f34_arg0 ) * LUI.InventoryUtils.ArmoryPagesPerPurchase * LUI.mp_menus.s1MPArmory.GridItems
end

LUI.InventoryUtils.AmormySlotsAvailableForPurchase = function ( f35_arg0 )
	return LUI.InventoryUtils.GetMaxArmorySlotsPurchaseable( f35_arg0 ) - LUI.InventoryUtils.GetNumPurchasedArmoryMDLC( f35_arg0 )
end

LUI.InventoryUtils.ArmorySlotsFromCSD = function ( f36_arg0 )
	return Engine.Inventory_GetItemQuantity( f36_arg0, "0x1000273", false ) * 3
end

LUI.InventoryUtils.GetNumArmorySlots = function ( f37_arg0 )
	return 84 + LUI.InventoryUtils.GetNumPurchasedArmoryMDLCSlots( f37_arg0 ) + LUI.InventoryUtils.ArmorySlotsFromCSD( f37_arg0 )
end

LUI.InventoryUtils.ItemRequiresArmorySlot = function ( f38_arg0 )
	if Engine.LookupStatsTableColumnForGUID( f38_arg0, StatsTable.Cols.ShowInArmory ) ~= "1" then
		return false
	else
		return Engine.Inventory_IsPawnableItem( f38_arg0 )
	end
end

LUI.InventoryUtils.MaxOverflowLoot = 2
LUI.InventoryUtils.InvalidGuid = "0x0"
LUI.InventoryUtils.Inventory_GetArmoryItems = function ( f39_arg0, f39_arg1, f39_arg2 )
	local f39_local0 = Engine.Inventory_GetArmoryItems( f39_arg0, f39_arg1, f39_arg2 )
	for f39_local1 = 1, LUI.InventoryUtils.MaxOverflowLoot, 1 do
		local f39_local4 = Engine.GetOverflowLootGuid( f39_arg0, f39_local1 - 1 )
		if f39_local4 ~= LUI.InventoryUtils.InvalidGuid then
			local f39_local5 = {
				guid = f39_local4,
				type = Engine.Inventory_GetItemTypeByGuid( f39_local4 ),
				expirationType = Engine.Inventory_GetItemExpirationType( f39_arg0, f39_local4 )
			}
			if f39_local5.expirationType == LUI.InventoryUtils.ExpirationType.Consumable then
				f39_local5.quantity = Engine.Inventory_GetItemQuantity( f39_arg0, f39_local4, false )
			elseif f39_local5.expirationType == LUI.InventoryUtils.ExpirationType.UsageDuration then
				f39_local5.usageDuration = Engine.Inventory_GetItemExpiryDuration( f39_arg0, f39_local4 )
			elseif f39_local5.expirationType == LUI.InventoryUtils.ExpirationType.RentalDuration then
				f39_local5.rentalDuration = Engine.Inventory_GetItemExpiryDuration( f39_arg0, f39_local4 )
			elseif f39_local5.expirationType == LUI.InventoryUtils.ExpirationType.DateTime then
				f39_local5.expireDateTime = Engine.Inventory_GetItemExpirationDateTime( f39_arg0, f39_local4 )
			end
			f39_local0[#f39_local0 + 1] = f39_local5
		end
	end
	return f39_local0
end

LUI.InventoryUtils.IsOverflowLoot = function ( f40_arg0, f40_arg1 )
	for f40_local0 = 1, LUI.InventoryUtils.MaxOverflowLoot, 1 do
		if Engine.GetOverflowLootGuid( f40_arg0, f40_local0 - 1 ) == f40_arg1 then
			return true
		end
	end
	return false
end

LUI.InventoryUtils.GetNumOverflowLoot = function ( f41_arg0 )
	local f41_local0 = 0
	for f41_local1 = 1, LUI.InventoryUtils.MaxOverflowLoot, 1 do
		if Engine.GetOverflowLootGuid( f41_arg0, f41_local1 - 1 ) ~= LUI.InventoryUtils.InvalidGuid then
			f41_local0 = f41_local0 + 1
		end
	end
	return f41_local0
end

f0_local1 = function ( f42_arg0 )
	local f42_local0
	if f42_arg0 ~= ItemTypes.Weapon and f42_arg0 ~= ItemTypes.Costume then
		f42_local0 = false
	else
		f42_local0 = true
	end
	return f42_local0
end

f0_local2 = function ( f43_arg0 )
	local f43_local0 = assert
	local f43_local1 = CaoItems[f43_arg0]
	if f43_local1 then
		f43_local1 = #CaoItems[f43_arg0] > 0
	end
	f43_local0( f43_local1 )
	return CaoItems[f43_arg0][1].id
end

local f0_local3 = function ( f44_arg0, f44_arg1, f44_arg2, f44_arg3 )
	local f44_local0 = Cac.GetEquippedWeapon( f44_arg3, 0, f44_arg1, f44_arg2 )
	if Engine.IsDevelopmentBuild() then
		assert( f44_local0, "Cac.GetEquippedWeapon(" .. f44_arg3 .. ", 0, " .. f44_arg1 .. ", " .. f44_arg2 .. " ) returned nil" )
	end
	local f44_local1 = Cac.GetWeaponGuid( f44_arg3, f44_local0 )
	local f44_local2 = false
	local f44_local3 = false
	if f44_local1 then
		local f44_local4, f44_local5, f44_local6 = Cac.GetItemLockState( f44_arg0, f44_local1, nil, true )
		if Engine.Inventory_GetItemTypeByReference( f44_local0 ) == Cac.InventoryItemType.Default and f44_local5 == Cac.ItemLockStatus.LevelNotReached then
			f44_local2 = true
		end
		local f44_local7 = f44_arg3 .. "_Camo"
		local f44_local8 = f44_arg3 .. "_Reticle"
		local f44_local9 = Cac.GetEquippedWeapon( f44_local7, 0, f44_arg1, f44_arg2 )
		if f44_local9 ~= Cac.NullWeaponNames[f44_local7] and Engine.TableLookupGetRowNum( CamoTable.File, CamoTable.Cols.Ref, f44_local9 ) == -1 then
			Cac.SelectEquippedWeapon( f44_local7, 0, Cac.NullWeaponNames[f44_local7], f44_arg1, f44_arg2 )
			f44_local3 = true
		end
		local f44_local10 = Cac.GetEquippedWeapon( f44_local8, 0, f44_arg1, f44_arg2 )
		if f44_local10 ~= Cac.NullWeaponNames[f44_local8] and Engine.TableLookupGetRowNum( ReticleTable.File, ReticleTable.Cols.Ref, f44_local10 ) == -1 then
			Cac.SelectEquippedWeapon( f44_local8, 0, Cac.NullWeaponNames[f44_local8], f44_arg1, f44_arg2 )
			f44_local3 = true
		end
	end
	if not f44_local1 or not f44_local2 and not Engine.IsGuidUnlocked( f44_arg0, f44_local1 ) then
		Cac.SelectEquippedWeapon( f44_arg3, 0, Cac.NullWeaponNames[f44_arg3], f44_arg1, f44_arg2 )
		f44_local3 = true
	end
	return f44_local3
end

LUI.InventoryUtils.UpdateLootOverflow = function ( f45_arg0 )
	local f45_local0 = Engine.Inventory_GetArmorySlotsUsed( f45_arg0 )
	local f45_local1 = LUI.InventoryUtils.GetNumArmorySlots( f45_arg0 )
	for f45_local2 = 1, LUI.InventoryUtils.MaxOverflowLoot, 1 do
		if f45_local1 <= f45_local0 then
			break
		elseif Engine.GetOverflowLootGuid( f45_arg0, f45_local2 - 1 ) ~= LUI.InventoryUtils.InvalidGuid then
			Engine.SetOverflowLootGuid( f45_arg0, f45_local2 - 1, LUI.InventoryUtils.InvalidGuid )
			f45_local0 = f45_local0 + 1
		end
	end
end

LUI.InventoryUtils.ValidateEquippedLootItems = function ( f46_arg0, f46_arg1 )
	LUI.InventoryUtils.UpdateLootOverflow( f46_arg0 )
	local f46_local0 = Cac.GetSelectedControllerIndex()
	Cac.SetSelectedControllerIndex( f46_arg0 )
	local f46_local1 = false
	local f46_local2 = Cac.GetCustomClassLoc()
	local f46_local3 = Cac.GetCustomClassCount( f46_local2 )
	for f46_local4 = 0, f46_local3 - 1, 1 do
		if f0_local3( f46_arg0, f46_local2, f46_local4, "Primary" ) then
			f46_local1 = true
		end
		if f0_local3( f46_arg0, f46_local2, f46_local4, "Secondary" ) then
			f46_local1 = true
		end
	end
	for f46_local11, f46_local12 in pairs( Cao.Types ) do
		if Cao.CostumeFieldIsGlobal( f46_local12 ) then
			local f46_local7 = Cao.GetGearGuid( f46_local12, Cao.GetGlobalCostumeField( f46_local12 ) )
			if f46_local7 and not Engine.IsGuidUnlocked( f46_arg0, f46_local7 ) then
				Cao.SetGlobalCostumeField( f46_local12, f0_local2( f46_local12 ) )
			end
		end
		for f46_local8 = 0, CollectionTable.MaxCollections - 1, 1 do
			local f46_local10 = Cao.GetGearGuid( f46_local12, Cao.GetPerCostumeField( f46_local12, f46_local8 ) )
			if f46_local10 and not Engine.IsGuidUnlocked( f46_arg0, f46_local10 ) then
				Cao.SetPerCostumeField( f46_local12, f0_local2( f46_local12 ), f46_local8 )
				if f46_arg1 then
					Cao.VLobbySaveCostume( f46_arg0, f46_local8, f46_local12, f0_local2( f46_local12 ) )
				end
			end
		end
	end
	if Engine.TableLookupGetRowNum( CallingCardTable.File, CallingCardTable.Cols.Ref, Cao.GetCallingCard( f46_arg0 ) ) == -1 then
		Cao.SetCallingCard( f46_arg0, 0 )
		Engine.ExecNow( "upload_playercard", f46_arg0 )
		f46_local1 = true
	end
	if f46_local1 then
		Engine.ExecNow( "uploadstats" )
	end
	if f46_local0 then
		Cac.SetSelectedControllerIndex( f46_local0 )
	else
		Cac.SetSelectedControllerIndex( Engine.GetFirstActiveController() )
	end
end

LUI.InventoryUtils.ValidateEquippedLootItemsForAll = function ( f47_arg0 )
	local f47_local0 = Engine.GetMaxControllerCount()
	for f47_local1 = 0, f47_local0 - 1, 1 do
		if Engine.HasActiveLocalClient( f47_local1 ) then
			LUI.InventoryUtils.ValidateEquippedLootItems( f47_local1, f47_arg0 )
		end
	end
end

LUI.InventoryUtils.ClearEquippedLootItem = function ( f48_arg0 )
	if f0_local1( f48_arg0.lootType ) then
		if f48_arg0.lootType == ItemTypes.Weapon then
			local f48_local0 = Cac.GetCustomClassLoc()
			local f48_local1 = Cac.GetCustomClassCount( f48_local0 )
			for f48_local2 = 0, f48_local1 - 1, 1 do
				if Cac.GetEquippedWeapon( "Primary", 0, f48_local0, f48_local2 ) == f48_arg0.lootName then
					Cac.SelectEquippedWeapon( "Primary", 0, Cac.NullWeaponName_Primary, f48_local0, f48_local2 )
				end
				if Cac.GetEquippedWeapon( "Secondary", 0, f48_local0, f48_local2 ) == f48_arg0.lootName then
					Cac.SelectEquippedWeapon( "Secondary", 0, Cac.NullWeaponName_Secondary, f48_local0, f48_local2 )
				end
			end
		elseif f48_arg0.lootType == ItemTypes.Costume then
			local f48_local0 = Cao.GetGearCategory( f48_arg0.guid )
			if Cao.CostumeFieldIsGlobal( f48_local0 ) then
				if Cao.GetGearGuid( f48_local0, Cao.GetGlobalCostumeField( f48_local0 ) ) == f48_arg0.guid then
					Cao.SetGlobalCostumeField( f48_local0, f0_local2( f48_local0 ) )
				end
			else
				for f48_local1 = 0, CollectionTable.MaxCollections - 1, 1 do
					if Cao.GetGearGuid( f48_local0, Cao.GetPerCostumeField( f48_local0, f48_local1 ) ) == f48_arg0.guid then
						Cao.SetPerCostumeField( f48_local0, f0_local2( f48_local0 ), f48_local1 )
					end
				end
			end
		end
	end
end

LUI.InventoryUtils.ProcessLootExpirationForPlayer = function ( f49_arg0 )
	local f49_local0 = {}
	local f49_local1 = {}
	local f49_local2 = Engine.Inventory_GetExpiredItemsWrapperIDs( f49_arg0 )
	for f49_local9, f49_local10 in pairs( f49_local2 ) do
		for f49_local6, f49_local7 in pairs( Engine.Inventory_GetExpiredItemsWrapperData( f49_arg0, f49_local10 ) ) do
			f49_local0[#f49_local0 + 1] = f49_local7
		end
	end
	f49_local3 = Cac.GetSelectedControllerIndex()
	Cac.SetSelectedControllerIndex( f49_arg0 )
	for f49_local10, f49_local13 in pairs( f49_local0 ) do
		local f49_local11 = LUI.InventoryUtils.GetLootData( f49_local13 )
		if f49_local11 ~= nil then
			f49_local1[#f49_local1 + 1] = f49_local13
			LUI.InventoryUtils.ClearEquippedLootItem( f49_local11 )
		end
	end
	if f49_local3 then
		Cac.SetSelectedControllerIndex( f49_local3 )
	else
		Cac.SetSelectedControllerIndex( Engine.GetFirstActiveController() )
	end
	for f49_local10, f49_local13 in pairs( f49_local2 ) do
		Engine.Inventory_AcknowledgeExpiredItemsWrapper( f49_arg0, f49_local13 )
	end
	return f49_local1
end

LUI.InventoryUtils.ProcessLootExpiration = function ()
	if Engine.IsZombiesMode() then
		return 
	end
	local f50_local0 = {}
	local f50_local1 = Engine.GetMaxControllerCount()
	for f50_local2 = 0, f50_local1 - 1, 1 do
		if Engine.HasActiveLocalClient( f50_local2 ) then
			for f50_local8, f50_local9 in pairs( LUI.InventoryUtils.ProcessLootExpirationForPlayer( f50_local2 ) ) do
				f50_local0[#f50_local0 + 1] = f50_local9
			end
		end
	end
	if #f50_local0 > 0 then
		LUI.FlowManager.RequestAddMenu( nil, "loot_expired_popup", false, false, false, {
			lootItems = f50_local0
		} )
	end
end

LUI.InventoryUtils.OpenEquipMenu = function ( f51_arg0, f51_arg1 )
	if f51_arg1.lootType == ItemTypes.Costume then
		Cac.NotifyVirtualLobby( "cao", 0 )
		LUI.FlowManager.RequestAddMenu( nil, "CaoEdit", true, f51_arg0, false, {
			equipGuid = Engine.GetRawItemGUID( f51_arg1.guid )
		} )
	elseif f51_arg1.lootType == ItemTypes.Weapon or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON then
		LUI.FlowManager.RequestAddMenu( nil, "CacMenu", true, f51_arg0, false, {
			equipCategory = f51_arg1.weaponCategory,
			equipName = f51_arg1.lootName
		} )
	elseif f51_arg1.lootType == ItemTypes.Playercard or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.TITLE and f51_arg1.cardIndex then
		LUI.FlowManager.RequestAddMenu( nil, "PlayercardMenu", true, f51_arg0, false, {
			equipCardIndex = f51_arg1.cardIndex
		} )
	elseif f51_arg1.lootType == ItemTypes.Attachment or f51_arg1.lootType == ItemTypes.Reticle or f51_arg1.lootType == ItemTypes.Camo or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.PERK or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.KILLSTREAK or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.KILLSTREAK or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.KILLSTREAK then
		LUI.FlowManager.RequestAddMenu( nil, "CacMenu", true, f51_arg0, false )
	elseif (f51_arg1.lootType == ItemTypes.Emblem or f51_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.ICON) and Engine.EmblemsEnabled() and Engine.SplitscreenPlayerCount() < 2 then
		LUI.FlowManager.RequestAddMenu( nil, "EmblemsMenu", true, f51_arg0, false )
	end
end

LUI.RarityBkg.Update = function ( f52_arg0, f52_arg1 )
	if f52_arg0 then
		local f52_local0 = "default"
		if f52_arg1 and f52_arg1.lootRarity and f52_arg0.lastRarity ~= f52_arg1.lootRarity then
			local f52_local1 = Cac.RarityData[f52_arg1.lootRarity]
			local f52_local2 = f52_local1.LargeMaterial
			local f52_local3, f52_local4 = GetMaterialDimensions( f52_local2 )
			f52_arg0:registerAnimationState( "rarity", {
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = false,
				material = f52_local2,
				color = f52_local1.Color,
				height = f52_local4,
				alpha = f52_local1.Color.a or 1
			} )
			f52_arg0:setupTiles( f52_local3 )
			f52_arg0:setTileVertically( false )
			f52_arg0:setTileHorizontally( true )
		end
		f52_arg0.lastRarity = f52_arg1 and f52_arg1.lootRarity
		if f52_arg0.lastRarity ~= nil then
			f52_local0 = "rarity"
		end
		f52_arg0:animateToState( f52_local0 )
	end
end

LUI.InventoryTitle.UpdateName = function ( f53_arg0, f53_arg1 )
	if f53_arg0 then
		local f53_local0 = ""
		local f53_local1 = 1
		if f53_arg1 then
			local f53_local2 = Engine.GetDvarInt( "scr_loot_show_guids" )
			f53_local0 = f53_arg1.name
			if f53_local2 and f53_local2 > 0 then
				if f53_local2 == 1 and f53_arg1.guid then
					f53_local0 = f53_arg1.guid
				end
				if f53_local2 == 2 and f53_arg1.imageDebug then
					f53_local0 = f53_arg1.imageDebug
				end
				if f53_local2 == 3 and f53_arg1.nameDebug then
					f53_local0 = f53_arg1.nameDebug
				end
			end
			if f53_arg0.style ~= LUI.InventoryTitle.Style.CacSelectWeaponCard then
				f53_local1 = f53_arg1.lootRarity
			end
		end
		local f53_local2 = Cac.RarityData[f53_local1].TextColor
		local f53_local3 = Cac.RarityData[f53_local1].GlowColor
		f53_arg0:setRGB( f53_local2.r, f53_local2.g, f53_local2.b )
		f53_arg0:setGlow( f53_local3, 0.25, 0.25 )
		f53_arg0:setText( f53_local0 )
	end
end

LUI.InventoryTitle.UpdateNameSubtitle = function ( f54_arg0, f54_arg1, f54_arg2 )
	LUI.InventoryTitle.UpdateName( f54_arg0, f54_arg2 )
	if f54_arg1 then
		local f54_local0 = ""
		if f54_arg2 then
			local f54_local1 = Cac.RarityData[f54_arg2.lootRarity]
			local f54_local2 = f54_local1.TextColor
			if f54_arg2.lootType == ItemTypes.SupplyDrop and f54_arg2.origin == LUI.LootOrigin.MTX then
				if f54_arg2.quantity and f54_arg2.quantity > 1 then
					f54_local0 = Engine.Localize( "MPUI_X_N", f54_arg2.quantity )
				end
			else
				f54_local0 = f54_local1.Label
			end
			f54_arg1:setRGB( f54_local2.r, f54_local2.g, f54_local2.b )
		end
		f54_arg1:setText( f54_local0 )
	end
end

LUI.InventoryImageContainer.AnimateToState = function ( f55_arg0, f55_arg1, f55_arg2, f55_arg3, f55_arg4, f55_arg5 )
	local f55_local0 = f55_arg1
	local f55_local1 = LUI.InventoryImageContainer.StateHandlers[f55_arg1]
	if f55_local1 then
		if f55_arg0.lastAnimationState ~= f55_arg1 then
			f55_local1( f55_arg0, f55_arg0.size, f55_arg0.topAnchor, f55_arg0.top, f55_arg0.rightAnchor, f55_arg0.right )
		end
		f55_local0 = "default"
	end
	f55_arg0.lastAnimationState = f55_arg1
	LUI.UIElement.animateToState( f55_arg0, f55_local0, f55_arg2, f55_arg3, f55_arg4, f55_arg5 )
end

LUI.InventoryImageContainer.ImageLayerAnimateToState = function ( f56_arg0, f56_arg1, f56_arg2, f56_arg3, f56_arg4, f56_arg5 )
	local f56_local0 = f56_arg1
	local f56_local1 = f56_arg0:getParent()
	if f56_local1 then
		local f56_local2 = LUI.InventoryImageContainer.ImageLayerStateHandlers[f56_arg1]
		if f56_local2 then
			if f56_arg0.lastAnimationState ~= f56_arg1 then
				f56_local2( f56_arg0, f56_local1.size, f56_local1.topAnchor, f56_local1.top, f56_local1.rightAnchor, f56_local1.right )
			end
			f56_local0 = "default"
		end
		f56_arg0.lastAnimationState = f56_arg1
		LUI.UIElement.animateToState( f56_arg0, f56_local0, f56_arg2, f56_arg3, f56_arg4, f56_arg5 )
	end
end

LUI.InventoryImageContainer.IconLayerAnimateToState = function ( f57_arg0, f57_arg1, f57_arg2, f57_arg3, f57_arg4, f57_arg5 )
	local f57_local0 = f57_arg1
	local f57_local1 = f57_arg0:getParent()
	if f57_local1 then
		local f57_local2 = LUI.InventoryImageContainer.IconLayerStateHandlers[f57_arg1]
		if f57_local2 then
			if f57_arg0.lastAnimationState ~= f57_arg1 then
				f57_local2( f57_arg0, f57_local1.size, f57_local1.topAnchor, f57_local1.top, f57_local1.rightAnchor, f57_local1.right )
			end
			f57_local0 = "default"
		end
		f57_arg0.lastAnimationState = f57_arg1
		LUI.UIElement.animateToState( f57_arg0, f57_local0, f57_arg2, f57_arg3, f57_arg4, f57_arg5 )
	end
end

LUI.InventoryImageContainer.Update = function ( f58_arg0, f58_arg1 )
	local f58_local0 = "default"
	local f58_local1 = "default"
	local f58_local2 = f58_arg0.imageStyle == LUI.InventoryImage.Style.ItemPanel
	if f58_arg1 then
		f58_local0 = "square"
		if f58_arg0.imageStyle == LUI.InventoryImage.Style.Fill then
			f58_local0 = "fill"
		elseif f58_arg0.imageStyle == LUI.InventoryImage.Style.CacLayoutElement then
			f58_local0 = "square"
		elseif f58_arg1.lootType == ItemTypes.SupplyDrop then
			f58_local0 = "supply_drop"
		elseif f58_arg1.lootType == ItemTypes.Costume and f58_local2 then
			if f58_arg1.gearSet and f58_arg1.gearSet ~= "" then
				f58_local0 = "gearset"
			else
				f58_local0 = "panel_costume"
			end
		elseif f58_arg1.lootType == ItemTypes.Reinforcement or f58_arg1.lootType == ItemTypes.Feature then
			if f58_local2 then
				f58_local0 = "panel_4x2"
				f58_local1 = "panel_4x2"
			else
				f58_local0 = "landscape"
			end
		elseif f58_arg1.lootType == ItemTypes.Playercard or f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.TITLE then
			f58_local0 = "landscape"
		elseif f58_arg1.lootType == ItemTypes.Reticle or f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE then
			f58_local0 = "square"
		elseif f58_arg1.lootType == ItemTypes.Camo or f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO then
			f58_local0 = "square"
		elseif f58_arg1.lootType == ItemTypes.Attachment or f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT then
			f58_local0 = "square"
		elseif f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.PERK or f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.KILLSTREAK then
			f58_local0 = "square"
		elseif f58_arg1.lootType == ItemTypes.Emblem or f58_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.ICON then
			f58_local0 = "square"
		elseif f58_arg1.lootType == ItemTypes.Weapon then
			f58_local0 = "landscape"
		end
	end
	f58_arg0:animateToState( f58_local0 )
	f58_arg0.imageLayer:animateToState( "default" )
	f58_arg0.iconLayer:animateToState( f58_local1 )
	LUI.InventoryImage.Update( f58_arg0, f58_arg1 )
	LUI.InventoryEmblemImage.Update( f58_arg0, f58_arg1 )
	LUI.InventoryLockedIcon.Update( f58_arg0, f58_arg1 )
	LUI.InventoryNewSticker.Update( f58_arg0, f58_arg1 )
	LUI.InventoryRestrictedIcon.Update( f58_arg0, f58_arg1 )
end

LUI.InventoryImage.Update = function ( f59_arg0, f59_arg1 )
	local f59_local0 = "default"
	local f59_local1 = f59_arg0.image
	local f59_local2 = nil
	if f59_local1 then
		if f59_arg1 then
			local f59_local3
			if f59_arg1.lootType ~= ItemTypes.Emblem and f59_arg1.unlockType ~= LUI.InventoryUtils.UnlockTypes.ICON then
				f59_local3 = false
			else
				f59_local3 = true
			end
			f59_local2 = f59_arg1.image
			if not f59_local3 then
				f59_local0 = "visible"
				if IsLocked( f59_arg1 ) or IsRestricted( f59_arg1 ) then
					f59_local0 = "faded"
				end
			end
			if not f59_arg1.image then
				f59_local0 = "default"
			end
		end
		if f59_local2 then
			f59_local1:setImage( f59_local2 )
			Engine.CacheMaterial( f59_local2 )
		end
		f59_local1:animateToState( f59_local0 )
	end
end

LUI.InventoryEmblemImage.Update = function ( f60_arg0, f60_arg1 )
	local f60_local0 = "default"
	local f60_local1 = f60_arg0.emblem
	local f60_local2 = nil
	if f60_local1 then
		if f60_arg1 then
			local f60_local3
			if f60_arg1.lootType ~= ItemTypes.Emblem and f60_arg1.unlockType ~= LUI.InventoryUtils.UnlockTypes.ICON then
				f60_local3 = false
			else
				f60_local3 = true
			end
			if f60_local3 then
				f60_local0 = "visible"
				f60_local2 = f60_arg1.emblem
				if IsLocked( f60_arg1 ) or IsRestricted( f60_arg1 ) then
					f60_local0 = "faded"
				end
			end
		end
		if f60_local2 then
			f60_local1:setImage( f60_local2 )
		end
		f60_local1:animateToState( f60_local0 )
	end
end

LUI.WeaponCamoIcon.Update = function ( f61_arg0, f61_arg1 )
	if f61_arg0 then
		if f61_arg1 then
			f61_arg0:registerAnimationState( "visible", {
				alpha = 1,
				material = f61_arg1
			} )
			f61_arg0:animateToState( "visible" )
		else
			f61_arg0:animateToState( "default" )
		end
	end
end

LUI.WeaponReticleIcon.Update = function ( f62_arg0, f62_arg1 )
	if f62_arg0 then
		if f62_arg1 then
			f62_arg0:registerAnimationState( "visible", {
				alpha = 1,
				material = f62_arg1
			} )
			f62_arg0:animateToState( "visible" )
		else
			f62_arg0:animateToState( "default" )
		end
	end
end

LUI.InventoryLockedIcon.Update = function ( f63_arg0, f63_arg1 )
	local f63_local0 = f63_arg0 and f63_arg0.lockedIcon
	if f63_local0 and f63_arg1 then
		local f63_local1 = "default"
		if IsLocked( f63_arg1 ) then
			local f63_local2 = GetLockIcon( f63_arg1 )
			f63_local0:setImage( f63_local2 )
			Engine.CacheMaterial( f63_local2 )
			if f63_arg1.lockStatus == Cac.ItemLockStatus.DlcRequired and f63_arg1.dlcRequirement then
				f63_local1 = "dlc_locked"
			else
				f63_local1 = "locked"
			end
		end
		f63_local0:animateToState( f63_local1 )
	end
end

LUI.InventoryRestrictedIcon.Update = function ( f64_arg0, f64_arg1 )
	local f64_local0 = f64_arg0 and f64_arg0.restrictedIcon
	if f64_local0 and f64_arg1 then
		if IsRestricted( f64_arg1 ) then
			local f64_local1 = GetRestrictedIcon( f64_arg1 )
			f64_local0:setImage( f64_local1 )
			Engine.CacheMaterial( f64_local1 )
			f64_local0:animateToState( "visible" )
		else
			f64_local0:animateToState( "default" )
		end
	end
end

LUI.InventoryNewSticker.Clear = function ( f65_arg0, f65_arg1 )
	if f65_arg0 and f65_arg0.newSticker and f65_arg1 and IsNew( f65_arg1 ) then
		LUI.InventoryUtils.SetNewStickerState( Cac.GetSelectedControllerIndex(), f65_arg1.unlockTableRef, f65_arg1.weaponCategory, false )
		f65_arg1.isNew = LUI.InventoryUtils.GetItemNewStickerState( f65_arg1.unlockTableRef )
		LUI.InventoryImageContainer.Update( f65_arg0, f65_arg1 )
	end
end

LUI.InventoryNewSticker.Update = function ( f66_arg0, f66_arg1 )
	local f66_local0 = f66_arg0 and f66_arg0.newSticker
	if f66_local0 and f66_arg1 then
		local f66_local1 = IsNew( f66_arg1 )
		if not f66_local1 and f66_local0.style == LUI.InventoryNewSticker.Style.CacSelectWeaponCard then
			local f66_local2 = Cac.GetWeaponIterator( {
				Cac.Weapons.Primary,
				Cac.Weapons.Secondary
			}, false, true, Cac.GetWeaponNameFromLootName( f66_arg1.lootName ) )
			while f66_local2:GetWeaponName() ~= nil do
				if LUI.InventoryUtils.GetItemNewStickerState( f66_local2:GetWeaponName() ) then
					f66_local1 = true
					break
				end
				f66_local2:Advance()
			end
		end
		if f66_local1 then
			local f66_local2 = GetNewStickerIcon( f66_arg1 )
			f66_local0:setImage( f66_local2 )
			Engine.CacheMaterial( f66_local2 )
			f66_local0:animateToState( "visible" )
		else
			f66_local0:animateToState( "default" )
		end
	end
end

LUI.LootDetailsStat.Update = function ( f67_arg0, f67_arg1 )
	local f67_local0 = f67_arg1.selfVal
	if f67_local0 < 0 then
		f67_local0 = 0
	end
	f67_arg0.valueText:setText( f67_local0 )
	local f67_local1 = "default"
	if f67_arg1.selfVal ~= f67_arg1.compareVal then
		f67_local1 = "highlighted"
	end
	f67_arg0.nameText:animateToState( f67_local1 )
	f67_arg0.valueText:animateToState( f67_local1 )
	local f67_local2 = f67_arg0.bubbleHolder.foregroundLayer
	local f67_local3 = f67_arg0.bubbleHolder.differenceLayer
	f67_local2:registerAnimationState( "move", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true,
		material = RegisterMaterial( "s1_weapon_stat_dividers_white" ),
		color = Colors.white,
		alpha = 1,
		right = DetailsStatBubbleStride * f67_arg1.compareVal
	} )
	f67_local2:animateToState( "move", 0 )
	local f67_local4 = f67_arg1.compareVal < f67_arg1.selfVal
	local f67_local5 = nil
	local f67_local6 = {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true,
		material = RegisterMaterial( "s1_weapon_stat_dividers_white" ),
		alpha = 1,
		left = 0,
		right = 0
	}
	local f67_local7 = f67_arg1.selfVal - f67_arg1.compareVal
	if f67_local4 then
		f67_local6.left = DetailsStatBubbleStride * f67_arg1.compareVal
		if f67_arg1.compareVal + f67_local7 > NumStatBubbles then
			f67_local7 = NumStatBubbles - f67_arg1.compareVal
		end
		f67_local6.right = f67_local6.left + DetailsStatBubbleStride * f67_local7
		f67_local5 = "gain"
	else
		f67_local6.right = DetailsStatBubbleStride * f67_arg1.compareVal
		if f67_arg1.compareVal + f67_local7 < 0 then
			f67_local7 = 0 - f67_arg1.compareVal
		end
		f67_local6.left = f67_local6.right + DetailsStatBubbleStride * f67_local7
		f67_local5 = "loss"
	end
	f67_local3:registerAnimationState( "move", f67_local6 )
	local f67_local8 = MBh.AnimateSequence( {
		{
			f67_local5,
			0
		},
		{
			"move",
			0
		}
	} )
	f67_local8( f67_local3 )
	LUI.InventoryStatArrow.Update( f67_arg0.arrow, f67_local0 ~= f67_arg1.compareVal, f67_arg1.compareVal < f67_local0 )
	local f67_local9 = ""
	local f67_local10 = f67_local0 - f67_arg1.compareVal
	if f67_local10 ~= 0 then
		f67_local9 = math.abs( f67_local10 )
		local f67_local11 = "gain"
		if f67_local10 < 0 then
			f67_local11 = "loss"
		end
		f67_arg0.deltaText:animateToState( f67_local11 )
	end
	f67_arg0.deltaText:setText( f67_local9 )
end

LUI.LootDetailsPanel.UpdateFocusable = function ( f68_arg0, f68_arg1 )
	if not f68_arg0.isFocusablePanel then
		return 
	end
	local f68_local0 = f68_arg0.isOnScreen and f68_arg1 ~= nil
	if f68_local0 then
		f68_arg0:makeFocusable()
	else
		if f68_arg0:isInFocus() then
			f68_arg0:processEvent( {
				name = "lose_focus"
			} )
		end
		f68_arg0:makeNotFocusable()
	end
	f68_arg0:setHandleMouseButton( f68_local0 )
end

LUI.LootDetailsPanel.Update = function ( f69_arg0, f69_arg1 )
	f69_arg0.lootData = f69_arg1
	LUI.RarityBkg.Update( f69_arg0.rarityBkg, f69_arg1 )
	LUI.InventoryTitle.UpdateNameSubtitle( f69_arg0.nameText, f69_arg0.subtitleText, f69_arg1 )
	if f69_arg0.expiration then
		LUI.InventoryExpiration.Update( f69_arg0.expiration, f69_arg1 )
	end
	LUI.InventoryImageContainer.Update( f69_arg0.imageContainer, f69_arg1 )
	local f69_local0 = ""
	local f69_local1 = ""
	local f69_local2 = "default"
	local f69_local3 = "default"
	local f69_local4 = "default"
	local f69_local5 = "default"
	local f69_local6 = "default"
	local f69_local7 = "default"
	local f69_local8 = "default"
	local f69_local9 = "default"
	local f69_local10 = 0
	local f69_local11 = false
	if f69_arg1 then
		if f69_arg1.guid and f69_arg1.lootType ~= ItemTypes.SupplyDrop and not LUI.InventoryUtils.ItemRequiresArmorySlot( f69_arg1.guid ) then
			f69_local0 = Engine.Localize( "@LUA_MENU_CANNOT_REDEEM_ITEM" )
		end
		f69_local1 = f69_arg1.desc
		f69_local10 = 1
		f69_local11 = f69_arg1.isOverflow
		if f69_arg1.lootType == ItemTypes.Reinforcement or f69_arg1.lootType == ItemTypes.Feature or f69_arg1.lootType == ItemTypes.Reticle or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE then
			f69_local2 = "collapsed"
		elseif f69_arg1.lootType == ItemTypes.Weapon or f69_arg1.lootType == ItemTypes.Attachment or f69_arg1.lootType == ItemTypes.Camo or f69_arg1.lootType == ItemTypes.Playercard or f69_arg1.lootType == ItemTypes.Emblem or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.PERK or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.KILLSTREAK or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.TITLE or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.ICON or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.FEATURE then
			local f69_local12 = false
			local f69_local13 = false
			local f69_local14 = false
			local f69_local15 = false
			local f69_local16 = false
			if f69_arg1.lootType == ItemTypes.Camo or f69_arg1.lootType == ItemTypes.Playercard or f69_arg1.lootType == ItemTypes.Emblem or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.PERK or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.KILLSTREAK or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.TITLE or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.ICON or f69_arg1.unlockType == LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO then
				f69_local14 = true
				f69_local15 = true
			end
			if IsLocked( f69_arg1 ) and f69_arg0.style ~= LUI.LootDetailsPanel.Style.CoDPointStorePanel then
				if f69_arg1.lockStatus == Cac.ItemLockStatus.DlcRequired then
					f69_local16 = true
				elseif f69_arg1.lockStatus == Cac.ItemLockStatus.LevelNotReached or f69_arg1.lockStatus == Cac.ItemLockStatus.PrestigeNotReached then
					f69_local12 = true
				elseif f69_arg1.lockStatus == Cac.ItemLockStatus.ChallengeNotCompleted then
					f69_local13 = true
					f69_local15 = false
				elseif f69_arg1.lockStatus ~= Cac.ItemLockStatus.RequiredItemNotPresent then
					f69_local14 = true
				end
			elseif not f69_local14 then
				if f69_arg1.statsData ~= nil then
					f69_local14 = f69_arg1.hideStats
				else
					f69_local14 = true
				end
			end
			if f69_local16 then
				f69_local3 = "visible"
				f69_local4 = "dlc"
				local f69_local17 = f69_arg1.dlcRequirement or 0
				f69_arg0.requirementImage:setImage( RegisterMaterial( "dlc_inventory_lock_status_icon" ) )
			elseif f69_local12 then
				f69_local3 = "visible"
				f69_local4 = "rank"
				f69_arg0.requirementImage:setImage( RegisterMaterial( Rank.GetRankIcon( f69_arg1.rankRequirement or 0, f69_arg1.prestigeRequirement or 0 ) ) )
			elseif f69_local13 then
				f69_local3 = "visible"
				f69_local5 = "visible"
				if f69_arg1.challengeRequirement and f69_arg1.challengeData then
					local f69_local17 = Engine.TableLookupGetRowNum( AllChallengesTable.File, AllChallengesTable.Cols.Ref, f69_arg1.challengeRequirement )
					local f69_local18 = f69_arg1.challengeData
					local f69_local19 = f69_local18.Progress
					local f69_local20 = GetChallengeTargetByRow( f69_local17, f69_arg1.challengeTier or f69_local18.ActiveTier )
					f69_arg0.challengeRequirement:processEvent( {
						name = "progress_refresh",
						ignoreAnimationDuration = true,
						min = 0,
						max = f69_local20,
						newValues = {
							f69_local19
						}
					} )
					f69_arg0.challengeRequirementText:setText( Engine.Localize( "MENU_N_OF_N", f69_local19, f69_local20 ) )
				end
			elseif f69_local14 then
				f69_local3 = "visible"
				if f69_local15 and f69_arg1.challengeData ~= nil then
					f69_local9 = "visible"
					f69_arg0.challengeCompletedName:setText( f69_arg1.challengeData.Name )
					f69_arg0.challengeCompletedDesc:setText( f69_arg1.challengeData.Desc )
				elseif not f69_local15 then
					f69_local6 = "visible"
				end
			else
				f69_local7 = "visible"
				local f69_local17 = f69_arg0.statsList:getFirstChild()
				while f69_local17 do
					LUI.LootDetailsStat.Update( f69_local17, f69_arg1.statsData[f69_local17.statIdx] )
					f69_local17 = f69_local17:getNextSibling()
				end
			end
		elseif f69_arg1.lootType == ItemTypes.SupplyDrop and f69_arg0.style ~= LUI.LootDetailsPanel.Style.CoDPointStorePanel then
			f69_local8 = "supplydrop"
			if f69_arg1.isOverflow then
				f69_local1 = Engine.Localize( "@LUA_MENU_SUPPLY_DROP_FULL_INFO" )
				f69_local8 = "supply_drop_full"
			else
				f69_local1 = Engine.Localize( "@LUA_MENU_OPEN_LOOT_HINT", Engine.Localize( CoD.UsingController() and ButtonMap.button_action.string or ButtonMap.button_action.keyboard_mouse_string ) )
			end
		end
		if IsLocked( f69_arg1 ) and f69_arg0.style ~= LUI.LootDetailsPanel.Style.CoDPointStorePanel then
			f69_local1 = f69_arg1.unlockMessage
		end
		if Engine.IsCurrentGen() and f69_arg1.lootRarity == 7 then
			f69_local8 = "item_missing"
		end
	end
	if f69_arg0.statImagesContainer then
		LUI.InventoryStatImagesContainer.Update( f69_arg0.statImagesContainer, f69_arg1, true )
	end
	local f69_local12 = "default"
	if f69_arg1 and f69_arg1.requiredAttachment and not IsLocked( f69_arg1 ) then
		f69_arg0.requiredAttachmentIcon:setImage( RegisterMaterial( Engine.TableLookup( AttachmentTable.File, AttachmentTable.Cols.Ref, f69_arg1.requiredAttachment, AttachmentTable.Cols.Image ) ) )
		f69_local12 = "visible"
	end
	f69_arg0.requiredAttachmentHolder:animateToState( f69_local12 )
	if f69_arg0.overflowBorder then
		local f69_local13 = {
			name = "updateBorderColor",
			red = Colors.s1.text_conflict_unfocused.r,
			green = Colors.s1.text_conflict_unfocused.g,
			blue = Colors.s1.text_conflict_unfocused.b
		}
		local f69_local14
		if f69_local11 then
			f69_local14 = 0.8
			if not f69_local14 then
			
			else
				f69_local13.alpha = f69_local14
				f69_arg0.overflowBorder:processEvent( f69_local13 )
			end
		end
		f69_local14 = 0
	end
	if f69_arg0.characterGearSetWidget then
		LUI.CharacterGearSetWidget.UpdateGearSet( f69_arg0.characterGearSetWidget, f69_arg1 )
	end
	f69_arg0.redeemableText:setText( f69_local0 )
	f69_arg0.descText:setText( f69_local1 )
	f69_arg0.statsContainer:animateToState( f69_local2 )
	f69_arg0.requirementContainer:animateToState( f69_local3 )
	f69_arg0.requirementImage:animateToState( f69_local4 )
	f69_arg0.challengeRequirement:animateToState( f69_local5 )
	f69_arg0.statsDisabled:animateToState( f69_local6 )
	f69_arg0.challengeCompleted:animateToState( f69_local9 )
	f69_arg0.statsList:animateToState( f69_local7 )
	f69_arg0.descText:animateToState( f69_local8 )
	f69_arg0.backgroundPanel:setAlpha( f69_local10 )
	LUI.LootDetailsPanel.UpdateFocusable( f69_arg0, f69_arg1 )
end

function WeaponVsAttachmentDetailsUpdate( f70_arg0, f70_arg1 )
	LUI.LootDetailsPanel.Update( f70_arg0, LUI.InventoryUtils.GetLootData( nil, ItemTypes.Attachment, f70_arg1.attachmentData ) )
end

function WeaponDetailsUpdate( f71_arg0, f71_arg1 )
	LUI.LootDetailsPanel.Update( f71_arg0, LUI.InventoryUtils.GetLootData( f71_arg1.guid ) )
end

function CamoDetailsUpdate( f72_arg0, f72_arg1 )
	LUI.LootDetailsPanel.Update( f72_arg0, LUI.InventoryUtils.GetLootData( nil, ItemTypes.Camo, f72_arg1.camoData ) )
end

LUI.InventoryStatArrow.Update = function ( f73_arg0, f73_arg1, f73_arg2 )
	local f73_local0 = "default"
	if f73_arg1 then
		if f73_arg2 then
			f73_local0 = "up"
		else
			f73_local0 = "down"
		end
	end
	f73_arg0:animateToState( f73_local0 )
end

LUI.InventoryStat.Update = function ( f74_arg0, f74_arg1, f74_arg2, f74_arg3 )
	CoD.SetMaterial( f74_arg0.icon, LUI.CacDataProvider.WeaponStatIcon( f74_arg1 ) )
	LUI.InventoryStatArrow.Update( f74_arg0.arrow, f74_arg2, f74_arg3 )
end

LUI.InventoryCard.StatsComparer = function ( f75_arg0, f75_arg1 )
	if f75_arg0.isGain ~= f75_arg1.isGain then
		return f75_arg0.isGain and not f75_arg1.isGain
	else
		return string.lower( f75_arg0.statName ) < string.lower( f75_arg1.statName )
	end
end

LUI.InventoryStatImagesContainer.Update = function ( f76_arg0, f76_arg1, f76_arg2 )
	if f76_arg0 then
		local f76_local0 = {}
		f76_arg0:closeChildren()
		if f76_arg1 then
			if f76_arg1.statsData then
				local f76_local1 = f76_arg1.statsData
				for f76_local2 = 1, #f76_arg1.statsData, 1 do
					local f76_local5 = f76_local1[f76_local2]
					local f76_local6 = f76_local5.selfVal - f76_local5.compareVal
					if f76_local6 ~= 0 then
						local f76_local7 = {
							statName = f76_local5.name,
							isGain = f76_local6 > 0
						}
						for f76_local8 = 1, math.abs( f76_local6 ), 1 do
							local f76_local11 = f76_local8
							f76_local0[#f76_local0 + 1] = f76_local7
						end
					end
				end
				table.sort( f76_local0, LUI.InventoryCard.StatsComparer )
				while f76_arg0:getNumChildren() < #f76_local0 do
					f76_arg0:addElement( LUI.InventoryStat.new( f76_arg0.statsStyle, f76_arg0:getNumChildren() + 1 ) )
				end
				local f76_local2 = f76_arg0:getFirstChild()
				for f76_local3 = 1, #f76_local0, 1 do
					local f76_local6 = f76_local0[f76_local3]
					LUI.InventoryStat.Update( f76_local2, f76_local6.statName, true, f76_local6.isGain )
					f76_local2 = f76_local2:getNextSibling()
				end
			end
			if f76_arg1.restrictions then
				for f76_local4, f76_local12 in pairs( f76_arg1.restrictions ) do
					if f76_local12.isRestricted then
						local f76_local5 = LUI.InventoryStat.new( f76_arg0.statsStyle, f76_arg0:getNumChildren() + 1 )
						f76_arg0:addElement( f76_local5 )
						LUI.InventoryStat.Update( f76_local5, f76_local12.name, false, false )
					end
				end
			end
		end
	end
end

function InventoryCardLoadoutDataRefresh( f77_arg0, f77_arg1 )
	local f77_local0 = LUI.InventoryUtils.GetLootData( f77_arg1.guid )
	if f77_local0 and f77_arg1.weaponData then
		f77_local0.isDuplicate = f77_arg1.weaponData.isDuplicate
		f77_local0.isEquipped = f77_arg1.weaponData.isEquipped
		f77_local0.isRestricted = f77_arg1.weaponData.isRestricted
	end
	LUI.InventoryCard.SetData( f77_arg0, f77_local0 )
end

LUI.InventoryCard.SetData = function ( f78_arg0, f78_arg1 )
	f78_arg0.lootData = f78_arg1
	LUI.InventoryCard.UpdateCardDimensions( f78_arg0, f78_arg1 )
	LUI.RarityBkg.Update( f78_arg0.rarityBkg, f78_arg1 )
	LUI.InventoryImageContainer.Update( f78_arg0.imageContainer, f78_arg1 )
	LUI.InventoryStatImagesContainer.Update( f78_arg0.statImagesContainer, f78_arg1 )
	if f78_arg0.expiration then
		LUI.InventoryExpiration.Update( f78_arg0.expiration, f78_arg1 )
	end
	if f78_arg1 then
		LUI.WeaponCamoIcon.Update( f78_arg0.camoIcon, f78_arg1.camoImage )
		LUI.WeaponReticleIcon.Update( f78_arg0.reticleIcon, f78_arg1.reticleImage )
	end
	LUI.InventoryTitle.UpdateNameSubtitle( f78_arg0.nameText, f78_arg0.subtitleText, f78_arg1 )
	if f78_arg0.equippedIndicator then
		local f78_local0 = "default"
		if f78_arg1 then
			if f78_arg1.isDuplicate then
				f78_local0 = "disabled"
			elseif f78_arg1.isEquipped then
				f78_local0 = "visible"
			end
		end
		f78_arg0.equippedIndicator:animateToState( f78_local0 )
	end
	if f78_arg0.characterGearSetWidget then
		LUI.CharacterGearSetWidget.UpdateGearSet( f78_arg0.characterGearSetWidget, f78_arg1 )
	end
end

LUI.InventoryCard.UpdateCardDimensions = function ( f79_arg0, f79_arg1 )
	local f79_local0 = nil
	if f79_arg0.characterGearSetWidget then
		local f79_local1 = "default"
		if f79_arg1.gearSet ~= nil and f79_arg1.gearSet ~= "" then
			f79_local1 = "gear_set"
		end
		f79_local0 = LUI.InventoryCard.StateHandlers[f79_local1]
		if f79_local0 then
			f79_local0( f79_arg0 )
		end
		f79_arg0:animateToState( "default" )
	end
end

LUI.InventoryCard.SetTitleVisibility = function ( f80_arg0, f80_arg1 )
	if f80_arg0.nameText then
		local f80_local0 = f80_arg0.nameText
		local f80_local1 = f80_local0
		f80_local0 = f80_local0.animateToState
		local f80_local2
		if f80_arg1 then
			f80_local2 = "default"
			if not f80_local2 then
			
			else
				f80_local0( f80_local1, f80_local2 )
			end
		end
		f80_local2 = "hidden"
	end
end

LUI.InventoryCard.SetSubtitleVisibility = function ( f81_arg0, f81_arg1 )
	if f81_arg0.subtitleText then
		local f81_local0 = f81_arg0.subtitleText
		local f81_local1 = f81_local0
		f81_local0 = f81_local0.animateToState
		local f81_local2
		if f81_arg1 then
			f81_local2 = "default"
			if not f81_local2 then
			
			else
				f81_local0( f81_local1, f81_local2 )
			end
		end
		f81_local2 = "hidden"
	end
end

LUI.InventoryExpiration.Update = function ( f82_arg0, f82_arg1 )
	local f82_local0 = "default"
	local f82_local1, f82_local2, f82_local3 = nil
	if f82_arg1 then
		f82_local1 = f82_arg1.expirationType
		f82_local2 = f82_arg1.expiryDuration
		f82_local3 = f82_arg1.expireDateTime
	end
	if f82_local1 ~= nil then
		local f82_local4 = ""
		if f82_local1 == LUI.InventoryUtils.ExpirationType.UsageDuration or f82_local1 == LUI.InventoryUtils.ExpirationType.RentalDuration then
			f82_local2 = tonumber( f82_local2 )
			if f82_local2 and f82_local2 > 0 then
				f82_local4 = Engine.FormatTimeDaysHoursMinutesSecondsTight( f82_local2 )
			end
		elseif f82_local1 == LUI.InventoryUtils.ExpirationType.DateTime then
			f82_local3 = tonumber( f82_local3 )
			if f82_local3 and f82_local3 > 0 then
				f82_local4 = Engine.GetFormattedDateTime( f82_local3, true )
			end
		end
		if f82_local4 ~= "" then
			f82_local0 = "visible"
			f82_arg0.text:setText( f82_local4 )
		end
	end
	f82_arg0:animateToState( f82_local0 )
end

LUI.RarityBkg.new = function ( f83_arg0, f83_arg1 )
	local f83_local0 = f83_arg1 or f83_arg0
	local self = LUI.UIElement.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true
	} )
	self:setUseStencil( true )
	
	local rarityBkg = LUI.UIImage.new()
	rarityBkg:registerAnimationState( "default", {
		alpha = 0
	} )
	rarityBkg:animateToState( "default" )
	self:addElement( rarityBkg )
	f83_local0.rarityBkg = rarityBkg
	
	f83_arg0:addElement( self )
	return self
end

LUI.InventoryExpiration.new = function ( f84_arg0, f84_arg1, f84_arg2, f84_arg3 )
	local f84_local0 = f84_arg3 or f84_arg2
	local f84_local1 = nil
	if f84_arg0 == LUI.InventoryExpiration.Style.OperatorCard then
		f84_local1 = {
			leftAnchor = true,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = true,
			bottom = -8,
			height = f84_arg1.Height,
			alignment = LUI.HorizontalAlignment.Center,
			font = f84_arg1.Font,
			color = Colors.white,
			alpha = 1
		}
	else
		f84_local1 = {
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = false,
			top = 8,
			right = -8,
			height = f84_arg1.Height,
			alignment = LUI.HorizontalAlignment.Right,
			font = f84_arg1.Font,
			color = Colors.white,
			alpha = 1
		}
	end
	local expiration = LUI.UIElement.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 0
	} )
	expiration:registerAnimationState( "visible", {
		alpha = 1
	} )
	expiration.text = LUI.UIText.new( f84_local1 )
	expiration:addElement( expiration.text )
	f84_local0.expiration = expiration
	
	f84_arg2:addElement( expiration )
end

LUI.InventoryImageContainer.new = function ( f85_arg0, f85_arg1, f85_arg2, f85_arg3, f85_arg4, f85_arg5 )
	local f85_local0 = f85_arg4 or f85_arg3
	if not f85_arg5 then
		f85_arg5 = LUI.InventoryImage.Style.Standard
	end
	local f85_local1, f85_local2 = false
	if f85_arg5 == LUI.InventoryImage.Style.CacWeaponImage then
		f85_local1 = true
		f85_local2 = -8
	end
	local self = LUI.UIElement.new()
	self.animateToState = LUI.InventoryImageContainer.AnimateToState
	self.size = f85_arg0
	self.topAnchor = f85_arg1
	self.top = f85_arg2
	self.rightAnchor = f85_local1
	self.right = f85_local2
	self.imageLayer = LUI.UIElement.new()
	self.imageLayer.animateToState = LUI.InventoryImageContainer.ImageLayerAnimateToState
	self.iconLayer = LUI.UIElement.new()
	self.iconLayer.animateToState = LUI.InventoryImageContainer.IconLayerAnimateToState
	self:registerEventHandler( "refresh_image_states", function ( element, event )
		local f86_local0 = element.lastAnimationState
		self.size = event.size or f85_arg0
		self.topAnchor = event.topAnchor or f85_arg1
		self.top = event.top or f85_arg2
		self.rightAnchor = event.rightAnchor or f85_local1
		self.right = event.right or f85_local2
		self.lastAnimationState = nil
		if f86_local0 then
			element:animateToState( f86_local0 )
		end
	end )
	self.imageStyle = f85_arg5
	f85_local0.imageContainer = self
	f85_arg3:addElement( self )
	self:addElement( self.imageLayer )
	self:addElement( self.iconLayer )
	self:animateToState( "default" )
	self.imageLayer:animateToState( "default" )
	self.iconLayer:animateToState( "default" )
	return self
end

LUI.InventoryImage.new = function ( f87_arg0 )
	local self = LUI.UIImage.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:registerAnimationState( "faded", {
		alpha = 0.25
	} )
	self:animateToState( "default" )
	f87_arg0.image = self
	f87_arg0.imageLayer:addElement( self )
end

LUI.InventoryEmblemImage.new = function ( f88_arg0 )
	if Engine.InFrontend() then
		local self = LUI.UIEmblemImage.new()
		self:registerAnimationState( "default", {
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = true,
			bottomAnchor = true,
			alpha = 0
		} )
		self:registerAnimationState( "visible", {
			alpha = 1
		} )
		self:registerAnimationState( "faded", {
			alpha = 0.5
		} )
		self:animateToState( "default" )
		f88_arg0.emblem = self
		f88_arg0.imageLayer:addElement( self )
	end
end

LUI.WeaponCamoIcon.new = function ( f89_arg0, f89_arg1, f89_arg2 )
	local f89_local0 = f89_arg0
	
	local camoIcon = LUI.UIImage.new( {
		rightAnchor = true,
		bottomAnchor = true,
		width = f89_arg1,
		height = f89_arg1,
		right = -f89_arg2,
		bottom = -f89_arg2,
		alpha = 0
	} )
	f89_arg0:addElement( camoIcon )
	f89_local0.camoIcon = camoIcon
	
	return camoIcon
end

LUI.WeaponReticleIcon.new = function ( f90_arg0, f90_arg1, f90_arg2 )
	local f90_local0 = f90_arg0
	
	local reticleIcon = LUI.UIImage.new( {
		rightAnchor = true,
		bottomAnchor = true,
		width = f90_arg1,
		height = f90_arg1,
		right = -f90_arg1 - f90_arg2 * 2,
		bottom = -f90_arg2,
		alpha = 0
	} )
	f90_arg0:addElement( reticleIcon )
	f90_local0.reticleIcon = reticleIcon
	
	return reticleIcon
end

LUI.InventoryLockedIcon.new = function ( f91_arg0, f91_arg1 )
	local f91_local0 = math.min( f91_arg0, 64 )
	local f91_local1 = math.min( f91_arg0, 48 )
	local self = LUI.UIImage.new()
	self:registerAnimationState( "default", {
		alpha = 0
	} )
	self:registerAnimationState( "locked", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f91_local0,
		height = f91_local0,
		alpha = 1
	} )
	self:registerAnimationState( "dlc_locked", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f91_local1,
		height = f91_local1,
		alpha = 1
	} )
	self:animateToState( "default" )
	f91_arg1.lockedIcon = self
	f91_arg1.iconLayer:addElement( self )
	return self
end

LUI.InventoryRestrictedIcon.new = function ( f92_arg0, f92_arg1 )
	local f92_local0 = math.min( f92_arg0, 32 )
	local self = LUI.UIImage.new()
	self:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 0,
		right = 0,
		width = f92_local0,
		height = f92_local0,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	f92_arg1.restrictedIcon = self
	f92_arg1.iconLayer:addElement( self )
	return self
end

LUI.InventoryNewSticker.new = function ( f93_arg0, f93_arg1, f93_arg2 )
	local f93_local0 = math.min( f93_arg0, 32 )
	local self = LUI.UIImage.new()
	self:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 0,
		right = 0,
		width = f93_local0,
		height = f93_local0,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	f93_arg1.newSticker = self
	f93_arg1.iconLayer:addElement( self )
	self.style = f93_arg2 or LUI.InventoryNewSticker.Style.Standard
	return self
end

LUI.InventoryTitle.new = function ( f94_arg0, f94_arg1, f94_arg2 )
	local f94_local0 = f94_arg2 or f94_arg1
	local f94_local1 = CoD.TextSettings.TitleFontSmall
	local f94_local2 = CoD.TextSettings.TitleFontTiny
	local f94_local3 = 6
	local f94_local4 = f94_local3
	local f94_local5 = 6
	local f94_local6 = 27
	local f94_local7 = LUI.Alignment.Left
	local f94_local8 = 0.75
	if f94_arg0 == LUI.InventoryTitle.Style.DetailsPanel then
		f94_local1 = CoD.TextSettings.TitleFontMedium
		f94_local2 = CoD.TextSettings.TitleFontSmall
		f94_local3 = 6
		f94_local4 = 7
		f94_local5 = 7
		f94_local6 = 35
	elseif f94_arg0 == LUI.InventoryTitle.Style.OperatorCard then
		f94_local1 = CoD.TextSettings.TitleFontTinyBold
		f94_local2 = f94_local1
		f94_local6 = 22
		f94_local3 = 0
		f94_local4 = 0
		f94_local7 = LUI.Alignment.Center
	elseif f94_arg0 == LUI.InventoryTitle.Style.ArmoryCard then
		f94_local8 = 1
	end
	local self = LUI.UIText.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = f94_local3,
		right = 0,
		top = f94_local5,
		height = f94_local1.Height,
		alignment = f94_local7,
		font = f94_local1.Font,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:animateToState( "default" )
	local f94_local10 = LUI.UIText.new()
	f94_local10:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = f94_local4,
		right = 0,
		top = f94_local6,
		height = f94_local2.Height,
		alignment = f94_local7,
		font = f94_local2.Font,
		color = Colors.s1.text_focused,
		alpha = f94_local8
	} )
	f94_local10:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f94_local10:animateToState( "default" )
	self:registerAnimationState( "highlight", {
		alpha = 1,
		color = Colors.s1.text_focused
	} )
	self:registerEventHandler( "visual_focused", function ( element, event )
		self:animateToState( "highlight" )
	end )
	self:registerEventHandler( "visual_unfocused", function ( element, event )
		self:animateToState( "default" )
	end )
	self.style = f94_arg0
	f94_local10.style = f94_arg0
	f94_local0.nameText = self
	f94_arg1:addElement( self )
	f94_local0.subtitleText = f94_local10
	f94_arg1:addElement( f94_local10 )
	return self, f94_local10
end

LUI.InventoryStatImagesContainer.new = function ( f97_arg0, f97_arg1, f97_arg2, f97_arg3, f97_arg4 )
	local f97_local0 = f97_arg4 or f97_arg3
	local f97_local1 = 27
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		left = f97_arg1,
		right = -f97_arg1,
		bottom = f97_arg2,
		height = f97_local1,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	self.statsStyle = f97_arg0
	f97_local0.statImagesContainer = self
	f97_arg3:addElement( self )
	return self
end

LUI.LootDetailsStat.new = function ( f98_arg0 )
	local f98_local0 = LUI.CacDataProvider.WeaponStats[f98_arg0].name
	local self = LUI.UIElement.new()
	self.id = "details_panel_stat_" .. f98_arg0
	self.statIdx = f98_arg0
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = (f98_arg0 - 1) * DetailsStatHeight,
		height = DetailsStatHeight
	} )
	self:animateToState( "default" )
	local f98_local2 = LUI.UIImage.new()
	f98_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		height = 1,
		color = Colors.white,
		alpha = 0.1
	} )
	f98_local2:animateToState( "default" )
	self:addElement( f98_local2 )
	local f98_local3 = 22
	local f98_local4 = LUI.UIImage.new()
	f98_local4:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 3,
		height = f98_local3,
		width = f98_local3,
		material = LUI.CacDataProvider.WeaponStatIcon( f98_local0 )
	} )
	f98_local4:animateToState( "default" )
	self:addElement( f98_local4 )
	local f98_local5 = CoD.TextSettings.TitleFontTiny
	local f98_local6 = 6
	local f98_local7 = LUI.UIText.new()
	f98_local7:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 30,
		right = 0,
		top = f98_local6,
		height = f98_local5.Height,
		alignment = LUI.Alignment.Left,
		font = f98_local5.Font,
		color = Colors.s1.text_unfocused
	} )
	f98_local7:registerAnimationState( "highlighted", {
		color = Colors.s1.text_focused
	} )
	f98_local7:animateToState( "default" )
	f98_local7:setText( LUI.CacDataProvider.WeaponStatText( f98_local0 ) )
	self.nameText = f98_local7
	self:addElement( f98_local7 )
	local f98_local8 = LUI.UIText.new()
	f98_local8:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		left = 106,
		right = 120,
		top = f98_local6,
		height = f98_local5.Height,
		alignment = LUI.Alignment.Center,
		font = f98_local5.Font,
		color = Colors.s1.text_unfocused
	} )
	f98_local8:registerAnimationState( "highlighted", {
		color = Colors.s1.text_focused
	} )
	f98_local8:animateToState( "default" )
	f98_local8:setText( "17" )
	self.valueText = f98_local8
	self:addElement( f98_local8 )
	local f98_local9 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 123,
		height = 18,
		width = NumStatBubbles * DetailsStatBubbleStride,
		material = RegisterMaterial( "s1_weapon_stat_dividers_transparent" ),
		alpha = 1
	} )
	f98_local9.id = "lootDetailsStat_clearLayer"
	self.bubbleHolder = f98_local9
	self:addElement( f98_local9 )
	local f98_local10 = LUI.UIImage.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "s1_weapon_stat_dividers" ),
		alpha = 1
	} )
	f98_local10.id = "lootDetailsStat_maskLayer"
	local f98_local11 = LUI.UIImage.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "s1_weapon_stat_dividers_white" ),
		red = 0.35,
		green = 0.35,
		blue = 0.35,
		alpha = 1
	} )
	f98_local11.id = "lootDetailsStat_backgroundLayer"
	local f98_local12 = LUI.UIImage.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true,
		width = 0,
		material = RegisterMaterial( "s1_weapon_stat_dividers_white" ),
		color = Colors.white,
		alpha = 1
	} )
	f98_local12.id = "lootDetailsStat_foregroundLayer"
	local f98_local13 = LUI.UIImage.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = true,
		width = 0,
		material = RegisterMaterial( "s1_weapon_stat_dividers_white" ),
		alpha = 1
	} )
	f98_local13.id = "lootDetailsStat_differenceLayer"
	f98_local13:registerAnimationState( "gain", {
		color = Colors.s1.stat_gain,
		alpha = 1
	} )
	f98_local13:registerAnimationState( "loss", {
		color = Colors.s1.stat_loss,
		alpha = 1
	} )
	f98_local9.maskLayer = f98_local10
	f98_local9.backgroundLayer = f98_local11
	f98_local9.foregroundLayer = f98_local12
	f98_local9.differenceLayer = f98_local13
	f98_local9:addElement( f98_local9.maskLayer )
	f98_local9:addElement( f98_local9.backgroundLayer )
	f98_local9:addElement( f98_local9.foregroundLayer )
	f98_local9:addElement( f98_local9.differenceLayer )
	local f98_local14 = LUI.InventoryStatArrow.new( -16 )
	self.arrow = f98_local14
	self:addElement( f98_local14 )
	local f98_local15 = LUI.UIText.new()
	f98_local15:registerAnimationState( "default", {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = -23,
		right = 0,
		top = f98_local6,
		height = f98_local5.Height,
		alignment = LUI.Alignment.Center,
		font = f98_local5.Font
	} )
	f98_local15:registerAnimationState( "gain", {
		color = Colors.s1.stat_gain
	} )
	f98_local15:registerAnimationState( "loss", {
		color = Colors.s1.stat_loss
	} )
	f98_local15:animateToState( "default" )
	self.deltaText = f98_local15
	self:addElement( f98_local15 )
	return self
end

function LootDetailsPanelTypeBuilder( f99_arg0, f99_arg1 )
	local f99_local0 = 0
	local f99_local1 = 0
	local f99_local2 = 300
	local f99_local3 = GridHeight
	local f99_local4 = LUI.LootDetailsPanel.Style.LobbyPanel
	if f99_arg1 then
		f99_local0 = f99_arg1.panelX or f99_local0
		f99_local1 = f99_arg1.panelY or f99_local1
		f99_local2 = f99_arg1.panelWidth or f99_local2
		f99_local3 = f99_arg1.panelHeight or f99_local3
		f99_local4 = f99_arg1.style or f99_local4
	end
	local f99_local5 = LUI.LootDetailsPanel.new( f99_local1, f99_local0, f99_local3, f99_local2, f99_local4 )
	f99_local5:registerEventHandler( "detailsPanelWeaponVsAttachmentUpdate", WeaponVsAttachmentDetailsUpdate )
	f99_local5:registerEventHandler( "detailsPanelWeaponUpdate", WeaponDetailsUpdate )
	f99_local5:registerEventHandler( "detailsPanelCamoUpdate", CamoDetailsUpdate )
	return f99_local5
end

LUI.LootDetailsPanel.new = function ( f100_arg0, f100_arg1, f100_arg2, f100_arg3, f100_arg4 )
	local f100_local0 = {}
	for f100_local1 = 1, #LUI.CacDataProvider.WeaponStats, 1 do
		if LUI.CacDataProvider.WeaponStats[f100_local1].statBars then
			f100_local0[#f100_local0 + 1] = LUI.LootDetailsStat.new( f100_local1 )
		end
	end
	local f100_local1 = LUI.InventoryImage.Style.ItemPanel
	local self = LUI.UIButton.new()
	self.id = "loot_details_panel"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = f100_arg0,
		left = f100_arg1,
		height = f100_arg2,
		width = f100_arg3
	} )
	self:animateToState( "default" )
	
	local backgroundPanel = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:addElement( backgroundPanel )
	self.backgroundPanel = backgroundPanel
	
	if f100_arg4 == LUI.LootDetailsPanel.Style.NewItemPanel then
		local f100_local4 = LUI.MenuBuilder.BuildRegisteredType( "generic_border", {
			border_alpha = 0,
			inner = true,
			thickness = 21
		} )
		self.overflowBorder = f100_local4
		self:addElement( f100_local4 )
	end
	LUI.RarityBkg.new( self )
	local f100_local4 = CoD.TextSettings.TitleFontTinyBold
	local f100_local5 = 8
	local f100_local6 = #f100_local0 * DetailsStatHeight
	local f100_local7 = -f100_local6 - 4 * f100_local4.Height - f100_local5
	local f100_local8 = 128
	local f100_local9 = 25
	local f100_local10 = LUI.InventoryImageContainer.new( f100_local8, true, f100_local9 + (f100_arg2 + f100_local7 - f100_local9 - f100_local8) / 2, self, self, f100_local1 )
	LUI.InventoryImage.new( f100_local10 )
	if f100_arg4 == LUI.LootDetailsPanel.Style.ArmoryPanel or f100_arg4 == LUI.LootDetailsPanel.Style.NewItemPanel or f100_arg4 == LUI.LootDetailsPanel.Style.CoDPointStorePanel then
		LUI.InventoryEmblemImage.new( f100_local10 )
	end
	LUI.InventoryLockedIcon.new( f100_local8, f100_local10 )
	if Engine.InFrontend() then
		local f100_local11 = LUI.InventoryNewSticker.new( 32, f100_local10 )
		local f100_local12 = function ( f101_arg0, f101_arg1 )
			LUI.InventoryNewSticker.Clear( self.imageContainer, self.lootData )
		end
		
		f100_local11:registerEventHandler( "gain_focus", f100_local12 )
		f100_local11:registerEventHandler( "visual_focused", f100_local12 )
		f100_local11:registerEventHandler( "button_over", f100_local12 )
	end
	if f100_arg4 ~= LUI.LootDetailsPanel.Style.NewItemPanel and f100_arg4 ~= LUI.LootDetailsPanel.Style.CoDPointStorePanel then
		LUI.InventoryRestrictedIcon.new( 32, f100_local10 )
	end
	local f100_local11 = LUI.InventoryTitle.Style.DetailsPanel
	if f100_local11 ~= LUI.InventoryTitle.Style.None then
		LUI.InventoryTitle.new( f100_local11, self )
	end
	local f100_local12 = LUI.InventoryExpiration.Style.Standard
	if f100_arg4 == LUI.LootDetailsPanel.Style.LobbyPanel or f100_arg4 == LUI.LootDetailsPanel.CoDPointStorePanel then
		f100_local12 = LUI.InventoryExpiration.Style.None
	end
	if f100_local12 ~= LUI.InventoryExpiration.Style.None then
		LUI.InventoryExpiration.new( f100_local12, CoD.TextSettings.TitleFontTiny, self )
	end
	local f100_local13 = LUI.UIText.new()
	f100_local13:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		top = 4,
		font = f100_local4.Font,
		height = f100_local4.Height,
		alignment = LUI.Alignment.Left,
		color = Colors.white,
		alpha = 0
	} )
	f100_local13:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local13:animateToState( "default" )
	self.redeemableText = f100_local13
	f100_local10:addElement( f100_local13 )
	if f100_arg4 == LUI.LootDetailsPanel.Style.ArmoryPanel or f100_arg4 == LUI.LootDetailsPanel.CoDPointStorePanel then
		f100_local13:animateToState( "visible" )
	end
	local f100_local14 = LUI.UIElement.new()
	f100_local14:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		height = f100_local6,
		bottom = -1,
		alpha = 1
	} )
	f100_local14:registerAnimationState( "collapsed", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		height = 0,
		bottom = -1,
		alpha = 1
	} )
	f100_local14:animateToState( "default" )
	self.statsContainer = f100_local14
	self:addElement( f100_local14 )
	local f100_local15 = LUI.UIElement.new()
	f100_local15:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		alpha = 0
	} )
	f100_local15:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local15:animateToState( "default" )
	self.requirementContainer = f100_local15
	f100_local14:addElement( f100_local15 )
	f100_local15:addElement( LUI.UIBorder.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		borderThickness = 1,
		depth = CoD.Depths.Default,
		color = Colors.white,
		alpha = 0.1
	} ) )
	local f100_local16 = LUI.UIImage.new()
	f100_local16:registerAnimationState( "default", {
		alpha = 0
	} )
	f100_local16:registerAnimationState( "rank", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = 64,
		height = 64,
		alpha = 1
	} )
	f100_local16:registerAnimationState( "dlc", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = 256,
		height = 128,
		alpha = 1
	} )
	f100_local16:animateToState( "default" )
	self.requirementImage = f100_local16
	f100_local15:addElement( f100_local16 )
	local f100_local17 = LUI.UIProgressBar.new( nil, {
		progress_segments = 1,
		progress_values = {
			0
		},
		segment_colors = {
			{
				r = 1,
				g = 0.92,
				b = 0.43
			}
		},
		segment_alphas = {
			1
		},
		border_thickness = 1,
		border_padding = 2,
		border_alpha = 0.35,
		background_alpha = 0,
		animation_duration = 0
	} )
	f100_local17:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = 200,
		height = 10,
		alpha = 0
	} )
	f100_local17:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local17:animateToState( "default" )
	self.challengeRequirement = f100_local17
	f100_local15:addElement( f100_local17 )
	local f100_local18 = LUI.UIText.new()
	f100_local18:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		font = CoD.TextSettings.BodyFontSmall.Font,
		height = CoD.TextSettings.BodyFontSmall.Height,
		top = 10,
		width = 200,
		alignment = LUI.Alignment.Right
	} )
	f100_local18:animateToState( "default" )
	self.challengeRequirementText = f100_local18
	f100_local17:addElement( f100_local18 )
	local f100_local19 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		font = CoD.TextSettings.TitleFontMedium.Font,
		height = CoD.TextSettings.TitleFontMedium.Height,
		alignment = LUI.Alignment.Center,
		color = Colors.white,
		alpha = 0
	} )
	f100_local19:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local19:setText( Engine.Localize( "@MPUI_STATS_NOT_AVAILABLE" ) )
	self.statsDisabled = f100_local19
	f100_local15:addElement( f100_local19 )
	local f100_local20 = LUI.UIText.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		right = -f100_local5,
		left = f100_local5,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		height = CoD.TextSettings.TitleFontTinyBold.Height,
		top = 0,
		alignment = LUI.Alignment.Left,
		color = Colors.white,
		alpha = 0
	} )
	f100_local20:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local20:setText( Engine.Localize( "@MENU_COMPLETED" ) )
	self.challengeCompleted = f100_local20
	f100_local15:addElement( f100_local20 )
	local f100_local21 = LUI.UIText.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		height = CoD.TextSettings.TitleFontTinyBold.Height,
		top = 20,
		alignment = LUI.Alignment.Left,
		color = Colors.white,
		alpha = 1
	} )
	self.challengeCompletedName = f100_local21
	f100_local20:addElement( f100_local21 )
	local f100_local22 = LUI.UIText.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		height = CoD.TextSettings.TitleFontTinyBold.Height,
		top = 20,
		alignment = LUI.Alignment.Left,
		color = Colors.white,
		alpha = 1
	} )
	self.challengeCompletedDesc = f100_local22
	f100_local21:addElement( f100_local22 )
	local f100_local23 = LUI.UIElement.new()
	f100_local23:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		alpha = 0
	} )
	f100_local23:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local23:animateToState( "default" )
	self.statsList = f100_local23
	f100_local14:addElement( f100_local23 )
	for f100_local27, f100_local28 in pairs( f100_local0 ) do
		f100_local23:addElement( f100_local28 )
	end
	f100_local24 = LUI.InventoryStat.Style.ArmoryCard
	if f100_arg4 == LUI.LootDetailsPanel.Style.CacWeaponAttachmentPanel then
		f100_local24 = LUI.InventoryStat.Style.None
	end
	if f100_local24 ~= LUI.InventoryStat.Style.None then
		LUI.InventoryStatImagesContainer.new( f100_local24, f100_local5, f100_local7, self )
		self.statImagesContainer:animateToState( "visible" )
	end
	f100_local25 = LUI.UIElement.new()
	f100_local25:registerAnimationState( "default", {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		right = -f100_local5,
		bottom = f100_local7,
		width = 50,
		height = 50,
		alpha = 0
	} )
	f100_local25:registerAnimationState( "visible", {
		alpha = 1
	} )
	f100_local26 = LUI.UIImage.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		color = Colors.black,
		alpha = 0.35
	} )
	f100_local25:addElement( f100_local26 )
	f100_local26:addElement( LUI.UIBorder.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		borderThickness = 1,
		alpha = 0.4
	} ) )
	f100_local28 = 2
	local f100_local29 = LUI.UIImage.new( CoD.CreateState( f100_local28, f100_local28, -f100_local28, -f100_local28, CoD.AnchorTypes.All ) )
	f100_local25:addElement( f100_local29 )
	f100_local25:animateToState( "default" )
	self.requiredAttachmentHolder = f100_local25
	self.requiredAttachmentIcon = f100_local29
	self:addElement( f100_local25 )
	local f100_local30 = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.TopLeftRight ) )
	local f100_local31 = LUI.UIText.new()
	f100_local31:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		left = f100_local5,
		right = -f100_local5,
		top = -4 * f100_local4.Height,
		height = f100_local4.Height,
		alignment = LUI.Alignment.Left,
		font = f100_local4.Font,
		color = Colors.white
	} )
	if f100_arg4 == LUI.LootDetailsPanel.Style.NewItemPanel then
		local f100_local32 = CoD.TextSettings.TitleFontMedium
		local f100_local33 = 13
		f100_local31:registerAnimationState( "supplydrop", {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = false,
			bottomAnchor = true,
			left = f100_local5,
			right = -f100_local5,
			top = f100_local33,
			height = f100_local32.Height,
			alignment = LUI.Alignment.Center,
			font = f100_local32.Font,
			color = Colors.white
		} )
		f100_local32 = CoD.TextSettings.TitleFontSmall
		f100_local5 = 45
		f100_local31:registerAnimationState( "supply_drop_full", {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = false,
			bottomAnchor = true,
			left = f100_local5,
			right = -f100_local5,
			top = f100_local33,
			height = f100_local32.Height,
			alignment = LUI.Alignment.Center,
			font = f100_local32.Font,
			color = Colors.s1.overload_red
		} )
		if Engine.IsCurrentGen() then
			f100_local31:registerAnimationState( "item_missing", {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = false,
				bottomAnchor = true,
				left = 15,
				right = -15,
				top = -4 * f100_local4.Height,
				height = f100_local4.Height,
				alignment = LUI.Alignment.Center,
				font = f100_local32.Font,
				color = Colors.white
			} )
		end
	end
	if (f100_arg4 == LUI.LootDetailsPanel.Style.NewItemPanel or f100_arg4 == LUI.LootDetailsPanel.Style.ArmoryPanel) and Engine.InFrontend() and LUI.CharacterGearSetWidget.Enabled() then
		local f100_local33 = LUI.CharacterGearSetWidget.new( {
			leftAnchor = true,
			topAnchor = true,
			height = 300,
			width = 295,
			top = f100_local10.top + f100_local10.size + 71,
			left = 0,
			alpha = 0
		}, {
			descriptionTextOffset = 195
		} )
		self:addElement( f100_local33 )
		self.characterGearSetWidget = f100_local33
	end
	f100_local31:animateToState( "default" )
	self.descText = f100_local31
	f100_local30:addElement( f100_local31 )
	f100_local14:addElement( f100_local30 )
	if f100_arg4 == LUI.LootDetailsPanel.Style.NewItemPanel or f100_arg4 == LUI.LootDetailsPanel.Style.SelectWeaponPanel then
		self:setHandleMouseButton( false )
		self.isFocusablePanel = true
		self.isOnScreen = true
		self:registerEventHandler( "on_off_screen", function ( element, event )
			LUI.LootDetailsPanel.UpdateFocusable( self, event.itemData )
		end )
		self:addElement( LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" ) )
	end
	self.style = f100_arg4
	return self
end

LUI.InventoryStatArrow.new = function ( f103_arg0, f103_arg1 )
	local f103_local0 = 34
	local f103_local1 = 16
	local f103_local2 = 3
	if f103_arg1 then
		f103_local0 = 51
		f103_local1 = 24
		f103_local2 = 4
	end
	local self = LUI.UIImage.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		alpha = 0
	} )
	self:registerAnimationState( "up", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = f103_arg0,
		top = f103_local2,
		width = f103_local0,
		height = f103_local0,
		material = RegisterMaterial( "s1_cac_stats_icon_arrow_blue" ),
		alpha = 1
	} )
	self:registerAnimationState( "down", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = true,
		right = f103_arg0 + f103_local1,
		bottom = -2,
		width = f103_local0,
		height = f103_local0,
		material = RegisterMaterial( "s1_cac_stats_icon_arrow_red" ),
		alpha = 1
	} )
	return self
end

LUI.InventoryStat.new = function ( f104_arg0, f104_arg1 )
	local f104_local0 = 34
	local f104_local1 = 1
	local f104_local2 = 24
	local f104_local3 = false
	local self = LUI.UIElement.new()
	self.id = "card_stat_" .. f104_arg1
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		left = (f104_arg1 - 1) * (f104_local0 - f104_local1),
		width = f104_local0
	} )
	self:animateToState( "default" )
	local f104_local5 = LUI.UIImage.new()
	f104_local5:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		color = Colors.black,
		alpha = 0.35
	} )
	f104_local5:animateToState( "default" )
	self:addElement( f104_local5 )
	local f104_local6 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f104_local6.borderThickness = f104_local1
	f104_local6.alpha = 0.4
	f104_local5:addElement( LUI.UIBorder.new( f104_local6 ) )
	local f104_local7 = LUI.UIImage.new()
	f104_local7:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 1,
		width = f104_local2,
		height = f104_local2
	} )
	f104_local7:animateToState( "default" )
	self.icon = f104_local7
	self:addElement( f104_local7 )
	local f104_local8 = LUI.InventoryStatArrow.new( 2, f104_local3 )
	self.arrow = f104_local8
	self:addElement( f104_local8 )
	return self
end

function InventoryCardTypeBuilder( f105_arg0, f105_arg1 )
	local f105_local0 = LUI.InventoryCard.Style.NewItemCard
	local f105_local1 = 1
	local f105_local2 = CardWidth
	local f105_local3 = CardHeight
	local f105_local4 = 0
	local f105_local5 = 0
	if f105_arg1 then
		f105_local0 = f105_arg1.cardStyle or LUI.InventoryCard.Style.NewItemCard
		f105_local1 = f105_arg1.cardIndex or 1
		f105_local2 = f105_arg1.cardWidth or CardWidth
		f105_local3 = f105_arg1.cardHeight or CardHeight
		f105_local4 = f105_arg1.cardX or 0
		f105_local5 = f105_arg1.cardY or 0
	end
	local f105_local6 = LUI.InventoryCard.new( f105_local0, f105_local1, f105_local2, f105_local3, f105_local4, f105_local5 )
	if f105_arg1 and f105_arg1.initData then
		local f105_local7 = LUI.InventoryUtils.GetLootData( f105_arg1.initData.inventoryGuid )
		f105_local7.isDuplicate = f105_arg1.isDuplicate
		f105_local7.isEquipped = f105_arg1.isEquipped
		f105_local7.isRestricted = f105_arg1.isRestricted
		LUI.InventoryCard.SetData( f105_local6, f105_local7 )
	end
	if f105_arg0.handlers then
		for f105_local10, f105_local11 in pairs( f105_arg0.handlers ) do
			f105_local6:registerEventHandler( f105_local10, f105_local11 )
		end
	end
	if f105_arg0.ignoreMouseFocus then
		f105_local6.m_ignoreMouseFocus = true
	end
	f105_local6:registerEventHandler( "loadout_data_refresh", InventoryCardLoadoutDataRefresh )
	return f105_local6
end

LUI.InventoryCard.new = function ( f106_arg0, f106_arg1, f106_arg2, f106_arg3, f106_arg4, f106_arg5 )
	local self = LUI.UIButton.new()
	self.gridIdx = f106_arg1
	self.id = "card_button_" .. f106_arg1
	local f106_local1 = Engine.InFrontend()
	if f106_arg0 ~= LUI.InventoryCard.Style.NewItemCard and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWeaponCard and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutElement and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWildcardElement and f106_arg0 ~= LUI.InventoryCard.Style.CacSelectWeaponCard then
		self:makeFocusable()
	end
	self.top = f106_arg5
	self.height = f106_arg3
	self.left = f106_arg4
	self.width = f106_arg2
	self.topAnchor = true
	self.bottomAnchor = false
	self.leftAnchor = true
	self.rightAnchor = false
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = f106_arg5,
		height = f106_arg3,
		left = f106_arg4,
		width = f106_arg2
	} )
	self:animateToState( "default" )
	if f106_arg0 ~= LUI.InventoryCard.Style.NewItemCard and f106_arg0 ~= LUI.InventoryCard.Style.TitlelessButtonContent and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWeaponCard and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutElement and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWildcardElement then
		self:addElement( LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) ) )
	end
	if f106_arg0 ~= LUI.InventoryCard.Style.TitlelessButtonContent and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutElement and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWildcardElement and f106_arg0 ~= LUI.InventoryCard.Style.CacSelectWeaponCard then
		LUI.RarityBkg.new( self )
	end
	local f106_local2 = nil
	local f106_local3, f106_local4 = false
	local f106_local5 = LUI.InventoryImage.Style.Standard
	if f106_arg0 == LUI.InventoryCard.Style.CacLayoutWeaponCard or f106_arg0 == LUI.InventoryCard.Style.CacSelectWeaponCard then
		f106_local2 = f106_arg3 * 0.9
		f106_local5 = LUI.InventoryImage.Style.CacWeaponImage
	elseif f106_arg0 == LUI.InventoryCard.Style.TitlelessButtonContent then
		f106_local2 = f106_arg3
		f106_local5 = LUI.InventoryImage.Style.Standard
	elseif f106_arg0 == LUI.InventoryCard.Style.CacLayoutElement then
		f106_local2 = math.min( f106_arg2, f106_arg3 ) * 0.9
		f106_local3, f106_local4 = false
		f106_local5 = LUI.InventoryImage.Style.CacLayoutElement
	elseif f106_arg0 == LUI.InventoryCard.Style.CacLayoutWildcardElement then
		f106_local2 = f106_arg3
		f106_local5 = LUI.InventoryImage.Style.Fill
	else
		f106_local2 = (f106_arg3 - CoD.TextSettings.TitleFontSmall.Height) * 0.9
		f106_local3 = true
		f106_local4 = f106_arg3 - f106_local2 - 7
	end
	local f106_local6 = LUI.InventoryImageContainer.new( f106_local2, f106_local3, f106_local4, self, self, f106_local5 )
	LUI.InventoryImage.new( f106_local6 )
	if f106_arg0 == LUI.InventoryCard.Style.ArmoryCard or f106_arg0 == LUI.InventoryCard.Style.NewItemCard or f106_arg0 == LUI.InventoryCard.Style.CoDPointStoreCard then
		LUI.InventoryEmblemImage.new( f106_local6 )
	end
	LUI.InventoryLockedIcon.new( f106_local2, f106_local6 )
	if f106_arg0 ~= LUI.InventoryCard.Style.ArmoryCard and f106_arg0 ~= LUI.InventoryCard.Style.CoDPointStoreCard and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWeaponCard and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutElement and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWildcardElement then
		if f106_local1 then
			local f106_local7 = LUI.InventoryNewSticker.Style.Standard
			if f106_arg0 == LUI.InventoryCard.Style.CacSelectWeaponCard then
				f106_local7 = LUI.InventoryNewSticker.Style.CacSelectWeaponCard
			end
			local f106_local8 = LUI.InventoryNewSticker.new( 32, f106_local6, f106_local7 )
			local f106_local9 = function ( f107_arg0, f107_arg1 )
				LUI.InventoryNewSticker.Clear( self.imageContainer, self.lootData )
			end
			
			f106_local8:registerEventHandler( "gain_focus", f106_local9 )
			f106_local8:registerEventHandler( "visual_focused", f106_local9 )
			f106_local8:registerEventHandler( "button_over", f106_local9 )
		end
		if f106_arg0 ~= LUI.InventoryCard.Style.NewItemCard then
			LUI.InventoryRestrictedIcon.new( 32, f106_local6 )
		end
	end
	if f106_arg0 == LUI.InventoryCard.Style.CacLayoutWeaponCard then
		LUI.WeaponCamoIcon.new( self, f106_arg3 * 0.25, 4 )
		LUI.WeaponReticleIcon.new( self, f106_arg3 * 0.25, 4 )
	end
	if f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWeaponCard and f106_arg0 ~= LUI.InventoryCard.Style.TitlelessButtonContent and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutElement and f106_arg0 ~= LUI.InventoryCard.Style.CacLayoutWildcardElement and f106_arg0 ~= LUI.InventoryCard.Style.NewItemCard then
		self:addElement( LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" ) )
	end
	local f106_local7 = LUI.InventoryStat.Style.ArmoryCard
	if f106_arg0 == LUI.InventoryCard.Style.CacLayoutWeaponCard then
		f106_local7 = LUI.InventoryStat.Style.CacWeaponCard
	elseif f106_arg0 == LUI.InventoryCard.Style.CaoSelectGearCard or f106_arg0 == LUI.InventoryCard.Style.TitlelessButtonContent or f106_arg0 == LUI.InventoryCard.Style.CacLayoutElement or f106_arg0 == LUI.InventoryCard.Style.CacLayoutWildcardElement then
		f106_local7 = LUI.InventoryStat.Style.None
	end
	if f106_local7 ~= LUI.InventoryStat.Style.None then
		LUI.InventoryStatImagesContainer.new( f106_local7, 1, -1, self )
		if f106_arg0 ~= LUI.InventoryCard.Style.ArmoryCard and f106_arg0 ~= LUI.InventoryCard.Style.CoDPointStoreCard then
			self.statImagesContainer:animateToState( "visible" )
		else
			self.statImagesContainer:registerEventHandler( "button_over", function ( element, event )
				element:animateToState( "visible" )
			end )
			self.statImagesContainer:registerEventHandler( "button_up", function ( element, event )
				element:animateToState( "default", 250, true )
			end )
		end
	end
	local f106_local8 = LUI.InventoryTitle.Style.Standard
	if f106_arg0 == LUI.InventoryCard.Style.ArmoryCard or f106_arg0 == LUI.InventoryCard.Style.CoDPointStoreCard then
		f106_local8 = LUI.InventoryTitle.Style.ArmoryCard
	elseif f106_arg0 == LUI.InventoryCard.Style.CacLayoutWeaponCard then
		f106_local8 = LUI.InventoryTitle.Style.DetailsPanel
	elseif f106_arg0 == LUI.InventoryCard.Style.CaoSelectGearCard then
		f106_local8 = LUI.InventoryTitle.Style.OperatorCard
	elseif f106_arg0 == LUI.InventoryCard.Style.CacSelectWeaponCard then
		f106_local8 = LUI.InventoryTitle.Style.CacSelectWeaponCard
	elseif f106_arg0 == LUI.InventoryCard.Style.TitlelessButtonContent or f106_arg0 == LUI.InventoryCard.Style.CacLayoutElement or f106_arg0 == LUI.InventoryCard.Style.CacLayoutWildcardElement then
		f106_local8 = LUI.InventoryTitle.Style.None
	end
	if f106_local8 ~= LUI.InventoryTitle.Style.None then
		LUI.InventoryTitle.new( f106_local8, self )
	end
	if f106_arg0 == LUI.InventoryCard.Style.NewItemCard or f106_arg0 == LUI.InventoryCard.Style.CoDPointStoreCard or f106_arg0 == LUI.InventoryCard.Style.CacSelectWeaponCard then
		LUI.InventoryCard.SetSubtitleVisibility( self, false )
	end
	local f106_local9 = LUI.InventoryExpiration.Style.Standard
	if not f106_local1 then
		f106_local9 = LUI.InventoryExpiration.Style.None
	elseif f106_arg0 == LUI.InventoryCard.Style.CaoSelectGearCard then
		f106_local9 = LUI.InventoryExpiration.Style.OperatorCard
	elseif f106_arg0 == LUI.InventoryCard.Style.LobbyLoadoutItemCard or f106_arg0 == LUI.InventoryCard.Style.TitlelessButtonContent or f106_arg0 == LUI.InventoryCard.Style.CacLayoutElement or f106_arg0 == LUI.InventoryCard.Style.CacLayoutWildcardElement or f106_arg0 == LUI.InventoryCard.Style.LobbyLoadoutGearSetPanel or f106_arg0 == LUI.InventoryCard.Style.CoDPointStoreCard then
		f106_local9 = LUI.InventoryExpiration.Style.None
	end
	if f106_local9 ~= LUI.InventoryExpiration.Style.None then
		LUI.InventoryExpiration.new( f106_local9, CoD.TextSettings.TitleFontTiny, self )
	end
	if f106_arg0 == LUI.InventoryCard.Style.CacSelectWeaponCard then
		local f106_local10 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f106_local10.material = RegisterMaterial( "s1_cao_selection_box_equipped_long" )
		f106_local10.alpha = 0
		local f106_local11 = LUI.UIImage.new( f106_local10 )
		f106_local11:registerAnimationState( "visible", {
			alpha = 1
		} )
		f106_local11:registerAnimationState( "disabled", {
			alpha = 0.3
		} )
		self:addElement( f106_local11 )
		self.equippedIndicator = f106_local11
	end
	if Engine.InFrontend() and LUI.CharacterGearSetWidget.Enabled() and f106_arg0 == LUI.InventoryCard.Style.LobbyLoadoutGearSetPanel then
		local f106_local11 = LUI.CharacterGearSetWidget.new( {
			leftAnchor = true,
			topAnchor = true,
			height = 300,
			width = 295,
			top = f106_local6.top + f106_local6.size + 30,
			left = 0,
			alpha = 0
		} )
		self:addElement( f106_local11 )
		self.characterGearSetWidget = f106_local11
	end
	return self
end

LUI.MenuBuilder.registerType( "LootDetailsPanel", LootDetailsPanelTypeBuilder )
LUI.MenuBuilder.registerType( "InventoryCard", InventoryCardTypeBuilder )
LockTable( _M )
