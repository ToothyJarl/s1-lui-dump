local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
function Refresh( f1_arg0 )
	f1_arg0.layout:Refresh( Cac.GetLoadout( LUI.CacLayout.ClassLoc ) )
	f1_arg0.itemCount:Refresh()
	f1_arg0.haveRestrictedClasses = false
	f1_arg0.list:processEvent( {
		name = "refresh_class_name",
		dispatchChildren = true
	} )
	RefreshHelpButtons( f1_arg0 )
end

function RefreshHelpButtons( f2_arg0 )
	local f2_local0 = f2_arg0.properties or {}
	local f2_local1 = f2_arg0.list:getFirstInFocus()
	local f2_local2
	if f2_local1 then
		f2_local2 = f2_local1.properties.isLocked
	else
		f2_local2 = true
	end
	local f2_local3 = f2_local1 and f2_local1.properties.isDlcLocked
	LUI.ButtonHelperText.ClearHelperTextObjects( f2_arg0.help, {
		side = "all"
	} )
	LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, LUI.ButtonHelperText.CommonEvents.addBackButton, goBack )
	if f2_local3 then
		LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
			name = "add_button_helper_text",
			button_ref = "button_action",
			helper_text = Engine.Localize( "@LUA_MENU_STORE" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f3_arg0, f3_arg1 )
			if f2_local1 then
				f2_local1.properties:button_action_func( f3_arg1 )
			end
		end )
	elseif not f2_local2 then
		if not f2_local0.editMatchPresets then
			LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
				name = "add_button_helper_text",
				button_ref = "button_start",
				helper_text = Engine.Localize( "@LUA_MENU_FIRINGRANGE" ),
				side = "right",
				clickable = true,
				priority = -1000
			}, Cac.OnFiringRange )
		end
		LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
			name = "add_button_helper_text",
			button_ref = "button_alt1",
			helper_text = Engine.Localize( "@LUA_MENU_CLEAR_CLASS" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f4_arg0, f4_arg1 )
			LUI.FlowManager.RequestPopupMenu( f2_arg0, "cac_confirm_clear_class_popup", true, f4_arg1.controller, false, {
				callback_params = {
					menu = f2_arg0
				}
			} )
		end )
		LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
			name = "add_button_helper_text",
			button_ref = "button_right_trigger",
			helper_text = Engine.Localize( "@LUA_MENU_PASTE_CLASS" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f5_arg0, f5_arg1 )
			if Cac.HasCopyData() then
				LUI.FlowManager.RequestPopupMenu( f2_arg0, "cac_confirm_paste_class_popup", true, f5_arg1.controller, false, {
					callback_params = {
						menu = f2_arg0
					}
				} )
			end
		end )
		LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
			name = "add_button_helper_text",
			button_ref = "button_left_trigger",
			helper_text = Engine.Localize( "@LUA_MENU_COPY_CLASS" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f6_arg0, f6_arg1 )
			OnCopyClass( f2_arg0 )
			LUI.FlowManager.RequestPopupMenu( f2_arg0, "cac_notify_copy_class_popup", true, f6_arg1.controller, false, data )
		end )
		if IsOnlineMatch() or not f2_local0.editMatchPresets then
			LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
				name = "add_button_helper_text",
				button_ref = "button_alt2",
				helper_text = Engine.Localize( "@LUA_MENU_RENAME_CLASS" ),
				side = "right",
				clickable = true,
				priority = -1000
			}, function ( f7_arg0, f7_arg1 )
				local f7_local0 = Cac.GetCustomClassName( LUI.CacLayout.ClassLoc )
				local f7_local1 = CoD.MaxClassNameLength
				if Engine.IsXB3() then
					f7_local1 = f7_local1 + 1
				end
				Engine.OpenScreenKeyboard( f7_arg1.controller, Engine.Localize( "@LUA_MENU_RENAME_CLASS" ), f7_local0 or "", f7_local1, true, true )
			end )
		end
		if f2_local0.editMatchPresets then
			LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, {
				name = "add_button_helper_text",
				button_ref = "button_select",
				helper_text = Engine.Localize( "@LUA_MENU_TOGGLE_DEFAULT_CAPS" ),
				side = "right",
				clickable = true,
				priority = -1000
			}, function ( f8_arg0, f8_arg1 )
				OnToggleDefault( f2_arg0 )
			end )
		end
		f2_arg0:registerEventHandler( "text_input_complete", function ( element, event )
			if event.text and event.text ~= "" then
				if #event.text > CoD.MaxClassNameLength then
					event.text = string.sub( event.text, 1, CoD.MaxClassNameLength )
					LUI.FlowManager.RequestPopupMenu( element, "generic_confirmation_popup", false, false, false, {
						popup_title = Engine.Localize( "@MENU_WARNING" ),
						message_text = Engine.Localize( "@LUA_MENU_CUSTOM_CLASS_NAME_TOO_LONG", CoD.MaxClassNameLength )
					} )
				end
				Cac.SetCustomClassName( event.text, LUI.CacLayout.ClassLoc )
				Refresh( f2_arg0 )
			end
		end )
		if f2_arg0.haveRestrictedClasses then
			LUI.ButtonHelperText.AddHelperTextObject( f2_arg0.help, LUI.ButtonHelperText.CommonEvents.addRestrictedHelp )
		end
	end
