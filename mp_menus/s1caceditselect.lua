local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
require( "LUI.mp_menus.s1CacEditButton" )
MenuType = {
	WeaponSelect = 1,
	Attachment = 2,
	GenericItem = 3,
	WildcardItem = 4,
	Camo = 5,
	Reticle = 6
}
WeaponSelectData = {
	CategoryIndex = nil,
	WeaponIndex = 0,
	LootIndex = 0,
	LootIndexHistory = {},
	WeaponListMaxCount = 6,
	WeaponTop = 25,
	WeaponLeft = 0,
	WeaponWidth = 266,
	WeaponHeight = 0,
	WeaponLootPanelHeight = 436,
	LootDotsLeft = 600,
	WeaponHeight = WeaponSelectData.WeaponLootPanelHeight / WeaponSelectData.WeaponListMaxCount
}
f0_local0 = function ( f1_arg0, f1_arg1, f1_arg2 )
	if Cac.GetMaxEquippedWeaponCount( LUI.CacLayout.ClassLoc ) < Cac.GetEquippedWeaponCount( LUI.CacLayout.ClassLoc ) then
		Cac.SetLoadoutOverloaded( true )
	else
		Cac.SetLoadoutOverloaded( false )
	end
	if f1_arg0 then
		LUI.FlowManager.RequestLeaveMenu( f1_arg0, {
			customizeOnBack = f1_arg2
		} )
	end
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	if Cac.IsWeaponRequired( f2_arg0.properties.weaponCategory, Cac.Weapons[f2_arg0.properties.weaponCategory].Selected[Cac.Weapons[f2_arg0.properties.weaponCategory].Selected[Cac.Weapons[f2_arg0.properties.weaponCategory].Selected.weaponType]], LUI.CacLayout.ClassLoc ) then
		return 
	else
		Cac.ClearEquippedWeapon( f2_arg0.properties.weaponCategory, Cac.SelectedWeaponIndex, LUI.CacLayout.ClassLoc )
		f0_local0( f2_arg0, true )
	end
end

function cacEditWeaponSelectChildrenFeeder_stationaryChildList_refreshWeaponButton( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5, f3_arg6 )
	local f3_local0 = Cac.GetWeaponName( f3_arg1, f3_arg3 )
	local f3_local1 = nil
	local f3_local2, f3_local3, f3_local4 = Cac.GetClassItemLockState( f3_arg5, nil, LUI.CacLayout.ClassLoc, f3_arg1, f3_arg3 )
	local f3_local5 = not Cac.IsClassItemUnlocked( f3_arg5, LUI.CacLayout.ClassLoc, f3_arg1, f3_arg3 )
	local f3_local6 = false
	if f3_local5 or f3_local2 == "Locked" then
		if f3_local3 == Cac.ItemLockStatus.DlcRequired then
			f3_local1 = RegisterMaterial( "weapon_locked_dlc_64" )
		else
			f3_local1 = Cac.GetWeaponLockedIcon( f3_arg1, f3_arg2 )
		end
	else
		if LUI.CacDataProvider.GetRestricted( f3_arg1, f3_arg3, f3_arg4 ) then
			f3_local6 = true
		end
		f3_local1 = Cac.GetWeaponImage( f3_arg1, f3_arg3 )
	end
	f3_arg0.properties.text = f3_local0
	f3_arg0.properties.icon = f3_local1
	f3_arg0.properties.weaponCategory = f3_arg1
	f3_arg0.properties.weaponName = f3_arg3
	f3_arg0.properties.lootName = f3_arg3
	f3_arg0.properties.exclusiveController = f3_arg5
	f3_arg0.properties.isLocked = f3_local5
	f3_arg0.properties.lockState = f3_local2
	f3_arg0.properties.lockStatus = f3_local3
	f3_arg0.properties.unlockMessage = f3_local4
	f3_arg0.properties.showRestricted = f3_local6
	f3_arg0:processEvent( {
		name = "element_refresh",
		newProps = f3_arg0.properties,
		dispatchChildren = true
	} )
end

function cacEditWeaponSelectChildrenFeeder_stationaryChildList_buildWeaponButton( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5 )
	local f4_local0 = Cac.GetWeaponName( f4_arg0, f4_arg2 )
	local f4_local1 = nil
	local f4_local2, f4_local3, f4_local4 = Cac.GetClassItemLockState( f4_arg4, nil, LUI.CacLayout.ClassLoc, f4_arg0, f4_arg2 )
	local f4_local5 = not Cac.IsClassItemUnlocked( f4_arg4, LUI.CacLayout.ClassLoc, f4_arg0, f4_arg2 )
	local f4_local6 = false
	if f4_local5 or f4_local2 == "Locked" then
		if f4_local3 == Cac.ItemLockStatus.DlcRequired then
			f4_local1 = RegisterMaterial( "weapon_locked_dlc_64" )
		else
			f4_local1 = Cac.GetWeaponLockedIcon( f4_arg0, f4_arg1 )
		end
	else
		if LUI.CacDataProvider.GetRestricted( f4_arg0, f4_arg2, f4_arg3 ) then
			f4_local6 = true
		end
		f4_local1 = Cac.GetWeaponImage( f4_arg0, f4_arg2 )
	end
	local f4_local7 = {
		type = "CacEditWeaponSelectButton",
		id = f4_arg2 .. "_button",
		properties = {
			text = f4_local0,
			icon = f4_local1,
			weaponCategory = f4_arg0,
			weaponName = f4_arg2,
			lootName = f4_arg2,
			exclusiveController = f4_arg4,
			isLocked = f4_local5,
			lockState = f4_local2,
			lockStatus = f4_local3,
			unlockMessage = f4_local4,
			showRestricted = f4_local6
		},
		handlers = {
			gain_focus = cacEditWeaponSelect_gainFocusHandler,
			state_activated = cacEditWeaponSelect_SelectWeaponPressed,
			inventory = function ( f5_arg0, f5_arg1 )
				if f5_arg1.inventoryEventType == LUI.InventoryEventType.InventoryModified or f5_arg1.inventoryEventType == LUI.InventoryEventType.ProductsUpdated then
					cacEditWeaponSelectChildrenFeeder_stationaryChildList_refreshWeaponButton( f5_arg0, f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5 )
					if f5_arg0.focused then
						f5_arg0:processEvent( {
							name = "gain_focus"
						} )
					else
						f5_arg0:processEvent( {
							name = "lose_focus"
						} )
					end
				end
			end
		}
	}
	if f4_arg0 == "Streak" then
		f4_local7.type = "CacEditStreakSelectButton"
		f4_local7.properties.costText = Cac.GetStreakCost( f4_arg2 )
	elseif f4_arg0 == "StreakModules" then
		f4_local7.type = "CacEditStreakSelectButton"
		f4_local7.properties.costText = "+" .. Cac.GetStreakModuleCost( f4_arg2 )
	end
	return f4_local7
end

f0_local2 = function ( f6_arg0, f6_arg1, f6_arg2 )
	return {
		type = "CacEditRemoveWeaponButton",
		id = "cacEditSelect_unequip",
		properties = {
			text = Engine.Localize( "@MENU_NONE" ),
			weaponCategory = f6_arg0,
			weaponName = f6_arg1,
			lootName = "unequip",
			exclusiveController = f6_arg2
		},
		handlers = {
			state_activated = f0_local1,
			gain_focus = cacEditSelect_unequip_gainFocusHandler
		}
	}
end

local f0_local3 = function ( f7_arg0 )
	if f7_arg0.properties.isLocked then
		return 
	elseif f7_arg0.properties.weaponCategory == "Streak" and Cac.NumScorestreakModuleUnlocked( Cac.GetSelectedControllerIndex() ) > 0 and Cac.StreakHasModule( f7_arg0.properties.weaponName ) then
		return function ( f8_arg0, f8_arg1 )
			f8_arg1.customizeOnBack = true
			cacEditWeaponSelect_SelectWeaponPressed( f7_arg0, f8_arg1 )
		end
		
	else
		
	end
end

local f0_local4 = function ( f9_arg0 )
	if Engine.GetDvarBool( "show_prototype_weapons" ) then
		return false
	else
		local f9_local0 = f9_arg0[3]
		if f9_local0 == nil then
			return false
		else
			return not Engine.GetDvarBool( f9_local0 )
		end
	end
end

function cacEditSelectChildrenFeeder( f10_arg0 )
	local f10_local0 = {}
	local f10_local1 = f10_arg0.exclusiveController
	if not f10_local1 then
		DebugPrint( "[WARNING] CAC: using controller index 0, this is only ok if you are editing a menu" )
		f10_local1 = 0
	end
	local f10_local2 = Cac.GetAllDefinedAndValidWeapons( f10_arg0.weaponCategory, f10_arg0.weaponType, LUI.CacLayout.ClassLoc, nil, f10_arg0.overrideContext.GetAllDefinedAndValidWeaponsFilter, f10_local1 )
	if LUI.CacLayout.ClassLoc == "defaultClassesTeam1" and f10_arg0.weaponCategory == "Tactical" and GetCurrentGameType() == "infect" then
		f10_local2 = LUI.ShallowCopy( f10_local2 )
		f10_local2[#f10_local2 + 1] = {
			"s1_tactical_insertion_device_mp",
			0
		}
	end
	if f10_arg0.selectMenuType == MenuType.Camo or f10_arg0.selectMenuType == MenuType.Reticle then
		f10_local0[#f10_local0 + 1] = f0_local2( f10_arg0.weaponCategory, nil, f10_local1 )
	end
	for f10_local7, f10_local8 in ipairs( f10_local2 ) do
		local f10_local9 = f10_local8[1]
		if not f0_local4( f10_local8 ) then
			local f10_local6 = cacEditWeaponSelectChildrenFeeder_stationaryChildList_buildWeaponButton( f10_arg0.weaponCategory, f10_arg0.weaponType, f10_local9, f10_arg0.selectedWeaponIndex, f10_local1, f10_arg0.overrideContext )
			f10_local0[#f10_local0 + 1] = f10_local6
			if f10_local6.properties.showRestricted then
				f10_arg0.haveRestrictedItems = true
			end
		end
	end
	return f10_local0
end

local f0_local5 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self.id = "node_" .. menu
	local f11_local1 = WeaponSelectData.WeaponLootPanelHeight
	local f11_local2 = 300
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = 0,
		top = 0,
		right = 0,
		bottom = 0
	} )
	self:animateToState( "default" )
	local f11_local3 = f11_local2 / 2
	local f11_local4 = f11_local1 / 2
	local f11_local5 = CoD.CreateState( -f11_local3, -f11_local4, f11_local3, f11_local4, CoD.AnchorTypes.All )
	f11_local5.scale = -0.3
	f11_local5.alpha = 0.5
	
	local scaleNode = LUI.UIElement.new( f11_local5 )
	self:addElement( scaleNode )
	self.scaleNode = scaleNode
	
	scaleNode:registerAnimationState( "focused", {
		scale = 0,
		alpha = 1
	} )
	scaleNode:registerAnimationState( "off_screen", {
		scale = -0.6,
		alpha = 0.5
	} )
	scaleNode:registerEventHandler( "list_select", function ( element, event )
		WeaponSelectData.LootIndex = self.listItemData.lootDataIndex
		element:animateToState( "focused", event.duration )
	end )
	scaleNode:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", event.duration, nil, nil, true )
	end )
	scaleNode:addEventHandler( "vis_change", function ( f14_arg0, f14_arg1 )
		if f14_arg1.visible then
			f14_arg0:animateToState( "off_screen", 0 )
			f14_arg0:animateToState( "default", f14_arg1.duration )
		else
			f14_arg0:animateToState( "off_screen", f14_arg1.duration )
		end
	end )
	
	local lootDetailsPanel = LUI.LootDetailsPanel.new( 0, 0, f11_local1, f11_local2, LUI.LootDetailsPanel.Style.SelectWeaponPanel )
	lootDetailsPanel:registerEventHandler( "inventory", function ( element, event )
		if event.inventoryEventType == LUI.InventoryEventType.InventoryModified or event.inventoryEventType == LUI.InventoryEventType.ProductsUpdated then
			LUI.LootDetailsPanel.Update( element, LUI.InventoryUtils.GetLootData( element.properties.inventoryGuid ) )
		end
	end )
	lootDetailsPanel.id = "lootCard_" .. menu
	scaleNode:addElement( lootDetailsPanel )
	self.lootDetailsPanel = lootDetailsPanel
	
	lootDetailsPanel.properties = {}
	LUI.InheritCopy( lootDetailsPanel.properties, controller )
	lootDetailsPanel:registerEventHandler( "gain_focus", cacEditWeaponSelect_gainFocusHandler )
	lootDetailsPanel:registerEventHandler( "button_action", cacEditWeaponSelect_SelectWeaponPressed )
	self.button = lootDetailsPanel
	return self
