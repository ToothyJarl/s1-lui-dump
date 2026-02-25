local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
HighlightType = {
	MostHours = 0,
	MVP = 1,
	HighestKD = 2
}
DownloadState = {
	ClanInformation = 0,
	PlayercardCache = 1,
	Done = 2
}
function UpdateClanDetails( f1_arg0, f1_arg1 )
	local f1_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f1_arg0 )
	local f1_local1 = f1_local0.exclusiveController
	UpdateClanCard( f1_arg0, f1_arg1 )
	local f1_local2 = nil
	if f1_local0.remoteView then
		f1_local2 = Clan.GetRemoteClanWarInfo()
	else
		f1_local2 = Clan.GetClanWarInfo( f1_local1 )
	end
	f1_local2.name = "update_clan_war_info"
	f1_local2.dispatchChildren = true
	f1_arg0:processEvent( f1_local2 )
	if f1_local0.intelWidget then
		f1_local0.intelWidget:populateIntel( f1_local1, f1_local0.remoteView )
	end
	if not f1_local0.remoteView then
		f1_arg0:processEvent( {
			name = "update_clan_bank",
			tokenCount = Clan.GetTokenCountAsString( f1_local1 )
		} )
	end
	f1_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	if f1_local0.remoteView then
		Clan.DownloadRemoteClanPlayercardCache( f1_local1 )
	else
		Clan.DownloadClanPlayercardCache( f1_local1 )
	end
end

function CheckDownloadStatus( f2_arg0, f2_arg1 )
	local f2_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f2_arg0 )
	if f2_local0.downloadState == DownloadState.ClanInformation then
		local f2_local1 = false
		if f2_local0.remoteView then
			f2_local1 = not Clan.IsDownloadingRemoteData( f2_local0.exclusiveController )
		else
			f2_local1 = not Clan.IsDownloadingData( f2_local0.exclusiveController )
		end
		if f2_local1 then
			local f2_local2 = f2_arg0:getFirstDescendentById( "clan_details_full_load_id" )
			if f2_local2 then
				f2_local2:close()
			end
			UpdateClanDetails( f2_arg0, f2_arg1 )
			f2_arg0:processEvent( {
				name = "show_clan_details"
			} )
			f2_local0.downloadState = DownloadState.PlayercardCache
		end
	elseif f2_local0.downloadState == DownloadState.PlayercardCache then
		if RefreshCacheInfo( f2_arg0, f2_arg1 ) then
			f2_local0.downloadState = DownloadState.Done
		end
	elseif Engine.GetDvarBool( "vl_clan_models_loaded" ) then
		PersistentBackground.Hide( 500 )
		local f2_local1 = f2_arg0:getFirstDescendentById( "download_update_timer_id" )
		f2_local1:close()
	end
end

function UpdateClanCard( f3_arg0, f3_arg1 )
	local f3_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f3_arg0 )
	local f3_local1 = f3_arg1.controller or f3_local0.exclusiveController
	local f3_local2 = nil
	local f3_local3 = 0
	if f3_local0.remoteView then
		f3_local2 = Clan.GetRemoteClanInfo()
		f3_local2.remoteEmblemStore = true
		f3_local3 = f3_local2.background
	else
		f3_local2 = Clan.GetClanInfo( f3_local1 )
		f3_local2.localEmblemStore = f3_local1
		f3_local3 = Clan.GetBackground( f3_local1 )
	end
	f3_local2.name = "update_clan_card"
	f3_local2.clan_background = GetClanBackgroundMaterialName( f3_local3 )
	if f3_local2.tag == "" or f3_local2.tag == nil then
		f3_local2.tag = Engine.Localize( "CLANS_NO_CLAN_TAG" )
	end
	if f3_local2.motto == "" or f3_local2.motto == nil then
		f3_local2.motto = Engine.Localize( "CLANS_NO_CLAN_MOTTO" )
	end
	f3_arg0:processEvent( f3_local2 )
end

