local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyNewItems = InheritFrom( LUI.UIElement )
LUI.MPLobbyNewItems.Width = CoD.DesignGridHelper( 6, 1 )
LUI.MPLobbyNewItems.LootCardHeight = 3 * GenericButtonSettings.Styles.FlatButton.height
LUI.MPLobbyNewItems.Height = 4 * GenericButtonSettings.Styles.FlatButton.height
LUI.MPLobbyNewItems.SetCardData = function ( f1_arg0, f1_arg1 )
	local f1_local0 = Cac.GetSelectedControllerIndex()
	if f1_arg1.ownerController then
		Cac.SetSelectedControllerIndex( f1_arg1.ownerController )
	end
	local f1_local1 = nil
	if f1_arg1.lootType == ItemTypes.SupplyDrop then
		f1_local1 = LUI.InventoryUtils.GetLootData( nil, f1_arg1.lootType, {
			spid = f1_arg1.spid,
			quantity = f1_arg1.quantity,
			origin = f1_arg1.origin
		} )
	else
		f1_local1 = LUI.InventoryUtils.GetLootData( f1_arg1.guid, f1_arg1.lootType, {
			Type = f1_arg1.Type,
			ItemId = f1_arg1.ItemId
		} )
	end
	LUI.InventoryCard.SetData( f1_arg0, f1_local1 )
	if f1_arg1.ownerController and f1_local0 then
		Cac.SetSelectedControllerIndex( f1_local0 )
	end
end

LUI.MPLobbyNewItems.CycleLoot = function ( f2_arg0, f2_arg1 )
	local f2_local0, f2_local1 = nil
	local f2_local2 = 250
	f2_local0 = f2_arg0.lootCards[f2_arg0.currentCard]
	f2_arg0.currentCard = f2_arg0.currentCard % 2 + 1
	f2_local1 = f2_arg0.lootCards[f2_arg0.currentCard]
	f2_local0:animateToState( "left", f2_local2 )
	f2_arg0.currentLoot = f2_arg0.currentLoot % #f2_arg0.itemData + 1
	LUI.MPLobbyNewItems.SetCardData( f2_local1, f2_arg0.itemData[f2_arg0.currentLoot] )
	f2_local1:animateToState( "right" )
	f2_local1:animateToState( "center", f2_local2 )
end

LUI.MPLobbyNewItems.OnButtonAction = function ( f3_arg0, f3_arg1 )
	Cac.SetSelectedControllerIndex( f3_arg1.controller )
	LUI.FlowManager.RequestAddMenu( f3_arg0, "MPNewItemsMenu", true, f3_arg1.controller, false )
end