end

Cac.OnFiringRange = function ( f10_arg0 )
	if Engine.GetDvarBool( "virtualLobbyPresentable" ) then
		Engine.CloseScreenKeyboard( Cac.GetSelectedControllerIndex() )
		Cac.SetVirtualLobbyLoadout( Cac.GetSelectedControllerIndex() )
		Cac.NotifyVLClassChange( Cac.GetSelectedControllerIndex(), -1 )
		Lobby.SetFiringRangeController( Cac.GetSelectedControllerIndex() )
		LUI.FlowManager.RequestAddMenu( f10_arg0, "FiringRange" )
	end
	return true
end

function OnClearClass( f11_arg0 )
	Cac.ClearClass( LUI.CacLayout.ClassLoc )
	Refresh( f11_arg0 )
end

function OnCopyClass( f12_arg0 )
	Cac.CopyClass( LUI.CacLayout.ClassLoc )
end

function OnPasteClass( f13_arg0 )
	Cac.PasteClass( LUI.CacLayout.ClassLoc )
	Refresh( f13_arg0 )
end

function OnToggleDefault( f14_arg0 )
	Cac.SetClassInUse( LUI.CacLayout.ClassLoc, f14_arg0.selectedClassIndex, not Cac.IsClassInUse( LUI.CacLayout.ClassLoc, f14_arg0.selectedClassIndex ) )
	Refresh( f14_arg0 )
end

function cac_notify_copy_class_popup()
	return {
		type = "generic_confirmation_popup",
		id = "cac_notify_copy_class_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_COPY_CLASS_MESSAGE_TITLE" ),
			message_text = Engine.Localize( "@LUA_MENU_COPY_CLASS_MESSAGE" ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	}
end

function cac_confirm_paste_class_popup()
	return {
		type = "generic_yesno_popup",
		id = "cac_confirm_paste_class_popup",
		focusable = true,
		states = {
			default = {
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = true
			}
		},
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_PASTE_CLASS_MESSAGE_TITLE" ),
			message_text = Engine.Localize( "@LUA_MENU_PASTE_CLASS_MESSAGE" ),
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" ),
			default_focus_index = 1,
			yes_action = function ( f17_arg0, f17_arg1 )
				OnPasteClass( f17_arg0.properties.callback_params.menu )
			end
			
		}
	}
end

function cac_confirm_clear_class_popup()
	return {
		type = "generic_yesno_popup",
		id = "cac_confirm_clear_class_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CLEAR_CLASS_MESSAGE_TITLE" ),
			message_text = Engine.Localize( "@LUA_MENU_CLEAR_CLASS_MESSAGE" ),
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" ),
			default_focus_index = 1,
			yes_action = function ( f19_arg0, f19_arg1 )
				OnClearClass( f19_arg0.properties.callback_params.menu )
			end
			
		}
	}
end

Cac.NotifyVLClassChange = function ( f20_arg0, f20_arg1 )
	Cac.NotifyVirtualLobby( "classpreview", f20_arg0 + 16 * (f20_arg1 + 1) )
end

