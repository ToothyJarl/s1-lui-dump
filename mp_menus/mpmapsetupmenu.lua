local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function MapFeeder( f1_arg0 )
	if Engine.IsZombiesMode() then
		Engine.SetDvarBool( "ui_showDLCMaps", true )
	end
	local f1_local0 = {}
	local f1_local1 = {
		mp_virtual_lobb = true,
		mp_vlobby_refra = true,
		mp_vlobby_laser = true,
		mp_vlobby_room = true
	}
	local f1_local2 = Lobby.GetMapFeederCount()
	local f1_local3 = LUI.FlowManager.GetMenuScopedDataByMenuName( "mapsetup_menu_main" ) or {}
	local f1_local4 = nil
	for f1_local5 = 0, f1_local2 - 1, 1 do
		local f1_local8 = nil
		local f1_local9 = Lobby.GetMapLoadNameByIndex( f1_local5 )
		local f1_local10 = Engine.GetDvarString( "ui_mapname" ) == f1_local9
		if not f1_local1[f1_local9] then
			if f1_local9 == "bonus_map" or f1_local9 == "more_maps" then
				if Engine.StreamingIsFullyInstalled() then
					f1_local8 = {
						type = "UIGenericButton",
						id = "mapsetup_rotationmap" .. f1_local5,
						properties = {
							button_map_index = f1_local5,
							button_text = GetButtonMapName( f1_local5 ),
							button_action_func = MBh.EmitEventToRoot( {
								name = "select_map",
								idx = f1_local5
							} ),
							button_over_func = MBh.EmitEventToRoot( {
								name = "update_map",
								idx = f1_local5
							} )
						},
						handlers = {
							element_refresh = function ( f2_arg0, f2_arg1 )
								f2_arg0:setText( GetButtonMapName( f2_arg0.properties.button_map_index ) )
							end
						}
					}
				end
			else
				f1_local8 = {
					type = "UIGenericButton",
					id = "mapsetup_rotationmap" .. f1_local5,
					listDefaultFocus = f1_local10,
					properties = {
						variant = GenericButtonSettings.Variants.Checkbox,
						content_margin = 0,
						content_width = 60,
						button_map_index = f1_local5,
						button_text = Lobby.GetMapNameByIndex( f1_local5 ),
						button_action_func = MBh.EmitEventToRoot( {
							name = "select_map",
							idx = f1_local5
						} ),
						button_over_func = MBh.EmitEventToRoot( {
							name = "update_map",
							idx = f1_local5
						} )
					},
					handlers = {
						element_refresh = function ( f3_arg0, f3_arg1 )
							f3_arg0:setText( Lobby.GetMapNameByIndex( f3_arg0.properties.button_map_index ) )
						end
					}
				}
			end
			if f1_local8 ~= nil then
				if Lobby.GetMapSupportsAliensByIdx then
					if Engine.IsAliensMode() and Lobby.GetMapSupportsAliensByIdx( f1_local5 ) then
						f1_local0[#f1_local0 + 1] = f1_local8
					end
					if not Engine.IsAliensMode() and not Lobby.GetMapSupportsAliensByIdx( f1_local5 ) then
						f1_local0[#f1_local0 + 1] = f1_local8
					end
				end
				f1_local0[#f1_local0 + 1] = f1_local8
			end
		end
	end
	return f1_local0
end

function MapSetupCreate( f4_arg0, f4_arg1 )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f4_arg0 ) or {}
	f4_local0.rotationAllowed = f4_arg0.properties.rotationAllowed
	local f4_local1 = LUI.ButtonHelperText.CommonEvents.addBackButton
	f4_local1.immediate = true
	f4_arg0:dispatchEventToRoot( f4_local1 )
	f4_arg0:dispatchEventToRoot( {
		name = "update_lists",
		immediate = true
	} )
	UpdateMapRotation( f4_arg0, f4_arg1 )
	UpdateMap( f4_arg0, {
		idx = 0
	} )
	ListPaging.InitList( f4_arg0:getChildById( "mapsetup_rptatopmmaplist" ), 14, 10, false, false, {
		left_offset = DesignGridDims.horz_gutter
	} )
end

function UpdateMapRotation( f5_arg0, f5_arg1 )
	local f5_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f5_arg0 )
	local f5_local1 = Lobby.GetMapFeederCount()
	for f5_local2 = 0, f5_local1 - 1, 1 do
		local f5_local5 = f5_arg0:getFirstDescendentById( "mapsetup_rotationmap" .. f5_local2 )
		if f5_local5 ~= nil then
			f5_local5:processEvent( {
				name = "set_checked",
				checkBox = Lobby.IsMapInRotation( Lobby.GetMapLoadNameByIndex( f5_local2 ) ),
				dispatchChildren = true
			} )
		end
	end
end

function GetButtonMapName( f6_arg0 )
	local f6_local0 = Lobby.GetMapNameByIndex( f6_arg0 )
	if Engine.MarkLocalized( f6_local0 ) == Engine.Localize( "DLC_MAPSTORE" ) then
		f6_local0 = Engine.Localize( "LUA_MENU_MORE_MAPS" )
	end
	return f6_local0
end

function UpdateMap( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg0:getFirstDescendentById( "mapsetup_mapname" )
	local f7_local1 = f7_arg0:getFirstDescendentById( "mapsetup_mapdesc" )
	local f7_local2 = f7_arg0:getFirstDescendentById( "mapsetup_mapimage" )
	local f7_local3 = f7_arg1.idx
	local f7_local4 = Lobby.GetMapDescByIndex( f7_local3 )
	if f7_local0 then
		f7_local0:setText( Lobby.GetMapNameByIndex( f7_local3 ) )
	end
	if f7_local1 then
		f7_local1:setText( Engine.Localize( f7_local4 ) )
	end
	f7_arg0:processEvent( {
		name = "adjust_desc_text",
		dispatchChildren = true,
		descText = f7_local4
	} )
	if f7_local2 then
		local f7_local5 = Lobby.GetMapLoadNameByIndex( f7_local3 )
		if f7_local5 == "bonus_map" or f7_local5 == "more_maps" then
			f7_local2:setImage( RegisterMaterial( Engine.IsZombiesMode() and "preview_zm_dlc" or "loadscreen_mp_bonusmaps" ) )
		else
			f7_local2:setImage( RegisterMaterial( Lobby.GetMapImageByIndex( f7_local3 ) ) )
		end
	end
end

function GetMoreMaps( f8_arg0, f8_arg1 )
	if LUI.MenuTemplate.CanShowStore() then
		if Engine.GetOnlineGame() then
			LUI.FlowManager.RequestPopupMenu( f8_arg0, "get_more_maps", true, f8_arg1.controller, nil, nil, nil, nil, false )
		else
			LUI.FlowManager.RequestPopupMenu( f8_arg0, "get_more_maps_offline", true, f8_arg1.controller, nil, nil, nil, nil, false )
		end
	elseif Engine.IsPS4() then
		Store.ShowEmptyStoreDialog( f8_arg1.controller )
	else
		LUI.FlowManager.RequestPopupMenu( f8_arg0, "store_disabled_popup", true, f8_arg1.controller, nil, nil, nil, nil, false )
	end
end

function SelectMap( f9_arg0, f9_arg1 )
	local f9_local0 = Lobby.GetMapLoadNameByIndex( f9_arg1.idx )
	if f9_local0 == "bonus_map" then
		if Lobby.GetDLCMapCount() > 0 then
			Engine.SetDvarBool( "ui_showDLCMaps", true )
			f9_arg0:dispatchEventToRoot( {
				name = "refresh_maps"
			} )
		elseif LUI.MenuTemplate.CanShowStore() then
			if Engine.GetOnlineGame() then
				LUI.FlowManager.RequestPopupMenu( f9_arg0, "you_dont_have_bonus_maps", true, f9_arg1.controller, nil, nil, nil, nil, false )
			else
				LUI.FlowManager.RequestPopupMenu( f9_arg0, "you_dont_have_bonus_maps_offline", true, f9_arg1.controller, nil, nil, nil, nil, false )
			end
		elseif Engine.IsPS4() then
			Store.ShowEmptyStoreDialog( f9_arg1.controller )
		else
			LUI.FlowManager.RequestPopupMenu( f9_arg0, "store_disabled_popup", true, f9_arg1.controller, nil, nil, nil, nil, false )
		end
	elseif f9_local0 == "more_maps" then
		GetMoreMaps( f9_arg0, f9_arg1 )
	elseif f9_arg0.properties.rotationAllowed and MatchRules.IsUsingCustomMapRotation() then
		SelectMap_Rotation( f9_arg0, f9_arg1 )
	else
		SelectMap_Single( f9_arg0, f9_arg1 )
	end
end

function SelectMap_Single( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f10_arg0 ) or {}
	local f10_local1 = f10_arg1.idx
	if f10_local1 == nil then
		return 
	else
		Engine.SetDvarString( "ui_mapname", Lobby.GetMapLoadNameByIndex( f10_local1 ) )
		ExitMenu( f10_arg0, f10_arg1 )
	end
end

function SelectMap_Rotation( f11_arg0, f11_arg1 )
	local f11_local0 = Lobby.GetMapLoadNameByIndex( f11_arg1.idx )
	if Lobby.IsMapInRotation( f11_local0 ) then
		Lobby.IncludeMapInRotation( f11_local0, false )
	else
		Lobby.IncludeMapInRotation( f11_local0, true )
	end
	Engine.ExecNow( "xupdatepartystate" )
end

function ToggleMultiMap( f12_arg0, f12_arg1 )
	if f12_arg0.properties.rotationAllowed then
		Engine.PlaySound( CoD.SFX.MouseClick )
		MatchRules.SetUsingCustomMapRotation( MatchRules.IsUsingCustomMapRotation() )
		f12_arg0:dispatchEventToRoot( {
			name = "update_lists"
		} )
	end
end

function UpdateLists( f13_arg0, f13_arg1 )
	local f13_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f13_arg0 ) or {}
	local f13_local1 = f13_local0.rotationAllowed and MatchRules.IsUsingCustomMapRotation() or false
	f13_arg0:processEvent( {
		name = "show_checkbox",
		showBox = f13_local1,
		dispatchChildren = true
	} )
	if f13_local1 then
		f13_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_alt1",
			helper_text = Engine.Localize( "@LUA_MENU_RULES_TOGGLE_ROTATION_OFF" ),
			side = "right",
			clickable = true,
			immediate = true
		} )
	elseif f13_arg0.properties.rotationAllowed then
		f13_arg0:dispatchEventToRoot( {
			name = "add_button_helper_text",
			button_ref = "button_alt1",
			helper_text = Engine.Localize( "@LUA_MENU_RULES_TOGGLE_ROTATION_ON" ),
			side = "right",
			clickable = true,
			immediate = true
		} )
	end
