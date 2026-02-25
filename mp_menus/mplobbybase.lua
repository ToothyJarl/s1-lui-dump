local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyBase = InheritFrom( LUI.MenuTemplate )
LUI.MPLobbyBase.UseReadyUp = Engine.IsZombiesMode()
LUI.MPLobbyBase.AddReadyUpButton = function ( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4 )
	local f1_local0 = Engine.GetDvarInt( f1_arg1 )
	if f1_local0 ~= nil and f1_local0 ~= 0 then
		local f1_local1 = f1_arg0:AddButton( "", f1_arg2, f1_arg3 )
		f1_local1:registerEventHandler( "ready_up_button_refresh", f1_arg4 )
		local self = LUI.UITimer.new( 100, "ready_up_button_refresh" )
		self.id = "MPLobbyBase_ready_timer"
		f1_arg0.readyTimer = self
		f1_arg0:addElement( self )
		return f1_local1
	else
		return nil
	end
end

LUI.MPLobbyBase.AddZombiesStats = function ( f2_arg0, f2_arg1 )
	f2_arg0:AddSpacing( 13 )
	local f2_local0 = 0.75
	local f2_local1 = Colors.black
	local f2_local2 = GenericMenuDims.menu_right_standard - GenericMenuDims.menu_left
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = 0,
		width = f2_local2,
		height = 34
	} )
	f2_arg0.list:addElement( self )
	self:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		color = f2_local1,
		alpha = f2_local0
	} ) )
	local f2_local4 = CoD.TextSettings.TitleFont
	local f2_local5 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 2,
		left = 10,
		height = f2_local4.Height,
		font = f2_local4.Font,
		alignment = LUI.Alignment.Left
	} )
	self:addElement( f2_local5 )
	f2_local5:setText( Engine.Localize( "MPUI_COMBATRECORD_PERSONAL_BESTS" ) )
	f2_arg0:AddSpacing( 2 )
	local f2_local6 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = 0,
		width = f2_local2,
		height = 124
	} )
	f2_arg0.list:addElement( f2_local6 )
	f2_local6:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		color = f2_local1,
		alpha = f2_local0
	} ) )
	local f2_local7 = CoD.TextSettings.TitleFontTiny
	f2_arg0.zmStatTexts = {}
	for f2_local8 = 1, #ZombiesLobbyStats.Labels, 1 do
		local f2_local11 = ZombiesLobbyStats.Labels[f2_local8]
		local f2_local12 = 11 + (f2_local8 - 1) * 27
		local f2_local13 = LUI.UIText.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = f2_local12,
			left = 10,
			height = f2_local7.Height,
			right = 0,
			font = f2_local7.Font,
			alignment = LUI.Alignment.Left
		} )
		f2_local6:addElement( f2_local13 )
		f2_local13:setText( Engine.Localize( f2_local11 ) )
		local f2_local14 = LUI.UIText.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = f2_local12,
			left = 0,
			height = f2_local7.Height,
			right = -15,
			font = f2_local7.Font,
			alignment = LUI.Alignment.Right
		} )
		f2_local6:addElement( f2_local14 )
		f2_arg0.zmStatTexts[f2_local8] = f2_local14
	end
	f2_arg0.zmStatsUseDefaultMap = f2_arg1
	f2_arg0:ZombiesRefreshStats()
end

LUI.MPLobbyBase.ZombiesRefreshStats = function ( f3_arg0 )
	local f3_local0 = Engine.GetFirstActiveController()
	local f3_local1 = Engine.GetDvarString( "ui_mapname" )
	if f3_arg0.zmStatsUseDefaultMap then
		local f3_local2 = ZombiesGetNewDefaultMap()
		if f3_local2 ~= nil then
			f3_local1 = f3_local2
		end
	end
	local f3_local2 = ZombiesLobbyStats.Maps[f3_local1]
	if f3_local2 == nil then
		return 
	end
	local f3_local3 = f3_local2.Keys
	for f3_local4 = 1, #f3_local3, 1 do
		local f3_local7 = f3_arg0.zmStatTexts[f3_local4]
		local f3_local8 = f3_local3[f3_local4]
		local f3_local9 = nil
		if f3_local2.coopData then
			f3_local9 = AAR.GetZombiesStat( f3_local0, f3_local8 )
		else
			f3_local9 = Engine.GetPlayerDataReservedInt( f3_local0, CoD.StatsGroup.Coop, f3_local8 )
		end
		f3_local7:setText( f3_local9 or 0 )
	end
