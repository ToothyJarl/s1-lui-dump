local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0 )
	f1_arg0[#f1_arg0 + 1] = {
		type = "lobby_practice_round_stats_spacer",
		id = "lobby_practice_round_stats_spacer_" .. #f1_arg0
	}
end

f0_local1 = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3 )
	local f2_local0 = "?"
	if f2_arg3 then
		f2_local0 = AAR.GetPersonalBest( f2_arg1, f2_arg3 )
	end
	f2_arg0[#f2_arg0 + 1] = {
		type = "lobby_practice_round_stats_widget",
		id = "lobby_practice_round_stats_widget_" .. #f2_arg0,
		properties = {
			label_text = f2_arg2,
			best_text = f2_local0
		}
	}
end

function lobby_practice_round_stats_feeder( f3_arg0 )
	local f3_local0 = {}
	local f3_local1 = Engine.GetFirstActiveController()
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_KILLS" ), "kills" )
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_ASSISTS" ), "assists" )
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_WEAPPERF_HEADSHOTS" ), "headshots" )
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_HIGHEST_SCORE" ), "totalGameScore" )
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_SCORE_PER_MINUTE" ), "scorePerMinute" )
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_LONGEST_SCORESTREAK" ), "mostScorePerLife" )
	f0_local0( f3_local0 )
	f0_local1( f3_local0, f3_local1, Engine.Localize( "@LUA_MENU_HIGHEST_KILLSTREAK" ), "longestkillstreak" )
	return f3_local0
end

function lobby_practice_round_stats_main()
	local f4_local0 = 7
	return {
		type = "UIBackgroundPanel",
		id = "lobby_practice_round_stats_main_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				top = 222,
				width = CoD.DesignGridHelper( 6, 1 ),
				height = f4_local0 * CoD.TextSettings.BodyFontSmall.Height + f4_local0 * 3 + 5
			}
		},
		children = {
			{
				type = "lobby_practice_round_stats_list",
				id = "lobby_practice_round_stats_list_id"
			}
		}
	}
end

function lobby_practice_round_stats_list()
	return {
		type = "UIVerticalList",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true
			}
		},
		childrenFeeder = lobby_practice_round_stats_feeder
	}
end

function lobby_practice_round_stats_spacer()
	return {
		type = "UIImage",
		id = "spacer_id",
		states = {
			default = {
				material = RegisterMaterial( "white" ),
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = 3,
				red = 0,
				green = 0,
				blue = 0,
				alpha = 0
			}
		}
	}
end

function lobby_practice_round_stats_widget()
	return {
		type = "UIElement",
		properties = {
			height = CoD.TextSettings.BodyFontSmall.Height,
			label_text = "Label Text",
			best_text = "Best Text"
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = MBh.Property( "height" )
			}
		},
		children = {
			{
				type = "UIText",
				id = "stats_widget_label_text_id",
				properties = {
					text = MBh.Property( "label_text" )
				},
				states = {
					default = {
						font = CoD.TextSettings.BodyFontSmall.Font,
						alignment = LUI.Alignment.Left,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						left = 5,
						height = CoD.TextSettings.BodyFontSmall.Height,
						red = 1,
						green = 1,
						blue = 1,
						alpha = 1
					}
				}
			},
			{
				type = "UIText",
				id = "stats_widget_best_text_id",
				properties = {
					text = MBh.Property( "best_text" )
				},
				states = {
					default = {
						font = CoD.TextSettings.BodyFontSmall.Font,
						alignment = LUI.Alignment.Center,
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = false,
						width = 75,
						height = CoD.TextSettings.BodyFontSmall.Height,
						red = 1,
						green = 1,
						blue = 1,
						alpha = 1
					}
				}
			}
		}
	}
end

LOBBY_THROTTLED = 1
LOBBY_UNAVAILABLE = 2
f0_local2 = function ()
	local f8_local0 = Lobby.EnteringLobby()
	if f8_local0 == LOBBY_UNAVAILABLE then
		LUI.FlowManager.RequestAddMenu( nil, "throttle_error_popmenu", false, controller, false, {} )
	elseif f8_local0 == LOBBY_THROTTLED then
		LUI.FlowManager.RequestAddMenu( self, "popup_throttling_leaving_practice_round", true, controller, false )
	else
		LeaveXboxLive()
	end
end

