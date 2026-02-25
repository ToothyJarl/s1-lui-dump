local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPNewItemsList = InheritFrom( LUI.MenuTemplate )
LUI.MPNewItemsList.NumCards = 3
LUI.MPNewItemsList.CardWidth = 300
LUI.MPNewItemsList.CardHeight = 500
LUI.MPNewItemsList.CardSpacing = 32
LUI.MPNewItemsList.MiddleCard = math.ceil( LUI.MPNewItemsList.NumCards / 2 )
LUI.MPNewItemsList.InverseAspect = 0.56
LUI.MPNewItemsList.RevealAlphaDuration = 500
LUI.MPNewItemsList.LastCSDCount_WhenOpening = {}
LUI.MPNewItemsList.CSD_Packages = nil
LUI.MPNewItemsList.ItemsReceivedCache = nil
LUI.MPNewItemsList.CardOpenDelayState = {
	Default = 1,
	Wait = 2,
	Timeout = 3,
	Reveal = 4
}
f0_local0 = LUI.MPNewItemsList
f0_local1 = {
	Rotate = {
		name = "supply_drop_rotation",
		width = LUI.MPNewItemsList.CardWidth,
		height = LUI.MPNewItemsList.CardWidth * LUI.MPNewItemsList.InverseAspect
	},
	Glitch = {
		name = "supply_drop_glitch",
		width = LUI.MPNewItemsList.CardWidth,
		height = LUI.MPNewItemsList.CardWidth * LUI.MPNewItemsList.InverseAspect
	},
	MTX_Glitch = {
		name = "supply_drop_glitch2",
		width = LUI.MPNewItemsList.CardWidth,
		height = LUI.MPNewItemsList.CardWidth * LUI.MPNewItemsList.InverseAspect
	},
	RevealMissing = {
		name = "supply_drop_reveal_blue",
		width = 360,
		height = 540,
		isReveal = true
	},
	RevealBlue = {
		name = "supply_drop_reveal_blue",
		sound = "ui_cac_reinforce_reveal_item_enlisted",
		width = 360,
		height = 540,
		isReveal = true
	},
	RevealGreen = {
		name = "supply_drop_reveal_green",
		sound = "ui_cac_reinforce_reveal_item_rare",
		width = 360,
		height = 540,
		isReveal = true
	}
}
f0_local2 = {
	name = "supply_drop_reveal_orange",
	sound = "ui_cac_reinforce_reveal_item_elite"
}
local f0_local3
if not Engine.IsCurrentLanguageJapanese() then
	f0_local3 = "dds_gdn_react_elite"
	if not f0_local3 then
	
	else
		f0_local2.voice_over = f0_local3
		f0_local2.width = 360
		f0_local2.height = 540
		f0_local2.isReveal = true
		f0_local1.RevealOrange = f0_local2
		f0_local1.RevealPurple = {
			name = "supply_drop_reveal_purple",
			sound = "ui_cac_reinforce_reveal_item_legendary",
			width = 360,
			height = 540,
			isReveal = true
		}
		f0_local0.Videos = f0_local1
		LUI.MPNewItemsList.RarityToVideo = {
			LUI.MPNewItemsList.Videos.RevealGreen,
			LUI.MPNewItemsList.Videos.RevealGreen,
			LUI.MPNewItemsList.Videos.RevealBlue,
			LUI.MPNewItemsList.Videos.RevealOrange,
			LUI.MPNewItemsList.Videos.RevealPurple,
			nil,
			LUI.MPNewItemsList.Videos.RevealMissing
		}
		LUI.MPNewItemsList.PlayNextVideo = function ( f1_arg0 )
			assert( f1_arg0.RevealSequence ~= nil )
			if #f1_arg0.RevealSequence > 0 then
				local f1_local0 = f1_arg0.RevealSequence[1].info
				local f1_local1 = f1_arg0.RevealSequence[1].card
				if f1_local0 then
					Engine.PlayMenuVideo( f1_local0.name, 0, true )
					f1_local1:ShowBinkImage( (LUI.MPNewItemsList.CardWidth - f1_local0.width) / 2 - LUI.MPNewItemsList.CardWidth / 2, (LUI.MPNewItemsList.CardHeight - f1_local0.height) / 2 - LUI.MPNewItemsList.CardHeight / 2, f1_local0.width, f1_local0.height )
				end
				if not f1_local0 or f1_local0.isReveal then
					if f1_arg0.listInvalid then
						HorizSlideListUpdateData( f1_arg0.cardSlider, f1_arg0.NewItems, true )
						f1_arg0.listInvalid = false
					end
					local f1_local2 = Engine.PlaySound
					local f1_local3
					if f1_local0 then
						f1_local3 = f1_local0.sound
						if not f1_local3 then
						
						else
							f1_local2( f1_local3 )
							if f1_local0 and f1_local0.voice_over then
								Engine.PlaySound( f1_local0.voice_over )
							end
							f1_local1:FadeInOut( true, true, LUI.MPNewItemsList.RevealAlphaDuration )
						end
					end
					f1_local3 = "ui_cac_reinforce_reveal_item"
				end
				return true
			else
				return false
			end
		end
		
		LUI.MPNewItemsList.CheckRevealProgress = function ( f2_arg0 )
			if Engine.IsVideoFinished() then
				local f2_local0 = f2_arg0.RevealSequence[1].card
				f2_local0:HideBinkImage()
				table.remove( f2_arg0.RevealSequence, 1 )
				if not f2_arg0:PlayNextVideo() then
					f2_local0.list.lock = false
					f2_local0.list.currentOpenDelayState = LUI.MPNewItemsList.CardOpenDelayState.Default
					f2_arg0:FadeInOutCards( true, false )
					f2_arg0:registerEventHandler( "CheckRevealProgress", nil )
					LUI.UITimer.Stop( f2_arg0.revealTimer )
					f2_arg0:removeElement( f2_arg0.revealTimer )
					f2_arg0.revealTimer = nil
					f2_arg0.RevealSequence = nil
					if Engine.IsCurrentGen() then
						Engine.StopMenuVideo()
					end
					local f2_local1 = false
					for f2_local2 = 1, #f2_arg0.NewItems, 1 do
						local f2_local5 = f2_arg0.NewItems[f2_local2]
						if not f2_local1 then
							f2_local1 = f2_local5.isOverflow
						end
					end
					local f2_local2 = "default"
					if f2_local1 then
						f2_local2 = "visible"
					end
					f2_arg0.overflowInfoText:animateToState( f2_local2 )
				end
			end
		end
		
		function GoToArmory( f3_arg0, f3_arg1 )
			LUI.FlowManager.RequestAddMenu( f3_arg0, "ArmoryMenu", true, f3_arg1, false, {
				armoryType = Armory.Type.Redeemable
			} )
		end
		
		LUI.MPNewItemsList.AppendNewMTXSPIDs = function ( f4_arg0 )
			if LUI.MPNewItemsList.CSD_Packages then
				local f4_local0 = {}
				if LUI.MPNewItemsList.CSD_Packages.spid ~= nil then
					f4_local0[LUI.MPNewItemsList.CSD_Packages.spid] = true
				end
				for f4_local1 = 1, #LUI.MPNewItemsList.CSD_Packages.additional_spids, 1 do
					f4_local0[LUI.MPNewItemsList.CSD_Packages.additional_spids[f4_local1]] = true
				end
				local f4_local1 = Engine.Loot_GetUnopenedSupplyPackages( f4_arg0 )
				for f4_local2 = 1, #f4_local1, 1 do
					if f4_local1[f4_local2].origin == LUI.LootOrigin.MTX and not f4_local0[f4_local1[f4_local2].spid] then
						LUI.MPNewItemsList.CSD_Packages.additional_spids[#LUI.MPNewItemsList.CSD_Packages.additional_spids + 1] = f4_local1[f4_local2].spid
						f4_local0[f4_local1[f4_local2].spid] = true
					end
				end
				if #LUI.MPNewItemsList.CSD_Packages.additional_spids > 0 and not LUI.MPNewItemsList.CSD_Packages.spid then
					LUI.MPNewItemsList.CSD_Packages.spid = LUI.MPNewItemsList.CSD_Packages.additional_spids[#LUI.MPNewItemsList.CSD_Packages.additional_spids]
					table.remove( LUI.MPNewItemsList.CSD_Packages.additional_spids, #LUI.MPNewItemsList.CSD_Packages.additional_spids )
				end
			end
		end
		
		LUI.MPNewItemsList.OnSupplyPackagesFetched = function ( f5_arg0, f5_arg1 )
			if f5_arg1.inventoryEventType == LUI.InventoryEventType.TaskCompleted and f5_arg1.inventoryTaskType == LUI.InventoryTaskType.GetCoupons and f5_arg1.success and LUI.MPNewItemsList.CSD_Packages then
				LUI.MPNewItemsList.AppendNewMTXSPIDs( f5_arg0.controller )
				f5_arg0:dispatchEventToRoot( {
					name = "OnSupplyPackagesFetched"
				} )
			end
		end
		
		LUI.MPNewItemsList.Card_ProcessInventoryEvent = function ( f6_arg0, f6_arg1 )
			if f6_arg0.lootData and f6_arg0.lootData.lootType == ItemTypes.SupplyDrop then
				if f6_arg1.inventoryEventType == LUI.InventoryEventType.ProductsUpdated then
					local f6_local0 = f6_arg0.list.controller
					assert( f6_local0 )
					local f6_local1 = f6_arg0.lootData.spid
					local f6_local2 = f6_arg0.lootData.origin
					if f6_local1 and f6_local2 and Engine.Loot_IsSupplyPackageReadyToBeOpen( f6_local0, f6_local1, f6_local2 ) then
						f6_arg0:Refresh( f6_arg0.lootData, true )
					end
				elseif f6_arg0.opening and f6_arg1.inventoryEventType == LUI.InventoryEventType.TaskCompleted and f6_arg1.inventoryTaskType == LUI.InventoryTaskType.RedeemCoupons and f6_arg1.success then
					f6_arg0.opening = nil
					f6_arg0.list.currentOpenDelayState = LUI.MPNewItemsList.CardOpenDelayState.Reveal
				end
			end
		end
		
		LUI.MPNewItemsList.OpenSupplyDrop = function ( f7_arg0 )
			if not f7_arg0.opening and Engine.GetDvarBool( "virtualLobbyReady" ) then
				local f7_local0 = f7_arg0.list.controller
				assert( f7_local0 )
				if f7_arg0.lootData.isOverflow then
					GoToArmory( f7_arg0, f7_local0 )
					return 
				end
				HorizSlideListTrySelectItem( f7_arg0.list.cardSlider, f7_arg0 )
				local f7_local1 = f7_arg0.lootData.spid
				local f7_local2 = f7_arg0.lootData.origin
				if f7_local2 == LUI.LootOrigin.MTX then
					LUI.MPNewItemsList.LastCSDCount_WhenOpening[f7_local0] = f7_arg0.lootData.quantity
				end
				LUI.MPNewItemsList.RemoveActionHelp( f7_arg0 )
				if Engine.Loot_IsSupplyPackageReadyToBeOpen( f7_local0, f7_local1, f7_local2 ) then
					f7_arg0.opening = true
					LUI.MPNewItemsList.ItemsReceivedCache = Engine.Loot_GetSupplyPackageContent( f7_local0, f7_local1, f7_local2 )
					LUI.MPNewItemsList.ConsumeSupplyDrop( f7_arg0, f7_local0, f7_local1, f7_local2 )
				end
			end
		end
		
		f0_local0 = function ( f8_arg0 )
			if f8_arg0 and f8_arg0.list.openDelayTimer then
				local f8_local0 = Engine.GetLuiRoot()
				if LUI.FlowManager.IsMenuTopmost( f8_local0, "popup_supplydrop_startopen" ) then
					LUI.FlowManager.RequestLeaveMenuByName( "popup_supplydrop_startopen", nil, true )
				elseif LUI.FlowManager.IsMenuTopmost( f8_local0, "popup_supplydrop_timeout" ) then
					LUI.FlowManager.RequestLeaveMenuByName( "popup_supplydrop_timeout", nil, true )
				elseif LUI.FlowManager.IsMenuTopmost( f8_local0, "popup_supplydrop_confirmcancel" ) then
					LUI.FlowManager.RequestLeaveMenuByName( "popup_supplydrop_confirmcancel", nil, true )
				end
				LUI.UITimer.Stop( f8_arg0.list.openDelayTimer )
				f8_arg0.list:removeElement( f8_arg0.list.openDelayTimer )
				f8_arg0.list.openDelayTimer = nil
				f8_arg0.list.currentOpenDelay = 0
				f8_arg0.list.loadingAnimation:animateToState( "hidden" )
				f8_arg0.list:registerEventHandler( "CheckItemsInInventory", nil )
			end
		end
		
		LUI.MPNewItemsList.CheckItemsInInventory = function ( f9_arg0, f9_arg1 )
			f9_arg0.list.currentOpenDelay = f9_arg0.list.currentOpenDelay + f9_arg0.list.inventoryQueryInterval
			if f9_arg0.list.currentOpenDelayState ~= LUI.MPNewItemsList.CardOpenDelayState.Reveal then
				local f9_local0 = LUI.MPNewItemsList.CardOpenDelayState.Default
				if f9_arg0.list.openDelayTimeout < f9_arg0.list.currentOpenDelay then
					f9_local0 = LUI.MPNewItemsList.CardOpenDelayState.Timeout
				elseif f9_arg0.list.openDelayWait < f9_arg0.list.currentOpenDelay then
					f9_local0 = LUI.MPNewItemsList.CardOpenDelayState.Wait
				end
				if f9_arg0.list.currentOpenDelayState ~= f9_local0 then
					f9_arg0.list.currentOpenDelayState = f9_local0
					if f9_arg0.list.currentOpenDelayState == LUI.MPNewItemsList.CardOpenDelayState.Wait then
						LUI.FlowManager.RequestAddMenu( f9_arg0, "popup_supplydrop_startopen", true, f9_arg1, false, {
							weak_card = setmetatable( {
								value = f9_arg0
							}, {
								__mode = "v"
							} )
						} )
					elseif f9_arg0.list.currentOpenDelayState == LUI.MPNewItemsList.CardOpenDelayState.Timeout then
						if LUI.FlowManager.IsMenuTopmost( Engine.GetLuiRoot(), "popup_supplydrop_startopen" ) then
							LUI.FlowManager.RequestLeaveMenuByName( "popup_supplydrop_startopen", nil, true )
						end
						LUI.FlowManager.RequestAddMenu( f9_arg0, "popup_supplydrop_timeout", true, f9_arg1, false, {
							weak_card = setmetatable( {
								value = f9_arg0
							}, {
								__mode = "v"
							} )
						} )
					end
				end
				return 
			end
			f0_local0( f9_arg0 )
			local f9_local0 = true
			if f9_arg0.listItemData.origin == LUI.LootOrigin.MTX then
				if #LUI.MPNewItemsList.CSD_Packages.additional_spids > 0 then
					LUI.MPNewItemsList.CSD_Packages.spid = LUI.MPNewItemsList.CSD_Packages.additional_spids[#LUI.MPNewItemsList.CSD_Packages.additional_spids]
					table.remove( LUI.MPNewItemsList.CSD_Packages.additional_spids, #LUI.MPNewItemsList.CSD_Packages.additional_spids )
					f9_local0 = false
				else
					LUI.MPNewItemsList.CSD_Packages.spid = nil
					local f9_local1 = LUI.MPNewItemsList.LastCSDCount_WhenOpening[f9_arg1]
					if f9_local1 then
						f9_local1 = LUI.MPNewItemsList.LastCSDCount_WhenOpening[f9_arg1] > 1
					end
					if f9_local1 then
						f9_local0 = false
					end
				end
				if not f9_local0 then
					table.remove( f9_arg0.list.NewItems, f9_arg0.listItemData.listDataIndex )
					table.insert( f9_arg0.list.NewItems, 1, LUI.MPNewItemsList.CSD_Packages )
				end
			end
			if f9_local0 then
				table.remove( f9_arg0.list.NewItems, f9_arg0.listItemData.listDataIndex )
			end
			local f9_local1 = {}
			local f9_local2 = {}
			if f9_arg0.lootData.origin == LUI.LootOrigin.MTX then
				f9_local2.info = LUI.MPNewItemsList.Videos.MTX_Glitch
			else
				f9_local2.info = LUI.MPNewItemsList.Videos.Glitch
			end
			f9_local2.card = f9_arg0
			f9_local1[1] = f9_local2
			local f9_local3 = LUI.MPNewItemsList.ItemsReceivedCache
			local f9_local4 = {
				1,
				2,
				0
			}
			local f9_local5 = 0
			if #f9_local3 > 2 then
				f9_local5 = 1
			end
			local f9_local6 = f9_arg0.list.cardSlider.listElems
			local f9_local7 = {}
			local f9_local8 = 3
			local f9_local9 = false
			for f9_local10 = 1, #f9_local3, 1 do
				local f9_local13 = false
				local f9_local14 = f9_local3[f9_local10].guid
				local f9_local15 = {
					guid = f9_local14,
					controller = f9_arg1
				}
				local f9_local16 = LUI.InventoryUtils.GetLootData( f9_local14 )
				if f9_local16 and f9_local16.lootType == ItemTypes.SupplyDrop and f9_local16.origin == LUI.LootOrigin.MTX then
					local f9_local17 = LUI.MPNewItemsList.LastCSDCount_WhenOpening
					local f9_local18 = LUI.MPNewItemsList.LastCSDCount_WhenOpening[f9_arg1]
					if not f9_local18 then
						f9_local18 = 0
					end
					f9_local17[f9_arg1] = f9_local18 + 1
					f9_local13 = f9_local9
					if not f9_local13 then
						if not LUI.MPNewItemsList.CSD_Packages then
							LUI.MPNewItemsList.CSD_Packages = {
								lootType = ItemTypes.SupplyDrop,
								origin = LUI.LootOrigin.MTX,
								spid = nil,
								additional_spids = {}
							}
							LUI.MPNewItemsList.AppendNewMTXSPIDs( f9_arg1 )
						else
							for f9_local17 = 1, #f9_arg0.list.NewItems, 1 do
								if f9_arg0.list.NewItems[f9_local17] == LUI.MPNewItemsList.CSD_Packages then
									table.remove( f9_arg0.list.NewItems, f9_local17 )
									break
								end
							end
						end
						f9_local16 = LUI.MPNewItemsList.CSD_Packages
						f9_local15 = LUI.MPNewItemsList.CSD_Packages
						f9_local9 = true
					end
				end
				if not f9_local13 then
					f9_local7[#f9_local7 + 1] = f9_local16
					if f9_local8 < #f9_local7 then
						table.insert( f9_arg0.list.NewItems, 1, f9_local15 )
					end
				end
			end
			local f9_local10 = math.min( #f9_local7, f9_local8 )
			for f9_local11 = 1, f9_local10, 1 do
				local f9_local14 = {
					lootData = f9_local7[f9_local11],
					card = f9_local6[f9_local4[f9_local11] + f9_local5],
					info = LUI.MPNewItemsList.RarityToVideo[f9_local14.lootData.lootRarity]
				}
				table.insert( f9_arg0.list.NewItems, math.max( 1, f9_local4[f9_local11] ), f9_local14.lootData )
				f9_local1[#f9_local1 + 1] = f9_local14
			end
			local f9_local11 = IsArmoryFull( f9_arg1 )
			for self = 1, #f9_arg0.list.NewItems, 1 do
				local f9_local15 = f9_arg0.list.NewItems[self]
				if f9_local15.lootType == ItemTypes.SupplyDrop and f9_local15.origin ~= LUI.LootOrigin.MTX then
					f9_local15.isOverflow = f9_local11
				end
			end
			f9_arg0.list.RevealSequence = f9_local1
			f9_arg0.list.lock = true
			f9_arg0.list.listInvalid = true
			f9_arg0.list:FadeInOutCards( false, true )
			f9_arg0.list:PlayNextVideo()
			Engine.PlaySound( "ui_cac_reinforce_open" )
			local self = LUI.UITimer.new( 1, "CheckRevealProgress" )
			self.id = "new_items_reveal_timer"
			f9_arg0.list:addElement( self )
			f9_arg0.list.revealTimer = self
			f9_arg0.list:registerEventHandler( "CheckRevealProgress", LUI.MPNewItemsList.CheckRevealProgress )
		end
		
		LUI.MPNewItemsList.ConsumeSupplyDrop = function ( f10_arg0, f10_arg1, f10_arg2, f10_arg3 )
			f10_arg0:Refresh( f10_arg0.lootData, true )
			local f10_local0 = Engine.Inventory_GetArmorySlotsUsed( f10_arg1 )
			local f10_local1 = LUI.InventoryUtils.GetNumArmorySlots( f10_arg1 )
			local f10_local2 = 0
			local f10_local3 = LUI.MPNewItemsList.ItemsReceivedCache
			for self = 1, #f10_local3, 1 do
				local f10_local7 = f10_local3[self].guid
				LUI.ComScore.LogSupplyDrop( f10_arg1, f10_local7, f10_arg3 == LUI.LootOrigin.MTX )
				if LUI.InventoryUtils.ItemRequiresArmorySlot( f10_local7 ) and f10_arg3 ~= LUI.LootOrigin.MTX and f10_local1 < f10_local0 + 1 then
					f10_local2 = f10_local2 + 1
					if f10_local2 > LUI.InventoryUtils.MaxOverflowLoot then
						DebugPrint( "Exceeded loot overflow limit, this is bad!" )
						f10_local2 = LUI.InventoryUtils.MaxOverflowLoot
					end
					Engine.SetOverflowLootGuid( f10_arg1, f10_local2 - 1, f10_local7 )
				end
			end
			Engine.Loot_OpenSupplyPackage( f10_arg1, f10_arg2, f10_arg3 )
			f10_arg0.list.loadingAnimation:animateToState( "default" )
			f10_arg0.list.currentOpenDelay = 0
			local self = LUI.UITimer.new( f10_arg0.list.inventoryQueryInterval, "CheckItemsInInventory" )
			self.id = "supply_drop_open_delay_timer"
			f10_arg0.list:addElement( self )
			f10_arg0.list.openDelayTimer = self
			f10_arg0.list:registerEventHandler( "CheckItemsInInventory", function ( element, event )
				LUI.MPNewItemsList.CheckItemsInInventory( f10_arg0, f10_arg1 )
			end )
		end
		
		LUI.MPNewItemsList.IsRevealingItem = function ( f12_arg0 )
			local f12_local0 = f12_arg0.RevealSequence
			if not f12_local0 then
				f12_local0 = f12_arg0.openDelayTimer
				if f12_local0 then
					f12_local0 = f12_arg0.currentOpenDelayState ~= LUI.MPNewItemsList.CardOpenDelayState.Timeout
				end
			end
			return f12_local0
		end
		
		LUI.MPNewItemsList.GamepadButton = function ( f13_arg0, f13_arg1 )
			if f13_arg0:IsRevealingItem() then
				return true
			else
				return LUI.UIElement.GamepadButton( f13_arg0, f13_arg1 )
			end
		end
		
		LUI.MPNewItemsList.FadeInOutCards = function ( f14_arg0, f14_arg1, f14_arg2 )
			local f14_local0 = LUI.MPNewItemsList.RevealAlphaDuration
			local f14_local1 = nil
			local f14_local2 = f14_arg0.cardSlider.listElems
			for f14_local3 = 1, #f14_local2, 1 do
				f14_local1 = f14_local2[f14_local3]
				f14_local1:SetDoingReveal( f14_arg2 )
				if f14_local1.listItemData ~= nil then
					f14_local1:FadeInOut( f14_arg1, true, f14_local0 )
				end
			end
			local f14_local3 = "visible"
			if not f14_arg1 then
				f14_local3 = "hidden"
			end
			f14_arg0.cardSlider.navArrows:animateToState( f14_local3, f14_local0 )
		end
		
		LUI.MPNewItemsList.AddActionHelp = function ( f15_arg0, f15_arg1 )
			f15_arg0:dispatchEventToRoot( {
				name = "add_button_helper_text",
				button_ref = "button_action",
				helper_text = Engine.Localize( f15_arg1 ),
				side = "right",
				clickable = false,
				priority = -1000,
				showMouseHelp = true
			} )
		end
		
		LUI.MPNewItemsList.AddOpenHelp = function ( f16_arg0 )
			LUI.MPNewItemsList.AddActionHelp( f16_arg0, "@LUA_MENU_OPEN_CAPS" )
		end
		
		LUI.MPNewItemsList.AddArmoryHelp = function ( f17_arg0 )
			LUI.MPNewItemsList.AddActionHelp( f17_arg0, "@LUA_MENU_MANAGE_ARMORY" )
		end
		
		LUI.MPNewItemsList.RemoveActionHelp = function ( f18_arg0 )
			f18_arg0:dispatchEventToRoot( {
				name = "add_button_helper_text",
				button_ref = "button_action",
				helper_text = ""
			} )
		end
		
		LUI.MPNewItemsList.EquipItem = function ( f19_arg0, f19_arg1, f19_arg2 )
			f19_arg2.lootData = f19_arg1.lootData
			if f19_arg2.lootData.isOverflow then
				GoToArmory( f19_arg1, f19_arg0 )
				return 
			elseif f19_arg2.lootData.lockStatus == Cac.ItemLockStatus.DlcRequired and f19_arg2.lootData.dlcRequirement and Dlc.TryOpenStore( f19_arg2.controller, f19_arg2.lootData.dlcRequirement, f19_arg2.lootData.dlcEarlyAccess ) then
				return 
			elseif f19_arg2.lootData.lockState == "Locked" then
				return 
			else
				LUI.InventoryUtils.OpenEquipMenu( f19_arg2.controller, f19_arg2.lootData )
			end
		end
		
		LUI.MPNewItemsList.AddOpenStoreHelp = function ( f20_arg0 )
			LUI.MPNewItemsList.AddActionHelp( f20_arg0, "@LUA_MENU_PURCHASE_CAPS" )
		end
		
		LUI.MPNewItemsList.AddEquipHelp = function ( f21_arg0 )
			LUI.MPNewItemsList.AddActionHelp( f21_arg0, "@LUA_MENU_EQUIP_CAPS" )
		end
		
		function IsArmoryFull( f22_arg0 )
			if LUI.InventoryUtils.GetNumArmorySlots( f22_arg0 ) <= Engine.Inventory_GetArmorySlotsUsed( f22_arg0 ) then
				return true
			else
				return false
			end
		end
		
		function CardListItemDoAction( f23_arg0, f23_arg1 )
			if not f23_arg1.mouse and f23_arg0.list.cardSlider.listData.focusedIdx ~= f23_arg0.listItemData.listDataIndex then
				DebugPrint( "CardListItemDoAction: Exit because focusedIdx ~= listDataIndex" )
				return 
			elseif f23_arg0.list:IsRevealingItem() then
				return 
			end
			local f23_local0 = f23_arg0.list.controller
			assert( f23_local0 )
			local f23_local1 = f23_arg0.lootData
			if not (f23_local1.lootType == ItemTypes.Reinforcement) and not (f23_local1.lootType == ItemTypes.Feature) then
				if f23_local0 == f23_arg1.controller then
					if f23_local1.lootType == ItemTypes.SupplyDrop then
						if f23_local1.spid and f23_local1.origin and Engine.Loot_IsSupplyPackageReadyToBeOpen( f23_local0, f23_local1.spid, f23_local1.origin ) then
							LUI.MPNewItemsList.OpenSupplyDrop( f23_arg0 )
						else
							Engine.PlaySound( CoD.SFX.DenySelect )
						end
					else
						LUI.MPNewItemsList.EquipItem( f23_local0, f23_arg0, f23_arg1 )
					end
				else
					Engine.PlaySound( CoD.SFX.DenySelect )
				end
			end
		end
		
		function CardListUnselect( f24_arg0 )
			f24_arg0.list.loadingAnimation:animateToState( "hidden" )
			f24_arg0.opening = nil
		end
		
		function CardListItemSetHelp( f25_arg0 )
			local f25_local0 = f25_arg0.lootData
			local f25_local1 = f25_local0.lootType
			local f25_local2 = f25_local0.unlockType
			local f25_local3
			if not f25_local1 or f25_local1 ~= ItemTypes.SupplyDrop and f25_local1 ~= ItemTypes.Costume and f25_local1 ~= ItemTypes.Weapon and f25_local1 ~= ItemTypes.Playercard and (f25_local1 ~= ItemTypes.Emblem or not Engine.EmblemsEnabled() or Engine.SplitscreenPlayerCount() >= 2) and f25_local1 ~= ItemTypes.Reticle and f25_local1 ~= ItemTypes.Camo and f25_local1 ~= ItemTypes.Attachment then
				local f25_local4 = f25_local2
				if f25_local2 ~= LUI.InventoryUtils.UnlockTypes.PERK and f25_local2 ~= LUI.InventoryUtils.UnlockTypes.TITLE and (f25_local2 ~= LUI.InventoryUtils.UnlockTypes.ICON or not Engine.EmblemsEnabled() or Engine.SplitscreenPlayerCount() >= 2) and f25_local2 ~= LUI.InventoryUtils.UnlockTypes.KILLSTREAK and f25_local2 ~= LUI.InventoryUtils.UnlockTypes.WEAPON and f25_local2 ~= LUI.InventoryUtils.UnlockTypes.WEAPON_ATTACHMENT and f25_local2 ~= LUI.InventoryUtils.UnlockTypes.WEAPON_CAMO and f25_local2 ~= LUI.InventoryUtils.UnlockTypes.WEAPON_RETICLE then
					f25_local3 = false
				end
			end
			f25_local3 = f25_local4 and true
		end
		
		function CardListItem( f26_arg0 )
			local f26_local0 = LUI.MPNewItemsCard.new( 0, LUI.MPNewItemsList.CardWidth, LUI.MPNewItemsList.CardHeight )
			f26_local0.id = "new_item_card_" .. f26_arg0
			f26_local0.button = f26_local0.detailsPanel
			f26_local0:registerEventHandler( "list_unselect", CardListUnselect )
			f26_local0:registerEventHandler( "list_select", CardListItemSetHelp )
			f26_local0:registerEventHandler( "inventory", LUI.MPNewItemsList.Card_ProcessInventoryEvent )
			f26_local0:registerEventHandler( "OnSupplyPackagesFetched", function ( element, event )
				local f27_local0 = element.lootData
				if f27_local0 and f27_local0.lootType == ItemTypes.SupplyDrop and f27_local0.origin == LUI.LootOrigin.MTX then
					element:Refresh( LUI.MPNewItemsList.CSD_Packages, true )
				end
			end )
			f26_local0.button:registerEventHandler( "button_action", function ( element, event )
				CardListItemDoAction( f26_local0, event )
			end )
			return f26_local0
		end
		
		function CardListItemUpdate( f29_arg0, f29_arg1 )
			f29_arg0:Refresh( f29_arg1, true )
		end
		
		LUI.MPNewItemsList.new = function ( f30_arg0 )
			local f30_local0 = LUI.MPNewItemsList.CardWidth * LUI.MPNewItemsList.NumCards
			local f30_local1 = f30_local0 / 2
			local f30_local2 = LUI.MPNewItemsList.CardHeight / 2
			local f30_local3 = 20
			local self = LUI.UIElement.new( CoD.CreateState( -f30_local1, -f30_local2 + f30_local3, f30_local1, f30_local2 + f30_local3, CoD.AnchorTypes.None ) )
			self.id = "new_items_list_id"
			self:setClass( LUI.MPNewItemsList )
			self:registerEventHandler( "gamepad_button", LUI.MPNewItemsList.GamepadButton )
			self:registerEventHandler( "inventory", LUI.MPNewItemsList.OnSupplyPackagesFetched )
			local f30_local5 = f30_arg0 or Engine.GetFirstActiveController()
			self.controller = f30_local5
			local f30_local6 = CoD.TextSettings.TitleFontSmall
			local f30_local7 = LUI.UIText.new()
			f30_local7:registerAnimationState( "default", {
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = false,
				bottom = 0,
				height = f30_local6.Height,
				alignment = LUI.HorizontalAlignment.Center,
				font = f30_local6.Font,
				color = Colors.s1.overload_red,
				alpha = 0
			} )
			f30_local7:registerAnimationState( "visible", {
				alpha = 1
			} )
			f30_local7:animateToState( "default" )
			f30_local7:setText( Engine.Localize( "@LUA_MENU_NEW_ITEMS_FULL_INFO_CAPS" ) )
			self.overflowInfoText = f30_local7
			self:addElement( f30_local7 )
			local f30_local8 = LUI.UIText.new()
			f30_local8:registerAnimationState( "default", {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = false,
				bottomAnchor = false,
				height = f30_local6.Height,
				alignment = LUI.HorizontalAlignment.Center,
				font = f30_local6.Font,
				color = Colors.white,
				alpha = 0
			} )
			f30_local8:registerAnimationState( "visible", {
				alpha = 1
			} )
			f30_local8:animateToState( "default" )
			f30_local8:setText( Engine.Localize( "@LUA_MENU_NEW_ITEMS_LIST_EMPTY", Engine.GetUsernameByController( f30_local5 ) ) )
			self.emptyListText = f30_local8
			self:addElement( f30_local8 )
			local f30_local9 = f30_local0 - LUI.MPNewItemsList.CardWidth + 2 * LUI.MPNewItemsList.CardSpacing
			local f30_local10 = LUI.UIHorizontalSlideList.new( CoD.CreateState( (f30_local0 - f30_local9) / 2, f30_local2, (f30_local0 - f30_local9) / 2 + f30_local9, f30_local2, CoD.AnchorTypes.TopLeft ), LUI.MPNewItemsList.NumCards, CardListItem )
			self.cardSlider = f30_local10
			self:addElement( f30_local10 )
			for f30_local11 = 1, #f30_local10.listElems, 1 do
				f30_local10.listElems[f30_local11].list = self
			end
			local f30_local11 = Engine.Inventory_GetNewItems( f30_local5 )
			local f30_local12 = Engine.Loot_GetUnopenedSupplyPackages( f30_local5 )
			self.NewItems = {}
			local f30_local13 = false
			LUI.MPNewItemsList.CSD_Packages = nil
			local f30_local14 = LUI.MPNewItemsList.LastCSDCount_WhenOpening[f30_local5]
			if f30_local14 then
				f30_local14 = LUI.MPNewItemsList.LastCSDCount_WhenOpening[f30_local5] > 1
			end
			if Engine.Loot_GetUnopenedMTXSupplyPackageCount( f30_local5 ) > 0 or f30_local14 then
				LUI.MPNewItemsList.CSD_Packages = {
					lootType = ItemTypes.SupplyDrop,
					origin = LUI.LootOrigin.MTX,
					spid = nil,
					additional_spids = {}
				}
				self.NewItems[#self.NewItems + 1] = LUI.MPNewItemsList.CSD_Packages
			end
			if f30_local12 ~= nil then
				local f30_local15 = IsArmoryFull( f30_local5 )
				f30_local13 = f30_local15
				for f30_local16 = 1, #f30_local12, 1 do
					if f30_local12[f30_local16].origin == LUI.LootOrigin.MTX then
						if not LUI.MPNewItemsList.CSD_Packages.spid then
							LUI.MPNewItemsList.CSD_Packages.spid = f30_local12[f30_local16].spid
						else
							LUI.MPNewItemsList.CSD_Packages.additional_spids[#LUI.MPNewItemsList.CSD_Packages.additional_spids + 1] = f30_local12[f30_local16].spid
						end
					end
					self.NewItems[#self.NewItems + 1] = {
						lootType = ItemTypes.SupplyDrop,
						spid = f30_local12[f30_local16].spid,
						origin = f30_local12[f30_local16].origin,
						isOverflow = f30_local15
					}
				end
			end
			if f30_local11 ~= nil then
				for f30_local15 = 1, #f30_local11, 1 do
					local f30_local19 = LUI.InventoryUtils.GetLootData( f30_local11[f30_local15] )
					if not f30_local13 then
						f30_local13 = f30_local19.isOverflow
					end
					if f30_local19.lockState ~= "Hidden" then
						if f30_local19.lootRarity == Cac.RarityTypes.Legendary then
							table.insert( self.NewItems, 1, {
								guid = f30_local11[f30_local15]
							} )
						else
							self.NewItems[#self.NewItems + 1] = {
								guid = f30_local11[f30_local15]
							}
						end
					end
				end
			end
			local f30_local15 = AAR.GetItemsUnlockedLastGame( f30_local5 )
			if not f30_local15 then
				f30_local15 = {}
			end
			for f30_local16 = 1, #f30_local15, 1 do
				if f30_local15[f30_local16].Type and f30_local15[f30_local16].ItemId then
					local f30_local20 = LUI.InventoryUtils.GetLootData( nil, nil, f30_local15[f30_local16] )
					if f30_local20 and f30_local20.category ~= "" and (f30_local20.image ~= nil or f30_local20.emblem ~= nil) and f30_local20.lockState ~= "Hidden" then
						self.NewItems[#self.NewItems + 1] = f30_local15[f30_local16]
					end
				end
			end
			HorizSlideListSetData( f30_local10, self.NewItems, CardListItemUpdate, true )
			f30_local10:processEvent( {
				name = "gain_focus",
				duration = 0
			} )
			local f30_local16 = LUI.UIElement.new()
			local f30_local17 = 180
			f30_local16:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = f30_local17,
				bottom = f30_local17,
				left = 0,
				right = 0
			} )
			f30_local16:animateToState( "default" )
			self:addElement( f30_local16 )
			local f30_local18 = LUI.MenuBuilder.BuildAddChild( f30_local16, {
				type = "loading_animation_widget"
			} )
			self.loadingAnimation = f30_local18
			f30_local18:registerAnimationState( "hidden", {
				alpha = 0
			} )
			f30_local18:animateToState( "hidden" )
			self.inventoryQueryInterval = 100
			self.currentOpenDelayState = LUI.MPNewItemsList.CardOpenDelayState.Default
			local f30_local19 = Engine.GetDvarInt( "lui_loot_supplydrop_wait" )
			if not f30_local19 then
				f30_local19 = 2000
			end
			self.openDelayWait = f30_local19
			f30_local19 = Engine.GetDvarInt( "lui_loot_supplydrop_timeout" )
			if not f30_local19 then
				f30_local19 = 6000
			end
			self.openDelayTimeout = f30_local19
			if f30_local13 then
				self.overflowInfoText:animateToState( "visible" )
			end
			if #self.NewItems == 0 then
				self.emptyListText:animateToState( "visible" )
			end
			return self
		end
		
		function popup_supplydrop_startopen( menu, controller )
			local self = LUI.UIElement.new()
			local f31_local1 = controller.weak_card
			LUI.MenuBuilder.BuildAddChild( self, {
				type = "live_dialog_text_box",
				id = "popup_supplydrop_startopen_id",
				properties = {
					message = Engine.Localize( "@MENU_POPUP_SUPPLYDROP_STARTPROCESSING" ),
					cancel_func = function ( f32_arg0, f32_arg1 )
						
					end
				}
			} )
			return self
		end
		
		function popup_supplydrop_timeout( menu, controller )
			local self = LUI.UIElement.new()
			local f33_local1 = controller.weak_card
			LUI.MenuBuilder.BuildAddChild( self, {
				type = "live_dialog_text_box_with_cancel",
				id = "popup_supplydrop_timeout_id",
				properties = {
					message = Engine.Localize( "@MENU_POPUP_SUPPLYDROP_TIMEOUT" ),
					cancel_func = function ( f34_arg0, f34_arg1 )
						LUI.FlowManager.RequestLeaveMenuByName( "popup_supplydrop_timeout", nil, true )
						LUI.FlowManager.RequestAddMenu( f34_arg0, "popup_supplydrop_confirmcancel", true, f34_arg1.controller, false, {
							weak_card = f33_local1
						} )
					end
				}
			} )
			return self
		end
		
		function popup_supplydrop_confirmcancel( menu, controller )
			local self = LUI.UIElement.new()
			local f35_local1 = controller.weak_card
			LUI.MenuBuilder.BuildAddChild( self, {
				type = "generic_yesno_popup",
				id = "popup_supplydrop_confirmcancel_id",
				properties = {
					popup_title = Engine.Localize( "@MENU_NOTICE" ),
					message_text = Engine.Localize( "@MENU_POPUP_CONFIRM_CANCEL" ),
					yes_action = function ( f36_arg0, f36_arg1 )
						if f35_local1.value then
							f0_local0( f35_local1.value )
							f35_local1.value.list:dispatchEventToRoot( {
								name = "supply_drop_open_canceled",
								controller = f36_arg1.controller
							} )
						end
					end,
					no_action = function ( f37_arg0, f37_arg1 )
						LUI.FlowManager.RequestLeaveMenuByName( "popup_supplydrop_confirmcancel", nil, true )
						LUI.FlowManager.RequestAddMenu( f37_arg0, "popup_supplydrop_timeout", true, f37_arg1.controller, false, {
							weak_card = f35_local1
						} )
					end
				}
			} )
			return self
		end
		
		LUI.MenuBuilder.registerType( "MPNewItemsList", LUI.MPNewItemsList.new )
		LUI.MenuBuilder.registerPopupType( "popup_supplydrop_startopen", popup_supplydrop_startopen )
		LUI.MenuBuilder.registerPopupType( "popup_supplydrop_timeout", popup_supplydrop_timeout )
		LUI.MenuBuilder.registerPopupType( "popup_supplydrop_confirmcancel", popup_supplydrop_confirmcancel )
		LockTable( _M )
	end
end
f0_local3 = nil
