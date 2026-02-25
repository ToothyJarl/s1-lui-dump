local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
GridTop = 70
GridLeft = 330
GridHeight = 500
GridWidth = 800
GridRows = 4
GridCols = 3
GridHSpacing = 0
GridVSpacing = 0
GridItems = GridRows * GridCols
GridVSpacingSum = GridVSpacing * (GridRows - 1)
GridHSpacingSum = GridHSpacing * (GridCols - 1)
CardHeight = (GridHeight - GridVSpacingSum) / GridRows
CardWidth = (GridWidth - GridHSpacingSum) / GridCols
DetailsPanelWidth = 300
SortLabels = {
	[Armory.SortType.Rarity] = "@LUA_MENU_RARITY",
	[Armory.SortType.Type] = "@LUA_MENU_TYPE",
	[Armory.SortType.Alpha] = "@LUA_MENU_A_TO_Z",
	[Armory.SortType.ReverseAlpha] = "@LUA_MENU_Z_TO_A"
}
PersistentData = {
	Sort = nil,
	Page = 1
}
ArmoryButtonEvents = {
	AddSortHelp = {
		name = "add_button_helper_text",
		button_ref = "button_select",
		helper_text = Engine.Localize( "@LUA_MENU_SORT" ),
		side = "right",
		clickable = true,
		priority = -1000
	},
	AddRedeemHelp = {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text_func = function ()
			return CoDPoints.Enabled() and Engine.Localize( "@LUA_MENU_CODPOINTS_REDEEM_ITEM" ) or Engine.Localize( "@LUA_MENU_REDEEM_FOR_XP" )
		end,
		side = "right",
		clickable = true,
		priority = -1000
	},
	AddRedeemAllDuplicatesHelp = {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = Engine.Localize( "@LUA_MENU_REDEEM_ALL_DUPLICATES" ),
		side = "right",
		clickable = true,
		priority = -1000
	},
	AddRedeemItemDuplicatesHelp = {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text_func = function ()
			return CoDPoints.Enabled() and Engine.Localize( "@LUA_MENU_CODPOINTS_REDEEM_DUPLICATES" ) or Engine.Localize( "@LUA_MENU_REDEEM_DUPLICATES_FOR_XP" )
		end,
		side = "right",
		clickable = true,
		priority = -1000
	},
	AddDeleteHelp = {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@LUA_MENU_DELETE_ITEM" ),
		side = "right",
		clickable = true,
		priority = -1000
	},
	AddDeleteDuplicatesHelp = {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = Engine.Localize( "@LUA_MENU_DELETE_DUPLICATE_ITEMS" ),
		side = "right",
		clickable = true,
		priority = -1000
	},
	AddEquipHelp = {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@LUA_MENU_EQUIP_CAPS" ),
		side = "right",
		clickable = false,
		showMouseHelp = true,
		priority = -1000
	},
	AddStoreHelp = {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@LUA_MENU_STORE_CAPS" ),
		side = "right",
		clickable = false,
		showMouseHelp = true,
		priority = -1000
	}
}
function ClearBlurState( f3_arg0 )
	f3_arg0:setBlur( false )
end

function PageTextUpdate( f4_arg0, f4_arg1 )
	f4_arg1:setText( PersistentData.Page .. "/" .. f4_arg0.numPages )
end

function SlotsTextUpdate( f5_arg0, f5_arg1, f5_arg2, f5_arg3 )
	local f5_local0, f5_local1 = nil
	if f5_arg1 == Armory.Type.Redeemable then
		if f5_arg2 < f5_arg3 then
			f5_local0 = Engine.Localize( "@LUA_MENU_FREE_SLOTS_CAPS", f5_arg3 - f5_arg2 )
			f5_local1 = "default"
		else
			f5_local1 = "armory_full"
			if f5_arg2 == f5_arg3 then
				f5_local0 = Engine.Localize( "@LUA_MENU_ARMORY_FULL_CAPS" )
			else
				f5_local0 = Engine.Localize( "@LUA_MENU_ARMORY_FULL_OVERFLOW" )
			end
		end
	else
		f5_local0 = Engine.Localize( "@LUA_MENU_ITEMS_COUNT_CAPS", f5_arg2 )
		f5_local1 = "default"
	end
	f5_arg0:setText( f5_local0 )
	f5_arg0:animateToState( f5_local1 )
end

function InventoryCardOnData( f6_arg0, f6_arg1 )
	LUI.InventoryCard.SetData( f6_arg0, f6_arg1.pageItems[f6_arg0.gridIdx] )
end

function InventoryCardGainFocus( f7_arg0, f7_arg1 )
	f7_arg0:dispatchEventToRoot( {
		name = "item_focused",
		gridFocusedIdx = f7_arg0.gridIdx,
		immediate = true
	} )
end

function InventoryCardEquip( f8_arg0, f8_arg1 )
	if Armory.CanEquip( f8_arg1.controller, f8_arg0.lootData ) then
		LUI.InventoryUtils.OpenEquipMenu( f8_arg1.controller, f8_arg0.lootData )
	else
		if f8_arg0.lootData and f8_arg0.lootData.lockStatus == Cac.ItemLockStatus.DlcRequired and f8_arg0.lootData.dlcRequirement and Dlc.TryOpenStore( f8_arg1.controller, f8_arg0.lootData.dlcRequirement, f8_arg0.lootData.dlcEarlyAccess ) then
			Armory.SetRefreshCache()
			return 
		end
		CoD.PlayEventSound( CoD.SFX.Error, 11 )
	end
end

function RedeemPopupClose( f9_arg0 )
	LUI.FlowManager.RequestLeaveMenuByName( "ArmoryRedeemPopup" )
end

function ArmoryRedeemAllDuplicatesPopupClose( f10_arg0 )
	LUI.FlowManager.RequestLeaveMenuByName( "ArmoryRedeemAllDuplicatesPopup" )
end

function ValidTaskType( f11_arg0, f11_arg1 )
	local f11_local0 = true
	if f11_arg0.inventoryEventType == nil or f11_arg0.inventoryEventType ~= LUI.InventoryEventType.TaskCompleted then
		f11_local0 = false
	elseif not (f11_arg0.inventoryTaskType ~= nil and (not f11_arg1 or f11_arg0.inventoryTaskType == LUI.InventoryTaskType.PawnItems)) or not f11_arg1 and f11_arg0.inventoryTaskType ~= LUI.InventoryTaskType.ConsumeItems then
		f11_local0 = false
	end
	return f11_local0
end

function GetNextDuplicateItemGuidFromQueue( f12_arg0, f12_arg1 )
	local f12_local0 = nil
	local f12_local1 = f12_arg1[f12_arg0.itemIndex]
	f12_local1.duplicateQuantity = f12_local1.duplicateQuantity - 1
	if f12_local1.duplicateQuantity == 0 then
		f12_arg0.itemIndex = f12_arg0.itemIndex + 1
		f12_local1 = f12_arg1[f12_arg0.itemIndex]
	end
	if f12_local1 then
		f12_local0 = f12_local1.guid
	end
	return f12_local0
end

