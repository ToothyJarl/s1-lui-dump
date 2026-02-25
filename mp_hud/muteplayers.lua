local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 22
f0_local1 = function ( f1_arg0 )
	local f1_local0
	if f1_arg0 ~= Game.GetPlayerClientnum() then
		f1_local0 = Game.CanChangePlayerMute( f1_arg0 )
	else
		f1_local0 = false
	end
	return f1_local0
end

f0_local2 = function ( f2_arg0 )
	local f2_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f2_arg0 )
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = "",
		side = "right",
		clickable = true
	} )
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = "",
		side = "right",
		clickable = true
	} )
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = "",
		side = "right",
		clickable = true
	} )
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_r3",
		helper_text = "",
		side = "right",
		clickable = true
	} )
	if f2_local0.activeClientNum and f0_local1( f2_local0.activeClientNum ) and (Engine.IsConsoleGame() or Engine.IsGamepadEnabled() == 1) then
		f2_arg0:processEvent( {
			name = "add_button_helper_text",
			button_ref = "button_action",
			helper_text = Engine.Localize( "XBOXLIVE_PLAYER_MUTE" ),
			side = "right",
			clickable = true
		} )
		if Engine.IsXbox360() or Engine.IsXB3() or Engine.IsPS4() then
			f2_arg0:processEvent( {
				name = "add_button_helper_text",
				button_ref = "button_r3",
				helper_text = Engine.Localize( "XBOXLIVE_VIEW_PROFILE" ),
				side = "right",
				clickable = true,
				func = function ( f3_arg0, f3_arg1 )
					local f3_local0 = Friends.ShowPlayerGamercard
					local f3_local1 = f3_arg1.controller
					local f3_local2 = LUI.FlowManager.GetMenuScopedDataFromElement( f3_arg0 )
					f3_local0( f3_local1, f3_local2.activeClientNum )
				end
			} )
		end
	end
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "LUA_MENU_UNMUTE_ALL" ),
		side = "right",
		clickable = true
	} )
	f2_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = Engine.Localize( "LUA_MENU_MUTE_GROUPS" ),
		side = "right",
		clickable = true
	} )
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	f4_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	f0_local2( f4_arg0 )
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f5_arg0 )
end

local f0_local5 = function ( f6_arg0, f6_arg1 )
	Game.MuteAllPlayers()
	LUI.FlowManager.RequestLeaveMenu( f6_arg0 )
end

local f0_local6 = function ( f7_arg0, f7_arg1 )
	Game.UnmuteAllPlayers()
	Game.MuteAllPlayersButParty()
	LUI.FlowManager.RequestLeaveMenu( f7_arg0 )
end

local f0_local7 = function ( f8_arg0, f8_arg1 )
	Game.UnmuteAllPlayers()
	Game.MuteAllPlayersButFriends()
	LUI.FlowManager.RequestLeaveMenu( f8_arg0 )
end

local f0_local8 = function ( f9_arg0, f9_arg1 )
	Game.UnmuteAllPlayers()
	LUI.FlowManager.RequestLeaveMenu( f9_arg0 )
end

local f0_local9 = function ( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f10_arg0 )
	if f10_local0.activeClientNum then
		Game.TogglePlayerMute( f10_local0.activeClientNum )
		f10_arg0:dispatchEventToRoot( {
			name = "refresh_mute_status"
		} )
		f10_arg0:dispatchEventToAllOtherRoots( {
			name = "refresh_mute_status"
		} )
	else
		Engine.PlaySound( CoD.SFX.DenySelect )
	end
end

local f0_local10 = function ( f11_arg0, f11_arg1 )
	local f11_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f11_arg0 )
	if f0_local1( f11_arg0.properties.clientNum ) then
		f11_local0.activeClientNum = f11_arg0.properties.clientNum
	else
		f11_local0.activeClientNum = nil
	end
	f11_arg0:dispatchEventToRoot( {
		name = "update_arrows",
		firstItem = f11_arg0.properties.firstItem,
		lastItem = f11_arg0.properties.lastItem
	} )
	f11_arg0:dispatchEventToRoot( {
		name = "update_mute_button_helpers"
	} )
