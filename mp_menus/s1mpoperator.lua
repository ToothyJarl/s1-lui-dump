local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function OnClansAction( f1_arg0, f1_arg1 )
	if Engine.IsAnyUserUGCRestricted() or Engine.IsChatRestricted() then
		LUI.FlowManager.RequestPopupMenu( f1_arg0, "user_generated_content_restriction_popup", true, f1_arg1.controller )
	else
		LUI.FlowManager.RequestAddMenu( f1_arg0, "ClansMenu", true, f1_arg1.controller )
	end
end

function OperatorMenu( f2_arg0, f2_arg1 )
	local f2_local0 = LUI.MenuTemplate.new( f2_arg0, {
		menu_title = "@LUA_MENU_CREATE_AN_OPERATOR_CAPS"
	} )
	local f2_local1 = f2_arg1.exclusiveController
	Cac.NotifyVirtualLobby( "member_select", Engine.GetXUIDByController( f2_local1 ) )
	if IsPublicMatch() and GetActiveDailyChallenge( f2_local1 ) ~= nil then
		f2_local0:AddButton( "@CHALLENGE_DAILY_CHALLENGE", ShowDailyChallenge )
	end
	f2_local0:AddButton( "@LUA_MENU_CUSTOMIZATION", "CaoMenu" )
	if Engine.GetOnlineGame() then
		f2_local0:AddButton( "@LUA_MENU_PLAYERCARD", "PlayercardMenu" )
		if IsPublicMatch() then
			f2_local0:AddButton( "@LUA_MENU_CHALLENGES", "ChallengeCategoryMenu" )
		end
		f2_local0:AddButton( "@LUA_MENU_COMBAT_RECORD", "CombatRecordMain" )
		f2_local0:AddButton( "@LUA_MENU_RANKED_PLAY_SUMMARY", OpenRankedPlaySummary )
		local f2_local2 = f2_local0:AddButton( "@LUA_MENU_LEADERBOARD", "OpLeaderboardMain" )
		f2_local2:rename( "OperatorMenu_leaderboard" )
		if Clan.IsEnabled() then
			f2_local0:AddButton( "@CLANS_CLANS", OnClansAction )
		end
		local f2_local3 = f2_arg1.exclusiveController
		if not f2_local3 then
			f2_local3 = Engine.GetFirstActiveController()
		end
		local f2_local4 = CombatRecord.GetRankInfo( f2_local3 )
		if not IsPrivateMatch() and not (f2_local4.prestige >= Lobby.GetMaxPrestigeLevel()) then
			f2_local0:AddButton( "@MPUI_PRESTIGE", "PrestigeMenu" )
		end
		f2_local0:AddButton( "LUA_MENU_COD_ANYWHERE", OpenCoDAnywhere )
	end
	f2_local0:AddBackButton()
	return f2_local0
end

LUI.MenuBuilder.registerType( "OperatorMenu", OperatorMenu )
VLobby.InitMenuMode( "OperatorMenu", VirtualLobbyModes.LUI_MODE_OBSCURED, PersistentBackground.StackFunc( PersistentBackground.Variants.OperatorBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "OperatorMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.OperatorBackground ) )
LockTable( _M )
