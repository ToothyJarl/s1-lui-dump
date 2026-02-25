local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPGameSetupOptionsMenu = InheritFrom( LUI.GroupedOptionsBase )
FFAGameType = "dm"
TDMGametype = "war"
TWARGametype = "twar"
BALLGametype = "ball"
SDGameType = "sd"
DomGameType = "dom"
ConfGameType = "conf"
SRGameType = "sr"
CTFGameType = "ctf"
HPGameType = "hp"
SafeguardGameType = "horde"
InfectGameType = "infect"
GunGameType = "gun"
Category = {
	Game = 1,
	General = 2,
	Spawn = 3,
	HealthDamage = 4,
	CustomClasses = 5,
	PresetClasses = 6
}
ForcedSettings = {
	WinByCaptures = {
		scoreLimit = 0
	},
	Hardcore = {
		ffType = 1,
		maxHealth = 30,
		respawnDelay = 10,
		spectateModeAllowed = 0,
		showKillcam = false,
		radarAlwaysOn = false,
		healthRegen = 0,
		chatterDisabled = true
	}
}
GameTypeRefCol = 0
GameTypeNameCol = 1
GameTypeDescCol = 2
GameTypeImageCol = 3
function GetCurrentGameTypeLocalizedInfo( f1_arg0 )
	local f1_local0 = Engine.TableLookup( "mp/gameTypesTable.csv", GameTypeRefCol, GetCurrentGameType(), f1_arg0 )
	local f1_local1 = "@"
	local f1_local2
	if f1_arg0 == GameTypeNameCol then
		f1_local2 = "_CAPS"
		if not f1_local2 then
		
		else
			local f1_local3
			if f1_local0 then
				f1_local3 = Engine.Localize( f1_local1 .. f1_local0 .. f1_local2 )
				if not f1_local3 then
				
				else
					return f1_local3
				end
			end
			f1_local3 = "GAMETYPE NOT FOUND"
		end
	end
	f1_local2 = ""
end

function GetGameTypeIcon()
	local f2_local0 = GetCurrentGameType()
	assert( f2_local0, "GAMETYPE NOT FOUND" )
	local f2_local1 = Engine.TableLookup( "mp/gameTypesTable.csv", GameTypeRefCol, f2_local0, GameTypeImageCol )
	local f2_local2
	if f2_local1 then
		f2_local2 = RegisterMaterial( f2_local1 )
		if not f2_local2 then
		
		else
			return f2_local2
		end
	end
	f2_local2 = RegisterMaterial( "icon_playlist_generic" )
end

function CreateDefaultClassesAction( f3_arg0, f3_arg1 )
	local f3_local0 = false
	local f3_local1 = true
	local f3_local2 = {
		editMatchPresets = true
	}
	Cac.SetSelectedControllerIndex( f3_arg1.controller )
	LUI.FlowManager.RequestAddMenu( f3_arg0, "CacMenu", f3_local1, f3_arg1.controller, f3_local0, f3_local2 )
end

function SaveRecipeToMyModes( f4_arg0, f4_arg1 )
	MatchRules.OpenSelectionMenu( f4_arg1.controller, {
		savedMode = "save",
		menuAction = "save",
		menu_title = Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_MY_MODES" ) ),
		return_menu = "settings_recipe_rules_base"
	} )
end

function IsHardcoreModeFunc()
	return MatchRules.GetData( "commonOption", "hardcoreModeOn" )
end

function IsUsingWaveSpawning()
	return MatchRules.GetData( "commonOption", "waveRespawnDelay" ) > 0
end

function LockSpectatingPOV()
	return IsHardcoreModeFunc() or MatchRules.GetData( "commonOption", "spectateModeAllowed" ) == 0
end

function TeamKillDisableFunc()
	local f8_local0 = MatchRules.GetData( "commonOption", "ffType" )
	local f8_local1
	if f8_local0 ~= 0 and f8_local0 ~= 2 then
		f8_local1 = false
	else
		f8_local1 = true
	end
	return f8_local1
end

function OptionsLockedForMLG()
	local f9_local0 = LUI.mp_menus.MPGameSetupMenu.DevMLGOptionsUnlocked
	if not f9_local0 then
		f9_local0 = Engine.GetDvarBool( "lui_mlg_rules_unlocked" )
	end
	local f9_local1
	if not f9_local0 then
		f9_local1 = MLG.AreMLGRulesEnabled()
	else
		f9_local1 = false
	end
	return f9_local1
end