end

LUI.MPLobbyBase.AddZombiesMapTimer = function ( f4_arg0 )
	local self = LUI.UITimer.new( 200, "zm_bkg_refresh" )
	self.id = "zm_bkg_refresh_timer"
	f4_arg0:registerEventHandler( "zm_bkg_refresh", function ( element, event )
		if ZombiesApplyNewMapBkg() and f4_arg0.zmStatTexts ~= nil then
			f4_arg0:ZombiesRefreshStats()
		end
	end )
	f4_arg0:addElement( self )
end

LUI.MPLobbyBase.IsCacLocked = function ( f6_arg0, f6_arg1 )
	local f6_local0 = Engine.GetMaxControllerCount()
	for f6_local1 = 0, f6_local0 - 1, 1 do
		if Engine.HasActiveLocalClient( f6_local1 ) and Cac.IsItemUnlocked( f6_local1, "cac" ) then
			return false
		end
	end
	return true
end

LUI.MPLobbyBase.OnCAC = function ( f7_arg0, f7_arg1 )
	if Cac.IsItemUnlocked( f7_arg1.controller, "cac" ) then
		Cac.SetSelectedControllerIndex( f7_arg1.controller )
		LUI.FlowManager.RequestAddMenu( f7_arg0, "CacMenu", true, f7_arg1.controller )
	end
end

LUI.MPLobbyBase.AddItemUsageWidget = function ( f8_arg0 )
	LUI.MenuBuilder.BuildAddChild( f8_arg0, {
		type = "item_usage_widget",
		id = "item_usage_widget_id"
	} )
end

LUI.MPLobbyBase.AddNewItemsWidget = function ( f9_arg0 )
	f9_arg0.list:registerEventHandler( "inventory", LUI.MPLobbyBase.RepopulateNewItemsWidget )
	LUI.MPLobbyBase.RepopulateNewItemsWidget( f9_arg0.list )
	local self = LUI.UITimer.new( 200, "new_items_widget_update" )
	self.id = "new_items_widget_update_timer"
	f9_arg0.list:addElement( self )
	f9_arg0.list:registerEventHandler( "new_items_widget_update", LUI.MPLobbyBase.NewItemsWidgetUpdate )
end

LUI.MPLobbyBase.NewItemsWidgetUpdate = function ( f10_arg0, f10_arg1 )
	local f10_local0 = false
	if f10_arg0.cachedActiveControllers == nil then
		f10_local0 = true
	else
		local f10_local1 = Engine.GetMaxControllerCount()
		for f10_local2 = 0, f10_local1 - 1, 1 do
			if f10_arg0.cachedActiveControllers[f10_local2 + 1] == nil or Engine.HasActiveLocalClient( f10_local2 ) ~= f10_arg0.cachedActiveControllers[f10_local2 + 1] then
				f10_local0 = true
				break
			end
		end
	end
	local f10_local1 = false
	if not f10_local0 and f10_arg0.cachedPendingItemList then
		for f10_local2 = 1, #f10_arg0.cachedPendingItemList, 1 do
			local f10_local5 = f10_arg0.cachedPendingItemList[f10_local2]
			local f10_local6, f10_local7, f10_local8 = Engine.GetItemLockState( f10_local5.ownerController, f10_local5.itemGuid )
			if f10_local6 ~= "Hidden" then
				f10_local1 = true
				break
			end
		end
	end
	if f10_local0 or f10_local1 then
		LUI.MPLobbyBase.RepopulateNewItemsWidget( f10_arg0 )
	end
end