end

local f0_local6 = function ( f16_arg0, f16_arg1, f16_arg2, f16_arg3, f16_arg4 )
	local f16_local0 = LUI.InventoryCard.Style.CacSelectWeaponCard
	local f16_local1, f16_local2 = nil
	if f16_arg2 and f16_arg3 then
		local f16_local3 = f16_arg0.weaponInfos[f16_arg2]
		local f16_local4 = f16_local3.lootInfos[f16_arg3]
		if f16_local4 then
			f16_local1 = {
				weaponIndex = f16_arg2,
				lootIndex = f16_arg3,
				weaponName = f16_local3.weaponName,
				lootName = f16_local4.lootName,
				inventoryGuid = f16_local4.inventoryGuid,
				lockState = f16_local4.lockState,
				lockStatus = f16_local4.lockStatus,
				unlockMessage = f16_local4.unlockMessage,
				isDuplicate = f16_local4.isDuplicate,
				isEquipped = f16_local4.isEquipped,
				isRestricted = f16_local4.isRestricted
			}
			f16_local2 = {
				inventoryGuid = f16_local3.weaponGUID
			}
		end
	end
	return {
		type = "UIElement",
		id = "node_" .. f16_arg1,
		states = {
			default = f16_arg4,
			focused = {
				scale = 1,
				alpha = 1
			},
			unfocused = {
				scale = -0.3,
				alpha = 0.5
			},
			hidden = {
				alpha = 0
			}
		},
		properties = f16_local1,
		children = {
			{
				type = "InventoryCard",
				id = "lootCard_" .. f16_arg1,
				properties = {
					cardStyle = f16_local0,
					cardIndex = f16_arg2,
					cardWidth = f16_arg4.width,
					cardHeight = f16_arg4.height,
					cardX = 0,
					cardY = 0,
					initData = f16_local2
				},
				handlers = {
					button_action = SelectNewWeaponClass,
					inventory = function ( f17_arg0, f17_arg1 )
						if f17_arg1.inventoryEventType == LUI.InventoryEventType.InventoryModified or f17_arg1.inventoryEventType == LUI.InventoryEventType.ProductsUpdated then
							LUI.InventoryCard.SetData( f17_arg0, LUI.InventoryUtils.GetLootData( f17_arg0.properties.inventoryGuid ) )
						end
					end
					
				}
			}
		}
	}
end

local f0_local7 = function ( f18_arg0, f18_arg1, f18_arg2, f18_arg3, f18_arg4 )
	local f18_local0 = Cac.GetWeaponGuid( f18_arg0.weaponCategory, f18_arg2 )
	if f18_local0 then
		local f18_local1, f18_local2, f18_local3 = Cac.GetClassItemLockState( f18_arg0.exclusiveController, f18_local0, LUI.CacLayout.ClassLoc, f18_arg0.weaponCategory, f18_arg2 )
		if f18_local1 ~= "Hidden" then
			if not f18_arg0.weaponInfos[f18_arg1] then
				f18_arg0.weaponInfos[f18_arg1] = f18_arg4
			end
			local f18_local4 = false
			local f18_local5 = false
			local f18_local6 = f18_arg0.weaponInfos[f18_arg1]
			local f18_local7 = Cac.GetLootRarity( f18_local0 )
			local f18_local8 = Cac.GetWeaponName( f18_arg0.weaponCategory, f18_arg2 )
			local f18_local9 = Engine.Inventory_GetItemTypeByReference( f18_arg2 ) == Cac.InventoryItemType.Entitlement
			if Cac.IsWeaponEquippedInOtherSlot( f18_arg0.storageCategory, f18_local6.weaponName, LUI.CacLayout.ClassLoc ) then
				f18_local4 = true
				f18_local5 = true
				f18_local3 = "Weapon already equipped"
			else
				f18_local5 = Cac.GetWeaponNameFromLootName( Cac.GetEquippedWeapon( f18_arg0.storageCategory, f18_arg1, LUI.CacLayout.ClassLoc ) ) == f18_local6.weaponName
			end
			local f18_local10 = false
			if LUI.CacDataProvider.GetRestricted( f18_arg0.weaponCategory, f18_arg2 ) then
				f18_local10 = true
				f18_arg0.haveRestrictedItems = true
			end
			local f18_local11 = f18_local6.lootInfos
			f18_local11[#f18_local11 + 1] = {
				lootName = f18_arg2,
				inventoryGuid = f18_local0,
				lockState = f18_local1,
				lockStatus = f18_local2,
				unlockMessage = f18_local3,
				isDuplicate = f18_local4,
				isEquipped = f18_local5,
				isRestricted = f18_local10,
				name = f18_local8,
				lootRarity = f18_local7,
				isEntitlement = f18_local9
			}
		end
	end
end

function UpdateWeaponColumn( f19_arg0 )
	local f19_local0 = f19_arg0.wpnColumnList:getFirstChild()
	while f19_local0 ~= nil do
		local f19_local1 = "visual_unfocused"
		if f19_local0.properties.weaponIndex == WeaponSelectData.WeaponIndex then
			f19_local1 = "visual_focused"
		end
		f19_local0:processEvent( {
			name = f19_local1,
			dispatchChildren = true
		} )
		f19_local0 = f19_local0:getNextSibling()
	end
end

function UpdateWeaponLootCard( f20_arg0, f20_arg1 )
	local f20_local0 = f20_arg0.lootDetailsPanel
	LUI.LootDetailsPanel.Update( f20_local0, f20_arg1 )
	if f20_arg1 ~= nil then
		local f20_local1 = f20_local0.properties.weaponInfos[WeaponSelectData.WeaponIndex]
		local f20_local2 = f20_local1.lootInfos[f20_arg1.lootDataIndex]
		local f20_local3 = f20_local0.properties
		if f20_local2 then
			f20_local3.weaponIndex = WeaponSelectData.WeaponIndex
			f20_local3.lootIndex = f20_arg1.lootDataIndex
			f20_local3.weaponName = f20_local1.weaponName
			f20_local3.lootName = f20_local2.lootName
			f20_local3.inventoryGuid = f20_local2.inventoryGuid
			f20_local3.lockState = f20_local2.lockState
			f20_local3.lockStatus = f20_local2.lockStatus
			f20_local3.unlockMessage = f20_local2.unlockMessage
			f20_local3.isDuplicate = f20_local2.isDuplicate
			f20_local3.isEquipped = f20_local2.isEquipped
		else
			f20_arg0.scaleNode:animateToState( "default" )
		end
	else
		f20_arg0.scaleNode:animateToState( "default" )
	end
end