end

local f0_local11 = function ( f12_arg0, f12_arg1 )
	local f12_local0 = f12_arg0.properties
	if f12_local0 then
		f12_local0 = f12_arg0.properties.shouldHideArrowFunc
		if f12_local0 then
			f12_local0 = f12_arg0.properties:shouldHideArrowFunc( f12_arg1 )
		end
	end
	if f12_local0 then
		if not f12_arg0.arrowHidden then
			f12_arg0:animateToState( "default", 0 )
			f12_arg0.arrowHidden = true
		end
	elseif f12_arg0.arrowHidden then
		local f12_local1 = MBh.AnimateLoop( {
			{
				"shifted",
				500,
				true,
				true
			},
			{
				"visible",
				500,
				true,
				true
			}
		} )
		f12_local1( f12_arg0, f12_arg1 )
		f12_arg0.arrowHidden = false
	end
end

local f0_local12 = function ( f13_arg0, f13_arg1 )
	local f13_local0 = f13_arg0.properties.clientNum
	local f13_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f13_arg0 )
	local f13_local2
	if f13_arg1.name == "button_up" or f13_local1.activeClientNum ~= f13_local0 and f13_arg1.name ~= "button_over" then
		f13_local2 = false
	else
		f13_local2 = true
	end
	local f13_local3
	if f13_local2 then
		f13_local3 = "_button_over"
		if not f13_local3 then
		
		else
			if f0_local1( f13_local0 ) then
				f13_arg0:animateToState( (Game.IsPlayerMuted( f13_local0 ) and "muted" or "enabled") .. f13_local3, 0 )
			else
				f13_arg0:animateToState( "default", 0 )
			end
		end
	end
	f13_local3 = "_button_off"
end

