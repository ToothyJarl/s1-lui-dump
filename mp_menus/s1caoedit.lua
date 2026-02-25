local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
GridTop = 70
GridRows = 3
GridCols = 3
GridLeft = 0
GridWidth = 600
GridItems = GridRows * GridCols
CardWidth = 200
CardHeight = 173
PersistentData = {
	Page = 1
}
function SetCostume( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = Cao.GetCostumeByIndex( f1_arg2 )
	local f1_local1 = Cac.GetSelectedControllerIndex()
	if Cao.CostumeFieldIsGlobal( f1_arg0 ) then
		Cao.SetGlobalCostumeField( f1_arg0, f1_arg1 )
	else
		Cao.SetPerCostumeField( f1_arg0, f1_arg1, f1_arg2 )
	end
	Cao.VLobbySaveCostume( f1_local1, f1_arg2, f1_arg0, f1_arg1 )
	Cac.SetVirtualLobbyLoadout( f1_local1 )
end

function GetEquippedGearIndex( f2_arg0, f2_arg1 )
	local f2_local0 = nil
	if Cao.CostumeFieldIsGlobal( f2_arg0 ) then
		f2_local0 = Cao.GetGlobalCostumeField( f2_arg0 )
	else
		f2_local0 = Cao.GetPerCostumeField( f2_arg0, f2_arg1 )
	end
	return f2_local0
end

function GetMenuIndexForGuid( f3_arg0 )
	local f3_local0 = string.sub( Engine.GetRawItemGUID( f3_arg0 ), 1, 4 )
	for f3_local7, f3_local8 in pairs( Cao.TypeHexIDs ) do
		if f3_local8 == f3_local0 then
			for f3_local4 = 1, #CaoMenu.Data, 1 do
				if CaoMenu.Data[f3_local4].GearType == f3_local7 then
					return f3_local4
				end
			end
		end
	end
	assert( nil, "No menu index for item guid." )
end

function PageTextUpdate( f4_arg0, f4_arg1 )
	f4_arg1:setText( PersistentData.Page .. "/" .. f4_arg0.numPages )
end

function OperatorCardOnFocus( f5_arg0 )
	f5_arg0:dispatchEventToRoot( {
		name = "focus_changed",
		lootData = f5_arg0.lootData
	} )
end

function OperatorCardOnSelect( f6_arg0 )
	local f6_local0 = Cac.GetSelectedControllerIndex()
	if not f6_arg0.lootData or f6_arg0.lootData.lockState == "Locked" then
		if f6_arg0.lootData and f6_arg0.lootData.lockStatus == Cac.ItemLockStatus.DlcRequired and f6_arg0.lootData.dlcRequirement and Dlc.TryOpenStore( f6_local0, f6_arg0.lootData.dlcRequirement, f6_arg0.lootData.dlcEarlyAccess ) then
			return 
		else
			CoD.PlayEventSound( CoD.SFX.Error, 11 )
			return 
		end
	else
		f6_arg0:dispatchEventToRoot( {
			name = "equip_changed",
			id = f6_arg0.lootData.id
		} )
	end
end

function OperatorCardOnData( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg1.pageItems
	local f7_local1 = f7_arg0.gridIdx
	local f7_local2 = nil
	if f7_local1 <= #f7_local0 then
		f7_local2 = LUI.InventoryUtils.GetLootData( f7_local0[f7_local1].guid )
		if f7_local2.lockState == "Hidden" then
			f7_local2 = nil
		end
	end
	f7_arg0.lootData = f7_local2
	LUI.InventoryCard.SetData( f7_arg0.lootCard, f7_local2 )
	OperatorCardUpdateHighlight( f7_arg0, f7_arg1.curEquipped )
end

function CaoEditOnGainFocus( f8_arg0, f8_arg1 )
	f8_arg0.itemGrid:processEvent( f8_arg1 )
end

function OperatorCardUpdateHighlight( f9_arg0, f9_arg1 )
	local f9_local0 = "default"
	if f9_arg0.lootData and f9_arg1 == f9_arg0.lootData.id then
		f9_local0 = "visible"
	end
	f9_arg0.highlight:animateToState( f9_local0 )
end

function CaoEditOnGainFocus( f10_arg0, f10_arg1 )
	f10_arg0.itemGrid:processEvent( f10_arg1 )
end

function CaoEditUpdateHighlight( f11_arg0 )
	f11_arg0.itemGrid:dispatchEventToChildren( {
		name = "card_update_highlight",
		equipIdx = GetEquippedGearIndex( f11_arg0.gearType, f11_arg0.slot ),
		dispatchChildren = true,
		immediate = true
	} )
end

function CaoEditOnEquip( f12_arg0, f12_arg1 )
	SetCostume( f12_arg0.gearType, f12_arg1, f12_arg0.slot )
	LUI.FlowManager.RequestLeaveMenu( f12_arg0 )
end

function AddHelpButtonActionText( f13_arg0, f13_arg1 )
	f13_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( f13_arg1 ),
		side = "right",
		clickable = false,
		showMouseHelp = true,
		immediate = true
	} )
