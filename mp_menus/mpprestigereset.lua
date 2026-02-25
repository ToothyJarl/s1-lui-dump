local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function prestigeresetaction( f1_arg0, f1_arg1 )
	local f1_local0 = f1_arg0.properties.callback_params.lootName
	if f1_local0 ~= nil then
		f1_arg0.properties.callback_params:PerformPermanentUnlock( f1_arg1, f1_local0 )
		local f1_local1 = LUI.MOTD.GetMOTDPlayerData( f1_arg1.controller )
		Lobby.ExecPrestigeReset( f1_arg1.controller )
		InitChallengeData( f1_arg1.controller, true )
		LUI.MOTD.RestoreMOTDPlayerData( f1_arg1.controller, f1_local1 )
		AAR.ClearAAR()
		LUI.ComScore.LogPrestige( f1_arg1.controller )
	end
	LUI.FlowManager.RequestRestoreMenu( f1_arg0, "PrestigeFanfare", true, f1_arg1.controller, true )
end

function prestigereset3()
	return {
		type = "generic_yesno_popup",
		id = "prestige_reset_popup_3",
		properties = {
			message_text = Engine.Localize( "@MENU_PRESTIGE_RESET_WARNING3" ),
			popup_title = Engine.Localize( "@MENU_PRESTIGE_RESET_TITLE3" ),
			yes_action = prestigeresetaction,
			yes_text = Engine.Localize( "@MENU_PRESTIGE_ENTER" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function prestigereset2()
	local f3_local0 = CombatRecord.GetRankInfo( Engine.GetFirstActiveController() )
	local f3_local1 = f3_local0.prestige + 1
	local f3_local2 = Rank.GetMasterPrestigeLevel()
	local f3_local3 = nil
	if f3_local2 < f3_local1 and Engine.GetDvarBool( "useGrandMasterPrestigeDef" ) then
		f3_local3 = Engine.Localize( "@MENU_PRESTIGE_GM_RESET_WARNING2" )
	else
		f3_local3 = Engine.Localize( "@MENU_PRESTIGE_RESET_WARNING2" )
	end
	return {
		type = "generic_yesno_popup",
		id = "prestige_reset_popup_2",
		properties = {
			message_text = f3_local3,
			popup_title = Engine.Localize( "@MENU_PRESTIGE_RESET_TITLE2" ),
			yes_action = MBh.OpenMenu( "menu_unlock_gear", true ),
			yes_text = Engine.Localize( "@LUA_MP_FRONTEND_PRESTIGE_UNLOCK_GEAR" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function prestigereset()
	local f4_local0 = CombatRecord.GetRankInfo( Engine.GetFirstActiveController() )
	local f4_local1 = f4_local0.prestige + 1
	local f4_local2 = Rank.GetMasterPrestigeLevel()
	local f4_local3 = nil
	if f4_local2 < f4_local1 and Engine.GetDvarBool( "useGrandMasterPrestigeDef" ) then
		f4_local3 = Engine.Localize( "@MENU_PRESTIGE_GM_RESET_WARNING1" )
	else
		f4_local3 = Engine.Localize( "@MENU_PRESTIGE_RESET_WARNING1" )
	end
	return {
		type = "generic_yesno_popup",
		id = "prestige_reset_popup",
		properties = {
			message_text = f4_local3,
			popup_title = Engine.Localize( "@MENU_PRESTIGE_RESET_TITLE1" ),
			yes_action = MBh.PopupMenu( "prestige_reset2", true ),
			yes_text = Engine.Localize( "@MENU_PRESTIGE_RESET_TITLE2" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

LUI.MenuBuilder.registerDef( "prestige_reset", prestigereset )
LUI.MenuBuilder.registerDef( "prestige_reset2", prestigereset2 )
LUI.MenuBuilder.registerDef( "prestige_reset3", prestigereset3 )
LockTable( _M )
