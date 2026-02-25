local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPCustomClassRestrictions = InheritFrom( LUI.GroupedOptionsBase )
Cac.Restrict = {}
Cac.Restrict.State = {
	AllowAll = 1,
	ItemRestricted = 2,
	SubtypeRestricted = 3
}
Cac.Restrict.Categ = {
	Primary = 1,
	Secondary = 2,
	Attach = 3,
	Perk = 4,
	Equip = 5,
	Exo = 6,
	Scorestreak = 7,
	Module = 8,
	Wildcard = 9
}
Cac.Restrict.CategData = {}
Cac.Restrict.CategData[Cac.Restrict.Categ.Primary] = {
	CategKey = "Primary",
	ActionText = "@LUA_MENU_RESTRICT_PRIMARY",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_PRIMARY_CAPS",
	Subtype = {
		Assault = 1,
		SMG = 2,
		Sniper = 3,
		Shotgun = 4,
		Heavy = 5,
		Special = 6
	},
	SubtypeData = {}
}
PrimaryData = Cac.Restrict.CategData[Cac.Restrict.Categ.Primary]
PrimaryData.SubtypeData[PrimaryData.Subtype.Assault] = {
	SubKey = "weapon_assault",
	Label = "@LUA_MENU_WEAPTYPE_AR"
}
PrimaryData.SubtypeData[PrimaryData.Subtype.SMG] = {
	SubKey = "weapon_smg",
	Label = "@LUA_MENU_WEAPTYPE_SMG"
}
PrimaryData.SubtypeData[PrimaryData.Subtype.Sniper] = {
	SubKey = "weapon_sniper",
	Label = "@LUA_MENU_WEAPTYPE_SNIPER"
}
PrimaryData.SubtypeData[PrimaryData.Subtype.Shotgun] = {
	SubKey = "weapon_shotgun",
	Label = "@LUA_MENU_WEAPTYPE_SHOTGUN"
}
PrimaryData.SubtypeData[PrimaryData.Subtype.Heavy] = {
	SubKey = "weapon_heavy",
	Label = "@LUA_MENU_WEAPTYPE_HEAVY"
}
PrimaryData.SubtypeData[PrimaryData.Subtype.Special] = {
	SubKey = "weapon_special",
	Label = "@LUA_MENU_WEAPTYPE_SPECIALS"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Secondary] = {
	CategKey = "Secondary",
	ActionText = "@LUA_MENU_RESTRICT_SECONDARY",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_SECONDARY_CAPS",
	Subtype = {
		Pistol = 1,
		Projectile = 2,
		Special = 3
	},
	SubtypeData = {}
}
SecondaryData = Cac.Restrict.CategData[Cac.Restrict.Categ.Secondary]
SecondaryData.SubtypeData[SecondaryData.Subtype.Pistol] = {
	SubKey = "weapon_pistol",
	Label = "@LUA_MENU_WEAPTYPE_HANDGUNS"
}
SecondaryData.SubtypeData[SecondaryData.Subtype.Projectile] = {
	SubKey = "weapon_projectile",
	Label = "@LUA_MENU_WEAPTYPE_LAUNCHERS"
}
SecondaryData.SubtypeData[SecondaryData.Subtype.Special] = {
	SubKey = "weapon_sec_special",
	Label = "@LUA_MENU_WEAPTYPE_SPECIALS"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Attach] = {
	CategKey = "Primary_Attachment",
	ActionText = "@LUA_MENU_RESTRICT_ATTACHMENT",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_ATTACHMENT_CAPS",
	Subtype = {
		Rail = 1,
		Barrel = 2,
		Undermount = 3,
		Unique = 4
	},
	SubtypeData = {}
}
AttachData = Cac.Restrict.CategData[Cac.Restrict.Categ.Attach]
AttachData.SubtypeData[AttachData.Subtype.Rail] = {
	SubKey = "rail",
	Label = "@LUA_MENU_ATTACHTYPE_RAIL"
}
AttachData.SubtypeData[AttachData.Subtype.Barrel] = {
	SubKey = "barrel",
	Label = "@LUA_MENU_ATTACHTYPE_BARREL"
}
AttachData.SubtypeData[AttachData.Subtype.Undermount] = {
	SubKey = "undermount",
	Label = "@LUA_MENU_ATTACHTYPE_UNDERMOUNT"
}
AttachData.SubtypeData[AttachData.Subtype.Unique] = {
	SubKey = "unique",
	Label = "@LUA_MENU_ATTACHTYPE_UNIQUE"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Perk] = {
	SubKey = "perk",
	ActionText = "@LUA_MENU_RESTRICT_PERK",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_PERK_CAPS",
	Subtype = {
		Slot1 = 1,
		Slot2 = 2,
		Slot3 = 3
	},
	SubtypeData = {}
}
PerkData = Cac.Restrict.CategData[Cac.Restrict.Categ.Perk]
PerkData.SubtypeData[PerkData.Subtype.Slot1] = {
	CategKey = "Perk_Slot1",
	Label = "@MPUI_PERK_1"
}
PerkData.SubtypeData[PerkData.Subtype.Slot2] = {
	CategKey = "Perk_Slot2",
	Label = "@MPUI_PERK_2"
}
PerkData.SubtypeData[PerkData.Subtype.Slot3] = {
	CategKey = "Perk_Slot3",
	Label = "@MPUI_PERK_3"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Equip] = {
	CategKey = "Lethal",
	ActionText = "@LUA_MENU_RESTRICT_EQUIPMENT",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_EQUIPMENT_CAPS",
	Subtype = {
		Lethal = 1
	},
	SubtypeData = {}
}
EquipData = Cac.Restrict.CategData[Cac.Restrict.Categ.Equip]
EquipData.SubtypeData[EquipData.Subtype.Lethal] = {
	SubKey = "equipment_lethal",
	Label = "@MENU_EXO_LAUNCHER"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Exo] = {
	CategKey = "Tactical",
	ActionText = "@LUA_MENU_RESTRICT_EXO",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_EXO_CAPS",
	Subtype = {
		Tactical = 1
	},
	SubtypeData = {}
}
ExoData = Cac.Restrict.CategData[Cac.Restrict.Categ.Exo]
ExoData.SubtypeData[ExoData.Subtype.Tactical] = {
	SubKey = "equipment_tactical",
	Label = "@MENU_EXO_ABILITY"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Scorestreak] = {
	CategKey = "Streak",
	ActionText = "@LUA_MENU_RESTRICT_SCORESTREAK",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_SCORESTREAK_CAPS",
	Subtype = {
		Streak = 1
	},
	SubtypeData = {}
}
StreakData = Cac.Restrict.CategData[Cac.Restrict.Categ.Scorestreak]
StreakData.SubtypeData[StreakData.Subtype.Streak] = {
	SubKey = "streak",
	Label = "@LUA_MENU_SCORESTREAKS"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Module] = {
	CategKey = "StreakModules",
	ActionText = "@LUA_MENU_RESTRICT_MODULE",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_MODULE_CAPS",
	Subtype = {
		ReconDrone = 1,
		UAV = 2,
		AssaultDrone = 3,
		CarePackage = 4,
		Turret = 5,
		EMP = 6,
		Vulcan = 7,
		Missile = 8,
		BombingRun = 9,
		Goliath = 10,
		Warbird = 11,
		Paladin = 12
	},
	SubtypeData = {}
}
ModuleData = Cac.Restrict.CategData[Cac.Restrict.Categ.Module]
ModuleData.SubtypeData[ModuleData.Subtype.ReconDrone] = {
	SubKey = "recon_ugv",
	Label = "@KILLSTREAKS_RECON_UGV"
}
ModuleData.SubtypeData[ModuleData.Subtype.UAV] = {
	SubKey = "uav",
	Label = "@KILLSTREAKS_UAV"
}
ModuleData.SubtypeData[ModuleData.Subtype.AssaultDrone] = {
	SubKey = "assault_ugv",
	Label = "@KILLSTREAKS_ASSAULT_DRONE_UAV"
}
ModuleData.SubtypeData[ModuleData.Subtype.CarePackage] = {
	SubKey = "orbital_carepackage",
	Label = "@KILLSTREAKS_ORBITAL_CAREPACKAGE"
}
ModuleData.SubtypeData[ModuleData.Subtype.Turret] = {
	SubKey = "remote_mg_sentry_turret",
	Label = "@KILLSTREAKS_REMOTE_MG_TURRET"
}
ModuleData.SubtypeData[ModuleData.Subtype.EMP] = {
	SubKey = "emp",
	Label = "@KILLSTREAKS_EMP"
}
ModuleData.SubtypeData[ModuleData.Subtype.Vulcan] = {
	SubKey = "orbital_strike_laser",
	Label = "@KILLSTREAKS_ORBITAL_STRIKE_LASER"
}
ModuleData.SubtypeData[ModuleData.Subtype.Missile] = {
	SubKey = "missile_strike",
	Label = "@KILLSTREAKS_MISSILE_STRIKE"
}
ModuleData.SubtypeData[ModuleData.Subtype.BombingRun] = {
	SubKey = "strafing_run_airstrike",
	Label = "@KILLSTREAKS_STRAFING_RUN_AIRSTRIKE"
}
ModuleData.SubtypeData[ModuleData.Subtype.Goliath] = {
	SubKey = "heavy_exosuit",
	Label = "@KILLSTREAKS_HEAVY_EXO"
}
ModuleData.SubtypeData[ModuleData.Subtype.Warbird] = {
	SubKey = "warbird",
	Label = "@KILLSTREAKS_WARBIRD"
}
ModuleData.SubtypeData[ModuleData.Subtype.Paladin] = {
	SubKey = "orbitalsupport",
	Label = "@KILLSTREAKS_ORBITALSUPPORT"
}
Cac.Restrict.CategData[Cac.Restrict.Categ.Wildcard] = {
	CategKey = "Wildcard",
	ActionText = "@LUA_MENU_RESTRICT_WILDCARD",
	MenuTitle = "@LUA_MENU_RESTRICTIONS_WILDCARD_CAPS",
	Subtype = {
		Wildcard = 1
	},
	SubtypeData = {}
}
WildcardData = Cac.Restrict.CategData[Cac.Restrict.Categ.Wildcard]
WildcardData.SubtypeData[WildcardData.Subtype.Wildcard] = {
	SubKey = "wildcard",
	Label = "@LUA_MENU_WILDCARDS"
}
SubtypeWindowContentWidth = 140
SubtypeWindowWidth = 450
function GetCategKeySubKey( f1_arg0, f1_arg1 )
	local f1_local0 = Cac.Restrict.CategData[f1_arg0]
	local f1_local1 = f1_local0.SubtypeData[f1_arg1]
	local f1_local2 = f1_local0.CategKey
	local f1_local3 = nil
	if f1_local2 ~= nil then
		f1_local3 = f1_local1.SubKey
	else
		f1_local2 = f1_local1.CategKey
		f1_local3 = f1_local0.SubKey
	end
	return f1_local2, f1_local3
