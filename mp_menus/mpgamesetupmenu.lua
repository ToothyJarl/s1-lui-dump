local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
DevMLGOptionsUnlocked = false
JIP = {
	InitAllowed = nil,
	CurAllowed = nil
}
function PrivatePartyHostSetupMapAction( f1_arg0, f1_arg1 )
	LUI.FlowManager.RequestAddMenu( f1_arg0, "mapsetup_menu_main", true, f1_arg1.controller, false, {
		rotationAllowed = true
	} )
end

function SetupMapAction( f2_arg0, f2_arg1 )
	local f2_local0 = {
		rotationAllowed = false
	}
	LUI.FlowManager.RequestAddMenu( f2_arg0, "mapsetup_menu_main", true, f2_arg1.controller, false )
end

function SetupModeAction( f3_arg0, f3_arg1 )
	LUI.FlowManager.RequestAddMenu( f3_arg0, "popup_recipesetup_modes", true, f3_arg1.controller )
end

function SetupOptionsAction( f4_arg0, f4_arg1 )
	LUI.FlowManager.RequestAddMenu( f4_arg0, "settings_recipe_rules_base", true, f4_arg1.controller, false )
end

function showOptionsBackground( f5_arg0 )
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		PersistentBackground.Set( PersistentBackground.Variants.OptionsBackground )
		PersistentBackground.Show( PersistentBackground.Duration )
	elseif PersistentBackground.UseCoopBkg then
		PersistentBackground.PushStackedBackground( CoD.CoopBackground.GameSetup )
	end
end

function GameSetupMenuCreate( f6_arg0, f6_arg1 )
	MatchRules.SetUsingMatchRulesData( 1 )
	if Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost() then
		Lobby.StopIntermissionTimer()
	end
	local f6_local0 = Engine.GetFirstActiveController()
	if f6_arg0.properties.exclusiveController then
		f6_local0 = f6_arg0.properties.exclusiveController
	end
	Engine.SetOldLocalVarBool( f6_local0, "lui_gamesetup_menu", false )
	f6_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	if Engine.IsCoreMode() then
		f6_arg0:processEvent( {
			name = "add_button_helper_text",
			button_ref = "button_select",
			helper_text = Engine.Localize( "@LUA_MENU_RECIPE_SAVE_CUSTOM" ) or "",
			side = "right",
			clickable = true
		} )
	end
	showOptionsBackground( f6_arg0 )
	BotButtonRefresh( f6_arg0, f6_arg1 )
end

function JIPButtonDisplayText()
	if JIP.CurAllowed then
		return Engine.Localize( "@LUA_MENU_ALLOWED" )
	else
		return Engine.Localize( "@LUA_MENU_NOTALLOWED" )
	end
end

function JIPHandleOptionToggle()
	JIP.CurAllowed = not JIP.CurAllowed
end

function IntermissionButtonDisplayText()
	if Lobby.IsUsingIntermissionTimer() then
		return Engine.Localize( "@LUA_MENU_ENABLED" )
	else
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	end
end

function IntermissionHandleOptionToggle()
	if Lobby.IsUsingIntermissionTimer() then
		Lobby.UseIntermissionTimer( false )
	else
		Lobby.UseIntermissionTimer( true )
	end
end

function SaveRecipeToMyModes( f11_arg0, f11_arg1 )
	if Engine.IsCoreMode() then
		MatchRules.OpenSelectionMenu( f11_arg1.controller, {
			savedMode = "save",
			menuAction = "save",
			menu_title = Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_MY_MODES" ) ),
			return_menu = "gamesetup_menu_main"
		} )
	end
end

