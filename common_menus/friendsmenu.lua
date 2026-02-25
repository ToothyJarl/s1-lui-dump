local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.FriendsMenu = InheritFrom( LUI.MenuTemplate )
LUI.FriendsMenu.NumButtons = 9
LUI.FriendsMenu.TopOffset = 40
LUI.FriendsMenu.ContentTop = LUI.MenuTemplate.ListTop + LUI.FriendsMenu.TopOffset
LUI.FriendsMenu.ButtonRefreshRate = 1000
LUI.FriendsMenu.FriendsMenuHasFocus = function ()
	return LUI.FlowManager.IsMenuTopmost( Engine.GetLuiRoot(), "FriendsMenu" )
end

function PlatformShouldShowGameInvites()
	local f2_local0 = Engine.IsPS3()
	if not f2_local0 then
		f2_local0 = Engine.IsPS4()
	end
	return f2_local0
end

function PlatformShouldShowPartyGameInvites()
	return Engine.IsXB3()
end

function PlatformShouldShowPartyUI()
	return Engine.IsXbox360()
end

LUI.FriendsMenu.AddPlayerCard = function ( f5_arg0 )
	local f5_local0 = LUI.Playercard.Layouts.Normal
	local f5_local1 = LUI.FriendsMenu.ContentTop
	local f5_local2 = CoD.DesignGridHelper( 11 )
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( f5_local2, f5_local1, f5_local2 + CoD.DesignGridHelper( 12 ), f5_local1 + CoD.DesignGridHelper( 7 ), CoD.AnchorTypes.TopLeft ) )
	f5_arg0.subContainer:addElement( self )
	
	local playerCard = LUI.Playercard.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.None ), {
		emblemDataSource = EmblemDataSource.Profile,
		controller = f5_arg0.controller
	} )
	self:addElement( playerCard )
	f5_arg0.playerCard = playerCard
	
end

LUI.FriendsMenu.AddPlayerDetails = function ( f6_arg0 )
	local f6_local0 = LUI.FriendsMenu.ContentTop
	local f6_local1 = CoD.DesignGridHelper( 23 )
	local f6_local2 = CoD.DesignGridHelper( 5, 1 )
	local f6_local3 = CoD.DesignGridHelper( 7 )
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( f6_local1, f6_local0, f6_local1 + f6_local2, f6_local0 + f6_local3, CoD.AnchorTypes.TopLeft ) )
	f6_arg0.subContainer:addElement( self )
	local f6_local5 = LUI.UIVerticalList.new( CoD.CreateState( 0, 0, f6_local2, f6_local3, CoD.AnchorTypes.TopLeft ) )
	self:addElement( f6_local5 )
	
	local rankIcon = LUI.UIImage.new()
	f6_local5:addElement( rankIcon )
	f6_local5.rankIcon = rankIcon
	
	local f6_local7 = {
		{
			name = "level",
			alignment = LUI.Alignment.Center,
			stringRef = "@MENU_LEVEL1"
		},
		{
			name = "name",
			alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
			stringRef = "@PLATFORM_NAME1"
		},
		{
			name = "rank",
			alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
			stringRef = "@RANK_RANK_PRE"
		},
		{
			name = "presence",
			alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
			stringRef = "@MENU_STATUS"
		},
		{
			name = "clanPosition",
			alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
			stringRef = "@CLANS_CLAN_POSITION"
		}
	}
	local f6_local8 = CoD.TextSettings.TitleFontTiny
	local f6_local9 = 6
	local f6_local10 = CoD.CreateState( f6_local9, 0, -f6_local9, f6_local8.Height, CoD.AnchorTypes.TopLeftRight )
	f6_local10.font = f6_local8.Font
	local f6_local11 = nil
	for f6_local12 = 1, #f6_local7, 1 do
		if Engine.IsPC() and f6_local7[f6_local12].name == "name" then
			f6_local10.alignment = f6_local7[f6_local12].alignment
			local f6_local15 = LUI.UIStencilText.new( f6_local10, {
				fakeNoWrap = true
			} )
			f6_local11 = f6_local15.text
			f6_local11.stringRef = f6_local7[f6_local12].stringRef
			f6_local5[f6_local7[f6_local12].name] = f6_local11
			f6_local5:addElement( f6_local15 )
		else
			f6_local10.alignment = f6_local7[f6_local12].alignment
			f6_local11 = LUI.UIText.new( f6_local10 )
			f6_local11.stringRef = f6_local7[f6_local12].stringRef
			f6_local5[f6_local7[f6_local12].name] = f6_local11
			f6_local5:addElement( f6_local11 )
			f6_local11:setText( "Testing" )
		end
	end
	f6_arg0.playerDetails = f6_local5
end

LUI.FriendsMenu.RefreshPlayerDetails = function ( f7_arg0, f7_arg1 )
	local f7_local0 = 32
	local f7_local1 = CoD.CreateState( -f7_local0, -f7_local0, f7_local0, f7_local0, CoD.AnchorTypes.None )
	f7_local1.material = RegisterMaterial( Rank.GetRankIcon( f7_arg1.rank, f7_arg1.prestige, f7_arg1.rankIcons ) )
	f7_arg0.playerDetails.rankIcon:registerAnimationState( "update", f7_local1 )
	f7_arg0.playerDetails.rankIcon:animateToState( "update" )
	f7_arg0.playerDetails.level:setText( Engine.Localize( f7_arg0.playerDetails.level.stringRef, f7_arg1.rank + 1 ) )
	f7_arg0.playerDetails.name:setText( Engine.Localize( f7_arg0.playerDetails.name.stringRef, Engine.MarkLocalized( f7_arg1.gamertag ) ) )
	f7_arg0.playerDetails.rank:setText( Engine.Localize( f7_arg0.playerDetails.rank.stringRef, Engine.MarkLocalized( Engine.Localize( "@" .. Engine.TableLookup( RankTable.File, RankTable.Cols.RankId, f7_arg1.rank, RankTable.Cols.FullRankName ) ) ) ) )
	f7_arg0.playerDetails.presence:setText( Engine.Localize( f7_arg0.playerDetails.presence.stringRef, Engine.MarkLocalized( f7_arg1.presence ) ) )
	if f7_arg1.clanPosition then
		f7_arg0.playerDetails.clanPosition:setText( Engine.Localize( f7_arg0.playerDetails.clanPosition.stringRef, Engine.MarkLocalized( f7_arg1.clanPosition ) ) )
	else
		f7_arg0.playerDetails.clanPosition:setText( "" )
	end
end

LUI.FriendsMenu.RemoveDescription = function ( f8_arg0 )
	if f8_arg0.description then
		f8_arg0.subContainer:removeElement( f8_arg0.description )
		f8_arg0.description = nil
	end
end

LUI.FriendsMenu.AddDescription = function ( f9_arg0, f9_arg1, f9_arg2 )
	if not f9_arg0.description then
		local f9_local0 = CoD.DesignGridHelper( 11 )
		local f9_local1 = LUI.FriendsMenu.ContentTop + CoD.DesignGridHelper( 7 )
		local f9_local2 = CoD.DesignGridHelper( 17, 1 )
		local self = LUI.UIBackgroundPanel.new( CoD.CreateState( f9_local0, f9_local1, f9_local0 + f9_local2, f9_local1 + LUI.FriendsMenu.NumButtons * LUI.FriendsListItem.Height - CoD.DesignGridHelper( 7 ), CoD.AnchorTypes.TopLeft ) )
		f9_arg0.subContainer:addElement( self )
		local f9_local4 = CoD.TextSettings.TitleFontSmall
		if Engine.IsZombiesMode() then
			f9_local4 = CoD.TextSettings.zmHeaderFont
		end
		local f9_local5 = f9_local4.Height / 2
		local f9_local6 = f9_local2 / 2
		local f9_local7 = CoD.CreateState( -f9_local6, -f9_local5, f9_local6, f9_local5, CoD.AnchorTypes.None )
		f9_local7.font = f9_local4.Font
		
		local text = LUI.UIText.new( f9_local7 )
		text:setTextStyle( CoD.TextStyle.ForceUpperCase )
		self:addElement( text )
		self.text = text
		
		f9_arg0.description = self
	end
	if f9_arg2 then
		f9_arg0.description.text:setText( Engine.Localize( f9_arg1, Engine.MarkLocalized( f9_arg2 ) ) )
	else
		f9_arg0.description.text:setText( Engine.Localize( f9_arg1 ) )
	end
