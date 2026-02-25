local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
function OnClassButtonOver( f1_arg0, f1_arg1 )
	local f1_local0 = nil
	if f1_arg0.currentListData then
		local f1_local1 = f1_arg0.currentListData.classLoc
		LUI.CacLayout.ClassLoc = f1_local1
		Cac.SetSelectedClassIndex( f1_arg0.currentListData.customClassSlot, f1_local1 )
		if GameX.IsPracticeRound() then
			f1_local0 = Cac.GetPracticeRoundRandomClassLoadout( f1_arg0.currentListData.controllerIndex, f1_arg0.currentListData.classSelectIndex )
		else
			f1_local0 = Cac.GetLoadout( f1_arg0.currentListData.classLoc, f1_arg0.currentListData.customClassSlot )
		end
		f1_arg0:dispatchEventToParent( {
			name = "refresh_loadout",
			loadout = f1_local0
		} )
	end
end

function OnClassButtonAction( f2_arg0, f2_arg1 )
	if f2_arg0.currentListData then
		Engine.NotifyServer( "class_select", f2_arg0.currentListData.classSelectIndex )
		local f2_local0 = MBh.EmitEventToRoot( "toggle_pause_off" )
		f2_local0( f2_arg0 )
		LUI.FlowManager.RequestCloseAllMenus( f2_arg0 )
	end
end

function OnClassButtonRefresh( f3_arg0, f3_arg1 )
	local f3_local0 = ""
	local f3_local1 = false
	if GameX.IsPracticeRound() then
		f3_local0 = Cac.GetPracticeRoundRandomClassName( f3_arg0.currentListData.controllerIndex, f3_arg0.currentListData.classSelectIndex )
	else
		f3_local0 = Cac.GetCustomClassName( f3_arg0.currentListData.classLoc, f3_arg0.currentListData.customClassSlot )
	end
	if f3_arg0.currentListData.isCustomClass then
		f3_local1 = Cac.IsCustomClassRestricted( f3_arg0.currentListData.classLoc, f3_arg0.currentListData.customClassSlot )
	end
	f3_arg0:setText( f3_local0 )
	f3_arg0:processEvent( {
		name = "update_restricted",
		isRestricted = f3_local1
	} )
	f3_arg0:processEvent( {
		name = "refresh_disabled"
	} )
end

function IsClassButtonDisabled( f4_arg0, f4_arg1 )
	if GameX.IsPracticeRound() then
		return false
	elseif f4_arg0.currentListData then
		if f4_arg0.currentListData.isDefaultClass then
			return Cac.IsDefaultClassLocked( f4_arg0.currentListData.controllerIndex, f4_arg0.currentListData.customClassSlot )
		else
			local f4_local0 = f4_arg0.currentListData.classLoc
			if Cac.IsCustomClassLocked( f4_arg0.currentListData.controllerIndex, f4_local0, f4_arg0.currentListData.customClassSlot ) then
				return true
			else
				return Cac.IsCustomClassRestricted( f4_local0, f4_arg0.currentListData.customClassSlot )
			end
		end
	else
		return true
	end
end

function OnCacRestoreFocus( f5_arg0, f5_arg1 )
	local f5_local0 = false
	local f5_local1 = f5_arg0:getFirstDescendentById( f5_arg1.id )
	if f5_local1 ~= nil then
		f5_local1:processEvent( {
			name = "gain_focus"
		} )
		OnClassButtonOver( f5_local1, nil )
		f5_local0 = true
	end
	return f5_local0
end

function class_select_dataProvider( f6_arg0, f6_arg1 )
	local f6_local0 = {}
	local f6_local1 = Cac.GetCustomClassLoc()
	local f6_local2 = Game.GetOmnvar( "ui_loadout_selected" )
	LUI.CacLayout.ClassLoc = f6_local1
	Cac.SetSelectedControllerIndex( f6_arg0.exclusiveController )
	if GameX.IsPracticeRound() then
		local f6_local3 = Cac.GetPracticeRoundRandomClassChoiceCount()
		for f6_local4 = 0, f6_local3 - 1, 1 do
			f6_local0[#f6_local0 + 1] = {
				isCustomClass = false,
				classSelectIndex = f6_local4,
				listDefaultFocus = f6_local2 == f6_local4,
				customClassSlot = f6_local4,
				classLoc = f6_local1,
				controllerIndex = f6_arg0.exclusiveController
			}
		end
	else
		local f6_local3 = Cac.GetCustomClassCount( f6_local1 )
		for f6_local4 = 0, f6_local3 - 1, 1 do
			local f6_local7 = Cac.GenerateCustomClassIndex( f6_local4, f6_local1, f6_local3 )
			f6_local0[#f6_local0 + 1] = {
				isCustomClass = true,
				classSelectIndex = f6_local7,
				listDefaultFocus = f6_local2 == f6_local7,
				customClassSlot = f6_local4,
				classLoc = f6_local1,
				controllerIndex = f6_arg0.exclusiveController
			}
		end
		local f6_local4 = Cac.GetDefaultClassCount()
		local f6_local5 = "defaultClassesTeam" .. Game.GetPlayerTeam()
		if f6_local5 == "defaultClassesTeam0" then
			f6_local5 = "defaultClassesTeam2"
		end
		for f6_local6 = 0, f6_local4 - 1, 1 do
			local f6_local9 = Cac.GenerateDefaultClassIndex( f6_local6, f6_local5, f6_local4 )
			f6_local0[#f6_local0 + 1] = {
				isCustomClass = false,
				classSelectIndex = f6_local9,
				listDefaultFocus = f6_local2 == f6_local9,
				customClassSlot = f6_local6,
				classLoc = f6_local5,
				controllerIndex = f6_arg0.exclusiveController,
				isDefaultClass = true
			}
		end
	end
	return f6_local0
