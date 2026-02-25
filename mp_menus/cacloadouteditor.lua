local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
ButtonLayout = {
	Standard = 1,
	AbilityInLauncher = 2
}
f0_local0 = function ( f1_arg0 )
	local f1_local0 = {
		{
			U = 21,
			D = 2,
			L = 17,
			R = 11
		},
		{
			U = 1,
			D = 5,
			L = 18,
			R = 3
		},
		{
			U = 1,
			D = 5,
			L = 2,
			R = 4
		},
		{
			U = 1,
			D = 5,
			L = 3,
			R = 13
		},
		{
			U = 2,
			D = 6,
			L = 19,
			R = 8
		},
		{
			U = 5,
			D = 22,
			L = 19,
			R = 7
		},
		{
			U = 5,
			D = 22,
			L = 6,
			R = 9
		},
		{
			U = 13,
			D = 9,
			L = 5,
			R = 19
		},
		{
			U = 8,
			D = 23,
			L = 7,
			R = 10
		},
		{
			U = 8,
			D = 23,
			L = 9,
			R = 19
		},
		{
			U = 23,
			D = 12,
			L = 1,
			R = 14
		},
		{
			U = 11,
			D = 13,
			L = 1,
			R = 15
		},
		{
			U = 12,
			D = 8,
			L = 4,
			R = 16
		},
		{
			U = 23,
			D = 15,
			L = 11,
			R = 17
		},
		{
			U = 14,
			D = 16,
			L = 12,
			R = 17
		},
		{
			U = 15,
			D = 8,
			L = 13,
			R = 18
		},
		{
			U = 20,
			D = 18,
			L = 14,
			R = 1
		},
		{
			U = 17,
			D = 19,
			L = 16,
			R = 2
		},
		{
			U = 18,
			D = 20,
			L = 8,
			R = 5
		},
		{
			U = 19,
			D = 17,
			L = 23,
			R = 21
		},
		{
			U = 6,
			D = 1,
			L = 20,
			R = 22
		},
		{
			U = 6,
			D = 1,
			L = 21,
			R = 23
		},
		{
			U = 9,
			D = 11,
			L = 22,
			R = 20
		}
	}
	if f1_arg0 == ButtonLayout.AbilityInLauncher then
		f1_local0[9].R = 19
	end
	return f1_local0
end

f0_local1 = function ( f2_arg0 )
	local f2_local0 = ButtonLayout.Standard
	if Cac.HasEquippedWeapon( "Wildcard", "specialty_wildcard_dualtacticals", LUI.CacLayout.ClassLoc ) then
		f2_local0 = ButtonLayout.AbilityInLauncher
	end
	local f2_local1 = f0_local0( f2_local0 )
	local f2_local2 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CacLoadoutEditorMenu" )
	if f2_local2.buttonNavMap == nil or f2_local0 ~= f2_local2.buttonLayout then
		f2_local2.buttonNavMap = f2_local1
		f2_local2.buttonLayout = f2_local0
	end
	local f2_local3 = f2_local2.buttonNavMap
	local f2_local4 = #f2_arg0.cacButtons
	assert( f2_local4 == 23, "Cac button focus chain is done manually. Fix this up in RefreshButtonNavigation!" )
	for f2_local5 = 1, f2_local4, 1 do
		f2_arg0.cacButtons[f2_local5].navigation.up = f2_arg0.cacButtons[f2_local3[f2_local5].U]
		f2_arg0.cacButtons[f2_local5].navigation.down = f2_arg0.cacButtons[f2_local3[f2_local5].D]
		f2_arg0.cacButtons[f2_local5].navigation.left = f2_arg0.cacButtons[f2_local3[f2_local5].L]
		f2_arg0.cacButtons[f2_local5].navigation.right = f2_arg0.cacButtons[f2_local3[f2_local5].R]
	end
end