function OptionFactory( f10_arg0, f10_arg1, f10_arg2, f10_arg3, f10_arg4, f10_arg5, f10_arg6, f10_arg7 )
	local f10_local0 = function ()
		local f11_local0 = 1
		local f11_local1 = MatchRules.GetData( f10_arg0, f10_arg1 )
		for f11_local5, f11_local6 in pairs( f10_arg3 ) do
			if f11_local6.value == f11_local1 then
				return f11_local5
			end
		end
		DebugPrint( "MatchRules data matched no option, default to option 1: " .. f10_arg0 .. " " .. f10_arg1 )
		return 1
	end
	
	local f10_local1 = function ( f12_arg0, f12_arg1 )
		MatchRules.SetData( f10_arg0, f10_arg1, f10_arg3[f12_arg1].value )
		f12_arg0:dispatchEventToRoot( {
			name = "rule_changed_" .. f10_arg0 .. "_" .. f10_arg1,
			immediate = true
		} )
		f12_arg0:dispatchEventToRoot( {
			name = "content_refresh",
			immediate = true
		} )
		f12_arg0:dispatchEventToRoot( {
			name = "refresh_disabled",
			immediate = true
		} )
	end
	
	return {
		type = "UIGenericButton",
		id = "option_" .. f10_arg0 .. "_" .. f10_arg1,
		disabledFunc = function ( f13_arg0, f13_arg1 )
			if not f10_arg6 and OptionsLockedForMLG() then
				return true
			elseif f10_arg4 then
				return f10_arg4( f13_arg0, f13_arg1 )
			else
				return false
			end
		end
		,
		audio = {
			button_over = CoD.SFX.SubMenuMouseOver
		},
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			variant = GenericButtonSettings.Variants.Select,
			button_text = Engine.Localize( f10_arg2 ),
			text_padding_with_content = 10,
			text_align_with_content = LUI.Alignment.Left,
			button_display_func = function ( f14_arg0, f14_arg1 )
				if f10_arg7 ~= nil then
					local f14_local0 = f10_arg7( f14_arg0, f14_arg1 )
					if f14_local0 ~= nil then
						return Engine.Localize( f14_local0 )
					end
				end
				local f14_local0 = f10_local0()
				return Engine.Localize( f10_arg3[f10_local0()].text )
			end
			,
			button_left_func = function ( f15_arg0, f15_arg1 )
				f10_local1( f15_arg0, 1 + (#f10_arg3 + f10_local0() - 1 - 1) % #f10_arg3 )
			end
			,
			button_right_func = function ( f16_arg0, f16_arg1 )
				f10_local1( f16_arg0, 1 + (f10_local0() - 1 + 1) % #f10_arg3 )
			end
			
		},
		handlers = f10_arg5 or {}
	}
end

function ChangeForcedSettings( f17_arg0, f17_arg1, f17_arg2 )
	local f17_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f17_arg0 )
	if f17_local0.savedSettings == nil then
		f17_local0.savedSettings = {}
	end
	if f17_arg2 then
		local f17_local1 = ForcedSettings[f17_arg1]
		local f17_local2 = {}
		f17_local0.savedSettings[f17_arg1] = f17_local2
		for f17_local6, f17_local7 in pairs( f17_local1 ) do
			f17_local2[f17_local6] = MatchRules.GetData( "commonOption", f17_local6 )
			MatchRules.SetData( "commonOption", f17_local6, f17_local7 )
		end
	else
		local f17_local1 = f17_local0.savedSettings[f17_arg1]
		if f17_local1 == nil then
			return 
		end
		for f17_local5, f17_local6 in pairs( f17_local1 ) do
			MatchRules.SetData( "commonOption", f17_local5, f17_local6 )
		end
	end
end

function OnCTFWinConditionChanged( f18_arg0, f18_arg1 )
	ChangeForcedSettings( f18_arg0, "WinByCaptures", MatchRules.GetData( "ctfData", "winByCaptures" ) )
end

function IsCTFCaptureLimitDisabled()
	return MatchRules.GetData( "ctfData", "winByCaptures" )
end

function GameOptionsFeeder()
	local f20_local0 = {}
	local f20_local1 = GetCurrentGameType()
	local f20_local2 = function ()
		return true
	end
	
	if f20_local1 == FFAGameType or f20_local1 == TDMGametype or f20_local1 == TWARGametype or f20_local1 == BALLGametype or f20_local1 == DomGameType or f20_local1 == ConfGameType or f20_local1 == CTFGameType or f20_local1 == HPGameType or f20_local1 == GunGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "timeLimit", "@LUA_MENU_RULES_TIME_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_5MINUTES",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_10MINUTES",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_20MINUTES",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30MINUTES",
				value = 30
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "roundLength", "@LUA_MENU_RULES_ROUND_LENGTH", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1MINUTE",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_1_25MINUTES",
				value = 1.25
			},
			{
				text = "@LUA_MENU_RULES_1_5MINUTES",
				value = 1.5
			},
			{
				text = "@LUA_MENU_RULES_2_5MINUTES",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_3MINUTES",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_5MINUTES",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_8MINUTES",
				value = 8
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "roundLength", "@LUA_MENU_RULES_ROUND_LENGTH", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1MINUTE",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_1_25MINUTES",
				value = 1.25
			},
			{
				text = "@LUA_MENU_RULES_1_5MINUTES",
				value = 1.5
			},
			{
				text = "@LUA_MENU_RULES_2_5MINUTES",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_3MINUTES",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_5MINUTES",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_8MINUTES",
				value = 8
			}
		} )
	end
	if f20_local1 == FFAGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_10POINTS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15POINTS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_30POINTS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_50POINTS",
				value = 50
			},
			{
				text = "@LUA_MENU_RULES_75POINTS",
				value = 75
			}
		} )
	end
	if f20_local1 == TWARGametype then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1POINT",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_3POINTS",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_5POINTS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_10POINTS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15POINTS",
				value = 15
			}
		} )
	end
	if f20_local1 == TDMGametype or f20_local1 == OrbitalGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_20POINTS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_50POINTS",
				value = 50
			},
			{
				text = "@LUA_MENU_RULES_75POINTS",
				value = 75
			},
			{
				text = "@LUA_MENU_RULES_100POINTS",
				value = 100
			},
			{
				text = "@LUA_MENU_RULES_150POINTS",
				value = 150
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1POINT",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2POINTS",
				value = 2
			},
			{
				text = "@LUA_MENU_RULES_4POINTS",
				value = 4
			},
			{
				text = "@LUA_MENU_RULES_6POINTS",
				value = 6
			},
			{
				text = "@LUA_MENU_RULES_8POINTS",
				value = 8
			},
			{
				text = "@LUA_MENU_RULES_12POINTS",
				value = 12
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1POINT",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2POINTS",
				value = 2
			},
			{
				text = "@LUA_MENU_RULES_4POINTS",
				value = 4
			},
			{
				text = "@LUA_MENU_RULES_6POINTS",
				value = 6
			},
			{
				text = "@LUA_MENU_RULES_8POINTS",
				value = 8
			},
			{
				text = "@LUA_MENU_RULES_12POINTS",
				value = 12
			}
		} )
	end
	if f20_local1 == DomGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_50POINTS",
				value = 50
			},
			{
				text = "@LUA_MENU_RULES_100POINTS",
				value = 100
			},
			{
				text = "@LUA_MENU_RULES_200POINTS",
				value = 200
			},
			{
				text = "@LUA_MENU_RULES_500POINTS",
				value = 500
			},
			{
				text = "@LUA_MENU_RULES_750POINTS",
				value = 750
			}
		} )
	end
	if f20_local1 == ConfGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_10POINTS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_30POINTS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_65POINTS",
				value = 65
			},
			{
				text = "@LUA_MENU_RULES_80POINTS",
				value = 80
			},
			{
				text = "@LUA_MENU_RULES_100POINTS",
				value = 100
			}
		} )
	end
	if f20_local1 == InfectGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			}
		}, f20_local2 )
	end
	if f20_local1 == BlitzGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_4POINTS",
				value = 4
			},
			{
				text = "@LUA_MENU_RULES_6POINTS",
				value = 6
			},
			{
				text = "@LUA_MENU_RULES_10POINTS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_16POINTS",
				value = 16
			},
			{
				text = "@LUA_MENU_RULES_20POINTS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30POINTS",
				value = 30
			}
		} )
	end
	if f20_local1 == CTFGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_CAPTURE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_3POINTS",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_5POINTS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_10POINTS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_20POINTS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30POINTS",
				value = 30
			}
		}, IsCTFCaptureLimitDisabled )
	end
	if f20_local1 == HPGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_75POINTS",
				value = 75
			},
			{
				text = "@LUA_MENU_RULES_150POINTS",
				value = 150
			},
			{
				text = "@LUA_MENU_RULES_250POINTS",
				value = 250
			},
			{
				text = "@LUA_MENU_RULES_300POINTS",
				value = 300
			},
			{
				text = "@LUA_MENU_RULES_500POINTS",
				value = 500
			}
		} )
	end
	if f20_local1 == BALLGametype then
		f20_local0[#f20_local0 + 1] = OptionFactory( "commonOption", "scoreLimit", "@LUA_MENU_RULES_SCORE_LIMIT", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_10POINTS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_20POINTS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30POINTS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_40POINTS",
				value = 40
			},
			{
				text = "@LUA_MENU_RULES_50POINTS",
				value = 50
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "bombTimer", "@LUA_MENU_RULES_BOMB_TIMER", {
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_45SECONDS",
				value = 45
			},
			{
				text = "@LUA_MENU_RULES_1MINUTE",
				value = 60
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "bombTimer", "@LUA_MENU_RULES_BOMB_TIMER", {
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_45SECONDS",
				value = 45
			},
			{
				text = "@LUA_MENU_RULES_1MINUTE",
				value = 60
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "plantTime", "@LUA_MENU_RULES_PLANT_TIME", {
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "plantTime", "@LUA_MENU_RULES_PLANT_TIME", {
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "defuseTime", "@LUA_MENU_RULES_DEFUSE_TIME", {
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "defuseTime", "@LUA_MENU_RULES_DEFUSE_TIME", {
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "multiBomb", "@LUA_MENU_RULES_MULTI_BOMB", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "multiBomb", "@LUA_MENU_RULES_MULTI_BOMB", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "roundSwitch", "@LUA_MENU_RULES_ROUND_SWITCH", {
			{
				text = "@LUA_MENU_RULES_NEVER",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_EVERY_ROUND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_EVERY_2ROUNDS",
				value = 2
			},
			{
				text = "@LUA_MENU_RULES_EVERY_3ROUNDS",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_EVERY_4ROUNDS",
				value = 4
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "roundSwitch", "@LUA_MENU_RULES_ROUND_SWITCH", {
			{
				text = "@LUA_MENU_RULES_NEVER",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_EVERY_ROUND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_EVERY_2ROUNDS",
				value = 2
			},
			{
				text = "@LUA_MENU_RULES_EVERY_3ROUNDS",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_EVERY_4ROUNDS",
				value = 4
			}
		} )
	end
	if f20_local1 == SDGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "sdData", "silentPlant", "@LUA_MENU_RULES_SILENT_PLANT", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		} )
	end
	if f20_local1 == SRGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "srData", "silentPlant", "@LUA_MENU_RULES_SILENT_PLANT", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		} )
	end
	if f20_local1 == SafeguardGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "hordeData", "difficulty", "@LUA_MENU_SAFEGUARD_MODE_TYPE", {
			{
				text = "@LUA_MENU_BOTS_REGULAR",
				value = 0
			},
			{
				text = "@LUA_MENU_BOTS_HARDENED",
				value = 1
			},
			{
				text = "@LUA_MENU_BOTS_VETERAN",
				value = 2
			}
		} )
	end
	if f20_local1 == BALLGametype then
		f20_local0[#f20_local0 + 1] = OptionFactory( "ballData", "numBalls", "@LUA_MENU_RULES_NUM_BALLS", {
			{
				text = "@LUA_MENU_1",
				value = 1
			},
			{
				text = "@LUA_MENU_2",
				value = 2
			},
			{
				text = "@LUA_MENU_3",
				value = 3
			},
			{
				text = "@LUA_MENU_4",
				value = 4
			},
			{
				text = "@LUA_MENU_5",
				value = 5
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ballData", "armorValue", "@LUA_MENU_RULES_CARRIER_ARMOR", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_HALF",
				value = 50
			},
			{
				text = "@LUA_MENU_RULES_NORMAL",
				value = 100
			},
			{
				text = "@LUA_MENU_RULES_DOUBLE",
				value = 200
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ballData", "carryScore", "@LUA_MENU_RULES_CARRY_SCORE", {
			{
				text = "@LUA_MENU_1",
				value = 1
			},
			{
				text = "@LUA_MENU_2",
				value = 2
			},
			{
				text = "@LUA_MENU_3",
				value = 3
			},
			{
				text = "@LUA_MENU_4",
				value = 4
			},
			{
				text = "@LUA_MENU_5",
				value = 5
			},
			{
				text = "@LUA_MENU_6",
				value = 6
			},
			{
				text = "@LUA_MENU_7",
				value = 7
			},
			{
				text = "@LUA_MENU_8",
				value = 8
			},
			{
				text = "@LUA_MENU_9",
				value = 9
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ballData", "throwScore", "@LUA_MENU_RULES_THROW_SCORE", {
			{
				text = "@LUA_MENU_1",
				value = 1
			},
			{
				text = "@LUA_MENU_2",
				value = 2
			},
			{
				text = "@LUA_MENU_3",
				value = 3
			},
			{
				text = "@LUA_MENU_4",
				value = 4
			},
			{
				text = "@LUA_MENU_5",
				value = 5
			},
			{
				text = "@LUA_MENU_6",
				value = 6
			},
			{
				text = "@LUA_MENU_7",
				value = 7
			},
			{
				text = "@LUA_MENU_8",
				value = 8
			},
			{
				text = "@LUA_MENU_9",
				value = 9
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ballData", "ballResetTime", "@LUA_MENU_RULES_RESET_TIME", {
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_45SECONDS",
				value = 45
			},
			{
				text = "@LUA_MENU_RULES_1MINUTE",
				value = 60
			}
		} )
	end
	if f20_local1 == TWARGametype then
		if not Engine.IsCurrentGen() then
			f20_local0[#f20_local0 + 1] = OptionFactory( "twarData", "numMinions", "@LUA_MENU_RULES_MINIONS", {
				{
					text = "@LUA_MENU_DISABLED",
					value = 0
				},
				{
					text = "@LUA_MENU_ENABLED",
					value = 12
				}
			} )
		end
		f20_local0[#f20_local0 + 1] = OptionFactory( "twarData", "captureTime", "@LUA_MENU_RULES_CAPTURE_TIME", {
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_45SECONDS",
				value = 45
			},
			{
				text = "@LUA_MENU_RULES_1MINUTE",
				value = 60
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "twarData", "numFlags", "@LUA_MENU_RULES_NUM_FLAGS", {
			{
				text = "@LUA_MENU_1",
				value = 1
			},
			{
				text = "@LUA_MENU_3",
				value = 3
			},
			{
				text = "@LUA_MENU_5",
				value = 5
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "twarData", "numOTFlags", "@LUA_MENU_RULES_NUM_OT_FLAGS", {
			{
				text = "@LUA_MENU_1",
				value = 1
			},
			{
				text = "@LUA_MENU_3",
				value = 3
			},
			{
				text = "@LUA_MENU_5",
				value = 5
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "twarData", "hideMomentumBar", "@LUA_MENU_RULES_SHOW_MOMENTUM", {
			{
				text = "@LUA_MENU_ENABLED",
				value = false
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = true
			}
		} )
	end
	if f20_local1 == GunGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "gunData", "setbackLevels", "@LUA_MENU_RULES_SETBACK_LEVELS", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_1",
				value = 1
			},
			{
				text = "@LUA_MENU_2",
				value = 2
			},
			{
				text = "@LUA_MENU_3",
				value = 3
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "gunData", "progression", "@LUA_MENU_RULES_GUN_PROGRESSION", {
			{
				text = "@LUA_MENU_RULES_NORMAL",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_GUN_CQC",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_GUN_SNIPER",
				value = 2
			},
			{
				text = "@LUA_MENU_RANDOM",
				value = 3
			}
		} )
	elseif f20_local1 == CTFGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "ctfData", "winByCaptures", "@LUA_MENU_RULES_WIN_CONDITION", {
			{
				text = "@LUA_MENU_RULES_ROUNDS_WON",
				value = false
			},
			{
				text = "@LUA_MENU_RULES_FLAG_CAPTURES",
				value = true
			}
		}, nil, {
			rule_changed_ctfData_winByCaptures = OnCTFWinConditionChanged
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ctfData", "returnTime", "@LUA_MENU_RULES_RETURN_TIME", {
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			},
			{
				text = "@LUA_MENU_RULES_45SECONDS",
				value = 45
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ctfData", "pickupTime", "@LUA_MENU_RULES_PICKUP_TIME", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "ctfData", "enemyCarrierIcon", "@LUA_MENU_RULES_CARRIER_ICON", {
			{
				text = "@LUA_MENU_ENABLED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_DELAYED",
				value = 1
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = 2
			}
		} )
	elseif f20_local1 == DomGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "domData", "captureTime", "@LUA_MENU_RULES_CAPTURE_TIME", {
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "domData", "allowNeutral", "@LUA_MENU_RULES_ALLOW_NEUTRAL", {
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "domData", "halfTimeSwitchSides", "@LUA_MENU_RULES_HALFTIME_SWITCH_SIDES", {
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			}
		} )
	elseif f20_local1 == HPGameType then
		f20_local0[#f20_local0 + 1] = OptionFactory( "hpData", "initDelay", "@LUA_MENU_RULES_ACTIVE_DELAY", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			}
		} )
		f20_local0[#f20_local0 + 1] = OptionFactory( "hpData", "randomZones", "@LUA_MENU_RULES_LOCATION_ORDER", {
			{
				text = "@LUA_MENU_RULES_NORMAL",
				value = false
			},
			{
				text = "@LUA_MENU_RANDOM",
				value = true
			}
		} )
	end
	return f20_local0
end

function PresetClassesOptionsFeeder()
	local f22_local0 = {
		[#f22_local0 + 1] = {
			type = "UIGenericButton",
			id = "create_default_classes",
			disabledFunc = OptionsLockedForMLG,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				variant = GenericButtonSettings.Variants.Info,
				button_display_func = function ( f23_arg0, f23_arg1 )
					local f23_local0 = Cac.HasCustomClasses( "defaultClassesTeam1" )
					if not f23_local0 then
						f23_local0 = Cac.HasCustomClasses( "defaultClassesTeam2" )
					end
					local f23_local1
					if f23_local0 then
						f23_local1 = Engine.Localize( "MENU_CUSTOM" )
						if not f23_local1 then
						
						else
							return f23_local1
						end
					end
					f23_local1 = Engine.Localize( "@LUA_MENU_DEFAULT" )
				end,
				button_text = Engine.Localize( "@LUA_MENU_RULES_EDIT_DEF_CLASSES" ),
				button_action_func = CreateDefaultClassesAction
			},
			handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" )
			}
		}
	}
	return f22_local0
end

function AreRestrictionsDisabled()
	if OptionsLockedForMLG() then
		return true
	else
		return not MatchRules.AllowCustomClasses()
	end
end

function GetCategoryRestrictState( f25_arg0 )
	local f25_local0 = Cac.Restrict.CategData[f25_arg0]
	for f25_local1 = 1, #f25_local0.SubtypeData, 1 do
		local f25_local4 = LUI.mp_menus.MPCustomClassRestrictions.GetRestrictState( f25_arg0, f25_local1 )
		if f25_local4 ~= Cac.Restrict.State.AllowAll then
			return f25_local4
		end
	end
	return Cac.Restrict.State.AllowAll
end

function AddRestrictButton( f26_arg0, f26_arg1 )
	f26_arg0[#f26_arg0 + 1] = {
		type = "UIGenericButton",
		id = "restrict_btn_" .. f26_arg1,
		disabledFunc = AreRestrictionsDisabled,
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			variant = GenericButtonSettings.Variants.Info,
			button_display_func = function ( f27_arg0, f27_arg1 )
				if not MatchRules.AllowCustomClasses() then
					return Engine.Localize( "@LUA_MENU_RESTRICTED" )
				elseif GetCategoryRestrictState( f26_arg1 ) ~= Cac.Restrict.State.AllowAll then
					return Engine.Localize( "MENU_CUSTOM" )
				else
					return Engine.Localize( "@LUA_MENU_UNRESTRICTED" )
				end
			end,
			button_text = Engine.Localize( Cac.Restrict.CategData[f26_arg1].ActionText ),
			button_action_func = function ( f28_arg0, f28_arg1 )
				LUI.FlowManager.RequestAddMenu( f28_arg0, "ClassRestrictMenu", true, f28_arg1.controller, false, {
					category = f26_arg1
				} )
			end,
			text_padding_with_content = 10,
			text_align_with_content = LUI.Alignment.Left
		},
		handlers = {
			element_refresh = MBh.EmitEvent( "content_refresh" )
		}
	}