local f0_local13 = function ( f14_arg0, f14_arg1 )
	local f14_local0 = f14_arg1 or {}
	local f14_local1 = ScoreboardShared.CellFont
	local self = LUI.UIButton.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = f0_local0,
		right = 0,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self.properties = f14_arg1
	self:registerEventHandler( "button_over", f0_local10 )
	self:registerEventHandler( "button_action", f0_local9 )
	local f14_local3 = LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" )
	f14_local3.id = "border_highlight"
	self:addElement( f14_local3 )
	local f14_local4 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		alpha = 0.4,
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		height = 1,
		bottom = 0,
		left = 0,
		right = 0
	} )
	f14_local4.id = "border"
	self:addElement( f14_local4 )
	local f14_local5 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0.25,
		color = Swatches.Scoreboard.DefaultRowBG
	} )
	f14_local5:registerAnimationState( "me", {
		color = Swatches.Scoreboard.MyRowBG
	} )
	f14_local5:animateToState( f14_local0.isPlayer and "me" or "default" )
	f14_local5.id = "background"
	self:addElement( f14_local5 )
	local f14_local6 = LUI.UIHorizontalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 4,
		right = 0,
		alignment = LUI.HorizontalAlignment.Left,
		spacing = 2
	} )
	f14_local6.id = "lhs"
	self:addElement( f14_local6 )
	if not IsMLGMatch() and GameX.GetGameMode() ~= "horde" and GameX.GetGameMode() ~= "zombies" then
		local f14_local7 = LUI.UIImage.new( {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			height = 21,
			width = 21,
			material = f14_local0.rankIcon
		} )
		f14_local7.id = "rankIcon"
		f14_local6:addElement( f14_local7 )
		local f14_local8 = LUI.UIText.new( {
			alignment = LUI.Alignment.Center,
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			width = 16,
			height = f14_local1.Height,
			font = f14_local1.Font
		} )
		f14_local8.id = "rankNumber"
		f14_local8:setText( f14_local0.rankNumber or 0 )
		f14_local6:addElement( f14_local8 )
	end
	local f14_local7 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		height = 21,
		width = 21,
		material = RegisterMaterial( "s1_icon_locked_full" )
	} )
	f14_local7.properties = f14_local7.properties or {}
	f14_local7.properties.clientNum = f14_arg1.clientNum
	f14_local7.properties.listIndex = f14_arg1.listIndex
	f14_local7.properties.isPlayer = f14_arg1.isPlayer
	f14_local7:registerAnimationState( "enabled_button_off", {
		material = RegisterMaterial( "icon_online_chat_quiet" ),
		alpha = 1
	} )
	f14_local7:registerAnimationState( "muted_button_off", {
		material = RegisterMaterial( "icon_online_chat_mute_quiet" ),
		alpha = 1
	} )
	f14_local7:registerAnimationState( "enabled_button_over", {
		material = RegisterMaterial( "icon_online_chat_quiet" ),
		alpha = 1
	} )
	f14_local7:registerAnimationState( "muted_button_over", {
		material = RegisterMaterial( "icon_online_chat_mute_quiet" ),
		alpha = 1
	} )
	f14_local7.id = "statusIcon"
	f14_local6:addElement( f14_local7 )
	f14_local7:registerEventHandler( "refresh_mute_status", f0_local12 )
	f14_local7:registerEventHandler( "button_over", f0_local12 )
	f14_local7:registerEventHandler( "button_up", f0_local12 )
	f14_local7:processEvent( {
		name = "refresh_mute_status"
	} )
	local f14_local8 = LUI.UIText.new
	local f14_local9 = {
		alignment = LUI.Alignment.Left,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = textTop,
		right = 0,
		height = f14_local1.Height,
		font = f14_local1.Font
	}
	local f14_local10 = ScoreboardShared.CellColor
	f14_local9.alpha = ScoreboardShared.CellAlpha
	f14_local9[1] = f14_local10
	f14_local8 = f14_local8( f14_local9 )
	f14_local8.id = "gamertag"
	f14_local8:setText( f14_local0.name )
	f14_local6:addElement( f14_local8 )
	return self
end

function buildTeamLists()
	local f15_local0 = {}
	local f15_local1 = GetPartyMaxPlayers()
	local f15_local2 = Game.GetPlayerClientnum()
	local f15_local3 = Game.GetPlayerTeam()
	local f15_local4 = assert
	local f15_local5
	if f15_local3 ~= Teams.allies and f15_local3 ~= Teams.axis then
		f15_local5 = false
	else
		f15_local5 = true
	end
	f15_local4( f15_local5 )
	for f15_local13, f15_local14 in ipairs( {
		f15_local3,
		otherTeamLookup[f15_local3]
	} ) do
		local f15_local15 = {}
		for f15_local8 = 1, f15_local1, 1 do
			f15_local15[f15_local8] = {}
			f15_local15[f15_local8].isActive = false
		end
		for f15_local8 = 1, f15_local1, 1 do
			local f15_local11 = Game.GetPlayerScoreInfoAtRank( f15_local14, f15_local8 )
			if f15_local11 then
				local f15_local12 = f15_local15[f15_local11.client + 1]
				f15_local12.isActive = true
				f15_local12.scoreInfo = f15_local11
				f15_local12.isPlayer = f15_local11.client == f15_local2
			end
		end
		f15_local0[f15_local13] = f15_local15
	end
	return f15_local0
end