function SetWeaponLootCardsData( f21_arg0, f21_arg1 )
	local f21_local0 = f21_arg0.properties.weaponInfos[WeaponSelectData.WeaponIndex].lootInfos
	local f21_local1 = {}
	for f21_local2 = 1, #f21_local0, 1 do
		local f21_local5 = LUI.InventoryUtils.GetLootData( f21_local0[f21_local2].inventoryGuid )
		f21_local5.lootDataIndex = f21_local2
		f21_local1[#f21_local1 + 1] = f21_local5
	end
	if f21_arg1 then
		HorizSlideListSetData( f21_arg0.lootSlider, f21_local1, UpdateWeaponLootCard, false, WeaponSelectData.LootIndex )
	else
		HorizSlideListUpdateData( f21_arg0.lootSlider, f21_local1, false, WeaponSelectData.LootIndex )
	end
end

function cacEditSelectWeaponChildrenFeeder_listChildBuilder( f22_arg0, f22_arg1 )
	return f0_local6( f22_arg0, "weapon_" .. f22_arg1, f22_arg1, 1, {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		width = WeaponSelectData.WeaponWidth,
		height = WeaponSelectData.WeaponHeight,
		scale = 0,
		alpha = 1
	} )
end

function GetAmountVisibleWeapons( f23_arg0 )
	local f23_local0 = 0
	for f23_local4, f23_local5 in pairs( f23_arg0.weaponInfos ) do
		if f23_local5.lootInfos[1] then
			f23_local0 = f23_local0 + 1
		end
	end
	return f23_local0
end

function WeaponVertListFeeder( f24_arg0 )
	local f24_local0 = {}
	for f24_local4, f24_local5 in pairs( f24_arg0.weaponInfos ) do
		if f24_local5.lootInfos[1] then
			f24_local0[#f24_local0 + 1] = cacEditSelectWeaponChildrenFeeder_listChildBuilder( f24_arg0, f24_local4 )
		end
	end
	return f24_local0
end

function cacEditSelectWeaponChildrenFeeder_SortLootInfosComparer( f25_arg0 )
	return function ( f26_arg0, f26_arg1 )
		if f26_arg0.lootName == f25_arg0 then
			return true
		elseif f26_arg1.lootName == f25_arg0 then
			return false
		elseif f26_arg0.isEntitlement ~= f26_arg1.isEntitlement then
			if f26_arg0.isEntitlement then
				return true
			elseif f26_arg1.isEntitlement then
				return false
			end
		end
		if f26_arg0.lootRarity == f26_arg1.lootRarity then
			return string.lower( f26_arg0.name ) < string.lower( f26_arg1.name )
		end
		return f26_arg0.lootRarity < f26_arg1.lootRarity
	end
	
end

function cacEditSelectWeaponChildrenFeeder( f27_arg0 )
	local f27_local0 = {}
	local f27_local1 = f27_arg0.exclusiveController
	if not f27_local1 then
		DebugPrint( "[WARNING] CAC: using controller index 0, this is only ok if you are editing a menu" )
		f27_arg0.exclusiveController = 0
	end
	local f27_local2 = Cac.GetAllDefinedAndValidWeapons( f27_arg0.weaponCategory, f27_arg0.weaponType, LUI.CacLayout.ClassLoc, nil, f27_arg0.overrideContext.GetAllDefinedAndValidWeaponsFilter, f27_local1 )
	WeaponSelectData.LootIndexHistory = {}
	f27_arg0.weaponInfos = {}
	WeaponSelectData.CategoryIndex = f27_arg0.storageCategory
	WeaponSelectData.WeaponIndex = 1
	WeaponSelectData.LootIndex = 1
	local f27_local3 = Cac.Weapons[f27_arg0.storageCategory].Selected
	local f27_local4 = f27_local3[f27_local3[f27_arg0.weaponType]]
	for f27_local18, f27_local19 in pairs( f27_local2 ) do
		local f27_local20 = f27_local19[1]
		local f27_local21 = f27_local19[2]
		local f27_local22 = #f27_arg0.weaponInfos + 1
		local f27_local23 = Cac.GetWeaponGuid( f27_arg0.weaponCategory, f27_local20 )
		if f27_local23 then
			local f27_local8, f27_local9, f27_local10 = Cac.GetClassItemLockState( f27_arg0.exclusiveController, f27_local23, LUI.CacLayout.ClassLoc, f27_arg0.weaponCategory, f27_local20 )
			local f27_local11 = {
				weaponName = f27_local20,
				weaponGUID = f27_local23,
				lootInfos = {}
			}
			f0_local7( f27_arg0, f27_local22, f27_local20, f27_local4, f27_local11 )
			local f27_local12 = true
			if f27_arg0.overrideContext and f27_arg0.overrideContext.DisablePreorderWeapons then
				f27_local12 = false
			end
			if f27_local12 then
				local f27_local13 = 3
				while f27_local19[f27_local13] do
					f0_local7( f27_arg0, f27_local22, f27_local19[f27_local13], f27_local4, f27_local11 )
					f27_local13 = f27_local13 + 1
				end
			end
			for f27_local13 = 1, f27_local21, 1 do
				f0_local7( f27_arg0, f27_local22, f27_local20 .. "loot" .. f27_local13 - 1, f27_local4, f27_local11 )
			end
			local f27_local13 = f27_arg0.weaponInfos[f27_local22]
			if f27_local13 ~= nil then
				local f27_local14 = f27_local13.lootInfos
				table.sort( f27_local14, cacEditSelectWeaponChildrenFeeder_SortLootInfosComparer( f27_local20 ) )
				for f27_local15 = 1, #f27_local14, 1 do
					if f27_local14[f27_local15].lootName == f27_local4 then
						WeaponSelectData.WeaponIndex = f27_local22
						WeaponSelectData.LootIndex = f27_local15
					end
				end
			end
		end
	end
	f27_local0[#f27_local0 + 1] = {
		type = "UIVerticalNetworkedPane",
		id = "cacEditSelectWeapon_weaponListPane",
		states = {
			default = {
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false,
				left = WeaponSelectData.WeaponLeft,
				top = WeaponSelectData.WeaponTop,
				width = WeaponSelectData.WeaponWidth,
				height = WeaponSelectData.WeaponHeight * WeaponSelectData.WeaponListMaxCount,
				scale = 0,
				alpha = 1
			}
		},
		children = {
			{
				type = "UIVerticalList",
				id = "cacEditSelectWeapon_weaponList",
				states = {
					default = {
						leftAnchor = true,
						topAnchor = true,
						rightAnchor = true,
						bottomAnchor = true,
						scale = 0,
						alpha = 1
					}
				},
				childrenFeeder = WeaponVertListFeeder
			}
		}
	}
	return f27_local0
end

local f0_local8 = 125
local f0_local9 = 26
local f0_local10 = 10
local f0_local11 = function ( f28_arg0, f28_arg1, f28_arg2 )
	local f28_local0 = CoD.TextSettings.TitleFontSmall
	local f28_local1 = Colors.s1.text_unfocused
	local f28_local2 = nil
	local f28_local3 = {}
	if f28_arg2 then
		f28_local1 = Colors.s1.text_focused
		f28_local3[#f28_local3 + 1] = {
			type = "UIImage",
			id = "bkg_color",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					color = Colors.s1.background_focused,
					alpha = Colors.s1.background_focused.a
				}
			}
		}
		f28_local2 = MBh.AnimateToState( "expand", 0 )
	end
	f28_local3[#f28_local3 + 1] = {
		type = "UIText",
		id = "text",
		properties = {
			text = f28_arg1
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				font = f28_local0.Font,
				color = f28_local1,
				top = 3,
				height = f28_local0.Height
			}
		}
	}
	return {
		type = "UIElement",
		id = "category_button_" .. f28_arg0,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				width = f0_local8,
				topAnchor = false,
				bottomAnchor = false,
				top = -f0_local9 / 2,
				bottom = f0_local9 / 2
			}
		},
		children = {
			{
				type = "UIBackgroundPanel",
				id = "bkg_panel",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						scale = 0
					},
					expand = {
						scale = 0.13
					}
				},
				handlers = {
					menu_create = f28_local2
				},
				children = f28_local3
			}
		}
	}
end

local f0_local12 = function ( f29_arg0 )
	local f29_local0 = nil
	if f29_arg0 == "Secondary_Attachment" or f29_arg0 == "Secondary_Camo" then
		f29_local0 = "Secondary"
	else
		f29_local0 = "Primary"
	end
	return f29_local0
end

local f0_local13 = function ( f30_arg0, f30_arg1 )
	local f30_local0 = f30_arg1.itemCardImage
	local f30_local1 = f30_arg1.icon
	local f30_local2 = f30_arg1.desc or ""
	local f30_local3 = f30_arg1.descIcon
	if not f30_local3 then
		f30_local3 = RegisterMaterial( "ui_transparent" )
	end
	local f30_local4 = f30_arg1.itemName
	local f30_local5 = f30_arg0:getChildById( "cacEditSelectItemCard_icon" )
	if f30_local0 ~= nil then
		f30_local5:setImage( f30_local0 )
		f30_local5:animateToState( "card_image" )
	elseif f30_local1 ~= nil then
		f30_local5:setImage( f30_local1 )
		if f30_arg0.properties.weaponCategory == "StreakModules" then
			f30_local5:animateToState( "module_icon" )
			cacEditWeaponSelect_UpdateEquippedModuleIcons( f30_arg0 )
		else
			f30_local5:animateToState( "icon" )
		end
	else
		f30_local5:animateToState( "default" )
	end
	local f30_local6 = f30_arg0:getChildById( "cacEditSelectItemCard_desc" )
	if f30_arg0.properties.weaponCategory == "StreakModules" then
		f30_local2 = f30_local2 .. "\n" .. Engine.Localize( "LUA_MENU_COST" ) .. ": " .. Cac.GetEquippedStreakAndModuleCost( f30_arg0.properties.selectedWeaponIndex, LUI.CacLayout.ClassLoc )
	end
	f30_local6:setText( f30_local2 )
	local f30_local7 = f30_arg0:getChildById( "cacEditSelectItemCard_descIcon" )
	f30_local7:setImage( f30_local3 )
	local f30_local8 = f30_arg0:getChildById( "cacEditSelectItemCard_name" )
	f30_local8:setText( f30_local4 )
end

function CacEditSelectItemCard( f31_arg0 )
	local f31_local0 = 229
	local f31_local1 = 196
	local f31_local2 = 244
	local f31_local3 = -(f31_local0 + 50)
	local f31_local4 = (f31_local1 - f31_local2) / 2
	local f31_local5 = 75
	local f31_local6 = -25
	local f31_local7 = f31_local0 - 5
	local f31_local8 = 15
	local f31_local9 = CoD.TextSettings.TitleFontMediumLarge
	local f31_local10 = CoD.TextSettings.TitleFontTinyBold
	local f31_local11 = 60
	local f31_local12 = 32
	local f31_local13 = f31_local3 + 70
	local f31_local14 = f31_local1 - f31_local12 - 8
	local f31_local15 = "CacEditSelectItemCard"
	local f31_local16 = {
		item_card_update = f0_local13
	}
	local f31_local17 = {
		type = "UIImage",
		id = "cacEditSelectItemCard_icon",
		states = {
			default = {
				leftAnchor = false,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = f31_local3,
				right = f31_local3 + f31_local2,
				top = f31_local4,
				bottom = f31_local4 + f31_local2,
				alpha = 0,
				scale = 0
			},
			card_image = {
				alpha = 1
			},
			icon = {
				alpha = 1
			},
			module_icon = {
				leftAnchor = false,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = f31_local3,
				right = f31_local3 + f31_local2,
				top = f31_local4,
				bottom = f31_local4 + f31_local2,
				scale = -0.6,
				alpha = 0
			}
		}
	}
	if f31_arg0 then
		f31_local15 = "CacEditSelectWildcardItemCard"
		f31_local16 = {
			wildcard_item_card_update = f0_local13
		}
		f31_local17 = {
			type = "UIImage",
			id = "cacEditSelectItemCard_icon",
			states = {
				default = {
					alpha = 0
				},
				card_image = {
					leftAnchor = false,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = -f31_local0,
					right = f31_local0,
					top = 0,
					bottom = f31_local1,
					alpha = 1
				},
				icon = {
					leftAnchor = false,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = f31_local3,
					right = f31_local3 + f31_local2,
					top = f31_local4,
					bottom = f31_local4 + f31_local2,
					alpha = 1
				}
			}
		}
	end
	return {
		type = "UIElement",
		id = f31_local15,
		properties = {},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true
			}
		},
		handlers = f31_local16,
		children = {
			{
				type = "UIBackgroundPanel",
				id = "cacEditSelectItemCard_border",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -f31_local0,
						right = f31_local0,
						top = 0,
						bottom = f31_local1
					}
				}
			},
			{
				type = "UIImage",
				id = "cacEditSelectItemCard_scoreStreakIcon",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = f31_local3,
						right = f31_local3 + f31_local2,
						top = f31_local4,
						bottom = f31_local4 + f31_local2,
						alpha = 0
					},
					visible = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "cacEditSelectItemCard_moduleIcon2",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = f31_local13,
						right = f31_local13 + f31_local12,
						top = f31_local14,
						bottom = f31_local14 + f31_local12,
						alpha = 0
					},
					visible = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "cacEditSelectItemCard_moduleIcon1",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = f31_local13 + f31_local12,
						right = f31_local13 + f31_local12 + f31_local12,
						top = f31_local14,
						bottom = f31_local14 + f31_local12,
						alpha = 0
					},
					visible = {
						alpha = 1
					}
				}
			},
			{
				type = "UIImage",
				id = "cacEditSelectItemCard_moduleIcon0",
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = f31_local13 + f31_local12 * 2,
						right = f31_local13 + f31_local12 + f31_local12 * 2,
						top = f31_local14,
						bottom = f31_local14 + f31_local12,
						alpha = 0
					},
					visible = {
						alpha = 1
					}
				}
			},
			f31_local17,
			{
				type = "UIText",
				id = "cacEditSelectItemCard_name",
				properties = {
					text = ""
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						rightAnchor = false,
						bottomAnchor = false,
						left = f31_local6,
						right = f31_local7,
						top = f31_local8,
						bottom = f31_local8 + f31_local9.Height,
						horizontalAlignment = LUI.HorizontalAlignment.Left,
						verticalAlignment = LUI.VerticalAlignment.Top,
						font = f31_local9.Font,
						color = Colors.white
					}
				}
			},
			{
				type = "UIImage",
				id = "line",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						rightAnchor = false,
						bottomAnchor = false,
						left = f31_local6,
						right = f31_local7,
						top = f31_local11,
						bottom = f31_local11 + 1,
						color = Colors.white,
						alpha = 0.3
					}
				}
			},
			{
				type = "UIText",
				id = "cacEditSelectItemCard_desc",
				properties = {
					text = ""
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						rightAnchor = false,
						bottomAnchor = false,
						left = f31_local6,
						right = f31_local7,
						top = f31_local5,
						bottom = f31_local5 + f31_local10.Height,
						horizontalAlignment = LUI.HorizontalAlignment.Left,
						verticalAlignment = LUI.VerticalAlignment.Top,
						font = f31_local10.Font,
						color = Colors.white
					}
				}
			},
			{
				type = "UIImage",
				id = "cacEditSelectItemCard_descIcon",
				states = {
					default = {
						topAnchor = true,
						leftAnchor = false,
						rightAnchor = false,
						bottomAnchor = false,
						left = f31_local6,
						right = f31_local7,
						top = f31_local5,
						bottom = f31_local5 + f31_local10.Height,
						horizontalAlignment = LUI.HorizontalAlignment.Left,
						verticalAlignment = LUI.VerticalAlignment.Top,
						font = f31_local10.Font,
						color = Colors.white,
						material = RegisterMaterial( "ui_transparent" )
					}
				}
			}
		}
	}