function OnClassButtonOver( f21_arg0, f21_arg1, f21_arg2 )
	f21_arg2.selectedClassIndex = f21_arg0.properties.slot
	f21_arg2.focusedButton = f21_arg0
	LUI.CacLayout.ClassLoc = f21_arg0.properties.classLoc
	local f21_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f21_arg0 )
	f21_local0.inAxisClass = f21_arg0.properties.isAxisButton
	if f21_arg0.properties.isDlcLocked then
		f21_arg2.layout:hide()
		f21_arg2.itemCount:hide()
		local f21_local1 = Cac.GetExtendedSlotLootData( Cac.GetSelectedControllerIndex() )
		if f21_local1 then
			f21_arg2.storeWidget:show()
			LUI.LootDetailsPanel.Update( f21_arg2.storeWidget, f21_local1 )
		else
			f21_arg2.storeWidget:hide()
		end
	elseif f21_arg0.properties.isLocked then
		f21_arg2.layout:hide()
		f21_arg2.itemCount:hide()
		f21_arg2.storeWidget:hide()
	else
		f21_arg2.layout:show()
		f21_arg2.itemCount:show()
		f21_arg2.storeWidget:hide()
		Cac.SetSelectedClassIndex( f21_arg2.selectedClassIndex, LUI.CacLayout.ClassLoc )
		if not Cac.IsMatchPresetClass( LUI.CacLayout.ClassLoc ) then
			Cac.NotifyVLClassChange( Cac.GetSelectedControllerIndex(), f21_arg2.selectedClassIndex )
		end
	end
	Refresh( f21_arg2 )
end

function OnClassButtonAction( f22_arg0, f22_arg1 )
	if f22_arg0.properties.isDlcLocked then
		local f22_local0 = LUI.InventoryUtils.GetLootData( nil, nil, {
			Type = LUI.InventoryUtils.UnlockTypes.FEATURE,
			ItemId = Cac.ExtendedLoadoutUnlockRef
		} )
		if f22_local0 and f22_local0.lockStatus == Cac.ItemLockStatus.DlcRequired and f22_local0.dlcRequirement and Dlc.TryOpenStore( Cac.GetSelectedControllerIndex(), f22_local0.dlcRequirement, f22_local0.dlcEarlyAccess ) then
			return 
		end
	elseif not f22_arg0.properties.isLocked then
		local f22_local0 = f22_arg1.replaceTop
		if Cac.HasCopyData() then
			LUI.FlowManager.RequestPopupMenu( f22_arg0, "generic_yesno_popup", true, Cac.GetSelectedControllerIndex(), false, {
				popup_title = Engine.Localize( "@MENU_NOTICE" ),
				message_text = Engine.Localize( "@LUA_MENU_COPY_CLASS_WARNING", Cac.GetCopyDataClassName() ),
				yes_text = Engine.Localize( "@LUA_MENU_CONTINUE" ),
				no_text = Engine.Localize( "@LUA_MENU_CANCEL" ),
				yes_action = function ( f23_arg0, f23_arg1 )
					LUI.FlowManager.RequestAddMenu( f23_arg0, "CacLoadoutEditorMenu", true, Cac.GetSelectedControllerIndex(), f22_local0 )
				end
			} )
		else
			LUI.FlowManager.RequestAddMenu( f22_arg0, "CacLoadoutEditorMenu", true, Cac.GetSelectedControllerIndex(), f22_local0 )
		end
	end
end

function OnEquipToClass( f24_arg0, f24_arg1, f24_arg2, f24_arg3 )
	local f24_local0 = "Wildcard"
	local f24_local1 = Cac.GetWeaponSlotCount( f24_local0, LUI.CacLayout.ClassLoc )
	for f24_local2 = 0, f24_local1 - 1, 1 do
		if Cac.GetEquippedWeapon( f24_local0, f24_local2, LUI.CacLayout.ClassLoc ) == "specialty_wildcard_dualprimaries" then
			if f24_arg3 == "Secondary" then
				Cac.SelectEquippedWeapon( f24_local0, f24_local2, Cac.NullWeaponNames[f24_local0], LUI.CacLayout.ClassLoc )
			end
			if f24_arg3 == "Primary" then
				local f24_local5 = Cac.GetWeaponNameFromLootName( Cac.GetEquippedWeapon( "Secondary", 0, LUI.CacLayout.ClassLoc ) )
				local f24_local6 = Cac.GetWeaponNameFromLootName( f24_arg2 )
				local f24_local7 = Cac.NullWeaponName_Primary
				if f24_local6 ~= f24_local7 and f24_local6 == f24_local5 then
					Cac.SelectEquippedWeapon( "Secondary", 0, f24_local7, LUI.CacLayout.ClassLoc )
				end
			end
		end
	end
	Cac.SelectEquippedWeapon( f24_arg3, 0, f24_arg2, LUI.CacLayout.ClassLoc )
	f24_arg1.replaceTop = true
	OnClassButtonAction( f24_arg0, f24_arg1 )
