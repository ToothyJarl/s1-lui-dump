local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function LoadGameTypeRecipe( f1_arg0, f1_arg1 )
	MatchRules.SetData( "gametype", f1_arg0 )
	local f1_local0 = ""
	if f1_arg1 == Cac.GameModes.Group.Classic then
		f1_local0 = "cl_"
	end
	MatchRules.SetData( "modePrefix", f1_local0 )
	local f1_local1 = f1_arg1 == Cac.GameModes.Group.Esports
	if f1_local1 then
		assert( MatchRules.HasMLGRecipeInFastFile() )
	end
	MLG.SetMLGRulesEnabled( f1_local1 )
end

function GameModeChooseAction( f2_arg0, f2_arg1 )
	local f2_local0 = MatchRules.GetData( "gametype" )
	if f2_local0 then
		FixTeamLimitsAndDifficultiesIfNecessary( f2_local0, f2_arg0.properties.gameType )
	end
	LoadGameTypeRecipe( f2_arg0.properties.gameType, f2_arg0.properties.modeGroup )
	if Engine.GetSplitScreen() then
		Engine.ExecNow( MPConfig.default_splitscreen, f2_arg1.controller )
	elseif Engine.GetSystemLink() then
		Engine.ExecNow( MPConfig.default_systemlink, f2_arg1.controller )
	elseif Engine.GetDvarBool( "xblive_privatematch" ) then
		Engine.ExecNow( MPConfig.default_xboxlive, f2_arg1.controller )
	end
	GameModeSelectMenuClose( f2_arg0, f2_arg1 )
	LUI.FlowManager.RequestRestoreMenu( f2_arg0, "gamesetup_menu_main", true, f2_arg1.controller, true )
end

function HordeButtonFeeder( f3_arg0 )
	local f3_local0 = {
		[#f3_local0 + 1] = {
			type = "UITimer",
			id = "horde_button_refresh_timer",
			properties = {
				event = "mode_button_disabled",
				interval = 100,
				disposable = false,
				broadcastToRoot = false
			}
		}
	}
	return f3_local0
end

function EmitGameModeSelectionUpdate( f4_arg0, f4_arg1 )
	f4_arg0:dispatchEventToRoot( {
		name = "gamemode_selection_update",
		gameType = f4_arg0.properties.gameType,
		dispatchChildren = true,
		immediate = true,
		disabled = f4_arg0.disabled
	} )
end

function GameModeSelectFeeder( f5_arg0 )
	local f5_local0 = Cac.GetGameModeList( f5_arg0.requestedGameMode )
	local f5_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "settings_recipe_choosetype" )
	local f5_local2 = {}
	for f5_local7, f5_local8 in ipairs( f5_local0 ) do
		local f5_local6 = false
		local f5_local9 = true
		if f5_local8 == Engine.GetDvarString( "ui_gametype" ) then
			f5_local6 = true
		end
		if f5_local9 then
			f5_local2[#f5_local2 + 1] = {
				type = "UIGenericButton",
				id = "gameMode_" .. f5_local8,
				listDefaultFocus = f5_local6,
				properties = {
					button_text = Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f5_local8, GameTypesTable.Cols.Name ) ),
					gameType = f5_local8,
					modeGroup = f5_arg0.requestedGameMode,
					button_over_func = EmitGameModeSelectionUpdate,
					button_over_disable_func = EmitGameModeSelectionUpdate,
					additional_handlers = {
						button_action = GameModeChooseAction
					}
				}
			}
		end
	end
	return f5_local2
end

function GameModeSelectMenuCreate( f6_arg0, f6_arg1 )
	f6_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
end

function GameModeSelectMenuClose( f7_arg0, f7_arg1 )
	Engine.ExecNow( "xupdatepartystate" )
end

function UpdateGamemodeIcon( f8_arg0, f8_arg1 )
	f8_arg0:setImage( RegisterMaterial( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f8_arg1.gameType, GameTypesTable.Cols.Image ) or "" ) )
end

function UpdateGamemodeTitle( f9_arg0, f9_arg1 )
	f9_arg0:setText( Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f9_arg1.gameType, GameTypesTable.Cols.Name ) or "" ) )
end

function UpdateGamemodeDesc( f10_arg0, f10_arg1 )
	f10_arg0:setText( Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f10_arg1.gameType, GameTypesTable.Cols.Desc ) or "" ) )
end

function UpdateDisabledDesc( f11_arg0, f11_arg1 )
	if f11_arg1.disabled then
		f11_arg0:animateToState( "default" )
	else
		f11_arg0:animateToState( "hidden" )
	end