end

LUI.FriendsMenu.RemoveNoFriends = function ( f10_arg0 )
	if f10_arg0.noFriends then
		f10_arg0:removeElement( f10_arg0.noFriends )
		f10_arg0.noFriends = nil
	end
end

LUI.FriendsMenu.AddNoFriends = function ( f11_arg0, f11_arg1, f11_arg2 )
	local f11_local0 = nil
	if type( f11_arg1 ) == "function" then
		f11_local0 = f11_arg1( f11_arg2 )
	else
		f11_local0 = f11_arg1
	end
	if not f11_arg0.noFriends then
		local f11_local1 = CoD.TextSettings.TitleFont
		local f11_local2 = f11_local1.Height / 2
		local f11_local3 = CoD.CreateState( 0, -f11_local2, 0, f11_local2, CoD.AnchorTypes.LeftRight )
		f11_local3.font = f11_local1.Font
		local self = LUI.UIText.new( f11_local3 )
		f11_arg0:addElement( self )
		f11_arg0.noFriends = self
	end
	f11_arg0.noFriends:setText( Engine.Localize( f11_local0 ) )
end

LUI.FriendsMenu.BuildSublist = function ( f12_arg0 )
	local f12_local0 = CoD.DesignGridHelper( 11 )
	local f12_local1 = LUI.FriendsMenu.ContentTop + CoD.DesignGridHelper( 7 )
	local f12_local2 = CoD.CreateState( f12_local0, f12_local1, f12_local0 + CoD.DesignGridHelper( 17, 1 ), f12_local1 + LUI.FriendsMenu.NumButtons * LUI.FriendsListItem.Height - CoD.DesignGridHelper( 7 ), CoD.AnchorTypes.TopLeft )
	f12_local2.alpha = 1
	local self = LUI.UIVerticalList.new( f12_local2 )
	self:registerAnimationState( "default", f12_local2 )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.buttonCount = 0
	return self
end

LUI.FriendsMenu.RemovePlayerOptions = function ( f13_arg0 )
	if f13_arg0.playerOptions ~= nil then
		f13_arg0:removeElement( f13_arg0.playerOptions )
		f13_arg0.playerOptions = nil
	end
end

LUI.FriendsMenu.RemoveReportOptions = function ( f14_arg0 )
	if f14_arg0.reportOptions ~= nil then
		f14_arg0:removeElement( f14_arg0.reportOptions )
		f14_arg0.reportOptions = nil
	end
end

LUI.FriendsMenu.AddReportOptions = function ( f15_arg0 )
	local f15_local0 = f15_arg0
	local f15_local1 = f15_arg0:BuildSublist()
	f15_local1.id = "ReportOptions"
	f15_arg0:addElement( f15_local1 )
	local f15_local2 = f15_arg0.list
	f15_arg0.list = f15_local1
	local f15_local3 = function ( f16_arg0, f16_arg1, f16_arg2, f16_arg3 )
		f16_arg0.menu.currentTab.reportFunc( f16_arg1.controller, f16_arg2 )
		LUI.FlowManager.RequestPopupMenu( f16_arg0, "popup_confirm_report", true, controller, false, {
			message_text = Engine.Localize( f16_arg3 )
		} )
	end
	
	f15_arg0:AddButton( "@MENU_REPORT_OFFENSIVE", function ( f17_arg0, f17_arg1 )
		f15_local3( f17_arg0, f17_arg1, Friends.Constants.reportOffensiveLobbyPlayer, "@MENU_REPORT_OFFENSIVE_SUBMIT" )
	end )
	f15_arg0:AddButton( "@MENU_REPORT_EXPLOITING", function ( f18_arg0, f18_arg1 )
		f15_local3( f18_arg0, f18_arg1, Friends.Constants.reportExploitingLobbyPlayer, "@MENU_REPORT_EXPLOITING_SUBMIT" )
	end )
	f15_arg0:AddButton( "@MENU_REPORT_CHEATING", function ( f19_arg0, f19_arg1 )
		f15_local3( f19_arg0, f19_arg1, Friends.Constants.reportCheatingLobbyPlayer, "@MENU_REPORT_CHEATING_SUBMIT" )
	end )
	f15_arg0:AddButton( "@MENU_REPORT_BOOSTING", function ( f20_arg0, f20_arg1 )
		f15_local3( f20_arg0, f20_arg1, Friends.Constants.reportBoostingLobbyPlayer, "@MENU_REPORT_BOOSTING_SUBMIT" )
	end )
	if Engine.EmblemsEnabled() then
		f15_arg0:AddButton( "@MENU_REPORT_EMBLEM", function ( f21_arg0, f21_arg1 )
			f15_local3( f21_arg0, f21_arg1, Friends.Constants.reportEmblemLobbyPlayer, "@MENU_REPORT_EMBLEM_SUBMIT" )
		end )
	end
	f15_arg0.reportOptions = f15_local1
	f15_arg0.reportOptions:registerEventHandler( "popup_inactive", function ( element, event )
		f15_local0:FocusMainList()
	end )
	f15_arg0.list = f15_local2
	f15_local1:clearSavedState()
end

function OnReport( f23_arg0, f23_arg1 )
	f23_arg0.menu:RemoveDescription()
	f23_arg0.menu:RemoveReportOptions()
	f23_arg0.menu.playerOptions:processEvent( {
		name = "lose_focus",
		immediate = true
	} )
	f23_arg0.menu.playerOptions:animateToState( "hidden" )
	f23_arg0.menu.playerOptions.m_inputDisabled = true
	f23_arg0.menu:AddReportOptions()
	f23_arg0.menu.reportOptions:processEvent( {
		name = "gain_focus",
		immediate = true
	} )
end

LUI.FriendsMenu.InviteSentCommon = function ( f24_arg0 )
	f24_arg0:FocusMainList()
end

LUI.FriendsMenu.RemoveChangeStatusOptions = function ( f25_arg0 )
	if f25_arg0.statusOptions ~= nil then
		f25_arg0:removeElement( f25_arg0.statusOptions )
		f25_arg0.statusOptions = nil
	end
end

LUI.FriendsMenu.OnClanSetToCoLeader = function ( f26_arg0, f26_arg1 )
	Clan.SetToCoLeader( f26_arg1.controller )
	f26_arg0.menu:FocusMainList()
end

LUI.FriendsMenu.OnClanSetToClanMember = function ( f27_arg0, f27_arg1 )
	Clan.SetToClanMember( f27_arg1.controller )
	f27_arg0.menu:FocusMainList()
end

LUI.FriendsMenu.OnClanTransferLeadership = function ( f28_arg0, f28_arg1 )
	LUI.FlowManager.RequestAddMenu( f28_arg0, "transferownership_warning", true, f28_arg1.controller, false, data )
end

LUI.FriendsMenu.AddChangeStatusOptions = function ( f29_arg0, f29_arg1 )
	local f29_local0 = f29_arg0:BuildSublist()
	f29_local0.id = "ReportOptions"
	f29_arg0:addElement( f29_local0 )
	local f29_local1 = f29_arg0.list
	f29_arg0.list = f29_local0
	local f29_local2 = function ()
		return Friends.GetEliteClanFriendMemberStatusIndex( f29_arg1, f29_arg0.focusedButton.friendIndex ) == ClanMemberStatus.CoLeader
	end
	
	local f29_local3 = function ()
		return Friends.GetEliteClanFriendMemberStatusIndex( f29_arg1, f29_arg0.focusedButton.friendIndex ) == ClanMemberStatus.Member
	end
	
	local f29_local4 = Friends.GetEliteClanFriendMemberStatus( f29_arg1, f29_arg0.focusedButton.friendIndex )
	f29_arg0:AddButton( "CLANS_STATUS_COLEADER", LUI.FriendsMenu.OnClanSetToCoLeader, f29_local2 )
	f29_arg0:AddButton( "CLANS_STATUS_MEMBER", LUI.FriendsMenu.OnClanSetToClanMember, f29_local3 )
	if Clan.AmILeader( f29_arg1 ) then
		f29_arg0:AddButton( "CLANS_TRANSFER_OWNERSHIP", LUI.FriendsMenu.OnClanTransferLeadership )
	end
	f29_arg0.statusOptions = f29_local0
	f29_arg0.statusOptions:registerEventHandler( "popup_inactive", function ( element, event )
		f29_arg0:FocusMainList()
	end )
	f29_arg0.list = f29_local1
	f29_local0:clearSavedState()