function buildFFAList()
	local f16_local0 = {}
	local f16_local1 = {
		f16_local0
	}
	local f16_local2 = GetPartyMaxPlayers()
	local f16_local3 = Game.GetPlayerClientnum()
	for f16_local4 = 1, f16_local2, 1 do
		f16_local0[f16_local4] = {}
		f16_local0[f16_local4].isActive = false
	end
	for f16_local11, f16_local12 in pairs( {
		Teams.free,
		Teams.allies,
		Teams.axis
	} ) do
		for f16_local10 = 1, f16_local2, 1 do
			local f16_local8 = Game.GetPlayerScoreInfoAtRank( f16_local12, f16_local10 )
			if f16_local8 then
				local f16_local9 = f16_local0[f16_local8.client + 1]
				f16_local9.scoreInfo = f16_local8
				f16_local9.isActive = true
				f16_local9.isPlayer = f16_local8.client == f16_local3
			end
		end
	end
	return f16_local1
end

function buildPlayerLists()
	local f17_local0 = Engine.GetDvarString( "ui_gametype" )
	if GameX.gameModeIsFFA( f17_local0 ) or f17_local0 == "horde" or f17_local0 == "zombies" or f17_local0 == "infect" or Game.GetPlayerTeam() == Teams.spectator or Engine.IsAliensMode() then
		return buildFFAList()
	else
		return buildTeamLists()
	end
end

function countListEntries()
	local f18_local0 = 0
	local f18_local1 = buildPlayerLists()
	for f18_local2 = 1, #f18_local1, 1 do
		local f18_local5 = f18_local1[f18_local2]
		for f18_local6 = 1, #f18_local5, 1 do
			if f18_local5[f18_local6].isActive then
				f18_local0 = f18_local0 + 1
			end
		end
	end
	if #f18_local1 > 1 then
		f18_local0 = f18_local0 + #f18_local1 - 1
	end
	return f18_local0
end

function buildListRow( f19_arg0, f19_arg1, f19_arg2, f19_arg3, f19_arg4, f19_arg5 )
	return {
		type = "mute_players_button",
		id = "mute_player_button_" .. f19_arg2,
		properties = {
			isLight = f19_arg4,
			name = f19_arg3.name,
			rankNumber = Rank.GetCustomRankDisplay( f19_arg3.rank, f19_arg3.division ),
			rankIcon = f19_arg3.rankIcon,
			clientNum = f19_arg3.client,
			listIndex = f19_arg2,
			firstItem = f19_arg2 == 1,
			isPlayer = f19_arg5
		}
	}
end

