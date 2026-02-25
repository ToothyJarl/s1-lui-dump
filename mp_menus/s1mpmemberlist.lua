local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
if Engine.IsConsoleGame() then
	function GetTalkIconState( f1_arg0, f1_arg1, f1_arg2 )
		if not Lobby.IsMemberHeadsetConnected( f1_arg0, f1_arg1, f1_arg2 ) then
			return "inactive"
		elseif Lobby.IsMemberBlocked( f1_arg0, f1_arg1, f1_arg2 ) then
			return "blocked"
		elseif Lobby.IsMemberMuted( f1_arg0, f1_arg1, f1_arg2 ) then
			if Lobby.IsMemberTalking( f1_arg0, f1_arg1, f1_arg2 ) then
				return "muted_talking"
			else
				return "muted"
			end
		elseif Lobby.IsMemberTalking( f1_arg0, f1_arg1, f1_arg2 ) then
			return "talking"
		else
			return "quiet"
		end
	end
	
else
	function GetTalkIconState( f2_arg0, f2_arg1, f2_arg2 )
		if Lobby.IsMemberMuted( f2_arg0, f2_arg1, f2_arg2 ) then
			return "muted"
		elseif Lobby.IsMemberTalking( f2_arg0, f2_arg1, f2_arg2 ) then
			return "talking"
		else
			return "inactive"
		end
	end
	
end
function LobbyMemberGetLocalPlayerTeam( f3_arg0 )
	local f3_local0 = Engine.GetFirstActiveController()
	if Lobby.GetLocalPlayerTeam then
		return Lobby.GetLocalPlayerTeam( f3_arg0, f3_local0 )
	else
		return Teams.allies
	end
end

f0_local0 = function ( f4_arg0, f4_arg1 )
	if f4_arg0 == Lobby.MemberListStates.Teams then
		local f4_local0 = Teams.allies
		local f4_local1 = Teams.axis
		local f4_local2 = LobbyMemberGetLocalPlayerTeam( f4_arg0 )
		if f4_local2 == Teams.axis or f4_local2 == Teams.allies then
			f4_local0 = f4_local2
			f4_local1 = otherTeamLookup[f4_local2]
		end
		local f4_local3 = Lobby.GetCurrentMemberCount( f4_arg0, f4_local0 )
		local f4_local4 = Lobby.GetCurrentMemberCount( f4_arg0, f4_local1 )
		local f4_local5 = Lobby.GetCurrentMemberCount( f4_arg0, Teams.spectator )
		if f4_arg1 < f4_local3 then
			return f4_arg1
		elseif f4_arg1 < f4_local3 + f4_local4 then
			return f4_arg1 - f4_local3
		elseif f4_arg1 < f4_local3 + f4_local4 + f4_local5 then
			return f4_arg1 - f4_local3 - f4_local4
		else
			return f4_arg1 - f4_local3 - f4_local4 - f4_local5
		end
	else
		return f4_arg1
	end
end

f0_local1 = function ( f5_arg0, f5_arg1 )
	if f5_arg0 == Lobby.MemberListStates.Teams then
		local f5_local0 = Teams.allies
		local f5_local1 = Teams.axis
		local f5_local2 = LobbyMemberGetLocalPlayerTeam( f5_arg0 )
		if f5_local2 == Teams.axis or f5_local2 == Teams.allies then
			f5_local0 = f5_local2
			f5_local1 = otherTeamLookup[f5_local2]
		end
		local f5_local3 = Lobby.GetCurrentMemberCount( f5_arg0, f5_local0 )
		local f5_local4 = Lobby.GetCurrentMemberCount( f5_arg0, f5_local1 )
		local f5_local5 = Lobby.GetCurrentMemberCount( f5_arg0, Teams.spectator )
		if f5_arg1 < f5_local3 then
			return f5_local0
		elseif f5_arg1 < f5_local3 + f5_local4 then
			return f5_local1
		elseif f5_arg1 < f5_local3 + f5_local4 + f5_local5 then
			return Teams.spectator
		else
			return Teams.free
		end
	else
		return Teams.free
	end
end