function SetMatchRulesLoadoutDefaults()
	for f12_local0 = 0, 5, 1 do
		MatchRules.SetData( "defaultClasses", "axis", f12_local0, "class", "inUse", false )
		MatchRules.SetData( "defaultClasses", "allies", f12_local0, "class", "inUse", false )
		MatchRules.SetData( "defaultClasses", "axis", f12_local0, "class", "name", "" )
		MatchRules.SetData( "defaultClasses", "allies", f12_local0, "class", "name", "" )
		MatchRules.SetData( "defaultClasses", "allies", f12_local0, "class", "weaponSetups", 0, "weapon", "iw5_combatknife" )
		MatchRules.SetData( "defaultClasses", "allies", f12_local0, "class", "weaponSetups", 1, "weapon", "iw5_combatknife" )
		MatchRules.SetData( "defaultClasses", "axis", f12_local0, "class", "weaponSetups", 0, "weapon", "iw5_combatknife" )
		MatchRules.SetData( "defaultClasses", "axis", f12_local0, "class", "weaponSetups", 1, "weapon", "iw5_combatknife" )
	end
end

function SetMatchRulesDefaults( f13_arg0 )
	SetMatchRulesLoadoutDefaults()
	MatchRules.SetData( "commonOption", "highJump", f13_arg0 == true )
end

function SaveDefaultsAction( f14_arg0, f14_arg1 )
	SetMatchRulesDefaults( true )
	MatchRules.SaveMatchRulesDataDefault()
end

function SaveClassicAction( f15_arg0, f15_arg1 )
	SetMatchRulesDefaults( false )
	MatchRules.SetData( "modePrefix", "cl_" )
	MatchRules.SaveMatchRulesDataDefault()
end

function SaveForPlaylistAction( f16_arg0, f16_arg1 )
	MatchRules.SaveMatchRulesDataDefault()
end

function SaveMLGRecipe( f17_arg0, f17_arg1 )
	local f17_local0 = Engine.GetDvarString( "mlgVersion" )
	if not f17_local0 or #f17_local0 == 0 then
		DebugPrint( "Warning, you should set the 'mlgVersion' DVar before saving an MLG ruleset. Default value '0.1' will be saved." )
		f17_local0 = "0.1"
	end
	if MatchRules.SetData( "mlgVersion", f17_local0 ) then
		SetMatchRulesDefaults( true )
		MatchRules.SaveMatchRulesDataDefault()
	else
		DebugPrint( "Error setting mlgVersion" )
	end
end

function UnlockMLGOptions( f18_arg0, f18_arg1 )
	DevMLGOptionsUnlocked = true
end

function AddRecipeList( f19_arg0, f19_arg1 )
	local f19_local0 = Cac.GameModes.Data[f19_arg0]
	if f19_local0 == nil then
		f19_local0 = {
			f19_arg0
		}
	else
		f19_local0 = f19_local0.List
	end
	for f19_local1 = 1, #f19_local0, 1 do
		f19_arg1[#f19_arg1 + 1] = {
			mode = f19_local0[f19_local1],
			modeGroup = f19_arg0
		}
	end
end

function ResaveAllRecipes( f20_arg0, f20_arg1 )
	local f20_local0 = MatchRules.GetData( "gametype" )
	local f20_local1 = MatchRules.GetData( "modePrefix" )
	local f20_local2 = MLG.AreMLGRulesEnabled()
	local f20_local3 = {}
	AddRecipeList( "horde", f20_local3 )
	AddRecipeList( "zombies", f20_local3 )
	AddRecipeList( Cac.GameModes.Group.Standard, f20_local3 )
	AddRecipeList( Cac.GameModes.Group.Classic, f20_local3 )
	AddRecipeList( Cac.GameModes.Group.Esports, f20_local3 )
	AddRecipeList( Cac.GameModes.Group.Party, f20_local3 )
	for f20_local4 = 1, #f20_local3, 1 do
		local f20_local7 = f20_local3[f20_local4]
		LUI.mp_menus.MPGameModeSelectMenu.LoadGameTypeRecipe( f20_local7.mode, f20_local7.modeGroup )
		SaveForPlaylistAction( f20_arg0, f20_arg1 )
	end
	MatchRules.SetData( "gametype", f20_local0 )
	MatchRules.SetData( "modePrefix", f20_local1 )
	MLG.SetMLGRulesEnabled( f20_local2 )