end

function RemoveHelpButtonAction( f14_arg0 )
	f14_arg0:AddHelp( LUI.ButtonHelperText.CommonEvents.removeSelectButton )
end

function AddToggleGearSetDetailsButton( f15_arg0, f15_arg1 )
	local f15_local0 = 0
	f15_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = Engine.Localize( f15_arg1 ),
		side = "right",
		clickable = false,
		showMouseHelp = true,
		immediate = true
	}, function ()
		f15_local0 = (f15_local0 + 1) % 2
		if f15_local0 == 0 then
			f15_arg0.characterGearSetWidget:show()
		else
			f15_arg0.characterGearSetWidget:hide()
		end
	end )
end

function RemoveToggleGearSetDetailsButton( f17_arg0 )
	f17_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = ""
	} )
end

function CaoEditOnFocusChange( f18_arg0, f18_arg1 )
	if f18_arg1 then
		Cao.VLobbyPreviewCostume( Cac.GetSelectedControllerIndex(), f18_arg0.slot, f18_arg0.gearType, f18_arg1.id )
		if f18_arg1.lockState == "Locked" and f18_arg1.lockStatus == Cac.ItemLockStatus.DlcRequired and f18_arg1.dlcRequirement then
			AddHelpButtonActionText( f18_arg0, "@LUA_MENU_PURCHASE" )
		else
			AddHelpButtonActionText( f18_arg0, "@MENU_SELECT_CAPS" )
		end
	else
		RemoveHelpButtonAction( f18_arg0 )
	end
	if f18_arg0.characterGearSetWidget then
		LUI.CharacterGearSetWidget.UpdateGearSet( f18_arg0.characterGearSetWidget, f18_arg1 )
		if f18_arg1 and f18_arg1.gearSet ~= nil and f18_arg1.gearSet ~= "" and LUI.CharacterGearSetWidget.GearSetEnabled( f18_arg1.gearSet ) then
			AddToggleGearSetDetailsButton( f18_arg0, "@LUA_MENU_TOGGLE_SET_DETAILS" )
		else
			RemoveToggleGearSetDetailsButton( f18_arg0 )
		end
	end
end

function CaoEditOnBack( f19_arg0 )
	local f19_local0 = Cac.GetSelectedControllerIndex()
	if f19_arg0.equipGuid ~= nil then
		Cac.NotifyVirtualLobby( "cao", -1 )
	else
		Cao.VLobbyPreviewCostume( f19_local0, f19_arg0.slot, nil, nil )
	end
	LUI.FlowManager.RequestLeaveMenu( f19_arg0 )
end