LUI.MPLobbyBase.RepopulateNewItemsWidget = function ( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg0:getChildById( "lobby_new_items_container" )
	local f11_local1 = false
	if f11_local0 then
		f11_local1 = f11_local0:isInFocus()
		f11_local0:close()
	end
	local f11_local2 = false
	local f11_local3 = {}
	local f11_local4 = {}
	local f11_local5 = Engine.GetMaxControllerCount()
	f11_arg0.cachedActiveControllers = {}
	f11_arg0.cachedPendingItemList = {}
	for f11_local6 = 0, f11_local5 - 1, 1 do
		f11_arg0.cachedActiveControllers[f11_local6 + 1] = Engine.HasActiveLocalClient( f11_local6 )
		if f11_arg0.cachedActiveControllers[f11_local6 + 1] then
			local f11_local9 = Engine.Inventory_GetNewItems( f11_local6 )
			if f11_local9 then
				for f11_local10 = 1, #f11_local9, 1 do
					local f11_local13, f11_local14, f11_local15 = Engine.GetItemLockState( f11_local6, f11_local9[f11_local10] )
					if f11_local13 == "Hidden" then
						f11_arg0.cachedPendingItemList[#f11_arg0.cachedPendingItemList + 1] = {
							itemGuid = f11_local9[f11_local10],
							ownerController = f11_local6
						}
					else
						f11_local3[#f11_local3 + 1] = {
							itemGuid = f11_local9[f11_local10],
							ownerController = f11_local6
						}
					end
				end
			end
			local f11_local10 = Engine.Loot_GetUnopenedSupplyPackages( f11_local6 )
			if f11_local10 then
				for f11_local11 = 1, #f11_local10, 1 do
					local f11_local14 = false
					if f11_local10[f11_local11].origin == LUI.LootOrigin.MTX then
						if f11_local2 then
							f11_local14 = true
						else
							f11_local2 = true
						end
					end
					if not f11_local14 then
						f11_local4[#f11_local4 + 1] = {
							lootType = ItemTypes.SupplyDrop,
							spid = f11_local10[f11_local11].spid,
							origin = f11_local10[f11_local11].origin
						}
					end
				end
			end
		end
	end
	local f11_local6 = f11_arg0:getChildById( "item_usage_widget_id" )
	if #f11_local3 > 0 or #f11_local4 > 0 then
		local f11_local7 = LUI.MPLobbyNewItems.new( f11_local3, f11_local4 )
		if f11_arg0:getNumChildren() > 0 then
			f11_arg0:insertElement( f11_local7, 1 )
		else
			f11_arg0:addElement( f11_local7 )
		end
		if f11_local6 then
			f11_local6:animateToState( "offset", 0 )
		end
	elseif f11_local6 then
		f11_local6:animateToState( "default", 0 )
	end
	if f11_local1 then
		f11_arg0:processEvent( {
			name = "gain_focus"
		} )
	end
end

function OnInventoryEvent( f12_arg0, f12_arg1 )
	if f12_arg1.inventoryEventType == LUI.InventoryEventType.ReinforcementReceived then
		f12_arg0:animateToState( "rarity" .. Engine.GetPlayerData( CoD.StatsGroup.Common, "reinforcement" ) )
	end
end

LUI.MPLobbyBase.AddCACButton = function ( f13_arg0, f13_arg1 )
	local f13_local0 = nil
	if f13_arg1 then
		f13_local0 = {
			canShowRestricted = true
		}
	end
	if IsPublicMatch() then
		if not f13_local0 then
			f13_local0 = {}
		end
		f13_local0.canShowNewSticker = true
	end
	local f13_local1 = f13_arg0:AddButton( "@LUA_MENU_CREATE_A_CLASS", LUI.MPLobbyBase.OnCAC, LUI.MPLobbyBase.IsCacLocked, nil, nil, f13_local0 )
	f13_local1:rename( f13_arg0.type .. "_cac" )
	if f13_arg1 then
		local f13_local2 = 16
		if Engine.IsCurrentGen() then
			f13_local2 = 16
		end
		local self = LUI.UITimer.new( f13_local2, "check_restricted", nil, false )
		self.id = "check_restricted_timer"
		f13_arg0:addElement( self )
		f13_arg0:registerEventHandler( "check_restricted", function ( element, event )
			local f14_local0 = Cac.IsAnyCustomClassRestricted( true )
			if f13_local1.restricted ~= f14_local0 then
				f13_local1.restricted = f14_local0
				f13_local1:processEvent( {
					name = "update_restricted",
					isRestricted = f14_local0
				} )
			end
		end )
		f13_arg0:processEvent( {
			name = "check_restricted"
		} )
	end
end

LUI.MPLobbyBase.AddReinforcementIcon = function ( f15_arg0, f15_arg1, f15_arg2, f15_arg3, f15_arg4, f15_arg5 )
	local f15_local0 = f15_arg5 or f15_arg4
	local f15_local1 = GenericButtonSettings.Styles.FlatButton.height
	local f15_local2 = CoD.CreateState( f15_arg1, f15_arg2, f15_local1, f15_local1, f15_arg3 )
	f15_local2.material = RegisterMaterial( "s1_icon_reinforcement" )
	f15_local2.alpha = 0
	local self = LUI.UIImage.new( f15_local2 )
	self:registerAnimationState( "rarity0", f15_local2 )
	self.id = "reinforcementImage"
	f15_local2.alpha = 1
	f15_local2.color = Colors.s1.text_rarity1
	self:registerAnimationState( "rarity1", f15_local2 )
	f15_local2.color = Colors.s1.text_rarity2
	self:registerAnimationState( "rarity2", f15_local2 )
	f15_local2.color = Colors.s1.text_rarity3
	self:registerAnimationState( "rarity3", f15_local2 )
	self:registerEventHandler( "inventory", OnInventoryEvent )
	OnInventoryEvent( self, {
		inventoryEventType = LUI.InventoryEventType.ReinforcementReceived
	} )
	f15_local0.reinforcementImage = self
	f15_arg4:addElement( self )
end

LUI.MPLobbyBase.OnCAO = function ( f16_arg0, f16_arg1 )
	Cac.SetSelectedControllerIndex( f16_arg1.controller )
	LUI.FlowManager.RequestAddMenu( f16_arg0, "OperatorMenu", true, f16_arg1.controller )
end

LUI.MPLobbyBase.OnArmory = function ( f17_arg0, f17_arg1 )
	Cac.SetSelectedControllerIndex( f17_arg1.controller )
	LUI.FlowManager.RequestAddMenu( f17_arg0, "ArmoryCategoryMenu", true, f17_arg1.controller )
end

LUI.MPLobbyBase.AddCAOButton = function ( f18_arg0 )
	local f18_local0 = f18_arg0:AddButton( "@LUA_MENU_CREATE_AN_OPERATOR", LUI.MPLobbyBase.OnCAO )
	f18_local0:rename( f18_arg0.type .. "_operator" )
end

LUI.MPLobbyBase.AddArmoryButton = function ( f19_arg0 )
	local f19_local0 = f19_arg0:AddButton( "@LUA_MENU_ARMORY", LUI.MPLobbyBase.OnArmory, nil, nil, nil, {
		canShowCODPoints = true
	} )
	f19_local0:rename( f19_arg0.type .. "_armory" )
	local f19_local1 = Engine.GetFirstActiveController()
	if CoDPoints.Enabled( f19_local1 ) then
		f19_local0:processEvent( {
			name = "update_cod_points",
			codPoints = CoDPoints.GetCoDPoints( f19_local1 )
		} )
	end
end

LUI.MPLobbyBase.AddCODAnywhereButton = function ( f20_arg0 )
	f20_arg0:AddButton( "@LUA_MENU_COD_ANYWHERE", OpenCoDAnywhere )
end

LUI.MPLobbyBase.UpdateNavArrowVis = function ( f21_arg0, f21_arg1 )
	local f21_local0 = f21_arg0.navArrowIndex
	if f21_local0 then
		f21_local0 = f21_arg0.focusList[f21_arg0.navArrowIndex]
	end
	if f21_local0 then
		local f21_local1 = f21_local0.navigation
		if f21_local1 then
			f21_local1 = f21_local0.navigation.left
			if f21_local1 then
				f21_local1 = f21_local0.navigation.left:canFocus()
			end
		end
		local f21_local2 = f21_local0.navigation
		if f21_local2 then
			f21_local2 = f21_local0.navigation.right
			if f21_local2 then
				f21_local2 = f21_local0.navigation.right:canFocus()
			end
		end
		local f21_local3 = LUI.NavArrows.SetVisibility
		local f21_local4 = f21_arg0.navArrows
		local f21_local5 = LUI.NavArrows.Left
		local f21_local6
		if f21_local1 then
			f21_local6 = 1
			if not f21_local6 then
			
			else
				f21_local3( f21_local4, f21_local5, f21_local6 )
				f21_local3 = LUI.NavArrows.SetVisibility
				f21_local4 = f21_arg0.navArrows
				f21_local5 = LUI.NavArrows.Right
				if f21_local2 then
					f21_local6 = 1
					if not f21_local6 then
					
					else
						f21_local3( f21_local4, f21_local5, f21_local6 )
					end
				end
				f21_local6 = 0
			end
		end
		f21_local6 = 0
	end
end

LUI.MPLobbyBase.AddNavArrows = function ( f22_arg0, f22_arg1 )
	f22_arg0.navArrowIndex = 1
	local f22_local0 = function ( f23_arg0 )
		local f23_local0 = f22_arg0.navArrowIndex + f23_arg0
		if f23_local0 < 1 or #f22_arg1 < f23_local0 then
			return 
		end
		local f23_local1 = f22_arg0:getFirstInFocus()
		if f23_local1 ~= nil then
			f23_local1:processEvent( {
				name = "lose_focus"
			} )
		end
		f22_arg1[f23_local0]:processEvent( {
			name = "gain_focus"
		} )
	end
	
	
	local navArrows = LUI.NavArrows.new( function ()
		if f22_arg0.navArrowIndex > 1 then
			f22_local0( -1 )
		end
	end, function ()
		if f22_arg0.navArrowIndex < #f22_arg1 then
			f22_local0( 1 )
		end
	end )
	f22_arg0:addElement( navArrows )
	f22_arg0.navArrows = navArrows
	
	f22_arg0:registerEventHandler( "lobby_detail_update", LUI.MPLobbyBase.UpdateNavArrowVis )
	f22_arg0:UpdateNavArrowVis()
end

LUI.MPLobbyBase.SlideTo = function ( f26_arg0, f26_arg1, f26_arg2 )
	local f26_local0 = f26_arg2.navArrowIndex
	local f26_local1 = f26_local0
	if f26_arg2.focusList then
		for f26_local2 = 1, #f26_arg2.focusList, 1 do
			if f26_arg0 == f26_arg2.focusList[f26_local2] then
				f26_local1 = f26_local2
				break
			end
		end
	end
	if f26_local0 ~= f26_local1 then
		f26_arg2.navArrowIndex = f26_local1
		local f26_local2, f26_local3, f26_local4, f26_local5 = f26_arg0:getLocalRect()
		local f26_local6 = CoD.CreateState( -f26_local2, 0, -f26_local2, 0, CoD.AnchorTypes.All )
		local f26_local7 = f26_arg2.subContainer
		f26_local7:registerAnimationState( "slide", f26_local6 )
		f26_local7:animateToState( "slide", 150 )
	end
	f26_arg2:UpdateNavArrowVis()
end

LUI.MPLobbyBase.OnBack = function ( f27_arg0, f27_arg1, f27_arg2 )
	local f27_local0, f27_local1, f27_local2, f27_local3 = f27_arg2.subContainer:getLocalRect()
	if f27_local0 ~= 0 then
		local f27_local4 = f27_arg2:getFirstInFocus()
		if f27_local4 ~= nil then
			f27_local4:processEvent( {
				name = "lose_focus"
			} )
		end
		f27_arg2.list:processEvent( {
			name = "gain_focus"
		} )
	else
		f27_arg2:HandleBack( f27_arg0, f27_arg1 )
	end
end

LUI.MPLobbyBase.HandleBack = function ( f28_arg0, f28_arg1 )
	PromptToLeaveLobby( f28_arg0, f28_arg1 )
end

LUI.MPLobbyBase.AddLoadoutList = function ( f29_arg0 )
	if Engine.IsCoreMode() then
		local f29_local0 = f29_arg0
		f29_local0.memberList:addEventHandler( "visual_focused", function ( f30_arg0, f30_arg1 )
			LUI.MPLobbyBase.SlideTo( f30_arg0, f30_arg1, f29_local0 )
		end )
		f29_local0.list:addEventHandler( "gain_focus", function ( f31_arg0, f31_arg1 )
			LUI.MPLobbyBase.SlideTo( f31_arg0, f31_arg1, f29_local0 )
		end )
		f29_local0.list:addEventHandler( "restore_focus", function ( f32_arg0, f32_arg1 )
			f29_local0:UpdateNavArrowVis()
		end )
		local f29_local1 = LUI.MenuBuilder.BuildAddChild( f29_local0.subContainer, {
			type = "MpLobbyLoadoutScreen",
			id = "mp_lobby_loadout_screen_id"
		}, true )
		f29_local1:addEventHandler( "visual_focused", function ( f33_arg0, f33_arg1 )
			LUI.MPLobbyBase.SlideTo( f33_arg0, f33_arg1, f29_local0 )
		end )
		f29_local0.memberList.navigation.right = f29_local1
		f29_local1.navigation.left = f29_local0.memberList
		f29_local0.focusList[#f29_local0.focusList + 1] = f29_local1
		f29_local0:AddNavArrows( f29_local0.focusList )
		local f29_local2 = f29_local0.memberList:getFirstInFocus()
		if f29_local2 ~= nil then
			f29_local2:processEvent( {
				name = "visual_focused"
			} )
			LUI.MPLobbyBase.SlideTo( f29_local0.memberList, event, f29_local0 )
		end
	end
end

LUI.MPLobbyBase.OnVirtualLobbyReady = function ( f34_arg0, f34_arg1 )
	f34_arg0:dispatchEventToRoot( {
		name = "show_back_button",
		immediate = false,
		dispatchChildren = true,
		hide = false
	} )
	if f34_arg0.AddLoadoutList ~= nil then
		f34_arg0:AddLoadoutList()
	end
end

LUI.MPLobbyBase.CollectGarbage = function ()
	collectgarbage( "collect" )
end

LUI.MPLobbyBase.OnClose = function ( f36_arg0, f36_arg1 )
	LUI.MPLobbyBase.CollectGarbage()
	local f36_local0, f36_local1, f36_local2, f36_local3 = f36_arg0.subContainer:getLocalRect()
	if f36_local0 ~= 0 then
		f36_arg0:clearSavedState()
	end
end

LUI.MPLobbyBase.OnGainFocus = function ( f37_arg0, f37_arg1 )
	if f37_arg0.navArrowIndex == nil then
		LUI.MenuTemplate.OnGainFocus( f37_arg0, f37_arg1 )
		return 
	else
		f37_arg0.focusList[f37_arg0.navArrowIndex]:processEvent( {
			name = "gain_focus"
		} )
	end
end

LUI.MPLobbyBase.new = function ( f38_arg0, f38_arg1, f38_arg2 )
	LUI.MPLobbyBase.CollectGarbage()
	local f38_local0 = f38_arg1 or {}
	f38_local0.subContainer = true
	f38_local0.menu_width = CoD.DesignGridHelper( 6, 1 )
	local f38_local1 = LUI.MenuTemplate.new( f38_arg0, f38_local0 )
	f38_local1:setClass( LUI.MPLobbyBase )
	f38_local1:registerEventHandler( "menu_close", LUI.MPLobbyBase.OnClose )
	f38_local1.list:makeFocusable()
	local f38_local2 = f38_local0.memberListState
	if not f38_local2 then
		f38_local2 = Lobby.MemberListStates.Lobby
	end
	local f38_local3 = LUI.MenuBuilder.BuildAddChild
	local f38_local4 = f38_local1.subContainer
	local f38_local5 = {
		type = "MpLobbyMemberScreen",
		id = "mp_lobby_member_screen_id"
	}
	local f38_local6 = {
		memberListState = f38_local2,
		isPublicLobby = IsPublicMatch()
	}
	local f38_local7 = IsPrivateMatch()
	if not f38_local7 then
		f38_local7 = Engine.GetSystemLink()
	end
	f38_local6.isPrivateLobby = f38_local7
	f38_local5.properties = f38_local6
	f38_local3 = f38_local3( f38_local4, f38_local5, true )
	f38_local3.parentMenu = f38_local1
	f38_local1.memberList = f38_local3
	f38_local1.focusList = {
		f38_local1.list,
		f38_local3
	}
	f38_local1.list.navigation.right = f38_local3
	f38_local3.navigation.left = f38_local1.list
	if Engine.IsXB3() then
		f38_local1:AddHelpButton()
	end
	f38_local1:AddBackButton( function ( f39_arg0, f39_arg1 )
		if Engine.IsCoreMode() and Engine.GetDvarBool( "virtualLobbyEnabled" ) and not Engine.GetDvarBool( "virtualLobbyReady" ) then
			return 
		else
			LUI.MPLobbyBase.OnBack( f39_arg0, f39_arg1, f38_local1 )
		end
	end, "show_back_button" )
	if Engine.IsCoreMode() then
		LUI.InventoryUtils.ValidateEquippedLootItemsForAll()
		if Engine.GetDvarBool( "virtualLobbyReady" ) then
			f38_local1:AddLoadoutList()
		else
			f38_local1:registerDvarHandler( "virtualLobbyReady", LUI.MPLobbyBase.OnVirtualLobbyReady )
			f38_local1:dispatchEventToRoot( {
				name = "show_back_button",
				immediate = false,
				dispatchChildren = true,
				hide = true
			} )
		end
		if f38_local0.has_new_item_usage_widget == true then
			LUI.MPLobbyBase.AddItemUsageWidget( f38_local1.list )
		end
	end
	Cac.IsAnyCustomClassRestrictedCache = false
	Cac.CustomClassIndexForRestrictCheck = 0
	SetupTheLobby( f38_local1, f38_arg2 )
	if f38_local0.has_match_summary then
		LobbyInitAAR( f38_local1, Lobby.AARTypes.Normal )
	end
	return f38_local1
end

LockTable( _M )