end

function ModeButtonDisplayFunc()
	return Lobby.GameTypeNameAbbreviated()
end

function AddPrivacyOption( f22_arg0, f22_arg1 )
	if not Engine.GetSystemLink() and Engine.GetOnlineGame() and not f22_arg1.isSoloMode then
		if Engine.IsConsoleGame() then
			if JIP.InitAllowed == nil then
				JIP.InitAllowed = Engine.GetDvarInt( "sv_privateClients" ) ~= Engine.GetDvarInt( "party_maxPlayers" )
				JIP.CurAllowed = JIP.InitAllowed
			end
			f22_arg0[#f22_arg0 + 1] = {
				type = "UIGenericButton",
				id = "jip_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_JIP" ),
					desc_text = Engine.Localize( "@LUA_MENU_JIP_DESC" ),
					button_display_func = JIPButtonDisplayText,
					button_left_func = JIPHandleOptionToggle,
					button_right_func = JIPHandleOptionToggle
				},
				handlers = {}
			}
		elseif Engine.GetDvarBool( "xblive_privatematch" ) then
			f22_arg0[#f22_arg0 + 1] = {
				type = "UIGenericButton",
				id = "password_button_id",
				disabled = not AreWePrivatePartyHost(),
				properties = {
					variant = GenericButtonSettings.Variants.Info,
					button_text = Engine.Localize( "LUA_MENU_CHANGE_PASSWORD" ),
					desc_text = "",
					button_display_func = function ()
						local f23_local0 = Engine.GetDvarString( "privateMatch_serverPassword" )
						if f23_local0 then
							f23_local0 = Engine.GetDvarString( "privateMatch_serverPassword" ) ~= ""
						end
						local f23_local1
						if f23_local0 then
							f23_local1 = Engine.Localize( "LUA_MENU_PASSWORD_SET" )
							if not f23_local1 then
							
							else
								return f23_local1
							end
						end
						f23_local1 = Engine.Localize( "MENU_NONE" )
					end,
					button_action_func = function ( f24_arg0, f24_arg1 )
						Engine.ExecNow( "setfromdvar ui_password privateMatch_serverPassword" )
						Engine.OpenScreenKeyboard( f24_arg1.controller, Engine.Localize( "@LUA_MENU_CODA_REGISTER_PASSWORD" ), Engine.GetDvarString( "ui_password" ) or "", Lobby.PasswordLength, false, false, CoD.KeyboardInputTypes.Password )
					end
				},
				handlers = {
					text_input_complete = function ( f25_arg0, f25_arg1 )
						if f25_arg1.text then
							Engine.SetDvarString( "privateMatch_serverPassword", f25_arg1.text )
							f25_arg0:processEvent( {
								name = "content_refresh"
							} )
						end
					end
				}
			}
		end
	end
end

