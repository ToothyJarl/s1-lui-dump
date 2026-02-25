LUI.CacLayout = InheritFrom( LUI.UIElement )
LUI.CacLayout.ClassLoc = nil
LUI.CacLayout.Styles = {
	Default = "default",
	Expanded = "expanded",
	Splitscreen = "splitscreen"
}
LUI.CacLayout.Dims = {
	UnitSize = GenericButtonSettings.Styles.FlatButton.height,
	[LUI.CacLayout.Styles.Default] = {},
	[LUI.CacLayout.Styles.Expanded] = {},
	[LUI.CacLayout.Styles.Splitscreen] = {}
}
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Default].ElementSpacing = LUI.CacLayout.Dims.UnitSize * 0.5
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Default].ElementHeight = LUI.CacLayout.Dims.UnitSize * 2
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Expanded].ElementSpacing = LUI.CacLayout.Dims.UnitSize * 0.5
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Expanded].ElementHeight = LUI.CacLayout.Dims.UnitSize * 2
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Splitscreen].LayoutHeightBudget = LUI.CacLayout.Dims.UnitSize * 7.7
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Splitscreen].ElementSpacing = LUI.CacLayout.Dims.UnitSize * 0.2
LUI.CacLayout.Dims[LUI.CacLayout.Styles.Splitscreen].ElementHeight = (LUI.CacLayout.Dims[LUI.CacLayout.Styles.Splitscreen].LayoutHeightBudget - LUI.CacLayout.Dims[LUI.CacLayout.Styles.Splitscreen].ElementSpacing) / 5
function BuildGroupBackground( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4, f1_arg5 )
	local f1_local0 = CoD.CreateState( f1_arg1, f1_arg2, f1_arg1 + f1_arg3, f1_arg2 + f1_arg4, CoD.AnchorTypes.TopLeft )
	if Engine.InFrontend() then
		f1_local0.depth = CoD.Depths.Default
	end
	local self = LUI.UIBackgroundPanel.new( f1_local0 )
	f1_arg0:addElement( self )
	return self
end

function BuildGroupLabels( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4 )
	local f2_local0 = {}
	local f2_local1 = 0
	local f2_local2 = 5
	local f2_local3 = CoD.TextSettings.TitleFontSmall
	local f2_local4 = LUI.CacElement.SubTextFont
	for f2_local5 = 0, f2_arg4 - 1, 1 do
		if f2_local5 == 0 then
			local f2_local8 = f2_local3
		end
		local f2_local9 = f2_local8 or f2_local4
		local f2_local10 = f2_local9.Height
		local f2_local11 = CoD.CreateState( f2_arg1 + f2_local2, f2_arg2 + f2_local2 + f2_local1, f2_arg1 + f2_arg3, f2_arg2 + f2_local2 + f2_local1 + f2_local10, CoD.AnchorTypes.TopLeft )
		f2_local11.font = f2_local9.Font
		f2_local11.alignment = LUI.Alignment.Left
		f2_local11.color = Colors.white
		f2_local11.alpha = 1
		local self = LUI.UIText.new( f2_local11 )
		self:registerAnimationState( "lowlight", {
			alpha = 0.35
		} )
		f2_arg0:addElement( self )
		f2_local0[f2_local5 + 1] = self
		f2_local1 = f2_local1 + f2_local10
		if f2_local5 == 0 then
			f2_local1 = f2_local1 - 2
		end
	end
	return f2_local0
end

local f0_local0 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0
	local f3_local1
	if f3_arg0.wildcard1 ~= f3_arg1 and f3_arg0.wildcard2 ~= f3_arg1 and f3_arg0.wildcard3 ~= f3_arg1 then
		f3_local1 = false
	else
		f3_local1 = f3_local0 and true
	end
	return f3_local1
end

