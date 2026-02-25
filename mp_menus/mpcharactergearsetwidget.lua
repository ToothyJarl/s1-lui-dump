local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.CharacterGearSetWidget = InheritFrom( LUI.UIElement )
LUI.CharacterGearSetWidget.ItemFontHeight = CoD.TextSettings.TitleFontTinyBold.Height
if Engine.GetCurrentLanguage() == 16 and Engine.IsPS4() then
	LUI.CharacterGearSetWidget.ItemFontHeight = LUI.CharacterGearSetWidget.ItemFontHeight * 0.75
end
LUI.CharacterGearSetWidget.TitleTextStateHandlers = {
	default = function ( f1_arg0 )
		f1_arg0:registerAnimationState( "default", {
			alignment = LUI.Alignment.Left,
			font = CoD.TextSettings.TitleFontTinyBold.Font,
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = false,
			left = 0,
			right = 0,
			top = 0,
			height = LUI.CharacterGearSetWidget.ItemFontHeight,
			color = Colors.s1.text_disabled
		} )
	end,
	available = function ( f2_arg0 )
		f2_arg0:registerAnimationState( "default", {
			color = Colors.s1.text_focused
		} )
	end
}
LUI.CharacterGearSetWidget.DescriptionTextStateHandlers = {
	partial_set = function ( f3_arg0 )
		f3_arg0:registerAnimationState( "default", {
			color = Colors.s1.text_unfocused
		} )
	end,
	full_set = function ( f4_arg0 )
		f4_arg0:registerAnimationState( "default", {
			color = Colors.s1.text_focused
		} )
	end
}
LUI.CharacterGearSetWidget.GearSetEnabled = function ( f5_arg0 )
	return hasbit( Engine.GetDvarInt( Cao.GetGearSetKillSwitchDvar( f5_arg0 ) ), Cao.GetGearSetKillSwitchValue( f5_arg0 ) )
end

LUI.CharacterGearSetWidget.Enabled = function ()
	return Engine.GetOnlineGame() and Engine.GetDvarBool( "bg_customization_gearSetBonusEnabled" ) == true
end

LUI.CharacterGearSetWidget.GetGearData = function ( f7_arg0, f7_arg1 )
	local f7_local0 = {
		guid = f7_arg0,
		baseGuid = Cao.GetBaseGUID( f7_arg0 ),
		id = Cao.GearId( f7_arg0, f7_local0.baseGuid ),
		name = Cao.GearName( f7_arg0 ),
		category = Cao.GetGearCategory( f7_arg0 )
	}
	f7_local0.lockState, f7_local0.lockStatus = Cac.GetItemLockState( Cac.GetSelectedControllerIndex(), f7_arg0, nil, true )
	if f7_local0.id == f7_arg1[f7_local0.category] then
		f7_local0.equipped = true
	end
	return f7_local0
end

LUI.CharacterGearSetWidget.GetGearSetBaseName = function ( f8_arg0 )
	return string.sub( f8_arg0, 1, -3 )
end

LUI.CharacterGearSetWidget.GetGearList = function ( f9_arg0, f9_arg1 )
	local f9_local0 = f9_arg0.gearSet
	local f9_local1 = nil
	if #f9_local0 >= 3 then
		f9_local1 = string.sub( f9_local0, -2, -2 )
	end
	local f9_local2 = nil
	local f9_local3 = 0
	local f9_local4, f9_local5 = nil
	local f9_local6 = {}
	local f9_local7 = {}
	if f9_local1 == "_" and tonumber( string.sub( f9_local0, -1, -1 ) ) then
		f9_local4 = LUI.CharacterGearSetWidget.GetGearSetBaseName( f9_local0 )
		DebugPrint( "LUI.CharacterGearSetWidget.AggregateGearSet BaseName: " .. f9_local4 )
		repeat
			f9_local3 = f9_local3 + 1
			f9_local7 = Cao.GetGearSetItems( f9_local4 .. "_" .. f9_local3 )
			if #f9_local6 == 0 then
				for f9_local8 = 1, #f9_local7, 1 do
					f9_local6[f9_local8] = LUI.CharacterGearSetWidget.GetGearData( f9_local7[f9_local8], f9_arg1 )
				end
			else
				for f9_local8 = 1, #f9_local7, 1 do
					if f9_local6[f9_local8].guid ~= f9_local7[f9_local8] then
						local f9_local11 = LUI.CharacterGearSetWidget.GetGearData( f9_local7[f9_local8], f9_arg1 )
						if f9_local11.category == f9_arg0.category then
							if f9_local11.id == f9_arg0.id then
								f9_local6[f9_local8] = f9_local11
							end
						end
						if f9_local11.equipped then
							f9_local6[f9_local8] = f9_local11
						end
						if f9_local6[f9_local8].lockState == "Hidden" and f9_local11.lockState ~= "Hidden" then
							f9_local6[f9_local8] = f9_local11
						end
					end
				end
			end
		until #f9_local7 == 0
	end
	if #f9_local6 == 0 then
		f9_local7 = Cao.GetGearSetItems( f9_local0 )
		for f9_local8 = 1, #f9_local7, 1 do
			f9_local6[f9_local8] = LUI.CharacterGearSetWidget.GetGearData( f9_local7[f9_local8], f9_arg1 )
		end
	end
	return f9_local6