function GameSetupMenuOptionsFeeder( f26_arg0 )
	local f26_local0 = Engine.Localize( "@MENU_MAP" )
	local f26_local1 = SetupMapAction
	if Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost() then
		f26_local0 = Engine.Localize( "@MENU_MAPS" )
		f26_local1 = PrivatePartyHostSetupMapAction
	end
	local f26_local2 = "None"
	if Lobby.IsInPrivateParty() and MatchRules.IsUsingCustomMapRotation() then
		f26_local2 = Engine.Localize( "@LUA_MENU_ROTATION" )
	else
		f26_local2 = Lobby.GetMapName()
	end
	local f26_local3 = {
		[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "maps_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Info,
				button_text = f26_local0,
				button_display_func = function ()
					return f26_local2
				end,
				button_action_func = f26_local1
			}
		}
	}
	if Engine.IsSurvivalMode() then
		Engine.SetDvarString( "ui_gametype", "horde" )
	elseif Engine.IsZombiesMode() then
		Engine.SetDvarString( "ui_gametype", "zombies" )
	else
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "mode_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Info,
				button_text = Engine.Localize( "@MPUI_MODE" ),
				button_display_func = ModeButtonDisplayFunc,
				button_action_func = SetupModeAction
			}
		}
	end
	f26_local3[#f26_local3 + 1] = {
		type = "UIGenericButton",
		id = "options_button_id",
		properties = {
			variant = GenericButtonSettings.Variants.Info,
			button_text = Engine.Localize( "@LUA_MENU_OPTIONS" ),
			button_display_func = function ()
				local f28_local0 = "PATCH_MENU_MATCHRULES_CUSTOM"
				if MLG.AreMLGRulesEnabled() then
					f28_local0 = "PATCH_MENU_MATCHRULES_MLG"
				elseif MatchRules.AreMatchRulesDefaultFromFF() then
					f28_local0 = "PATCH_MENU_MATCHRULES_DEFAULT"
				end
				return Engine.Localize( f28_local0 )
			end,
			button_action_func = SetupOptionsAction
		}
	}
	if Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost() and Engine.IsCoreMode() and Lobby.GetPartyPrivacy() >= 0 then
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "privacy_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_PARTY_PRIVACY" ),
				button_display_func = function ( f29_arg0, f29_arg1 )
					return Engine.Localize( Lobby.PrivacySettings.Texts[Lobby.GetPartyPrivacy()] )
				end,
				button_left_func = function ( f30_arg0, f30_arg1 )
					local f30_local0 = Lobby.GetPartyPrivacy() - 1
					if f30_local0 < Lobby.PrivacySettings.Min then
						f30_local0 = Lobby.PrivacySettings.Max
					end
					Lobby.SetPartyPrivacy( f30_local0 )
				end,
				button_right_func = function ( f31_arg0, f31_arg1 )
					local f31_local0 = Lobby.GetPartyPrivacy() + 1
					if Lobby.PrivacySettings.Max < f31_local0 then
						f31_local0 = Lobby.PrivacySettings.Min
					end
					Lobby.SetPartyPrivacy( f31_local0 )
				end
			}
		}
	end
	if Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost() and Engine.IsCoreMode() and Lobby.GetPlayerLimit() >= 0 then
		local f26_local4 = 2
		local f26_local5 = 18
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "limit_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_PLAYER_LIMIT" ),
				button_display_func = function ( f32_arg0, f32_arg1 )
					return Lobby.GetPlayerLimit()
				end,
				button_left_func = function ( f33_arg0, f33_arg1 )
					local f33_local0 = Lobby.GetPlayerLimit() - 1
					if f33_local0 < f26_local4 then
						f33_local0 = f26_local5
					end
					Lobby.SetPlayerLimit( f33_local0 )
				end,
				button_right_func = function ( f34_arg0, f34_arg1 )
					local f34_local0 = Lobby.GetPlayerLimit() + 1
					if f26_local5 < f34_local0 then
						f34_local0 = f26_local4
					end
					Lobby.SetPlayerLimit( f34_local0 )
				end
			}
		}
	end
	AddPrivacyOption( f26_local3, f26_arg0 )
	if Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost() and Engine.IsCoreMode() then
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "intermission_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@MENU_INTERMISSION" ),
				button_display_func = IntermissionButtonDisplayText,
				button_left_func = IntermissionHandleOptionToggle,
				button_right_func = IntermissionHandleOptionToggle
			}
		}
	end
	local f26_local4 = Engine.GetDvarString( "ui_gametype" )
	if Engine.IsCoreMode() and (Lobby.IsGameHost() or Engine.GetSplitScreen()) then
		local f26_local5 = tonumber( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f26_local4, GameTypesTable.Cols.TeamChoice ) )
		if f26_local5 and f26_local5 == 1 then
			f26_local3[#f26_local3 + 1] = {
				type = "UIGenericButton",
				id = "friendly_bot_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_FRIENDLY_BOTS" ),
					desc_text = Engine.Localize( "@LUA_MENU_FRIENDLY_BOTS_DESC" ),
					button_display_func = FriendlyBotButtonDisplayText,
					button_left_func = FriendlyBotButtonLeft,
					button_right_func = FriendlyBotButtonRight,
					button_over_func = MBh.EmitEventToRoot( {
						name = "lobby_slide_disable",
						dispatchChildren = true,
						immediate = true
					} )
				}
			}
			f26_local3[#f26_local3 + 1] = {
				type = "UIGenericButton",
				id = "friendly_bots_difficulty_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_BOT_DIFFICULTY" ),
					desc_text = Engine.Localize( "@LUA_MENU_FRIENDLY_BOTDIFFICULTY_DESC" ),
					button_display_func = FriendlyBotsDifficultyButtonDisplayText,
					button_left_func = FriendlyBotsDifficultyButtonLeft,
					button_right_func = FriendlyBotsDifficultyButtonRight,
					button_over_func = MBh.EmitEventToRoot( {
						name = "lobby_slide_disable",
						dispatchChildren = true,
						immediate = true
					} )
				}
			}
			f26_local3[#f26_local3 + 1] = {
				type = "UIGenericButton",
				id = "enemy_bot_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_ENEMY_BOTS" ),
					desc_text = Engine.Localize( "@LUA_MENU_ENEMY_BOTS_DESC" ),
					button_display_func = EnemyBotButtonDisplayText,
					button_left_func = EnemyBotButtonLeft,
					button_right_func = EnemyBotButtonRight,
					button_over_func = MBh.EmitEventToRoot( {
						name = "lobby_slide_disable",
						dispatchChildren = true,
						immediate = true
					} )
				}
			}
			f26_local3[#f26_local3 + 1] = {
				type = "UIGenericButton",
				id = "enemy_bots_difficulty_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_BOT_DIFFICULTY" ),
					desc_text = Engine.Localize( "@LUA_MENU_ENEMY_BOTDIFFICULTY_DESC" ),
					button_display_func = EnemyBotsDifficultyButtonDisplayText,
					button_left_func = EnemyBotsDifficultyButtonLeft,
					button_right_func = EnemyBotsDifficultyButtonRight,
					button_over_func = MBh.EmitEventToRoot( {
						name = "lobby_slide_disable",
						dispatchChildren = true,
						immediate = true
					} )
				}
			}
		else
			f26_local3[#f26_local3 + 1] = {
				type = "UIGenericButton",
				id = "bot_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_BOTS" ),
					desc_text = Engine.Localize( "@LUA_MENU_BOTS_DESC" ),
					button_display_func = FFABotButtonDisplayText,
					button_left_func = FFABotButtonLeft,
					button_right_func = FFABotButtonRight,
					button_over_func = MBh.EmitEventToRoot( {
						name = "lobby_slide_disable",
						dispatchChildren = true,
						immediate = true
					} )
				}
			}
			f26_local3[#f26_local3 + 1] = {
				type = "UIGenericButton",
				id = "bots_difficulty_button_id",
				properties = {
					variant = GenericButtonSettings.Variants.Select,
					button_text = Engine.Localize( "@LUA_MENU_BOT_DIFFICULTY" ),
					desc_text = Engine.Localize( "@LUA_MENU_BOTDIFFICULTY_DESC" ),
					button_display_func = FFABotsDifficultyButtonDisplayText,
					button_left_func = FFABotsDifficultyButtonLeft,
					button_right_func = FFABotsDifficultyButtonRight,
					button_over_func = MBh.EmitEventToRoot( {
						name = "lobby_slide_disable",
						dispatchChildren = true,
						immediate = true
					} )
				}
			}
		end
		f26_local3[#f26_local3 + 1] = {
			type = "UITimer",
			id = "bot_button_timer_id",
			properties = {
				event = "bot_button_refresh",
				interval = 200
			}
		}
	end
	if Engine.IsDevelopmentBuild() and Engine.IsCoreMode() then
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "save_defaults_button_id",
			properties = {
				button_text = "[Dev]  Save default recipe",
				button_action_func = SaveDefaultsAction,
				height = 28
			}
		}
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "save_classic_button_id",
			properties = {
				button_text = "[Dev]  Save classic recipe",
				button_action_func = SaveClassicAction,
				height = 28
			}
		}
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "save_for_playlist_button_id",
			properties = {
				button_text = "[Dev]  Save for Playlist/MLG",
				button_action_func = SaveForPlaylistAction,
				height = 28
			}
		}
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "save_for_mlg_button_id",
			properties = {
				button_text = "[Dev]  Save MLG recipe",
				button_action_func = SaveMLGRecipe,
				height = 28
			}
		}
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "resave_all_button_id",
			properties = {
				button_text = "[Dev]  Re-save all recipes",
				button_action_func = ResaveAllRecipes,
				height = 28
			}
		}
		f26_local3[#f26_local3 + 1] = {
			type = "UIGenericButton",
			id = "enable_mlg_edit_btn_id",
			properties = {
				button_text = "[Dev]  Unlock MLG options",
				button_action_func = UnlockMLGOptions,
				height = 28
			}
		}
	end
	return f26_local3