end

function OnChangeStatus( f33_arg0, f33_arg1 )
	f33_arg0.menu.playerOptions:processEvent( {
		name = "lose_focus",
		immediate = true
	} )
	f33_arg0.menu.playerOptions:animateToState( "hidden" )
	f33_arg0.menu.playerOptions.m_inputDisabled = true
	f33_arg0.menu:AddChangeStatusOptions( f33_arg1.controller )
	f33_arg0.menu.statusOptions:processEvent( {
		name = "gain_focus",
		immediate = true
	} )
end

LUI.FriendsMenu.AddInviteToClanButton = function ( f34_arg0, f34_arg1, f34_arg2, f34_arg3 )
	assert( f34_arg2 )
	assert( f34_arg3 )
	local f34_local0 = not Engine.InFrontend()
	return f34_arg0:AddButton( "LUA_MENU_CLAN_INVITE_TO_CLAN", function ( f36_arg0, f36_arg1 )
		if Engine.IsChatRestricted() then
			LUI.FlowManager.RequestPopupMenu( f36_arg0, "user_generated_content_restriction_popup", true, f36_arg1.controller )
		else
			f34_arg3( f36_arg1.controller )
		end
	end
	, function ()
		local f35_local0 = f34_local0
		if not f35_local0 then
			f35_local0 = not f34_arg2( f34_arg1, f34_arg0.focusedButton.friendIndex )
		end
		return f35_local0
	end
	 )
end

LUI.FriendsMenu.AddOnlineFriendOptions = function ( f37_arg0 )
	local f37_local0 = f37_arg0:BuildSublist()
	f37_local0.id = "OnlineFriendOptions"
	f37_arg0:addElement( f37_local0 )
	local f37_local1 = f37_arg0.controller
	local f37_local2 = f37_arg0.list
	f37_arg0.list = f37_local0
	local f37_local3 = not Engine.InFrontend()
	local f37_local4 = Engine.InLobby()
	local f37_local5 = Engine.GetSplitScreen()
	local f37_local6 = nil
	if Engine.IsMultiplayer() then
		local f37_local7 = function ()
			local f38_local0
			if Engine.GetOnlineGame() then
				f38_local0 = not Friends.IsFriendInvitable( f37_local1 )
			else
				f38_local0 = true
			end
			return f38_local0
		end
		
		local f37_local8
		if f37_local3 or f37_local4 or f37_local5 then
			f37_local8 = "@MENU_INVITE_TO_GAME"
			if not f37_local8 then
			
			else
				f37_local6 = f37_arg0:AddButton( f37_local8, function ( f39_arg0, f39_arg1 )
					f39_arg0.menu:InviteSentCommon()
					Friends.InviteOnlineFriend( f39_arg1.controller )
				end, f37_local7 )
				f37_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
			end
		end
		f37_local8 = "@MENU_INVITE_TO_PARTY"
	end
	f37_local6 = f37_arg0:AddButton( "@MENU_JOIN_GAME", function ( f41_arg0, f41_arg1 )
		Friends.JoinOnlineFriend( f41_arg1.controller )
	end, function ()
		local f40_local0
		if Engine.UserCanPlayOnline( f37_local1 ) then
			f40_local0 = not Friends.IsFriendJoinable( f37_local1 )
		else
			f40_local0 = true
		end
		return f40_local0
	end )
	f37_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	if Clan.IsEnabled() and Engine.IsMultiplayer() and Clan.AlreadyMember( f37_local1 ) then
		f37_local6 = LUI.FriendsMenu.AddInviteToClanButton( f37_arg0, f37_local1, Clan.CanISendInviteToFriend, Clan.InviteFriendToClan )
		f37_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if Engine.IsXbox360() or Engine.IsXB3() or Engine.IsPS4() then
		f37_local6 = f37_arg0:AddButton( "@XBOXLIVE_VIEW_PROFILE", function ( f43_arg0, f43_arg1 )
			Friends.ShowOnlineFriendGamercard( f43_arg1.controller )
		end, function ()
			return not Friends.CanShowFriendGamercard( f37_local1 )
		end )
		f37_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	f37_arg0:AddButton( "@MENU_REPORT_PLAYER", OnReport )
	f37_arg0.playerOptions = f37_local0
	f37_arg0.list = f37_local2
	f37_local0:clearSavedState()
end

LUI.FriendsMenu.AddOnlineFriendHelp = function ( f44_arg0 )
	if PlatformShouldShowGameInvites() and Friends.CountPendingPlaystationInvites and Friends.CountPendingPlaystationInvites( f44_arg0.controller ) > 0 then
		f44_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_start",
			helper_text = Engine.Localize( "@PLATFORM_VIEW_GAME_INVITES" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f45_arg0, f45_arg1 )
			if PlatformShouldShowGameInvites() and Friends.CountPendingPlaystationInvites and Friends.CountPendingPlaystationInvites( f45_arg1.controller ) > 0 then
				Engine.Exec( "gameInvitesReceived", f45_arg1.controller )
			end
		end )
	end
end

LUI.FriendsMenu.AddAllFriendOptions = function ( f46_arg0 )
	LUI.FriendsMenu.AddOnlineFriendOptions( f46_arg0 )
end

LUI.FriendsMenu.AddAllFriendHelp = function ( f47_arg0 )
	if PlatformShouldShowGameInvites() and Friends.CountPendingPlaystationInvites and Friends.CountPendingPlaystationInvites( f47_arg0.controller ) > 0 then
		f47_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_start",
			helper_text = Engine.Localize( "@PLATFORM_VIEW_GAME_INVITES" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f48_arg0, f48_arg1 )
			if PlatformShouldShowGameInvites() and Friends.CountPendingPlaystationInvites and Friends.CountPendingPlaystationInvites( f48_arg1.controller ) > 0 then
				Engine.Exec( "gameInvitesReceived", f48_arg1.controller )
			end
		end )
	end
end