function CheckRedeemCurrencyProgress( f13_arg0, f13_arg1, f13_arg2, f13_arg3, f13_arg4, f13_arg5, f13_arg6, f13_arg7 )
	if not ValidTaskType( f13_arg1, f13_arg4 ) then
		return 
	end
	local f13_local0 = ""
	if f13_arg3 == LUI.InventoryCurrency.CoDPoints then
		f13_local0 = "@LUA_MENU_PARTIAL_REDEEM_CP"
	elseif f13_arg3 == LUI.InventoryCurrency.XP then
		f13_local0 = "@LUA_MENU_PARTIAL_REDEEM_XP"
	end
	local f13_local1 = nil
	if f13_arg6 and f13_arg4 then
		if f13_arg1.success then
			f13_arg0.redeemCurrencySucceededAmt = f13_arg0.redeemCurrencySucceededAmt + 1
			local f13_local2 = f13_arg5.guid
			if f13_arg7 then
				f13_local2 = f13_arg7[f13_arg0.itemIndex].guid
			end
			DebugPrint( "CheckRedeemCurrencyProgress event.success = true, GUID: " .. f13_arg5.guid .. " duplicateQuantity: " .. f13_arg5.duplicateQuantity )
			f13_arg0.currencyRedeemed = f13_arg0.currencyRedeemed + Cac.GetCurrencyRedeemValue( f13_local2, f13_arg3 )
			f13_arg0.loadingOverlay.progressText:setText( Engine.Localize( "@LUA_MENU_REDEEMED_PROGRESS", f13_arg0.redeemCurrencySucceededAmt, f13_arg0.amtToRedeem ) )
		else
			local f13_local2 = f13_arg7[f13_arg0.itemIndex]
			if f13_local2.guid then
				DebugPrint( "CheckRedeemCurrencyProgress event.success = false, failed on GUID: " .. f13_local2.guid .. " duplicateQuantity: " .. f13_local2.duplicateQuantity )
			else
				DebugPrint( "CheckRedeemCurrencyProgress event.success = false, GUID = nil: " )
			end
		end
		f13_arg0.amtLeftToRedeem = f13_arg0.amtLeftToRedeem - 1
		DebugPrint( "CheckRedeemCurrencyProgress popup.redeemCurrencySucceededAmt: " .. f13_arg0.redeemCurrencySucceededAmt .. " popup.amtLeftToRedeem: " .. f13_arg0.amtLeftToRedeem .. " currency: " .. f13_arg3 )
		if f13_arg0.amtLeftToRedeem > 0 then
			local f13_local2 = f13_arg5.guid
			if f13_arg7 then
				f13_local2 = GetNextDuplicateItemGuidFromQueue( f13_arg0, f13_arg7 )
			end
			local f13_local3 = false
			if f13_local2 then
				local f13_local4 = false
				if Cac.GetCurrencyRedeemValue( f13_local2, f13_arg3 ) > 0 then
					if f13_arg3 == LUI.InventoryCurrency.CoDPoints then
						f13_local4 = true
					elseif f13_arg3 == LUI.InventoryCurrency.XP then
						local f13_local5 = AAR.GetCareerExperience( f13_arg2 )
						local f13_local6 = Rank.GetRankMaxXP( Rank.GetMaxRank() )
						if f13_local5 < f13_local6 then
							f13_local4 = true
						else
							DebugPrint( "CheckRedeemCurrencyProgress is at max xp: " .. f13_local6 )
						end
					end
				end
				if f13_local4 then
					f13_local3 = Armory.RedeemItemForCurrency( f13_arg2, f13_local2, 1, f13_arg3 )
					if not f13_local3 then
						DebugPrint( "CheckRedeemCurrencyProgress taskStartedSuccessfully = false for guid: " .. f13_local2 )
					end
				elseif f13_arg3 == LUI.InventoryCurrency.XP then
					f13_local1 = Engine.Localize( "@LUA_MENU_MAXIMUM_XP" )
					f13_local0 = "@LUA_MENU_PARTIAL_REDEEM_MAX_XP"
				end
			else
				DebugPrint( "CheckRedeemCurrencyProgress guid is nil" )
			end
			if f13_local3 == true then
				return 
			end
		end
	end
	f13_arg0:registerEventHandler( "inventory", nil )
	if f13_arg0.loadingOverlay then
		f13_arg0.loadingOverlay:animateToState( "hidden" )
	end
	if f13_arg1.success or f13_arg4 and f13_arg0.redeemCurrencySucceededAmt >= 1 then
		local f13_local2 = function ()
			RedeemPopupClose( f13_arg0 )
			ArmoryRedeemAllDuplicatesPopupClose( f13_arg0 )
			f13_arg0:dispatchEventToRoot( {
				name = "inventory_change",
				immediate = true
			} )
		end
		
		if f13_arg4 then
			local f13_local3 = f13_arg3 == LUI.InventoryCurrency.XP
			local f13_local4 = f13_arg3 == LUI.InventoryCurrency.CoDPoints
			if f13_local3 then
				f13_arg0:registerEventHandler( "widget_sequences_complete", function ( element, event )
					f13_local2()
				end )
			elseif f13_local4 then
				f13_arg0:registerEventHandler( "codpoint_widget_sequences_complete", function ( element, event )
					f13_local2()
				end )
			end
			local f13_local7 = f13_arg0.amtToRedeem
			if f13_arg6 and f13_arg0.redeemCurrencySucceededAmt ~= f13_local7 then
				local f13_local5 = f13_arg0.currencyRedeemed
				if not f13_local1 then
					f13_local1 = Engine.Localize( "@LUA_MENU_CONFIRM_REDEEM_DUPLICATES_CAPS", f13_local7 )
				end
				LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", true, f13_arg2, false, {
					popup_title = Engine.Localize( f13_local1 ),
					message_text = Engine.Localize( f13_local0, f13_arg0.redeemCurrencySucceededAmt, f13_local7, f13_local5 ),
					confirmation_action = function ()
						if f13_local3 then
							f13_arg0:processEvent( {
								name = "widget_play",
								dispatchChildren = true,
								gained_xp = f13_local5
							} )
						elseif f13_local4 then
							f13_arg0:processEvent( {
								name = "codpoint_widget_play",
								dispatchChildren = true
							} )
						end
					end
				} )
				Armory.PrintItemsWithDuplicates( f13_arg7 )
			else
				if f13_local7 >= Engine.GetDvarInt( "lui_loot_duplicateredemption_max_allowed" ) then
					Engine.SetDvarInt( "lui_loot_duplicateredemption_cooldown_last_set", Engine.GetTimeMsecs() )
				end
				if f13_local3 then
					f13_arg0:processEvent( {
						name = "widget_play",
						dispatchChildren = true
					} )
				elseif f13_local4 then
					f13_arg0:processEvent( {
						name = "codpoint_widget_play",
						dispatchChildren = true
					} )
				end
			end
		else
			f13_local2()
		end
		if f13_arg3 == LUI.InventoryCurrency.XP then
			Engine.SyncPlayerXP( f13_arg2 )
		end
	else
		f13_arg0.redeemStarted = false
		local f13_local2 = LUI.FlowManager.RequestPopupMenu
		local f13_local3 = self
		local f13_local4 = "generic_confirmation_popup"
		local f13_local7, f13_local5 = false
		local f13_local6 = false
		local f13_local8 = {
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = Engine.Localize( "@LUA_MENU_REDEEM_ITEM_FAILED" )
		}
		local f13_local9 = MBh.LeaveMenuByName
		local f13_local10
		if f13_arg6 then
			f13_local10 = "ArmoryRedeemAllDuplicatesPopup"
			if not f13_local10 then
			
			else
				f13_local8.confirmation_action = f13_local9( f13_local10 )
				f13_local2( f13_local3, f13_local4, f13_local7, f13_local5, f13_local6, f13_local8 )
			end
		end
		f13_local10 = "ArmoryRedeemPopup"
	end
end

function RedeemPopupRedeemCurrency( f18_arg0, f18_arg1, f18_arg2, f18_arg3, f18_arg4, f18_arg5 )
	if f18_arg2 == LUI.InventoryCurrency.XP and f18_arg3 and not f18_arg0.widget_initialized then
		return 
	elseif f18_arg0.redeemStarted then
		return 
	end
	f18_arg0.redeemStarted = true
	local f18_local0 = false
	if f18_arg3 then
		f18_local0 = Armory.RedeemItemForCurrency( f18_arg1, f18_arg4.guid, 1, f18_arg2 )
	else
		f18_local0 = Engine.Inventory_ConsumeItem( f18_arg1, f18_arg4.guid, f18_arg0.amtToRedeem )
	end
	if f18_local0 then
		LUI.ComScore.LogConsumeLoot( f18_arg1, f18_arg4.guid, f18_arg2 )
		if f18_arg0.loadingOverlay then
			if f18_arg0.loadingOverlay.progressText then
				f18_arg0.loadingOverlay.progressText:setText( Engine.Localize( "@LUA_MENU_REDEEMED_PROGRESS", 0, f18_arg0.amtToRedeem ) )
			end
			f18_arg0.loadingOverlay:animateToState( "default" )
		end
		f18_arg0:registerEventHandler( "inventory", function ( element, event )
			CheckRedeemCurrencyProgress( element, event, f18_arg1, f18_arg2, f18_arg3, f18_arg4, f18_arg5 )
		end )
	else
		if f18_arg0.loadingOverlay then
			f18_arg0.loadingOverlay:animateToState( "hidden" )
		end
		f18_arg0.redeemStarted = false
		LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = Engine.Localize( "@LUA_MENU_REDEEM_ITEM_FAILED_TO_START" ),
			confirmation_action = MBh.LeaveMenuByName( "ArmoryRedeemPopup" )
		} )
	end