end

function OnMapSelection( f35_arg0, f35_arg1 )
	LUI.FlowManager.RequestAddMenu( f35_arg0, "survival_level_select", true, f35_arg1.controller, false )
end

function SurvivalGameSetupMenuOptionsFeeder( f36_arg0 )
	local f36_local0 = Engine.Localize( "@MENU_MAP" )
	local f36_local1 = Engine.Localize( "@LUA_MENU_MAP_DESC" )
	if Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost() then
		f36_local0 = Engine.Localize( "@MENU_MAPS" )
	end
	Survival.UpdateMapName()
	local f36_local2 = Lobby.GetMapName()
	local f36_local3 = {
		[#f36_local3 + 1] = {
			type = "UIGenericButton",
			id = "maps_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Info,
				button_text = f36_local0,
				desc_text = f36_local1,
				button_display_func = function ()
					return f36_local2
				end,
				button_action_func = OnMapSelection
			}
		},
		[#f36_local3 + 1] = {
			type = "UIGenericButton",
			id = "difficulty_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_DIFFICULTY" ),
				button_display_func = Survival.DifficultyButtonText,
				button_left_func = Survival.DifficultyButtonChangeLeft,
				button_right_func = Survival.DifficultyButtonChangeRight,
				button_over_func = MBh.EmitEventToRoot( {
					name = "lobby_slide_disable",
					dispatchChildren = true,
					immediate = true
				} ),
				desc_text = ""
			}
		},
		[#f36_local3 + 1] = {
			type = "UIGenericButton",
			id = "support_drops_mode_button_id",
			properties = {
				variant = GenericButtonSettings.Variants.Select,
				button_text = Engine.Localize( "@LUA_MENU_SUPPORT_DROPS" ),
				button_display_func = Survival.SupportDropsButtonText,
				button_left_func = Survival.SupportDropsButtonChange,
				button_right_func = Survival.SupportDropsButtonChange,
				button_over_func = MBh.EmitEventToRoot( {
					name = "lobby_slide_disable",
					dispatchChildren = true,
					immediate = true
				} ),
				desc_text = ""
			}
		}
	}
	AddPrivacyOption( f36_local3, f36_arg0 )
	return f36_local3