LUI.FriendsMenu.AddRecentPlayerOptions = function ( f49_arg0 )
	local f49_local0 = f49_arg0:BuildSublist()
	f49_local0.id = "RecentPlayerOptions"
	f49_arg0:addElement( f49_local0 )
	local f49_local1 = f49_arg0.controller
	local f49_local2 = f49_arg0.list
	f49_arg0.list = f49_local0
	if not Engine.IsXbox360() and not Engine.IsXB3() then
		local f49_local3 = Engine.IsPS4()
	end
	local f49_local4 = not Engine.InFrontend()
	local f49_local5 = Engine.InLobby()
	local f49_local6 = Engine.GetSplitScreen()
	local f49_local7 = nil
	if Engine.IsConsoleGame() then
		if Engine.IsMultiplayer() then
			local f49_local8 = function ()
				return not Engine.GetOnlineGame()
			end
			
			local f49_local9
			if f49_local4 or f49_local5 or f49_local6 then
				f49_local9 = Engine.Localize( "@MENU_INVITE_TO_GAME" )
				if not f49_local9 then
				
				else
					f49_local7 = f49_arg0:AddButton( f49_local9, function ( f51_arg0, f51_arg1 )
						f51_arg0.menu:InviteSentCommon()
						Friends.InviteRecentPlayer( f51_arg1.controller )
					end, f49_local8 )
					f49_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
				end
			end
			f49_local9 = Engine.Localize( "@MENU_INVITE_TO_PARTY" )
		end
		f49_local7 = f49_arg0:AddButton( "@MENU_JOIN_GAME", function ( f53_arg0, f53_arg1 )
			Friends.JoinRecentPlayer( f49_local1 )
		end, function ()
			return not Engine.UserCanPlayOnline( f49_local1 )
		end )
		f49_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if Clan.IsEnabled() and Engine.IsMultiplayer() and Clan.AlreadyMember( f49_local1 ) then
		f49_local7 = LUI.FriendsMenu.AddInviteToClanButton( f49_arg0, f49_local1, Clan.CanISendInviteToRecentPlayer, Clan.InviteRecentPlayerToClan )
		f49_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if Engine.IsXbox360() or Engine.IsXB3() or Engine.IsPS4() then
		f49_arg0:AddButton( "@XBOXLIVE_VIEW_PROFILE", function ( f54_arg0, f54_arg1 )
			Friends.ShowRecentPlayerGamercard( f49_local1 )
		end )
	end
	if not Engine.IsPS4() then
		f49_local7 = f49_arg0:AddButton( Engine.IsXB3() and "@LUA_MENU_FRIEND_FOLLOW" or "@MENU_FRIEND_REQUEST", function ( f56_arg0, f56_arg1 )
			Friends.RequestRecentPlayerAsFriend( f49_local1 )
		end, function ()
			return Friends.IsRecentPlayerAFriend( f49_local1 )
		end )
		f49_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	f49_arg0:AddButton( "@MENU_REPORT_PLAYER", OnReport )
	f49_arg0.playerOptions = f49_local0
	f49_arg0.list = f49_local2
	f49_local0:clearSavedState()
end

LUI.FriendsMenu.AddRecentPlayerHelp = function ( f57_arg0 )
	f57_arg0:AddOnlineFriendHelp()
end

LUI.FriendsMenu.AddLivePartyPlayerOptions = function ( f58_arg0 )
	local f58_local0 = f58_arg0:BuildSublist()
	f58_local0.id = "RecentPlayerOptions"
	f58_arg0:addElement( f58_local0 )
	local f58_local1 = f58_arg0.controller
	local f58_local2 = f58_arg0.list
	f58_arg0.list = f58_local0
	if not Engine.IsXbox360() and not Engine.IsXB3() then
		local f58_local3 = Engine.IsPS4()
	end
	local f58_local4 = not Engine.InFrontend()
	local f58_local5 = Engine.InLobby()
	local f58_local6 = Engine.GetSplitScreen()
	local f58_local7 = nil
	if Engine.IsMultiplayer() then
		local f58_local8 = function ()
			local f59_local0 = Friends.IsLivePartyLocal( f58_local1 )
			if not f59_local0 then
				if Engine.GetOnlineGame() then
					f59_local0 = not Friends.IsLivePartyFriendInvitable( f58_local1 )
				else
					f59_local0 = true
				end
			end
			return f59_local0
		end
		
		local f58_local9
		if f58_local4 or f58_local5 or f58_local6 then
			f58_local9 = Engine.Localize( "@MENU_INVITE_TO_GAME" )
			if not f58_local9 then
			
			else
				f58_local7 = f58_arg0:AddButton( f58_local9, function ( f60_arg0, f60_arg1 )
					f60_arg0.menu:InviteSentCommon()
					Friends.InviteLivePartyFriend( f60_arg1.controller )
				end, f58_local8 )
				f58_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
			end
		end
		f58_local9 = Engine.Localize( "@MENU_INVITE_TO_PARTY" )
	end
	f58_local7 = f58_arg0:AddButton( "@MENU_JOIN_GAME", function ( f62_arg0, f62_arg1 )
		Friends.JoinLivePartyFriend( f62_arg1.controller )
	end, function ()
		local f61_local0 = Friends.IsLivePartyLocal( f58_local1 )
		if not f61_local0 then
			if Engine.UserCanPlayOnline( f58_local1 ) then
				f61_local0 = not Friends.IsLivePartyFriendJoinable( f58_local1 )
			else
				f61_local0 = true
			end
		end
		return f61_local0
	end )
	f58_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	if Clan.IsEnabled() and Engine.IsMultiplayer() and Clan.AlreadyMember( f58_local1 ) then
		f58_local7 = LUI.FriendsMenu.AddInviteToClanButton( f58_arg0, f58_local1, Clan.CanISendInviteToLiveParty, Clan.InviteLivePartyToClan )
		f58_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if Engine.IsXbox360() or Engine.IsXB3() or Engine.IsPS4() then
		f58_arg0:AddButton( "@XBOXLIVE_VIEW_PROFILE", function ( f63_arg0, f63_arg1 )
			Friends.ShowLivePartyFriendGamercard( f63_arg1.controller )
		end )
	end
	f58_local7 = f58_arg0:AddButton( "@MENU_REPORT_PLAYER", OnReport, function ()
		return Friends.IsLivePartyFriendMe( f58_local1, f58_arg0.focusedButton.friendIndex )
	end )
	f58_local7:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	f58_arg0.playerOptions = f58_local0
	f58_arg0.list = f58_local2
	f58_local0:clearSavedState()
end

LUI.FriendsMenu.AddLivePartyPlayerHelp = function ( f65_arg0 )
	local f65_local0 = f65_arg0
	f65_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_start",
		helper_text = Engine.Localize( "@MENU_INVITE_FRIENDS" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f66_arg0, f66_arg1 )
		if Friends.OpenSystemFriendsList then
			Friends.OpenSystemFriendsList( f66_arg1.controller )
		else
			Engine.Exec( "xshowfriendslist" )
		end
	end )
	if PlatformShouldShowPartyUI() then
		f65_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_select",
			helper_text = Engine.Localize( "@PLATFORM_PARTY_UI" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f67_arg0, f67_arg1 )
			Friends.OpenLivePartyUI( f67_arg1.controller )
		end )
	end
	if PlatformShouldShowPartyGameInvites() and Friends.HasPartyGameInvite() then
		f65_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_start",
			helper_text = Engine.Localize( "@XBOXLIVE_PARTY_INVITE_ACCEPT" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f68_arg0, f68_arg1 )
			if Friends.HasPartyGameInvite() then
				Friends.AcceptLivePartyInvitation( f68_arg1.controller )
			end
		end )
	end
end

LUI.FriendsMenu.OnClanKickMemberFromClan = function ( f69_arg0, f69_arg1 )
	LUI.FlowManager.RequestAddMenu( f69_arg0, "kickclanmember_warning", true, f69_arg1.controller, false )
end

