local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function ClanInviteDecisionFeeder( f1_arg0, f1_arg1 )
	local f1_local0 = {
		[#f1_local0 + 1] = {
			type = "UIGenericButton",
			id = "invite",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( "@LUA_MENU_CLAN_ACCEPT_INVITATION" ),
				index = f1_arg0.index,
				button_action_func = AcceptClanInvite
			}
		},
		[#f1_local0 + 1] = {
			type = "UIGenericButton",
			id = "join",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( "@LUA_MENU_CLAN_DECLINE_INVITATION" ),
				index = f1_arg0.index,
				button_action_func = DeclineClanInvite
			}
		}
	}
	return f1_local0
end

function RefreshNavDots( f2_arg0, f2_arg1 )
	local f2_local0 = 12
	local f2_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f2_arg0 )
	local f2_local2 = Clan.GetNumProposals( f2_local1.exclusiveController )
	f2_arg0:closeChildren()
	for f2_local3 = 0, f2_local2 - 1, 1 do
		local f2_local6 = f2_local3
		local f2_local7 = CoD.CreateState( 0, 0, f2_local0, f2_local0, CoD.AnchorTypes.TopLeft )
		f2_local7.borderThickness = 1
		f2_local7.color = Colors.white
		f2_local7.alpha = 1
		local self = LUI.UIBorder.new( f2_local7 )
		self.id = "nav_outline_" .. f2_local6
		f2_arg0:addElement( self )
		f2_local7 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f2_local7.material = RegisterMaterial( "white" )
		f2_local7.color = Colors.s1.text_focused
		f2_local7.alpha = 0
		local f2_local9 = LUI.UIImage.new( f2_local7 )
		f2_local9.id = "nav_fill" .. f2_local6
		f2_local9:registerAnimationState( "filled", {
			alpha = 1
		} )
		f2_local9:registerEventHandler( "update_invite_info", function ( element, event )
			local f3_local0 = element
			local f3_local1 = element.animateToState
			local f3_local2 = event.focusIndex
			local f3_local3 = f2_local6
			f3_local1( f3_local0, REG6 and "filled" or "default" )
		end )
		self:addElement( f2_local9 )
	end
end

function CreateInviteDetail( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4 )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, f4_arg1.Height, CoD.AnchorTypes.TopLeftRight ) )
	self.id = f4_arg0
	local f4_local1 = CoD.CreateState( 0, 0, f4_arg3, 0, CoD.AnchorTypes.TopBottomLeft )
	f4_local1.font = f4_arg1.Font
	f4_local1.alignment = LUI.Alignment.Left
	local f4_local2 = LUI.UIText.new( f4_local1 )
	f4_local2.id = "detailLabel"
	f4_local2:setText( f4_arg2 )
	self:addElement( f4_local2 )
	f4_local1 = CoD.CreateState( f4_arg3, 0, 0, 0, CoD.AnchorTypes.All )
	f4_local1.font = f4_arg1.Font
	f4_local1.alignment = LUI.Alignment.Left
	local f4_local3 = LUI.UIText.new( f4_local1 )
	f4_local3.id = "detailValue"
	self:addElement( f4_local3 )
	self.setText = function ( f5_arg0, f5_arg1 )
		f4_local3:setText( f5_arg1 )
	end
	
	return self
end