end

function RefreshMapList( f14_arg0, f14_arg1 )
	local f14_local0 = f14_arg0:getChildById( "mapsetup_rptatopmmaplist" )
	f14_local0:animateToState( "default" )
	f14_local0:processEvent( {
		name = "menu_refresh"
	} )
	local f14_local1 = f14_local0:getFirstInFocus()
	f14_local1:processEvent( {
		name = "lose_focus"
	} )
	local f14_local2 = f14_local0:getFirstChild()
	if f14_local2 then
		f14_local2:processEvent( {
			name = "gain_focus",
			duration = 0
		} )
	end
	ListPaging.InitList( f14_local0, 14, 10, false, false, {
		left_offset = DesignGridDims.horz_gutter
	} )
	f14_arg0:processEvent( {
		name = "update_lists"
	} )
	UpdateMapRotation( f14_arg0, f14_arg1 )
end

function ExitMenu( f15_arg0, f15_arg1 )
	local f15_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f15_arg0 ) or {}
	local f15_local1 = f15_local0.rotationAllowed
	if f15_local1 then
		f15_local1 = MatchRules.IsUsingCustomMapRotation()
	end
	if f15_local1 == false then
		Engine.ExecNow( "xupdatepartystate" )
	end
	Engine.SetDvarBool( "ui_showDLCMaps", false )
	LUI.FlowManager.RequestLeaveMenu( f15_arg0 )
