local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = {
	MemberListHolderId = "member_list_holder",
	MemberListId = "member_screen_list_id",
	MemberListHeader = "memberscreen_list_header",
	MemberListHeaderText = "memberscreen_list_header_text",
	StatsTextId = "status_text",
	TeamSettingId = "team_setting"
}
f0_local1 = CoD.TextSettings.TitleFontSmall.Height
f0_local2 = 38
TeamSettingOp = {
	Unset = 1,
	Allies = 2,
	Axis = 3,
	Broadcaster = 4,
	COUNT = 4
}
TeamSettingVar = "lui_priv_lobby_team"
function GetTeamDvar( f1_arg0 )
	return Engine.GetDvarInt( TeamSettingVar )
end

function SetTeamDvar( f2_arg0, f2_arg1 )
	Engine.SetDvarInt( TeamSettingVar, f2_arg0 )
end

function TeamOpIsAvailable( f3_arg0 )
	if f3_arg0 == TeamSettingOp.Unset then
		return true
	elseif f3_arg0 == TeamSettingOp.Allies or f3_arg0 == TeamSettingOp.Axis then
		return IsCurrentGameTypeteamBased()
	elseif f3_arg0 == TeamSettingOp.Broadcaster then
		local f3_local0 = MLG.IsFeatureAvailable()
		if f3_local0 then
			f3_local0 = MLG.AreMLGRulesEnabled()
			if f3_local0 then
				if not Engine.GetDvarBool( "splitscreen" ) then
					f3_local0 = not CoD.IsUsingAspectRatio( 1.33 )
				else
					f3_local0 = false
				end
			end
		end
		return f3_local0
	else
		assert( nil, "TeamOpIsAvailable invalid arg" )
	end
end