end

function CacEditSelectWildcardItemCard()
	return CacEditSelectItemCard( true )
end

local f0_local14 = function ( f33_arg0 )
	local f33_local0 = 8
	return {
		type = "UIImage",
		id = "dot_" .. f33_arg0,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = 0,
				left = (f33_arg0 - 1) * (f33_local0 + 8),
				height = f33_local0,
				width = f33_local0,
				color = {
					Colors.white
				},
				alpha = 0.3
			},
			active = {
				alpha = 1
			},
			hidden = {
				alpha = 0
			}
		},
		handlers = {
			leftmousedown = SelectNewWeaponDot
		}
	}
end

local f0_local15 = function ( f34_arg0, f34_arg1 )
	local f34_local0 = #f34_arg1.weaponData.weaponInfos[WeaponSelectData.WeaponIndex].lootInfos
	for f34_local1 = f34_arg0:getNumChildren() + 1, f34_local0, 1 do
		local f34_local4 = LUI.MenuBuilder.buildItemsForceNew( f0_local14( f34_local1 ), f34_arg0.properties, f34_arg0, f34_local1 - 1, false )
		f34_local4:close()
		f34_arg0:addElement( f34_local4 )
	end
	local f34_local1 = f34_arg0:getFirstChild()
	local f34_local2 = 1
	while f34_local1 ~= nil do
		if f34_local0 < f34_local2 or f34_local0 == 1 then
			f34_local1:animateToState( "hidden", 0 )
		elseif f34_local2 == WeaponSelectData.LootIndex then
			f34_local1:animateToState( "active", 200 )
		else
			f34_local1:animateToState( "default", 200 )
		end
		f34_local1:setHandleMouseButton( true )
		f34_local2 = f34_local2 + 1
		f34_local1 = f34_local1:getNextSibling()
	end
end

local f0_local16 = function ( f35_arg0, f35_arg1 )
	return {
		type = "UIElement",
		id = "cacEditSelectWeapon_lootScrollDots",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = f35_arg0,
				left = f35_arg1
			}
		},
		handlers = {
			loot_dots_refresh = f0_local15
		}
	}
end

local f0_local17 = function ( f36_arg0, f36_arg1, f36_arg2, f36_arg3, f36_arg4 )
	return {
		type = "LootDetailsPanel",
		id = "cacEditSelect_wpnDetails",
		properties = {
			panelX = f36_arg1,
			panelY = f36_arg0,
			panelWidth = f36_arg2 or 312,
			panelHeight = f36_arg3 or 318,
			style = f36_arg4
		}
	}
end

function cacEditWeaponSelect_createMenu_Factory( f37_arg0, f37_arg1, f37_arg2 )
	local f37_local0 = S1MenuDims.menu_extras_left + S1MenuDims.safe_area_horz + 630
	local f37_local1 = S1MenuDims.menu_top + S1MenuDims.safe_area_vert
	local f37_local2 = 17 + 50
	local f37_local3 = 224
	local f37_local4 = false
	local f37_local5 = 5
	local f37_local6 = 8
	local f37_local7 = nil
	if f37_arg1 == "Primary" or f37_arg1 == "Secondary" then
		f37_local7 = MenuType.WeaponSelect
	elseif f37_arg1 == "Primary_Attachment" or f37_arg1 == "Secondary_Attachment" then
		f37_local7 = MenuType.Attachment
		f37_local5 = 7
	elseif f37_arg1 == "Wildcard" then
		f37_local7 = MenuType.WildcardItem
		f37_local4 = true
		f37_local5 = 6
	elseif f37_arg1 == "StreakModules" then
		f37_local7 = MenuType.GenericItem
		f37_local6 = 12
	elseif f37_arg1 == "Primary_Camo" or f37_arg1 == "Secondary_Camo" then
		f37_local7 = MenuType.Camo
		f37_local5 = 7
	elseif f37_arg1 == "Primary_Reticle" or f37_arg1 == "Secondary_Reticle" then
		f37_local7 = MenuType.Reticle
	else
		if f37_arg1 == "Streak" then
			f37_local5 = 6
		end
		f37_local7 = MenuType.GenericItem
	end
	return function ()
		local f38_local0 = Cac.Weapons[f37_arg1].Indices[f37_arg2] - 1
		if f38_local0 == 0 then
			f38_local0 = #Cac.Weapons[f37_arg1].Keys
		end
		local f38_local1 = Cac.Weapons[f37_arg1].Indices[f37_arg2] + 1
		if #Cac.Weapons[f37_arg1].Keys < f38_local1 then
			f38_local1 = 1
		end
		local f38_local2 = {
			type = "UIVerticalNetworkedPane",
			id = "cacEditSelect_" .. f37_arg0 .. "_" .. f37_arg2,
			properties = {
				storageCategory = f37_arg0,
				weaponCategory = f37_arg1,
				weaponType = f37_arg2,
				selectMenuType = f37_local7,
				weaponTypePrev = Cac.Weapons[f37_arg1].Keys[f38_local0],
				weaponTypeNext = Cac.Weapons[f37_arg1].Keys[f38_local1]
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true
				}
			},
			children = {}
		}
		if Engine.GetDvarString( "virtualLobbyMap" ) == "mp_virtual_lobby" then
			f38_local2.children[#f38_local2.children + 1] = {
				type = "UITiledImage",
				id = "cacEditSelect_tiledPlusBg",
				properties = {
					tileHorizontally = true,
					tileVertically = true,
					squareSize = 128
				},
				states = {
					default = {
						material = RegisterMaterial( "s1_cac_bg_plus_tileable" ),
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 100,
						top = 100,
						bottom = 0,
						alpha = 0.3
					}
				}
			}
			f38_local2.children[#f38_local2.children + 1] = {
				type = "UIImage",
				id = "cacEditSelect_overlayLensFlare",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = RegisterMaterial( "s1_bg_menu_lens_flare" )
					},
					anim_state_a = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = -150,
						right = 150,
						top = -10,
						bottom = 10
					},
					anim_state_b = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = -50,
						right = 0,
						top = -20,
						bottom = 0
					},
					anim_state_c = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 50,
						top = 0,
						bottom = 20
					}
				},
				handlers = {
					menu_create = MBh.AnimateLoop( {
						{
							"anim_state_a",
							9000,
							true,
							true
						},
						{
							"anim_state_b",
							9000,
							true,
							true
						},
						{
							"anim_state_a",
							9000,
							true,
							true
						},
						{
							"anim_state_c",
							5000,
							true,
							true
						}
					} )
				}
			}
		end
		local f38_local3 = CoD.TextSettings.TitleFontMediumLargeBold.Height
		if Engine.IsPS3() then
			f38_local3 = f38_local3 * 0.85
		end
		f38_local2.children[#f38_local2.children + 1] = {
			type = "UIText",
			id = "cacEditSelect_headerText",
			properties = {
				text = "",
				textStyle = CoD.TextStyle.ForceUpperCase
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = DesignGridDims.vert_gutter,
					left = S1MenuDims.safe_area_horz,
					height = f38_local3,
					horizontalAlignment = LUI.HorizontalAlignment.Left,
					verticalAlignment = LUI.VerticalAlignment.Middle,
					font = CoD.TextSettings.TitleFontMediumLargeBold.Font,
					color = Colors.s1.text_unfocused,
					alpha = 0.6
				}
			}
		}
		if f37_local7 == MenuType.WeaponSelect then
			f38_local2.children[#f38_local2.children + 1] = {
				type = "UIElement",
				id = "cacEditSelect_items",
				childrenFeeder = cacEditSelectWeaponChildrenFeeder,
				states = {
					default = {
						horizontalAlignment = LUI.HorizontalAlignment.Center,
						leftAnchor = true,
						rightAnchor = false,
						left = S1MenuDims.safe_area_horz,
						topAnchor = true,
						bottomAnchor = false,
						top = f37_local1
					}
				},
				handlers = {
					gamepad_button = cacEditWeaponSelect_gamepadButtonHandler( MBh.Property( "storageCategory" ), MBh.Property( "weaponTypePrev" ), MBh.Property( "weaponTypeNext" ) ),
					menu_create = cacEditWeaponSelect_menuCreate,
					element_refresh = cacEditWeaponSelect_update_handler,
					tab_selected = handleTabSelect
				}
			}
			if #Cac.Weapons[f37_arg1] > 1 then
				f38_local2.children[#f38_local2.children + 1] = {
					type = "cac_shared_elems",
					id = "cacEditSelect_categoryBrowser",
					states = {
						default = {
							leftAnchor = false,
							rightAnchor = false,
							left = -300,
							right = 300,
							topAnchor = true,
							bottomAnchor = false,
							top = 20,
							height = 100
						}
					}
				}
			end
		else
			local f38_local4 = {}
			if f37_local7 == MenuType.Attachment then
				f38_local4 = {
					leftAnchor = true,
					rightAnchor = false,
					left = S1MenuDims.safe_area_horz + CoD.DesignGridHelper( f37_local5, 1 ),
					topAnchor = true,
					bottomAnchor = false,
					top = S1MenuDims.safe_area_vert + 60 - 6
				}
			elseif f37_local7 == MenuType.Camo then
				f38_local4 = {
					leftAnchor = true,
					rightAnchor = false,
					left = S1MenuDims.safe_area_horz + CoD.DesignGridHelper( f37_local5, 1 ),
					topAnchor = true,
					bottomAnchor = false,
					top = S1MenuDims.safe_area_vert + 60 - 6
				}
			else
				f38_local4 = {
					leftAnchor = false,
					rightAnchor = false,
					left = -0.5 * LUI.mp_menus.s1CacEditButton.CacEditSelectDims.itemWidth * f37_local5,
					topAnchor = true,
					bottomAnchor = false,
					top = 320
				}
			end
			f38_local2.children[#f38_local2.children + 1] = {
				type = "UIGrid",
				id = "cacEditSelect_items",
				childrenFeeder = cacEditSelectChildrenFeeder,
				properties = {
					elementsPerRow = f37_local5,
					rowHeight = LUI.mp_menus.s1CacEditButton.CacEditSelectDims.itemHeight,
					hAlign = LUI.HorizontalAlignment.Left,
					vAlign = LUI.VerticalAlignment.Top,
					disableHWrap = false,
					disableVWrap = false,
					thumbnailFillButton = f37_local4,
					regOffset = f37_local6
				},
				states = {
					default = f38_local4
				},
				handlers = {
					gamepad_button = cacEditWeaponSelect_gamepadButtonHandler( MBh.Property( "storageCategory" ), MBh.Property( "weaponTypePrev" ), MBh.Property( "weaponTypeNext" ) ),
					menu_create = cacEditWeaponSelect_menuCreate,
					element_refresh = cacEditWeaponSelect_update_handler
				}
			}
		end
		f38_local2.children[#f38_local2.children + 1] = {
			type = "UIElement",
			id = "pick12_container",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					top = S1MenuDims.safe_area_vert
				}
			},
			children = {
				{
					type = "CacItemCount",
					id = "cacEditSelect_pickCounter",
					handlers = {
						element_refresh = function ( f39_arg0, f39_arg1 )
							f39_arg0:Refresh()
						end
					}
				}
			}
		}
		if f37_local7 == MenuType.WeaponSelect then
			f38_local2.children[#f38_local2.children + 1] = f0_local16( f37_local1 + WeaponSelectData.WeaponTop + WeaponSelectData.WeaponLootPanelHeight + 7, S1MenuDims.safe_area_horz + WeaponSelectData.LootDotsLeft )
		elseif f37_local7 == MenuType.Attachment or f37_local7 == MenuType.Camo then
			f38_local2.children[#f38_local2.children + 1] = f0_local17( S1MenuDims.safe_area_vert + 60, S1MenuDims.safe_area_horz, 300, 436, LUI.LootDetailsPanel.Style.CacWeaponAttachmentPanel )
		else
			local f38_local4 = "CacEditSelectItemCard"
			if f37_local7 == MenuType.WildcardItem then
				f38_local4 = "CacEditSelectWildcardItemCard"
			end
			f38_local2.children[#f38_local2.children + 1] = {
				type = f38_local4,
				id = "cacEditSelect_itemCard",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = 90
					}
				}
			}
		end
		return f38_local2
	end
	