end

function CustomClassOptionsFeeder()
	local f29_local0 = {
		[#f29_local0 + 1] = OptionFactory( "commonOption", "allowCustomClasses", "@LUA_MENU_RULES_CUSTOM_CLASSES", {
			{
				text = "@LUA_MENU_YES",
				value = true
			},
			{
				text = "@LUA_MENU_NO",
				value = false
			}
		} )
	}
	local f29_local1 = {}
	for f29_local2 = 3, 20, 1 do
		f29_local1[#f29_local1 + 1] = {
			text = f29_local2,
			value = f29_local2
		}
	end
	f29_local0[#f29_local0 + 1] = OptionFactory( "commonOption", "classPickCount", "@LUA_MENU_RULES_CLASS_SELECTIONS", f29_local1, AreRestrictionsDisabled )
	for f29_local2 = 1, #Cac.Restrict.CategData, 1 do
		AddRestrictButton( f29_local0, f29_local2 )
	end
	return f29_local0
end

function GeneralOptionsFeeder()
	local f30_local0 = {}
	local f30_local1 = GetCurrentGameType()
	f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "preMatchTimer", "@LUA_MENU_RULES_PREMATCH_TIMER", {
		{
			text = "@LUA_MENU_RULES_15SECONDS",
			value = 15
		},
		{
			text = "@LUA_MENU_RULES_30SECONDS",
			value = 30
		},
		{
			text = "@LUA_MENU_RULES_45SECONDS",
			value = 45
		},
		{
			text = "@LUA_MENU_RULES_1MINUTE",
			value = 60
		}
	}, nil, nil, true )
	if IsGameTypeRoundBased( f30_local1 ) then
		f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "preRoundTimer", "@LUA_MENU_RULES_PREROUND_TIMER", {
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_25SECONDS",
				value = 25
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			}
		}, nil, nil, true )
	end
	f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "dynamicEventsType", "@LUA_MENU_RULES_DYNAMIC_EVENTS", {
		{
			text = "@LUA_MENU_ENABLED",
			value = 0
		},
		{
			text = "@LUA_MENU_DISABLED",
			value = 1
		}
	} )
	f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "mapStreaksDisabled", "@LUA_MENU_RULES_MAP_STREAKS", {
		{
			text = "@LUA_MENU_ENABLED",
			value = false
		},
		{
			text = "@LUA_MENU_DISABLED",
			value = true
		}
	} )
	if f30_local1 ~= SafeguardGameType then
		if IsCurrentGameTypeteamBased() and f30_local1 ~= InfectGameType then
			f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "switchTeamDisabled", "@LUA_MENU_RULES_TEAM_SWITCH", {
				{
					text = "@LUA_MENU_ENABLED",
					value = false
				},
				{
					text = "@LUA_MENU_DISABLED",
					value = true
				}
			} )
		end
		f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "spectateModeAllowed", "@LUA_MENU_RULES_SPECTATING", {
			{
				text = "@LUA_MENU_DISABLED",
				value = 0
			},
			{
				text = IsCurrentGameTypeteamBased() and "@LUA_MENU_RULES_TEAM_ONLY" or "@LUA_MENU_RULES_PLAYERS_ONLY",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_FREE",
				value = 2
			}
		}, IsHardcoreModeFunc )
		f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "spectateModePOV", "@LUA_MENU_RULES_SPECTATE_POV", {
			{
				text = "@LUA_MENU_RULES_FREE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_FIRST_PERSON",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_THIRD_PERSON",
				value = 2
			}
		}, LockSpectatingPOV )
		f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "showKillcam", "@LUA_MENU_RULES_KILLCAM", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		}, IsHardcoreModeFunc )
		f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "radarAlwaysOn", "@LUA_MENU_RULES_MINIMAP_RADAR", {
			{
				text = "@LUA_MENU_RULES_NORMAL",
				value = false
			},
			{
				text = "@LUA_MENU_RULES_ALWAYS_ON",
				value = true
			}
		}, IsHardcoreModeFunc )
	end
	f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "chatterDisabled", "@LUA_MENU_RULES_BATTLE_CHATTER", {
		{
			text = "@LUA_MENU_ENABLED",
			value = false
		},
		{
			text = "@LUA_MENU_DISABLED",
			value = true
		}
	}, IsHardcoreModeFunc )
	f30_local0[#f30_local0 + 1] = OptionFactory( "commonOption", "announcerDisabled", "@LUA_MENU_RULES_ANNOUNCER", {
		{
			text = "@LUA_MENU_ENABLED",
			value = false
		},
		{
			text = "@LUA_MENU_DISABLED",
			value = true
		}
	} )
	return f30_local0