LUI.CacLayout.Refresh = function ( f4_arg0, f4_arg1 )
	local f4_local0 = nil
	local f4_local1 = #f4_arg0.cacElements
	local f4_local2 = Cac.GetMaxEquippedWeaponCount( LUI.CacLayout.ClassLoc ) < Cac.GetEquippedWeaponCount( LUI.CacLayout.ClassLoc )
	for f4_local3 = 1, f4_local1, 1 do
		f4_arg0.cacElements[f4_local3]:Refresh( f4_arg1, f4_local2 )
	end
	if f4_arg0.exoAbilityTitle then
		local f4_local3 = false
		if not Engine.InFrontend() and Engine.GetDvarBool( "scr_game_grappling_hook" ) then
			f4_local3 = true
		end
		if not f4_local3 and f0_local0( f4_arg1, "specialty_wildcard_duallethals" ) then
			f4_arg0.exoAbilityTitle:setText( Engine.Localize( "@MENU_EXO_LAUNCHER_CAPS" ) )
		else
			f4_arg0.exoAbilityTitle:setText( Engine.Localize( "@MENU_EXO_ABILITY_CAPS" ) )
		end
	end
	if f4_arg0.exoLauncherTitle then
		if f0_local0( f4_arg1, "specialty_wildcard_dualtacticals" ) then
			f4_arg0.exoLauncherTitle:setText( Engine.Localize( "@MENU_EXO_ABILITY_CAPS" ) )
		else
			f4_arg0.exoLauncherTitle:setText( Engine.Localize( "@MENU_EXO_LAUNCHER_CAPS" ) )
		end
	end
end

function AddCacElement( f5_arg0, f5_arg1 )
	if not f5_arg0.cacElements then
		f5_arg0.cacElements = {}
	end
	local f5_local0 = #f5_arg0.cacElements
	f5_arg1.id = "cac_element_" .. f5_local0
	f5_arg0:addElement( f5_arg1 )
	f5_arg0.cacElements[f5_local0 + 1] = f5_arg1
end

function BuildLayoutDims( f6_arg0 )
	local f6_local0 = {}
	AddPrimaryDims( f6_arg0, f6_local0 )
	AddSecondaryDims( f6_arg0, f6_local0 )
	AddPerkDims( f6_arg0, f6_local0 )
	AddExoAbilityDims( f6_arg0, f6_local0 )
	AddExoLauncherDims( f6_arg0, f6_local0 )
	AddScorestreakDims( f6_arg0, f6_local0 )
	AddWildcardDims( f6_arg0, f6_local0 )
	return f6_local0
end

function AddPrimaryDims( f7_arg0, f7_arg1 )
	local f7_local0 = LUI.CacLayout.Dims.UnitSize
	local f7_local1 = LUI.CacLayout.Dims[f7_arg0].ElementHeight
	local f7_local2 = LUI.CacLayout.Dims[f7_arg0].ElementSpacing
	f7_arg1.Primary = {
		x = 0,
		y = 0,
		width = f7_local0 * 13.3,
		height = f7_local0 * 5.2
	}
	f7_arg1.PrimaryAttachment = {
		width = f7_local1,
		height = f7_local1 * 1.3
	}
	if f7_arg0 == LUI.CacLayout.Styles.Expanded then
		f7_arg1.Primary.width = f7_local0 * 18.3
	elseif f7_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f7_arg1.Primary.height = f7_local1 * 3
		f7_arg1.Primary.width = f7_local1 * 6
		f7_arg1.PrimaryAttachment.width = f7_arg1.Primary.width / 3
		f7_arg1.PrimaryAttachment.height = f7_local1
	end
end

function AddSecondaryDims( f8_arg0, f8_arg1 )
	local f8_local0 = LUI.CacLayout.Dims.UnitSize
	local f8_local1 = LUI.CacLayout.Dims[f8_arg0].ElementHeight
	local f8_local2 = LUI.CacLayout.Dims[f8_arg0].ElementSpacing
	f8_arg1.Secondary = {
		x = 0,
		y = f8_arg1.Primary.y + f8_arg1.Primary.height + f8_arg1.PrimaryAttachment.height + f8_local2,
		width = f8_local0 * 13.3,
		height = f8_local1 * 1.3
	}
	f8_arg1.SecondaryAttachment = {
		width = f8_local1,
		height = f8_local1 * 1.3
	}
	if f8_arg0 == LUI.CacLayout.Styles.Expanded then
		f8_arg1.Secondary.width = f8_local0 * 18.3
	elseif f8_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f8_arg1.Secondary = {
			x = f8_arg1.Primary.x + f8_arg1.Primary.width + f8_local2,
			y = 0,
			width = f8_local1 * 6,
			height = f8_local1 * 3
		}
		f8_arg1.SecondaryAttachment = {
			width = f8_arg1.Secondary.width / 2,
			height = f8_local1
		}
	end