end

function BackButtonFunc( f16_arg0, f16_arg1 )
	if Engine.GetDvarBool( "ui_showDLCMaps" ) and not Engine.IsZombiesMode() then
		Engine.SetDvarBool( "ui_showDLCMaps", false )
		f16_arg0:dispatchEventToRoot( {
			name = "refresh_maps"
		} )
	else
		ExitMenu( f16_arg0, f16_arg1 )
	end
end

function mapsetup_map_vlist()
	return {
		type = "UIVerticalList",
		focusable = true,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = -50,
				top = 0,
				bottom = 0,
				alpha = 1
			},
			hidden = {
				alpha = 0
			}
		}
	}
end

function mapsetup_details_window()
	local f18_local0 = 468
	local f18_local1 = GenericTitleBarDims.TitleBarHeight + 403
	local f18_local2 = 10
	local f18_local3 = f18_local0 - 2 * f18_local2
	local f18_local4 = CoD.TextSettings.BodyFontBold18
	local f18_local5 = CoD.TextSettings.BodyFont18
	return {
		type = "UIElement",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = GenericMenuDims.menu_top,
				height = f18_local1,
				left = GenericMenuDims.menu_right_standard + 52,
				width = f18_local0
			}
		},
		children = {
			{
				type = "generic_menu_titlebar",
				id = "mapsetup_details_title",
				properties = {
					title_bar_text = Engine.Localize( "@LUA_MENU_MAP_DETAILS_CAPS" )
				}
			},
			{
				type = "generic_menu_background",
				id = "mapsetup_details_window_bg"
			},
			{
				type = "UIImage",
				id = "mapsetup_mapimage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						material = RegisterMaterial( "" ),
						left = f18_local2,
						right = -f18_local2,
						top = GenericTitleBarDims.TitleBarHeight + f18_local2,
						height = (f18_local0 - 2 * f18_local2) / 2
					}
				}
			},
			{
				type = "UIText",
				id = "mapsetup_mapname",
				properties = {
					text = ""
				},
				states = {
					default = {
						topAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + 243,
						width = f18_local3,
						height = f18_local4.Height,
						font = f18_local4.Font,
						alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
					}
				}
			},
			{
				type = "UIText",
				id = "mapsetup_mapdesc",
				states = {
					default = {
						topAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + 263,
						width = f18_local3,
						height = f18_local5.Height,
						font = f18_local5.Font,
						alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
					},
					adjusted = {
						topAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight + 293,
						height = f18_local5.Height
					}
				},
				handlers = {
					adjust_desc_text = function ( f19_arg0, f19_arg1 )
						
					end
					
				}
			}
		}
	}