end

function SpawnOptionsFeeder()
	local f31_local0 = {
		[#f31_local0 + 1] = OptionFactory( "commonOption", "respawnDelay", "@LUA_MENU_RULES_RESPAWN_DELAY", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			}
		} ),
		[#f31_local0 + 1] = OptionFactory( "commonOption", "forceRespawn", "@LUA_MENU_RULES_FORCE_RESPAWN", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		}, IsUsingWaveSpawning, nil, nil, function ()
			if IsUsingWaveSpawning() then
				return "@LUA_MENU_ENABLED"
			else
				
			end
		end
		 ),
		[#f31_local0 + 1] = OptionFactory( "commonOption", "waveRespawnDelay", "@LUA_MENU_RULES_WAVE_DELAY", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			}
		} ),
		[#f31_local0 + 1] = OptionFactory( "commonOption", "suicidePenalty", "@LUA_MENU_RULES_SUICIDE_PENALTY", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			}
		} )
	}
	if IsCurrentGameTypeteamBased() then
		f31_local0[#f31_local0 + 1] = OptionFactory( "commonOption", "teamKillPenalty", "@LUA_MENU_RULES_TEAMKILL_PENALTY", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			}
		}, TeamKillDisableFunc )
	end
	return f31_local0
end

function HealthDamageOptionsFeeder()
	local f33_local0 = {}
	local f33_local1 = GetCurrentGameType()
	if f33_local1 == TDMGametype or f33_local1 == DomGameType or f33_local1 == ConfGameType or f33_local1 == SDGameType then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "hardcoreModeOn", "@LUA_MENU_RULES_HARDCORE", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		}, nil, {
			rule_changed_commonOption_hardcoreModeOn = function ( f34_arg0, f34_arg1 )
				ChangeForcedSettings( f34_arg0, "Hardcore", IsHardcoreModeFunc() )
			end
		} )
	end
	f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "maxHealth", "@LUA_MENU_RULES_MAX_HEALTH", {
		{
			text = "30%",
			value = 30
		},
		{
			text = "50%",
			value = 50
		},
		{
			text = "@LUA_MENU_RULES_NORMAL",
			value = 100
		},
		{
			text = "130%",
			value = 130
		},
		{
			text = "150%",
			value = 150
		},
		{
			text = "200%",
			value = 200
		}
	}, IsHardcoreModeFunc )
	f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "healthRegen", "@LUA_MENU_RULES_HEALTH_REGEN", {
		{
			text = "@LUA_MENU_RULES_NONE",
			value = 0
		},
		{
			text = "@LUA_MENU_RULES_SLOW",
			value = 10
		},
		{
			text = "@LUA_MENU_RULES_NORMAL",
			value = 5
		},
		{
			text = "@LUA_MENU_RULES_FAST",
			value = 2
		}
	}, IsHardcoreModeFunc )
	if f33_local1 ~= SafeguardGameType and f33_local1 ~= InfectGameType and f33_local1 ~= GunGameType and IsCurrentGameTypeteamBased() then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "ffType", "@LUA_MENU_RULES_FRIENDLY_FIRE", {
			{
				text = "@LUA_MENU_DISABLED",
				value = 0
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = 1
			},
			{
				text = "@MPUI_RULES_REFLECT",
				value = 2
			},
			{
				text = "@MPUI_RULES_SHARED",
				value = 3
			}
		}, IsHardcoreModeFunc )
	end
	if f33_local1 ~= SafeguardGameType and f33_local1 ~= InfectGameType then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "numLives", "@LUA_MENU_RULES_NUMBER_OF_LIVES", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_ITEM_LIFE",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_ITEM_2LIVES",
				value = 2
			},
			{
				text = "@LUA_MENU_RULES_ITEM_3LIVES",
				value = 3
			},
			{
				text = "@LUA_MENU_RULES_ITEM_5LIVES",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_ITEM_9LIVES",
				value = 9
			}
		} )
	end
	if f33_local1 ~= SafeguardGameType and f33_local1 ~= InfectGameType and f33_local1 ~= GunGameType and IsCurrentGameTypeteamBased() then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "teamKillKickLimit", "@LUA_MENU_RULES_TEAMKILL_KICK", {
			{
				text = "@LUA_MENU_RULES_UNLIMITED",
				value = 0
			},
			{
				text = "1",
				value = 1
			},
			{
				text = "2",
				value = 2
			},
			{
				text = "3",
				value = 3
			},
			{
				text = "4",
				value = 4
			},
			{
				text = "5",
				value = 5
			}
		}, TeamKillDisableFunc )
	end
	if f33_local1 ~= SafeguardGameType then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "headshotsOnly", "@LUA_MENU_RULES_HEADSHOTS_ONLY", {
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			},
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			}
		} )
	end
	if f33_local1 ~= SafeguardGameType then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "grenadeGracePeriod", "@LUA_MENU_RULES_GRENADE_GRACE_PERIOD", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			}
		} )
	end
	if f33_local1 ~= SafeguardGameType and f33_local1 ~= InfectGameType then
		f33_local0[#f33_local0 + 1] = OptionFactory( "commonOption", "streakGracePeriod", "@LUA_MENU_RULES_STREAK_GRACE_PERIOD", {
			{
				text = "@LUA_MENU_RULES_NONE",
				value = 0
			},
			{
				text = "@LUA_MENU_RULES_1SECOND",
				value = 1
			},
			{
				text = "@LUA_MENU_RULES_2_5SECONDS",
				value = 2.5
			},
			{
				text = "@LUA_MENU_RULES_5SECONDS",
				value = 5
			},
			{
				text = "@LUA_MENU_RULES_7_5SECONDS",
				value = 7.5
			},
			{
				text = "@LUA_MENU_RULES_10SECONDS",
				value = 10
			},
			{
				text = "@LUA_MENU_RULES_15SECONDS",
				value = 15
			},
			{
				text = "@LUA_MENU_RULES_20SECONDS",
				value = 20
			},
			{
				text = "@LUA_MENU_RULES_30SECONDS",
				value = 30
			}
		} )
	end
	return f33_local0