function UpdateMemberHighlights( f4_arg0, f4_arg1 )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f4_arg0 )
	local f4_local1 = f4_local0.remoteView and Clan.GetRemoteHighlightCacheInfo( f4_arg1, HighlightType.MostHours ) or Clan.GetHighlightCacheInfo( f4_arg1, HighlightType.MostHours )
	local f4_local2 = f4_local0.remoteView and Clan.GetRemoteHighlightCacheInfo( f4_arg1, HighlightType.MVP ) or Clan.GetHighlightCacheInfo( f4_arg1, HighlightType.MVP )
	local f4_local3 = f4_local0.remoteView and Clan.GetRemoteHighlightCacheInfo( f4_arg1, HighlightType.HighestKD ) or Clan.GetHighlightCacheInfo( f4_arg1, HighlightType.HighestKD )
	local f4_local4 = Engine.Localize( "MPUI_COMBATRECORD_NA" )
	f4_arg0:processEvent( {
		name = "update_member_highlights",
		controller = f4_arg1,
		dispatchChildren = true,
		most_hours = f4_local1.gamertag or f4_local4,
		mvp_name = f4_local2.gamertag or f4_local4,
		highest_kd_name = f4_local3.gamertag or f4_local4
	} )
	if not Engine.GetDvarBool( "virtualLobbyActive" ) then
		return 
	end
	local f4_local5 = ""
	local f4_local6 = nil
	for f4_local7 = 0, 2, 1 do
		if f4_local7 == 0 then
			f4_local6 = f4_local1
		elseif f4_local7 == 1 then
			f4_local6 = f4_local2
		else
			f4_local6 = f4_local3
		end
		local f4_local10 = f4_local6.hasPlatformInfo
		local f4_local11 = ""
		local f4_local12 = f4_local7
		local f4_local13 = "|"
		local f4_local14
		if f4_local10 then
			f4_local14 = 1
			if not f4_local14 then
			
			else
				f4_local11 = f4_local11 .. f4_local12 .. f4_local13 .. f4_local14 .. "|" .. 0
				for f4_local12 = 1, #Cao.CustomizationIdx, 1 do
					local f4_local15 = f4_local11
					local f4_local16 = ","
					local f4_local17
					if f4_local10 then
						f4_local17 = f4_local6[Cao.CustomizationIdx[f4_local12]]
						if not f4_local17 then
						
						else
							f4_local11 = f4_local15 .. f4_local16 .. f4_local17
						end
					end
					f4_local17 = 0
				end
				f4_local5 = f4_local5 .. "#" .. f4_local11
			end
		end
		f4_local14 = 0
	end
	DebugPrint( "UpdateMemberHighlights NotifyServer costumes " .. f4_local5 )
	Engine.NotifyServerString( "clan_highlight_data", f4_local5 )
end

function RefreshCacheInfo( f5_arg0, f5_arg1 )
	local f5_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f5_arg0 )
	if not (not f5_local0.remoteView or not Clan.IsDownloadingRemoteClanPlayercards( f5_local0.exclusiveController )) or Clan.IsDownloadingClanPlayercards( f5_local0.exclusiveController ) then
		return false
	else
		UpdateMemberHighlights( f5_arg0, f5_local0.exclusiveControllerIndex )
		return true
	end
end

function AddMemberHighlightButton( f6_arg0, f6_arg1, f6_arg2, f6_arg3 )
	local f6_local0 = GenericButtonSettings.Styles.GradientButton.height + 30
	local f6_local1 = 12
	local f6_local2 = f6_arg0:AddButton( "", f6_arg3, false, false, false, {
		height = f6_local0,
		y_offset = f6_local1
	} )
	local f6_local3 = LUI.MenuGenericButtons.TitleFontTiny
	local self = LUI.UIText.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = false,
		left = LUI.MenuTemplate.ButtonStyle.text_padding_without_content,
		right = 0,
		top = -f6_local1 - f6_local3.Height / 2,
		bottom = -f6_local1 + f6_local3.Height / 2,
		alignment = LUI.Alignment.Left,
		font = f6_local3.Font,
		color = Colors.grey_6,
		alpha = 1
	} )
	self:animateToState( "default" )
	self:setText( f6_arg1 )
	f6_local2:registerEventHandler( "button_over", function ( element, event )
		if Engine.GetDvarBool( "virtualLobbyActive" ) then
			Engine.NotifyServer( "clanprofile", f6_arg2 )
		end
	end )
	f6_local2:addElement( self )
	return f6_local2
end

function OnCreate( f8_arg0, f8_arg1 )
	local f8_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f8_arg0 )
	f8_local0.clanWindow = f8_arg0:getFirstDescendentById( "clan_member_models_id" )
	f8_local0.remoteView = f8_arg0.properties.remoteView
	f8_local0.downloadState = DownloadState.ClanInformation
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		Engine.NotifyServer( "clanprofile", 0 )
	end
end

function OnLeaveMenu( f9_arg0, f9_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f9_arg0 )
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		Engine.NotifyServer( "clanprofile", -1 )
	end