f0_local2 = function ( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = Lobby.GetMemberControllerIndex( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local1
	if f6_local0 then
		f6_local1 = Lobby.IsMemberMLGSpectator( f6_arg1, f6_local0 )
		if not f6_local1 then
		
		else
			return f6_local1
		end
	end
	f6_local1 = Lobby.IsMemberMLGSpectator( f6_arg1 )
end

local f0_local3 = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3 )
	if f7_arg0 and not LobbyMemberIsBot( f7_arg1, f7_arg2, f7_arg3 ) and Lobby.UsingReadyUpFeature() then
		if Lobby.GetMemberReadyUpFlag( f7_arg1, f7_arg2, f7_arg3 ) == true then
			return "ready"
		else
			return "notready"
		end
	else
		return "hidden"
	end
end

local f0_local4 = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3, f8_arg4 )
	f8_arg0.memberListState = LobbyMemberListGetState( f8_arg1 )
	f8_arg0.memberSlot = f8_arg2
	f8_arg0.slot = f0_local0( f8_arg0.memberListState, f8_arg2 )
	f8_arg0.team = f0_local1( f8_arg0.memberListState, f8_arg2 )
	f8_arg0.isActiveMemberSlot = Lobby.IsActiveMemberSlot( f8_arg2 )
	f8_arg0.isMLGSpectator = f0_local2( f8_arg1, f8_arg2, f8_arg0.team )
	f8_arg0.isBot = LobbyMemberIsBot( f8_arg0.memberListState, f8_arg0.memberSlot, f8_arg0.team )
	if f8_arg0.isBot then
		f8_arg0.isLocalMember = false
		f8_arg0.isInPrivateParty = false
		f8_arg0.showHostIcon = false
	else
		f8_arg0.isLocalMember = Lobby.IsMemberALocalPlayer( f8_arg0.memberListState, f8_arg0.memberSlot, f8_arg0.team )
		f8_arg0.isInPrivateParty = Lobby.IsMemberInPrivateParty( f8_arg0.memberListState, f8_arg0.memberSlot, f8_arg0.team )
		f8_arg0.showHostIcon = Lobby.ShowMemberPrivatePartyHostIcon( f8_arg0.memberListState, f8_arg0.memberSlot, f8_arg0.team )
	end
	if f8_arg0.isActiveMemberSlot then
		f8_arg0.gamerTag = Lobby.GetMemberName( f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team )
		if Engine.GetDvarInt( "scr_game_division" ) == 1 and not f8_arg0.isLocalMember and not f8_arg0.isInPrivateParty then
			f8_arg0.memberRank = ""
			f8_arg0.memberRankIcon = RegisterMaterial( "ui_transparent" )
		else
			local f8_local0 = Lobby.GetMemberRank( f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team )
			local f8_local1 = Lobby.GetMemberPrestigeLevel( f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team )
			local f8_local2 = Lobby.GetMemberCustomRankIcons( f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team )
			f8_arg0.memberRank = Rank.GetRankDisplay( f8_local0 )
			f8_arg0.memberRankIcon = RegisterMaterial( Rank.GetRankIcon( f8_local0, f8_local1, f8_local2 ) )
		end
		f8_arg0.xuid = Lobby.GetMemberXuid( f8_arg0.memberSlot )
	else
		if f8_arg0.isNonPlayingLocalClient then
			f8_arg0.gamerTag = Lobby.GetNonPlayingLocalClientText( f8_arg2 )
		elseif f8_arg4 then
			f8_arg0.gamerTag = Engine.Localize( "@LUA_MENU_EMPTY" )
		else
			f8_arg0.gamerTag = Engine.Localize( "@LUA_MENU_LOBBY_SEARCH_SEARCHING" )
		end
		f8_arg0.memberRankIcon = RegisterMaterial( "white" )
	end
	if LUI.MPLobbyBase.UseReadyUp then
		f8_arg0.memberReadyUpState = f0_local3( f8_arg0.isActiveMemberSlot, f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team )
	end
	if Engine.IsCoreMode() and f8_arg0.isActiveMemberSlot and Lobby.HasMemberClanTag( f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team ) then
		f8_arg0.clanTag = Lobby.GetMemberClanTag( f8_arg0.memberListState, f8_arg0.slot, f8_arg0.team )
		f8_arg0.hasClanTag = 1
	else
		f8_arg0.clanTag = ""
		f8_arg0.hasClanTag = 0
	end
	f8_arg0.isPublicLobby = f8_arg3
	f8_arg0.isPrivateLobby = f8_arg4
end