end

function RedeemAllPopupRedeemCurrency( f20_arg0, f20_arg1, f20_arg2, f20_arg3 )
	if f20_arg2 == LUI.InventoryCurrency.XP then
		if not f20_arg0.widget_initialized then
			return 
		end
		local f20_local0 = AAR.GetCareerExperience( f20_arg1 )
		if Rank.GetRankMaxXP( AAR.GetRankForXP( f20_local0 ), AAR.GetPrestigeLevel( f20_arg1 ) ) <= f20_local0 then
			LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@LUA_MENU_MAXIMUM_XP" ),
				message_text = Engine.Localize( "@LUA_MENU_PARTIAL_REDEEM_MAX_XP", f20_arg0.redeemCurrencySucceededAmt, f20_arg0.amtToRedeem, f20_arg0.currencyRedeemed ),
				confirmation_action = MBh.LeaveMenuByName( "ArmoryRedeemAllDuplicatesPopup" )
			} )
			return 
		end
	end
	if f20_arg0.redeemStarted then
		return 
	end
	f20_arg0.redeemStarted = true
	f20_arg0.itemIndex = 1
	if Armory.ExcludeZeroCurrencyItems( f20_arg3, f20_arg2 ) then
		SetupDuplicateRedemptionRootData( f20_arg0, Armory.GetTotalDuplicateQuantity( f20_arg3 ) )
	end
	local f20_local0 = f20_arg3[f20_arg0.itemIndex]
	local f20_local1 = nil
	if f20_local0 ~= nil then
		f20_local1 = Armory.RedeemItemForCurrency( f20_arg1, f20_local0.guid, 1, f20_arg2 )
	end
	if f20_local1 then
		if f20_arg0.loadingOverlay then
			f20_arg0.loadingOverlay.progressText:setText( Engine.Localize( "@LUA_MENU_REDEEMED_PROGRESS", 0, f20_arg0.amtToRedeem ) )
			f20_arg0.loadingOverlay:animateToState( "default" )
		end
		f20_arg0:registerEventHandler( "inventory", function ( element, event )
			CheckRedeemCurrencyProgress( element, event, f20_arg1, f20_arg2, true, f20_local0, true, f20_arg3 )
		end )
	else
		if f20_arg0.loadingOverlay then
			f20_arg0.loadingOverlay:animateToState( "hidden" )
		end
		f20_arg0.redeemStarted = false
		LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = Engine.Localize( "@LUA_MENU_REDEEM_ITEM_FAILED_TO_START" ),
			confirmation_action = MBh.LeaveMenuByName( "ArmoryRedeemAllDuplicatesPopup" )
		} )
	end
end

function SortPopupButtonSort( f22_arg0, f22_arg1, f22_arg2 )
	PersistentData.Sort = f22_arg2
	f22_arg0:dispatchEventToRoot( {
		name = "sort_items",
		immediate = true
	} )
	LUI.FlowManager.RequestLeaveMenu( f22_arg0 )
end

function ArmoryRefreshInventory( f23_arg0, f23_arg1 )
	if f23_arg1 and f23_arg1.name == "inventory" and not Engine.IsZombiesMode() and not Engine.IsSurvivalMode() then
		LUI.InventoryUtils.ValidateEquippedLootItems( f23_arg0.controller, true )
	end
	f23_arg0.inventory = nil
	collectgarbage( "collect" )
	f23_arg0.inventory = Armory.GetInventoryItems( f23_arg0.armoryType, f23_arg0.controller )
	local f23_local0 = #f23_arg0.inventory
	if f23_arg0.armoryType == Armory.Type.Redeemable then
		f23_local0 = math.max( f23_local0, LUI.InventoryUtils.GetNumArmorySlots( f23_arg0.controller ) )
	end
	f23_arg0.numPages = math.max( 1, math.ceil( f23_local0 / GridItems ) )
	ArmoryRefreshSlotCount( f23_arg0 )
	if nil ~= PersistentData.Sort then
		ArmoryApplySort( f23_arg0 )
	else
		ArmoryRefreshPageItems( f23_arg0 )
	end
end

function ArmoryRefreshItemExpiration( f24_arg0, f24_arg1 )
	if f24_arg0.pageItems then
		ArmoryRefreshPageItems( f24_arg0 )
	end
end

function ArmoryRefreshSlotCount( f25_arg0 )
	local f25_local0, f25_local1 = nil
	if f25_arg0.armoryType == Armory.Type.Redeemable then
		f25_local0 = LUI.InventoryUtils.GetNumArmorySlots( f25_arg0.controller )
		f25_local1 = Engine.Inventory_GetArmorySlotsUsed( f25_arg0.controller ) + LUI.InventoryUtils.GetNumOverflowLoot( f25_arg0.controller )
	else
		f25_local1 = #f25_arg0.inventory
	end
	f25_arg0:processEvent( {
		name = "slots_refresh",
		numItems = f25_local1,
		maxItems = f25_local0
	} )
end

function ArmoryRefreshPageItems( f26_arg0 )
	if f26_arg0.numPages < PersistentData.Page then
		PersistentData.Page = 1
	end
	local f26_local0 = (PersistentData.Page - 1) * GridItems
	local f26_local1 = {}
	for f26_local2 = 1, GridItems, 1 do
		local f26_local5 = f26_arg0.inventory[f26_local2 + f26_local0]
		f26_local1[f26_local2] = f26_local5
		if f26_local5 and f26_local5.guid then
			f26_local5.expiryDuration = Engine.Inventory_GetItemExpiryDuration( f26_arg0.controller, f26_local5.guid )
		end
	end
	f26_arg0.pageItems = f26_local1
	f26_arg0:processEvent( {
		name = "page_refresh",
		pageItems = f26_local1
	} )
	ArmoryRefreshDetailsPanel( f26_arg0 )
end

function ArmoryChangePage( f27_arg0, f27_arg1 )
	local f27_local0 = PersistentData.Page + f27_arg1
	if f27_local0 < 1 or f27_arg0.numPages < f27_local0 then
		return 
	else
		Engine.PlaySound( CoD.SFX.MouseOver )
		PersistentData.Page = f27_local0
		ArmoryRefreshPageItems( f27_arg0 )
	end
end

function ArmoryRefreshDetailsPanel( f28_arg0 )
	LUI.LootDetailsPanel.Update( f28_arg0.detailsPanel, f28_arg0.pageItems[f28_arg0.gridFocusedIdx] )
	RefreshHelp( f28_arg0 )
end

function ArmoryOnItemFocus( f29_arg0, f29_arg1 )
	f29_arg0.gridFocusedIdx = f29_arg1.gridFocusedIdx
	ArmoryRefreshDetailsPanel( f29_arg0 )
end

function ArmoryOnGainFocus( f30_arg0, f30_arg1 )
	f30_arg0.armoryGrid:processEvent( f30_arg1 )
end