function CreateInviteDetailsWindow()
	local f6_local0 = 470
	local f6_local1 = 1100
	local f6_local2 = CoD.TextSettings.TitleFont
	local f6_local3 = 14
	local f6_local4 = CoD.TextSettings.TitleFontMedium
	local f6_local5 = CoD.TextSettings.TitleFontSmall
	local f6_local6 = CoD.TextSettings.TitleFontTiny
	local f6_local7 = (f6_local1 - f6_local0) * 0.6
	local f6_local8 = CoD.CreateState( f6_local0, 60, f6_local1, 540, CoD.AnchorTypes.TopLeft )
	f6_local8.alpha = 0.15
	local self = LUI.UIBackgroundPanel.new( f6_local8 )
	self.id = "clan_invites_details_window"
	f6_local8 = CoD.CreateState( 0, -f6_local2.Height / 2, 0, f6_local2.Height / 2, CoD.AnchorTypes.LeftRight )
	f6_local8.font = f6_local2.Font
	f6_local8.alpha = 0
	f6_local8.alignment = LUI.Alignment.Center
	local f6_local10 = LUI.UIText.new( f6_local8 )
	f6_local10:setText( Engine.Localize( "CLANS_NO_CLAN_INVITES" ) )
	f6_local10:registerAnimationState( "visible", {
		alpha = 1
	} )
	f6_local10:registerEventHandler( "update_invite_info", MBh.AnimateToState( "default" ) )
	f6_local10:registerEventHandler( "show_no_invites_text", MBh.AnimateToState( "visible" ) )
	self:addElement( f6_local10 )
	f6_local8 = CoD.CreateState( f6_local3, f6_local3, -f6_local3, -f6_local3, CoD.AnchorTypes.All )
	f6_local8.alpha = 1
	local f6_local11 = LUI.UIElement.new( f6_local8 )
	f6_local11:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f6_local11:registerEventHandler( "update_invite_info", MBh.AnimateToState( "default" ) )
	f6_local11:registerEventHandler( "show_no_invites_text", MBh.AnimateToState( "hidden" ) )
	self:addElement( f6_local11 )
	local f6_local12 = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 100, CoD.AnchorTypes.TopLeftRight ) )
	f6_local11:addElement( f6_local12 )
	f6_local8 = CoD.CreateState( 0, 0, 200, f6_local4.Height, CoD.AnchorTypes.TopLeft )
	f6_local8.font = f6_local4.Font
	f6_local8.alignment = LUI.Alignment.Left
	local f6_local13 = LUI.UIText.new( f6_local8 )
	f6_local13:setText( Engine.Localize( "CLANS_INVITATION_DETAILS" ) )
	f6_local12:addElement( f6_local13 )
	f6_local8 = CoD.CreateState( f6_local7, 0, 0, f6_local6.Height, CoD.AnchorTypes.TopLeftRight )
	f6_local8.font = f6_local6.Font
	f6_local8.alignment = LUI.Alignment.Right
	f6_local12:addElement( LUI.UIText.new( f6_local8 ) )
	f6_local8 = CoD.CreateState( 0, f6_local4.Height, 0, 0, CoD.AnchorTypes.All )
	f6_local8.spacing = 2
	local f6_local14 = LUI.UIVerticalList.new( f6_local8 )
	f6_local14.id = "sender_info_list"
	f6_local12:addElement( f6_local14 )
	local f6_local15 = CreateInviteDetail( "sender_detail", f6_local5, Engine.Localize( "CLANS_INVITE_SENDER" ), f6_local7 )
	f6_local15:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.senderName or "" )
	end )
	f6_local14:addElement( f6_local15 )
	local f6_local16 = CreateInviteDetail( "sender_rank", f6_local5, Engine.Localize( "CLANS_INVITE_SENDER_RANK" ), f6_local7 )
	f6_local16:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( Engine.Localize( GetClanMemberStatusString( event.senderRank ) ) )
	end )
	f6_local14:addElement( f6_local16 )
	local f6_local17 = LUI.UIElement.new( CoD.CreateState( 0, 120, 0, 300, CoD.AnchorTypes.TopLeftRight ) )
	f6_local11:addElement( f6_local17 )
	f6_local8 = CoD.CreateState( 0, 0, 200, f6_local4.Height, CoD.AnchorTypes.TopLeft )
	f6_local8.font = f6_local4.Font
	f6_local8.alignment = LUI.Alignment.Left
	local f6_local18 = LUI.UIText.new( f6_local8 )
	f6_local18:setText( Engine.Localize( "CLANS_CLAN_DETAILS" ) )
	f6_local17:addElement( f6_local18 )
	f6_local8 = CoD.CreateState( 0, f6_local4.Height, 0, 0, CoD.AnchorTypes.All )
	f6_local8.spacing = 2
	local f6_local19 = LUI.UIVerticalList.new( f6_local8 )
	f6_local19.id = "detail_info_list"
	f6_local17:addElement( f6_local19 )
	local f6_local20 = CreateInviteDetail( "clan_name", f6_local5, Engine.Localize( "LUA_MENU_CLAN_NAME" ), f6_local7 )
	f6_local20:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.clanName or "" )
	end )
	f6_local19:addElement( f6_local20 )
	local f6_local21 = CreateInviteDetail( "clan_level", f6_local5, Engine.Localize( "LUA_MENU_CLAN_LEVEL" ), f6_local7 )
	f6_local21:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.level or "" )
	end )
	f6_local19:addElement( f6_local21 )
	local f6_local22 = CreateInviteDetail( "commander_detail", f6_local5, Engine.Localize( "CLANS_LEADER" ), f6_local7 )
	f6_local22:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.leaderName or "" )
	end )
	f6_local19:addElement( f6_local22 )
	local f6_local23 = CreateInviteDetail( "kd_detail", f6_local5, Engine.Localize( "LUA_MENU_CLAN_KD_RATIO" ), f6_local7 )
	f6_local23:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.kd or "" )
	end )
	f6_local19:addElement( f6_local23 )
	local f6_local24 = CreateInviteDetail( "win_ratio", f6_local5, Engine.Localize( "LUA_MENU_CLAN_WIN_PERCENTAGE" ), f6_local7 )
	f6_local24:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.winPercent or "" )
	end )
	f6_local19:addElement( f6_local24 )
	local f6_local25 = CreateInviteDetail( "member_count", f6_local5, Engine.Localize( "LUA_MENU_CLAN_MEMBERS" ), f6_local7 )
	f6_local25:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.memberCount )
	end )
	f6_local19:addElement( f6_local25 )
	local f6_local26 = LUI.UIElement.new( CoD.CreateState( 0, 360, 0, 480, CoD.AnchorTypes.TopLeftRight ) )
	f6_local11:addElement( f6_local26 )
	f6_local8 = CoD.CreateState( 0, 0, 200, f6_local4.Height, CoD.AnchorTypes.TopLeft )
	f6_local8.font = f6_local4.Font
	f6_local8.alignment = LUI.Alignment.Left
	local f6_local27 = LUI.UIText.new( f6_local8 )
	f6_local27:setText( Engine.Localize( "CLANS_CLAN_WAR_DETAILS" ) )
	f6_local26:addElement( f6_local27 )
	f6_local8 = CoD.CreateState( 0, f6_local4.Height, 0, 0, CoD.AnchorTypes.All )
	f6_local8.spacing = 2
	local f6_local28 = LUI.UIVerticalList.new( f6_local8 )
	f6_local28.id = "cw_detail_info_list"
	f6_local26:addElement( f6_local28 )
	local f6_local29 = CreateInviteDetail( "wars_won", f6_local5, Engine.Localize( "CLANS_WARS_WON" ), f6_local7 )
	f6_local29:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.warsWon or "" )
	end )
	f6_local28:addElement( f6_local29 )
	local f6_local30 = CreateInviteDetail( "bonus_xp", f6_local5, Engine.Localize( "CLANS_CP_EARNED" ), f6_local7 )
	f6_local30:registerEventHandler( "update_invite_info", function ( element, event )
		element:setText( event.totalCP or "" )
	end )
	f6_local28:addElement( f6_local30 )
	f6_local8 = CoD.CreateState( 0, 490, 0, 510, CoD.AnchorTypes.TopLeftRight )
	f6_local8.spacing = 2
	f6_local8.alignment = LUI.Alignment.Center
	local f6_local31 = LUI.UIHorizontalList.new( f6_local8 )
	f6_local31.id = "invite_nav_dots"
	f6_local31:registerEventHandler( "refresh_nav_dots", RefreshNavDots )
	f6_local11:addElement( f6_local31 )
	return self