end

function OptionsFeeder()
	local f35_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "settings_recipe_rules_base" )
	local f35_local1 = f35_local0.currentOptionsCategory
	if f35_local1 == Category.General then
		return GeneralOptionsFeeder()
	elseif f35_local1 == Category.Spawn then
		return SpawnOptionsFeeder()
	elseif f35_local1 == Category.HealthDamage then
		return HealthDamageOptionsFeeder()
	elseif f35_local1 == Category.CustomClasses then
		return CustomClassOptionsFeeder()
	elseif f35_local1 == Category.PresetClasses then
		return PresetClassesOptionsFeeder()
	elseif f35_local1 == Category.Game then
		return GameOptionsFeeder()
	else
		
	end
end

LUI.MPGameSetupOptionsMenu.OnRulesReset = function ( f36_arg0 )
	local f36_local0 = f36_arg0.subMenu
	f36_local0:processEvent( {
		name = "menu_refresh"
	} )
	f36_local0:processEvent( {
		name = "content_refresh"
	} )
end

LUI.MPGameSetupOptionsMenu.UpdateSubMenu = function ( f37_arg0, f37_arg1 )
	local f37_local0 = f37_arg0.subMenu
	f37_local0:processEvent( {
		name = "pre_menu_refresh",
		options_category = f37_arg1.category,
		categoryName = f37_arg1.label
	} )
	f37_local0:processEvent( {
		name = "menu_refresh"
	} )
	f37_local0:processEvent( {
		name = "content_refresh"
	} )
	OptionsWindowTitleUpdate( f37_local0 )