end

local f0_local18 = function ( f40_arg0, f40_arg1 )
	if f40_arg0 and f40_arg0.headerText then
		return Engine.Localize( f40_arg0.headerText )
	elseif f40_arg1 == "Primary" then
		return Engine.ToUpperCase( Engine.Localize( "@MENU_PRIMARY_WEAPONS" ) )
	elseif f40_arg1 == "Secondary" then
		return Engine.ToUpperCase( Engine.Localize( "@MENU_SECONDARY_WEAPONS" ) )
	elseif f40_arg1 == "Primary_Attachment" or f40_arg1 == "Secondary_Attachment" then
		return Engine.Localize( "@MENU_ATTACHMENTS_CAPS" )
	elseif f40_arg1 == "Primary_Camo" or f40_arg1 == "Secondary_Camo" then
		return Engine.Localize( "@MENU_PERSONALIZE_CAPS" )
	elseif f40_arg1 == "Primary_Reticle" or f40_arg1 == "Secondary_Reticle" then
		return Engine.Localize( "@MENU_PERSONALIZE_CAPS" )
	elseif f40_arg1 == "Lethal" then
		return Engine.Localize( "@MENU_EQUIPMENT_CAPS" )
	elseif f40_arg1 == "Tactical" then
		return Engine.Localize( "@MENU_EXO_ABILITY_CAPS" )
	elseif f40_arg1 == "Perk_Slot1" then
		return Engine.Localize( "@MENU_PERKS_CAPS" )
	elseif f40_arg1 == "Perk_Slot2" then
		return Engine.Localize( "@MENU_PERKS_CAPS" )
	elseif f40_arg1 == "Perk_Slot3" then
		return Engine.Localize( "@MENU_PERKS_CAPS" )
	elseif f40_arg1 == "Streak" then
		return Engine.Localize( "@MENU_SCORESTREAKS_CAPS" )
	elseif f40_arg1 == "StreakModules" then
		return Engine.Localize( "@MENU_SCORESTREAK_MODULES_CAPS" )
	elseif f40_arg1 == "Wildcard" then
		return Engine.Localize( "@MENU_WILDCARDS_CAPS" )
	else
		assert( nil, "Invalid weapon category!" )
	end
end

local f0_local19 = function ( f41_arg0, f41_arg1 )
	return Engine.Localize( "@MENU_SCORESTREAK_MODULES_HEADER_TEXT", Cac.GetWeaponName( "Streak", f41_arg0 ), f0_local18( nil, f41_arg1 ) )
end

function cacEditWeaponSelect_menuCreate( f42_arg0, f42_arg1 )
	local f42_local0 = f42_arg0:getParent()
	local f42_local1 = LUI.MenuBuilder.BuildAddChild( f42_local0, {
		type = "button_helper_text_main",
		id = "cacEditSelect_help"
	} )
	local f42_local2 = LUI.FlowManager.IsInStack
	local self = Engine.GetLuiRoot()
	if f42_local2( self.flowManager, "menu_xboxlive_lobby" ) then
		self = LUI.UIElement.new( CoD.CreateState( DesignGridDims.horz_gutter, DesignGridDims.vert_gutter, -DesignGridDims.horz_gutter, -DesignGridDims.vert_gutter, CoD.AnchorTypes.All ) )
		f42_local0:addElement( self )
		LUI.MenuTemplate.AddPartyStatus( self )
	end
	f42_arg0:dispatchEventToRoot( {
		name = "add_button_helper_text",
		button_ref = "button_secondary",
		helper_text = Engine.Localize( "@MENU_BACK" ),
		side = "right",
		clickable = true,
		immediate = true
	} )
	f42_arg0:dispatchEventToRoot( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@MENU_SELECT_CAPS" ),
		side = "right",
		clickable = false,
		showMouseHelp = true,
		immediate = true
	} )
	f42_local2 = f42_arg0:getParent()
	f42_local2 = f42_local2:getChildById( "cacEditSelect_headerText" )
	f42_local2:setText( f0_local18( f42_arg0.properties.overrideContext, f42_arg0.properties.weaponCategory ) )
	if f42_arg0.properties.weaponCategory == "StreakModules" and f42_arg0.properties.scorestreakID then
		f42_local2 = f42_arg0:getParent()
		f42_local2 = f42_local2:getChildById( "cacEditSelect_headerText" )
		f42_local2:setText( f0_local19( f42_arg0.properties.scorestreakID, f42_arg0.properties.weaponCategory ) )
		f42_local2 = f42_arg0:getParent()
		f42_local2 = f42_local2:getChildById( "cacEditSelect_itemCard" )
		self = f42_local2:getChildById( "cacEditSelectItemCard_scoreStreakIcon" )
		self:setImage( RegisterMaterial( Cac.GetWeaponImageName( "Streak", f42_arg0.properties.scorestreakID ) or "ui_transparent" ) )
		self:animateToState( "visible", 0 )
	end
	if f42_arg0.properties.selectMenuType == MenuType.WeaponSelect then
		if not CoD.UsingController() then
			f42_arg0:dispatchEventToRoot( {
				name = "add_button_helper_text",
				button_ref = "button_mousewheel",
				helper_text = Engine.Localize( "@PLATFORM_CAC_CHANGE_WEAPON" ),
				side = "right",
				clickable = false,
				showMouseHelp = true,
				immediate = true
			} )
		end
		f42_arg0.wpnColumnList = f42_arg0:getFirstDescendentById( "cacEditSelectWeapon_weaponList" )
		ListPaging.InitList( f42_arg0.wpnColumnList, WeaponSelectData.WeaponListMaxCount, 17, true )
		UpdateWeaponColumn( f42_arg0 )
		local f42_local4 = LUI.UIHorizontalSlideList.new( CoD.CreateState( 475, 243, 1025, 243, CoD.AnchorTypes.TopLeft ), 3, function ( f43_arg0 )
			return f0_local5( f43_arg0, f42_arg0.properties )
		end, 470 )
		f42_arg0.lootSlider = f42_local4
		f42_arg0:addElement( f42_local4 )
		SetWeaponLootCardsData( f42_arg0, true )
	else
		f42_local2 = 2
		if f42_arg0.properties.selectMenuType == MenuType.Attachment or f42_arg0.properties.selectMenuType == MenuType.Camo then
			f42_local2 = 3
		end
		self = f42_arg0.properties.selectMenuType
		local f42_local4 = MenuType.Reticle
		ListPaging.InitGrid( f42_arg0, f42_local2, 10, false, false, REG14 and {
			containerWidth = 1800,
			containerHeight = 32
		} or nil, nil )
	end
	if f42_arg0.properties.haveRestrictedItems then
		f42_arg0:dispatchEventToRoot( LUI.ButtonHelperText.CommonEvents.addRestrictedHelp )
	end
	cacEditWeaponSelect_setInitialFoci( f42_arg0, f42_arg1 )
	cacEditWeaponSelect_update_handler( f42_arg0, f42_arg1 )
	if f42_arg0.properties.selectMenuType ~= MenuType.WeaponSelect then
		Cac.NotifyVirtualLobby( "weapon_highlighted", "none" )
	end
	if f42_arg0.properties.overrideContext.CustomizeWeaponSelectMenuCreate ~= nil then
		f42_arg0.properties.overrideContext:CustomizeWeaponSelectMenuCreate( f42_arg1 )
	end