function RefreshHelp( f31_arg0, f31_arg1 )
	local f31_local0 = f31_arg0.controller
	local f31_local1 = CoDPoints.Enabled( f31_local0 )
	LUI.ButtonHelperText.ClearHelperTextObjects( f31_arg0.help, {
		side = "all"
	} )
	f31_arg0:AddBackButton( function ( f32_arg0, f32_arg1 )
		if not LUI.FlowManager.IsTopMenuModal() then
			LUI.FlowManager.RequestLeaveMenu( f32_arg0 )
		end
	end )
	LUI.MenuTemplate.RefreshFriendsWidget( f31_arg0 )
	local f31_local2 = f31_arg0.pageItems[f31_arg0.gridFocusedIdx]
	if f31_local2 then
		local f31_local3 = Cac.GetCurrencyRedeemValue( f31_local2.guid, LUI.InventoryCurrency.XP )
		local f31_local4 = Cac.GetCurrencyRedeemValue( f31_local2.guid, LUI.InventoryCurrency.CoDPoints )
		if f31_local2.lockStatus == Cac.ItemLockStatus.DlcRequired then
			f31_arg0:AddHelp( ArmoryButtonEvents.AddStoreHelp )
		end
		if Armory.CanEquip( f31_local0, f31_local2 ) then
			f31_arg0:AddHelp( ArmoryButtonEvents.AddEquipHelp )
		end
		if f31_local2.guid and Engine.Inventory_IsPawnableItem( f31_local2.guid ) then
			local f31_local5 = AAR.GetCareerExperience( f31_local0 )
			local f31_local6 = Rank.GetRankMaxXP( AAR.GetRankForXP( f31_local5 ), AAR.GetPrestigeLevel( f31_local0 ) )
			local f31_local7 = true
			local f31_local8 = ArmoryButtonEvents.AddRedeemHelp
			local f31_local9 = ArmoryButtonEvents.AddRedeemAllDuplicatesHelp
			if f31_local6 <= f31_local5 then
				f31_local7 = false
			end
			local f31_local10 = false
			if f31_local1 and f31_local4 and f31_local4 > 0 then
				f31_local10 = true
			elseif f31_local7 then
				f31_local10 = true
			end
			if not f31_local10 then
				f31_local8 = ArmoryButtonEvents.AddDeleteHelp
			end
			f31_arg0:AddHelp( f31_local8, function ( f33_arg0, f33_arg1 )
				ArmoryConfirmRedeem( f31_arg0, f31_local7 )
			end )
			if Engine.GetDvarBool( "lui_loot_duplicateredemption" ) and f31_local10 then
				f31_arg0:AddHelp( f31_local9, function ( f34_arg0, f34_arg1 )
					ArmoryConfirmRedeemAllDuplicates( f31_arg0 )
				end )
			end
		end
	end
	f31_arg0:AddHelp( ArmoryButtonEvents.AddSortHelp, function ( f35_arg0, f35_arg1 )
		ArmoryChooseSort( f31_arg0 )
	end )
end

function CheckRedeemAllDuplicatesWaitingPeriod()
	DebugPrint( "CheckRedeemAllDuplicatesWaitingPeriod" )
	return Engine.GetTimeMsecs() - Engine.GetDvarInt( "lui_loot_duplicateredemption_cooldown_last_set" ) < Engine.GetDvarFloat( "lui_loot_duplicateredemption_cooldown_seconds" ) * 1000
end

function ArmoryConfirmRedeemAllDuplicates( f37_arg0 )
	if LUI.FlowManager.IsMenuTopmost( Engine.GetLuiRoot(), "ArmoryMenu" ) then
		if not Engine.GetDvarBool( "lui_loot_duplicateredemption_usable" ) then
			LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@LUA_MENU_REDEEM_ALL_DUPLICATES" ),
				message_text = Engine.Localize( "@LUA_MENU_REDEEM_DUPLICATES_NOT_USABLE" )
			} )
			return 
		end
		local f37_local0 = Armory.GetConsumableInventoryItemsWithDuplicates( f37_arg0.controller )
		if #f37_local0 > 0 then
			if Engine.GetDvarInt( "lui_loot_duplicateredemption_cooldown_last_set" ) > 0 then
				if CheckRedeemAllDuplicatesWaitingPeriod() then
					LUI.FlowManager.RequestPopupMenu( self, "popup_redeem_duplicates_waiting", true, f37_arg0.controller, false, {
						waiting_for_cooldown_callback = CheckRedeemAllDuplicatesWaitingPeriod,
						cooldown_complete_callback = function ( f38_arg0, f38_arg1 )
							LUI.FlowManager.RequestLeaveMenu( f38_arg0, nil, true )
							Engine.SetDvarInt( "lui_loot_duplicateredemption_cooldown_last_set", 0 )
							ArmoryConfirmRedeemAllDuplicates( f37_arg0 )
						end
					} )
					DebugPrint( "ArmoryConfirmRedeemAllDuplicates in waiting period" )
					return 
				end
				DebugPrint( "ArmoryConfirmRedeemAllDuplicates cooldown period has been reset" )
				Engine.SetDvarInt( "lui_loot_duplicateredemption_cooldown_last_set", 0 )
			end
			LUI.FlowManager.RequestAddMenu( f37_arg0, "ArmoryRedeemAllDuplicatesPopup", true, f37_arg0.controller, false, {
				controller = f37_arg0.controller,
				itemsWithDuplicates = f37_local0
			} )
		else
			LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@LUA_MENU_REDEEM_ALL_DUPLICATES" ),
				message_text = Engine.Localize( "@LUA_MENU_NO_DUPLICATES_TO_REDEEM" )
			} )
		end
	end
end

function ArmoryConfirmRedeem( f39_arg0, f39_arg1, f39_arg2 )
	if LUI.FlowManager.IsMenuTopmost( Engine.GetLuiRoot(), "ArmoryMenu" ) then
		local f39_local0 = f39_arg0.pageItems[f39_arg0.gridFocusedIdx]
		local f39_local1 = assert
		local f39_local2
		if f39_local0 ~= nil then
			f39_local2 = f39_local0.guid
			if f39_local2 then
				f39_local2 = Engine.Inventory_IsPawnableItem( f39_local0.guid )
			end
		else
			f39_local2 = false
		end
		f39_local1( f39_local2 )
		LUI.FlowManager.RequestAddMenu( f39_arg0, "ArmoryRedeemPopup", true, f39_arg0.controller, false, {
			controller = f39_arg0.controller,
			lootData = f39_local0,
			canGainXP = f39_arg1,
			redeemDuplicates = f39_arg2
		} )
	end
end

function ArmoryChooseSort( f40_arg0, f40_arg1 )
	if LUI.FlowManager.IsMenuTopmost( Engine.GetLuiRoot(), "ArmoryMenu" ) then
		LUI.FlowManager.RequestAddMenu( f40_arg0, "ArmorySortPopup", true, f40_arg0.controller, false )
	end
end

function CompareAlphabetical( f41_arg0, f41_arg1 )
	return string.lower( f41_arg0.name ) < string.lower( f41_arg1.name )
end

function CompareAlphabeticalReverse( f42_arg0, f42_arg1 )
	return string.lower( f42_arg1.name ) < string.lower( f42_arg0.name )
end

function CompareRarity( f43_arg0, f43_arg1 )
	if f43_arg0.lootRarity == f43_arg1.lootRarity then
		return CompareAlphabetical( f43_arg0, f43_arg1 )
	else
		return f43_arg1.lootRarity < f43_arg0.lootRarity
	end
end

function CompareType( f44_arg0, f44_arg1 )
	if f44_arg0.sortByTypeOrder == f44_arg1.sortByTypeOrder then
		return CompareAlphabetical( f44_arg0, f44_arg1 )
	else
		return f44_arg0.sortByTypeOrder < f44_arg1.sortByTypeOrder
	end
end

function ArmoryApplySort( f45_arg0 )
	local f45_local0 = PersistentData.Sort
	local f45_local1 = nil
	if f45_local0 == Armory.SortType.Rarity then
		f45_local1 = CompareRarity
	elseif f45_local0 == Armory.SortType.Type then
		f45_local1 = CompareType
	elseif f45_local0 == Armory.SortType.Alpha then
		f45_local1 = CompareAlphabetical
	elseif f45_local0 == Armory.SortType.ReverseAlpha then
		f45_local1 = CompareAlphabeticalReverse
	end
	table.sort( f45_arg0.inventory, f45_local1 )
	ArmoryRefreshPageItems( f45_arg0 )
end