end

LUI.MPGameSetupOptionsMenu.OnMLGToggle = function ( f38_arg0 )
	local f38_local0 = f38_arg0.subMenu
	Engine.SetDvarBool( "lui_mlg_rules_unlocked", true )
	f38_local0:processEvent( {
		name = "menu_refresh"
	} )
	f38_local0:processEvent( {
		name = "content_refresh"
	} )
end

function OptionsWindowTitleUpdate( f39_arg0 )
	local f39_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f39_arg0 )
	local f39_local1 = ""
	if f39_local0.currentCategoryName then
		f39_local1 = Engine.ToUpperCase( Engine.Localize( f39_local0.currentCategoryName ) )
	end
	f39_arg0:processEvent( {
		name = "update_title",
		title_text = f39_local1
	} )
end

function PrepareMenuRefresh( f40_arg0, f40_arg1 )
	f40_arg0:closeChildren()
	local f40_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f40_arg0 )
	if f40_arg1.options_category then
		f40_local0.currentOptionsCategory = f40_arg1.options_category
		f40_local0.currentCategoryName = f40_arg1.categoryName
	end
end

function gamesetup_options_window()
	return {
		type = "UIElement",
		id = "gamesetup_options_window_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = LUI.GroupedOptionsBase.SubMenuTop,
				height = 99,
				left = LUI.GroupedOptionsBase.SubMenuLeft,
				width = 580
			}
		},
		handlers = {
			options_window_title_update = OptionsWindowTitleUpdate
		},
		children = {
			{
				type = "generic_menu_titlebar",
				id = "gamesetup_options_window_title",
				properties = {
					title_bar_text = ""
				},
				handlers = {
					menu_create = MBh.EmitEventToParent( "options_window_title_update" )
				}
			},
			{
				type = "UIVerticalList",
				id = "gamesetup_options_window_content",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight,
						bottom = 600
					}
				},
				handlers = {
					pre_menu_refresh = PrepareMenuRefresh
				},
				childrenFeeder = OptionsFeeder
			}
		}
	}
