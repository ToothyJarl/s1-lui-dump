local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyMapVote = InheritFrom( LUI.MPLobbyMap )
LUI.MPLobbyMapVote.DataProviders = {}
LUI.MPLobbyMapVote.DataProviders[1] = function ()
	return LUI.MPLobbyMapVote.MapVoteDataProvider( MapVoting.MapA )
end

LUI.MPLobbyMapVote.DataProviders[2] = function ()
	return LUI.MPLobbyMapVote.MapVoteDataProvider( MapVoting.MapB )
end

LUI.MPLobbyMapVote.DataProviders[3] = function ()
	return LUI.MPLobbyMapVote.RandomMapDataProvider( MapVoting.Random )
end

f0_local0 = function ( f4_arg0 )
	local f4_local0 = f4_arg0.memberList
	f4_arg0:processEvent( {
		name = "gamepad_button",
		button = "right",
		down = true,
		qualifier = "dpad",
		dummy = true
	} )
	f4_local0.navigation.left = nil
end

f0_local1 = function ( f5_arg0 )
	f5_arg0.memberList.navigation.left = f5_arg0.parentList
end

LUI.MPLobbyMapVote.Refresh = function ( f6_arg0, f6_arg1 )
	local f6_local0 = f6_arg0.parentList.navigation.right
	if not f6_arg0.memberList then
		f6_arg0.memberList = f6_local0
	end
	if IsVotingFinished() then
		if f6_arg0:isInFocus() then
			if f6_arg0.parentList.buttonCount > 0 then
				f6_arg0:processEvent( {
					name = "gamepad_button",
					button = "up",
					down = true,
					qualifier = "dpad",
					dummy = true
				} )
			else
				f0_local0( f6_arg0 )
			end
		elseif f6_arg0.parentList.buttonCount == 0 and f6_local0.navigation.left ~= nil then
			f0_local0( f6_arg0 )
		end
		if f6_arg0.list.visible then
			f6_arg0.list:animateToState( "hidden" )
			f6_arg0.list.visible = false
		end
		f6_arg0:makeNotFocusable()
		LUI.MPLobbyMap.Refresh( f6_arg0, f6_arg1 )
	else
		if f6_arg0.parentList.buttonCount == 0 and f6_local0.navigation.left == nil then
			f0_local1( f6_arg0 )
		end
		local f6_local1 = "black"
		local f6_local2 = -1
		local f6_local3 = 1
		if not f6_arg0.list.visible then
			f6_arg0.list:animateToState( "default" )
			f6_arg0.list.visible = true
		end
		f6_arg0:makeFocusable()
		f6_arg0.title:setText( Engine.Localize( "@LUA_MENU_VOTE_FOR_NEXT_MAP" ) )
		for f6_local4 = 1, #LUI.MPLobbyMapVote.DataProviders, 1 do
			local f6_local7 = LUI.MPLobbyMapVote.DataProviders[f6_local4]()
			local f6_local8 = f6_local7.name
			if f6_local2 < f6_local7.votes then
				f6_local2 = f6_local7.votes
				f6_local3 = f6_local4
			end
			if f6_local7.gameMode ~= nil then
				f6_local8 = f6_local8 .. " (" .. f6_local7.gameMode .. ")"
			end
			f6_arg0.buttons[f6_local4]:Refresh( f6_local8, f6_local7.votes )
			f6_arg0.buttons[f6_local4]:SetColor( Colors.white )
			if f6_arg0.focusedIndex == f6_local4 then
				f6_local1 = f6_local7.image
			end
			if f6_arg0.focusedIndex == nil and f6_local3 == f6_local4 then
				f6_local1 = f6_local7.image
			end
		end
		f6_arg0.buttons[f6_local3]:SetColor( Colors.generic_button_text_focus_color )
		f6_arg0:SetMapImage( f6_local1 )
	end
end

LUI.MPLobbyMapVote.MapVoteDataProvider = function ( f7_arg0 )
	return {
		name = Lobby.GetVoteMapName( f7_arg0.refNum ),
		image = Lobby.GetVoteMapImage( f7_arg0.refNum ),
		gameMode = Lobby.GetVoteMapGametype( f7_arg0.refNum ),
		votes = Engine.GetDvarInt( f7_arg0.votesDvar )
	}
end

LUI.MPLobbyMapVote.RandomMapDataProvider = function ( f8_arg0 )
	return {
		name = Engine.Localize( "@LUA_MENU_RANDOM" ),
		image = "s1_preview_mp_random",
		gameMode = nil,
		votes = Engine.GetDvarInt( f8_arg0.votesDvar )
	}
end