function GetAvailableTeamOps()
	local f4_local0 = {}
	for f4_local1 = 1, TeamSettingOp.COUNT, 1 do
		if TeamOpIsAvailable( f4_local1 ) then
			f4_local0[#f4_local0 + 1] = f4_local1
		end
	end
	return f4_local0
end

function MemberListGetLocalPlayer( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0:getFirstChild()
	while f5_local0 ~= nil do
		local f5_local1 = f5_local0.properties
		if f5_local1.isActiveMemberSlot and Lobby.GetMemberControllerIndex( f5_local1.memberListState, f5_local1.memberSlot, f5_local1.team ) == f5_arg1 then
			return f5_local1
		end
		f5_local0 = f5_local0:getNextSibling()
	end
	return nil
end

function MemberListInitTeamOp( f6_arg0, f6_arg1 )
	local f6_local0 = MemberListGetLocalPlayer( f6_arg0, f6_arg1 )
	if f6_local0 and Lobby.IsMemberMLGSpectator( f6_local0.memberSlot, f6_arg1 ) then
		if TeamOpIsAvailable( TeamSettingOp.Broadcaster ) then
			return TeamSettingOp.Broadcaster
		end
		ClearTeamSetting( TeamSettingOp.Broadcaster, f6_arg1 )
	end
	local f6_local1 = GetTeamDvar( f6_arg1 )
	local f6_local2 = TeamSettingOp.Unset
	if f6_local1 == Teams.allies then
		f6_local2 = TeamSettingOp.Allies
	elseif f6_local1 == Teams.axis then
		f6_local2 = TeamSettingOp.Axis
	end
	if TeamOpIsAvailable( f6_local2 ) then
		return f6_local2
	end
	ClearTeamSetting( f6_local2, f6_arg1 )
	return TeamSettingOp.Unset
end

function ClearTeamSetting( f7_arg0, f7_arg1 )
	if f7_arg0 == TeamSettingOp.Allies or f7_arg0 == TeamSettingOp.Axis then
		SetTeamDvar( Teams.free, f7_arg1 )
	elseif f7_arg0 == TeamSettingOp.Broadcaster then
		LobbyMember.SelectedMember_SetLocalMemberMLGSpectator( false, f7_arg1 )
	end
end

function MemberListTeamSet( f8_arg0, f8_arg1, f8_arg2 )
	if f8_arg0.curTeamSetting == f8_arg1 then
		return 
	end
	ClearTeamSetting( f8_arg0.curTeamSetting, f8_arg2 )
	f8_arg0.curTeamSetting = f8_arg1
	local f8_local0 = nil
	if f8_arg1 == TeamSettingOp.Unset then
		f8_local0 = Engine.Localize( "@LUA_MENU_TEAM_UNSET" )
	elseif f8_arg1 == TeamSettingOp.Allies then
		f8_local0 = AAR.GetFactionName( Teams.allies, false )
		SetTeamDvar( Teams.allies, f8_arg2 )
	elseif f8_arg1 == TeamSettingOp.Axis then
		f8_local0 = AAR.GetFactionName( Teams.axis, false )
		SetTeamDvar( Teams.axis, f8_arg2 )
	elseif f8_arg1 == TeamSettingOp.Broadcaster then
		f8_local0 = Engine.Localize( "@LUA_MENU_TEAM_BROADCASTER" )
		LobbyMember.SelectedMember_SetLocalMemberMLGSpectator( true, f8_arg2 )
	end
	f8_arg0.teamText:setText( f8_local0 )
end

function MemberListTeamCycle( f9_arg0, f9_arg1, f9_arg2 )
	if f9_arg0.parentMenu.navArrowIndex ~= 1 and f9_arg0.parentMenu.navArrowIndex ~= 2 then
		return 
	end
	local f9_local0 = GetAvailableTeamOps()
	local f9_local1 = nil
	for f9_local2 = 1, #f9_local0, 1 do
		if f9_arg0.curTeamSetting == f9_local0[f9_local2] then
			f9_local1 = f9_local2
			break
		end
	end
	local f9_local2 = 1
	if f9_local1 ~= nil then
		f9_local2 = f9_local1 + f9_arg1
		if #f9_local0 < f9_local2 then
			f9_local2 = 1
		elseif f9_local2 < 1 then
			f9_local2 = #f9_local0
		end
	end
	MemberListTeamSet( f9_arg0, f9_local0[f9_local2], f9_arg2 )
end

function MemberListTeamRefreshVisibility( f10_arg0 )
	local f10_local0 = "default"
	local f10_local1 = false
	if #GetAvailableTeamOps() > 1 then
		f10_local0 = "visible"
		f10_local1 = true
	end
	f10_arg0:animateToState( f10_local0 )
	LUI.NavBumpers.SetBumpersEnabled( f10_arg0.navBumpers, f10_local1, f10_local1 )
end

function MemberListTeamRefresh( f11_arg0 )
	if not f11_arg0.teamSettingActive then
		return 
	elseif not TeamOpIsAvailable( f11_arg0.curTeamSetting ) then
		MemberListTeamSet( f11_arg0, TeamSettingOp.Unset, f11_arg0.controller )
	end
	MemberListTeamRefreshVisibility( f11_arg0 )
end

function MemberListTeamInit( f12_arg0, f12_arg1 )
	local f12_local0 = f12_arg0:getChildById( f0_local0.TeamSettingId )
	if f12_local0.teamSettingInited then
		MemberListTeamRefresh( f12_local0 )
		return 
	elseif Engine.GetSystemLink() or IsPrivateMatch() then
		local navBumpers = LUI.NavBumpers.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = false,
			bottomAnchor = true,
			height = CoD.TextSettings.TitleFontMedium.Height
		}, function ( f13_arg0, f13_arg1 )
			MemberListTeamCycle( f12_local0, -1, f13_arg1.controller )
		end, function ( f14_arg0, f14_arg1 )
			MemberListTeamCycle( f12_local0, 1, f14_arg1.controller )
		end )
		f12_local0:addElement( navBumpers )
		f12_local0.navBumpers = navBumpers
		
		f12_local0.teamText = f12_local0:getChildById( "team_text" )
		f12_local0.parentMenu = f12_arg0.parentMenu
		f12_local0.controller = Engine.GetFirstActiveController()
		f12_local0.teamSettingActive = true
		MemberListTeamSet( f12_local0, MemberListInitTeamOp( f12_arg1, f12_local0.controller ), f12_local0.controller )
		MemberListTeamRefreshVisibility( f12_local0 )
	end
	f12_local0.teamSettingInited = true
end

function UpdateMemberList( f15_arg0, f15_arg1 )
	local f15_local0 = f15_arg0:getChildById( f0_local0.MemberListHolderId )
	local f15_local1 = f15_arg0:getChildById( f0_local0.MemberListHeader )
	if not f15_local0 or not f15_local1 then
		return 
	end
	local f15_local2 = f15_local1:getChildById( f0_local0.MemberListHeaderText )
	local f15_local3 = f15_arg0:getChildById( f0_local0.StatsTextId )
	local f15_local4 = f15_local0:getChildById( f0_local0.MemberListId )
	if f15_local4 and f15_local2 and f15_local3 then
		local f15_local5 = ""
		if f15_arg0.properties.memberListState == Lobby.MemberListStates.Prelobby then
			f15_local5 = Engine.GetDvarString( "party_lobbyPlayerCount" )
		elseif f15_arg0.properties.memberListState == Lobby.MemberListStates.Lobby then
			f15_local5 = Engine.GetDvarString( "party_lobbyPlayerCount" )
		end
		f15_local2:setText( f15_local5 )
		local f15_local6 = ""
		if f15_arg0.properties.isPublicLobby then
			f15_local6 = Lobby.GetSearchStatus()
		elseif Engine.IsCoreMode() then
			MemberListTeamInit( f15_arg0, f15_local4 )
		end
		f15_local3:setText( f15_local6 )
		if f15_arg0.properties.memberListState == Lobby.MemberListStates.Prelobby then
			local f15_local7 = Lobby.GetCurrentMemberCount( f15_arg0.properties.memberListState )
			if f15_arg0.properties.cachedMemberCount ~= f15_local7 then
				f15_arg0.properties.cachedMemberCount = f15_local7
				f15_local4:processEvent( {
					name = "menu_refresh"
				} )
				if Engine.IsCoreMode() and Engine.GetOnlineGame() then
					LUI.InventoryUtils.ValidateEquippedLootItemsForAll()
				end
			else
				f15_local4:processEvent( {
					name = "member_list_update"
				} )
			end
		elseif f15_arg0.properties.isPublicLobby and f15_local4:getNumChildren() ~= Engine.GetDvarInt( "party_maxplayers" ) then
			f15_local4:processEvent( {
				name = "menu_refresh"
			} )
		elseif Engine.IsSurvivalMode() then
			local f15_local7 = Engine.GetLuiRoot()
			if f15_local7 then
				local f15_local8 = LUI.FlowManager.GetTopMenuInfo( f15_local7.flowManager.menuInfoStack, true )
				if not f15_local8.isPopup then
					f15_local4:processEvent( {
						name = "member_list_update"
					} )
				end
			end
		else
			f15_local4:processEvent( {
				name = "member_list_update"
			} )
		end
	end