end

LUI.MPGameSetupOptionsMenu.AddCategory = function ( f42_arg0, f42_arg1, f42_arg2, f42_arg3, f42_arg4 )
	local f42_local0 = #f42_arg3 + 1
	f42_arg3[f42_local0] = f42_arg0:AddButton( f42_arg2, nil, nil, nil, false )
	f42_arg4[f42_local0] = {
		category = f42_arg1,
		label = f42_arg2
	}
end

LUI.MPGameSetupOptionsMenu.new = function ( f43_arg0, f43_arg1 )
	local f43_local0 = f43_arg1 or {}
	local f43_local1 = f43_local0.numDescriptionLines or 0
	local f43_local2 = LUI.GroupedOptionsBase.new( f43_arg0, {
		menu_title = GetCurrentGameTypeLocalizedInfo( GameTypeNameCol )
	} )
	f43_local2:setClass( LUI.MPGameSetupOptionsMenu )
	local f43_local3 = {}
	local f43_local4 = {}
	local f43_local5 = GetCurrentGameType()
	f43_local2:AddCategory( Category.Game, "@LUA_MENU_GAME_RULES", f43_local3, f43_local4 )
	f43_local2:AddCategory( Category.General, "@LUA_MENU_GENERAL_SETTINGS", f43_local3, f43_local4 )
	if f43_local5 ~= SafeguardGameType and f43_local5 ~= InfectGameType and f43_local5 ~= GunGameType then
		f43_local2:AddCategory( Category.Spawn, "@LUA_MENU_SPAWN_SETTINGS", f43_local3, f43_local4 )
	end
	f43_local2:AddCategory( Category.HealthDamage, "@LUA_MENU_HEALTH_AND_DAMAGE", f43_local3, f43_local4 )
	if f43_local5 ~= SafeguardGameType and f43_local5 ~= GunGameType then
		if f43_local5 ~= InfectGameType then
			f43_local2:AddCategory( Category.CustomClasses, "@MPUI_CUSTOM_CLASSES", f43_local3, f43_local4 )
		end
		f43_local2:AddCategory( Category.PresetClasses, "@LUA_MENU_PRESET_CLASSES", f43_local3, f43_local4 )
	end
	local f43_local6 = LUI.MenuBuilder.buildItemsForceNew( gamesetup_options_window(), {}, f43_local2, 0, false )
	f43_local6:close()
	f43_local2:InitOptionsMenu( f43_local3, f43_local4, f43_local6, f43_local1 )
	f43_local2:dispatchEventToRoot( {
		name = "set_button_info_text",
		text = GetCurrentGameTypeLocalizedInfo( GameTypeDescCol )
	} )
	f43_local2:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_select",
		helper_text = Engine.Localize( "@LUA_MENU_RECIPE_SAVE_CUSTOM" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f44_arg0, f44_arg1 )
		SaveRecipeToMyModes( f43_local2, f44_arg1 )
	end )
	f43_local2:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@LUA_MENU_RESET" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f45_arg0, f45_arg1 )
		LUI.FlowManager.RequestPopupMenu( f43_local2, "popup_reset_game_options", true, f45_arg1.controller )
	end )
	f43_local2:registerEventHandler( "rules_reset", function ( element, event )
		Engine.SetDvarBool( "lui_mlg_rules_unlocked", false )
		f43_local2:OnRulesReset()
	end )
	if MLG.AreMLGRulesEnabled() then
		f43_local2:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_start",
			helper_text = Engine.Localize( "@LUA_MENU_TOGGLE" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f47_arg0, f47_arg1 )
			if Engine.GetDvarBool( "lui_mlg_rules_unlocked" ) then
				LUI.FlowManager.RequestPopupMenu( f43_local2, "popup_reset_game_options", true, f47_arg1.controller )
			else
				f43_local2:OnMLGToggle()
			end
		end )
	end
	return f43_local2
end

LUI.MenuBuilder.registerDef( "gamesetup_options_window", gamesetup_options_window )
LUI.MenuBuilder.registerType( "settings_recipe_rules_base", LUI.MPGameSetupOptionsMenu.new )
LockTable( _M )