end

local f0_local20 = function ( f44_arg0, f44_arg1 )
	if f44_arg1 == 0 then
		return 
	else
		cacEditWeaponSelect_setWpnFocus( f44_arg0, WeaponSelectData.WeaponIndex + f44_arg1 )
	end
end

function cacEditWeaponSelect_setWpnFocus( f45_arg0, f45_arg1 )
	local f45_local0 = WeaponSelectData.WeaponIndex
	if f45_arg1 < 1 or GetAmountVisibleWeapons( f45_arg0.properties ) < f45_arg1 then
		return 
	end
	WeaponSelectData.WeaponIndex = f45_arg1
	WeaponSelectData.LootIndexHistory[WeaponSelectData.CategoryIndex .. "_" .. f45_local0] = WeaponSelectData.LootIndex
	WeaponSelectData.LootIndex = WeaponSelectData.LootIndexHistory[WeaponSelectData.CategoryIndex .. "_" .. f45_arg1] or 1
	UpdateWeaponColumn( f45_arg0 )
	SetWeaponLootCardsData( f45_arg0 )
	f45_arg0:dispatchEventToRoot( {
		name = "loot_dots_refresh",
		weaponData = f45_arg0.properties,
		immediate = true
	} )
	if not CoD.UsingController() then
		f45_arg0.wpnColumnList:processEvent( {
			name = "lose_focus"
		} )
		f45_arg0.lootSlider:processEvent( {
			name = "gain_focus"
		} )
	end
end

function handleTabSelect( f46_arg0, f46_arg1 )
	LUI.FlowManager.RequestAddMenu( f46_arg0, "cacEditSelect_" .. f46_arg1.storageCategory .. "_" .. f46_arg1.weaponType, true, f46_arg0.properties.exclusiveController, true, {
		overrideContext = f46_arg0.properties.overrideContext
	} )
end

function cacEditWeaponSelect_gamepadButtonHandler( f47_arg0, f47_arg1, f47_arg2 )
	local f47_local0 = f47_arg0
	local f47_local1 = f47_arg1
	local f47_local2 = f47_arg2
	return function ( f48_arg0, f48_arg1 )
		if f48_arg0.properties.overrideContext.NeedModalInputFix ~= nil then
			if f48_arg0.properties.overrideContext.NeedModalInputFix() then
				return 
			end
		elseif LUI.FlowManager.IsTopMenuModal() then
			return 
		end
		if f48_arg1.down == true then
			if f48_arg0.properties.selectMenuType == MenuType.WeaponSelect then
				if f48_arg1.button == "down" then
					f0_local20( f48_arg0, 1 )
				elseif f48_arg1.button == "up" then
					f0_local20( f48_arg0, -1 )
				elseif f48_arg1.button == "left" or f48_arg1.button == "right" then
					if not CoD.UsingController() then
						f48_arg0.wpnColumnList:processEvent( {
							name = "lose_focus"
						} )
					end
					f48_arg0.lootSlider:processEvent( {
						name = "gain_focus"
					} )
				end
			end
			if f48_arg1.button == "secondary" then
				f0_local0( f48_arg0, false )
				Engine.PlaySound( "ui_leave_menu" )
			end
		end
		return f48_arg0:dispatchEventToChildren( f48_arg1 )
	end
	
end

function cacEditWeaponSelect_setInitialFoci( f49_arg0, f49_arg1 )
	if f49_arg0.properties.selectMenuType == MenuType.WeaponSelect then
		f49_arg0.lootSlider:processEvent( {
			name = "gain_focus",
			duration = 0
		} )
		if not CoD.UsingController() then
			f49_arg0.wpnColumnList:processEvent( {
				name = "lose_focus",
				duration = 0
			} )
		end
	else
		local f49_local0 = Cac.Weapons[f49_arg0.properties.storageCategory].Selected[f49_arg0.properties.weaponType]
		for f49_local7, f49_local8 in pairs( f49_arg0.vlist.childRecord ) do
			for f49_local4, f49_local5 in pairs( f49_local8.childRecord ) do
				if f49_local5.properties.lootName == f49_local0 then
					f49_local5:processEvent( {
						name = "gain_focus",
						duration = 0
					} )
					return 
				end
			end
		end
		f49_arg0:processEvent( {
			name = "gain_focus"
		} )
	end
end

local f0_local21 = function ( f50_arg0, f50_arg1 )
	for f50_local3, f50_local4 in pairs( f50_arg1 ) do
		if not Cac.AreAttachmentsCompatible( f50_arg0, f50_local4 ) then
			return false
		end
	end
	return true
end

local f0_local22 = function ( f51_arg0, f51_arg1 )
	return Cac.AreGrenadesCompatible( f51_arg0, Cac.GetEquippedWeapon( "Tactical", 0, LUI.CacLayout.ClassLoc ) )
end

local f0_local23 = function ( f52_arg0, f52_arg1 )
	return Cac.AreGrenadesCompatible( f52_arg0, Cac.GetEquippedWeapon( "Lethal", 0, LUI.CacLayout.ClassLoc ) )
end

local f0_local24 = function ( f53_arg0, f53_arg1 )
	return true
end

local f0_local25 = function ( f54_arg0, f54_arg1 )
	for f54_local3, f54_local4 in pairs( f54_arg1 ) do
		if not Cac.AreKillstreakModulesCompatible( f54_arg0, f54_local4 ) then
			return false
		end
	end
	return true
end

local f0_local26 = function ( f55_arg0, f55_arg1 )
	if f55_arg0 == "specialty_wildcard_primaryattachment" then
		local f55_local0 = Cac.GetEquippedWeapon( "Primary", 0, LUI.CacLayout.ClassLoc )
		if f55_local0 == Cac.NullWeaponNames.Primary then
			return false
		elseif not Cac.WeaponHasAttachmentsAvailable( f55_local0 ) then
			return false
		end
	elseif f55_arg0 == "specialty_wildcard_secondaryattachment" then
		local f55_local0 = Cac.GetEquippedWeapon( "Secondary", 0, LUI.CacLayout.ClassLoc )
		if f55_local0 == Cac.NullWeaponName_Secondary then
			return false
		elseif not Cac.WeaponHasAttachmentsAvailable( f55_local0 ) then
			return false
		end
	end
	for f55_local3, f55_local4 in pairs( f55_arg1 ) do
		if not Cac.AreWildcardsCompatible( f55_arg0, f55_local4 ) then
			return false
		end
	end
	return true
end

local f0_local27 = function ( f56_arg0, f56_arg1 )
	for f56_local3, f56_local4 in pairs( f56_arg1 ) do
		if not Cac.ArePerksCompatible( f56_arg0, f56_local4 ) then
			return false
		end
	end
	return true
end

local f0_local28 = function ( f57_arg0, f57_arg1, f57_arg2 )
	local f57_local0 = f57_arg0.properties.weaponType
	local f57_local1 = f57_arg0.properties.selectedWeaponIndex
	local f57_local2 = f57_arg0.properties.weaponCategory
	if f57_local0 == "perk" then
		if f57_local1 == 0 then
			local f57_local3
			if f57_arg2[2] ~= nil and f57_arg2[2] == f57_arg1 then
				f57_local3 = false
			else
				f57_local3 = true
			end
			return f57_local3
		else
			local f57_local3
			if f57_arg2[1] ~= nil and f57_arg2[1] == f57_arg1 then
				f57_local3 = false
			else
				f57_local3 = true
			end
		end
		return f57_local3
	else
		return true
	end
end

local f0_local29 = function ( f58_arg0, f58_arg1, f58_arg2 )
	local f58_local0 = Cac.GetAllEquippedWeapons( f58_arg0.properties.storageCategory, LUI.CacLayout.ClassLoc )
	local f58_local1 = f58_local0
	if f58_arg0.properties.weaponType == "attachment" or f58_arg0.properties.weaponType == "wildcard" then
		f58_local1 = {}
		local f58_local2 = Cac.GetEquippedWeapon( f58_arg0.properties.storageCategory, f58_arg0.properties.selectedWeaponIndex, LUI.CacLayout.ClassLoc )
		for f58_local6, f58_local7 in pairs( f58_local0 ) do
			if f58_local7 ~= f58_local2 then
				f58_local1[#f58_local1 + 1] = f58_local7
			end
		end
	end
	local f58_local2 = 0
	for f58_local6, f58_local7 in pairs( f58_local0 ) do
		if Cac.IsWeaponRequired( f58_arg0.properties.storageCategory, f58_local7, LUI.CacLayout.ClassLoc ) then
			f58_local2 = f58_local2 + 1
		end
	end
	f58_local3 = f58_local2 == Cac.GetWeaponSlotCount( f58_arg0.properties.weaponCategory, LUI.CacLayout.ClassLoc )
	f58_local4 = nil
	if f58_arg0.properties.selectMenuType == MenuType.WeaponSelect then
		f58_local4 = f58_arg0:getFirstChild()
		goto basicblock_16:
	else
		f58_local4 = f58_arg0.vlist:getFirstChild()
		while f58_local4 ~= nil do
			f58_local5 = f58_local4:getFirstChild()
			while f58_local5 ~= nil do
				f58_local6 = nil
				if f58_local5.properties then
					if f58_local5.properties.lootName then
						if f0_local28( f58_arg0, f58_local5.properties.lootName, f58_local0 ) then
							for f58_local10, f58_local11 in pairs( f58_local0 ) do
								if f58_local11 == f58_local5.properties.lootName then
									f58_local5:processEvent( {
										name = "gain_highlight"
									} )
									f58_local6 = 1
									break
								end
							end
						end
						if f58_local6 == nil and f58_local5.properties.lootName ~= "unequip" then
							if f58_local3 then
								f58_local5:processEvent( {
									name = "gain_lowlight"
								} )
								f58_local6 = -1
							elseif f58_arg1 ~= nil and (not f58_arg1( f58_local5.properties.lootName, f58_local1 ) or f58_arg2 ~= nil and not f58_arg1( f58_local5.properties.lootName, Cac.GetAllEquippedWeapons( f58_arg2, LUI.CacLayout.ClassLoc ) )) then
								f58_local5:processEvent( {
									name = "gain_lowlight"
								} )
								f58_local6 = -1
							end
						end
					end
					if f58_local6 == nil then
						f58_local5:processEvent( {
							name = "lose_highlight"
						} )
					end
				end
				f58_local5 = f58_local5:getNextSibling()
			end
			f58_local4 = f58_local4:getNextSibling()
		end
	end
end

function cacEditWeaponSelect_update_handler( f59_arg0, f59_arg1 )
	local f59_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f59_arg0 )
	if f59_local0 and f59_local0.overrideContext and f59_local0.overrideContext.UpdateHandler ~= nil then
		f59_local0.overrideContext.UpdateHandler( f59_arg0, f59_arg1 )
	else
		cacEditWeaponSelect_update( f59_arg0, f59_arg1 )
	end