LUI.FriendsMenu.AddClanMemberOptions = function ( f70_arg0 )
	local f70_local0 = f70_arg0:BuildSublist()
	f70_local0.id = "ClanMemberOptions"
	f70_arg0:addElement( f70_local0 )
	local f70_local1 = f70_arg0.controller
	local f70_local2 = f70_arg0.list
	f70_arg0.list = f70_local0
	local f70_local3 = not Engine.InFrontend()
	local f70_local4 = Engine.InLobby()
	local f70_local5 = Engine.GetSplitScreen()
	local f70_local6 = nil
	if Engine.IsMultiplayer() then
		local f70_local7 = function ()
			local f71_local0
			if Engine.GetOnlineGame() then
				f71_local0 = Friends.IsEliteClanFriendMe( f70_local1, f70_arg0.focusedButton.friendIndex )
			else
				f71_local0 = true
			end
			return f71_local0
		end
		
		local f70_local8
		if f70_local3 or f70_local4 or f70_local5 then
			f70_local8 = "@MENU_INVITE_TO_GAME"
			if not f70_local8 then
			
			else
				f70_local6 = f70_arg0:AddButton( f70_local8, function ( f72_arg0, f72_arg1 )
					f72_arg0.menu:InviteSentCommon()
					Friends.InviteEliteClanFriend( f72_arg1.controller )
				end, f70_local7 )
				f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
			end
		end
		f70_local8 = "@MENU_INVITE_TO_PARTY"
	end
	f70_local6 = f70_arg0:AddButton( "@MENU_JOIN_GAME", function ( f74_arg0, f74_arg1 )
		Friends.JoinEliteClanFriend( f74_arg1.controller )
	end, function ()
		local f73_local0
		if Engine.UserCanPlayOnline( f70_local1 ) then
			f73_local0 = Friends.IsEliteClanFriendMe( f70_local1, f70_arg0.focusedButton.friendIndex )
		else
			f73_local0 = true
		end
		return f73_local0
	end )
	f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	if Engine.IsXbox360() or Engine.IsXB3() or Engine.IsPS4() then
		f70_local6 = f70_arg0:AddButton( "@XBOXLIVE_VIEW_PROFILE", function ( f75_arg0, f75_arg1 )
			Friends.ShowEliteClanFriendGamercard( f75_arg1.controller )
		end, nil )
		f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if Clan.CanIChangeMemberStatus( f70_local1 ) then
		f70_local6 = f70_arg0:AddButton( "CLANS_CHANGE_MEMBER_STATUS", OnChangeStatus, function ()
			return Friends.IsEliteClanFriendMe( f70_local1, f70_arg0.focusedButton.friendIndex )
		end, nil )
		f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if Clan.CanIKickMember( f70_local1 ) then
		f70_local6 = f70_arg0:AddButton( "LUA_MENU_CLAN_KICK_FROM_CLAN", LUI.FriendsMenu.OnClanKickMemberFromClan, function ()
			return Friends.IsEliteClanFriendMe( f70_local1, f70_arg0.focusedButton.friendIndex )
		end )
		f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	if not Engine.IsPS4() then
		f70_local6 = f70_arg0:AddButton( Engine.IsXB3() and "@LUA_MENU_FRIEND_FOLLOW" or "@MENU_FRIEND_REQUEST", function ( f79_arg0, f79_arg1 )
			Friends.RequestEliteClanPlayerAsFriend( f70_local1 )
		end, function ()
			local f78_local0 = Friends.IsEliteClanFriendMe( f70_local1, f70_arg0.focusedButton.friendIndex )
			if not f78_local0 then
				f78_local0 = Friends.IsEliteClanPlayerAFriend( f70_local1 )
			end
			return f78_local0
		end )
		f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	end
	f70_local6 = f70_arg0:AddButton( "@MENU_REPORT_PLAYER", OnReport, function ()
		return Friends.IsEliteClanFriendMe( f70_local1, f70_arg0.focusedButton.friendIndex )
	end )
	f70_local6:setDisabledRefreshRate( LUI.FriendsMenu.ButtonRefreshRate )
	f70_arg0.playerOptions = f70_local0
	f70_arg0.list = f70_local2
	f70_local0:clearSavedState()
end

LUI.FriendsMenu.AddClanHelp = function ( f81_arg0 )
	f81_arg0:AddOnlineFriendHelp()
end

LUI.FriendsMenu.AddMoreOptionsDescription = function ( f82_arg0 )
	f82_arg0:AddDescription( "@LUA_MENU_FRIENDS_OPTIONS", Engine.Localize( CoD.UsingController() and ButtonMap.button_action.string or ButtonMap.button_action.keyboard_mouse_string ) )
end

LUI.FriendsMenu.UpdateScrollText = function ( f83_arg0, f83_arg1, f83_arg2 )
	f83_arg0.scrollText:setText( Engine.Localize( "MENU_X_SLASH_Y", f83_arg1, f83_arg2 ) )
end

function OnFocusFriend( f84_arg0, f84_arg1 )
	if Engine.IsPC() and f84_arg0.menu.playerOptions ~= nil then
		return 
	elseif f84_arg0.menu.highlightedButton ~= f84_arg0 then
		if f84_arg0.menu.highlightedButton ~= nil then
			f84_arg0.menu.highlightedButton:SetHighlight( false )
		end
		f84_arg0.menu.currentTab.xuidFunc( f84_arg0.menu.controller, LUI.clamp( f84_arg0.friendIndex, 0, math.max( 0, f84_arg0.menu.currentTab.countFunc( f84_arg0.controller ) - 1 ) ) )
		f84_arg0.menu.playerCard:feedContent( f84_arg0.data )
		f84_arg0.menu:RefreshPlayerDetails( f84_arg0.data )
		f84_arg0.menu:AddMoreOptionsDescription()
		if Engine.IsPC() then
			f84_arg0.menu:RemoveReportOptions()
			f84_arg0.menu:RemovePlayerOptions()
		end
	end
	f84_arg0:SetHighlight( true )
	if f84_arg0.menu.focusedButton and f84_arg0.menu.focusedButton ~= f84_arg0 then
		f84_arg0.menu.focusedButton:SetHighlight( false )
	end
	f84_arg0.menu:RemoveChangeStatusOptions()
	f84_arg0.menu:UpdateScrollText( f84_arg0.friendIndex + 1, f84_arg0.menu.friendTotal )
	f84_arg0.menu.focusedButton = f84_arg0
	f84_arg0.menu.highlightedButton = nil
end

function OnSelectFriend( f85_arg0, f85_arg1 )
	f85_arg0.menu:RemovePlayerOptions()
	if Engine.IsPC() then
		if f85_arg0 ~= f85_arg0.menu.focusedButton then
			OnFocusFriend( f85_arg0, f85_arg1 )
		else
			f85_arg0.menu:RemoveReportOptions()
			f85_arg0.menu:RemovePlayerOptions()
			f85_arg0.menu:RemoveChangeStatusOptions()
		end
	end
	f85_arg0.menu:RemoveDescription()
	f85_arg0.menu.currentTab.optionsFunc( f85_arg0.menu )
	f85_arg0.menu.list:processEvent( {
		name = "lose_focus"
	} )
	f85_arg0.menu.playerOptions:processEvent( {
		name = "gain_focus"
	} )
	f85_arg0.menu.highlightedButton = f85_arg0
end

LUI.FriendsMenu.Page = function ( f86_arg0, f86_arg1 )
	if f86_arg0.focusedButton ~= nil then
		local f86_local0 = f86_arg0.focusedButton.index
		local f86_local1 = LUI.clamp( f86_arg0.focusedButton.index + f86_arg0.friendOffset - 1 + f86_arg1, 0, math.max( 0, f86_arg0.friendCount - 1 ) )
		local f86_local2 = f86_arg0.friendOffset
		f86_arg0.friendOffset = LUI.clamp( f86_arg0.friendOffset + f86_arg1, 0, math.max( 0, f86_arg0.friendCount - LUI.FriendsMenu.NumButtons ) )
		local f86_local3 = 1 + f86_local1 - f86_arg0.friendOffset
		if f86_local0 == f86_local3 then
			Engine.PlaySound( f86_arg0.focusedButton.gainFocusSFX )
			OnFocusFriend( f86_arg0.focusedButton, {} )
		else
			LUI.UIElement.processNavigationEvent( f86_arg0.focusedButton, nil, LUI.FriendsMenu.GetButtonForIndex( f86_arg0, f86_local3 ) )
		end
		if f86_local2 ~= f86_arg0.friendOffset then
			f86_arg0.currentTab.xuidFunc( f86_arg0.controller, f86_local1 )
			f86_arg0:RefreshList()
		end
	end
end

function OnFriendGamepadButton( f87_arg0, f87_arg1 )
	if f87_arg1.down and f87_arg0:isInFocus() then
		if f87_arg1.qualifier == ButtonQualifiers.Mousewheel then
			if f87_arg1.button == "up" then
				f87_arg0.menu:Page( -1 )
			elseif f87_arg1.button == "down" then
				f87_arg0.menu:Page( 1 )
			end
			return true
		elseif f87_arg1.button == "left" then
			f87_arg0.menu:Page( -LUI.FriendsMenu.NumButtons )
			return true
		elseif f87_arg1.button == "right" then
			f87_arg0.menu:Page( LUI.FriendsMenu.NumButtons )
			return true
		elseif f87_arg1.button == "up" and f87_arg0.index == 1 then
			f87_arg0.menu:Page( -1 )
			return true
		elseif f87_arg1.button == "down" and f87_arg0.index == LUI.FriendsMenu.NumButtons then
			f87_arg0.menu:Page( 1 )
			return true
		end
	end
	return LUI.UIButton.GamepadButton( f87_arg0, f87_arg1 )