function OperatorCard( f20_arg0, f20_arg1, f20_arg2 )
	local self = LUI.UIButton.new()
	self.id = "operator_card_" .. f20_arg0
	self:makeFocusable()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		height = f20_arg2,
		left = 0,
		width = f20_arg1
	} )
	self:animateToState( "default" )
	local f20_local1 = LUI.InventoryCard.new( LUI.InventoryCard.Style.CaoSelectGearCard, f20_arg0, f20_arg1, f20_arg2 )
	self.lootCard = f20_local1
	self:addElement( f20_local1 )
	local f20_local2 = LUI.UIImage.new()
	f20_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		material = RegisterMaterial( "s1_cao_selection_box_equipped" ),
		alpha = 0
	} )
	f20_local2:registerAnimationState( "visible", {
		alpha = 0.75
	} )
	f20_local2:animateToState( "default" )
	self.highlight = f20_local2
	self:addElement( f20_local2 )
	self:registerEventHandler( "card_update_highlight", function ( element, event )
		OperatorCardUpdateHighlight( element, event.equipIdx )
	end )
	self.gridIdx = f20_arg0
	self:registerEventHandler( "button_over", OperatorCardOnFocus )
	self:registerEventHandler( "button_action", OperatorCardOnSelect )
	self:registerEventHandler( "page_refresh", OperatorCardOnData )
	return self
end

function CaoEditChangePage( f22_arg0, f22_arg1 )
	local f22_local0 = PersistentData.Page + f22_arg1
	if f22_local0 < 1 then
		f22_local0 = f22_arg0.numPages
	elseif f22_arg0.numPages < f22_local0 then
		f22_local0 = 1
	end
	Engine.PlaySound( CoD.SFX.MouseOver )
	PersistentData.Page = f22_local0
	CaoEditRefreshPageItems( f22_arg0 )
end

function CaoEditRefreshPageItems( f23_arg0 )
	if f23_arg0.numPages < PersistentData.Page then
		PersistentData.Page = 1
	end
	local f23_local0 = (PersistentData.Page - 1) * GridItems
	local f23_local1 = {}
	for f23_local2 = 1, GridItems, 1 do
		f23_local1[f23_local2] = f23_arg0.caoItems[f23_local2 + f23_local0]
	end
	f23_arg0:processEvent( {
		name = "page_refresh",
		pageItems = f23_local1,
		curEquipped = GetEquippedGearIndex( f23_arg0.gearType, f23_arg0.slot )
	} )
	local f23_local3 = f23_arg0.itemGrid:getAllFocusedChildren()
	if f23_local3[1] then
		local f23_local4 = f23_local3[1].gridIdx
		local f23_local5 = nil
		if f23_local4 <= #f23_local1 then
			f23_local5 = LUI.InventoryUtils.GetLootData( f23_local1[f23_local4].guid )
		end
		CaoEditOnFocusChange( f23_arg0, f23_local5 )
	end
end

function CaoLockStateSort( f24_arg0, f24_arg1 )
	if f24_arg0.lockState ~= f24_arg1.lockState then
		local f24_local0
		if f24_arg0.lockState ~= "Unlocked" or f24_arg1.lockState ~= "Locked" then
			f24_local0 = false
		else
			f24_local0 = true
		end
		return f24_local0
	else
		return f24_arg0.caoListItem.displayOrder < f24_arg1.caoListItem.displayOrder
	end
end

function EquipGearSet( f25_arg0, f25_arg1 )
	local f25_local0 = Cac.GetSelectedControllerIndex()
	local f25_local1 = f25_arg0.menu
	local f25_local2 = f25_local1.slot
	local f25_local3, f25_local4, f25_local5 = nil
	local f25_local6 = {}
	if f25_arg0.gearItemsGearData then
		for f25_local7 = 1, #f25_arg0.gearItemsGearData, 1 do
			f25_local5 = f25_arg0.gearItemsGearData[f25_local7]
			f25_local4 = f25_local5.id
			f25_local3 = f25_local5.category
			Cao.SetPerCostumeField( f25_local3, f25_local4, f25_local2 )
			f25_local6[#f25_local6 + 1] = {
				gearType = f25_local3,
				gearID = f25_local4
			}
		end
		if #f25_local6 > 0 then
			Engine.PlaySound( CoD.SFX.MouseClick )
			Cao.VLobbySaveCostumeSet( f25_local0, f25_local2, f25_local6 )
			LUI.FlowManager.RequestLeaveMenu( f25_local1 )
		end
		Engine.PlaySound( CoD.SFX.Error )
	end