function mutePlayersListFeeder( f20_arg0 )
	local f20_local0 = buildPlayerLists()
	local f20_local1 = assert
	local f20_local2
	if #f20_local0 <= 0 or #f20_local0 >= 3 then
		f20_local2 = false
	else
		f20_local2 = true
	end
	f20_local1( f20_local2 )
	f20_local1 = {}
	f20_local2 = true
	local f20_local3 = f20_local0[1]
	for f20_local4 = 1, #f20_local3, 1 do
		local f20_local7 = f20_local3[f20_local4]
		if f20_local7.isActive then
			f20_local1[#f20_local1 + 1] = buildListRow( f20_arg0, scoped, #f20_local1 + 1, f20_local7.scoreInfo, not f20_local2, f20_local7.isPlayer )
		end
	end
	f20_local3 = f20_local0[2]
	if f20_local3 then
		f20_local2 = not f20_local2
		local f20_local4 = #f20_local1 + 1
		local f20_local5 = {
			type = "UIImage",
			id = "mute_players_enemy_banner"
		}
		local f20_local6 = {}
		local f20_local8 = {
			topAnchor = true,
			leftAnchor = true,
			bottomAnchor = false,
			rightAnchor = true,
			top = 0,
			left = 0,
			bottom = f0_local0,
			right = 0
		}
		local f20_local7
		if f20_local2 then
			f20_local7 = 0.1
			if not f20_local7 then
			
			else
				f20_local8.red = f20_local7
				if f20_local2 then
					f20_local7 = 0.1
					if not f20_local7 then
					
					else
						f20_local8.green = f20_local7
						if f20_local2 then
							f20_local7 = 0.1
							if not f20_local7 then
							
							else
								f20_local8.blue = f20_local7
								f20_local8.material = RegisterMaterial( "white" )
								f20_local6.default = f20_local8
								f20_local5.states = f20_local6
								f20_local5.children = {
									{
										type = "UIText",
										id = "mute_players_enemy_banner_text",
										properties = {
											text = Engine.Localize( "LUA_MENU_OPPOSING_TEAM_CAPS" )
										},
										states = {
											default = {
												topAnchor = false,
												leftAnchor = true,
												bottomAnchor = false,
												rightAnchor = true,
												left = 0,
												height = ScoreboardShared.CellFont.Height,
												right = -10,
												red = Colors.primary_text_color.r,
												green = Colors.primary_text_color.g,
												blue = Colors.primary_text_color.b,
												font = ScoreboardShared.CellFont.Font,
												alignment = LUI.Alignment.Right
											}
										}
									}
								}
								f20_local1[f20_local4] = f20_local5
								for f20_local4 = 1, #f20_local3, 1 do
									f20_local7 = f20_local3[f20_local4]
									if f20_local7.isActive then
										f20_local1[#f20_local1 + 1] = buildListRow( f20_arg0, scoped, #f20_local1 + 1, f20_local7.scoreInfo, not f20_local2, f20_local7.isPlayer )
									end
								end
							end
						end
						f20_local7 = 0.24
					end
				end
				f20_local7 = 0.24
			end
		end
		f20_local7 = 0.24
	end
	if #f20_local1 > 0 and f20_local1[#f20_local1].properties then
		f20_local1[#f20_local1].properties.lastItem = true
	end
	return f20_local1
end

function ListElementsFeeder( f21_arg0, f21_arg1 )
	local f21_local0 = 24
	local f21_local1 = 48
	local f21_local2 = {}
	if f21_arg0.useCompactWindow then
		f21_local2[#f21_local2 + 1] = {
			type = "UIImage",
			id = "mute_options_popup_up_arrow_id",
			properties = {
				shouldHideArrowFunc = function ( f22_arg0, f22_arg1 )
					return f22_arg1.firstItem
				end
			},
			states = {
				default = {
					topAnchor = true,
					leftAnchor = false,
					bottomAnchor = false,
					rightAnchor = false,
					top = 0,
					height = f21_local0,
					width = f21_local1,
					material = RegisterMaterial( "widg_margin_arrow_top" ),
					alpha = 0
				},
				visible = {
					topAnchor = true,
					leftAnchor = false,
					bottomAnchor = false,
					rightAnchor = false,
					top = 0,
					height = f21_local0,
					width = f21_local1,
					material = RegisterMaterial( "widg_margin_arrow_top" ),
					alpha = 1
				},
				shifted = {
					topAnchor = true,
					leftAnchor = false,
					bottomAnchor = false,
					rightAnchor = false,
					top = -5,
					height = f21_local0,
					width = f21_local1,
					material = RegisterMaterial( "widg_margin_arrow_top" ),
					alpha = 1
				}
			},
			handlers = {
				menu_create = MBh.AnimateLoop( {
					{
						"shifted",
						500,
						true,
						true
					},
					{
						"visible",
						500,
						true,
						true
					}
				} ),
				update_arrows = f0_local11
			}
		}
	end
	local f21_local3 = #f21_local2 + 1
	local f21_local4 = {
		type = "UIStencil",
		id = "mute_options_popup_content_stencil_id"
	}
	local f21_local5 = {}
	local f21_local6 = {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true
	}
	if f21_arg0.useCompactWindow then
		local f21_local7 = f21_local0
	end
	f21_local6.top = f21_local7 or 0
	f21_local6.bottom = f21_arg0.useCompactWindow and -f21_local0 or 0
	f21_local6.left = 0
	f21_local6.right = 0
	f21_local5.default = f21_local6
	f21_local4.states = f21_local5
	f21_local4.children = {
		{
			type = "UIVerticalList",
			id = "mute_options_popup_content_id",
			states = {
				default = {
					topAnchor = true,
					leftAnchor = true,
					bottomAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = 0,
					left = 0,
					right = 0
				}
			},
			childrenFeeder = mutePlayersListFeeder
		}
	}
	f21_local2[f21_local3] = f21_local4
	if f21_arg0.useCompactWindow then
		f21_local2[#f21_local2 + 1] = {
			type = "UIImage",
			id = "mute_options_popup_down_arrow_id",
			properties = {
				shouldHideArrowFunc = function ( f23_arg0, f23_arg1 )
					return f23_arg1.lastItem
				end
			},
			states = {
				default = {
					topAnchor = false,
					leftAnchor = false,
					bottomAnchor = true,
					rightAnchor = false,
					top = -f21_local0,
					height = f21_local0,
					width = f21_local1,
					material = RegisterMaterial( "widg_margin_arrow_bot" ),
					alpha = 0
				},
				visible = {
					topAnchor = false,
					leftAnchor = false,
					bottomAnchor = true,
					rightAnchor = false,
					top = -f21_local0,
					height = f21_local0,
					width = f21_local1,
					material = RegisterMaterial( "widg_margin_arrow_bot" ),
					alpha = 1
				},
				shifted = {
					topAnchor = false,
					leftAnchor = false,
					bottomAnchor = true,
					rightAnchor = false,
					top = -f21_local0 + 5,
					height = f21_local0,
					width = f21_local1,
					material = RegisterMaterial( "widg_margin_arrow_bot" ),
					alpha = 1
				}
			},
			handlers = {
				menu_create = MBh.AnimateLoop( {
					{
						"shifted",
						500,
						true,
						true
					},
					{
						"visible",
						500,
						true,
						true
					}
				} ),
				update_arrows = f0_local11
			}
		}
	end
	return f21_local2
end

function popup_mute_players()
	local f24_local0 = 760
	local f24_local1 = GenericTitleBarDims.TitleBarHeight + 10
	local f24_local2 = 0
	local f24_local3 = GameX.IsSplitscreen() and 250 or 600
	local f24_local4 = f0_local0 * countListEntries()
	local f24_local5 = f24_local3 < f24_local4
	f24_local4 = math.min( f24_local4, f24_local3 )
	local f24_local6 = f24_local4 + f24_local1
	return {
		type = "UIElement",
		id = "mute_options_popup_container_id",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			}
		},
		handlers = {
			menu_create = f0_local3,
			update_mute_button_helpers = f0_local2
		},
		children = {
			{
				type = "generic_menu_title",
				id = "mute_options_popup_titlebar_id",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_MUTE_PLAYERS_CAPS" )
				}
			},
			{
				type = "UIElement",
				id = "mute_options_popup_id",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						bottom = f24_local6 / 2 - f24_local2,
						top = -(f24_local6 / 2 + f24_local2),
						width = f24_local0
					}
				},
				children = {
					{
						type = "generic_menu_background",
						id = "mute_options_background_id",
						properties = {
							fill_alpha = 1
						},
						children = {
							{
								type = "UIElement",
								id = "mute_options_popup_content_container_id",
								properties = {
									useCompactWindow = f24_local5
								},
								states = {
									default = {
										topAnchor = true,
										leftAnchor = true,
										bottomAnchor = false,
										rightAnchor = true,
										top = 5,
										height = f24_local4,
										left = 5,
										right = -5
									}
								},
								childrenFeeder = ListElementsFeeder
							}
						}
					}
				}
			},
			{
				type = "button_helper_text_main",
				id = "button_helper_text_id"
			},
			{
				type = "UIBindButton",
				handlers = {
					button_secondary = function ( f25_arg0, f25_arg1 )
						LUI.FlowManager.RequestLeaveMenu( f25_arg0 )
					end
					,
					button_alt1 = function ( f26_arg0, f26_arg1 )
						Game.UnmuteAllPlayers()
						f26_arg0:dispatchEventToRoot( {
							name = "refresh_mute_status"
						} )
					end
					,
					button_alt2 = function ( f27_arg0, f27_arg1 )
						LUI.FlowManager.RequestAddMenu( f27_arg0, "popup_mute_groups", true, f27_arg1.controller )
					end
					
				}
			}
		}
	}