end

function AcceptClanInvite( f17_arg0, f17_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f17_arg0 )
	Clan.AcceptClanProposal( f17_arg1.controller, f17_arg0.properties.index )
	LUI.ComScore.LogJoinClan( f17_arg1.controller )
end

function DeclineClanInvite( f18_arg0, f18_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f18_arg0 )
	Clan.DeclineClanProposal( f18_arg1.controller, f18_arg0.properties.index )
end

function OnSelectInvite( f19_arg0, f19_arg1 )
	local f19_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f19_arg0 )
	if f19_local0.selectedIndex then
		LUI.FlowManager.RequestPopupMenu( f19_arg0, "popup_invite_decision", true, f19_arg1.controller, false, {
			index = f19_local0.selectedIndex
		} )
	end
end

function OnRefreshInvites( f20_arg0, f20_arg1 )
	local f20_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f20_arg0 )
	local f20_local1 = f20_local0.exclusiveController
	local f20_local2 = Clan.GetNumProposals( f20_local1 )
	f20_local0.inviteCount:setText( f20_local2 )
	f20_local0.detailWindow:processEvent( {
		name = "refresh_nav_dots"
	} )
	if f20_local2 > 0 then
		f20_local0.selectedIndex = 0
		local f20_local3 = Clan.GetProposalInfo( f20_local1, f20_local0.selectedIndex )
		f20_local3.name = "update_invite_info"
		f20_local3.dispatchChildren = true
		f20_local3.focusIndex = f20_local0.selectedIndex
		f20_local0.detailWindow:processEvent( f20_local3 )
	else
		f20_local0.selectedIndex = nil
		f20_local0.detailWindow:processEvent( {
			name = "show_no_invites_text"
		} )
	end
