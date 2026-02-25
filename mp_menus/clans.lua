local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function CreateClan( f1_arg0 )
	Clan.Create( f1_arg0 )
	LUI.ComScore.LogCreateClan( f1_arg0 )
end

function CreateClanAction( f2_arg0, f2_arg1 )
	if CoDAnywhere.HasUCDAccount( f2_arg1.controller ) then
		CreateClan( f2_arg1.controller )
	else
		LUI.FlowManager.RequestPopupMenu( f2_arg0, "generic_confirmation_popup", true, f2_arg1.controller, false, {
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "LUA_MENU_COD_ACCOUNT_REQUIRED" ),
			additional_handlers = {
				popup_back = function ( f3_arg0, f3_arg1 )
					Engine.PlaySound( "ui_leave_menu" )
				end
			}
		} )
	end
end

function ClanInvitesAction( f4_arg0, f4_arg1 )
	if Clan.CanAcceptInvites( f4_arg1.controller ) == false then
		LUI.FlowManager.RequestPopupMenu( f4_arg0, "user_generated_content_restriction_popup", true, f4_arg1.controller )
	else
		LUI.FlowManager.RequestAddMenu( f4_arg0, "ClanInvitesMenu", true, f4_arg1.controller )
	end
end

function ClanRosterAction( f5_arg0, f5_arg1 )
	if Engine.IsNetworkConnected() and Engine.IsUserSignedInToLive( f5_arg1.controller ) then
		LUI.FlowManager.RequestAddMenu( f5_arg0, "FriendsMenu", true, f5_arg1.controller, false, {
			isClanRoster = true
		} )
	end
end

function ClansMenu( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = LUI.MenuTemplate.new( f6_arg0, {
		menu_title = "CLANS_CLANS",
		uppercase_title = true
	} )
	local f6_local1 = f6_arg1.exclusiveController or 0
	local f6_local2 = Clan.AlreadyMember( f6_local1 )
	local f6_local3 = 100
	local f6_local4 = function ( f7_arg0, f7_arg1 )
		return not Clan.AlreadyMember( f6_local1 )
	end
	
	local f6_local5 = f6_local0:AddButton( "CLANS_MY_CLAN", "ClanProfileMenu", f6_local4 )
	f6_local5:setDisabledRefreshRate( f6_local3 )
	local f6_local6 = f6_local0:AddButton( "CLANS_CREATE", CreateClanAction, function ( f8_arg0, f8_arg1 )
		local f8_local0 = Clan.AlreadyMember( f6_local1 )
		if not f8_local0 then
			f8_local0 = Clan.IsDownloadingData( f6_local1 )
		end
		return f8_local0
	end )
	f6_local6:setDisabledRefreshRate( f6_local3 )
	local f6_local7 = f6_local0:AddButton( "CLANS_ROSTER", ClanRosterAction, f6_local4 )
	f6_local7:setDisabledRefreshRate( f6_local3 )
	local f6_local8 = f6_local0:AddButton( "CLANS_MANAGE", "ClanManageMenu", function ( f9_arg0, f9_arg1 )
		return not Clan.CanAccessClanManage( f6_local1 )
	end )
	f6_local8:setDisabledRefreshRate( f6_local3 )
	f6_local0:AddButton( "CLANS_INVITES", ClanInvitesAction, Engine.IsUserAGuest( f6_local1 ) )
	f6_local0:addElement( GetClanCTALabel() )
	f6_local0:AddHelp( LUI.ButtonHelperText.CommonEvents.addBackButton, MBh.LeaveMenu() )
	if IsOnlineMatch() and not GameX.IsSplitscreen() then
		f6_local0:AddHelp( LUI.ButtonHelperText.CommonEvents.addFriendsButton )
	end
	Engine.ExecNow( "eliteclan_refresh", f6_local1 )
	return f6_local0
end

LUI.MenuBuilder.registerType( "ClansMenu", ClansMenu )
LUI.FlowManager.RegisterStackPushBehaviour( "ClansMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.ClansBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "ClansMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.ClansBackground ) )
LockTable( _M )