end

LUI.CharacterGearSetWidget.UpdateGearSet = function ( f10_arg0, f10_arg1 )
	local f10_local0
	if f10_arg1 then
		f10_local0 = f10_arg1.gearSet
		if not f10_local0 then
		
		else
			local f10_local1 = ""
			local f10_local2 = ""
			local f10_local3 = ""
			local f10_local4, f10_local5, f10_local6 = nil
			local f10_local7 = {}
			local f10_local8 = f10_arg0.gearSetList
			local f10_local9 = 0
			local f10_local10 = 0
			local f10_local11 = 0
			local f10_local12, f10_local13, f10_local14, f10_local15 = nil
			if f10_local0 == nil or f10_local0 == "" or not LUI.CharacterGearSetWidget.GearSetEnabled( f10_local0 ) then
				f10_arg0:hide()
			else
				f10_arg0:show()
				f10_local2 = Engine.Localize( Cao.GetGearSetName( f10_local0 ) )
				f10_local3 = Engine.Localize( "CHARACTERGEARSET_INCREASE_XP_PERCENT", Engine.GetDvarFloat( "bg_customization_gearSetBonusXP" ) * 100 )
				f10_local4 = LUI.CharacterGearSetWidget.GetGearList( f10_arg1, Cao.GetActiveCostume() )
				f10_local9 = #f10_local4
				local f10_local16 = f10_local8:getFirstChild()
				for f10_local17 = 1, f10_local9, 1 do
					f10_local15 = f10_local4[f10_local17]
					f10_local12 = "default"
					f10_local13 = nil
					if f10_local15.lockState ~= "Hidden" then
						f10_local7[#f10_local7 + 1] = f10_local15
						f10_local11 = f10_local11 + 1
						f10_local12 = "available"
						f10_local13 = Colors.s1.text_rarity1
					end
					if f10_local15.equipped then
						f10_local10 = f10_local10 + 1
					end
					f10_local16:setText( f10_local15.name )
					f10_local16:setGlow( f10_local13, 0.03, 0.03 )
					LUI.CharacterGearSetWidget.TitleTextStateHandlers[f10_local12]( f10_local16 )
					f10_local16:animateToState( "default" )
					f10_local16 = f10_local16:getNextSibling()
				end
				while f10_local16 do
					f10_local16:setText( "" )
					f10_local16 = f10_local16:getNextSibling()
				end
				f10_local1 = Engine.Localize( "@LUA_MENU_GEAR_SET_TITLE", f10_local2, f10_local11, f10_local9 )
			end
			f10_arg0.gearItemsGearData = f10_local7
			f10_arg0.amtInGearSet = f10_local9
			f10_arg0.amtEquipFromGearSet = f10_local10
			f10_arg0.gearTitle:setText( f10_local1 )
			if f10_arg0.gearDescription then
				f10_arg0.gearDescription:setText( Engine.Localize( "@LUA_MENU_GEAR_SET_BONUS_DESC", f10_local3 ) )
				LUI.CharacterGearSetWidget.UpdateDescriptionState( f10_arg0 )
			end
		end
	end
	f10_local0 = ""
end

LUI.CharacterGearSetWidget.UpdateDescriptionState = function ( f11_arg0 )
	local f11_local0 = nil
	if f11_arg0.amtInGearSet > 0 and f11_arg0.amtEquipFromGearSet == f11_arg0.amtInGearSet then
		f11_local0 = LUI.CharacterGearSetWidget.DescriptionTextStateHandlers.full_set( f11_arg0.gearDescription )
	else
		f11_local0 = LUI.CharacterGearSetWidget.DescriptionTextStateHandlers.partial_set( f11_arg0.gearDescription )
	end
	f11_arg0.gearDescription:animateToState( "default" )
end

LUI.CharacterGearSetWidget.EquipSet = function ( f12_arg0, f12_arg1 )
	f12_arg0.equipButtonCallback( f12_arg0.root, f12_arg1 )
end

LUI.CharacterGearSetWidget.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self.id = "character_gear_set_widget_id"
	if controller and controller.includeBackground == true then
		self:addElement( LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) ) )
	end
	local f13_local1 = 10
	local f13_local2 = LUI.UIElement.new( CoD.CreateState( f13_local1, f13_local1, -f13_local1, -f13_local1, CoD.AnchorTypes.All ) )
	self:addElement( f13_local2 )
	local f13_local3 = LUI.UIText.new( {
		alignment = LUI.Alignment.Left,
		font = CoD.TextSettings.TitleFontSmallBold.Font,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		height = CoD.TextSettings.TitleFontSmallBold.Height
	} )
	f13_local2:addElement( f13_local3 )
	local f13_local4 = LUI.UIVerticalList.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		top = CoD.TextSettings.TitleFontTinyBold.Height + 6,
		spacing = 1
	} )
	f13_local2:addElement( f13_local4 )
	local f13_local5 = {
		alignment = LUI.Alignment.Left,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 0,
		right = 0,
		top = 0,
		height = LUI.CharacterGearSetWidget.ItemFontHeight,
		color = Colors.s1.text_disabled
	}
	local f13_local6 = nil
	for f13_local7 = 1, CharacterGearSetTable.GearItems, 1 do
		f13_local6 = LUI.UIText.new( f13_local5 )
		f13_local6.id = "gear_text_id_" .. f13_local7
		f13_local4:addElement( f13_local6 )
	end
	if controller then
		local f13_local7 = controller.descriptionTextOffset
		if not f13_local7 then
		
		else
			local f13_local8 = {
				alignment = LUI.Alignment.Left,
				font = CoD.TextSettings.TitleFontTinyBold.Font,
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = f13_local7,
				height = CoD.TextSettings.TitleFontTinyBold.Height,
				color = Colors.s1.text_unfocused
			}
			local f13_local9 = nil
			if IsPublicMatch() then
				f13_local9 = LUI.UIText.new( f13_local8 )
				f13_local2:addElement( f13_local9 )
			end
			self.gearTitle = f13_local3
			self.gearSetList = f13_local4
			self.gearDescription = f13_local9
			if controller and controller.equipCallback then
				local f13_local10 = LUI.UIText.new( {
					alignment = LUI.Alignment.Left,
					font = CoD.TextSettings.TitleFontTinyBold.Font,
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = 0,
					right = 0,
					top = f13_local7 + CoD.TextSettings.TitleFontTinyBold.Height + 25,
					height = CoD.TextSettings.TitleFontTinyBold.Height,
					color = Colors.s1.text_unfocused
				} )
				if CoD.UsingController() then
					f13_local10:setText( Engine.Localize( "LUA_MENU_GEAR_SET_EQUIP" ) )
				else
					f13_local10:setText( Engine.Localize( "LUA_MENU_GEAR_SET_EQUIP_PC" ) )
				end
				f13_local2:addElement( f13_local10 )
				local f13_local11 = LUI.UIBindButton.new()
				f13_local11.id = "equip_set_button_binder_id"
				f13_local11:registerEventHandler( "button_alt1", LUI.CharacterGearSetWidget.EquipSet )
				f13_local11.root = self
				f13_local11.equipButtonCallback = controller.equipCallback
				f13_local2:addElement( f13_local11 )
				self.gearEquip = f13_local10
			end
			return self
		end
	end
	f13_local7 = 215
end

LUI.MenuBuilder.registerType( "CharacterGearSetWidget", LUI.CharacterGearSetWidget.new )
LockTable( _M )
