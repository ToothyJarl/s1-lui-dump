local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function ChooseRecentModeMenu( f1_arg0, f1_arg1 )
	MatchRules.OpenSelectionMenu( f1_arg1.controller, {
		savedMode = "history",
		menu_title = Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_RECENT_MODES" ) )
	} )
end

function ChooseMyModeMenu( f2_arg0, f2_arg1 )
	MatchRules.OpenSelectionMenu( f2_arg1.controller, {
		savedMode = "save",
		menuAction = "load",
		menu_title = Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_MY_MODES" ) )
	} )
end

function CountModesForCategory( f3_arg0 )
	local f3_local0 = Cac.GetGameModeList( f3_arg0 )
	local f3_local1 = 0
	for f3_local5, f3_local6 in ipairs( f3_local0 ) do
		if true then
			f3_local1 = f3_local1 + 1
		end
	end
	return f3_local1
end

function AddModesCategoryButton( f4_arg0, f4_arg1 )
	if CountModesForCategory( f4_arg1 ) < 1 then
		return 
	end
	local f4_local0 = Cac.GameModes.Data[f4_arg1].Label
	local f4_local1 = f4_local0
	if f4_arg1 ~= Cac.GameModes.Group.Esports then
		f4_local1 = Engine.ToUpperCase( f4_local1 )
	end
	local f4_local2 = {
		requestedGameMode = f4_arg1,
		menu_title = f4_local1
	}
	f4_arg0[#f4_arg0 + 1] = {
		type = "UIGenericButton",
		id = "modes_button_" .. f4_arg1,
		properties = {
			button_text = f4_local0,
			button_action_func = function ( f5_arg0, f5_arg1 )
				LUI.FlowManager.RequestAddMenu( f5_arg0, "settings_recipe_choosetype", true, f5_arg1.controller, false, f4_local2 )
			end
		}
	}
end

function GameModeFeeder( f6_arg0 )
	local f6_local0 = {}
	AddModesCategoryButton( f6_local0, Cac.GameModes.Group.Standard )
	AddModesCategoryButton( f6_local0, Cac.GameModes.Group.Party )
	AddModesCategoryButton( f6_local0, Cac.GameModes.Group.Esports )
	AddModesCategoryButton( f6_local0, Cac.GameModes.Group.Classic )
	f6_local0[#f6_local0 + 1] = {
		type = "UIGenericButton",
		id = "recent_modes_id",
		properties = {
			button_text = Engine.Localize( "@LUA_MENU_RECENT_MODES" ),
			button_action_func = ChooseRecentModeMenu
		}
	}
	f6_local0[#f6_local0 + 1] = {
		type = "UIGenericButton",
		id = "my_modes_id",
		properties = {
			button_text = Engine.Localize( "@LUA_MENU_MY_MODES" ),
			button_action_func = ChooseMyModeMenu
		}
	}
	return f6_local0
end

function OnMenuCreate( f7_arg0, f7_arg1 )
	f7_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

function popup_recipesetup_modes()
	return {
		type = "UIElement",
		id = "popup_recipesetup_modes_root",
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
			menu_create = OnMenuCreate
		},
		properties = {},
		children = {
			{
				type = "generic_menu_title",
				id = "popup_recipesetup_modes_title_text_id",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_MODE_CAPS" )
				}
			},
			{
				type = "UIVerticalList",
				id = "popup_recipesetup_modes_vlist_id",
				childrenFeeder = GameModeFeeder,
				focusable = true,
				states = {
					default = {
						alignment = LUI.Alignment.Top,
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = GenericMenuDims.menu_left,
						right = GenericMenuDims.menu_right_standard,
						top = GenericMenuDims.menu_top,
						bottom = GenericMenuDims.menu_bottom
					}
				}
			},
			{
				type = "generic_back_button"
			},
			{
				type = "button_helper_text_main",
				id = "button_helper_text_id"
			},
			{
				type = "online_friends_widget",
				id = "online_friends_widget_id"
			}
		}
	}
end

function popup_recipesetup_modes_vlist()
	return {
		type = "UIVerticalList",
		states = {
			default = {
				alignment = LUI.Alignment.Top,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = GenericMenuDims.menu_left,
				right = GenericMenuDims.menu_right_standard,
				top = GenericMenuDims.menu_top,
				bottom = GenericMenuDims.menu_bottom
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "popup_recipesetup_modes", popup_recipesetup_modes )
LUI.MenuBuilder.registerDef( "popup_recipesetup_modes_vlist", popup_recipesetup_modes_vlist )
LockTable( _M )