end

function cacEditWeaponSelect_update( f60_arg0, f60_arg1 )
	local f60_local0 = f60_arg0.properties.storageCategory
	if f60_local0 == "Primary" then
		f0_local29( f60_arg0, nil )
	elseif f60_local0 == "Primary_Attachment" then
		f0_local29( f60_arg0, f0_local21 )
	elseif f60_local0 == "Primary_Camo" then
		f0_local29( f60_arg0, nil )
	elseif f60_local0 == "Primary_Reticle" then
		f0_local29( f60_arg0, nil )
	elseif f60_local0 == "Secondary" then
		f0_local29( f60_arg0, nil )
	elseif f60_local0 == "Secondary_Attachment" then
		f0_local29( f60_arg0, f0_local21 )
	elseif f60_local0 == "Secondary_Camo" then
		f0_local29( f60_arg0, nil )
	elseif f60_local0 == "Secondary_Reticle" then
		f0_local29( f60_arg0, nil )
	elseif f60_local0 == "Lethal" then
		f0_local29( f60_arg0, f0_local22 )
	elseif f60_local0 == "Tactical" then
		f0_local29( f60_arg0, f0_local23 )
	elseif f60_local0 == "Perk_Slot1" then
		f0_local29( f60_arg0, f0_local27 )
	elseif f60_local0 == "Perk_Slot2" then
		f0_local29( f60_arg0, f0_local27 )
	elseif f60_local0 == "Perk_Slot3" then
		f0_local29( f60_arg0, f0_local27 )
	elseif f60_local0 == "Streak" then
		f0_local29( f60_arg0, f0_local24 )
	elseif f60_local0 == "StreakModules" then
		f0_local29( f60_arg0, f0_local25 )
	elseif f60_local0 == "Wildcard" then
		f0_local29( f60_arg0, f0_local26 )
	else
		assert( nil, "Invalid weapon category!" )
	end
end

function cacEditSelect_unequip_gainFocusHandler( f61_arg0, f61_arg1 )
	if f61_arg0.properties.selectMenuType == MenuType.Camo then
		f61_arg0:dispatchEventToRoot( {
			name = "detailsPanelCamoUpdate",
			camoData = nil
		} )
	end
	LUI.UISimpleButtonInternals.gainFocus( f61_arg0, f61_arg1 )
end

function cacEditWeaponSelect_gainFocusHandler( f62_arg0, f62_arg1 )
	if f62_arg0.properties.overrideContext.RestoreLastFocusedFix ~= nil then
		f62_arg0 = f62_arg0.properties.overrideContext:RestoreLastFocusedFix( f62_arg1 )
	end
	if string.find( f62_arg0.id, "lootCard" ) ~= nil then
		LUI.UIButton.gainFocus( f62_arg0, f62_arg1 )
	else
		LUI.UISimpleButtonInternals.gainFocus( f62_arg0, f62_arg1 )
	end
	Cac.Weapons[f62_arg0.properties.storageCategory].Selected.weaponType = f62_arg0.properties.weaponType
	Cac.Weapons[f62_arg0.properties.storageCategory].Selected[f62_arg0.properties.weaponType] = f62_arg0.properties.weaponName
	Cac.Weapons[f62_arg0.properties.storageCategory].Selected[f62_arg0.properties.weaponName] = f62_arg0.properties.lootName
	if f62_arg0.properties.lockStatus == Cac.ItemLockStatus.DlcRequired then
		local f62_local0 = nil
		if f62_arg0.properties.inventoryGuid then
			f62_local0 = LUI.InventoryUtils.GetLootData( f62_arg0.properties.inventoryGuid )
		else
			f62_local0 = LUI.InventoryUtils.GetLootData( nil, nil, {
				Type = cacEditWeaponSelect_WeaponTypeToItemType( f62_arg0.properties.weaponType ),
				ItemId = Cac.GetUnlockItemRef( LUI.CacLayout.ClassLoc, f62_arg0.properties.weaponCategory, f62_arg0.properties.lootName )
			} )
		end
		if f62_local0 and f62_local0.lockStatus == Cac.ItemLockStatus.DlcRequired and f62_local0.dlcRequirement then
			f62_arg0:dispatchEventToRoot( {
				name = "add_button_helper_text",
				button_ref = "button_action",
				helper_text = Engine.Localize( "@LUA_MENU_PURCHASE_CAPS" ),
				side = "right",
				clickable = false,
				showMouseHelp = true,
				immediate = true
			} )
		end
	elseif not Engine.IsPC() and Engine.GetDvarString( "igs_asd_packName" ) ~= "" and f62_arg0.properties.lockStatus == Cac.ItemLockStatus.RequiredItemNotPresent then
		f62_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_action",
			helper_text = Engine.Localize( "@LUA_MENU_PURCHASE_ASD" ),
			side = "right",
			clickable = false,
			showMouseHelp = true,
			immediate = true
		} )
	else
		f62_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_action",
			helper_text = Engine.Localize( "@MENU_SELECT_CAPS" ),
			side = "right",
			clickable = false,
			showMouseHelp = true,
			immediate = true
		} )
	end
	local f62_local0 = f0_local3( f62_arg0 )
	if f62_local0 then
		f62_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_alt2",
			helper_text = Engine.Localize( "@MENU_CUSTOMIZE_CAPS" ),
			side = "right",
			clickable = true,
			immediate = true,
			func = f62_local0
		} )
	else
		f62_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_alt2",
			helper_text = "",
			side = "right",
			clickable = true,
			immediate = true
		} )
	end
	if f62_arg0.properties.weaponCategory == "Primary" or f62_arg0.properties.weaponCategory == "Secondary" then
		if not f62_arg0.properties.isLocked and f62_arg0.properties.weaponName ~= nil then
			Cac.NotifyVirtualLobby( "weapon_highlighted", "stream:" .. f62_arg0.properties.weaponName )
		else
			Cac.NotifyVirtualLobby( "weapon_highlighted", "none" )
		end
	end
	if f62_arg0.properties.selectMenuType == MenuType.WeaponSelect then
		f62_arg0:dispatchEventToRoot( {
			name = "loot_dots_refresh",
			weaponData = f62_arg0.properties,
			immediate = true
		} )
	elseif f62_arg0.properties.selectMenuType == MenuType.Attachment then
		local f62_local1 = f0_local12( f62_arg0.properties.weaponCategory )
		local f62_local2 = Cac.GetEquippedWeapon( f62_local1, 0, LUI.CacLayout.ClassLoc )
		local f62_local3 = Cac.GetWeaponNameFromLootName( f62_local2 )
		local f62_local4 = Cac.GetWeaponTypeFromWeapon( f62_local1, f62_local3 )
		local f62_local5 = {
			lootName = f62_local2,
			currentAttachments = {},
			weaponCategory = f62_local1,
			weaponName = f62_local3,
			weaponType = f62_local4
		}
		f62_arg0.properties.gunData = f62_local5
		local f62_local6 = f62_local5.currentAttachments
		if f62_local1 == "Primary" then
			for f62_local7 = 0, 2, 1 do
				local f62_local10 = Cac.GetEquippedWeapon( "Primary_Attachment", f62_local7, LUI.CacLayout.ClassLoc )
				if f62_local10 ~= Cac.NullWeaponName_Primary_Attachment then
					f62_local6[f62_local7 + 1] = f62_local10
				end
			end
		elseif f62_local1 == "Secondary" then
			for f62_local7 = 0, 1, 1 do
				local f62_local10 = Cac.GetEquippedWeapon( "Secondary_Attachment", f62_local7, LUI.CacLayout.ClassLoc )
				if f62_local10 ~= Cac.NullWeaponName_Secondary_Attachment then
					f62_local6[f62_local7 + 1] = f62_local10
				end
			end
		end
		f62_arg0.properties.attachUniqueRef = Cac.GetAttachmentUniqueRef( f62_arg0.properties.lootName, f62_local3, f62_local4 )
		f62_arg0.properties.classLoc = LUI.CacLayout.ClassLoc
		for f62_local11, f62_local10 in pairs( f62_local6 ) do
			f62_local6[f62_local11] = Cac.GetAttachmentUniqueRef( f62_local10, f62_local3, f62_local4 )
		end
		f62_local5.selectedAttach = f62_local6[f62_arg0.properties.selectedWeaponIndex + 1]
		f62_arg0:dispatchEventToRoot( {
			name = "detailsPanelWeaponVsAttachmentUpdate",
			attachmentData = f62_arg0.properties
		} )
	elseif f62_arg0.properties.selectMenuType == MenuType.Camo then
		f62_arg0.properties.classLoc = LUI.CacLayout.ClassLoc
		f62_arg0:dispatchEventToRoot( {
			name = "detailsPanelCamoUpdate",
			camoData = f62_arg0.properties
		} )
	elseif f62_arg0.properties.selectMenuType == MenuType.WildcardItem then
		local f62_local1 = Cac.GetWeaponDescription( f62_arg0.properties.weaponCategory, f62_arg0.properties.weaponName )
		if f62_arg0.properties.lockState == "Locked" and f62_arg0.properties.unlockMessage and f62_arg0.properties.unlockMessage ~= "" then
			f62_local1 = f62_arg0.properties.unlockMessage
		end
		local f62_local2 = nil
		if not f62_arg0.properties.isLocked then
			f62_local2 = RegisterMaterial( Cac.GetWeaponImageName( f62_arg0.properties.weaponCategory, f62_arg0.properties.weaponName ) .. "_itemcard" )
		end
		f62_arg0:dispatchEventToRoot( {
			name = "wildcard_item_card_update",
			icon = f62_arg0.properties.icon,
			itemCardImage = f62_local2,
			desc = f62_local1,
			itemName = f62_arg0.properties.text
		} )
	else
		local f62_local1 = Cac.GetWeaponDescription( f62_arg0.properties.weaponCategory, f62_arg0.properties.weaponName )
		if f62_arg0.properties.lockState == "Locked" and f62_arg0.properties.unlockMessage and f62_arg0.properties.unlockMessage ~= "" then
			f62_local1 = f62_arg0.properties.unlockMessage
		end
		f62_arg0:dispatchEventToRoot( {
			name = "item_card_update",
			icon = f62_arg0.properties.icon,
			desc = f62_local1,
			itemName = f62_arg0.properties.text
		} )
	end
end

function SelectNewWeaponClass( f63_arg0, f63_arg1 )
	local f63_local0 = f63_arg0.properties.weaponIndex
	local f63_local1 = f63_arg0:getParent()
	local f63_local2 = f63_local1:getParent()
	local f63_local3 = f63_local2:getParent()
	cacEditWeaponSelect_setWpnFocus( f63_local3:getParent(), f63_local0 )
end

