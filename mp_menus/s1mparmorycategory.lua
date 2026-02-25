local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.ArmoryCategoryDetailsPanel = InheritFrom( LUI.UIBackgroundPanel )
f0_local0 = 220
function PurchaseArmorySlotsFromStore( f1_arg0, f1_arg1 )
	local f1_local0 = Engine.GetDvarInt( "igs_oneClickPurchaseEnabled" )
	Engine.SetDvarInt( "igs_oneClickPurchaseEnabled", 0 )
	Dlc.TryOpenStore( f1_arg1.controller, "ArmSlots1", false )
	Engine.SetDvarInt( "igs_oneClickPurchaseEnabled", f1_local0 )
end

function AddArmorySlotsPurchaseButton( f2_arg0 )
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = Engine.Localize( "@LUA_MENU_PURCHASE_ARMORY_SLOTS" ),
		side = "right",
		clickable = true,
		showMouseHelp = true,
		func = PurchaseArmorySlotsFromStore
	} )
end

function RemoveArmorySlotsPurchaseButton( f3_arg0 )
	f3_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = ""
	} )
end

LUI.ArmoryCategoryDetailsPanel.Update = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg0.menu
	local f4_local1 = f4_local0.detailsPanel
	local f4_local2 = f4_local1.image
	local f4_local3 = f4_local1.armoryDescription
	local f4_local4 = f4_local1.armoryMessage
	local f4_local5 = ""
	local f4_local6 = ""
	local f4_local7 = "default"
	local f4_local8 = 200
	local f4_local9 = 0
	local f4_local10, f4_local11, f4_local12 = nil
	if f4_local0.properties.exclusiveController then
		f4_local12 = f4_local0.properties.exclusiveController
	elseif f4_arg1 and f4_arg1.controller then
		f4_local12 = f4_arg1.controller
	else
		f4_local12 = Engine.GetFirstActiveController()
	end
	if f4_arg0.armoryType == Armory.Type.All then
		f4_local11 = "icon_armory_cat_all"
		f4_local5 = "@LUA_MENU_ARMORY_CATEGORY_ALL_DESC"
		RemoveArmorySlotsPurchaseButton( f4_local0 )
	elseif f4_arg0.armoryType == Armory.Type.Redeemable then
		f4_local11 = "icon_armory_cat_redeemable"
		if CoDPoints.Enabled() then
			local f4_local13 = "@LUA_MENU_CODPOINTS_ARMORY_CATEGORY_REDEEMABLE_DESC"
		end
		f4_local5 = f4_local13 or "@LUA_MENU_ARMORY_CATEGORY_REDEEMABLE_DESC"
		local f4_local14 = LUI.InventoryUtils.GetNumArmorySlots( f4_local12 )
		local f4_local15 = Engine.Inventory_GetArmorySlotsUsed( f4_local12 ) + LUI.InventoryUtils.GetNumOverflowLoot( f4_local12 )
		f4_local7 = "armory_redeemable"
		if f4_local15 < f4_local14 then
			f4_local6 = Engine.Localize( "@LUA_MENU_FREE_SLOTS_CAPS", f4_local14 - f4_local15 )
		else
			f4_local10 = Colors.s1.overload_red
			if f4_local15 == f4_local14 then
				f4_local6 = Engine.Localize( "@LUA_MENU_ARMORY_FULL_CAPS" )
			else
				f4_local6 = Engine.Localize( "@LUA_MENU_ARMORY_FULL_OVERFLOW" )
			end
		end
		local f4_local16 = CoD.TextSettings.BodyFont18
		local f4_local17, f4_local18, f4_local19, f4_local20 = GetTextDimensions( Engine.Localize( f4_local5 ), f4_local16.Font, f4_local16.Height, CoD.DesignGridHelper( 8 ) )
		f4_local8 = f0_local0 + f4_local18 - f4_local20 + 20
		f4_local4:registerAnimationState( "armory_redeemable", {
			color = f4_local10,
			top = f4_local8,
			bottom = f4_local8 + f4_local16.Height,
			topAnchor = true
		} )
		AddArmorySlotsPurchaseButton( f4_local0 )
	elseif f4_arg0.armoryType == Armory.Type.TimeLimited then
		f4_local11 = "icon_armory_cat_time_limited"
		f4_local5 = "@LUA_MENU_ARMORY_CATEGORY_TIME_LIMITED_DESC"
		RemoveArmorySlotsPurchaseButton( f4_local0 )
	elseif f4_arg0.armoryType == Armory.Type.NonRedeemable then
		f4_local11 = "icon_armory_cat_permanent"
		if CoDPoints.Enabled() then
			local f4_local21 = "@LUA_MENU_CODPOINTS_ARMORY_CATEGORY_PERMANENT_DESC"
		end
		f4_local5 = f4_local21 or "@LUA_MENU_ARMORY_CATEGORY_PERMANENT_DESC"
		RemoveArmorySlotsPurchaseButton( f4_local0 )
	elseif f4_arg0.codPointStore then
		f4_local11 = "icon_armory_codpoint_store"
		f4_local5 = "@LUA_MENU_CODPOINT_STORE_DESC"
		RemoveArmorySlotsPurchaseButton( f4_local0 )
	else
		DebugPrint( "Not a valid armoryType: " .. f4_arg0.armoryType )
	end
	if f4_local11 then
		f4_local2:setImage( RegisterMaterial( f4_local11 ) )
	end
	f4_local3:setText( Engine.Localize( f4_local5 ) )
	f4_local4:setText( Engine.Localize( f4_local6 ) )
	f4_local4:animateToState( f4_local7 )