end

LUI.FriendsMenu.OnBackButton = function ( f88_arg0, f88_arg1, f88_arg2 )
	if f88_arg2.reportOptions then
		f88_arg2:RemoveReportOptions()
		f88_arg2.playerOptions.m_inputDisabled = false
		f88_arg2.playerOptions:animateToState( "default" )
		f88_arg2.playerOptions:processEvent( {
			name = "gain_focus"
		} )
	elseif f88_arg2.playerOptions then
		f88_arg2:FocusMainList()
		f88_arg2:AddMoreOptionsDescription()
	elseif f88_arg2.statusOptions then
		f88_arg2:RemoveChangeStatusOptions()
		f88_arg2.playerOptions:animateToState( "default" )
		f88_arg2.playerOptions:processEvent( {
			name = "gain_focus"
		} )
		f88_arg0.menu.playerOptions.m_inputDisabled = false
	else
		if PersistentBackground ~= nil and not PersistentBackground.IsCurrent( PersistentBackground.Variants.FriendsBackground ) then
			if PersistentBackground.IsCurrent( PersistentBackground.Variants.OptionsBackground ) then
				
			elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.MPBackground ) then
				PersistentBackground.ChangeBackground( CoD.Background.DefaultStatic, CoD.Background.Default )
			elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
				PersistentBackground.PopStackedBackground()
			end
		end
		LUI.FlowManager.RequestLeaveMenu( f88_arg0 )
	end
end

LUI.FriendsMenu.FocusMainList = function ( f89_arg0 )
	if LUI.FriendsMenu.FriendsMenuHasFocus() then
		f89_arg0:RemoveReportOptions()
		f89_arg0:RemovePlayerOptions()
		f89_arg0:RemoveChangeStatusOptions()
		f89_arg0:AddMoreOptionsDescription()
		if Engine.IsPC() and f89_arg0.focusedButton ~= nil then
			local f89_local0 = f89_arg0.focusedButton:isInFocus()
			f89_arg0.focusedButton:setFocus( true )
			f89_arg0.list:saveState()
			f89_arg0.focusedButton:setFocus( f89_local0 )
		end
		f89_arg0.list:processEvent( {
			name = "gain_focus"
		} )
	end
end

LUI.FriendsMenu.TickRefresh = function ( f90_arg0 )
	f90_arg0:RefreshList()
end

LUI.FriendsMenu.GetButtonForIndex = function ( f91_arg0, f91_arg1 )
	return f91_arg0.list:getChildById( "FriendsListItem" .. f91_arg1 )
end

LUI.FriendsMenu.RefreshList = function ( f92_arg0 )
	if Engine.IsXB3() then
		Engine.ExecNow( "friends_refresh" )
	end
	Engine.ExecNow( "refreshfacebookfriends" )
	local f92_local0 = f92_arg0.friendCount
	f92_arg0.friendTotal = f92_arg0.currentTab.totalFunc( f92_arg0.controller )
	f92_arg0.friendCount = f92_arg0.currentTab.countFunc( f92_arg0.controller )
	f92_arg0.friendData = {}
	local f92_local1 = f92_arg0.focusedButton and f92_arg0.focusedButton.friendIndex or 0
	if f92_arg0.focusedButton ~= nil then
		local f92_local2 = f92_arg0.focusedButton.data
		local f92_local3 = f92_arg0.focusedButton.data.xuid
	end
	local f92_local4 = f92_local2 and f92_local3 or -1
	local f92_local5 = f92_local1
	f92_arg0.friendOffset, f92_local5 = f92_arg0.currentTab.cursorFunc( f92_arg0.controller, LUI.FriendsMenu.NumButtons, f92_local1, f92_arg0.friendOffset )
	for f92_local6 = 1, LUI.FriendsMenu.NumButtons, 1 do
		local f92_local9 = LUI.FriendsMenu.GetButtonForIndex( f92_arg0, f92_local6 )
		local f92_local10 = f92_local6 + f92_arg0.friendOffset - 1
		if f92_local10 < f92_arg0.friendCount then
			f92_local9.friendIndex = f92_local10
			f92_local9:animateToState( "default" )
			local f92_local11 = {
				xuid = f92_arg0.currentTab.xuidGetFunc( f92_arg0.controller, f92_local10 ),
				clantag = f92_arg0.currentTab.clanTagFunc( f92_arg0.controller, f92_local10 ),
				gamertag = f92_arg0.currentTab.gamerTagFunc( f92_arg0.controller, f92_local10 ),
				presence = f92_arg0.currentTab.presenceFunc( f92_arg0.controller, f92_local10 ),
				rank = f92_arg0.currentTab.rankFunc( f92_arg0.controller, f92_local10 ),
				prestige = f92_arg0.currentTab.prestigeFunc( f92_arg0.controller, f92_local10 ),
				rankIcons = f92_arg0.currentTab.rankIconsFunc( f92_arg0.controller, f92_local10 ),
				background = f92_arg0.currentTab.backgroundFunc( f92_arg0.controller, f92_local10 )
			}
			if f92_arg0.currentTab.clanPositionFunc then
				f92_local11.clanPosition = f92_arg0.currentTab.clanPositionFunc( f92_arg0.controller, f92_local10 )
			end
			f92_local9:Refresh( f92_local11 )
			f92_local9:makeFocusable()
			if not Engine.IsConsoleGame() then
				f92_local9:setHandleMouseButton( true )
			end
		end
		f92_local9:animateToState( "hidden" )
		f92_local9:makeNotFocusable()
		if not Engine.IsConsoleGame() then
			f92_local9:setHandleMouseButton( false )
		end
	end
	if f92_arg0.friendCount > 0 then
		f92_arg0:RemoveNoFriends()
		if f92_local0 and f92_local0 < 1 then
			f92_arg0:FocusMainList()
		end
		if f92_arg0.focusedButton ~= nil then
			local f92_local6 = LUI.FriendsMenu.GetButtonForIndex( f92_arg0, f92_local5 - f92_arg0.friendOffset + 1 )
			if f92_local1 ~= f92_local5 then
				if f92_arg0.focusedButton:isInFocus() then
					LUI.UIElement.processNavigationEvent( f92_arg0.focusedButton, {
						controller = f92_arg0.controller
					}, f92_local6 )
				else
					f92_arg0.focusedButton:SetHighlight( false )
					f92_local6:SetHighlight( true )
					f92_arg0.highlightedButton = f92_local6
					f92_arg0.focusedButton:setFocus( false )
					f92_local6:setFocus( true )
					f92_arg0.list:saveState()
					f92_local6:setFocus( false )
					f92_arg0:UpdateScrollText( f92_local5 + 1, f92_arg0.friendTotal )
				end
				f92_arg0.focusedButton = f92_local6
			elseif f92_local4 ~= -1 and f92_local4 ~= f92_local6.data.xuid then
				f92_arg0:JumpToTop()
			end
			f92_arg0.playerCard:feedContent( f92_arg0.focusedButton.data )
			f92_arg0:RefreshPlayerDetails( f92_arg0.focusedButton.data )
		end
		f92_arg0.subContainer:animateToState( "default" )
	else
		f92_arg0:AddNoFriends( f92_arg0.currentTab.noFriends, f92_arg0.controller )
		f92_arg0.subContainer:animateToState( "hidden" )
	end
	if f92_local0 ~= f92_arg0.friendCount then
		f92_arg0.list:updateNavigation()
	end
	if f92_arg0.friendCount ~= f92_arg0.friendTotal then
		f92_arg0:UpdateScrollText( f92_local5 + 1, f92_arg0.friendTotal )
		f92_arg0.list:updateNavigation()
	end
end