end

function muteGroupsListFeeder( f28_arg0, f28_arg1 )
	local f28_local0 = {}
	local f28_local1 = {
		type = "UIGenericButton",
		id = "mute_all_button_id"
	}
	local f28_local2 = {
		style = GenericButtonSettings.Styles.GlassButton,
		button_text = Engine.Localize( "@LUA_MENU_MUTE_ALL" ),
		button_action_func = f0_local5
	}
	local f28_local3 = Game.GetMuteStrategy()
	local f28_local4 = CoD.MuteStrategies.MuteStrategyMuteAll
	f28_local2.text_default_color = REG10 and Colors.yellow or Colors.generic_button_text_default_color
	f28_local1.properties = f28_local2
	f28_local2 = {
		type = "UIGenericButton",
		id = "mute_all_but_friends_id"
	}
	f28_local3 = {
		style = GenericButtonSettings.Styles.GlassButton,
		button_text = Engine.Localize( "@LUA_MENU_MUTE_ALL_BUT_FRIENDS" ),
		button_action_func = f0_local7
	}
	f28_local4 = Game.GetMuteStrategy()
	local f28_local5 = CoD.MuteStrategies.MuteStrategyMuteAllButFriends
	f28_local3.text_default_color = REG13 and Colors.yellow or Colors.generic_button_text_default_color
	f28_local2.properties = f28_local3
	f28_local3 = {
		type = "UIGenericButton",
		id = "mute_all_but_party_id"
	}
	f28_local4 = {
		style = GenericButtonSettings.Styles.GlassButton,
		button_text = Engine.Localize( "@LUA_MENU_MUTE_ALL_BUT_PARTY" ),
		button_action_func = f0_local6
	}
	f28_local5 = Game.GetMuteStrategy()
	local f28_local6 = CoD.MuteStrategies.MuteStrategyMuteAllButParty
	f28_local4.text_default_color = REG16 and Colors.yellow or Colors.generic_button_text_default_color
	f28_local3.properties = f28_local4
	f28_local4 = {
		type = "UIGenericButton",
		id = "unmute_all_button_id",
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			button_text = Engine.Localize( "@LUA_MENU_TURN_OFF_MUTE" ),
			button_action_func = f0_local8
		}
	}
	f28_local0[1] = f28_local1
	f28_local0[2] = f28_local2
	f28_local0[3] = f28_local3
	f28_local0[4] = f28_local4
	return f28_local0
end

function popup_mute_groups()
	local self = LUI.UIElement.new()
	self.id = "mute_options_popup_id"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = 0,
		right = 0,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "generic_selectionList_popup",
		id = "mute_options_list_id",
		properties = {
			popup_title = Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_MUTE_GROUPS" ) ),
			padding_top = 10,
			default_focus_index = 1,
			popup_childfeeder = muteGroupsListFeeder,
			popup_width = 400,
			popup_stop_background_fade_in = true
		}
	} )
	return self
end

LUI.MenuBuilder.registerDef( "popup_mute_players", popup_mute_players )
LUI.MenuBuilder.registerType( "mute_players_button", f0_local13 )
LUI.MenuBuilder.registerType( "popup_mute_groups", popup_mute_groups )
LUI.FlowManager.RegisterStackPushBehaviour( "popup_mute_players", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "popup_mute_players", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LUI.FlowManager.RegisterStackPushBehaviour( "popup_mute_groups", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "popup_mute_groups", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LockTable( _M )