function MemberListFeeder( f9_arg0 )
	local f9_local0 = {}
	assert( f9_arg0.memberListState, "Member list needs initial state" )
	f9_arg0.memberListState = LobbyMemberListGetState( f9_arg0.memberListState )
	local f9_local1 = 0
	local f9_local2 = Lobby.IsSearching()
	local f9_local3 = f9_arg0.memberListState == Lobby.MemberListStates.Prelobby
	local f9_local4 = GetPartyMaxPlayers()
	if f9_arg0.memberListState == Lobby.MemberListStates.Lobby or f9_arg0.memberListState == Lobby.MemberListStates.Teams then
		f9_local1 = math.max( f9_local4, Lobby.GetCurrentMemberCount( f9_arg0.memberListState ) )
	else
		f9_local1 = Lobby.GetCurrentMemberCount( f9_arg0.memberListState )
	end
	for f9_local5 = 0, f9_local1 - 1, 1 do
		local f9_local8 = {
			type = "memberListButton",
			properties = {
				processButtonUpdate = true
			},
			id = "memberbtn_" .. f9_local5
		}
		f0_local4( f9_local8.properties, f9_arg0.memberListState, f9_local5, f9_arg0.isPublicLobby, f9_arg0.isPrivateLobby )
		if not f9_local3 and f9_local2 and not f9_local8.properties.isActiveMemberSlot then
			f9_local8.disabled = true
		else
			f9_local8.disabled = nil
		end
		f9_local0[#f9_local0 + 1] = f9_local8
	end
	if f9_arg0.memberListState == Lobby.MemberListStates.Prelobby and Lobby.IsPrivatePartyHost() and f9_local1 < f9_local4 and 0 < Lobby.GetNonPlayingLocalClientCount() then
		local f9_local6 = {
			type = "memberListButton",
			id = "non_player_member_1",
			properties = {
				hasRank = 0,
				ignoreMic = true,
				processButtonUpdate = true,
				isNonPlayingLocalClient = true
			}
		}
		if Engine.IsCurrentGen() then
			f9_local6.properties.buttonHeight = 34
		end
		f0_local4( f9_local6.properties, f9_arg0.memberListState, #f9_local0, f9_arg0.isPublicLobby, f9_arg0.isPrivateLobby )
		f9_local0[#f9_local0 + 1] = f9_local6
	end
	return f9_local0
end

local f0_local5 = function ( f10_arg0 )
	f0_local4( f10_arg0.properties, f10_arg0.properties.memberListState, f10_arg0.properties.memberSlot, f10_arg0.properties.isPublicLobby, f10_arg0.properties.isPrivateLobby )
	if not (f10_arg0.properties.memberListState == Lobby.MemberListStates.Prelobby) and Lobby.IsSearching() and not f10_arg0.properties.isActiveMemberSlot then
		f10_arg0.disabled = true
	else
		f10_arg0.disabled = nil
	end
	f10_arg0:processEvent( {
		name = "member_slot_refresh",
		memberButton = f10_arg0,
		dispatchChildren = true
	} )
	if not f10_arg0.properties.isActiveMemberSlot then
		f10_arg0:processEvent( {
			name = "member_slot_inactive",
			memberButton = f10_arg0,
			dispatchChildren = true
		} )
		if f10_arg0:isInFocus() then
			f10_arg0:processEvent( {
				name = "lose_focus"
			} )
			f10_arg0:makeNotFocusable()
			f10_arg0:dispatchEventToRoot( {
				name = "member_list_refocus"
			} )
		else
			f10_arg0:makeNotFocusable()
		end
	else
		f10_arg0:makeFocusable()
	end
end

local f0_local6 = function ( f11_arg0, f11_arg1 )
	if f11_arg1.isBot then
		f11_arg0:animateToState( "default" )
	elseif f11_arg1.isLocalMember then
		f11_arg0:animateToState( "local_player" )
	elseif f11_arg1.isInPrivateParty then
		f11_arg0:animateToState( "private_party" )
	else
		f11_arg0:animateToState( "default" )
	end
end

local f0_local7 = function ( f12_arg0 )
	local f12_local0 = Lobby.IsActiveMemberSlot( f12_arg0.properties.memberSlot )
	local f12_local1 = false
	local f12_local2 = false
	if f12_local0 then
		f12_local2 = Engine.PartyMemberMissingMapPack( f12_arg0.properties.memberSlot )
	end
	if f12_arg0.properties.isMissingPack ~= f12_local2 then
		f12_arg0.properties.isMissingPack = f12_local2
		f12_local1 = true
	end
	local f12_local3 = Lobby.IsGameReadyToStart()
	if f12_arg0.properties.isGameReadyToStart ~= f12_local3 then
		f12_arg0.properties.isGameReadyToStart = f12_local3
		f12_local1 = true
	end
	local f12_local4 = IsTeamsVisible()
	if f12_arg0.properties.isTeamsVisible ~= f12_local4 then
		f12_arg0.properties.isTeamsVisible = f12_local4
		f12_local1 = true
	end
	local f12_local5 = f12_local1
	local f12_local6 = f12_arg0.properties.isNonPlayingLocalClient
	if not f12_local6 then
		if f12_local0 == f12_arg0.properties.isActiveMemberSlot and (not f12_local0 or f12_arg0.properties.xuid == Lobby.GetMemberXuid( f12_arg0.properties.memberSlot )) and (not f12_local0 or f12_arg0.properties.showHostIcon == Lobby.ShowMemberPrivatePartyHostIcon( f12_arg0.properties.memberListState, f12_arg0.properties.memberSlot, f12_arg0.properties.team )) and f0_local2( f12_arg0.properties.memberListState, f12_arg0.properties.memberSlot, f12_arg0.properties.team ) == f12_arg0.properties.isMLGSpectator then
			f12_local6 = false
		else
			f12_local6 = f12_local5 or true
		end
	end
	if LUI.MPLobbyBase.UseReadyUp and not f12_local6 then
		f12_local6 = f0_local3( f12_local0, f12_arg0.properties.memberListState, f12_arg0.properties.memberSlot, f12_arg0.properties.team ) ~= f12_arg0.properties.memberReadyUpState
	end
	if f12_local6 then
		f0_local5( f12_arg0 )
	end
	if f12_arg0.properties.isActiveMemberSlot and not f12_arg0.properties.ignoreMic then
		f12_arg0:processEvent( {
			name = "update_mic_icon",
			memberListState = f12_arg0.properties.memberListState,
			memberSlot = f12_arg0.properties.memberSlot,
			team = f12_arg0.properties.team,
			dispatchChildren = true
		} )
	end
end

local f0_local8 = function ( f13_arg0, f13_arg1 )
	local f13_local0 = f13_arg0:getFirstChild()
	while f13_local0 do
		if f13_local0.properties.processButtonUpdate then
			f0_local7( f13_local0 )
		end
		f13_local0 = f13_local0:getNextSibling()
	end
end

function memberList()
	return {
		type = "UIVerticalNetworkedList",
		id = "memberList",
		focusable = true,
		states = {
			default = {
				alignment = LUI.Alignment.Top,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				width = CoD.DesignGridHelper( 7, 1 ),
				spacing = 0
			}
		},
		handlers = {
			member_list_refresh = MBh.EmitEvent( "menu_refresh" ),
			member_list_update = f0_local8,
			member_list_refocus = function ( f15_arg0, f15_arg1 )
				f15_arg0:processEvent( {
					name = "gain_focus"
				} )
			end
			
		},
		childrenFeeder = MemberListFeeder
	}
end

local f0_local9 = function ( f16_arg0 )
	if not f16_arg0.properties.isActiveMemberSlot then
		f16_arg0:processEvent( {
			name = "member_slot_inactive",
			memberButton = f16_arg0,
			dispatchChildren = true
		} )
		f16_arg0:makeNotFocusable()
	end
	if Engine.IsPC() then
		local f16_local0 = f16_arg0:getFirstDescendentById( "memberListButton_textContainer" )
		if f16_local0 then
			f16_local0:setUseStencil( true )
		end
	end
end

local f0_local10 = function ( f17_arg0 )
	if not f17_arg0.properties.ignoreMic then
		f17_arg0:animateToState( "default" )
		f17_arg0.properties.currentMicState = GetTalkIconState( f17_arg0.properties.memberListState, f17_arg0.properties.memberSlot, f17_arg0.properties.team )
		f17_arg0:animateToState( f17_arg0.properties.currentMicState )
	end
end

local f0_local11 = function ( f18_arg0 )
	if f18_arg0.properties.showHostIcon then
		f18_arg0:animateToState( "visible" )
	else
		f18_arg0:animateToState( "default" )
	end
end

function GetMemberListButton( f19_arg0 )
	local f19_local0 = f19_arg0
	while f19_local0 ~= nil and (f19_local0.id == nil or not string.find( f19_local0.id, "memberbtn_", 1, true )) do
		f19_local0 = f19_local0:getParent()
	end
	if f19_local0 ~= nil then
		return f19_local0
	else
		return f19_arg0
	end
end

local f0_local12 = function ( f20_arg0, f20_arg1, f20_arg2 )
	if Engine.IsZombiesMode() then
		return false
	end
	local f20_local0 = tonumber( Lobby.GetMemberStat( f20_arg0, f20_arg1, f20_arg2, Lobby.MemberStatTypes.Score ) )
	if Engine.IsSurvivalMode() then
		local f20_local1 = tonumber( Lobby.GetMemberStat( f20_arg0, f20_arg1, f20_arg2, Lobby.MemberStatTypes.Deaths ) )
		local f20_local2
		if f20_arg0 ~= Lobby.MemberListStates.Prelobby then
			f20_local2 = Lobby.ShowMemberInfo( f20_arg0, f20_arg1, f20_arg2 )
			if f20_local2 then
				if Survival_ConvertToHordeScore( f20_local0, f20_local1 ) == 511 then
					f20_local2 = false
				else
					f20_local2 = true
				end
			end
		else
			f20_local2 = false
		end
		return f20_local2
	else
		local f20_local1
		if f20_arg0 ~= Lobby.MemberListStates.Prelobby then
			f20_local1 = Lobby.ShowMemberInfo( f20_arg0, f20_arg1, f20_arg2 )
			if f20_local1 then
				if f20_local0 == 0 then
					f20_local1 = false
				else
					f20_local1 = true
				end
			end
		else
			f20_local1 = false
		end
	end
	return f20_local1
end

function HandleLobbyMemberUpdateScoreVisibility( f21_arg0, f21_arg1 )
	local f21_local0 = GetMemberListButton( f21_arg0 )
	local f21_local1 = f21_local0.properties
	if not f0_local12( f21_local1.memberListState, f21_local1.slot, f21_local1.team ) or Engine.IsAliensMode() then
		f21_arg0:animateToState( "hidden", 0 )
	elseif f21_local1.isFocused then
		f21_arg0:animateToState( "highlighted", 0 )
	else
		f21_arg0:animateToState( "default", 0 )
	end
end

function HandleLobbyMemberUpdateScore( f22_arg0, f22_arg1 )
	local f22_local0 = GetMemberListButton( f22_arg0 )
	local f22_local1 = f22_local0.properties
	if f0_local12( f22_local1.memberListState, f22_local1.slot, f22_local1.team ) then
		f22_arg0:setText( GetScoreOrHordeScore( f22_local1.memberListState, f22_local1.slot, f22_local1.team ) )
	else
		f22_arg0:setText( "" )
	end
end

local f0_local13 = function ( f23_arg0 )
	local f23_local0 = GetMemberListButton( f23_arg0 )
	local f23_local1 = f23_local0.properties
	if f23_local1.isActiveMemberSlot and f0_local12( f23_local1.memberListState, f23_local1.slot, f23_local1.team ) then
		f23_arg0:setText( GetScoreOrHordeScore( f23_local1.memberListState, f23_local1.slot, f23_local1.team ) )
	end
end

function Survival_ConvertToHordeScore( f24_arg0, f24_arg1 )
	if f24_arg0 == nil then
		f24_arg0 = 0
	end
	if f24_arg1 == nil then
		f24_arg1 = 511
	end
	return f24_arg0 * 512 + 511 - f24_arg1
end

function GetScoreOrHordeScore( f25_arg0, f25_arg1, f25_arg2 )
	local f25_local0 = nil
	if Engine.IsSurvivalMode() then
		f25_local0 = Survival_ConvertToHordeScore( tonumber( Lobby.GetMemberStat( f25_arg0, f25_arg1, f25_arg2, Lobby.MemberStatTypes.Score ) ), tonumber( Lobby.GetMemberStat( f25_arg0, f25_arg1, f25_arg2, Lobby.MemberStatTypes.Deaths ) ) )
	else
		f25_local0 = Lobby.GetMemberStat( f25_arg0, f25_arg1, f25_arg2, Lobby.MemberStatTypes.Score ) or ""
	end
	return f25_local0
end

local f0_local14 = function ( f26_arg0, f26_arg1 )
	f26_arg0:dispatchEventToRoot( {
		name = "lobby_detail_update",
		memberListState = f26_arg0.properties.memberListState,
		memberSlot = f26_arg0.properties.slot,
		team = f26_arg0.properties.team,
		dispatchChildren = true
	} )
	if Engine.GetDvarBool( "virtuallobbyactive" ) and f26_arg0.disabled ~= true then
		local f26_local0 = f26_arg0:getRootParent()
		local f26_local1 = f26_arg0.properties.xuid
		local f26_local2 = f26_local0.member_selected
		if f26_local1 ~= nil and f26_local1 ~= "0000000000000000" and f26_local1 ~= "0000000000000001" and (f26_local2 == nil or f26_local2 ~= f26_local1) then
			Engine.NotifyServerString( "member_select", f26_local1 )
			f26_local0.member_selected = f26_local1
		end
	end
	f26_arg0:animateToState( "focused", 0 )
end

local f0_local15 = function ( f27_arg0, f27_arg1 )
	local f27_local0 = {
		memberListState = f27_arg0.properties.memberListState,
		memberSlot = f27_arg0.properties.memberSlot,
		team = f27_arg0.properties.team
	}
	if not GameX.IsPracticeRound() then
		if f27_arg0.properties.isPublicLobby then
			f27_local0.isPublicLobby = true
		end
		if f27_arg0.properties.isPrivateLobby then
			f27_local0.isPrivateLobby = true
		end
		LUI.FlowManager.RequestPopupMenu( f27_arg0, "player_popup_party", true, f27_arg1.controller, false, f27_local0 )
	end
end

local f0_local16 = function ( f28_arg0, f28_arg1 )
	if f28_arg0.properties.isPrivateLobby and not f28_arg0.properties.isActiveMemberSlot and not f28_arg0.properties.isNonPlayingLocalClient then
		return true
	elseif f28_arg0.properties.isPublicLobby and not f28_arg0.properties.isActiveMemberSlot and not f28_arg0.properties.isNonPlayingLocalClient and Lobby.IsGameReadyToStart() then
		return true
	else
		return false
	end
end

local f0_local17 = function ( f29_arg0, f29_arg1 )
	if f0_local16( f29_arg0, f29_arg1 ) then
		f29_arg0:animateToState( "hidden" )
	end
end

local f0_local18 = function ( f30_arg0, f30_arg1 )
	local f30_local0 = "default"
	if f0_local16( f30_arg0, f30_arg1 ) then
		f30_local0 = "hidden"
	end
	f30_arg0:animateToState( f30_local0 )
end

local f0_local19 = function ( f31_arg0, f31_arg1 )
	local f31_local0 = "default"
	if Engine.InLobby() and f31_arg1.memberButton.properties.isActiveMemberSlot and f31_arg0.properties.memberSlot ~= nil then
		local f31_local1, f31_local2, f31_local3 = Engine.PartyMemberMissingMapPack( f31_arg0.properties.memberSlot )
		if f31_local1 then
			f31_local0 = "missing_map"
		end
	end
	f31_arg0:animateToState( f31_local0 )
end

local f0_local20 = function ( f32_arg0, f32_arg1 )
	if f32_arg1.memberButton.properties.isActiveMemberSlot and f32_arg1.memberButton.properties.hasRank > 0 then
		f32_arg0:animateToState( "default" )
		f32_arg0:registerAnimationState( "default", {
			material = f32_arg1.memberButton.properties.memberRankIcon,
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = true,
			left = S1MenuDims.menu_padding,
			width = f32_arg0.properties.buttonHeight,
			alpha = 1
		} )
		f32_arg0:animateToState( "default" )
	end
end

local f0_local21 = function ( f33_arg0, f33_arg1 )
	f33_arg0:animateToState( "inactive" )
	f33_arg0:setText( f33_arg1.memberButton.properties.gamerTag )
end

local f0_local22 = function ( f34_arg0, f34_arg1 )
	f0_local6( f34_arg0, f34_arg1.memberButton.properties )
	f34_arg0:setText( f34_arg1.memberButton.properties.gamerTag )
end

local f0_local23 = function ( f35_arg0, f35_arg1 )
	if f35_arg1.memberButton.properties.isActiveMemberSlot then
		f35_arg0:animateToState( "default" )
		f35_arg0:setText( f35_arg1.memberButton.properties.memberRank )
	end
end

local f0_local24 = function ( f36_arg0, f36_arg1 )
	f36_arg0:animateToState( "default" )
	f36_arg0:setText( f36_arg1.memberButton.properties.clanTag )
end

local f0_local25 = function ( f37_arg0 )
	local f37_local0 = {
		[#f37_local0 + 1] = {
			type = "UIImage",
			id = "memberListButton_micIcon",
			states = {
				default = {
					material = RegisterMaterial( "icon_online_chat_quiet" ),
					leftAnchor = false,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					width = f37_arg0.buttonLength,
					alpha = 0
				},
				talking = {
					material = RegisterMaterial( "icon_online_chat" ),
					width = f37_arg0.buttonLength,
					alpha = 1
				},
				muted = {
					material = RegisterMaterial( "icon_online_chat_mute_quiet" ),
					width = f37_arg0.buttonLength,
					alpha = 1
				},
				muted_talking = {
					material = RegisterMaterial( "icon_online_chat_mute" ),
					width = f37_arg0.buttonLength,
					alpha = 1
				},
				quiet = {
					material = RegisterMaterial( "icon_online_chat_quiet" ),
					width = f37_arg0.buttonLength,
					alpha = 1
				},
				blocked = {
					width = 0,
					alpha = 0
				},
				inactive = {
					alpha = 0,
					width = 0
				}
			},
			handlers = {
				member_slot_inactive = MBh.AnimateToState( "inactive" ),
				update_mic_icon = function ( f38_arg0, f38_arg1 )
					local f38_local0 = GetTalkIconState( f38_arg1.memberListState, f38_arg1.memberSlot, f38_arg1.team )
					if f38_local0 ~= f38_arg0.properties.currentMicState then
						f38_arg0.properties.currentMicState = f38_local0
						f38_arg0:animateToState( f38_local0 )
					end
				end
			},
			postBuildHandler = f0_local10
		},
		[#f37_local0 + 1] = {
			type = "UIImage",
			id = "memberListButton_partyLeaderIcon",
			states = {
				default = {
					material = RegisterMaterial( "icon_party_leader" ),
					leftAnchor = false,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					width = f37_arg0.buttonLength,
					alpha = 0
				},
				visible = {
					alpha = 1
				}
			},
			handlers = {
				member_slot_inactive = MBh.AnimateToState( "default" ),
				member_slot_refresh = function ( f39_arg0, f39_arg1 )
					if f39_arg1.memberButton.properties.showHostIcon then
						f39_arg0:animateToState( "visible" )
					else
						f39_arg0:animateToState( "default" )
					end
				end
			},
			postBuildHandler = f0_local11
		},
		[#f37_local0 + 1] = {
			type = "UIElement",
			id = "broadcastIconContainer",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					alpha = 0
				},
				show = {
					alpha = 1
				}
			},
			handlers = {
				menu_create = function ( f40_arg0, f40_arg1 )
					if f37_arg0.isMLG then
						f40_arg0:animateToState( "show" )
					else
						f40_arg0:animateToState( "default" )
					end
				end,
				member_slot_refresh = function ( f41_arg0, f41_arg1 )
					local f41_local0 = f41_arg1.memberButton.properties
					if f0_local2( f41_local0.memberListState, f41_local0.memberSlot, f41_local0.team ) then
						f41_arg0:animateToState( "show" )
					else
						f41_arg0:animateToState( "default" )
					end
				end
			},
			children = {
				{
					type = "UIImage",
					id = "outerCamIcon",
					states = {
						default = {
							leftAnchor = false,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true,
							material = RegisterMaterial( "s1_ui_icon_esports_camera_body" ),
							width = 48
						}
					}
				},
				{
					type = "UIImage",
					id = "innerCamIcon",
					states = {
						default = {
							leftAnchor = false,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true,
							material = RegisterMaterial( "s1_ui_icon_esports_camera_00" ),
							width = 48
						}
					}
				}
			}
		}
	}
	return f37_local0
end

local f0_local26 = function ( f42_arg0 )
	f0_local6( f42_arg0, f42_arg0.properties )
end

local f0_local27 = function ( f43_arg0, f43_arg1 )
	local f43_local0 = f43_arg0:getParent()
	f43_local0 = f43_local0.properties
	if f43_local0.isActiveMemberSlot and f43_local0.isTeamsVisible then
		if f43_local0.team == Teams.allies then
			f43_arg0:animateToState( "team_allies" )
		elseif f43_local0.team == Teams.axis then
			f43_arg0:animateToState( "team_axis" )
		else
			f43_arg0:animateToState( "team_free" )
		end
	else
		local f43_local1 = f43_arg0:getParent()
		local f43_local2
		if f43_arg1.name == "member_slot_refresh" then
			f43_local2 = f43_local1:isInFocus()
		else
			f43_local2 = false
		end
		if f43_arg1.name == "visual_focused" or f43_local2 then
			f43_arg0:animateToState( "focused" )
		else
			f43_arg0:animateToState( "default" )
		end
	end
end

function UpdateReadyUpFlag( f44_arg0, f44_arg1 )
	f44_arg0:animateToState( f44_arg1.memberButton.properties.memberReadyUpState, 0 )
end

function buildMemberButtonReadyUpIndicator( f45_arg0 )
	if not LUI.MPLobbyBase.UseReadyUp then
		return 
	else
		local self = LUI.UIImage.new()
		self.id = "member_button_readyupindicator_id"
		self:registerAnimationState( "ready", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			alpha = 1,
			alignment = LUI.Alignment.Center,
			material = RegisterMaterial( "ui_menu_readyup_zm" )
		} )
		self:registerAnimationState( "notready", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			alpha = 0.25,
			alignment = LUI.Alignment.Center,
			material = RegisterMaterial( "ui_menu_readyup_zm" )
		} )
		self:registerAnimationState( "hidden", {
			alpha = 0
		} )
		self:animateToState( "hidden" )
		self:registerEventHandler( "member_slot_refresh", UpdateReadyUpFlag )
		self:registerEventHandler( "member_slot_inactive", MBh.AnimateToState( "hidden" ) )
		f45_arg0:addElement( self )
	end