end

function GetItemList( f2_arg0, f2_arg1 )
	local f2_local0, f2_local1 = GetCategKeySubKey( f2_arg0, f2_arg1 )
	if f2_arg0 == Cac.Restrict.Categ.Attach then
		return Cac.GetAttachmentsByGroup( f2_local1 )
	end
	local f2_local2 = Cac.Weapons[f2_local0][f2_local1]
	local f2_local3 = {}
	local f2_local4, f2_local5, f2_local6, f2_local7 = nil
	if f2_local2 then
		for f2_local8 = 1, #f2_local2, 1 do
			f2_local4 = f2_local2[f2_local8][1]
			local f2_local11, f2_local12, f2_local13 = Cac.GetItemLockState( Engine.GetFirstActiveController(), nil, f2_local4, true )
			f2_local7 = f2_local13
			f2_local6 = f2_local12
			if f2_local11 ~= "Hidden" then
				f2_local3[#f2_local3 + 1] = f2_local4
			end
		end
	end
	return f2_local3
end

function GetRestrictState( f3_arg0, f3_arg1 )
	local f3_local0, f3_local1 = GetCategKeySubKey( f3_arg0, f3_arg1 )
	if Cac.GetItemClassRestricted( f3_local0, f3_local1 ) then
		return Cac.Restrict.State.SubtypeRestricted
	end
	local f3_local2 = GetItemList( f3_arg0, f3_arg1 )
	for f3_local3 = 1, #f3_local2, 1 do
		if Cac.GetItemRestricted( f3_local0, f3_local2[f3_local3] ) then
			return Cac.Restrict.State.ItemRestricted
		end
	end
	return Cac.Restrict.State.AllowAll
end

function ItemButtonUpdateRestricted( f4_arg0 )
	local f4_local0 = Cac.GetItemRestricted( f4_arg0.categoryKey, f4_arg0.itemKey )
	if not f4_local0 then
		f4_local0 = Cac.GetItemClassRestricted( f4_arg0.categoryKey, f4_arg0.subtypeKey )
	end
	f4_arg0:processEvent( {
		name = "set_checked",
		checkBox = f4_local0
	} )
	f4_arg0:processEvent( {
		name = "refresh_disabled"
	} )
end

function ItemButtonSetData( f5_arg0, f5_arg1, f5_arg2, f5_arg3 )
	f5_arg0.category = f5_arg1
	f5_arg0.subtype = f5_arg2
	f5_arg0.itemKey = f5_arg3
	f5_arg0.categoryKey, f5_arg0.subtypeKey = GetCategKeySubKey( f5_arg1, f5_arg2 )
	f5_arg0:setText( Cac.GetWeaponName( f5_arg0.categoryKey, f5_arg3 ) )
	ItemButtonUpdateRestricted( f5_arg0 )
end

function ItemButtonToggle( f6_arg0 )
	local f6_local0 = not Cac.GetItemRestricted( f6_arg0.categoryKey, f6_arg0.itemKey )
	Cac.SetItemRestricted( f6_arg0.categoryKey, f6_arg0.itemKey, f6_local0 )
	f6_arg0:processEvent( {
		name = "set_checked",
		checkBox = f6_local0
	} )
	f6_arg0:dispatchEventToRoot( {
		name = "content_refresh"
	} )
end

function SubtypeHeaderSetData( f7_arg0, f7_arg1, f7_arg2 )
	f7_arg0:setText( Engine.ToUpperCase( Engine.Localize( Cac.Restrict.CategData[f7_arg1].SubtypeData[f7_arg2].Label ) ) )
	f7_arg0:processEvent( {
		name = "content_refresh"
	} )
end

function SubtypeWindowToggleSubtypeRestrict( f8_arg0 )
	Cac.SetItemClassRestricted( f8_arg0.categKey, f8_arg0.subtypeKey, not Cac.GetItemClassRestricted( f8_arg0.categKey, f8_arg0.subtypeKey ) )
	for f8_local0 = 1, #f8_arg0.optionItems, 1 do
		ItemButtonUpdateRestricted( f8_arg0.list:getChildById( f8_arg0.optionItems[f8_local0] ) )
	end
end

function SubtypeWindowGetHeaderText( f9_arg0 )
	if f9_arg0.category == nil then
		return ""
	else
		local f9_local0 = GetRestrictState( f9_arg0.category, f9_arg0.subtype )
		if f9_local0 == Cac.Restrict.State.SubtypeRestricted then
			return Engine.Localize( "@LUA_MENU_RESTRICTED" )
		elseif f9_local0 == Cac.Restrict.State.ItemRestricted then
			return Engine.Localize( "@LUA_MENU_CUSTOM" )
		else
			assert( f9_local0 == Cac.Restrict.State.AllowAll )
			return Engine.Localize( "@LUA_MENU_UNRESTRICTED" )
		end
	end
end

LUI.MPCustomClassRestrictions.UpdateSubMenu = function ( f10_arg0, f10_arg1 )
	local f10_local0 = f10_arg0.subMenu
	local f10_local1 = f10_arg1.category
	local f10_local2 = f10_arg1.subtype
	f10_local0.category = f10_local1
	f10_local0.subtype = f10_local2
	f10_local0.categKey, f10_local0.subtypeKey = GetCategKeySubKey( f10_local1, f10_local2 )
	SubtypeHeaderSetData( f10_local0.header, f10_local1, f10_local2 )
	local f10_local3 = GetItemList( f10_local1, f10_local2 )
	local f10_local4 = f10_local0.optionItems
	if #f10_local4 < #f10_local3 then
		for f10_local5 = #f10_local4 + 1, #f10_local3, 1 do
			local f10_local8 = ItemButton( f10_local5 )
			f10_local4[f10_local5] = f10_local8.id
			f10_local0.list:addElement( f10_local8 )
		end
	elseif #f10_local3 < #f10_local4 then
		for f10_local5 = #f10_local4, #f10_local3 + 1, -1 do
			f10_local0.list:removeElement( f10_local0.list:getChildById( f10_local4[f10_local5] ) )
			table.remove( f10_local4, f10_local5 )
		end
	end
	for f10_local5 = 1, #f10_local3, 1 do
		ItemButtonSetData( f10_local0.list:getChildById( f10_local4[f10_local5] ), f10_local1, f10_local2, f10_local3[f10_local5] )
	end
end

function ItemButton( f11_arg0 )
	local self = LUI.UIGenericButton.new( nil, {
		id = "option_btn_" .. f11_arg0,
		style = GenericButtonSettings.Styles.GlassButton,
		substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
		variant = GenericButtonSettings.Variants.Checkbox,
		content_width = SubtypeWindowContentWidth,
		negative_color = true,
		button_text = "test",
		button_action_func = ItemButtonToggle
	} )
	self:makeFocusable()
	self.disabledFunc = function ( f12_arg0 )
		if not f12_arg0.subtypeKey then
			return false
		else
			return Cac.GetItemClassRestricted( f12_arg0.categoryKey, f12_arg0.subtypeKey )
		end
	end
	
	return self
end

function SubtypeHeader( f13_arg0 )
	return LUI.MenuBuilder.BuildAddChild( f13_arg0.list, {
		type = "UIGenericButton",
		id = "header",
		audio = {
			button_over = CoD.SFX.SubMenuMouseOver
		},
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			variant = GenericButtonSettings.Variants.Select,
			content_width = SubtypeWindowContentWidth,
			button_display_func = function ( f14_arg0, f14_arg1 )
				return SubtypeWindowGetHeaderText( f13_arg0 )
			end
			,
			button_text = "",
			button_left_func = function ( f15_arg0, f15_arg1 )
				SubtypeWindowToggleSubtypeRestrict( f13_arg0 )
			end
			,
			button_right_func = function ( f16_arg0, f16_arg1 )
				SubtypeWindowToggleSubtypeRestrict( f13_arg0 )
			end
			
		}
	}, true )