function Refresh( f3_arg0 )
	f3_arg0.layout:Refresh( Cac.GetLoadout( LUI.CacLayout.ClassLoc ) )
	f3_arg0.itemCount:Refresh()
	f0_local1( f3_arg0 )
	local f3_local0 = f3_arg0.layout.cacElements
	local f3_local1 = LUI.ButtonHelperText.CommonEvents.removeRestrictedHelp
	for f3_local2 = 1, #f3_local0, 1 do
		local f3_local5 = f3_local0[f3_local2].props
		if f3_local5.restricted or f3_local5.haveRestrictedModules then
			f3_local1 = LUI.ButtonHelperText.CommonEvents.addRestrictedHelp
			break
		end
	end
	LUI.ButtonHelperText.AddHelperTextObject( f3_arg0.help, f3_local1 )
end

function OnCacLoadoutEditorGainFocus( f4_arg0, f4_arg1 )
	if f4_arg0.defaultFocus ~= nil then
		f4_arg0.defaultFocus:processEvent( {
			name = "gain_focus"
		} )
	end
end

function OnCacLoadoutEditorRestoreFocus( f5_arg0, f5_arg1 )
	local f5_local0 = false
	Refresh( f5_arg0 )
	Cac.NotifyVirtualLobby( "weapon_highlighted", "none" )
	local f5_local1 = f5_arg0:getFirstDescendentById( f5_arg1.id )
	if f5_local1 ~= nil then
		f5_local1:processEvent( {
			name = "gain_focus"
		} )
		f5_local0 = true
	end
	return f5_local0
end

function CanCustomizeStreak( f6_arg0 )
	local f6_local0 = f6_arg0.props
	if f6_arg0.overloaded or f6_local0 == nil or Cac.GetEquippedWeapon( f6_local0.storageCategory, f6_local0.index, LUI.CacLayout.ClassLoc ) == Cac.NullWeaponNames[f6_local0.weaponCategory] or Cac.NumScorestreakModuleUnlocked( Cac.GetSelectedControllerIndex() ) < 1 then
		return false
	else
		return Cac.StreakHasModule( f6_local0.id )
	end
end

function CanCustomizeWeapon( f7_arg0 )
	local f7_local0 = f7_arg0.props
	if Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
		return false
	elseif f7_local0.weaponCategory ~= "Primary" and f7_local0.weaponCategory ~= "Secondary" then
		return false
	else
		local f7_local1 = Cac.GetEquippedWeapon( f7_local0.storageCategory, f7_local0.index, LUI.CacLayout.ClassLoc )
		if f7_local1 == Cac.NullWeaponNames[f7_local0.weaponCategory] then
			return false
		elseif string.find( f7_local1, "iw5_riotshieldt6" ) and (f7_local1 == "iw5_riotshieldt6" or f7_local1 == "iw5_riotshieldt6loot0" or f7_local1 == "iw5_riotshieldt6loot1" or f7_local1 == "iw5_riotshieldt6loot2" or f7_local1 == "iw5_riotshieldt6loot3") then
			return false
		elseif Cac.IsLoadoutOverloaded() and Cac.EditRemove_SelectedCategory and f7_local0.storageCategory == Cac.EditRemove_SelectedCategory then
			return false
		else
			return true
		end
	end
end

function CanCustomizeReticle( f8_arg0 )
	local f8_local0 = f8_arg0.props
	if Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
		return false
	elseif f8_local0.weaponCategory == "Primary_Attachment" or f8_local0.weaponCategory == "Secondary_Attachment" then
		if Cac.IsLoadoutOverloaded() and Cac.EditRemove_SelectedCategory and f8_local0.storageCategory == Cac.EditRemove_SelectedCategory then
			return false
		else
			return Cac.DoesAttachmentAllowReticles( f8_local0.id )
		end
	else
		return false
	end
end