LUI.MPLobbyMapVote.OnButtonOver = function ( f9_arg0, f9_arg1 )
	f9_arg0.mapWidget.focusedIndex = f9_arg0.index
	f9_arg0.mapWidget:Refresh()
end

LUI.MPLobbyMapVote.GamepadButton = function ( f10_arg0, f10_arg1 )
	local f10_local0 = false
	if f10_arg0.list.visible then
		f10_local0 = f10_arg0:dispatchEventToChildren( f10_arg1 )
	end
	if not f10_local0 then
		f10_local0 = f10_arg0:handleGamepadButton( f10_arg1 )
	end
	return f10_local0
end

LUI.MPLobbyMapVote.ListGainFocus = function ( f11_arg0, f11_arg1 )
	local f11_local0 = nil
	if f11_arg1.button == "down" then
		f11_local0 = f11_arg0:getFirstChild()
	elseif f11_arg1.button == "up" then
		f11_local0 = f11_arg0:getLastChild()
	else
		f11_arg0:restoreState()
	end
	if f11_arg0.mapWidget.parentList.buttonCount == 0 and not f11_arg0.mapWidget.focusedIndex then
		f11_local0 = f11_arg0:getFirstChild()
	end
	if f11_local0 ~= nil then
		f11_local0:processEvent( f11_arg1 )
	end
end

LUI.MPLobbyMapVote.ListLoseFocus = function ( f12_arg0, f12_arg1 )
	LUI.UIElement.loseFocus( f12_arg0, f12_arg1 )
	f12_arg0.mapWidget.focusedIndex = nil
	f12_arg0.mapWidget:Refresh()
end

LUI.MPLobbyMapVote.VoteForMap = function ( f13_arg0, f13_arg1 )
	if Engine.GetMilliseconds then
		local f13_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f13_arg0 )
		if f13_local0.voteDelayEndTime and Engine.GetMilliseconds() < f13_local0.voteDelayEndTime then
			local f13_local1 = f13_local0.voteCount or 1
			return 
		elseif not f13_local0.voteCount then
			f13_local0.voteCount = 1
		elseif f13_local0.voteCount < 6 then
			f13_local0.voteCount = f13_local0.voteCount + 1
		end
		f13_local0.voteDelayEndTime = Engine.GetMilliseconds() + 1000 * f13_local0.voteCount
	end
	Engine.ExecNow( "xpartyvote " .. tostring( f13_arg0.index ), f13_arg1.controller )
	f13_arg0.mapWidget:Refresh()
end

LUI.MPLobbyMapVote.new = function ()
	local f14_local0 = LUI.MPLobbyMap.new( nil, CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f14_local0:setClass( LUI.MPLobbyMapVote )
	f14_local0:makeFocusable()
	f14_local0:registerEventHandler( "gamepad_button", LUI.MPLobbyMapVote.GamepadButton )
	local f14_local1 = CoD.CreateState( 0, LUI.MPLobbyMap.TitleHeight, LUI.MPLobbyMap.Width, LUI.MPLobbyMap.Height - LUI.MPLobbyMap.TitleHeight, CoD.AnchorTypes.TopLeft )
	f14_local1.alpha = 1
	local self = LUI.UIVerticalList.new( f14_local1 )
	self.id = "lobby_map_list"
	self.noWrap = true
	self.mapWidget = f14_local0
	self:registerEventHandler( "gain_focus", LUI.MPLobbyMapVote.ListGainFocus )
	self:registerEventHandler( "lose_focus", LUI.MPLobbyMapVote.ListLoseFocus )
	self:registerAnimationState( "default", f14_local1 )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.visible = true
	f14_local0.list = self
	f14_local0:addElement( self )
	f14_local0.buttons = {}
	for f14_local3 = 1, #LUI.MPLobbyMapVote.DataProviders, 1 do
		local f14_local6 = LUI.MPLobbyMapVoteButton.new()
		f14_local6.id = "map_vote_button_" .. f14_local3
		f14_local6.votes = 0
		f14_local6.index = f14_local3
		f14_local6.mapWidget = f14_local0
		f14_local6.dataProvider = LUI.MPLobbyMapVote.DataProviders[f14_local3]
		f14_local6:addEventHandler( "button_over", LUI.MPLobbyMapVote.OnButtonOver )
		f14_local6:addEventHandler( "button_action", LUI.MPLobbyMapVote.VoteForMap )
		self:addElement( f14_local6 )
		f14_local0.buttons[#f14_local0.buttons + 1] = f14_local6
	end
	f14_local0:registerEventHandler( "refresh", LUI.MPLobbyMapVote.Refresh )
	return f14_local0
end

LockTable( _M )