function GridHeader( f46_arg0 )
	local self = LUI.UIElement.new()
	self.id = "armory_grid_header"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = GridLeft,
		height = GridTop,
		width = GridWidth
	} )
	self:animateToState( "default" )
	local f46_local1 = CoD.TextSettings.TitleFont
	local f46_local2 = LUI.UIText.new()
	f46_local2:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		height = f46_local1.Height,
		alignment = LUI.Alignment.Center,
		font = f46_local1.Font,
		color = Colors.s1.text_unfocused
	} )
	f46_local2:animateToState( "default" )
	f46_local2:registerEventHandler( "page_refresh", function ( element, event )
		PageTextUpdate( f46_arg0, f46_local2 )
	end )
	self:addElement( f46_local2 )
	local f46_local3 = CoD.TextSettings.TitleFontSmallBold
	local f46_local4 = LUI.UIText.new()
	f46_local4:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 44,
		height = f46_local3.Height,
		alignment = LUI.Alignment.Center,
		font = f46_local3.Font,
		color = {
			r = 0.5,
			g = 0.5,
			b = 0.5
		},
		alpha = 0.9
	} )
	f46_local4:registerAnimationState( "armory_full", {
		color = Colors.s1.overload_red
	} )
	f46_local4:animateToState( "default" )
	f46_local4:registerEventHandler( "slots_refresh", function ( element, event )
		SlotsTextUpdate( element, f46_arg0.armoryType, event.numItems, event.maxItems )
	end )
	self:addElement( f46_local4 )
	local f46_local5 = CoD.TextSettings.TitleFontMedium.Height
	self:addElement( LUI.NavBumpers.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -f46_local5 + 1,
		height = f46_local5
	}, function ( f49_arg0, f49_arg1 )
		ArmoryChangePage( f46_arg0, -1 )
	end, function ( f50_arg0, f50_arg1 )
		ArmoryChangePage( f46_arg0, 1 )
	end ) )
	return self
end

function RedeemHelpButton( f51_arg0, f51_arg1, f51_arg2, f51_arg3, f51_arg4, f51_arg5, f51_arg6 )
	local f51_local0 = LUI.ButtonHelperText.helper_text_item( nil, f51_arg1, ButtonMap[f51_arg6], nil, -1000, false, false, false, false, true, f51_arg5 )
	f51_local0.id = f51_arg0
	f51_local0.triggers_event = f51_arg6
	local f51_local1 = 10
	local f51_local2 = nil
	if f51_arg4 then
		f51_local2 = -f51_local1
		f51_local1 = nil
	end
	f51_local0:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = not f51_arg4,
		rightAnchor = f51_arg4,
		height = f51_arg2,
		bottom = -3 - f51_arg3 * f51_arg2,
		width = f51_local0.helpButtonWidth,
		left = f51_local1,
		right = f51_local2
	} )
	f51_local0:animateToState( "default" )
	return f51_local0
end

function ArmoryRedeemPopup( f52_arg0, f52_arg1 )
	local f52_local0 = f52_arg1.controller
	local f52_local1 = f52_arg1.lootData
	local f52_local2 = f52_arg1.canGainXP
	local f52_local3 = f52_arg1.redeemDuplicates
	local f52_local4 = CoDPoints.Enabled( f52_local0 )
	local f52_local5 = CreateRootElement()
	SetupDuplicateRedemptionRootData( f52_local5, 1 )
	local f52_local6 = 470
	local f52_local7 = 300
	local f52_local8 = 1
	local f52_local9 = 36
	local f52_local10 = 0.35
	local f52_local11 = 0
	local f52_local12 = Cac.GetCurrencyRedeemValue( f52_local1.guid, LUI.InventoryCurrency.XP )
	local f52_local13 = Cac.GetCurrencyRedeemValue( f52_local1.guid, LUI.InventoryCurrency.CoDPoints )
	if f52_local4 and f52_local13 and f52_local13 > 0 then
		f52_local8 = 2
		f52_local7 = f52_local7 + f52_local9
		f52_local11 = 1
	end
	local f52_local14 = AddWindow( f52_local5, f52_local7, f52_local6 )
	local f52_local15 = LUI.RarityBkg.new( f52_local14 )
	local f52_local16 = 192
	local f52_local17 = LUI.InventoryImageContainer.new( f52_local16, false, false, f52_local14 )
	LUI.InventoryImage.new( f52_local17 )
	LUI.InventoryLockedIcon.new( f52_local16, f52_local17 )
	local f52_local18, f52_local19 = LUI.InventoryTitle.new( LUI.InventoryTitle.Style.DetailsPanel, f52_local14 )
	local f52_local20 = LUI.InventoryStatImagesContainer.new( LUI.InventoryStat.Style.ArmoryCard, 6, -6 - f52_local8 * f52_local9, f52_local14 )
	AddDividers( f52_local14, f52_local9, f52_local10 )
	local f52_local21 = "@LUA_MENU_CONFIRM_REDEEM_CAPS"
	local f52_local22 = false
	if f52_local4 and f52_local13 and f52_local13 > 0 then
		f52_local22 = true
	elseif f52_local2 and f52_local12 > 0 then
		f52_local22 = true
	end
	if not f52_local22 then
		f52_local21 = "@LUA_MENU_CONFIRM_DELETE_CAPS"
	end
	local f52_local23 = RedeemHelpButton( "redeem_no_button", Engine.Localize( "@LUA_MENU_CANCEL" ), f52_local9, f52_local11, false, false, "button_secondary" )
	local f52_local24 = nil
	if f52_local2 then
		f52_local24 = Engine.Localize( "@LUA_MENU_REDEEM_AMOUNT", f52_local12 )
	else
		f52_local24 = Engine.Localize( "@LUA_MENU_DELETE_ITEM" )
	end
	if f52_local3 then
		local f52_local25 = f52_local1.itemQuantity - 1
		f52_local5.amtToRedeem = f52_local25
		f52_local5.amtLeftToRedeem = f52_local25
		if not f52_local2 then
			f52_local21 = Engine.Localize( "@LUA_MENU_CONFIRM_DELETE_DUPLICATES_CAPS", f52_local25 )
			f52_local24 = Engine.Localize( "@LUA_MENU_DELETE_ITEMS" )
		else
			f52_local12 = f52_local12 * f52_local25
			f52_local21 = Engine.Localize( "@LUA_MENU_CONFIRM_REDEEM_DUPLICATES_CAPS", f52_local25 )
			f52_local24 = Engine.Localize( "@LUA_MENU_REDEEM_AMOUNT", f52_local12 )
		end
	end
	local f52_local25 = RedeemHelpButton( "redeem_yes_button", f52_local24, f52_local9, f52_local11, true, true, "button_action" )
	local f52_local26 = nil
	if f52_local4 and f52_local13 and f52_local13 > 0 then
		local f52_local27 = Engine.Localize( "@LUA_MENU_REDEEM_CP_AMOUNT", f52_local13 )
		if f52_local3 then
			local f52_local28 = f52_local1.itemQuantity - 1
			f52_local13 = f52_local13 * f52_local28
			f52_local21 = Engine.Localize( "@LUA_MENU_CONFIRM_REDEEM_DUPLICATES_CAPS", f52_local28 )
			f52_local27 = Engine.Localize( "@LUA_MENU_REDEEM_CP_AMOUNT", f52_local13 )
		end
		AddDividers( f52_local14, f52_local9, f52_local10, 1 )
		f52_local14:addElement( RedeemHelpButton( "redeem_yes_alt_button", f52_local27, f52_local9, 0, true, true, "button_alt1" ) )
		f52_local26 = function ()
			RedeemPopupRedeemCurrency( f52_local5, f52_local0, LUI.InventoryCurrency.CoDPoints, true, f52_local1, f52_local3 )
		end
		
	end
	f52_local14:addElement( f52_local25 )
	f52_local14:addElement( f52_local23 )
	AddButtonBinder( f52_local5, nil, f52_local21, function ()
		RedeemPopupRedeemCurrency( f52_local5, f52_local0, LUI.InventoryCurrency.XP, f52_local2, f52_local1, f52_local3 )
	end, f52_local26, function ()
		RedeemPopupClose( f52_local5 )
	end )
	AddText( f52_local14, f52_local7, -f52_local7 / 2 + 2, CoD.TextSettings.TitleFontMedium, Engine.Localize( f52_local21 ) )
	AddLoadingOverlay( f52_local5, f52_local14 )
	if f52_local3 and f52_local2 then
		AddRedeemProgressWidget( f52_local5.loadingOverlay )
	end
	Engine.SetUI3DWindows( 0, 0, 0, 1, 1, CoD.UI3DScaleMode.ScaleFullScreen )
	f52_local5:setBlur( true )
	f52_local5:registerEventHandler( "menu_close", ClearBlurState )
	f52_local5.alwaysSendMenuClose = true
	f52_local5.properties = {
		controller = f52_local0
	}
	if f52_local2 then
		AddExperienceWidget( f52_local5, f52_local14, f52_local0, f52_local12 )
	else
		f52_local5:animateToState( "visible" )
	end
	if f52_local4 then
		AddCoDPointBalance( f52_local5, f52_local14, 400, f52_local0 )
	end
	LUI.RarityBkg.Update( f52_local14.rarityBkg, f52_local1 )
	LUI.InventoryImageContainer.Update( f52_local17, f52_local1 )
	LUI.InventoryTitle.UpdateNameSubtitle( f52_local18, f52_local19, f52_local1 )
	f52_local20:animateToState( "visible" )
	LUI.InventoryStatImagesContainer.Update( f52_local20, f52_local1, true )
	return f52_local5