end

function gamemode_desc_pane()
	local f12_local0 = CoD.TextSettings.BodyFontBold18
	local f12_local1 = CoD.TextSettings.BodyFont18
	local f12_local2 = 10
	return {
		type = "UIElement",
		id = "gamemode_desc_pane_id",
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
		children = {
			{
				type = "generic_menu_titlebar",
				id = "gamemode_header_id",
				properties = {
					title_bar_text = Engine.Localize( "@LUA_MENU_MODE_DETAILS_CAPS" )
				}
			},
			{
				type = "generic_menu_background",
				id = "gamemode_bg_fade_id",
				children = {
					{
						type = "UIImage",
						id = "gamemode_image_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = false,
								rightAnchor = false,
								top = 0,
								bottom = 256,
								left = -128,
								right = 128,
								material = RegisterMaterial( "icon_playlist_generic" )
							}
						},
						handlers = {
							gamemode_selection_update = UpdateGamemodeIcon
						}
					},
					{
						type = "UIText",
						id = "gamemode_name_id",
						properties = {
							text = ""
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								left = f12_local2,
								top = 256,
								right = -f12_local2,
								height = f12_local0.Height,
								font = f12_local0.Font,
								alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
							}
						},
						handlers = {
							gamemode_selection_update = UpdateGamemodeTitle
						}
					},
					{
						type = "UIText",
						id = "gamemode_desc_id",
						properties = {
							text = ""
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								left = f12_local2,
								top = 276,
								right = -f12_local2,
								height = f12_local1.Height,
								font = f12_local1.Font,
								alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
								red = Colors.primary_text_color.r,
								green = Colors.primary_text_color.g,
								blue = Colors.primary_text_color.b
							}
						},
						handlers = {
							gamemode_selection_update = UpdateGamemodeDesc
						}
					},
					{
						type = "UIImage",
						id = "gamemode_disabled_icon_id",
						states = {
							default = {
								material = RegisterMaterial( "icon_new" ),
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = false,
								left = 10,
								top = -82,
								right = 42,
								bottom = -50,
								alpha = 1
							},
							hidden = {
								alpha = 0
							}
						},
						handlers = {
							gamemode_selection_update = UpdateDisabledDesc
						}
					},
					{
						type = "UIText",
						id = "gamemode_disabled_desc_id",
						properties = {
							text = Engine.Localize( "LUA_MENU_DESC_TOO_MANY_PLAYERS_HORDE" )
						},
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								left = 48,
								top = -65 - CoD.TextSettings.BodyFont.Height,
								right = -10,
								bottom = -65,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
								red = Colors.primary_text_color.r,
								green = Colors.primary_text_color.g,
								blue = Colors.primary_text_color.b,
								alpha = 1
							},
							hidden = {
								alpha = 0
							}
						},
						handlers = {
							gamemode_selection_update = UpdateDisabledDesc
						}
					}
				}
			}
		}
	}
end

function settings_recipe_choosetype()
	return {
		type = "UIElement",
		id = "settings_recipe_choosetype_root",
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
		properties = {},
		handlers = {
			menu_close = GameModeSelectMenuClose,
			menu_create = GameModeSelectMenuCreate
		},
		children = {
			{
				type = "generic_menu_title",
				id = "settings_recipe_choosetype_title_text_id",
				properties = {
					menu_title = MBh.Property( "menu_title" )
				}
			},
			{
				type = "UIStencil",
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
				},
				children = {
					{
						type = "settings_recipe_choosetype_options_vlist",
						id = "settings_recipe_choosetype_options_vlist_id",
						childrenFeeder = GameModeSelectFeeder,
						properties = {
							requestedGameMode = MBh.Property( "requestedGameMode" )
						}
					}
				}
			},
			{
				type = "gamemode_desc_pane",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = GenericMenuDims.menu_right_standard + 120,
						width = 356,
						top = GenericMenuDims.menu_top,
						height = GenericTitleBarDims.TitleBarHeight + 360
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

function settings_recipe_choosetype_options_vlist()
	return {
		type = "UIVerticalList",
		states = {
			default = {
				alignment = LUI.Alignment.Top,
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "gamemode_desc_pane", gamemode_desc_pane )
LUI.MenuBuilder.registerDef( "settings_recipe_choosetype", settings_recipe_choosetype )
LUI.MenuBuilder.registerDef( "settings_recipe_choosetype_options_vlist", settings_recipe_choosetype_options_vlist )
LockTable( _M )