end

function mapsetup_menu_main()
	return {
		type = "UIElement",
		id = "mapsetup_root",
		properties = {
			menu_title = Engine.Localize( "@LUA_MENU_MAP_SELECT_CAPS" ),
			rotationAllowed = false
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
			menu_create = MapSetupCreate,
			update_map = UpdateMap,
			update_lists = UpdateLists,
			select_map = SelectMap,
			refresh_maps = RefreshMapList
		},
		children = {
			{
				type = "generic_menu_title",
				id = "mapsetup_title",
				properties = {
					menu_title = MBh.Property( "menu_title" )
				}
			},
			{
				type = "UIVerticalList",
				id = "mapsetup_rptatopmmaplist",
				properties = {
					height = GenericButtonSettings.Styles.GradientButton.height * 9
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = GenericMenuDims.menu_left,
						right = GenericMenuDims.menu_right_standard,
						top = GenericMenuDims.menu_top,
						bottom = GenericMenuDims.menu_top + GenericButtonSettings.Styles.GradientButton.height * 11 + 2 + 60
					}
				},
				childrenFeeder = MapFeeder
			},
			{
				type = "mapsetup_details_window",
				id = "mapsetup_details_window_id"
			},
			{
				type = "UIBindButton",
				id = "mapsetup_bindbuttons",
				handlers = {
					button_secondary = BackButtonFunc,
					button_alt1 = ToggleMultiMap
				}
			},
			{
				type = "button_helper_text_main",
				id = "mapsetup_button_helper_text_id"
			},
			{
				type = "online_friends_widget",
				id = "online_friends_widget_id"
			}
		}
	}
end

function you_dont_have_bonus_maps()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@LUA_MENU_NO_BONUS_MAPS" ),
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			yes_action = function ( f22_arg0, f22_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f22_arg0 )
				Sns.OpenStoreMenu( f22_arg1.controller, "map_select_menu" )
			end
			
		}
	}
end

function get_more_maps()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@LUA_MENU_PURCHASE_MAPS" ),
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			yes_action = function ( f24_arg0, f24_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f24_arg0 )
				Sns.OpenStoreMenu( f24_arg1.controller, "map_select_menu" )
			end
			
		}
	}
end

function you_dont_have_bonus_maps_offline()
	return {
		type = "generic_confirmation_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_NO_BONUS_MAPS_OFFLINE" )
		}
	}
end

function get_more_maps_offline()
	return {
		type = "generic_confirmation_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_PURCHASE_MAPS_OFFLINE" )
		}
	}
end

function store_disabled_popup()
	return {
		type = "generic_confirmation_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_STORE_RESTRICTED" )
		}
	}
end

LUI.MenuBuilder.registerDef( "mapsetup_menu_main", mapsetup_menu_main )
LUI.MenuBuilder.registerDef( "mapsetup_map_vlist", mapsetup_map_vlist )
LUI.MenuBuilder.registerDef( "mapsetup_details_window", mapsetup_details_window )
LUI.MenuBuilder.registerDef( "you_dont_have_bonus_maps", you_dont_have_bonus_maps )
LUI.MenuBuilder.registerDef( "get_more_maps", get_more_maps )
LUI.MenuBuilder.registerDef( "you_dont_have_bonus_maps_offline", you_dont_have_bonus_maps_offline )
LUI.MenuBuilder.registerDef( "get_more_maps_offline", get_more_maps_offline )
LUI.MenuBuilder.registerDef( "store_disabled_popup", store_disabled_popup )
LockTable( _M )