end

function ArmoryRedeemAllDuplicatesPopup( f56_arg0, f56_arg1 )
	local f56_local0 = f56_arg1.controller
	local f56_local1 = f56_arg1.itemsWithDuplicates
	local f56_local2 = CoDPoints.Enabled( f56_local0 )
	local f56_local3 = CreateRootElement()
	local f56_local4 = Armory.GetTotalDuplicateQuantity( f56_local1 )
	SetupDuplicateRedemptionRootData( f56_local3, f56_local4 )
	local f56_local5 = 470
	local f56_local6 = 125
	local f56_local7 = 36
	local f56_local8 = 0.35
	local f56_local9 = 0
	local f56_local10 = Armory.GetTotalDuplicateXP( f56_local1 )
	local f56_local11 = Armory.GetTotalDuplicateCoDPoints( f56_local1 )
	if f56_local2 and f56_local11 and f56_local11 > 0 then
		f56_local6 = f56_local6 + f56_local7
		f56_local9 = 1
	end
	local f56_local12 = AddWindow( f56_local3, f56_local6, f56_local5 )
	AddDividers( f56_local12, f56_local7, f56_local8 )
	local f56_local13 = Engine.Localize( "@LUA_MENU_CONFIRM_REDEEM_DUPLICATES_CAPS", f56_local4 )
	local f56_local14 = RedeemHelpButton( "redeem_no_button", Engine.Localize( "@LUA_MENU_CANCEL" ), f56_local7, f56_local9, false, false, "button_secondary" )
	local f56_local15 = RedeemHelpButton( "redeem_yes_button", Engine.Localize( "@LUA_MENU_REDEEM_AMOUNT", f56_local10 ), f56_local7, f56_local9, true, true, "button_action" )
	local f56_local16 = nil
	if f56_local2 and f56_local11 and f56_local11 > 0 then
		local f56_local17 = Engine.Localize( "@LUA_MENU_REDEEM_CP_AMOUNT", f56_local11 )
		AddDividers( f56_local12, f56_local7, f56_local8, 1 )
		f56_local12:addElement( RedeemHelpButton( "redeem_yes_alt_button", f56_local17, f56_local7, 0, true, true, "button_alt1" ) )
		f56_local16 = function ()
			RedeemAllPopupRedeemCurrency( f56_local3, f56_local0, LUI.InventoryCurrency.CoDPoints, f56_local1 )
		end
		
	end
	f56_local12:addElement( f56_local15 )
	f56_local12:addElement( f56_local14 )
	AddButtonBinder( f56_local3, f56_local1, f56_local13, function ()
		RedeemAllPopupRedeemCurrency( f56_local3, f56_local0, LUI.InventoryCurrency.XP, f56_local1 )
	end, f56_local16, function ()
		ArmoryRedeemAllDuplicatesPopupClose( f56_local3 )
	end )
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f56_local7
	} )
	f56_local12:addElement( self )
	local f56_local19 = Engine.GetDvarInt( "lui_loot_duplicateredemption_max_allowed" )
	AddText( f56_local12, f56_local6, -f56_local6 / 2 + 2, CoD.TextSettings.TitleFontMedium, Engine.Localize( f56_local13 ) )
	AddText( self, CoD.TextSettings.TitleFontSmall.Height, -18, CoD.TextSettings.TitleFontSmall, Engine.Localize( "@LUA_MENU_REDEEM_ALL_DUPLICATES_DESC", f56_local19 ) )
	AddLoadingOverlay( f56_local3, f56_local12 )
	AddRedeemProgressWidget( f56_local3.loadingOverlay )
	Engine.SetUI3DWindows( 0, 0, 0, 1, 1, CoD.UI3DScaleMode.ScaleFullScreen )
	f56_local3:setBlur( true )
	f56_local3:registerEventHandler( "menu_close", ClearBlurState )
	f56_local3.alwaysSendMenuClose = true
	f56_local3.properties = {
		controller = f56_local0
	}
	AddExperienceWidget( f56_local3, f56_local12, f56_local0, f56_local10 )
	if f56_local2 then
		AddCoDPointBalance( f56_local3, f56_local12, 400, f56_local0 )
	end
	return f56_local3
end

function CreateRootElement()
	local self = LUI.UIElement.new()
	self.id = "armory_redeem_popup"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	if Engine.IsCurrentGen() then
		self:addElement( LUI.MenuGenerics.generic_popup_screen_overlay( {
			overlayAlpha = 0.8
		} ) )
	else
		self:addElement( LUI.MenuGenerics.generic_popup_screen_overlay() )
	end
	return self
end

function AddWindow( f61_arg0, f61_arg1, f61_arg2 )
	local self = LUI.UIBackgroundPanel.new()
	self:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		height = f61_arg1,
		width = f61_arg2
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:animateToState( "default" )
	f61_arg0:addElement( self )
	return self
end

function SetupDuplicateRedemptionRootData( f62_arg0, f62_arg1 )
	f62_arg0.amtToRedeem = f62_arg1
	f62_arg0.amtLeftToRedeem = f62_arg1
	f62_arg0.redeemCurrencySucceededAmt = 0
	f62_arg0.currencyRedeemed = 0
end

function AddButtonBinder( f63_arg0, f63_arg1, f63_arg2, f63_arg3, f63_arg4, f63_arg5 )
	local self = LUI.UIBindButton.new()
	self.id = "bind"
	self:registerEventHandler( "button_secondary", function ( element, event )
		if f63_arg0.redeemStarted then
			Engine.SyncPlayerXP( event.controller )
		end
		f63_arg5()
	end )
	self.handlePrimary = true
	if f63_arg3 then
		self:registerEventHandler( "button_action", function ( element, event )
			if f63_arg0.redeemStarted then
				return 
			end
			Armory.SetRefreshCache()
			Engine.PlaySound( CoD.SFX.MouseClick )
			local f65_local0 = nil
			if f63_arg1 then
				f65_local0 = Engine.Localize( "@LUA_MENU_CONFIRM_REDEEM_DUPLICATES_CAPS", Armory.CountValidCurrencyItems( f63_arg1, LUI.InventoryCurrency.XP ) )
			else
				f65_local0 = Engine.Localize( f63_arg2 )
			end
			LUI.FlowManager.RequestPopupMenu( element, "generic_yesno_popup", true, event.controller, false, {
				popup_title = f65_local0,
				message_text = Engine.Localize( "@LUA_MENU_REDEEM_CONFIRMATION" ),
				yes_action = f63_arg3
			} )
		end )
	end
	if f63_arg4 then
		self:registerEventHandler( "button_alt1", function ( element, event )
			if f63_arg0.redeemStarted then
				return 
			elseif CoDPoints.Enabled( event.controller ) then
				Armory.SetRefreshCache()
				Engine.PlaySound( CoD.SFX.MouseClick )
				local f66_local0 = nil
				if f63_arg1 then
					f66_local0 = Engine.Localize( "@LUA_MENU_CONFIRM_REDEEM_DUPLICATES_CAPS", Armory.CountValidCurrencyItems( f63_arg1, LUI.InventoryCurrency.CoDPoints ) )
				else
					f66_local0 = Engine.Localize( f63_arg2 )
				end
				LUI.FlowManager.RequestPopupMenu( element, "generic_yesno_popup", true, event.controller, false, {
					popup_title = f66_local0,
					message_text = Engine.Localize( "@LUA_MENU_REDEEM_CONFIRMATION" ),
					yes_action = f63_arg4
				} )
			end
		end )
	end
	f63_arg0:addElement( self )