end

function ZombiesGameSetupMenuOptionsFeeder( f38_arg0 )
	local f38_local0 = {}
	local f38_local1 = Engine.Localize( "@MENU_MAP" )
	local f38_local2 = SetupMapAction
	local f38_local3 = Lobby.GetMapName()
	f38_local0[#f38_local0 + 1] = {
		type = "UIGenericButton",
		id = "maps_button_id",
		properties = {
			variant = GenericButtonSettings.Variants.Info,
			button_text = f38_local1,
			button_display_func = function ()
				return f38_local3
			end,
			button_action_func = f38_local2
		}
	}
	AddPrivacyOption( f38_local0, f38_arg0 )
	return f38_local0
end

function gamesetup_menu_main()
	local f40_local0 = {
		type = "UIElement",
		id = "gamesetup_menu_main_root",
		properties = {
			isSoloMode = false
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
			menu_create = GameSetupMenuCreate,
			bot_button_refresh = BotButtonRefresh
		}
	}
	local f40_local1 = {}
	local f40_local2 = {
		type = "generic_menu_title",
		id = "system_link_menu_title",
		properties = {
			menu_title = Engine.Localize( "@LUA_MENU_GAME_SETUP_CAPS" )
		}
	}
	local f40_local3 = {
		type = "gamesetup_menu_options",
		id = "gamesetup_menu_options_id",
		properties = {
			isSoloMode = MBh.Property( "isSoloMode" )
		}
	}
	if not Engine.IsSurvivalMode() or not SurvivalGameSetupMenuOptionsFeeder then
		local f40_local4 = Engine.IsZombiesMode()
		local f40_local5 = ZombiesGameSetupMenuOptionsFeeder
		local f40_local6 = GameSetupMenuOptionsFeeder
	end
	f40_local3.childrenFeeder = f40_local4 and f40_local5 or f40_local6
	f40_local3.handlers = {
		mode_changed = function ( f41_arg0, f41_arg1 )
			f41_arg0:processEvent( {
				name = "content_refresh",
				dispatchChildren = true
			} )
		end
	}
	local f40_local7 = {
		type = "UIBindButton",
		id = "gamesetup_bind_buttons_id",
		handlers = {
			button_secondary = function ( f42_arg0, f42_arg1 )
				if PersistentBackground.IsCurrent( PersistentBackground.Variants.OptionsBackground ) then
					PersistentBackground.Hide( PersistentBackground.Duration )
				elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
					PersistentBackground.PopStackedBackground()
				end
				if JIP.CurAllowed ~= JIP.InitAllowed then
					Engine.Exec( "xtogprivateslots; xsessionupdate;" )
				end
				JIP.InitAllowed = nil
				JIP.CurAllowed = nil
				LUI.FlowManager.RequestLeaveMenu( f42_arg0 )
			end
		}
	}
	local f40_local8 = {
		type = "button_helper_text_main",
		id = "gamesetup_button_helper_text_id"
	}
	local f40_local9 = {
		type = "online_friends_widget",
		id = "online_friends_widget_id"
	}
	local f40_local10 = {
		type = "UIBindButton",
		id = "save_recipe_bind",
		handlers = {
			button_select = SaveRecipeToMyModes
		}
	}
	local f40_local11 = {
		type = Engine.IsSurvivalMode() and "button_desc_text" or "UIText",
		id = "setup_desc_text_id",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = false,
				left = DesignGridDims.horz_gutter,
				bottom = -S1MenuDims.safe_area_vert,
				top = -S1MenuDims.safe_area_vert - CoD.TextSettings.TitleFontSmall.Height
			}
		}
	}
	f40_local1[1] = f40_local2
	f40_local1[2] = f40_local3
	f40_local1[3] = f40_local7
	f40_local1[4] = f40_local8
	f40_local1[5] = f40_local9
	f40_local1[6] = f40_local10
	f40_local1[7] = f40_local11
	f40_local0.children = f40_local1
	return f40_local0
end

function gamesetup_menu_options()
	return {
		type = "UIVerticalList",
		focusable = true,
		states = {
			default = {
				alignment = LUI.Alignment.Top,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = GenericMenuDims.menu_left,
				right = GenericMenuDims.menu_right_wide,
				top = GenericMenuDims.menu_top,
				bottom = GenericMenuDims.menu_bottom
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "gamesetup_menu_main", gamesetup_menu_main )
LUI.MenuBuilder.registerDef( "gamesetup_menu_options", gamesetup_menu_options )
VLobby.InitMenuMode( "gamesetup_menu_main", VirtualLobbyModes.LUI_MODE_OBSCURED )
LockTable( _M )