end

function AddPerkDims( f9_arg0, f9_arg1 )
	local f9_local0 = LUI.CacLayout.Dims.UnitSize
	local f9_local1 = LUI.CacLayout.Dims[f9_arg0].ElementHeight
	local f9_local2 = LUI.CacLayout.Dims[f9_arg0].ElementSpacing
	f9_arg1.PerkGroup = {
		x = f9_arg1.Primary.x + f9_arg1.Primary.width + f9_local2,
		y = 0,
		width = f9_local0 * 7.2,
		height = f9_local1 * 1.3
	}
	f9_arg1.Perk = {
		width = f9_local1,
		height = f9_local1 * 1.3
	}
	if f9_arg0 == LUI.CacLayout.Styles.Expanded then
		f9_arg1.PerkGroup.width = f9_local0 * 10.2
	elseif f9_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f9_arg1.PerkGroup = {
			x = f9_arg1.Secondary.x + f9_arg1.Secondary.width + f9_local2,
			y = 0,
			width = f9_arg1.Perk.width * 2,
			height = f9_local1
		}
		f9_arg1.Perk.height = f9_local1
	end
end

function AddExoAbilityDims( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.CacLayout.Dims.UnitSize
	local f10_local1 = LUI.CacLayout.Dims[f10_arg0].ElementHeight
	f10_arg1.ExoAbilityGroup = {
		x = f10_arg1.PerkGroup.x,
		y = f10_arg1.PerkGroup.y + f10_arg1.PerkGroup.height * 3 + LUI.CacLayout.Dims[f10_arg0].ElementSpacing,
		width = f10_local0 * 7.2,
		height = f10_local0 * 2.6
	}
	f10_arg1.ExoAbility = {
		width = f10_local1 * 2,
		height = f10_local0 * 2.6
	}
	if f10_arg0 == LUI.CacLayout.Styles.Expanded then
		f10_arg1.ExoAbilityGroup.width = f10_local0 * 10.2
	elseif f10_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f10_arg1.ExoAbilityGroup.width = f10_arg1.ExoAbility.width
		f10_arg1.ExoAbilityGroup.height = f10_local1
		f10_arg1.ExoAbility.height = f10_local1
	end
end

function AddExoLauncherDims( f11_arg0, f11_arg1 )
	local f11_local0 = LUI.CacLayout.Dims.UnitSize
	local f11_local1 = LUI.CacLayout.Dims[f11_arg0].ElementHeight
	local f11_local2 = LUI.CacLayout.Dims[f11_arg0].ElementSpacing
	f11_arg1.ExoLauncherGroup = {
		x = f11_arg1.ExoAbilityGroup.x,
		y = f11_arg1.ExoAbilityGroup.y + f11_arg1.ExoAbilityGroup.height,
		width = f11_arg1.ExoAbilityGroup.width,
		height = f11_arg1.ExoAbilityGroup.height
	}
	f11_arg1.ExoLauncher = {
		width = f11_local1,
		height = f11_local0 * 2.6
	}
	if f11_arg0 == LUI.CacLayout.Styles.Expanded then
		
	elseif f11_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f11_arg1.ExoLauncherGroup.width = f11_arg1.ExoLauncher.width * 2
		f11_arg1.ExoLauncherGroup.height = f11_local1
		f11_arg1.ExoLauncher.height = f11_local1
	end
end

function AddScorestreakDims( f12_arg0, f12_arg1 )
	local f12_local0 = LUI.CacLayout.Dims.UnitSize
	local f12_local1 = LUI.CacLayout.Dims[f12_arg0].ElementHeight
	local f12_local2 = LUI.CacLayout.Dims[f12_arg0].ElementSpacing
	f12_arg1.ScorestreakGroup = {
		x = f12_arg1.PerkGroup.x + f12_arg1.PerkGroup.width + f12_local2,
		y = 0
	}
	f12_arg1.Scorestreak = {
		width = f12_local0 * 4 + 14,
		height = f12_local0 * 4
	}
	if f12_arg0 == LUI.CacLayout.Styles.Expanded then
		
	elseif f12_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f12_arg1.Scorestreak.width = f12_local0 * 4 + 14
		f12_arg1.Scorestreak.height = (LUI.CacLayout.Dims[f12_arg0].LayoutHeightBudget - f12_local2) / 2
	end
end

function AddWildcardDims( f13_arg0, f13_arg1 )
	local f13_local0 = LUI.CacLayout.Dims.UnitSize
	local f13_local1 = LUI.CacLayout.Dims[f13_arg0].ElementHeight
	local f13_local2 = LUI.CacLayout.Dims[f13_arg0].ElementSpacing
	f13_arg1.WildcardGroup = {
		x = 0,
		y = f13_arg1.Secondary.y + f13_arg1.Secondary.height + f13_arg1.SecondaryAttachment.height + f13_local2,
		width = f13_arg1.Primary.width + f13_arg1.PerkGroup.width + f13_local2,
		height = f13_local1
	}
	f13_arg1.Wildcard = {
		width = f13_arg1.WildcardGroup.width / 3,
		height = f13_local1
	}
	if f13_arg0 == LUI.CacLayout.Styles.Expanded then
		
	elseif f13_arg0 == LUI.CacLayout.Styles.Splitscreen then
		f13_arg1.WildcardGroup.width = f13_arg1.Primary.width + f13_arg1.Secondary.width + f13_local2
		f13_arg1.Wildcard.width = f13_arg1.WildcardGroup.width / 3
	end
end

LUI.CacLayout.new = function ( f14_arg0, f14_arg1, f14_arg2 )
	local f14_local0 = f14_arg0 or LUI.CacLayout.Styles.Default
	local f14_local1 = f14_local0 == LUI.CacLayout.Styles.Expanded
	local f14_local2 = f14_local0 == LUI.CacLayout.Styles.Splitscreen
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:setClass( LUI.CacLayout )
	self.id = "CacLayout"
	local f14_local4 = nil
	local f14_local5 = LUI.CacLayout.Dims.UnitSize
	local f14_local6 = LUI.CacLayout.Dims[f14_local0].ElementHeight
	local f14_local7 = LUI.CacLayout.Dims[f14_local0].ElementSpacing
	local f14_local8 = BuildLayoutDims( f14_local0 )
	self.hasButtons = f14_local1
	AddCacElement( self, LUI.CacWeaponElement.new( f14_local8.Primary.x, f14_local8.Primary.y, f14_local8.Primary.width, f14_local8.Primary.height, LUI.CacDataProvider.Primary, {
		noLock = f14_arg1,
		noText = f14_local2,
		disableMouseButton = f14_local0 == LUI.CacLayout.Styles.Default,
		inventoryCardStyle = LUI.InventoryCard.Style.CacLayoutWeaponCard
	} ) )
	if not f14_local2 then
		BuildGroupBackground( self, f14_local8.Primary.x, f14_local8.Primary.y + f14_local8.Primary.height, f14_local8.Primary.width, f14_local8.PrimaryAttachment.height, "cac_primary_attachments" )
	end
	for f14_local9 = 0, 2, 1 do
		local f14_local12 = f14_local9
		local f14_local13 = LUI.CacElement.new
		local f14_local14 = f14_local8.Primary.x + f14_local8.Primary.width - (3 - f14_local12) * f14_local8.PrimaryAttachment.width
		local f14_local15 = f14_local8.Primary.y + f14_local8.Primary.height
		local f14_local16 = f14_local8.PrimaryAttachment.width
		local f14_local17 = f14_local8.PrimaryAttachment.height
		local f14_local18 = function ( f15_arg0 )
			return LUI.CacDataProvider.PrimaryAttachment( f15_arg0, f14_local12, f14_arg1 )
		end
		
		local f14_local19 = {}
		local f14_local20
		if not f14_local1 then
			f14_local20 = not f14_local2
		else
			f14_local20 = false
		end
		f14_local19.noBackground = f14_local20
		f14_local19.addBorder = f14_local1
		f14_local19.noText = true
		f14_local19.addWildcardIcon = f14_local1 and f14_local12 == 2
		f14_local19.noLock = f14_arg1
		AddCacElement( self, f14_local13( f14_local14, f14_local15, f14_local16, f14_local17, f14_local18, f14_local19 ) )
	end
	if not f14_local2 then
		local f14_local9 = BuildGroupLabels( self, f14_local8.Primary.x, f14_local8.Primary.y + f14_local8.Primary.height, f14_local8.Primary.width, 4 )
		f14_local9[1]:setText( Engine.Localize( "@MENU_ATTACHMENTS_CAPS" ) )
		f14_local9[1]:animateToState( "lowlight" )
		self.cacElements[2].linkedLabel = f14_local9[2]
		self.cacElements[3].linkedLabel = f14_local9[3]
		self.cacElements[4].linkedLabel = f14_local9[4]
	end
	f14_local4 = LUI.CacWeaponElement.new( f14_local8.Secondary.x, f14_local8.Secondary.y, f14_local8.Secondary.width, f14_local8.Secondary.height, LUI.CacDataProvider.Secondary, {
		noLock = f14_arg1,
		noText = f14_local2,
		disableMouseButton = f14_local0 == LUI.CacLayout.Styles.Default,
		inventoryCardStyle = LUI.InventoryCard.Style.CacLayoutWeaponCard
	} )
	f14_local4:setWeaponSubtitleVisibility( false )
	AddCacElement( self, f14_local4 )
	if not f14_local2 then
		BuildGroupBackground( self, f14_local8.Secondary.x, f14_local8.Secondary.y + f14_local8.Secondary.height, f14_local8.Secondary.width, f14_local8.SecondaryAttachment.height, "cac_secondary_attachments" )
	end
	for f14_local9 = 0, 1, 1 do
		local f14_local12 = f14_local9
		local f14_local13 = LUI.CacElement.new
		local f14_local14 = f14_local8.Secondary.x + f14_local8.Secondary.width - (2 - f14_local12) * f14_local8.SecondaryAttachment.width
		local f14_local15 = f14_local8.Secondary.y + f14_local8.Secondary.height
		local f14_local16 = f14_local8.SecondaryAttachment.width
		local f14_local17 = f14_local8.SecondaryAttachment.height
		local f14_local18 = function ( f16_arg0 )
			return LUI.CacDataProvider.SecondaryAttachment( f16_arg0, f14_local12, f14_arg1 )
		end
		
		local f14_local19 = {}
		local f14_local20
		if not f14_local1 then
			f14_local20 = not f14_local2
		else
			f14_local20 = false
		end
		f14_local19.noBackground = f14_local20
		f14_local19.addBorder = f14_local1
		f14_local19.noText = true
		f14_local19.addWildcardIcon = f14_local1 and f14_local12 == 1
		f14_local19.noLock = f14_arg1
		AddCacElement( self, f14_local13( f14_local14, f14_local15, f14_local16, f14_local17, f14_local18, f14_local19 ) )
	end
	if not f14_local2 then
		f14_local9 = BuildGroupLabels( self, f14_local8.Secondary.x, f14_local8.Secondary.y + f14_local8.Secondary.height, f14_local8.Secondary.width, 4 )
		f14_local9[1]:setText( Engine.Localize( "@MENU_ATTACHMENTS_CAPS" ) )
		f14_local9[1]:animateToState( "lowlight" )
		self.cacElements[6].linkedLabel = f14_local9[2]
		self.cacElements[7].linkedLabel = f14_local9[3]
	end
	if not f14_local2 then
		BuildGroupBackground( self, f14_local8.ExoAbilityGroup.x, f14_local8.ExoAbilityGroup.y, f14_local8.ExoAbilityGroup.width, f14_local8.ExoAbilityGroup.height, "cac_exo" )
	end
	f14_local9 = LUI.CacElement.new
	local f14_local10 = f14_local8.ExoAbilityGroup.x + f14_local8.ExoAbilityGroup.width - f14_local8.ExoAbility.width
	local f14_local11 = f14_local8.ExoAbilityGroup.y
	local f14_local12 = f14_local8.ExoAbility.width
	local f14_local13 = f14_local8.ExoAbility.height
	local f14_local14 = LUI.CacDataProvider.Tactical
	local f14_local15 = {}
	local f14_local16
	if not f14_local1 then
		f14_local16 = not f14_local2
	else
		f14_local16 = false
	end
	f14_local15.noBackground = f14_local16
	f14_local15.addBorder = f14_local1
	f14_local15.noText = true
	f14_local15.noLock = f14_arg1
	AddCacElement( self, f14_local9( f14_local10, f14_local11, f14_local12, f14_local13, f14_local14, f14_local15 ) )
	if not f14_local2 then
		f14_local9 = BuildGroupLabels( self, f14_local8.ExoAbilityGroup.x, f14_local8.ExoAbilityGroup.y, f14_local8.ExoAbilityGroup.width, 2 )
		f14_local9[1]:setText( Engine.Localize( "@MENU_EXO_ABILITY_CAPS" ) )
		f14_local9[1]:animateToState( "lowlight" )
		self.cacElements[8].linkedLabel = f14_local9[2]
		self.exoAbilityTitle = f14_local9[1]
	end
	if not f14_local2 then
		BuildGroupBackground( self, f14_local8.ExoLauncherGroup.x, f14_local8.ExoLauncherGroup.y, f14_local8.ExoLauncherGroup.width, f14_local8.ExoLauncherGroup.height, "cac_exo_launcher" )
	end
	for f14_local9 = 0, 1, 1 do
		f14_local12 = f14_local9
		f14_local13 = LUI.CacLauncherElement.new
		f14_local14 = f14_local8.ExoLauncherGroup.x + f14_local8.ExoLauncherGroup.width - (2 - f14_local12) * f14_local8.ExoLauncher.width
		f14_local15 = f14_local8.ExoLauncherGroup.y
		f14_local16 = f14_local8.ExoLauncher.width
		local f14_local17 = f14_local8.ExoLauncher.height
		local f14_local18 = function ( f17_arg0 )
			return LUI.CacDataProvider.Lethal( f17_arg0, f14_local12 )
		end
		
		local f14_local19 = {}
		local f14_local20
		if not f14_local1 then
			f14_local20 = not f14_local2
		else
			f14_local20 = false
		end
		f14_local19.noBackground = f14_local20
		f14_local19.addBorder = f14_local1
		f14_local19.noText = true
		f14_local19.noLock = f14_arg1
		AddCacElement( self, f14_local13( f14_local14, f14_local15, f14_local16, f14_local17, f14_local18, f14_local19 ) )
	end
	if not f14_local2 then
		f14_local9 = BuildGroupLabels( self, f14_local8.ExoLauncherGroup.x, f14_local8.ExoLauncherGroup.y, f14_local8.ExoLauncherGroup.width, 3 )
		f14_local9[1]:setText( Engine.Localize( "@MENU_EXO_LAUNCHER_CAPS" ) )
		f14_local9[1]:animateToState( "lowlight" )
		self.cacElements[9].linkedLabel = f14_local9[2]
		self.cacElements[10].linkedLabel = f14_local9[3]
		self.exoLauncherTitle = f14_local9[1]
	end
	if not f14_local2 then
		for f14_local9 = 0, 2, 1 do
			BuildGroupBackground( self, f14_local8.PerkGroup.x, f14_local8.PerkGroup.y + f14_local9 * f14_local8.PerkGroup.height, f14_local8.PerkGroup.width, f14_local8.PerkGroup.height, "cac_perk" )
		end
	end
	for f14_local9 = 0, 5, 1 do
		f14_local12 = f14_local9
		f14_local13 = LUI.CacElement.new
		f14_local14 = f14_local8.PerkGroup.x + f14_local8.PerkGroup.width - (2 - math.floor( f14_local12 / 3 )) * f14_local8.Perk.width
		f14_local15 = f14_local8.PerkGroup.height * f14_local12 % 3
		f14_local16 = f14_local8.Perk.width
		local f14_local17 = f14_local8.Perk.height
		local f14_local18 = function ( f18_arg0 )
			return LUI.CacDataProvider.Perk( f18_arg0, f14_local12 % 3 + 1, math.floor( f14_local12 / 3 ), f14_arg1 )
		end
		
		local f14_local19 = {}
		local f14_local20
		if not f14_local1 then
			f14_local20 = not f14_local2
		else
			f14_local20 = false
		end
		f14_local19.noBackground = f14_local20
		f14_local19.addBorder = f14_local1
		f14_local19.noText = true
		f14_local19.addWildcardIcon = f14_local1 and math.floor( f14_local12 / 3 ) > 0
		f14_local19.noLock = f14_arg1
		AddCacElement( self, f14_local13( f14_local14, f14_local15, f14_local16, f14_local17, f14_local18, f14_local19 ) )
	end
	if not f14_local2 then
		for f14_local9 = 0, 2, 1 do
			f14_local13 = BuildGroupLabels( self, f14_local8.PerkGroup.x, f14_local9 * f14_local8.PerkGroup.height, f14_local8.PerkGroup.width, 3 )
			f14_local13[1]:setText( Engine.Localize( "@MENU_PERK" .. f14_local9 + 1 .. "_CAPS" ) )
			f14_local13[1]:animateToState( "lowlight" )
			self.cacElements[11 + f14_local9].linkedLabel = f14_local13[2]
			self.cacElements[14 + f14_local9].linkedLabel = f14_local13[3]
		end
	end
	for f14_local9 = 0, 3, 1 do
		f14_local12 = f14_local9
		f14_local13 = 0
		f14_local14 = f14_local12 * f14_local8.Scorestreak.height
		if f14_local2 then
			if f14_local12 % 2 == 1 then
				f14_local13 = f14_local8.Scorestreak.width + f14_local7
			end
			f14_local14 = math.floor( f14_local12 / 2 ) * (f14_local8.Scorestreak.height + f14_local7)
		end
		AddCacElement( self, LUI.CacScorestreakElement.new( f14_local8.ScorestreakGroup.x + f14_local13, f14_local8.ScorestreakGroup.y + f14_local14, f14_local8.Scorestreak.width, f14_local8.Scorestreak.height, function ( f19_arg0 )
			return LUI.CacDataProvider.Streak( f19_arg0, f14_local12, f14_arg1 )
		end, {
			addWildcardIcon = f14_local1 and f14_local12 == 3,
			noLock = f14_arg1,
			showModuleLock = f14_local1,
			noText = f14_local2,
			addModuleBorder = f14_local2
		} ) )
	end
	for f14_local9 = 0, 2, 1 do
		f14_local12 = f14_local9
		AddCacElement( self, LUI.CacWildcardElement.new( f14_local8.WildcardGroup.x + f14_local12 * f14_local8.Wildcard.width, f14_local8.WildcardGroup.y, f14_local8.Wildcard.width, f14_local8.Wildcard.height, function ( f20_arg0 )
			return LUI.CacDataProvider.Wildcard( f20_arg0, f14_local12, f14_local1 )
		end, {
			addWildcardIcon = f14_local1 and f14_local12 == 2,
			noLock = f14_arg1,
			inventoryCardStyle = LUI.InventoryCard.Style.CacLayoutWildcardElement
		} ) )
	end
	if f14_arg2 then
		self:hide()
	end
	return self
end