function OnClearItem( f9_arg0, f9_arg1, f9_arg2 )
	if f9_arg2 ~= nil and f9_arg2.cacFocusedButton ~= nil then
		local f9_local0 = f9_arg2.cacFocusedButton:getParent()
		f9_local0 = f9_local0.props
		if f9_local0 ~= nil then
			local f9_local1 = f9_local0.storageCategory
			local f9_local2 = f9_local0.index
			if f9_local0.id == Cac.NullWeaponNames[f9_local0.weaponCategory] and f9_local0.wildcardNeeded then
				for f9_local3 = 0, 2, 1 do
					if f9_local0.wildcardNeeded == Cac.GetEquippedWeapon( "Wildcard", f9_local3, LUI.CacLayout.ClassLoc ) then
						f9_local1 = "Wildcard"
						f9_local2 = f9_local3
						break
					end
				end
			end
			if Cac.ClearEquippedWeapon( f9_local1, f9_local2, LUI.CacLayout.ClassLoc ) then
				CoD.PlayEventSound( CoD.SFX.ButtonX, 20 )
				Refresh( f9_arg2 )
				OnCacButtonOver( f9_arg2.cacFocusedButton, nil, f9_arg2 )
			else
				CoD.PlayEventSound( CoD.SFX.LeaveMenu, 20 )
			end
		end
	end
end

function AddClearHelp( f10_arg0 )
	LUI.ButtonHelperText.AddHelperTextObject( f10_arg0.help, {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@MENU_CLEAR_CAPS" ),
		side = "right",
		clickable = false,
		priority = -1000
	}, function ( f11_arg0, f11_arg1 )
		OnClearItem( f11_arg0, f11_arg1, f10_arg0 )
	end )
end