end

function CaoEdit( f26_arg0, f26_arg1 )
	local f26_local0, f26_local1, f26_local2 = nil
	local f26_local3 = f26_arg1.isMale
	if f26_arg1.equipGuid then
		f26_local0 = string.lower( f26_arg1.equipGuid )
		f26_local1 = GetMenuIndexForGuid( f26_local0 )
		if f26_local1 == CaoMenu.MenuIndex.Head then
			f26_local3 = Cao.GetHeadGender( f26_local0 ) == Cao.Gender.Male
		end
	else
		f26_local1 = f26_arg1.menuIndex
		f26_local2 = f26_arg1.slot
	end
	if f26_local2 == nil then
		f26_local2 = Cao.GetActiveOutfitIndex()
	end
	local f26_local4, f26_local5 = nil
	if f26_local1 == CaoMenu.MenuIndex.Head then
		f26_local5 = "@LUA_MENU_CHARACTERS_CAPS"
		if f26_local3 then
			local f26_local6 = Cao.Gender.Male
		end
		f26_local4 = f26_local6 or Cao.Gender.Female
	else
		f26_local5 = Engine.ToUpperCase( Engine.Localize( Cao.GetCollectionName( f26_local2 ) ) ) .. " " .. Engine.ToUpperCase( Engine.Localize( CaoMenu.Data[f26_local1].Label ) )
	end
	local f26_local7 = LUI.MenuTemplate.new( f26_arg0, {
		menu_title = f26_local5
	} )
	f26_local7:registerEventHandler( "gain_focus", CaoEditOnGainFocus )
	f26_local7:registerEventHandler( "equip_changed", function ( element, event )
		CaoEditOnEquip( element, event.id )
	end )
	f26_local7:registerEventHandler( "focus_changed", function ( element, event )
		CaoEditOnFocusChange( element, event.lootData )
	end )
	f26_local7:registerEventHandler( "inventory", CaoEditRefreshPageItems )
	local self = LUI.UIGrid.new( nil, {
		id = "cao_edit_grid",
		elementsPerRow = GridCols,
		hSpacing = 0,
		vSpacing = 0,
		rowHeight = CardHeight,
		hAlign = LUI.Alignment.Left,
		vAlign = LUI.Alignment.Top,
		disableHWrap = false,
		disableVWrap = false
	} )
	f26_local7.itemGrid = self
	self:makeFocusable()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = GridTop,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	f26_local7:addElement( self )
	local f26_local9 = CaoMenu.Data[f26_local1].GearType
	f26_local7.gearType = f26_local9
	f26_local7.slot = f26_local2
	f26_local7.equipGuid = f26_local0
	local f26_local10 = CaoItems[f26_local9]
	LUI.ComScore.SetScreenGearType( f26_local9 )
	if not f26_arg1.exclusiveController then
		local f26_local11 = Cac.GetSelectedControllerIndex()
	end
	if f26_arg1.exclusiveController then
		Cac.SetSelectedControllerIndex( f26_arg1.exclusiveController )
	end
	local f26_local12 = GetEquippedGearIndex( f26_local7.gearType, f26_local7.slot )
	local f26_local13 = {}
	local f26_local14 = 1
	for f26_local15 = 1, #f26_local10, 1 do
		local f26_local18 = true
		if f26_local4 ~= nil then
			f26_local18 = Cao.GetHeadGender( f26_local10[f26_local15].guid ) == f26_local4
		end
		if f26_local18 then
			local f26_local19 = LUI.InventoryUtils.GetLootData( f26_local10[f26_local15].guid )
			if f26_local19.lockState ~= "Hidden" then
				table.insert( f26_local13, {
					caoListItem = f26_local10[f26_local15],
					lockState = f26_local19.lockState
				} )
			end
		end
	end
	f26_local7.caoItems = {}
	table.sort( f26_local13, CaoLockStateSort )
	for f26_local20, f26_local18 in ipairs( f26_local13 ) do
		table.insert( f26_local7.caoItems, f26_local18.caoListItem )
		if f26_local0 ~= nil then
			if string.lower( f26_local18.caoListItem.guid ) == f26_local0 then
				f26_local14 = f26_local20
			end
		end
		if f26_local18.caoListItem.id == f26_local12 then
			f26_local14 = f26_local20
		end
	end
	for f26_local15 = 0, GridItems - 1, 1 do
		f26_local18 = OperatorCard( f26_local15 + 1, CardWidth, CardHeight )
		f26_local18.slot = f26_local7.slot
		f26_local18.listDefaultFocus = (f26_local14 - 1) % GridItems == f26_local15
		self:addElement( f26_local18 )
	end
	f26_local7.numPages = math.max( 1, math.ceil( #f26_local7.caoItems / GridItems ) )
	PersistentData.Page = math.max( 1, math.ceil( f26_local14 / GridItems ) )
	CaoEditRefreshPageItems( f26_local7 )
	f26_local7:AddBackButton( function ( f29_arg0, f29_arg1 )
		CaoEditOnBack( f26_local7 )
	end )
	AddHelpButtonActionText( f26_local7, "@MENU_SELECT_CAPS" )
	f26_local7:registerEventHandler( "refresh_background", PersistentBackground.StackFunc( nil, 500 ) )
	f26_local16 = LUI.UITimer.new( 500, "refresh_background", nil, true )
	f26_local16.id = "RefreshTimer"
	f26_local7:addElement( f26_local16 )
	f26_local17 = LUI.UIElement.new()
	f26_local17.id = "caoedit_header"
	f26_local17:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = GridLeft,
		height = GridTop,
		width = GridWidth
	} )
	f26_local17:animateToState( "default" )
	f26_local20 = CoD.TextSettings.TitleFontMediumLarge
	f26_local18 = LUI.UIText.new()
	f26_local18:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 40,
		height = f26_local20.Height,
		alignment = LUI.Alignment.Center,
		font = f26_local20.Font,
		color = Colors.s1.text_unfocused
	} )
	f26_local18:animateToState( "default" )
	f26_local18:registerEventHandler( "page_refresh", function ( element, event )
		PageTextUpdate( f26_local7, f26_local18 )
	end )
	f26_local17:addElement( f26_local18 )
	PageTextUpdate( f26_local7, f26_local18 )
	local f26_local19 = CoD.TextSettings.TitleFontMedium.Height
	f26_local17:addElement( LUI.NavBumpers.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -f26_local19 + 1,
		height = f26_local19
	}, function ( f31_arg0, f31_arg1 )
		CaoEditChangePage( f26_local7, -1 )
	end, function ( f32_arg0, f32_arg1 )
		CaoEditChangePage( f26_local7, 1 )
	end ) )
	f26_local7:addElement( f26_local17 )
	if LUI.CharacterGearSetWidget.Enabled() then
		local f26_local21 = LUI.CharacterGearSetWidget.new( {
			leftAnchor = true,
			topAnchor = true,
			height = 300,
			width = 300,
			top = 290,
			left = 846,
			alpha = 0
		}, {
			includeBackground = true,
			equipCallback = EquipGearSet
		} )
		f26_local21.menu = f26_local7
		f26_local7:addElement( f26_local21 )
		f26_local7.characterGearSetWidget = f26_local21
	end
	return f26_local7
end

LUI.MenuBuilder.registerType( "CaoEdit", CaoEdit )
VLobby.InitMenuMode( "CaoEdit", VirtualLobbyModes.LUI_MODE_CAO )
LUI.FlowManager.RegisterStackResumeBehaviour( "CaoEdit", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