end

function OnRosterAction( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f10_arg0 )
	if not f10_local0.remoteView and Engine.IsNetworkConnected() and Engine.IsUserSignedInToLive( f10_arg1.controller ) then
		LUI.FlowManager.RequestAddMenu( f10_arg0, "FriendsMenu", true, f10_arg1.controller, false, {
			isClanRoster = true
		} )
	end
end

function OnLeaveClan( f11_arg0, f11_arg1 )
	local f11_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f11_arg0 )
	if f11_local0.remoteView then
		return 
	elseif Clan.AmILeader( f11_arg1.controller ) then
		if Clan.GetMemberCount( f11_arg1.controller ) > 1 then
			LUI.FlowManager.RequestPopupMenu( f11_arg0, "generic_confirmation_popup", true, f11_arg1.controller, false, {
				popup_title = Engine.Localize( "MENU_NOTICE" ),
				message_text = Engine.Localize( "CLANS_LEADER_CANT_LEAVE" ),
				button_text = Engine.Localize( "MENU_OK" )
			} )
		else
			LUI.FlowManager.RequestPopupMenu( f11_arg0, "popup_leave_leader_are_you_sure", true, f11_arg1.controller, false )
		end
	else
		LUI.FlowManager.RequestPopupMenu( f11_arg0, "popup_leave_are_you_sure", true, f11_arg1.controller, false )
	end
end

function ClanProfileMenu( f12_arg0, f12_arg1, f12_arg2 )
	local f12_local0 = f12_arg1.exclusiveController or 0
	local f12_local1 = Engine.Localize( "@CLANS_CLAN_PAGE_CAPS", Engine.MarkLocalized( f12_arg1.remoteView and f12_arg1.remotePlayerName or Engine.GetUsernameByController( f12_local0 ) ) )
	local f12_local2 = 696
	local f12_local3 = 1140
	local f12_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	local f12_local5 = LUI.MenuTemplate.new( f12_arg0, {
		menu_title = f12_local1,
		do_not_add_friends_helper = true
	} )
	f12_local5.id = "clan_profile_root_id"
	f12_local5:registerEventHandler( "menu_create", OnCreate )
	f12_local5:registerEventHandler( "check_download_status", CheckDownloadStatus )
	local f12_local6 = AddMemberHighlightButton( f12_local5, Engine.Localize( "CLANS_MOST_HOURS_PLAYED" ), HighlightType.MostHours, function ( f13_arg0, f13_arg1 )
		Clan.ViewHighlightGamercard( f13_arg1.controller, HighlightType.MostHours )
	end )
	f12_local6:registerEventHandler( "update_member_highlights", function ( element, event )
		element:setText( event.most_hours )
	end )
	local f12_local7 = AddMemberHighlightButton( f12_local5, Engine.Localize( "CLANS_MVP" ), HighlightType.MVP, function ( f15_arg0, f15_arg1 )
		Clan.ViewHighlightGamercard( f15_arg1.controller, HighlightType.MVP )
	end )
	f12_local7:registerEventHandler( "update_member_highlights", function ( element, event )
		element:setText( event.mvp_name )
	end )
	local f12_local8 = AddMemberHighlightButton( f12_local5, Engine.Localize( "CLANS_HIGH_KD_RATIO" ), HighlightType.HighestKD, function ( f17_arg0, f17_arg1 )
		Clan.ViewHighlightGamercard( f17_arg1.controller, HighlightType.HighestKD )
	end )
	f12_local8:registerEventHandler( "update_member_highlights", function ( element, event )
		element:setText( event.highest_kd_name )
	end )
	local f12_local9 = LUI.ClanCard.new( CoD.CreateState( f12_local2, 40, f12_local3, 120, CoD.AnchorTypes.TopLeft ), {} )
	f12_local9.id = "clan_card_id"
	f12_local5:addElement( f12_local9 )
	local f12_local10 = LUI.ClanStatsWidget.new( CoD.CreateState( f12_local2, 130, f12_local3, 255, CoD.AnchorTypes.TopLeft ), {} )
	f12_local10.id = "clan_stats_id"
	f12_local5:addElement( f12_local10 )
	local f12_local11 = LUI.ClanWarsStatsWidget.new( CoD.CreateState( f12_local2, 265, f12_local3, 365, CoD.AnchorTypes.TopLeft ), {
		controller = f12_local0
	} )
	f12_local11.id = "clan_wars_stats_id"
	f12_local5:addElement( f12_local11 )
	local f12_local12 = LUI.ClanIntelWidget.new()
	f12_local12.id = "clan_profile_intel_widget"
	f12_local5:addElement( f12_local12 )
	if not f12_arg1.remoteView then
		local f12_local13 = LUI.ClanBankWidget.new()
		f12_local13.id = "clan_bank_widget_id"
		f12_local5:addElement( f12_local13 )
	end
	f12_local5:addElement( GetClanCTALabel() )
	LUI.MenuBuilder.BuildAddChild( f12_local5, {
		type = "UITimer",
		id = "download_update_timer_id",
		properties = {
			event = "check_download_status",
			interval = 100,
			disposable = false
		}
	} )
	LUI.MenuBuilder.BuildAddChild( f12_local5, {
		type = "live_dialog_text_box_with_cancel",
		id = "clan_details_full_load_id",
		properties = {
			message = Engine.Localize( "@MENU_DOWNLOADING" ),
			cancel_func = MBh.LeaveMenu()
		}
	} )
	local self = LUI.UIBindButton.new()
	self.id = "upgrades_back_id"
	self:registerEventHandler( "button_secondary", OnLeaveMenu )
	f12_local5:addElement( self )
	LUI.MenuBuilder.BuildAddChild( f12_local5, {
		type = "button_helper_text_main",
		id = "upgrades_button_helper_text"
	} )
	if not f12_arg1.remoteView then
		f12_local5:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_alt1",
			helper_text = Engine.Localize( "CLANS_LEAVE_CLAN" ),
			side = "right",
			clickable = true
		}, OnLeaveClan )
	end
	if not f12_arg1.remoteView then
		f12_local5:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_alt2",
			helper_text = Engine.Localize( "CLANS_ROSTER" ),
			side = "right",
			clickable = true
		}, OnRosterAction )
	end
	local f12_local15 = LUI.FlowManager.GetMenuScopedDataFromElement( f12_local5 )
	f12_local15.intelWidget = f12_local12
	return f12_local5