LUI.FriendsMenu.JumpToTop = function ( f93_arg0 )
	f93_arg0:RemovePlayerOptions()
	f93_arg0:RemoveReportOptions()
	f93_arg0:RemoveChangeStatusOptions()
	f93_arg0:AddMoreOptionsDescription()
	f93_arg0.friendOffset = 0
	f93_arg0.currentTab.xuidFunc( f93_arg0.controller, 0 )
	f93_arg0.list:processEvent( {
		name = "lose_focus"
	} )
	f93_arg0.list:clearSavedState()
	f93_arg0:RefreshList()
	if LUI.FriendsMenu.FriendsMenuHasFocus() then
		f93_arg0.list:processEvent( {
			name = "gain_focus"
		} )
	end
end

LUI.FriendsMenu.ChangeTab = function ( f94_arg0, f94_arg1 )
	f94_arg0.currentTab = f94_arg1
	f94_arg0:JumpToTop()
	f94_arg0:AddHelpButtons()
	f94_arg0.currentTab:helpFunc()
end

LUI.FriendsMenu.OnlineFriendsTab = {
	label = "@LUA_MENU_FRIENDS",
	noFriends = "@PLATFORM_NO_FRIENDS",
	cursorFunc = Friends.GetOnlineFriendsCursorPos,
	countFunc = Friends.GetOnlineFriendsCount,
	totalFunc = Friends.GetOnlineFriendsTotal,
	clanTagFunc = Friends.GetOnlineFriendClanTag,
	gamerTagFunc = Friends.GetOnlineFriendGamertag,
	presenceFunc = Friends.GetOnlineFriendPresence,
	rankFunc = Friends.GetOnlineFriendRank,
	rankIconsFunc = Friends.GetOnlineFriendCustomRankIcons,
	prestigeFunc = Friends.GetOnlineFriendPrestige,
	backgroundFunc = Friends.GetOnlineFriendBackground,
	xuidFunc = Friends.SetOnlineFriendStoredXUID,
	xuidGetFunc = Friends.GetOnlineFriendXUID,
	reportFunc = Friends.ReportOnlineFriend,
	optionsFunc = LUI.FriendsMenu.AddOnlineFriendOptions,
	helpFunc = LUI.FriendsMenu.AddOnlineFriendHelp
}
LUI.FriendsMenu.RecentPlayersTab = {
	label = "@MENU_RECENT_PLAYERS",
	noFriends = "@LUA_MENU_NO_RECENT_PLAYERS",
	cursorFunc = Friends.GetRecentPlayersCursorPos,
	countFunc = Friends.GetRecentPlayersCount,
	totalFunc = Friends.GetRecentPlayersCount,
	clanTagFunc = Friends.GetRecentPlayerClanTag,
	gamerTagFunc = Friends.GetRecentPlayerGamertag,
	presenceFunc = Friends.GetRecentPlayerPresence,
	rankFunc = Friends.GetRecentPlayerRank,
	rankIconsFunc = Friends.GetRecentPlayerCustomRankIcons,
	prestigeFunc = Friends.GetRecentPlayerPrestige,
	backgroundFunc = Friends.GetRecentPlayerBackground,
	xuidFunc = Friends.SetRecentPlayerStoredXUID,
	xuidGetFunc = Friends.GetRecentPlayerXUID,
	reportFunc = Friends.ReportRecentPlayer,
	optionsFunc = LUI.FriendsMenu.AddRecentPlayerOptions,
	helpFunc = LUI.FriendsMenu.AddRecentPlayerHelp
}
LUI.FriendsMenu.LivePartyTab = {
	label = "@XBOXLIVE_LIVE_PARTY",
	noFriends = "@PLATFORM_NOT_IN_PARTY",
	cursorFunc = Friends.GetLivePartyFriendsCursorPos,
	countFunc = Friends.GetLivePartyFriendsCount,
	totalFunc = Friends.GetLivePartyFriendsCount,
	clanTagFunc = Friends.GetLivePartyFriendClanTag,
	gamerTagFunc = Friends.GetLivePartyFriendGamertag,
	presenceFunc = Friends.GetLivePartyFriendPresence,
	rankFunc = Friends.GetLivePartyFriendRank,
	rankIconsFunc = Friends.GetLivePartyFriendCustomRankIcons,
	prestigeFunc = Friends.GetLivePartyFriendPrestige,
	backgroundFunc = Friends.GetLivePartyFriendBackground,
	xuidFunc = Friends.SetLivePartyFriendStoredXUID,
	xuidGetFunc = Friends.GetLivePartyFriendXUID,
	reportFunc = Friends.ReportLivePartyFriend,
	optionsFunc = LUI.FriendsMenu.AddLivePartyPlayerOptions,
	helpFunc = LUI.FriendsMenu.AddLivePartyPlayerHelp
}
LUI.FriendsMenu.ClanTab = {
	label = "CLANS_CLANS",
	noFriends = function ( f95_arg0 )
		if Clan.IsDownloadingData( f95_arg0 ) then
			return "MENU_DOWNLOADING"
		else
			return "CLANS_NOT_IN_CLAN_HEADER"
		end
	end,
	cursorFunc = Friends.GetEliteClanFriendsCursorPos,
	countFunc = Friends.GetEliteClanFriendsCount,
	totalFunc = Friends.GetEliteClanFriendsCount,
	clanTagFunc = Friends.GetEliteClanFriendClanTag,
	gamerTagFunc = Friends.GetEliteClanFriendGamertag,
	presenceFunc = Friends.GetEliteClanFriendPresence,
	rankFunc = Friends.GetEliteClanFriendRank,
	rankIconsFunc = Friends.GetEliteClanFriendCustomRankIcons,
	prestigeFunc = Friends.GetEliteClanFriendPrestige,
	backgroundFunc = Friends.GetEliteClanFriendBackground,
	clanPositionFunc = Friends.GetEliteClanFriendMemberStatus,
	xuidFunc = Friends.SetEliteClanFriendStoredXUID,
	xuidGetFunc = Friends.GetEliteClanFriendXUID,
	reportFunc = Friends.ReportEliteClanFriend,
	optionsFunc = LUI.FriendsMenu.AddClanMemberOptions,
	helpFunc = LUI.FriendsMenu.AddClanHelp
}
LUI.FriendsMenu.AddTabs = function ( f96_arg0, f96_arg1, f96_arg2 )
	local f96_local0 = CoD.MFTabManager.new( nil, CoD.CreateState( 0, LUI.MenuTemplate.ListTop, 0, LUI.MenuTemplate.ListTop + 25, CoD.AnchorTypes.TopLeftRight ), f96_arg1 )
	f96_local0:keepRightBumperAlignedToHeader( true )
	f96_local0.tabSelected = 1
	f96_arg0:addElement( f96_local0 )
	local f96_local1 = {}
	if not f96_arg1 then
		f96_local1[#f96_local1 + 1] = LUI.FriendsMenu.OnlineFriendsTab
		f96_local1[#f96_local1 + 1] = LUI.FriendsMenu.RecentPlayersTab
		if f96_arg2 then
			f96_local0.tabSelected = #f96_local1
		end
	end
	if not f96_arg1 and (Engine.IsXbox360() or Engine.IsXB3()) then
		f96_local1[#f96_local1 + 1] = LUI.FriendsMenu.LivePartyTab
		if Friends.HasPartyGameInvite() and not f96_arg2 then
			f96_local0.tabSelected = #f96_local1
		end
	end
	if Clan.IsEnabled() and Engine.IsMultiplayer() and Engine.InFrontend() then
		f96_local1[#f96_local1 + 1] = LUI.FriendsMenu.ClanTab
	end
	for f96_local2 = 1, #f96_local1, 1 do
		local f96_local5 = f96_local2
		f96_local0:addTab( f96_arg0.controller, f96_local1[f96_local5].label, function ()
			f96_arg0:ChangeTab( f96_local1[f96_local5] )
		end )
	end
	CoD.MFTabManager.SetCentered( f96_local0, LUI.MenuTemplate.ListTop )
	f96_local0:refreshTab( f96_arg0.controller )
end

LUI.FriendsMenu.AddScrollText = function ( f98_arg0 )
	local f98_local0 = LUI.FriendsMenu.ContentTop + LUI.FriendsMenu.NumButtons * LUI.FriendsListItem.Height
	local f98_local1 = CoD.TextSettings.TitleFontTiny
	local f98_local2 = CoD.CreateState( 0, f98_local0, LUI.FriendsListItem.Width, f98_local0 + f98_local1.Height, CoD.AnchorTypes.TopLeft )
	local f98_local3 = Engine.GetServerType()
	local f98_local4 = nil
	if f98_local3 == 0 then
		f98_local4 = Colors.white
	elseif f98_local3 == 1 then
		f98_local4 = Colors.grey_5
	else
		f98_local4 = Colors.grey_4
	end
	f98_local2.color = f98_local4
	f98_local2.font = f98_local1.Font
	f98_local2.alignment = LUI.Alignment.Center
	local self = LUI.UIText.new( f98_local2 )
	f98_arg0.subContainer:addElement( self )
	f98_arg0.scrollText = self
end

LUI.FriendsMenu.AddHelpButtons = function ( f99_arg0 )
	LUI.ButtonHelperText.ClearHelperTextObjects( f99_arg0.help, {
		side = "all"
	} )
	local f99_local0 = f99_arg0
	if Engine.IsConsoleGame() or Engine.IsGamepadEnabled() then
		f99_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_dpad_left",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_UP" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f100_arg0, f100_arg1 )
			f99_local0:Page( -LUI.FriendsMenu.NumButtons )
		end )
		f99_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_dpad_right",
			helper_text = Engine.Localize( "@LUA_MENU_PAGE_DOWN" ),
			side = "right",
			clickable = true,
			priority = -1000
		}, function ( f101_arg0, f101_arg1 )
			f99_local0:Page( LUI.FriendsMenu.NumButtons )
		end )
	end
	f99_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@LUA_MENU_TOP" ),
		side = "right",
		clickable = true,
		priority = -1000
	}, function ( f102_arg0, f102_arg1 )
		f99_local0:JumpToTop()
	end )
	f99_arg0:AddBackButton( function ( f103_arg0, f103_arg1 )
		LUI.FriendsMenu.OnBackButton( f103_arg0, f103_arg1, f99_local0 )
	end )