local f0_local3 = function ( f9_arg0, f9_arg1 )
	if Engine.GetDvarBool( "virtualLobbyReady" ) then
		PromptToLeaveLobby( f9_arg0, f9_arg1, f0_local2 )
	end
end

function PracticeRoundMenu( f10_arg0, f10_arg1 )
	local f10_local0 = f10_arg1.exclusiveController
	if not f10_local0 then
		f10_local0 = Engine.GetFirstActiveController()
	end
	if IsPracticeRoundLocked( f10_local0 ) then
		if IsOurPrivatePartyHostInLobby() then
			LeaveLobbyAndParty()
		else
			LeaveLobby( f10_local0 )
		end
		LeaveXboxLive()
		Lobby.pendingPracticeRoundLockoutMessage = true
		local self = LUI.UIElement.new()
		self:addElement( LUI.UITimer.new( 1, "practice_round_kick_out", nil, true ) )
		self:registerEventHandler( "practice_round_kick_out", function ( element, event )
			LUI.FlowManager.RequestLeaveMenu( element )
		end )
		return self
	end
	local self = LUI.MenuTemplate.new( f10_arg0, {
		menu_title = "@LUA_MENU_PRACTICE_ROUND_CAPS"
	} )
	self:AddPartyStatus()
	self:AddOptionsButton()
	self:addElement( LUI.Playercard.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = -25,
		top = 50,
		width = LUI.Playercard.Layouts.Lobby.width,
		height = LUI.Playercard.Layouts.Lobby.height,
		scale = -0.4
	}, {
		gamertag = Engine.GetUsernameByController( f10_local0 ),
		background = 0
	} ) )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "lobby_practice_round_stats_main",
		id = "lobby_practice_round_stats_main"
	}, true )
	local f10_local2 = 370
	local f10_local3 = LUI.MPLobbyMap.new( CoD.CreateState( 0, f10_local2, LUI.MPLobbyMap.Width, LUI.MPLobbyMap.Height + f10_local2, CoD.AnchorTypes.TopLeft ) )
	f10_local3:Refresh()
	self:addElement( f10_local3 )
	local f10_local4 = LUI.MenuBuilder.BuildAddChild( self, {
		type = "MpLobbyMemberScreen",
		id = "mp_lobby_member_screen_id",
		properties = {
			memberListState = Lobby.MemberListStates.Lobby,
			isPublicLobby = IsPublicMatch(),
			isPrivateLobby = IsPrivateMatch()
		}
	}, true )
	self:AddBackButton( f0_local3, "show_back_button" )
	if not Engine.GetDvarBool( "virtualLobbyReady" ) then
		self:registerDvarHandler( "virtualLobbyReady", LUI.MPLobbyBase.OnVirtualLobbyReady )
		self:dispatchEventToRoot( {
			name = "show_back_button",
			immediate = false,
			dispatchChildren = true,
			hide = true
		} )
	end
	SetupTheLobby( self )
	LobbyInitAAR( self, Lobby.AARTypes.PracticeRound )
	Lobby.EnteredLobby()
	self:registerEventHandler( "local_player_joined", function ( element, event )
		Cac.SetVirtualLobbyLoadout( -1 )
	end )
	self:dispatchEventToRoot( {
		name = "local_player_joined"
	} )
	Cac.NotifyVirtualLobby( "lootscreen_weapon_highlighted", "none" )
	self:registerEventHandler( "exit_public_lobby", MBh.LeaveMenu() )
	self:registerEventHandler( "player_joined", Cac.PlayerJoinedEvent )
	self:registerEventHandler( "loadout_request", Cac.PlayerJoinedEvent )
	return self
end

LUI.MenuBuilder.registerNewDef( "lobby_practice_round_stats_main", lobby_practice_round_stats_main )
LUI.MenuBuilder.registerNewDef( "lobby_practice_round_stats_list", lobby_practice_round_stats_list )
LUI.MenuBuilder.registerNewDef( "lobby_practice_round_stats_spacer", lobby_practice_round_stats_spacer )
LUI.MenuBuilder.registerNewDef( "lobby_practice_round_stats_widget", lobby_practice_round_stats_widget )
LUI.MenuBuilder.registerType( "menu_practiceround", PracticeRoundMenu )
LUI.FlowManager.RegisterMenuStack( "menu_practiceround", {
	"mp_main_menu"
} )
VLobby.InitMenuMode( "menu_practiceround", VirtualLobbyModes.LUI_MODE_LOBBY, PersistentBackground.StackFunc( nil ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "menu_practiceround", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