end

function OnLeftRightPressed( f21_arg0, f21_arg1 )
	local f21_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f21_arg0 )
	local f21_local1 = f21_local0.exclusiveController
	local f21_local2 = Clan.GetNumProposals( f21_local1 )
	if f21_local2 > 0 then
		local f21_local3 = f21_local0.selectedIndex
		if f21_arg1.name == "button_left" then
			f21_local3 = f21_local3 - 1
			if f21_local3 < 0 then
				f21_local3 = f21_local2 - 1
			end
		else
			f21_local3 = f21_local3 + 1
			if f21_local2 <= f21_local3 then
				f21_local3 = 0
			end
		end
		f21_local0.selectedIndex = f21_local3
		local f21_local4 = Clan.GetProposalInfo( f21_local1, f21_local3 )
		f21_local4.name = "update_invite_info"
		f21_local4.dispatchChildren = true
		f21_local4.focusIndex = f21_local3
		f21_local0.detailWindow:processEvent( f21_local4 )
	end
end

function OnInviteRecent( f22_arg0, f22_arg1 )
	if Engine.IsNetworkConnected() and Engine.IsUserSignedInToLive( f22_arg1.controller ) then
		LUI.FlowManager.RequestAddMenu( f22_arg0, "FriendsMenu", true, f22_arg1.controller, false, {
			defaultToRecent = true
		} )
	end
end

function popup_invite_decision()
	return {
		type = "generic_selectionList_popup",
		id = "popup_invite_decision",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CLAN_INVITE_CAPS" ),
			popup_childfeeder = ClanInviteDecisionFeeder
		},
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
		}
	}
end

function ClanInvitesMenu( f24_arg0, f24_arg1, f24_arg2 )
	local f24_local0 = LUI.MenuTemplate.new( f24_arg0, {
		menu_title = "CLANS_INVITES",
		uppercase_title = true
	} )
	f24_local0:registerEventHandler( "refresh_clan_invites", OnRefreshInvites )
	local f24_local1 = f24_arg1.exclusiveController or 0
	local f24_local2 = Clan.GetNumProposals( f24_local1 )
	local f24_local3 = CreateInviteDetailsWindow()
	f24_local0:addElement( f24_local3 )
	local f24_local4 = f24_local0:AddButtonWithSubText( Engine.Localize( "CLANS_INVITES" ), OnSelectInvite, false, f24_local2, 20 )
	f24_local0:AddButton( Engine.Localize( "CLANS_INVITE_RECENT_PLAYERS" ), OnInviteRecent, not Clan.AlreadyMember( f24_local1 ) )
	f24_local0:addElement( GetClanCTALabel() )
	f24_local0:AddHelp( LUI.ButtonHelperText.CommonEvents.addBackButton, MBh.LeaveMenu() )
	if IsOnlineMatch() and not GameX.IsSplitscreen() then
		f24_local0:AddHelp( LUI.ButtonHelperText.CommonEvents.addFriendsButton )
	end
	local self = LUI.UIBindButton.new()
	self.id = "invites_bind_button"
	self:registerEventHandler( "button_left", OnLeftRightPressed )
	self:registerEventHandler( "button_right", OnLeftRightPressed )
	f24_local0:addElement( self )
	local f24_local6 = LUI.FlowManager.GetMenuScopedDataFromElement( f24_local0 )
	f24_local6.detailWindow = f24_local3
	f24_local6.inviteCount = f24_local4.subTextField
	if f24_local2 > 0 then
		f24_local6.selectedIndex = 0
	end
	f24_local0:processEvent( {
		name = "refresh_clan_invites"
	} )
	return f24_local0
end

LUI.MenuBuilder.registerType( "ClanInvitesMenu", ClanInvitesMenu )
LUI.MenuBuilder.registerDef( "popup_invite_decision", popup_invite_decision )
LockTable( _M )