end

LUI.ArmoryCategoryDetailsPanel.new = function ()
	local f5_local0 = CoD.DesignGridHelper( 9, 1 )
	local f5_local1 = LUI.MenuTemplate.ListTop
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( f5_local0, f5_local1, f5_local0 + CoD.DesignGridHelper( 8 ), f5_local1 + 460, CoD.AnchorTypes.TopLeft ) )
	self:setClass( LUI.ArmoryCategoryDetailsPanel )
	local f5_local3 = 200
	local f5_local4 = f5_local3 / 2
	
	local image = LUI.UIImage.new( CoD.CreateState( -f5_local4, 20, f5_local4, 20 + f5_local3, CoD.AnchorTypes.Top ) )
	self:addElement( image )
	self.image = image
	
	local f5_local6 = CoD.TextSettings.BodyFont18
	LUI.mp_menus.PlaylistDetailsPanel.BuildTextfield( self, f0_local0, "armoryDescription", f5_local6 )
	LUI.mp_menus.PlaylistDetailsPanel.BuildTextfield( self, f0_local0 + f5_local6.Height + 20, "armoryMessage", f5_local6 )
	return self
end

function OpenArmoryHandler( f6_arg0, f6_arg1 )
	LUI.FlowManager.RequestAddMenu( f6_arg0, "ArmoryMenu", true, f6_arg1.controller, false, {
		armoryType = f6_arg0.armoryType
	} )
end

function OpenCoDPointStore( f7_arg0, f7_arg1 )
	LUI.FlowManager.RequestAddMenu( f7_arg0, "CoDPointStore", true, f7_arg1.controller, false )
end

function ArmoryCategoryMenu( f8_arg0, f8_arg1 )
	local f8_local0 = LUI.MenuTemplate.new( f8_arg0, {
		menu_title = "@LUA_MENU_ARMORY_CAPS"
	} )
	local f8_local1 = f8_local0:AddButton( "LUA_MENU_ARMORY_CATEGORY_ALL", OpenArmoryHandler )
	local f8_local2 = f8_local0:AddButton( "LUA_MENU_ARMORY_CATEGORY_REDEEMABLE", OpenArmoryHandler )
	local f8_local3 = f8_local0:AddButton( "LUA_MENU_ARMORY_CATEGORY_TIMELIMITED", OpenArmoryHandler )
	local f8_local4 = f8_local0:AddButton( "LUA_MENU_ARMORY_CATEGORY_PERMANENT", OpenArmoryHandler )
	if CoDPoints.Enabled( f8_arg1.exclusiveController ) then
		f8_local0:AddSpacing( 13 )
		local detailsPanel = f8_local0:AddButton( "LUA_MENU_CODPOINT_STORE", OpenCoDPointStore, nil, nil, nil, {
			canShowCODPoints = true
		} )
		detailsPanel.codPointStore = true
		detailsPanel:addEventHandler( "button_over", LUI.ArmoryCategoryDetailsPanel.Update )
		detailsPanel:processEvent( {
			name = "update_cod_points",
			codPoints = CoDPoints.GetCoDPoints( f8_arg1.exclusiveController )
		} )
	end
	f8_local1.armoryType = Armory.Type.All
	f8_local2.armoryType = Armory.Type.Redeemable
	f8_local3.armoryType = Armory.Type.TimeLimited
	f8_local4.armoryType = Armory.Type.NonRedeemable
	f8_local0:AddBackButton()
	
	local detailsPanel = LUI.ArmoryCategoryDetailsPanel.new()
	f8_local0:addElement( detailsPanel )
	f8_local0.detailsPanel = detailsPanel
	
	f8_local1:addEventHandler( "button_over", LUI.ArmoryCategoryDetailsPanel.Update )
	f8_local2:addEventHandler( "button_over", LUI.ArmoryCategoryDetailsPanel.Update )
	f8_local3:addEventHandler( "button_over", LUI.ArmoryCategoryDetailsPanel.Update )
	f8_local4:addEventHandler( "button_over", LUI.ArmoryCategoryDetailsPanel.Update )
	return f8_local0
end

LUI.MenuBuilder.registerType( "ArmoryCategoryMenu", ArmoryCategoryMenu )
VLobby.InitMenuMode( "ArmoryCategoryMenu", VirtualLobbyModes.LUI_MODE_OBSCURED, PersistentBackground.StackFunc( PersistentBackground.Variants.ArmoryBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "ArmoryCategoryMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.ArmoryBackground ) )
LockTable( _M )