end

function AddDividers( f67_arg0, f67_arg1, f67_arg2, f67_arg3 )
	if not f67_arg3 then
		f67_arg3 = 0
	end
	local f67_local0 = -(f67_arg3 * f67_arg1)
	local self = LUI.UIImage.new()
	self:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -f67_arg1 + f67_local0,
		left = 1,
		height = 1,
		right = -1,
		red = 1,
		green = 1,
		blue = 1,
		alpha = f67_arg2
	} )
	self:animateToState( "default" )
	f67_arg0:addElement( self )
	local f67_local2 = LUI.UIImage.new()
	f67_local2:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		bottom = -1 + f67_local0,
		width = 1,
		height = f67_arg1 - 2,
		red = 1,
		green = 1,
		blue = 1,
		alpha = f67_arg2
	} )
	f67_local2:animateToState( "default" )
	f67_arg0:addElement( f67_local2 )
end

function CodPointBalanceAnimationFrame( f68_arg0, f68_arg1 )
	local f68_local0 = f68_arg0.sound_idx
	local f68_local1 = Engine.IsSoundPlaying
	local f68_local2 = f68_local1( f68_arg0.sound_idx )
	local f68_local3 = Engine
	f68_local3 = f68_local1.PlaySound
	f68_local3 = f68_local1( "ui_mp_upgrage_xp_bar_fill" )
	f68_arg0.sound_idx = f68_local3
	f68_local1 = f68_local0 and f68_local2 or f68_local3
	f68_local1 = f68_arg0:animationTimeLeft()
	f68_arg0:setText( math.floor( f68_arg0.startValue + (f68_arg0.endValue - f68_arg0.startValue) * LUI.clamp( (f68_arg0.animationDuration - f68_local1) / f68_arg0.animationDuration, 0, 1 ) ) )
	if f68_local1 == 0 then
		LUI.UITimer.Stop( f68_arg0.animationTimer )
		f68_arg0:dispatchEventToRoot( {
			name = "codpoint_widget_sequences_complete"
		} )
		if f68_arg0.sound_idx and Engine.IsSoundPlaying( f68_arg0.sound_idx ) then
			Engine.StopSound( f68_arg0.sound_idx )
			f68_arg0.sound_idx = nil
		end
	end
end

function AddCoDPointBalance( f69_arg0, f69_arg1, f69_arg2, f69_arg3 )
	local f69_local0 = CoDPoints.GetCoDPoints( f69_arg3 )
	local f69_local1 = CoD.TextSettings.BodyFontSmall
	local f69_local2 = CoD.TextSettings.BodyFont
	local f69_local3 = Engine.GetCurrentLanguage() == 16
	local f69_local4 = 300
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f69_arg2 / 2 + 25,
		width = 300
	} )
	self:registerAnimationState( "centered", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = 300
	} )
	self:animateToState( "default" )
	local f69_local6 = LUI.UIText.new()
	f69_local6:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		font = f69_local1.Font,
		height = f69_local1.Height,
		alignment = LUI.Alignment.Center,
		color = Colors.yellow
	} )
	f69_local6:animateToState( "default" )
	f69_local6:setText( Engine.Localize( "LUA_MENU_TOTAL_CP_CAPS" ) )
	local f69_local7 = LUI.UIText.new()
	f69_local7:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = f69_local1.Height,
		font = f69_local2.Font,
		height = f69_local2.Height,
		alignment = LUI.Alignment.Center,
		color = Colors.yellow
	} )
	f69_local7:animateToState( "default" )
	f69_local7:setText( f69_local0 )
	local f69_local8 = LUI.UITimer.new( 32, "animate_number_update", nil, false, f69_local7, false, true )
	f69_local7.animationTimer = f69_local8
	f69_local7:addElement( f69_local8 )
	local f69_local9 = LUI.UIImage.new()
	f69_local9.repositionIcon = function ( f70_arg0 )
		if not f70_arg0 then
			f70_arg0 = f69_local7:getText()
		end
		local f70_local0, f70_local1, f70_local2, f70_local3 = GetTextDimensions( f70_arg0, f69_local2.Font, f69_local2.Height )
		local f70_local4 = {
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			width = 20,
			height = 20,
			material = RegisterMaterial( CoD.Material.CoDPoints )
		}
		if f69_local3 then
			f70_local4.right = -8 - f70_local2 / 2
		else
			f70_local4.left = 8 + f70_local2 / 2
		end
		f69_local9:registerAnimationState( "default", f70_local4 )
		f69_local9:animateToState( "default" )
	end
	
	f69_local9.repositionIcon()
	self:registerEventHandler( "codpoint_widget_play", function ( element, event )
		self:animateToState( "centered", f69_local4 )
		f69_arg1:animateToState( "hidden", f69_local4 )
	end )
	self:registerEventHandler( "transition_complete_centered", function ( element, event )
		f69_local7.animationDuration = 1500
		f69_local7.startValue = f69_local0
		f69_local7.endValue = CoDPoints.GetCoDPoints( f69_arg3 )
		f69_local7:animateToState( "default", f69_local7.animationDuration )
		LUI.UITimer.Enable( f69_local7.animationTimer )
		LUI.UITimer.Reset( f69_local7.animationTimer )
		f69_local9.repositionIcon( f69_local7.endValue )
	end )
	f69_local7:registerEventHandler( "animate_number_update", CodPointBalanceAnimationFrame )
	f69_local7:registerEventHandler( "menu_close", function ( element, event )
		if element.sound_idx and Engine.IsSoundPlaying( element.sound_idx ) then
			Engine.StopSound( element.sound_idx )
			element.sound_idx = nil
		end
	end )
	self:addElement( f69_local6 )
	self:addElement( f69_local7 )
	f69_local7:addElement( f69_local9 )
	f69_arg0:addElement( self )
end

function AddText( f74_arg0, f74_arg1, f74_arg2, f74_arg3, f74_arg4 )
	local self = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		bottom = f74_arg2,
		height = f74_arg3.Height,
		font = f74_arg3.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_focused
	} )
	self:setText( f74_arg4 )
	f74_arg0:addElement( self )
end

function AddLoadingOverlay( menu, controller )
	local loadingOverlay = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		alpha = 1
	} )
	loadingOverlay:registerAnimationState( "hidden", {
		alpha = 0
	} )
	controller:addElement( loadingOverlay )
	menu.loadingOverlay = loadingOverlay
	
	loadingOverlay:animateToState( "hidden" )
	local f75_local1 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		color = Colors.black,
		alpha = 0.8
	} )
	f75_local1.id = "redeem_loading_overlay"
	loadingOverlay:addElement( f75_local1 )
	LUI.MenuBuilder.BuildAddChild( loadingOverlay, {
		type = "loading_animation_widget"
	} )
end

function AddRedeemProgressWidget( f76_arg0 )
	local f76_local0 = CoD.TextSettings.TitleFontSmall
	
	local progressText = LUI.UIText.new()
	progressText:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		height = f76_local0.Height,
		top = 25,
		font = f76_local0.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_focused
	} )
	progressText:animateToState( "default" )
	progressText:setText( "" )
	f76_arg0:addElement( progressText )
	f76_arg0.progressText = progressText
	
end

function AddExperienceWidget( f77_arg0, f77_arg1, f77_arg2, f77_arg3 )
	local f77_local0 = 300
	local f77_local1 = LUI.AARExperienceWidget.new( nil, {
		skip_animation = true,
		ignore_last_game_unlocks = true,
		preview_gain = f77_arg3,
		start_animation_delay = f77_local0 + 500,
		controller = f77_arg2
	} )
	f77_local1:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		top = 55,
		height = 113
	} )
	f77_local1:registerAnimationState( "centered", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		height = 113
	} )
	f77_local1.id = "aar_experience_widget_id"
	f77_local1:animateToState( "default" )
	f77_arg0:registerEventHandler( "widget_play", function ( element, event )
		f77_local1:animateToState( "centered", f77_local0 )
		f77_arg1:animateToState( "hidden", f77_local0 )
	end )
	f77_arg0:registerEventHandler( "widget_sequences_complete", function ( element, event )
		element.widget_initialized = true
		element:animateToState( "visible" )
	end )
	f77_arg0:addElement( f77_local1 )
	return f77_arg0