end

local f0_local3 = function ( f16_arg0 )
	local f16_local0 = CoD.TextSettings.TitleFontSmall
	return {
		type = "UIElement",
		id = f0_local0.TeamSettingId,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = -f16_local0.Height - S1MenuDims.menu_padding,
				height = f16_local0.Height,
				width = f16_arg0,
				alpha = 0
			},
			visible = {
				alpha = 1
			}
		},
		children = {
			{
				type = "UIText",
				id = "team_text",
				states = {
					default = {
						alignment = LUI.Alignment.Center,
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						height = f16_local0.Height,
						font = f16_local0.Font,
						color = Colors.s1.text_unfocused
					}
				}
			}
		}
	}
end

local f0_local4 = function ( f17_arg0 )
	local f17_local0 = LUI.MenuGenericButtons.ButtonLabelFont
	local f17_local1 = CoD.DesignGridHelper( 7, 1 )
	local f17_local2 = {}
	local f17_local3 = {
		type = "UIVerticalNetworkedPane",
		id = f0_local0.MemberListHolderId,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				top = f0_local2
			}
		}
	}
	local f17_local4 = {}
	local f17_local5 = {
		type = "memberList",
		id = f0_local0.MemberListId
	}
	local f17_local6 = {}
	local f17_local7 = MBh.Property( "memberListState" )
	local f17_local8 = MBh.Property( "isPublicLobby" )
	local f17_local9 = MBh.Property( "isPrivateLobby" )
	f17_local5.properties = f17_local7
	f17_local4[1] = f17_local5
	f17_local3.children = f17_local4
	f17_local4 = {
		type = "UIText",
		id = f0_local0.StatsTextId,
		states = {
			default = {
				alignment = LUI.Alignment.Left,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = -CoD.TextSettings.TitleFontSmall.Height - S1MenuDims.menu_padding,
				height = CoD.TextSettings.TitleFontSmall.Height,
				width = f17_local1,
				font = CoD.TextSettings.TitleFontSmall.Font,
				color = Colors.white,
				alpha = 0.35
			}
		}
	}
	f17_local5 = f0_local3( f17_local1 )
	f17_local6 = {
		type = "UIBackgroundPanel",
		id = f0_local0.MemberListHeader,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				width = f17_local1,
				height = f0_local2
			}
		},
		children = {
			{
				type = "UIText",
				id = f0_local0.MemberListHeaderText,
				postBuildHandler = MemberListHeaderTextPostBuild,
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						font = f17_local0.Font,
						height = f17_local0.Height,
						top = (f0_local2 - f17_local0.Height) * 0.5 + 1,
						left = S1MenuDims.menu_padding,
						color = Colors.white,
						alpha = 1,
						alignment = LUI.Alignment.Left
					}
				}
			}
		}
	}
	f17_local7 = {
		type = "UITimer",
		id = "memberlist_refresh_timer_id",
		properties = {
			event = "update_member_list",
			interval = 200,
			disposable = false
		}
	}
	f17_local2[1] = f17_local3
	f17_local2[2] = f17_local4
	f17_local2[3] = f17_local5
	f17_local2[4] = f17_local6
	f17_local2[5] = f17_local7
	return f17_local2
end

function member_screen()
	return {
		type = "UIVerticalNetworkedPane",
		id = "member_screen_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = CoD.DesignGridHelper( 21 ),
				top = S1MenuDims.menu_top
			}
		},
		handlers = {
			update_member_list = UpdateMemberList
		},
		childrenFeeder = f0_local4
	}
end

LUI.MenuBuilder.registerNewDef( "MpLobbyMemberScreen", member_screen )
LockTable( _M )