end

function class_select_childBuilder( f7_arg0, f7_arg1, f7_arg2 )
	if not f7_arg2 then
		f7_arg2 = {}
	end
	return {
		type = "UIGenericButton",
		id = "cac_class_button_" .. f7_arg1 .. "_" .. (f7_arg2.controllerIndex or f7_arg0.exclusiveController),
		disabledFunc = IsClassButtonDisabled,
		listDefaultFocus = f7_arg2.listDefaultFocus,
		states = {
			default = {
				alpha = 0
			},
			visible = {
				alpha = 1
			}
		},
		properties = {
			style = GenericButtonSettings.Styles.FlatButton,
			text_align_without_content = LUI.Alignment.Left,
			button_over_func = OnClassButtonOver,
			button_over_disable_func = OnClassButtonOver,
			button_action_func = OnClassButtonAction,
			use_locking = false,
			canShowRestricted = true
		},
		handlers = {
			hide_renderer = MBh.AnimateToState( "default" ),
			unhide_renderer = MBh.AnimateToState( "visible" ),
			refresh_list_data = OnClassButtonRefresh
		}
	}
end

function class_select_main( f8_arg0, f8_arg1 )
	Cac.EnableMenuCache()
	local f8_local0 = LUI.MenuTemplate.new
	local f8_local1 = f8_arg0
	local f8_local2 = {
		menu_title = "@LUA_MENU_CHOOSE_CLASS_CAPS",
		menu_height = 548,
		fixedRendererDataProvider = class_select_dataProvider,
		fixedRendererChildBuilder = class_select_childBuilder,
		exclusiveController = f8_arg1.exclusiveController,
		scrollInSplitscreen = true
	}
	local self = Engine.IsConsoleGame()
	if not self then
		self = Engine.IsGamepadEnabled()
	end
	f8_local2.allowPagedScrolling = self
	f8_local0 = f8_local0( f8_local1, f8_local2 )
	f8_local0.list:registerEventHandler( "refresh_loadout", function ( element, event )
		local f9_local0 = element:getParent()
		if f9_local0 and f9_local0.layout then
			f9_local0.layout:Refresh( event.loadout )
			f9_local0.layout:show()
		end
	end )
	f8_local0:registerEventHandler( "restore_focus", OnCacRestoreFocus )
	f8_local1 = Engine.UsingSplitscreenUpscaling()
	f8_local2 = CoD.CreateState( CoD.DesignGridHelper( 6.5 ), 60, 0, 0, CoD.AnchorTypes.All )
	if f8_local1 then
		f8_local2 = CoD.CreateState( -CoD.DesignGridHelper( 27 ), 60, 0, 0, CoD.AnchorTypes.TopRight )
	end
	self = LUI.UIElement.new( f8_local2 )
	self.id = "cac_container"
	f8_local0:addElement( self )
	local f8_local4 = LUI.CacLayout.Styles.Default
	if f8_local1 then
		f8_local4 = LUI.CacLayout.Styles.Splitscreen
	end
	local layout = LUI.CacLayout.new( f8_local4, true, true )
	layout:disableTreeFocus()
	self:addElement( layout )
	f8_local0.layout = layout
	
	LUI.ButtonHelperText.AddHelperTextObject( f8_local0.help, LUI.ButtonHelperText.CommonEvents.addBackButton, MBh.LeaveMenu() )
	LUI.ButtonHelperText.AddHelperTextObject( f8_local0.help, LUI.ButtonHelperText.CommonEvents.addSelectButton )
	if f8_local0.list.allowPagedScrolling then
		LUI.ButtonHelperText.AddHelperTextObject( f8_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_dpad_left",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_UP" ),
			side = "right",
			clickable = true,
			priority = -1000
		} )
		LUI.ButtonHelperText.AddHelperTextObject( f8_local0.help, {
			name = "add_button_helper_text",
			button_ref = "button_dpad_right",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_DOWN" ),
			side = "right",
			clickable = true,
			priority = -1000
		} )
	end
	if not GameX.IsPracticeRound() then
		LUI.ButtonHelperText.AddHelperTextObject( f8_local0.help, LUI.ButtonHelperText.CommonEvents.addRestrictedHelp )
	end
	local f8_local6 = 15
	if GameX.IsPracticeRound() or Engine.UsingSplitscreenUpscaling() then
		f8_local6 = 7
	end
	ListPaging.InitVirtualizedList( f8_local0.list, f8_local6, 8, nil, nil, {
		left_offset = DesignGridDims.horz_gutter
	} )
	f8_local0.list:processEvent( {
		name = "data_provider_refresh",
		controller = f8_arg1.exclusiveController
	} )
	f8_local0:clearSavedState()
	Cac.DisableMenuCache()
	return f8_local0
end

LUI.MenuBuilder.registerType( "class_select_main", class_select_main )
LUI.FlowManager.RegisterStackPushBehaviour( "class_select_main", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "class_select_main", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LockTable( _M )
