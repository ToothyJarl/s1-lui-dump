MatchRules.OpenSelectionMenu = function ( f1_arg0, f1_arg1 )
	if Engine.UserIsGuest( f1_arg0 ) or not Engine.IsUserSignedIn( f1_arg0 ) then
		LUI.FlowManager.RequestPopupMenu( self, "recipe_save_failed_no_guests_popup", false, f1_arg0, false )
	elseif not Engine.HasSaveDevice( f1_arg0 ) then
		if Engine.IsXbox360() then
			Engine.ForceSelectSaveDevice( f1_arg0 )
		else
			LUI.FlowManager.RequestPopupMenu( self, "recipe_save_failed_no_device_popup", false, f1_arg0, false )
		end
	else
		Engine.ExecNow( "incnosplitscreencontrol menu_RECIPE_SELECT" )
		LUI.FlowManager.RequestAddMenu( self, "savedmode_select_main", true, f1_arg0, false, f1_arg1 )
	end
end

local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
MaxRecipeNameLen = 18
function ModeButtonFeeder( f2_arg0 )
	local f2_local0 = {}
	local f2_local1 = MatchRules.GetSavedModeMax()
	local f2_local2 = Engine.Localize( "@MPUI_EMPTY" )
	for f2_local3 = 0, f2_local1 - 1, 1 do
		local f2_local6 = f2_local3
		local f2_local7 = MatchRules.GetMetaData( f2_arg0.savedMode, f2_local6, "name" )
		local f2_local8
		if f2_local7 ~= nil and f2_local7 ~= "" then
			f2_local8 = false
		else
			f2_local8 = true
		end
		local f2_local9 = false
		if f2_local8 then
			f2_local7 = f2_local2
		end
		f2_local9 = f2_local8
		if f2_arg0.savedMode == "save" and f2_arg0.menuAction == "save" then
			f2_local9 = false
		end
		f2_local0[#f2_local0 + 1] = {
			type = "UIGenericButton",
			id = "savedmode_" .. f2_local6,
			disabled = f2_local9,
			properties = {
				button_text = f2_local7,
				button_over_func = function ( f3_arg0, f3_arg1 )
					f3_arg0:dispatchEventToRoot( {
						name = "update_selection",
						savedMode = f2_arg0.savedMode,
						idx = f2_local6,
						showVaultText = true,
						controller = f3_arg1.controller
					} )
				end,
				button_action_func = function ( f4_arg0, f4_arg1 )
					f4_arg0:dispatchEventToRoot( {
						name = "select_mode",
						savedMode = f2_arg0.savedMode,
						idx = f2_local6,
						menuAction = f2_arg0.menuAction,
						controller = f4_arg1.controller
					} )
				end,
				button_over_disable_func = function ( f5_arg0, f5_arg1 )
					f5_arg0:dispatchEventToRoot( {
						name = "update_selection",
						savedMode = f2_arg0.savedMode,
						idx = -1,
						showVaultText = false,
						controller = f5_arg1.controller
					} )
				end
			}
		}
	end
	return f2_local0
end

function RenameModeItem( f6_arg0, f6_arg1 )
	local f6_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f6_arg0 )
	local f6_local1 = MatchRules.GetMetaData( "save", f6_local0.index, "name" ) or ""
	local f6_local2
	if f6_local1 ~= nil and f6_local1 ~= "" then
		f6_local2 = false
	else
		f6_local2 = true
	end
	if not f6_local2 then
		f6_local0.rename = true
		Engine.OpenScreenKeyboard( f6_arg1.controller, Engine.Localize( "@LUA_MENU_EDIT_MODE_NAME_CAPS" ), f6_local1, MaxRecipeNameLen, true, false )
	end
end

function SaveModeItem( f7_arg0, f7_arg1 )
	if MatchRules.SaveDataToPlayer( f7_arg1 ) then
		Engine.OpenScreenKeyboard( f7_arg0, Engine.Localize( "@LUA_MENU_EDIT_MODE_NAME_CAPS" ), MatchRules.GetMetaData( "save", f7_arg1, "name" ) or "", MaxRecipeNameLen, true, false )
	end
end