end

function CacMenuTabPageFlip( f25_arg0, f25_arg1, f25_arg2, f25_arg3 )
	local f25_local0 = f25_arg0.availableClassCount
	local f25_local1 = math.ceil( f25_local0 / f25_arg0.classesPerPage )
	local f25_local2 = f25_arg0.currentPage
	f25_arg0.currentPage = f25_arg2
	if f25_local1 < f25_arg0.currentPage then
		f25_arg0.currentPage = f25_local1
	elseif f25_arg0.currentPage < 1 then
		f25_arg0.currentPage = 1
	end
	if f25_local2 ~= f25_arg0.currentPage or f25_arg3 then
		if f25_local1 > 1 then
			if f25_arg0.currentPage == 1 then
				f25_arg0.tabLeft:animateToState( "disabled", 250 )
			else
				f25_arg0.tabLeft:animateToState( "enabled", 250 )
			end
			if f25_arg0.currentPage == f25_local1 then
				f25_arg0.tabRight:animateToState( "disabled", 250 )
			else
				f25_arg0.tabRight:animateToState( "enabled", 250 )
			end
		end
		if f25_arg0.headerText then
			f25_arg0.headerText:setText( "" .. f25_arg0.currentPage .. "/" .. f25_local1 )
		end
		local f25_local3 = f25_arg0.selectedClassIndex - (f25_local2 - 1) * f25_arg0.classesPerPage
		local f25_local4 = LUI.FlowManager.GetMenuScopedDataFromElement( f25_arg0 )
		if f25_local4.inAxisClass then
			f25_local3 = f25_local3 + f25_arg0.classesPerPage
		end
		local f25_local5 = f25_arg0.list:getChildById( "cac_class_button_" .. f25_local3 )
		if f25_local5 then
			f25_local5:processEvent( {
				name = "lose_focus",
				controller = f25_arg1
			} )
		end
		local f25_local6 = nil
		for f25_local7 = 0, f25_arg0.numClassButtons - 1, 1 do
			local f25_local10 = f25_arg0.list:getChildById( "cac_class_button_" .. f25_local7 )
			local f25_local11 = (f25_arg0.currentPage - 1) * f25_arg0.classesPerPage + f25_local7
			local f25_local12 = f25_local10.properties.isAxisButton
			if f25_local12 or f25_local11 < f25_local0 then
				f25_local10:makeFocusable()
				f25_local10:show()
				if f25_local7 <= f25_local3 then
					f25_local6 = f25_local10
				end
				if not f25_local12 then
					f25_local10.properties.slot = f25_local11
					f25_local10.properties.isLocked = Cac.IsCustomClassLocked( Cac.GetSelectedControllerIndex(), LUI.CacLayout.ClassLoc, f25_local11 )
					f25_local10.properties.isDlcLocked = Cac.IsCustomClassDlcLocked( Cac.GetSelectedControllerIndex(), LUI.CacLayout.ClassLoc, f25_local11 )
					if f25_local10.properties.isLocked then
						f25_local10:processEvent( {
							name = "disable"
						} )
						f25_local10:makeFocusable()
					else
						f25_local10:processEvent( {
							name = "enable"
						} )
					end
				end
			end
			f25_local10:makeNotFocusable()
			f25_local10:hide()
		end
		if f25_local6 then
			f25_local6:processEvent( {
				name = "gain_focus",
				controller = f25_arg1
			} )
		end
	end
end