LUI.MPLobbyNewItems.new = function ( f4_arg0, f4_arg1 )
	local f4_local0 = {}
	if f4_arg1 ~= nil then
		for f4_local1 = 1, #f4_arg1, 1 do
			local f4_local4 = {}
			f4_local0[#f4_local0 + 1] = f4_arg1[f4_local1]
		end
	end
	if f4_arg0 ~= nil then
		for f4_local1 = 1, #f4_arg0, 1 do
			f4_local0[#f4_local0 + 1] = {
				guid = f4_arg0[f4_local1].itemGuid,
				ownerController = f4_arg0[f4_local1].ownerController
			}
		end
	end
	local f4_local1 = AAR.GetItemsUnlockedLastGame( Cac.GetSelectedControllerIndex() ) or {}
	for f4_local2 = 1, #f4_local1, 1 do
		if f4_local1[f4_local2].Type and f4_local1[f4_local2].ItemId then
			local f4_local6 = LUI.InventoryUtils.GetLootData( nil, nil, f4_local1[f4_local2] )
			if f4_local6 and f4_local6.category ~= "" and (f4_local6.image ~= nil or f4_local6.emblem ~= nil) then
				f4_local0[#f4_local0 + 1] = f4_local1[f4_local2]
			end
		end
	end
	local self = LUI.UIButton.new( CoD.CreateState( 0, 0, LUI.MPLobbyNewItems.Width, LUI.MPLobbyNewItems.Height, CoD.AnchorTypes.TopLeft ) )
	self:setClass( LUI.MPLobbyNewItems )
	self.id = "lobby_new_items_container"
	self:makeFocusable()
	self:registerEventHandler( "button_action", LUI.MPLobbyNewItems.OnButtonAction )
	self.itemData = f4_local0
	self:addElement( LUI.MenuGenericButtons.CommonButtonBackgroundFactory( {
		whiteMaterial = RegisterMaterial( "white" )
	} ) )
	self:addElement( LUI.MenuGenericButtons.FlatButtonBackgroundFactory( {} ) )
	local f4_local4 = TitleFontSmall
	local f4_local6 = CoD.CreateState( 10, -f4_local4.Height, 0, 0, CoD.AnchorTypes.BottomLeftRight )
	f4_local6.font = f4_local4.Font
	f4_local6.color = Colors.generic_button_text_focus_color
	f4_local6.alignment = LUI.HorizontalAlignment.Left
	local f4_local7 = LUI.UIText.new( f4_local6 )
	f4_local7:setText( Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_NEW_ITEMS_INVENTORY" ) ) )
	self:addElement( f4_local7 )
	local f4_local8 = CoD.CreateState( 0, -f4_local4.Height, -10, 0, CoD.AnchorTypes.BottomLeftRight )
	f4_local8.font = f4_local4.Font
	f4_local8.color = Colors.generic_button_text_focus_color
	f4_local8.alignment = LUI.HorizontalAlignment.Right
	local f4_local9 = LUI.UIText.new( f4_local8 )
	f4_local9:setText( "(" .. #f4_local0 .. ")" )
	self:addElement( f4_local9 )
	local f4_local10 = LUI.UIElement.new( CoD.CreateState( 0, 0, LUI.MPLobbyNewItems.Width, LUI.MPLobbyNewItems.LootCardHeight, CoD.AnchorTypes.TopLeft ) )
	f4_local10.id = "lobby_new_items_stencil"
	f4_local10:setUseStencil( true )
	self:addElement( f4_local10 )
	self.lootCards = {}
	for f4_local11 = 1, 2, 1 do
		local f4_local14 = LUI.InventoryCard.new( LUI.InventoryCard.Style.NewItemCard, f4_local11, LUI.MPLobbyNewItems.Width, LUI.MPLobbyNewItems.LootCardHeight )
		f4_local14:registerAnimationState( "hidden", {
			alpha = 0
		} )
		local f4_local15 = CoD.CreateState( -LUI.MPLobbyNewItems.Width, 0, 0, LUI.MPLobbyNewItems.LootCardHeight, CoD.AnchorTypes.TopLeft )
		f4_local15.alpha = 1
		f4_local14:registerAnimationState( "left", f4_local15 )
		local f4_local16 = CoD.CreateState( 0, 0, LUI.MPLobbyNewItems.Width, LUI.MPLobbyNewItems.LootCardHeight, CoD.AnchorTypes.TopLeft )
		f4_local16.alpha = 1
		f4_local14:registerAnimationState( "center", f4_local16 )
		local f4_local17 = CoD.CreateState( LUI.MPLobbyNewItems.Width, 0, LUI.MPLobbyNewItems.Width * 2, LUI.MPLobbyNewItems.LootCardHeight, CoD.AnchorTypes.TopLeft )
		f4_local17.alpha = 1
		f4_local14:registerAnimationState( "right", f4_local17 )
		f4_local14:animateToState( "hidden" )
		self.lootCards[f4_local11] = f4_local14
		f4_local10:addElement( f4_local14 )
	end
	if #f4_local0 > 1 then
		local f4_local11 = LUI.UITimer.new( 3000, "cycle_loot" )
		f4_local11.id = "MPLobbyNewItems_cycle_loot_timer"
		self:addEventHandler( "cycle_loot", LUI.MPLobbyNewItems.CycleLoot )
		self:addElement( f4_local11 )
	end
	self:addElement( LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" ) )
	self.currentLoot = 1
	self.currentCard = 1
	LUI.MPLobbyNewItems.SetCardData( self.lootCards[1], self.itemData[1] )
	self.lootCards[1]:animateToState( "center" )
	return self
end

LockTable( _M )