function savedmode_confirm_overwrite_popup()
	return {
		type = "generic_yesno_popup",
		id = "mode_select_confirm_overwrite_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_ONLINEVAULT_CONFIRM_OVERWRITE" ),
			message_text = Engine.Localize( "@MENU_OVERWRITE_EXISTING_FILE" ),
			callback_params = {
				saveToSlot = -1
			},
			yes_action = function ( f9_arg0, f9_arg1 )
				SaveModeItem( f9_arg1.controller, f9_arg0.properties.callback_params.saveToSlot )
			end
			
		}
	}
end

function SelectMode( f10_arg0, f10_arg1 )
	local f10_local0 = MatchRules.GetData( "gametype" )
	local f10_local1 = f10_arg1.idx
	if f10_arg1.savedMode == "save" then
		if f10_arg1.menuAction == "save" then
			local f10_local2 = MatchRules.GetMetaData( f10_arg1.savedMode, f10_local1, "name" )
			local f10_local3
			if f10_local2 ~= nil and f10_local2 ~= "" then
				f10_local3 = false
			else
				f10_local3 = true
			end
			if f10_local3 then
				SaveModeItem( f10_arg1.controller, f10_local1 )
			else
				LUI.FlowManager.RequestPopupMenu( f10_arg0, "savedmode_confirm_overwrite_popup", true, f10_arg1.controller, false, {
					callback_params = {
						saveToSlot = f10_local1
					}
				} )
			end
			return 
		elseif f10_arg1.menuAction == "load" then
			MatchRules.LoadDataFromPlayer( f10_local1 )
		end
	elseif f10_arg1.savedMode == "history" then
		MatchRules.LoadDataFromHistory( f10_local1 )
	end
	FixTeamLimitsAndDifficultiesIfNecessary( f10_local0, MatchRules.GetData( "gametype" ) )
	local f10_local3 = MatchRules.GetData( "mlgVersion" ) ~= ""
	if f10_local3 ~= MLG.AreMLGRulesEnabled() then
		MLG.SetMLGRulesEnabled( f10_local3, true )
	end
	LUI.FlowManager.RequestRestoreMenu( f10_arg0, "gamesetup_menu_main", true, f10_arg1.controller, true )
end

function UpdateSelection( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg1.idx
	local f11_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f11_arg0 )
	f11_local1.mode = f11_arg1.savedMode
	f11_local1.index = f11_local0
	f11_local1.rename = false
	f11_arg0:dispatchEventToChildren( {
		name = "mode_details_update",
		idx = f11_local0
	} )
end

function OnCreate( f12_arg0, f12_arg1 )
	f12_arg0:clearSavedState()
	if f12_arg0.properties.savedMode == "save" and f12_arg0.properties.menuAction == "save" then
		f12_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_alt1",
			helper_text = Engine.Localize( "@MENU_RENAME_CAPS" ),
			side = "right",
			clickable = true,
			priority = -1000,
			func = RenameModeItem
		} )
	end
	local f12_local0 = LUI.ButtonHelperText.CommonEvents.addBackButton
	f12_local0.immediate = true
	f12_arg0:dispatchEventToRoot( f12_local0 )
end

function OnTextInputComplete( f13_arg0, f13_arg1 )
	local f13_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f13_arg0 )
	local f13_local1 = f13_local0.index
	local f13_local2 = f13_arg1.text
	if f13_local2 and f13_local2 ~= "" then
		if #f13_local2 > MaxRecipeNameLen then
			f13_local2 = string.sub( f13_local2, 1, MaxRecipeNameLen )
		end
		if f13_local0.rename then
			MatchRules.LoadDataFromPlayer( f13_local1 )
		end
		MatchRules.SetData( "recipeName", f13_local2 )
		MatchRules.SaveDataToPlayer( f13_local1 )
	end
	LUI.FlowManager.RequestLeaveMenuByName( "savedmode_select_main" )
	f13_local0.rename = false
end

function SavedModeDetailsWindowUpdate( f14_arg0, f14_arg1 )
	local f14_local0 = "default"
	if f14_arg1 >= 0 then
		local f14_local1 = f14_arg0.modesData[f14_arg1 + 1]
		if f14_local1.gameType ~= nil and f14_local1.gameType ~= "" then
			f14_arg0.title:processEvent( {
				name = "update_title",
				title_text = Engine.ToUpperCase( f14_local1.gameType )
			} )
			f14_arg0.timeInfo:setText( Engine.Localize( "@LUA_MENU_DATE_CREATED", f14_local1.timeStamp or "" ) )
			f14_local0 = "visible"
		end
	end
	f14_arg0:animateToState( f14_local0 )
