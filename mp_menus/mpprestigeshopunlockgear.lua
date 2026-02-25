local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
CacLoadoutEditorReference = require( "LUI.mp_menus.CacLoadoutEditor" )
RestoreLastFocused = false
LastFocused = 0
function HasPrestigeTokens( f1_arg0, f1_arg1 )
	return Engine.GetPlayerData( CoD.StatsGroup.Ranked, "prestigeShopTokens" ) > 0
end

function DecrementPrestigeToken( f2_arg0, f2_arg1 )
	local f2_local0 = Engine.GetPlayerData( CoD.StatsGroup.Ranked, "prestigeShopTokens" )
	if f2_local0 >= 1 then
		Engine.SetPlayerDataEx( f2_arg1.controller, CoD.StatsGroup.Ranked, "prestigeShopTokens", f2_local0 - 1 )
	end
end

function PerformPermanentUnlock( f3_arg0, f3_arg1, f3_arg2 )
	local f3_local0 = nil
	if f3_arg2 ~= nil and string.len( f3_arg2 ) > 0 then
		f3_local0 = "ch_prPurchase_" .. f3_arg2
		Engine.SetPlayerDataEx( f3_arg1.controller, CoD.StatsGroup.Ranked, "challengeState", f3_local0, 2 )
		Engine.SetPlayerDataEx( f3_arg1.controller, CoD.StatsGroup.Ranked, "challengeProgress", f3_local0, 2 )
		DecrementPrestigeToken( f3_arg0, f3_arg1 )
	end
end

function PrestigeUnlockPurchased( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg0.properties.callback_params.lootName
	if f4_local0 ~= nil then
		PerformPermanentUnlock( f4_arg0, f4_arg1, f4_local0 )
		LUI.FlowManager.RequestRestoreMenu( f4_arg0, "menu_unlock_gear", true, f4_arg1.controller, true )
	end
end

function PrestigeItemSelected( f5_arg0, f5_arg1 )
	LUI.FlowManager.RequestRestoreMenu( f5_arg0, "PrestigeMenu", true, f5_arg1.controller, true )
	LUI.FlowManager.RequestPopupMenu( f5_arg0, "prestige_reset3", true, f5_arg1.controller, false, {
		callback_params = {
			lootName = f5_arg0.properties.callback_params.lootName,
			PerformPermanentUnlock = PerformPermanentUnlock
		}
	} )
end

function PrestigeUnlockRequested( f6_arg0, f6_arg1 )
	local f6_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f6_arg0 )
	if f6_arg0.disabled or f6_arg0.locked then
		return 
	elseif Cac.IsItemPermanentlyUnlocked( f6_arg1.controller, f6_arg0.properties.weaponName ) then
		LUI.FlowManager.RequestPopupMenu( f6_arg0, "show_use_prestige_token_already_unlocked_error_popup", true, f6_arg1.controller, false, data )
		return 
	else
		local f6_local1 = {
			yes_action = PrestigeItemSelected,
			callback_params = {
				button_id = f6_arg0.id,
				lootName = f6_arg0.properties.lootName
			}
		}
		f6_local0.openPopupItem = f6_arg0
		LUI.FlowManager.RequestPopupMenu( f6_arg0, "show_use_prestige_perform_permanent_unlock_popup", true, f6_arg1.controller, false, f6_local1 )
	end
end

function PrestigeUnlockGear_SelectWeapon( f7_arg0, f7_arg1 )
	PrestigeUnlockRequested( f7_arg0, f7_arg1 )
end

function PrestigeUnlockGear_UpdateHandler( f8_arg0, f8_arg1 )
	
end

function PrestigeUnlockGear_CustomizeWeaponSelectMenuCreate( f9_arg0, f9_arg1 )
	if f9_arg0.properties.overrideContext.mode == "PrestigeUnlockGear" then
		local f9_local0 = f9_arg0:getParent()
		f9_local0 = f9_local0:getChildById( "pick12_container" )
		f9_local0:processEvent( {
			name = "close"
		} )
	end
end