function AddFiringRangeHelp( f12_arg0 )
	if Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
		return 
	else
		LUI.ButtonHelperText.AddHelperTextObject( f12_arg0.help, {
			name = "add_button_helper_text",
			button_ref = "button_start",
			helper_text = Engine.Localize( "@LUA_MENU_FIRINGRANGE" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, Cac.OnFiringRange )
	end
end

function RemoveFiringRangeHelp( f13_arg0 )
	LUI.ButtonHelperText.AddHelperTextObject( f13_arg0.help, {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = ""
	}, nil )
end

function OnCustomize( f14_arg0, f14_arg1, f14_arg2 )
	if f14_arg2 ~= nil and f14_arg2.cacFocusedButton ~= nil then
		local f14_local0 = f14_arg2.cacFocusedButton:getParent()
		local f14_local1 = f14_local0.props
		if f14_local1 ~= nil and CanCustomizeStreak( f14_local0 ) then
			local f14_local2 = f14_local1.storageCategory
			local f14_local3 = Cac.GetWeaponTypeFromWeapon( f14_local2, f14_local1.id )
			local f14_local4 = Cac.GetWeaponNameFromLootName( f14_local1.id )
			Cac.Weapons[f14_local2].Selected.weaponType = f14_local3
			Cac.Weapons[f14_local2].Selected[f14_local3] = f14_local4
			Cac.Weapons[f14_local2].Selected[f14_local4] = f14_local1.id
			Cac.SelectedWeaponIndex = f14_local1.index
			LUI.FlowManager.RequestAddMenu( f14_arg0, "cacEditSelect_StreakModules_" .. f14_local1.id, true, Cac.GetSelectedControllerIndex(), nil, {
				selectedWeaponIndex = f14_local1.index,
				scorestreakID = f14_local1.id,
				overrideContext = {
					mode = "CAC"
				}
			} )
			return true
		end
	end
end

function AddCustomizeHelp( f15_arg0 )
	LUI.ButtonHelperText.AddHelperTextObject( f15_arg0.help, {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = Engine.Localize( "@MENU_CUSTOMIZE_CAPS" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f16_arg0, f16_arg1 )
		return OnCustomize( f16_arg0, f16_arg1, f15_arg0 )
	end )
end

function OnPickCamo( f17_arg0, f17_arg1, f17_arg2 )
	if f17_arg2 ~= nil and f17_arg2.cacFocusedButton ~= nil then
		local f17_local0 = f17_arg2.cacFocusedButton:getParent()
		local f17_local1 = f17_local0.props
		if f17_local1 ~= nil and CanCustomizeWeapon( f17_local0 ) then
			local f17_local2 = f17_local1.storageCategory
			local f17_local3 = Cac.GetWeaponTypeFromWeapon( f17_local2, f17_local1.id )
			local f17_local4 = Cac.GetWeaponNameFromLootName( f17_local1.id )
			Cac.Weapons[f17_local2].Selected.weaponType = f17_local3
			Cac.Weapons[f17_local2].Selected[f17_local3] = f17_local4
			Cac.Weapons[f17_local2].Selected[f17_local4] = f17_local1.id
			Cac.SelectedWeaponIndex = f17_local1.index
			local f17_local5 = "cacEditSelect_Primary_Camo_camo"
			if f17_local1.storageCategory == "Secondary" then
				f17_local5 = "cacEditSelect_Secondary_Camo_camo"
			end
			LUI.FlowManager.RequestAddMenu( f17_arg0, f17_local5, true, Cac.GetSelectedControllerIndex(), nil, {
				overrideContext = {
					mode = "CAC"
				}
			} )
			return true
		end
	end
end

function AddCamoHelp( f18_arg0 )
	LUI.ButtonHelperText.AddHelperTextObject( f18_arg0.help, {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = Engine.Localize( "@MENU_PERSONALIZE_CAPS" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f19_arg0, f19_arg1 )
		return OnPickCamo( f19_arg0, f19_arg1, f18_arg0 )
	end )
end

function OnPickReticle( f20_arg0, f20_arg1, f20_arg2 )
	if f20_arg2 ~= nil and f20_arg2.cacFocusedButton ~= nil then
		local f20_local0 = f20_arg2.cacFocusedButton:getParent()
		local f20_local1 = f20_local0.props
		if f20_local1 ~= nil and CanCustomizeReticle( f20_local0 ) then
			Cac.SelectedWeaponIndex = 0
			local f20_local2 = "cacEditSelect_Primary_Reticle_reticle"
			if f20_local1.storageCategory == "Secondary_Attachment" then
				f20_local2 = "cacEditSelect_Secondary_Reticle_reticle"
			end
			LUI.FlowManager.RequestAddMenu( f20_arg0, f20_local2, true, Cac.GetSelectedControllerIndex(), nil, {
				overrideContext = {
					mode = "CAC"
				}
			} )
			return true
		end
	end
end

function AddReticleHelp( f21_arg0 )
	LUI.ButtonHelperText.AddHelperTextObject( f21_arg0.help, {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = Engine.Localize( "@MENU_CUSTOMIZE_CAPS" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f22_arg0, f22_arg1 )
		return OnPickReticle( f22_arg0, f22_arg1, f21_arg0 )
	end )
end

function OnCacButtonOver( f23_arg0, f23_arg1, f23_arg2 )
	local f23_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CacLoadoutEditorMenu" )
	local f23_local1 = f23_arg2.cacFocusedButton
	f23_arg2.cacFocusedButton = f23_arg0
	if f23_arg1 and f23_arg1.button and f23_local1 and f23_arg0 ~= f23_local1 then
		local f23_local2, f23_local3 = nil
		if f23_arg1.button == "up" then
			f23_local2 = "down"
			f23_local3 = "D"
		elseif f23_arg1.button == "down" then
			f23_local2 = "up"
			f23_local3 = "U"
		elseif f23_arg1.button == "left" then
			f23_local2 = "right"
			f23_local3 = "R"
		elseif f23_arg1.button == "right" then
			f23_local2 = "left"
			f23_local3 = "L"
		end
		if f23_local2 and f23_local3 and f23_arg0.navigation[f23_local2] ~= f23_local1 then
			f23_arg0.navigation[f23_local2] = f23_local1
			f23_local0.buttonNavMap[f23_arg0.properties.cacButtonIndex][f23_local3] = f23_local1.properties.cacButtonIndex
		end
		local f23_local4 = f0_local0( f23_local0.buttonLayout )
		for f23_local9, f23_local10 in pairs( f23_local4[f23_local1.properties.cacButtonIndex] ) do
			f23_local0.buttonNavMap[f23_local1.properties.cacButtonIndex][f23_local9] = f23_local10
			local f23_local8 = nil
			if f23_local9 == "U" then
				f23_local8 = "up"
			elseif f23_local9 == "D" then
				f23_local8 = "down"
			elseif f23_local9 == "L" then
				f23_local8 = "left"
			elseif f23_local9 == "R" then
				f23_local8 = "right"
			end
			if f23_local8 then
				f23_local1.navigation[f23_local8] = f23_arg2.cacButtons[f23_local10]
			end
		end
	end
	AddClearHelp( f23_arg2 )
	local f23_local2 = f23_arg0:getParent()
	if f23_local2.overloaded then
		RemoveFiringRangeHelp( f23_arg2 )
	else
		AddFiringRangeHelp( f23_arg2 )
	end
	if CanCustomizeStreak( f23_local2 ) then
		AddCustomizeHelp( f23_arg2 )
	elseif CanCustomizeWeapon( f23_local2 ) then
		AddCamoHelp( f23_arg2 )
	elseif CanCustomizeReticle( f23_local2 ) then
		AddReticleHelp( f23_arg2 )
	else
		LUI.MenuTemplate.RefreshFriendsWidget( f23_arg2 )
	end
	if f23_local2 and not f23_arg0.disabled then
		f23_local2:dispatchEventToChildren( {
			name = "cac_element_focused",
			dispatchChildren = true,
			overloaded = f23_local2.overloaded
		} )
	end
	if f23_local0.customizeOnBack then
		f23_local0.customizeOnBack = nil
		if not OnCustomize( f23_arg0, f23_arg1, f23_arg2 ) then
			f23_arg2:animateToState( "visible" )
		end
	end
end

function OnCacButtonUp( f24_arg0, f24_arg1, f24_arg2 )
	local f24_local0 = f24_arg0:getParent()
	if f24_local0 then
		f24_local0:dispatchEventToChildren( {
			name = "cac_element_unfocused",
			dispatchChildren = true
		} )
	end
end

function OpenCacEditSelectMenu( f25_arg0, f25_arg1, f25_arg2, f25_arg3, f25_arg4 )
	local f25_local0 = Cac.GetWeaponNameFromLootName( f25_arg2 )
	local f25_local1 = Cac.GetWeaponTypeFromWeapon( f25_arg0, f25_local0 )
	Cac.Weapons[f25_arg1].Selected.weaponType = f25_local1
	Cac.Weapons[f25_arg1].Selected[f25_local1] = f25_local0
	Cac.Weapons[f25_arg1].Selected[f25_local0] = f25_arg2
	Cac.SelectedWeaponIndex = f25_arg3
	LUI.FlowManager.RequestAddMenu( nil, "cacEditSelect_" .. f25_arg1 .. "_" .. f25_local1, true, Cac.GetSelectedControllerIndex(), nil, {
		selectedWeaponIndex = f25_arg3,
		overrideContext = f25_arg4
	} )
end

f0_local2 = function ( f26_arg0, f26_arg1, f26_arg2 )
	assert( f26_arg0.wildcardNeeded, "LUI: WildcardSlotCheck(): property 'wildcardNeeded' is missing on this wildcard-dependent slot." )
	local f26_local0 = true
	local f26_local1 = ".."
	local f26_local2 = Cac.NullWeaponName_Wildcard
	local f26_local3
	if f26_local2 ~= Cac.GetEquippedWeapon( "Wildcard", 0, LUI.CacLayout.ClassLoc ) and f26_local2 ~= Cac.GetEquippedWeapon( "Wildcard", 1, LUI.CacLayout.ClassLoc ) and f26_local2 ~= Cac.GetEquippedWeapon( "Wildcard", 2, LUI.CacLayout.ClassLoc ) then
		f26_local3 = false
	else
		f26_local3 = true
	end
	if not f26_local3 then
		f26_local0 = false
		f26_local1 = Engine.Localize( "@MENU_WILDCARD_REQUIRED_MSG", Cac.GetWeaponName( "Wildcard", f26_arg0.wildcardNeeded ) )
	end
	return f26_local0, f26_local1
end

local f0_local3 = function ( f27_arg0, f27_arg1, f27_arg2 )
	local f27_local0 = Cac.NullWeaponName_Wildcard
	for f27_local1 = 0, 2, 1 do
		if Cac.GetEquippedWeapon( "Wildcard", f27_local1, LUI.CacLayout.ClassLoc ) == f27_local0 then
			Cac.SelectEquippedWeapon( "Wildcard", f27_local1, f27_arg2, LUI.CacLayout.ClassLoc )
			Refresh( f27_arg0 )
			OnCacButtonOver( f27_arg0.cacFocusedButton, nil, f27_arg0 )
			return 
		end
	end
end

local f0_local4 = function ( f28_arg0, f28_arg1, f28_arg2 )
	Cac.SelectEquippedWeapon( "Lethal", f28_arg2, Cac.GetEquippedWeapon( "Lethal", 0, LUI.CacLayout.ClassLoc ), LUI.CacLayout.ClassLoc )
	Refresh( f28_arg0 )
	OnCacButtonOver( f28_arg0.cacFocusedButton, nil, f28_arg0 )
end

function OnCacButtonAction( f29_arg0, f29_arg1 )
	local f29_local0 = f29_arg0:getParent()
	f29_local0 = f29_local0.props
	if f29_local0 ~= nil then
		local f29_local1 = Cac.GetEquippedWeaponCount( LUI.CacLayout.ClassLoc )
		local f29_local2 = Cac.GetMaxEquippedWeaponCount( LUI.CacLayout.ClassLoc )
		if f29_local2 < f29_local1 then
			OnClearItem( f29_arg0, f29_arg1, f29_arg0.properties.parentCacMenu )
			return 
		elseif Cac.NullWeaponNames[f29_local0.weaponCategory] == f29_local0.id and Cac.GetWeaponSlotCount( f29_local0.storageCategory, LUI.CacLayout.ClassLoc ) <= f29_local0.index then
			local f29_local3, f29_local4 = f0_local2( f29_local0, f29_local1, f29_local2 )
			if not f29_local3 then
				LUI.FlowManager.RequestAddMenu( f29_arg0, "popup_mp_cac_warning", true, f29_arg1.controller, false, {
					message_text = f29_local4
				} )
			else
				f0_local3( f29_arg0.properties.parentCacMenu, f29_arg1.controller, f29_local0.wildcardNeeded )
			end
			return 
		end
		local f29_local3 = f29_local0.storageCategory
		local f29_local4 = f29_local0.weaponCategory
		if not Cac.IsWeaponRequired( f29_local4, f29_local0.id, LUI.CacLayout.ClassLoc ) then
			if f29_local3 == "Lethal" and f29_local4 == "Lethal" and f29_local0.index > 0 then
				f0_local4( f29_arg0.properties.parentCacMenu, f29_arg1.controller, f29_local0.index )
			else
				OpenCacEditSelectMenu( f29_local4, f29_local3, f29_local0.id, f29_local0.index, {
					mode = "CAC"
				} )
			end
		end
	end
end

function SetupCacButtons( f30_arg0 )
	local f30_local0 = #f30_arg0.layout.cacElements
	assert( f30_local0 == 23, "Cac button focus chain is done manually. Fix this up in SetupCacbuttons!" )
	local f30_local1, self, f30_local3 = nil
	local f30_local4 = {}
	local f30_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	for f30_local6 = 1, f30_local0, 1 do
		f30_local1 = f30_arg0.layout.cacElements[f30_local6]
		LUI.CacElement.AddRemovalPromptOverlay( f30_local1 )
		self = LUI.UIButton.new( f30_local5 )
		self.id = "cac_element_button_" .. f30_local6
		self.props = f30_local1.props
		self:makeFocusable()
		self:registerEventHandler( "button_over", function ( element, event )
			OnCacButtonOver( element, event, f30_arg0 )
		end )
		self:registerEventHandler( "button_over_disable", function ( element, event )
			OnCacButtonOver( element, event, f30_arg0 )
		end )
		self:registerEventHandler( "button_up", function ( element, event )
			OnCacButtonUp( element, event, f30_arg0 )
		end )
		self:registerEventHandler( "button_action", OnCacButtonAction )
		if self.properties == nil then
			self.properties = {}
		end
		self.properties.parentCacMenu = f30_arg0
		self.properties.cacButtonIndex = f30_local6
		self.properties.disableSound = CoD.SFX.Error
		f30_local3 = LUI.MenuBuilder.BuildRegisteredType( "generic_highlight", {
			depth = CoD.Depths.default
		} )
		f30_local3.id = "cac_element_border_" .. f30_local6
		self:addElement( f30_local3 )
		f30_local1:addElement( self )
		f30_local4[f30_local6] = self
	end
	f30_arg0.cacButtons = f30_local4
	f0_local1( f30_arg0 )
	return f30_local4[1]
end

function OnMenuCreate( f34_arg0, f34_arg1 )
	local f34_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CacLoadoutEditorMenu" )
	local f34_local1 = f34_arg1.userData
	if f34_local1 then
		f34_local1 = f34_arg1.userData.customizeOnBack
	end
	f34_local0.customizeOnBack = f34_local1
	if not f34_local0.customizeOnBack then
		f34_arg0:animateToState( "visible" )
	end
end

function CacLoadoutEditorMenu( f35_arg0, f35_arg1 )
	local f35_local0 = LUI.MenuTemplate.new( f35_arg0, {
		menu_title = Cac.GetCustomClassName( LUI.CacLayout.ClassLoc )
	} )
	f35_local0:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f35_local0:registerAnimationState( "visible", {
		alpha = 1
	} )
	f35_local0:animateToState( "hidden" )
	f35_local0:registerEventHandler( "menu_create", OnMenuCreate )
	f35_local0:registerEventHandler( "gain_focus", OnCacLoadoutEditorGainFocus )
	f35_local0:registerEventHandler( "restore_focus", OnCacLoadoutEditorRestoreFocus )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 60, 0, 0, CoD.AnchorTypes.All ) )
	self.id = "cac_container"
	f35_local0:addElement( self )
	
	local layout = LUI.CacLayout.new( LUI.CacLayout.Styles.Expanded )
	self:addElement( layout )
	f35_local0.layout = layout
	
	f35_local0.defaultFocus = SetupCacButtons( f35_local0 )
	
	local itemCount = LUI.CacItemCount.new()
	f35_local0:addElement( itemCount )
	f35_local0.itemCount = itemCount
	
	LUI.ButtonHelperText.AddHelperTextObject( f35_local0.help, LUI.ButtonHelperText.CommonEvents.addBackButton, function ( f36_arg0, f36_arg1 )
		Cac.ClearEditRemoveWeapon()
		LUI.FlowManager.RequestLeaveMenu( f36_arg0 )
		Engine.Exec( "uploadstats" )
	end )
	Refresh( f35_local0 )
	return f35_local0
end

LUI.MenuBuilder.registerType( "CacLoadoutEditorMenu", CacLoadoutEditorMenu )
function HandlePersistentBackground()
	if Engine.InFrontend() then
		PersistentBackground.Set( PersistentBackground.Variants.CaCBackground )
		PersistentBackground.Show( PersistentBackground.Duration )
	end
end

LUI.FlowManager.RegisterStackPushBehaviour( "CacLoadoutEditorMenu", HandlePersistentBackground )
LUI.FlowManager.RegisterStackResumeBehaviour( "CacLoadoutEditorMenu", HandlePersistentBackground )
LockTable( _M )