function CacOnTabLeft( f26_arg0, f26_arg1, f26_arg2 )
	CacMenuTabPageFlip( f26_arg2, f26_arg1.controller, f26_arg2.currentPage - 1 )
end

function CacOnTabRight( f27_arg0, f27_arg1, f27_arg2 )
	CacMenuTabPageFlip( f27_arg2, f27_arg1.controller, f27_arg2.currentPage + 1 )
end

function OnCacGainFocus( f28_arg0, f28_arg1 )
	CacMenuTabPageFlip( f28_arg0, Cac.GetSelectedControllerIndex(), f28_arg0.currentPage, true )
end

function OnCacRestoreFocus( f29_arg0, f29_arg1 )
	local f29_local0 = false
	local f29_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f29_arg0 )
	if f29_local1.inAxisClass then
		LUI.CacLayout.ClassLoc = "defaultClassesTeam1"
		f29_arg0.selectedClassIndex = Cac.GetSelectedClassIndex( LUI.CacLayout.ClassLoc )
	end
	Refresh( f29_arg0 )
	Cac.NotifyVirtualLobby( "weapon_highlighted", "none" )
	f29_arg0.list:processEvent( {
		name = "lose_focus",
		dispatchChildren = true
	} )
	if f29_arg0:getFirstDescendentById( f29_arg1.id ) ~= nil then
		CacMenuTabPageFlip( f29_arg0, Cac.GetSelectedControllerIndex(), f29_arg0.currentPage, true )
		f29_local0 = true
	end
	return f29_local0
end

function goBack( f30_arg0 )
	Cac.ClearCopyData()
	LUI.FlowManager.RequestLeaveMenu( f30_arg0 )
end

function RefreshClassButton( f31_arg0, f31_arg1, f31_arg2 )
	local f31_local0 = "Error"
	if f31_arg0.properties and f31_arg0.properties.slot then
		local f31_local1 = f31_arg0.properties.classLoc
		local f31_local2 = f31_arg0.properties.slot
		f31_local0 = Cac.GetCustomClassName( f31_local1, f31_local2 )
		local f31_local3 = Cac.IsCustomClassRestricted( f31_local1, f31_local2 )
		local f31_local4 = Cac.IsCustomClassDlcLocked( Cac.GetSelectedControllerIndex(), f31_local1, f31_local2 )
		local f31_local5 = Cac.IsCustomClassLocked( Cac.GetSelectedControllerIndex(), f31_local1, f31_local2 )
		f31_arg0:processEvent( {
			name = "update_restricted",
			isRestricted = f31_local3
		} )
		f31_arg0:processEvent( {
			name = "update_dlc_lock",
			isDlcLocked = f31_local4
		} )
		f31_arg0:processEvent( {
			name = "update_lock",
			isLocked = f31_local5 and not f31_local4
		} )
		f31_arg2.haveRestrictedClasses = f31_arg2.haveRestrictedClasses or f31_local3
	end
	f31_arg0:setText( f31_local0 )
end

function AddClassButtons( f32_arg0, f32_arg1, f32_arg2, f32_arg3, f32_arg4, f32_arg5 )
	for f32_local0 = 0, f32_arg2 - 1, 1 do
		LUI.MenuBuilder.BuildAddChild( f32_arg0.list, {
			type = "UIGenericButton",
			id = "cac_class_button_" .. f32_local0 + f32_arg1,
			properties = {
				style = f32_arg3,
				text_align_without_content = LUI.Alignment.Left,
				slot = f32_local0,
				button_over_func = function ( f33_arg0, f33_arg1 )
					OnClassButtonOver( f33_arg0, f33_arg1, f32_arg0 )
				end,
				button_over_disable_func = function ( f34_arg0, f34_arg1 )
					OnClassButtonOver( f34_arg0, f34_arg1, f32_arg0 )
				end,
				button_action_func = f32_arg4,
				use_locking = false,
				classLoc = LUI.CacLayout.ClassLoc,
				isAxisButton = f32_arg5,
				canShowRestricted = true,
				canShowDlcLocked = true,
				allowDisabledAction = true,
				canShowLocked = true
			},
			handlers = {
				button_action_disable = function ( f35_arg0, f35_arg1 )
					f35_arg0.properties:button_action_func( f35_arg1 )
				end,
				refresh_class_name = function ( f36_arg0, f36_arg1 )
					RefreshClassButton( f36_arg0, f36_arg1, f32_arg0 )
				end
			}
		} )
	end
