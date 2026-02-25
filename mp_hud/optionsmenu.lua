local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function OnChooseClass( f1_arg0, f1_arg1 )
	LUI.FlowManager.RequestAddMenu( f1_arg0, "class_select_main", true, f1_arg1.controller )
end

function OnChangeTeam( f2_arg0, f2_arg1 )
	LUI.FlowManager.RequestAddMenu( f2_arg0, "team_select_main", true, f2_arg1.controller )
end

f0_local0 = function ( f3_arg0, f3_arg1 )
	LUI.FlowManager.RequestAddMenu( f3_arg0, "popup_mute_players", true, f3_arg1.controller )
end

f0_local1 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = Engine.GetOnlineGame()
	if f4_local0 then
		f4_local0 = not Engine.GetDvarBool( "xblive_privatematch" )
	end
	local f4_local1 = Engine.GetDvarBool( "sv_running" )
	if f4_local0 then
		LUI.FlowManager.RequestAddMenu( f4_arg0, "popup_leave_game", true, f4_arg1.controller )
	else
		LUI.FlowManager.RequestAddMenu( f4_arg0, "popup_end_game", true, f4_arg1.controller )
	end
end

function CanChooseClass()
	local f5_local0 = GameX.GetGameMode()
	local f5_local1 = Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f5_local0, GameTypesTable.Cols.ClassChoice ) == "1"
	local f5_local2 = Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f5_local0, GameTypesTable.Cols.TeamChoice ) == "1"
	local f5_local3 = GameX.IsRankedMatch()
	local f5_local4 = Game.GetPlayerTeam()
	if f5_local0 == "horde" or not f5_local1 or MLG.IsMLGSpectator() then
		return false
	elseif f5_local3 == true then
		return true
	elseif f5_local3 == false then
		if f5_local2 == true and (f5_local4 == Teams.allies or f5_local4 == Teams.axis) then
			return true
		elseif f5_local2 == false then
			return true
		end
	end
	return false
end

function LeaveThisMenu( f6_arg0, f6_arg1 )
	f6_arg0:dispatchEventToRoot( {
		name = "toggle_pause_off"
	} )
	LUI.FlowManager.RequestCloseAllMenus( f6_arg0 )
	Game.HandleLeavePauseMenu()
end

LUI.MenuBuilder.registerType( "mp_pause_menu", function ( f7_arg0, f7_arg1 )
	local f7_local0 = false
	if not GameX.IsRankedMatch() then
		local f7_local1 = GetPrivateMatchSpectateAllowedLevel()
		if f7_local1 == 0 then
			f7_local0 = 0 < Game.GetOmnvar( "ui_options_menu" )
		elseif f7_local1 == 1 then
			f7_local0 = Game.GetOmnvar( "ui_options_menu" ) == 1
		end
	end
	local f7_local1 = GameX.IsSplitscreen()
	local f7_local2 = LUI.inGameBase.new( f7_arg0, {
		menu_title = Engine.IsZombiesMode() and "@LUA_MENU_ZOMBIES_CAPS" or "@LUA_MENU_PAUSE_CAPS",
		disableBack = f7_local0
	} )
	local f7_local3 = nil
	if CanChooseClass() then
		f7_local3 = f7_local2:AddButton( "@LUA_MENU_CHOOSE_CLASS", OnChooseClass )
		f7_local3:rename( f7_arg0.type .. "_choose_class" )
	end
	if CanChangeTeam() and not Game.GetOmnvar( "ui_disable_team_change" ) then
		f7_local3 = f7_local2:AddButton( "@LUA_MENU_CHANGE_TEAM", OnChangeTeam )
		f7_local3:rename( f7_arg0.type .. "_change_team" )
	end
	local f7_local4 = f7_local2:AddOptionsButton( true )
	if f7_local1 then
		f7_local4.disabledFunc = GameX.IsOptionStateLocked
		f7_local4:setDisabledRefreshRate( 100 )
	end
	if (not Engine.IsAliensMode() or not Game.GetOmnvar( "ui_alien_hive_score_is_solo" )) and not GameX.IsPracticeRound() then
		f7_local2:AddButton( "@LUA_MENU_MUTE_PLAYERS", f0_local0 )
	end
	if Engine.IsXB3() then
		f7_local2:AddHelpButton()
	end
	if not f7_local0 then
		local self = LUI.UIBindButton.new()
		self.id = "inGameButtonBinds"
		self:registerEventHandler( "button_start", LeaveThisMenu )
		self:registerEventHandler( "button_select", LeaveThisMenu )
		f7_local2:addElement( self )
		f7_local2:AddBackButton( LeaveThisMenu )
	end
	f7_local2:AddButton( "@LUA_MENU_END_GAME", f0_local1 )
	return f7_local2
end )
LockTable( _M )