end

function OnLiveConnectionUpdate( f104_arg0, f104_arg1 )
	if f104_arg1.signed_in == nil then
		local f104_local0 = Engine.IsNetworkConnected()
		if f104_local0 then
			f104_local0 = Engine.IsUserSignedInToLive()
		end
		f104_arg1.signed_in = f104_local0
	end
	if f104_arg1.signed_in == false then
		LUI.FlowManager.RequestLeaveMenu( f104_arg0 )
	end
end

function showOptionsBackground( f105_arg0 )
	if Engine.InFrontend() then
		if not Engine.IsMultiplayer() then
			PersistentBackground.ChangeBackground( CoD.Background.SPOptionsStatic, CoD.Background.SPOptions )
		elseif Lobby.virtualLobbyStarted or Engine.GetDvarBool( "virtualLobbyActive" ) then
			PersistentBackground.Set( PersistentBackground.Variants.FriendsBackground )
			PersistentBackground.Show()
		elseif PersistentBackground.UseCoopBkg then
			PersistentBackground.PushStackedBackground( CoD.CoopBackground.Friends )
		else
			PersistentBackground.ChangeBackground( CoD.Background.DefaultOptionsStatic, CoD.Background.DefaultOptions )
		end
	end
end

LUI.FriendsMenu.AddRefreshTimer = function ( f106_arg0 )
	local self = LUI.UITimer.new( 1000, "TickRefresh", nil, false )
	self.id = "RefreshTimer"
	local f106_local1 = f106_arg0
	f106_arg0:addEventHandler( "TickRefresh", function ( f107_arg0, f107_arg1 )
		f106_local1:TickRefresh()
	end )
	f106_arg0:addElement( self )
end

LUI.FriendsMenu.OnClose = function ()
	Friends.SetExclusiveController( -1 )
end

LUI.FriendsMenu.new = function ( f109_arg0, f109_arg1 )
	local f109_local0 = {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = -200,
		right = 200,
		top = -200,
		bottom = 200,
		material = RegisterMaterial( "black" ),
		alpha = 0.5
	}
	local f109_local1 = f109_arg1.isClanRoster and "CLANS_ROSTER" or "@LUA_MENU_FRIENDS"
	local f109_local2 = LUI.FriendsListItem.Width
	local f109_local3 = LUI.MenuTemplate.new( f109_arg0, {
		menu_title = f109_local1,
		menu_title_width = f109_local2,
		menu_width = f109_local2,
		menu_top_indent = LUI.FriendsMenu.TopOffset,
		menu_height = LUI.FriendsMenu.NumButtons * LUI.FriendsListItem.Height,
		do_not_add_friends_helper = true,
		uppercase_title = true,
		menu_bg_state = f109_local0
	} )
	f109_local3:setClass( LUI.FriendsMenu )
	local f109_local4 = f109_arg1.exclusiveController
	if not f109_local4 then
		f109_local4 = Engine.GetFirstActiveController()
	end
	f109_local3.controller = f109_local4
	f109_local3.list.noWrap = true
	Friends.SetExclusiveController( f109_local3.controller )
	f109_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f109_local4.alpha = 1
	
	local subContainer = LUI.UIElement.new( f109_local4 )
	subContainer:registerAnimationState( "default", f109_local4 )
	subContainer:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f109_local3:addElement( subContainer )
	f109_local3.subContainer = subContainer
	
	f109_local3:registerEventHandler( "live_connection", OnLiveConnectionUpdate )
	f109_local3:AddScrollText()
	f109_local3:AddPlayerCard()
	f109_local3:AddPlayerDetails()
	for f109_local6 = 1, LUI.FriendsMenu.NumButtons, 1 do
		local f109_local9 = LUI.FriendsListItem.new( f109_local3.controller )
		f109_local9.id = "FriendsListItem" .. f109_local6
		f109_local9:registerEventHandler( "button_over", OnFocusFriend )
		f109_local9:registerEventHandler( "button_action", OnSelectFriend )
		f109_local9:registerEventHandler( "gamepad_button", OnFriendGamepadButton )
		f109_local9.menu = f109_local3
		f109_local9.index = f109_local6
		f109_local3.list:addElement( f109_local9 )
	end
	f109_local3:AddTabs( f109_arg1.isClanRoster, f109_arg1.defaultToRecent )
	f109_local3:AddRefreshTimer()
	showOptionsBackground()
	Engine.ExecNow( "eliteclan_refresh", f109_local3.controller )
	if Friends.IsUpdatingBlocked( f109_local3.controller ) then
		LUI.FlowManager.RequestAddMenu( self, "popup_friends_update_blocked", false, f109_local3.controller )
	end
	return f109_local3
end

function popup_friend_invite_sent()
	return {
		type = "generic_confirmation_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_POPUP_INVITE_SENT" ),
			message_text = Engine.Localize( "@MENU_POPUP_INVITE_SENT" ),
			dialog_top = -100,
			dialog_bottom = 100
		}
	}
end

function popup_friends_update_blocked()
	return {
		type = "generic_confirmation_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_FRIENDS_UPDATE_BLOCKED_TITLE" ),
			message_text = Engine.Localize( "@MENU_FRIENDS_UPDATE_BLOCKED" ),
			button_text = Engine.Localize( "@MENU_OK" ),
			dialog_top = -100,
			dialog_bottom = 100
		}
	}
end

LUI.MenuBuilder.registerDef( "popup_friend_invite_sent", popup_friend_invite_sent )
LUI.MenuBuilder.registerPopupDef( "popup_friends_update_blocked", popup_friends_update_blocked, nil, true )
LUI.MenuBuilder.registerType( "FriendsMenu", LUI.FriendsMenu.new )
LUI.FlowManager.RegisterStackPopBehaviour( "FriendsMenu", LUI.FriendsMenu.OnClose )
LockTable( _M )