end

function SortPopupButton( f80_arg0, f80_arg1, f80_arg2, f80_arg3 )
	local self = LUI.UIButton.new()
	self.id = "sort_button_" .. f80_arg0
	self:makeFocusable()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		height = f80_arg2,
		width = f80_arg1
	} )
	self:animateToState( "default" )
	self:registerEventHandler( "button_action", function ( element, event )
		SortPopupButtonSort( element, event, f80_arg0 )
	end )
	local f80_local1 = LUI.UIBackgroundPanel.new()
	f80_local1:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true
	} )
	f80_local1:animateToState( "default" )
	self:addElement( f80_local1 )
	self:addElement( LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" ) )
	local f80_local2 = CoD.TextSettings.TitleFontMedium
	local f80_local3 = LUI.UIText.new()
	f80_local3:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		height = f80_local2.Height,
		alignment = LUI.Alignment.Center,
		font = f80_local2.Font,
		color = Colors.s1.text_unfocused
	} )
	f80_local3:registerAnimationState( "focused", {
		color = Colors.s1.text_focused
	} )
	f80_local3:animateToState( "default" )
	f80_local3:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
	f80_local3:registerEventHandler( "button_over", MBh.AnimateToState( "focused" ) )
	f80_local3:setText( Engine.Localize( f80_arg3 ) )
	self:addElement( f80_local3 )
	return self
end

function ArmorySortPopup( f82_arg0, f82_arg1 )
	local f82_local0 = f82_arg1.controller
	local self = LUI.UIElement.new()
	self.id = "armory_sort_popup"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	self:addElement( LUI.MenuGenerics.generic_popup_screen_overlay() )
	local f82_local2 = 200
	local f82_local3 = LUI.UIVerticalList.new()
	f82_local3:makeFocusable()
	f82_local3:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		width = f82_local2,
		alignment = LUI.Alignment.Middle
	} )
	f82_local3:animateToState( "default" )
	self:addElement( f82_local3 )
	local f82_local4 = CoD.TextSettings.TitleFontMedium
	local f82_local5 = LUI.UIText.new()
	f82_local5:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		height = f82_local4.Height,
		alignment = LUI.Alignment.Center,
		font = f82_local4.Font,
		color = Colors.s1.text_focused
	} )
	f82_local5:animateToState( "default" )
	f82_local5:setText( Engine.Localize( "@LUA_MENU_SORT_BY_CAPS" ) )
	f82_local3:addElement( f82_local5 )
	for f82_local6 = 1, #SortLabels, 1 do
		f82_local3:addElement( SortPopupButton( f82_local6, f82_local2, 33, SortLabels[f82_local6] ) )
	end
	local f82_local6 = LUI.UIBindButton.new()
	f82_local6.id = "bind"
	f82_local6:registerEventHandler( "button_secondary", MBh.LeaveMenu() )
	self:addElement( f82_local6 )
	Engine.SetUI3DWindows( 0, 0, 0, 1, 1, CoD.UI3DScaleMode.ScaleFullScreen )
	self:setBlur( true )
	self:registerEventHandler( "menu_close", ClearBlurState )
	self.alwaysSendMenuClose = true
	return self
end

function ArmorySplashesDef( menu, controller )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self.id = "armory_splashes_popup"
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "splashesHudDef"
	} )
	return self
end

function ArmoryMenu( f84_arg0, f84_arg1 )
	local f84_local0 = LUI.MenuTemplate.new( f84_arg0, {
		menu_title = "@LUA_MENU_ARMORY_CAPS"
	} )
	local f84_local1 = f84_arg1.armoryType
	if not f84_local1 then
		f84_local1 = Armory.Type.Redeemable
	end
	f84_local0.armoryType = f84_local1
	f84_local0:registerEventHandler( "gain_focus", ArmoryOnGainFocus )
	f84_local0:registerEventHandler( "item_focused", ArmoryOnItemFocus )
	f84_local0:registerEventHandler( "inventory_change", ArmoryRefreshInventory )
	f84_local0:registerEventHandler( "sort_items", ArmoryApplySort )
	f84_local0:registerEventHandler( "inventory", ArmoryRefreshInventory )
	local f84_local2 = LUI.LootDetailsPanel.new( GridTop, 0, GridHeight, DetailsPanelWidth, LUI.LootDetailsPanel.Style.ArmoryPanel )
	f84_local0.detailsPanel = f84_local2
	f84_local0:addElement( f84_local2 )
	f84_local0:addElement( GridHeader( f84_local0 ) )
	local self = LUI.UIGrid.new( nil, {
		id = "armory_grid",
		elementsPerRow = GridCols,
		hSpacing = GridHSpacing,
		vSpacing = GridVSpacing,
		rowHeight = CardHeight,
		hAlign = LUI.Alignment.Left,
		vAlign = LUI.Alignment.Top
	} )
	f84_local0.armoryGrid = self
	self:makeFocusable()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = GridTop,
		bottom = 0,
		left = GridLeft,
		right = 0
	} )
	self:animateToState( "default" )
	f84_local0:addElement( self )
	f84_local0.controller = Cac.GetSelectedControllerIndex()
	for f84_local4 = 1, GridItems, 1 do
		local f84_local7 = LUI.InventoryCard.new( LUI.InventoryCard.Style.ArmoryCard, f84_local4, CardWidth, CardHeight, 0, 0 )
		f84_local7:registerEventHandler( "button_action", InventoryCardEquip )
		f84_local7:registerEventHandler( "button_over", InventoryCardGainFocus )
		f84_local7:registerEventHandler( "page_refresh", InventoryCardOnData )
		self:addElement( f84_local7 )
	end
	f84_local0.timer = LUI.UITimer.new( 1000, {
		name = "expiration_update"
	}, nil, false, f84_local0, false, not f84_arg1.enableTimerRefresh )
	f84_local0:registerEventHandler( "expiration_update", ArmoryRefreshItemExpiration )
	f84_local0:addElement( f84_local0.timer )
	ArmoryRefreshInventory( f84_local0 )
	LUI.MenuBuilder.BuildAddChild( f84_local0, {
		type = "ArmorySplashesDef"
	} )
	return f84_local0
end

f0_local0 = function ()
	Armory.EnableMenuCache()
end

f0_local1 = function ( f86_arg0 )
	if f86_arg0 ~= "ArmoryRedeemPopup" and f86_arg0 ~= "ArmoryRedeemAllDuplicatesPopup" and f86_arg0 ~= "ArmorySortPopup" then
		Armory.DisableMenuCache()
	end
end

f0_local2 = function ()
	f0_local0()
	Cac.NotifyVirtualLobby( "classpreview", -1 )
	Cac.NotifyVirtualLobby( "cao", -1 )
end

LUI.MenuBuilder.registerType( "ArmoryMenu", ArmoryMenu )
LUI.MenuBuilder.registerType( "ArmorySplashesDef", ArmorySplashesDef )
LUI.MenuBuilder.registerPopupType( "ArmoryRedeemPopup", ArmoryRedeemPopup )
LUI.MenuBuilder.registerPopupType( "ArmoryRedeemAllDuplicatesPopup", ArmoryRedeemAllDuplicatesPopup )
LUI.MenuBuilder.registerPopupType( "ArmorySortPopup", ArmorySortPopup )
VLobby.InitMenuMode( "ArmoryMenu", VirtualLobbyModes.LUI_MODE_OBSCURED, PersistentBackground.StackFunc( PersistentBackground.Variants.ArmoryBackground, nil, f0_local0 ), f0_local1 )
LUI.FlowManager.RegisterStackResumeBehaviour( "ArmoryMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.ArmoryBackground, nil, f0_local2 ) )
LUI.FlowManager.RegisterStackPushOverBehaviour( "ArmoryMenu", f0_local1 )
LockTable( _M )