end

function popup_leave_are_you_sure()
	return {
		type = "generic_yesno_popup",
		id = "popup_leave_are_you_sure_id",
		properties = {
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "CLANS_LEAVE_CONFIRM" ),
			yes_text = Engine.Localize( "LUA_MENU_YES" ),
			no_text = Engine.Localize( "LUA_MENU_CANCEL" ),
			yes_action = function ( f20_arg0, f20_arg1 )
				if LUI.FlowManager.IsMenuInStack( f20_arg0:getRootParent(), "ClansMenu" ) then
					LUI.FlowManager.RequestRestoreMenu( f20_arg0, "ClansMenu", true, f20_arg1.controller )
				end
				Clan.LeaveClan( f20_arg1.controller )
				if Engine.GetDvarBool( "virtualLobbyActive" ) then
					Engine.NotifyServer( "clanprofile", -1 )
				end
			end
			
		}
	}
end

function popup_leave_leader_are_you_sure()
	return {
		type = "generic_yesno_popup",
		id = "popup_leave_leader_are_you_sure_id",
		properties = {
			popup_title = Engine.Localize( "MENU_WARNING" ),
			message_text = Engine.Localize( "CLANS_LEADER_LEAVE_CONFIRM" ),
			yes_text = Engine.Localize( "LUA_MENU_YES" ),
			no_text = Engine.Localize( "LUA_MENU_CANCEL" ),
			yes_action = function ( f22_arg0, f22_arg1 )
				if LUI.FlowManager.IsMenuInStack( f22_arg0:getRootParent(), "ClansMenu" ) then
					LUI.FlowManager.RequestRestoreMenu( f22_arg0, "ClansMenu", true, f22_arg1.controller )
				end
				Clan.LeaveClan( f22_arg1.controller )
				if Engine.GetDvarBool( "virtualLobbyActive" ) then
					Engine.NotifyServer( "clanprofile", -1 )
				end
			end
			
		}
	}
end

LUI.MenuBuilder.registerType( "ClanProfileMenu", ClanProfileMenu )
LUI.MenuBuilder.registerPopupDef( "popup_leave_are_you_sure", popup_leave_are_you_sure )
LUI.MenuBuilder.registerPopupDef( "popup_leave_leader_are_you_sure", popup_leave_leader_are_you_sure )
VLobby.InitMenuMode( "ClanProfileMenu", VirtualLobbyModes.LUI_MODE_CLANPROFILE, PersistentBackground.StackFunc( PersistentBackground.Variants.ClansBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "ClanProfileMenu", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