function SelectNewWeaponDot( f64_arg0, f64_arg1 )
	WeaponSelectData.LootIndex = tonumber( string.sub( f64_arg0.id, 5 ) )
	local f64_local0 = f64_arg0:getParent()
	local f64_local1 = f64_local0:getParent()
	local f64_local2 = f64_local1:getChildById( "cacEditSelect_items" )
	SetWeaponLootCardsData( f64_local2 )
	f64_local2.wpnColumnList:processEvent( {
		name = "lose_focus"
	} )
	f64_local2.lootSlider:processEvent( {
		name = "gain_focus"
	} )
end

function cacEditWeaponSelect_SelectWeaponPressed( f65_arg0, f65_arg1 )
	local f65_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f65_arg0 )
	if f65_local0 and f65_local0.overrideContext and f65_local0.overrideContext.SelectWeaponAction ~= nil then
		f65_local0.overrideContext.SelectWeaponAction( f65_arg0, f65_arg1 )
	else
		cacEditWeaponSelect_SelectWeapon( f65_arg0, f65_arg1 )
	end
end

function cacEditWeaponSelect_UpdateEquippedModuleIcons( f66_arg0 )
	if f66_arg0.properties.selectedWeaponIndex then
		local f66_local0 = f66_arg0:getParent()
		f66_local0 = f66_local0:getChildById( "cacEditSelect_itemCard" )
		local f66_local1 = Cac.NumScorestreakModuleUnlocked( Cac.GetSelectedControllerIndex() )
		for f66_local2 = 0, 2, 1 do
			local f66_local5 = f66_local0:getChildById( "cacEditSelectItemCard_moduleIcon" .. f66_local2 )
			local f66_local6 = Cac.GetEquippedWeapon( "StreakModules", f66_arg0.properties.selectedWeaponIndex, LUI.CacLayout.ClassLoc, nil, false, f66_local2 )
			local f66_local7 = LUI.CacDataProvider.GetRestricted( "StreakModules", f66_local6, f66_arg0.properties.selectedWeaponIndex )
			if f66_local1 <= f66_local2 then
				f66_local5:setImage( RegisterMaterial( "s1_icon_locked_full" ) )
				f66_local5:animateToState( "visible", 0 )
			end
			if f66_local6 == nil or f66_local6 == Cac.NullWeaponName_StreakModules then
				f66_local5:animateToState( "default", 0 )
			end
			if f66_local7 then
				f66_local5:setImage( RegisterMaterial( CoD.Material.RestrictedIcon ) )
				f66_local5:animateToState( "visible", 0 )
			else
				f66_local5:setImage( Cac.GetWeaponImage( "StreakModules", f66_local6 ) )
				f66_local5:animateToState( "visible", 0 )
			end
		end
	end
end

function cacEditWeaponSelect_WeaponTypeToItemType( f67_arg0 )
	if f67_arg0 == "reticle" then
		return LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE
	elseif f67_arg0 == "camo" then
		return LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO
	else
		
	end
end

function cacEditWeaponSelect_SelectWeapon( f68_arg0, f68_arg1 )
	if not Cac.IsClassItemUnlocked( f68_arg0.properties.exclusiveController, LUI.CacLayout.ClassLoc, f68_arg0.properties.weaponCategory, f68_arg0.properties.lootName ) or Cac.GetWeaponIgnored( f68_arg0.properties.lootName ) or Cac.IsWeaponRequired( f68_arg0.properties.storageCategory, f68_arg0.properties.lootName, LUI.CacLayout.ClassLoc ) or Cac.IsWeaponEquippedInOtherSlot( f68_arg0.properties.storageCategory, f68_arg0.properties.weaponName, LUI.CacLayout.ClassLoc ) or f68_arg0.highlighted ~= nil and f68_arg0.highlighted < 0 then
		if f68_arg0.properties.lockStatus == Cac.ItemLockStatus.DlcRequired then
			local f68_local0 = nil
			if f68_arg0.properties.inventoryGuid then
				f68_local0 = LUI.InventoryUtils.GetLootData( f68_arg0.properties.inventoryGuid )
			else
				f68_local0 = LUI.InventoryUtils.GetLootData( nil, nil, {
					Type = cacEditWeaponSelect_WeaponTypeToItemType( f68_arg0.properties.weaponType ),
					ItemId = Cac.GetUnlockItemRef( LUI.CacLayout.ClassLoc, f68_arg0.properties.weaponCategory, f68_arg0.properties.lootName )
				} )
			end
			if f68_local0 and f68_local0.lockStatus == Cac.ItemLockStatus.DlcRequired and f68_local0.dlcRequirement and Dlc.TryOpenStore( f68_arg0.properties.exclusiveController, f68_local0.dlcRequirement, f68_local0.dlcEarlyAccess ) then
				return 
			end
		elseif not Engine.IsPC() and Engine.GetDvarString( "igs_asd_packName" ) ~= "" and f68_arg0.properties.lockStatus == Cac.ItemLockStatus.RequiredItemNotPresent then
			local f68_local0 = Engine.GetDvarInt( "igs_oneClickPurchaseEnabled" )
			Engine.SetDvarInt( "igs_oneClickPurchaseEnabled", 0 )
			local f68_local1 = Dlc.TryOpenStoreForPackNames
			local f68_local2 = f68_arg0.properties.exclusiveController
			local f68_local3 = {}
			f68_local1( f68_local2, Engine.GetDvarString( "igs_asd_packName" ), false )
			Engine.SetDvarInt( "igs_oneClickPurchaseEnabled", f68_local0 )
		end
		CoD.PlayEventSound( CoD.SFX.Error, 11 )
		return 
	end
	local f68_local0 = Cac.SelectEquippedWeapon( f68_arg0.properties.storageCategory, Cac.SelectedWeaponIndex, f68_arg0.properties.lootName, LUI.CacLayout.ClassLoc )
	if f68_arg0.properties.storageCategory == "StreakModules" then
		local f68_local1 = f68_arg0:getParent()
		local f68_local2 = f68_local1:getParent()
		local f68_local3 = f68_local2:getParent()
		f0_local29( f68_local3, f0_local25 )
		local f68_local4 = f68_local3:getParent()
		cacEditWeaponSelect_UpdateEquippedModuleIcons( f68_local3 )
		local f68_local5 = Cac.GetWeaponDescription( f68_arg0.properties.weaponCategory, f68_arg0.properties.weaponName ) .. "\n" .. Engine.Localize( "LUA_MENU_COST" ) .. ": " .. Cac.GetEquippedStreakAndModuleCost( f68_arg0.properties.selectedWeaponIndex, LUI.CacLayout.ClassLoc )
		local f68_local6 = f68_local4:getChildById( "cacEditSelect_itemCard" )
		local f68_local7 = f68_local6:getChildById( "cacEditSelectItemCard_desc" )
		f68_local7:setText( f68_local5 )
	elseif f68_arg0.properties.storageCategory == "Streak" then
		local f68_local1 = f68_arg0
		if Cac.NumScorestreakModuleUnlocked( f68_arg0.properties.exclusiveController ) > 0 and not Engine.GetPlayerDataEx( f68_arg1.controller, CoD.StatsGroup.Common, "hasNotifiedScorestreakModulePrompt" ) then
			Engine.SetPlayerDataEx( f68_arg1.controller, CoD.StatsGroup.Common, "hasNotifiedScorestreakModulePrompt", true )
			if not f68_arg1.customizeOnBack then
				LUI.FlowManager.RequestAddMenu( f68_arg0, "NotifyScorestreakModulesAvailable", true, f68_arg0.properties.exclusiveController, true )
				f68_local1 = nil
			end
		end
		f0_local0( f68_local1, true, f68_arg1.customizeOnBack )
	else
		f0_local0( f68_arg0, true, f68_arg1.customizeOnBack )
	end
end

function NotifyScorestreakModulesAvailable( menu, controller )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self.id = "notify_scorestreak_modules_available_id"
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "generic_confirmation_popup",
		id = "cac_notify_scorestreak_modules_available_popup",
		properties = {
			cancel_will_close = false,
			popup_title = Engine.Localize( "@LUA_MENU_SCORESTREAK_MODULES_AVAILABLE_MESSAGE_TITLE" ),
			message_text = Engine.Localize( "@LUA_MENU_SCORESTREAK_MODULES_AVAILABLE_MESSAGE", Engine.Localize( CoD.UsingController() and ButtonMap.button_alt2.string or ButtonMap.button_alt2.keyboard_string ) ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	} )
	return self
end

for f0_local37, f0_local38 in pairs( Cac.Weapons ) do
	for f0_local33, f0_local34 in pairs( f0_local38.Keys ) do
		local f0_local36 = "cacEditSelect_" .. f0_local37 .. "_" .. f0_local34
		LUI.MenuBuilder.registerNewDef( f0_local36, cacEditWeaponSelect_createMenu_Factory( f0_local37, f0_local37, f0_local34 ) )
		LUI.FlowManager.RegisterStackPushBehaviour( f0_local36, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
		LUI.FlowManager.RegisterStackResumeBehaviour( f0_local36, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
	end
end
for f0_local37, f0_local38 in pairs( Cac.Weapons.Primary.Keys ) do
	local f0_local39 = "cacEditSelect_Secondary_" .. f0_local38
	LUI.MenuBuilder.registerNewDef( f0_local39, cacEditWeaponSelect_createMenu_Factory( "Secondary", "Primary", f0_local38 ) )
	LUI.FlowManager.RegisterStackPushBehaviour( f0_local39, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
	LUI.FlowManager.RegisterStackResumeBehaviour( f0_local39, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
end
for f0_local37, f0_local38 in pairs( Cac.Weapons.Tactical.Keys ) do
	local f0_local39 = "cacEditSelect_Lethal_" .. f0_local38
	LUI.MenuBuilder.registerNewDef( f0_local39, cacEditWeaponSelect_createMenu_Factory( "Lethal", "Tactical", f0_local38 ) )
	LUI.FlowManager.RegisterStackPushBehaviour( f0_local39, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
	LUI.FlowManager.RegisterStackResumeBehaviour( f0_local39, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
end
for f0_local37, f0_local38 in pairs( Cac.Weapons.Lethal.Keys ) do
	local f0_local39 = "cacEditSelect_Tactical_" .. f0_local38
	LUI.MenuBuilder.registerNewDef( f0_local39, cacEditWeaponSelect_createMenu_Factory( "Tactical", "Lethal", f0_local38 ) )
	LUI.FlowManager.RegisterStackPushBehaviour( f0_local39, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
	LUI.FlowManager.RegisterStackResumeBehaviour( f0_local39, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
end
LUI.MenuBuilder.registerNewDef( "CacEditSelectWildcardItemCard", CacEditSelectWildcardItemCard )
LUI.MenuBuilder.registerNewDef( "CacEditSelectItemCard", CacEditSelectItemCard )
LUI.MenuBuilder.registerType( "NotifyScorestreakModulesAvailable", NotifyScorestreakModulesAvailable )
LockTable( _M )