end

HeaderHeight = GenericButtonSettings.Styles.FlatButton.height
function ClassHeader( f37_arg0, f37_arg1, f37_arg2 )
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, f37_arg2, HeaderHeight, CoD.AnchorTypes.TopLeft ) )
	self.id = "header_" .. f37_arg1
	f37_arg0.list:addElement( self )
	self:dispatchEventToChildren( {
		name = "visual_lowlighted"
	} )
	local f37_local1 = CoD.TextSettings.TitleFontMedium
	local f37_local2 = CoD.CreateState( 0, 5, 0, nil, CoD.AnchorTypes.TopLeftRight )
	f37_local2.font = f37_local1.Font
	f37_local2.height = f37_local1.Height
	local f37_local3 = LUI.UIText.new( f37_local2 )
	self:addElement( f37_local3 )
	return self, f37_local3
end

function CacMenu( f38_arg0, f38_arg1 )
	Cac.ClearCopyData()
	local f38_local0 = "@MENU_CREATE_A_CLASS_CAPS"
	local f38_local1 = OnClassButtonAction
	local f38_local2, f38_local3, f38_local4, f38_local5 = nil
	local f38_local6 = 5
	local f38_local7 = false
	local f38_local8 = f38_arg1.equipName
	Cac.ClearEditRemoveWeapon()
	if f38_arg1 then
		if f38_arg1.editMatchPresets then
			f38_local0 = "@LUA_MENU_PRESET_CLASSES_CAPS"
			f38_local2 = "defaultClassesTeam2"
			if IsCurrentGameTypeteamBased() then
				f38_local3 = "defaultClassesTeam1"
				if GetCurrentGameType() == "infect" then
					f38_local4 = Engine.ToUpperCase( Engine.Localize( "@MPUI_ROGUES" ) )
					f38_local5 = Engine.ToUpperCase( Engine.Localize( "@MPUI_MERCS" ) )
				else
					f38_local4 = AAR.GetFactionName( Teams.allies, true )
					f38_local5 = AAR.GetFactionName( Teams.axis, true )
				end
			end
			f38_local6 = Cac.GetCustomClassCount( f38_local2 )
			f38_local7 = true
		end
		if f38_local8 then
			f38_local0 = "@LUA_MENU_CHOOSE_CLASS_EQUIP_CAPS"
			local f38_local9 = f38_arg1.equipName
			local f38_local10 = f38_arg1.equipCategory
			f38_local1 = function ( f39_arg0, f39_arg1 )
				OnEquipToClass( f39_arg0, f39_arg1, f38_local9, f38_local10 )
			end
			
			f38_arg1.equipCategory = nil
			f38_arg1.equipName = nil
		end
	end
	if f38_local2 then
		LUI.CacLayout.ClassLoc = f38_local2
	else
		LUI.CacLayout.ClassLoc = Cac.GetCustomClassLoc()
	end
	local f38_local9 = GenericButtonSettings.Styles.FlatButton
	local f38_local10 = Cac.GetCustomClassCount( LUI.CacLayout.ClassLoc )
	local f38_local11 = f38_local6 * f38_local9.height + HeaderHeight
	local f38_local12 = CoD.DesignGridHelper( 5, 1 )
	local f38_local13 = LUI.MenuTemplate.new( f38_arg0, {
		menu_title = Engine.Localize( f38_local0 ),
		menu_title_width = CoD.DesignGridHelper( 8, 1 ),
		menu_width = f38_local12,
		menu_height = f38_local11,
		do_not_add_friends_helper = true
	} )
	if f38_local8 then
		LUI.MPNewItemsList.AddEquipHelp( f38_local13 )
	end
	f38_local13:registerEventHandler( "gain_focus", OnCacGainFocus )
	f38_local13:registerEventHandler( "restore_focus", OnCacRestoreFocus )
	if not f38_local7 then
		f38_local13:registerEventHandler( "menu_close", Cac.PlayerJoinedEvent )
	end
	f38_local13.availableClassCount = f38_local10
	f38_local13.classesPerPage = f38_local6
	f38_local13.numClassButtons = f38_local6
	f38_local13.selectedClassIndex = Cac.GetSelectedClassIndex( LUI.CacLayout.ClassLoc )
	f38_local13.currentPage = math.ceil( (f38_local13.selectedClassIndex + 1) / f38_local6 )
	local self = LUI.UIElement.new( CoD.CreateState( CoD.DesignGridHelper( 6, 1 ), 60, 0, 0, CoD.AnchorTypes.All ) )
	self.id = "cac_container"
	f38_local13:addElement( self )
	
	local layout = LUI.CacLayout.new( nil, nil, true )
	layout:disableTreeFocus()
	self:addElement( layout )
	f38_local13.layout = layout
	
	local f38_local16, f38_local17 = ClassHeader( f38_local13, 1, f38_local12 )
	f38_local13.headerText = f38_local17
	local f38_local18 = function ( f40_arg0, f40_arg1 )
		CacOnTabLeft( f40_arg0, f40_arg1, f38_local13 )
	end
	
	local f38_local19 = function ( f41_arg0, f41_arg1 )
		CacOnTabRight( f41_arg0, f41_arg1, f38_local13 )
	end
	
	local f38_local20 = 0
	if Engine.IsCurrentGen() then
		f38_local20 = 3
	end
	local tabLeft = LUI.NavBumpers.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 8,
		top = 2 + f38_local20,
		right = -8,
		bottom = -2 - f38_local20
	}, f38_local18, f38_local19, true )
	f38_local16:addElement( tabLeft )
	f38_local13.tabLeft = tabLeft.tabLeft
	
	f38_local13.tabRight = tabLeft.tabRight
	AddClassButtons( f38_local13, 0, f38_local6, f38_local9, f38_local1, false )
	if f38_local3 ~= nil then
		f38_local13.headerText:setText( f38_local4 )
		f38_local13.headerText = nil
		f38_local13:AddSpacing( 40 + f38_local9.height * (6 - f38_local6) )
		local itemCount, storeWidget = ClassHeader( f38_local13, 2, f38_local12 )
		storeWidget:setText( f38_local5 )
		LUI.CacLayout.ClassLoc = f38_local3
		local f38_local24 = Cac.GetCustomClassCount( f38_local3 )
		AddClassButtons( f38_local13, f38_local6, f38_local24, f38_local9, f38_local1, true )
		f38_local13.numClassButtons = f38_local13.numClassButtons + f38_local24
	end
	local f38_local25 = AAR
	if f38_local25 then
		f38_local25 = AAR.HasPlayedAMatch
	end
	if not f38_local7 and (f38_local25 or Engine.GetDvarBool( "marketing_autorefresh" )) then
		f38_local13:AddMarketingPanel( LUI.MarketingLocation.CaC, f38_arg1.exclusiveController, GenericButtonSettings.Styles.FlatButton.height * 16 - f38_local11, f38_local12 )
	end
	local itemCount = LUI.CacItemCount.new()
	f38_local13:addElement( itemCount )
	f38_local13.itemCount = itemCount
	
	local storeWidget = LUI.LootDetailsPanel.new( 60, CoD.DesignGridHelper( 6, 1 ), 436, 318, LUI.LootDetailsPanel.Style.CamoPanel )
	storeWidget.id = "storeWidget"
	f38_local13:addElement( storeWidget )
	f38_local13.storeWidget = storeWidget
	
	storeWidget:hide()
	return f38_local13
end

LUI.MenuBuilder.registerType( "CacMenu", CacMenu )
LUI.MenuBuilder.registerPopupDef( "cac_notify_copy_class_popup", cac_notify_copy_class_popup )
LUI.MenuBuilder.registerPopupDef( "cac_confirm_paste_class_popup", cac_confirm_paste_class_popup )
LUI.MenuBuilder.registerPopupDef( "cac_confirm_clear_class_popup", cac_confirm_clear_class_popup )
VLobby.InitMenuMode( "CacMenu", VirtualLobbyModes.LUI_MODE_CAC, PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "CacMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.CaCBackground ) )
LockTable( _M )