end

function SavedModeDetailsWindow( menu, controller )
	local self = LUI.UIVerticalList.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = GenericMenuDims.menu_top,
		bottom = 0,
		left = GenericMenuDims.menu_right_standard + 120,
		width = 360,
		alignment = LUI.Alignment.Top,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	self.title = LUI.MenuBuilder.BuildAddChild( self, {
		type = "generic_menu_titlebar",
		properties = {
			title_bar_text = ""
		}
	}, true )
	self.timeInfo = LUI.MenuBuilder.BuildAddChild( self, {
		type = "UIGenericButton",
		focusable = false,
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			button_text = "",
			text_align_without_content = LUI.Alignment.Left
		}
	}, true )
	local f15_local1 = {}
	local f15_local2 = MatchRules.GetSavedModeMax()
	for f15_local3 = 0, f15_local2 - 1, 1 do
		local f15_local6 = MatchRules.GetMetaData( controller.savedMode, f15_local3, "gametype" )
		local f15_local7 = ""
		local f15_local8 = MatchRules.GetMetaData( controller.savedMode, f15_local3, "timestamp" )
		if f15_local8 ~= nil and f15_local8 ~= "" then
			f15_local7 = Engine.GetFormattedDateTime( f15_local8, true )
		end
		f15_local1[f15_local3 + 1] = {
			gameType = f15_local6,
			timeStamp = f15_local7
		}
	end
	self.modesData = f15_local1
	self:registerEventHandler( "mode_details_update", function ( element, event )
		SavedModeDetailsWindowUpdate( element, event.idx )
	end )
	return self
end

function savedmode_select_main()
	return {
		type = "UIElement",
		id = "savedmode_select_root",
		properties = {
			menu_title = Engine.Localize( "@LUA_MENU_RECENT_MODES" ),
			savedMode = "history",
			menuAction = "load"
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			}
		},
		handlers = {
			menu_create = OnCreate,
			select_mode = SelectMode,
			update_selection = UpdateSelection,
			text_input_complete = OnTextInputComplete
		},
		children = {
			{
				type = "generic_menu_title",
				id = "savedmode_select_title_text_id",
				properties = {
					menu_title = MBh.Property( "menu_title" )
				}
			},
			{
				type = "UIVerticalList",
				id = "savedmode_select_modelist_id",
				focusable = true,
				states = {
					default = {
						alignment = LUI.Alignment.Top,
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = GenericMenuDims.menu_left,
						right = GenericMenuDims.menu_right_standard + 8,
						top = GenericMenuDims.menu_top,
						bottom = GenericMenuDims.menu_bottom
					}
				},
				properties = {
					savedMode = MBh.Property( "savedMode" ),
					menuAction = MBh.Property( "menuAction" )
				},
				childrenFeeder = ModeButtonFeeder
			},
			{
				type = "SavedModeDetailsWindow",
				id = "SavedModeDetailsWindow_id"
			},
			{
				type = "UIBindButton",
				id = "savedmode_bind_buttons",
				handlers = {
					button_secondary = MBh.LeaveMenu()
				}
			},
			{
				type = "button_helper_text_main",
				id = "savedmode_button_helper_text_id"
			},
			{
				type = "online_friends_widget",
				id = "online_friends_widget_id"
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "savedmode_select_main", savedmode_select_main )
LUI.MenuBuilder.registerType( "SavedModeDetailsWindow", SavedModeDetailsWindow )
LUI.MenuBuilder.registerDef( "savedmode_confirm_overwrite_popup", savedmode_confirm_overwrite_popup )
LUI.FlowManager.RegisterStackPushBehaviour( "savedmode_select_main", function ()
	MatchRules.ClearMetaDataCache()
end )
LUI.FlowManager.RegisterStackPopBehaviour( "savedmode_select_main", function ()
	Engine.ExecNow( "decnosplitscreencontrol menu_RECIPE_SELECT" )
end )
LockTable( _M )