function PrestigeUnlockGear_NeedModalInputFix()
	local f10_local0 = Engine.GetLuiRoot()
	local f10_local1 = ""
	if f10_local0 then
		local f10_local2 = LUI.FlowManager.GetTopMenuInfo( f10_local0.flowManager.menuInfoStack, true )
		if string.find( f10_local2.name, "show_use_prestige" ) ~= nil then
			RestoreLastFocused = true
			return true
		end
	end
end

function PrestigeUnlockGear_RestoreLastFocusedFix( f11_arg0, f11_arg1 )
	if RestoreLastFocused then
		RestoreLastFocused = false
		f11_arg0 = LastFocused
	else
		LastFocused = f11_arg0
	end
	return f11_arg0
end

function PrestigeUnlockGear_GetOverrideContext()
	return {
		mode = "PrestigeUnlockGear",
		SelectWeaponAction = PrestigeUnlockGear_SelectWeapon,
		UpdateHandler = PrestigeUnlockGear_UpdateHandler,
		CustomizeWeaponSelectMenuCreate = PrestigeUnlockGear_CustomizeWeaponSelectMenuCreate,
		NeedModalInputFix = PrestigeUnlockGear_NeedModalInputFix,
		RestoreLastFocusedFix = PrestigeUnlockGear_RestoreLastFocusedFix,
		headerText = "LUA_MP_FRONTEND_PRESTIGE_UNLOCK_GEAR_DETAILED",
		GetAllDefinedAndValidWeaponsFilter = Cac.NotPreorderWeapon,
		DisablePreorderWeapons = true
	}
end

function PrimaryButtonAction( f13_arg0, f13_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Primary", "Primary", "iw5_combatknife", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function SecondaryButtonAction( f14_arg0, f14_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Secondary", "Secondary", "iw5_combatknife", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function LethalButtonAction( f15_arg0, f15_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Lethal", "Lethal", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function TacticalButtonAction( f16_arg0, f16_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Tactical", "Tactical", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function WildcardButtonAction( f17_arg0, f17_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Wildcard", "Wildcard", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function Perk1ButtonAction( f18_arg0, f18_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Perk_Slot1", "Perk_Slot1", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function Perk2ButtonAction( f19_arg0, f19_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Perk_Slot2", "Perk_Slot2", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function Perk3ButtonAction( f20_arg0, f20_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Perk_Slot3", "Perk_Slot3", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function StreakButtonAction( f21_arg0, f21_arg1 )
	CacLoadoutEditorReference.OpenCacEditSelectMenu( "Streak", "Streak", "specialty_null", 0, PrestigeUnlockGear_GetOverrideContext() )
end

function menu_unlock_gear( f22_arg0, f22_arg1 )
	local f22_local0 = LUI.MenuTemplate.new( f22_arg0, {
		menu_title = "@LUA_MP_FRONTEND_PRESTIGE_UNLOCK_GEAR_CAPS"
	} )
	LUI.CacLayout.ClassLoc = "customClasses"
	Cac.SetSelectedControllerIndex( f22_arg1.exclusiveController )
	RestoreLastFocused = false
	LastFocused = 0
	f22_local0:AddButton( "@LUA_MENU_PRIMARY", PrimaryButtonAction )
	f22_local0:AddButton( "@LUA_MENU_SECONDARY", SecondaryButtonAction )
	f22_local0:AddButton( "@MENU_EXO_ABILITY", TacticalButtonAction )
	f22_local0:AddButton( "@MENU_EXO_LAUNCHER", LethalButtonAction )
	f22_local0:AddButton( "@LUA_MENU_WILDCARDS", WildcardButtonAction )
	f22_local0:AddButton( "@MPUI_PERK1", Perk1ButtonAction )
	f22_local0:AddButton( "@MPUI_PERK2", Perk2ButtonAction )
	f22_local0:AddButton( "@MPUI_PERK3", Perk3ButtonAction )
	f22_local0:AddButton( "@LUA_MENU_SCORESTREAKS", StreakButtonAction )
	f22_local0:AddBackButton()
	return f22_local0
end

LUI.MenuBuilder.registerType( "menu_unlock_gear", menu_unlock_gear )
LockTable( _M )
