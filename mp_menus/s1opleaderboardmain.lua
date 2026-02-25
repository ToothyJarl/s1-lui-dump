local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
DebugPrint( "Registering " .. _NAME )
function OnBackButton( f1_arg0, f1_arg1 )
	if PersistentBackground.UseCoopBkg and PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
		PersistentBackground.PopStackedBackground()
	end
	Cac.NotifyVirtualLobby( "cao", -1 )
	LUI.FlowManager.RequestLeaveMenu( f1_arg0 )
	OpLeaderboardMenu.menu = nil
end

function OnButtonAction( f2_arg0, f2_arg1 )
	assert( f2_arg0.menuIndex )
	assert( OpLeaderboardMenu.Options[f2_arg0.menuIndex] )
	assert( OpLeaderboardMenu.Options[f2_arg0.menuIndex].categoryId )
	LUI.FlowManager.RequestAddMenu( f2_arg0, "OpLeaderboardInfo", true, f2_arg1.controller, false, {
		categoryId = OpLeaderboardMenu.Options[f2_arg0.menuIndex].categoryId
	} )
end

function OpLeaderboardMain( f3_arg0, f3_arg1 )
	OpLeaderboardMenu.controllerIndex = f3_arg1.exclusiveController or 0
	if Engine.IsUserAGuest( OpLeaderboardMenu.controllerIndex ) then
		OpLeaderboardMenu.controllerIndex = Engine.GetSignedInAsController()
	end
	local f3_local0 = nil
	if Engine.IsSurvivalMode() then
		f3_local0 = LUI.MenuTemplate.new( f3_arg0, {
			menu_title = "@HORDE_EXO_SURVIVAL_LEADERBOARDS"
		} )
	elseif Engine.IsZombiesMode() then
		f3_local0 = LUI.MenuTemplate.new( f3_arg0, {
			menu_title = "@ZOMBIES_LEADERBOARDS_CAPS",
			menu_width = GenericMenuDims.menu_right_standard - GenericMenuDims.menu_left
		} )
	else
		f3_local0 = LUI.MenuTemplate.new( f3_arg0, {
			menu_title = "@LUA_MENU_LEADERBOARDS_CAPS"
		} )
	end
	f3_local0.list:addEventHandler( "menu_create", OpLeaderboardDataController.OnMenuCreate )
	f3_local0.list:addEventHandler( "menu_close", OpLeaderboardDataController.OnMenuClose )
	OpLeaderboardMenu.menu = f3_local0
	local f3_local1 = LUI.PlaylistDetailsPanel.new()
	f3_local0:addElement( f3_local1 )
	Cac.NotifyVirtualLobby( "cao", 0 )
	local f3_local2 = nil
	for f3_local3 = 1, #OpLeaderboardMenu.Options, 1 do
		local f3_local6 = OpLeaderboardMenu.Options[f3_local3]
		local f3_local7 = true
		if f3_local6.dlcReleaseReq ~= nil then
			f3_local7 = f3_local6.dlcReleaseReq <= CoD.ZombiesDlcRelease
		end
		if f3_local7 then
			local f3_local8 = OpLeaderboard.GetLeaderboard( f3_local6.categoryId )
			local f3_local9 = OpLeaderboard.GetLabel( f3_local6.categoryId )
			f3_local2 = f3_local0:AddButton( f3_local9, OnButtonAction, nil, false )
			f3_local2:registerEventHandler( "button_over", OnButtonFocused )
			f3_local2.menuIndex = f3_local3
			f3_local2:addEventHandler( "button_over", function ( f4_arg0, f4_arg1 )
				f3_local1:processEvent( {
					name = "update_playlist_panel",
					panelData = {
						image = f3_local6.categoryImage,
						desc = Engine.Localize( f3_local9 )
					}
				} )
			end )
			f3_local2:addEventHandler( "button_over_disable", function ( f5_arg0, f5_arg1 )
				f3_local1:processEvent( {
					name = "update_playlist_panel",
					panelData = {
						image = f3_local6.categoryImage,
						desc = Engine.Localize( f3_local9 )
					}
				} )
			end )
		end
	end
	f3_local0:AddBackButton( OnBackButton )
	if PersistentBackground.UseCoopBkg then
		PersistentBackground.PushStackedBackground( CoD.CoopBackground.Leaderboards )
	end
	return f3_local0
end

LUI.MenuBuilder.registerType( "OpLeaderboardMain", OpLeaderboardMain )
LUI.FlowManager.RegisterStackPushBehaviour( "OpLeaderboardMain", PersistentBackground.StackFunc( PersistentBackground.Variants.LeaderboardBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "OpLeaderboardMain", PersistentBackground.StackFunc( PersistentBackground.Variants.LeaderboardBackground ) )
LockTable( _M )