end

function SubtypeWindow( menu, controller )
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = menu,
		left = controller,
		width = SubtypeWindowWidth,
		height = 500
	} )
	self:animateToState( "default" )
	
	local list = LUI.UIVerticalList.new()
	list:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		alignment = LUI.Alignment.Top
	} )
	list:animateToState( "default" )
	self:addElement( list )
	self.list = list
	
	self.header = SubtypeHeader( self )
	self.optionItems = {}
	return self
end

function ClassRestrictMenu( f18_arg0, f18_arg1 )
	local f18_local0 = f18_arg1 or {}
	local f18_local1 = f18_local0.numDescriptionLines or 0
	local f18_local2 = f18_local0.category
	local f18_local3 = Cac.Restrict.CategData[f18_local2]
	local f18_local4 = f18_local3.SubtypeData
	local f18_local5 = LUI.GroupedOptionsBase.new( f18_arg0, {
		menu_title = f18_local3.MenuTitle
	} )
	f18_local5:setClass( LUI.MPCustomClassRestrictions )
	local f18_local6 = {}
	local f18_local7 = {}
	for f18_local8 = 1, #f18_local4, 1 do
		f18_local6[f18_local8] = f18_local5:AddButton( f18_local4[f18_local8].Label )
		f18_local7[f18_local8] = {
			category = f18_local2,
			subtype = f18_local8
		}
	end
	f18_local5:InitOptionsMenu( f18_local6, f18_local7, SubtypeWindow( LUI.GroupedOptionsBase.SubMenuTop, LUI.GroupedOptionsBase.SubMenuLeft ), f18_local1 )
	return f18_local5
end

LUI.MenuBuilder.registerType( "ClassRestrictMenu", ClassRestrictMenu )
LockTable( _M )