end

function memberListButton()
	local f46_local0 = 24
	local f46_local1 = f46_local0
	local f46_local2 = f46_local0
	local f46_local3 = CoD.TextSettings.TitleFontTiny
	if CoD.UseZombiesStyle then
		f46_local0 = 27
	elseif Engine.IsPS3() then
		f46_local3 = CoD.TextSettings.TitleFontTinyBold
		f46_local3.Height = 20
	end
	local f46_local4 = f46_local3
	if Engine.IsZombiesMode() then
		f46_local4 = CoD.TextSettings.zmBodyFont
	end
	local f46_local5 = true
	local f46_local6 = 0
	if Engine.IsPC() then
		f46_local5 = false
		f46_local6 = 1200
	end
	local f46_local7, f46_local8, f46_local9, f46_local10 = GetTextDimensions( "WWWW", f46_local3.Font, f46_local3.Height )
	local f46_local11 = f46_local9 - f46_local7
	local f46_local12 = 1
	local f46_local13 = 1
	local f46_local14 = f46_local2 + f46_local1
	if GameX.IsPracticeRound() or Engine.IsSurvivalMode() or Engine.IsZombiesMode() then
		f46_local12 = 0
		f46_local13 = 0
		f46_local14 = 0
		if Engine.IsZombiesMode() then
			f46_local11 = 19
		end
	end
	local f46_local15 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "white_depth" ),
		color = Colors.white,
		alpha = 0,
		depth = CoD.Depths.Default
	}
	local f46_local16 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "white_depth" ),
		color = Colors.white,
		alpha = 0.35,
		depth = CoD.Depths.Default
	}
	if CoD.UseZombiesStyle then
		f46_local15.left = CoD.ZombiesSpacing
		f46_local16.left = CoD.ZombiesSpacing
		f46_local15.top = CoD.ZombiesSpacing
		f46_local16.top = CoD.ZombiesSpacing
		f46_local15.right = -CoD.ZombiesSpacing
		f46_local16.right = -CoD.ZombiesSpacing
		f46_local15.bottom = -CoD.ZombiesSpacing
		f46_local16.bottom = -CoD.ZombiesSpacing
		f46_local15.color = CoD.ZombiesBkgColor
		f46_local16.color = CoD.ZombiesBkgColor
		f46_local16.alpha = CoD.ZombiesBkgFocusAlpha
	end
	return {
		type = "UISimpleButtonInternals",
		id = "memberListButton",
		properties = {
			gamerTag = "WWWWWWWWWWWWWWWW",
			clanTag = "WWWW",
			xuid = "0000000000000001",
			hasClanTag = 0,
			memberRank = "0",
			memberRankIcon = RegisterMaterial( "icon_mp_rank" ),
			memberListState = Lobby.MemberListStates.None,
			slot = 0,
			team = Lobby.Teams.Free,
			hasRank = f46_local12,
			buttonHeight = f46_local0,
			isMLGSpectator = false,
			memberReadyUpState = nil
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
				bottom = MBh.Property( "buttonHeight" ),
				alpha = 1
			},
			hidden = {
				alpha = 0
			}
		},
		children = {
			{
				type = "UIBackgroundPanel",
				id = "memberListButton_background",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true
					}
				}
			},
			{
				type = "UIImage",
				id = "memberListButton_focusBg",
				states = {
					default = f46_local15,
					focused = f46_local16,
					team_axis = {
						color = Colors.s1Hud_red,
						alpha = 0.35
					},
					team_allies = {
						color = Colors.cyan,
						alpha = 0.35
					},
					team_free = {
						color = Colors.s1Hud_contractedYellow,
						alpha = 0.35
					}
				},
				handlers = {
					visual_focused = f0_local27,
					visual_unfocused = f0_local27,
					member_slot_refresh = f0_local27
				}
			},
			{
				type = "UIImage",
				id = "missing_map_id",
				states = {
					default = {
						alpha = 0
					},
					missing_map = {
						material = RegisterMaterial( "white" ),
						leftAnchor = true,
						topAnchor = true,
						rightAnchor = true,
						bottomAnchor = true,
						color = Colors.orange,
						alpha = 0.25
					}
				},
				handlers = {
					member_slot_refresh = f0_local19
				}
			},
			{
				type = "UIElement",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = false,
						bottomAnchor = false,
						left = 7,
						width = 20,
						height = 20
					}
				},
				postBuildHandler = buildMemberButtonReadyUpIndicator
			},
			{
				type = "UIImage",
				id = "memberListButton_rankIcon",
				states = {
					default = {
						material = MBh.Property( "memberRankIcon" ),
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = S1MenuDims.menu_padding,
						width = f46_local2,
						alpha = f46_local13
					},
					inactive = {
						alpha = 0
					}
				},
				handlers = {
					member_slot_inactive = MBh.AnimateToState( "inactive" ),
					member_slot_refresh = f0_local20
				}
			},
			{
				type = "UIHorizontalList",
				id = "memberListHorizontalIconList",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = true,
						left = -f46_local0,
						top = 0,
						right = 0,
						bottom = 0,
						alignment = LUI.Alignment.Right
					}
				},
				properties = {
					buttonLength = MBh.Property( "buttonHeight" ),
					isMLG = MBh.Property( "isMLGSpectator" )
				},
				childrenFeeder = f0_local25
			},
			{
				type = "UIElement",
				id = "memberListButton_textContainer",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0
					}
				},
				children = {
					{
						type = "UIText",
						id = "memberListButton_gamerTag",
						properties = {
							text = MBh.Property( "gamerTag" )
						},
						states = {
							default = {
								horizontalAlignment = LUI.HorizontalAlignment.Left,
								font = f46_local3.Font,
								leftAnchor = true,
								rightAnchor = f46_local5,
								topAnchor = false,
								bottomAnchor = false,
								left = S1MenuDims.menu_padding + f46_local14 + f46_local11 + S1MenuDims.menu_padding,
								right = f46_local6,
								height = f46_local3.Height,
								color = Colors.white,
								alpha = 1
							},
							inactive = {
								font = f46_local4.Font,
								leftAnchor = true,
								rightAnchor = f46_local5,
								topAnchor = false,
								bottomAnchor = false,
								left = S1MenuDims.menu_padding,
								right = f46_local6,
								height = f46_local4.Height,
								color = Colors.white,
								alpha = 0.35
							},
							local_player = {
								horizontalAlignment = LUI.HorizontalAlignment.Left,
								font = f46_local3.Font,
								leftAnchor = true,
								rightAnchor = f46_local5,
								topAnchor = false,
								bottomAnchor = false,
								left = S1MenuDims.menu_padding + f46_local14 + f46_local11 + S1MenuDims.menu_padding,
								right = f46_local6,
								height = f46_local3.Height,
								color = Colors.frontend_local_player_name,
								alpha = 1
							},
							private_party = {
								horizontalAlignment = LUI.HorizontalAlignment.Left,
								font = f46_local3.Font,
								leftAnchor = true,
								rightAnchor = f46_local5,
								topAnchor = false,
								bottomAnchor = false,
								left = S1MenuDims.menu_padding + f46_local14 + f46_local11 + S1MenuDims.menu_padding,
								right = f46_local6,
								height = f46_local3.Height,
								color = Colors.frontend_private_party_player_name,
								alpha = 1
							}
						},
						handlers = {
							member_slot_inactive = f0_local21,
							member_slot_refresh = f0_local22
						},
						postBuildHandler = f0_local26
					},
					{
						type = "UIText",
						id = "memberListButton_memberRank",
						properties = {
							text = MBh.Property( "memberRank" )
						},
						states = {
							default = {
								horizontalAlignment = LUI.HorizontalAlignment.Center,
								font = f46_local3.Font,
								leftAnchor = true,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = S1MenuDims.menu_padding + f46_local0,
								width = f46_local1,
								height = f46_local3.Height,
								color = Colors.white,
								alpha = f46_local13
							},
							inactive = {
								alpha = 0
							}
						},
						handlers = {
							member_slot_inactive = MBh.AnimateToState( "inactive" ),
							member_slot_refresh = f0_local23
						}
					},
					{
						type = "UIText",
						id = "memberListButton_tag",
						properties = {
							text = MBh.Property( "clanTag" )
						},
						states = {
							default = {
								horizontalAlignment = LUI.HorizontalAlignment.Left,
								font = f46_local3.Font,
								leftAnchor = true,
								rightAnchor = false,
								topAnchor = false,
								bottomAnchor = false,
								left = S1MenuDims.menu_padding + f46_local14,
								width = f46_local11,
								height = f46_local3.Height,
								color = Colors.white,
								alpha = 1
							},
							inactive = {
								alpha = 0
							}
						},
						handlers = {
							member_slot_inactive = MBh.AnimateToState( "inactive" ),
							member_slot_refresh = f0_local24
						}
					},
					{
						type = "UIText",
						id = "member_button_score_id",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = false,
								rightAnchor = true,
								top = -1 * f46_local3.Height * 0.5,
								bottom = f46_local3.Height * 0.5,
								left = 460,
								right = -5,
								font = f46_local3.Font,
								alignment = LUI.Alignment.Right,
								red = 1,
								green = 1,
								blue = 1,
								alpha = 1
							},
							hidden = {
								alpha = 0
							},
							highlighted = {
								red = 0,
								green = 0,
								blue = 0,
								alpha = 1
							}
						},
						handlers = {
							button_over = function ( f47_arg0, f47_arg1 )
								HandleLobbyMemberUpdateScoreVisibility( f47_arg0, f47_arg1 )
							end
							,
							button_up = function ( f48_arg0, f48_arg1 )
								HandleLobbyMemberUpdateScoreVisibility( f48_arg0, f48_arg1 )
							end
							,
							member_slot_refresh = function ( f49_arg0, f49_arg1 )
								HandleLobbyMemberUpdateScore( f49_arg0, f49_arg1 )
								HandleLobbyMemberUpdateScoreVisibility( f49_arg0, f49_arg1 )
							end
							,
							member_slot_inactive = function ( f50_arg0, f50_arg1 )
								HandleLobbyMemberUpdateScore( f50_arg0, f50_arg1 )
								HandleLobbyMemberUpdateScoreVisibility( f50_arg0, f50_arg1 )
							end
							
						},
						postBuildHandler = f0_local13
					}
				}
			},
			{
				type = "generic_highlight",
				id = "memberListButton_highlight",
				properties = {
					hideInZombies = true
				}
			}
		},
		handlers = {
			state_activated = f0_local15,
			visual_focused = f0_local14,
			visual_unfocused = MBh.AnimateToState( "unfocused", 0 ),
			member_slot_inactive = f0_local17,
			member_slot_refresh = f0_local18
		},
		postBuildHandler = f0_local9
	}
end

LUI.MenuBuilder.registerNewDef( "memberList", memberList )
LUI.MenuBuilder.registerNewDef( "memberListButton", memberListButton )
LockTable( _M )
