local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ()
	if GameX.gameModeIsFFA() then
		local f1_local0 = Game.GetPlayerScoreRanking() or 0
		if f1_local0 > 1 then
			local f1_local1 = GameX.GetPlayerScoreInfoAtRankForGameMode( Teams.free, 1, GameX.GetGameMode() )
			local f1_local2 = GameX.GetPlayerScoreInfoAtRankForGameMode( Teams.free, f1_local0, GameX.GetGameMode() )
			if f1_local1.score == f1_local2.score then
				return "tied"
			else
				return "losing"
			end
		end
		local f1_local1 = Game.GetPlayerName()
		local f1_local2 = Game.GetPlayerScore()
		local f1_local3 = Game.GetPlayerTeam()
		local f1_local4 = Game.GetNumPlayersOnTeam( f1_local3 )
		local f1_local5 = false
		for f1_local6 = 1, f1_local4, 1 do
			local f1_local9 = Game.GetPlayerScoreInfoAtRank( f1_local3, f1_local6 )
			if f1_local9 and f1_local9.name ~= f1_local1 then
				f1_local5 = f1_local9.score == f1_local2
				if f1_local5 then
					break
				end
			end
		end
		if f1_local5 then
			return "tied"
		end
		return "winning"
	else
		local f1_local0 = Game.GetPlayerTeam()
		local f1_local1 = GameX.GetPlayerOpposingTeam()
		local f1_local2 = Game.GetTeamScore( f1_local0 ) or 0
		local f1_local3 = Game.GetTeamScore( f1_local1 ) or 0
		if f1_local3 < f1_local2 then
			return "winning"
		elseif f1_local2 < f1_local3 then
			return "losing"
		elseif f1_local2 == f1_local3 then
			return "tied"
		else
			return nil
		end
	end
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	assert( f2_arg0.friendlyScore )
	local f2_local0 = {
		winning = "@LUA_MP_COMMON_WINNING_CAPS",
		losing = "@LUA_MP_COMMON_LOSING_CAPS",
		tied = "@LUA_MP_COMMON_TIED_CAPS"
	}
	local f2_local1 = f0_local0()
	if f2_local1 ~= f2_arg0.currentStatus then
		f2_arg0.friendlyScore:animateToState( f2_local1 )
		f2_arg0.currentStatus = f2_local1
	end
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	f3_arg0.cycle = f3_arg0.cycle or 0
	local f3_local0 = {}
	if GameX.IsPracticeRound() then
		table.insert( f3_local0, Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_PLAYER_KILLS" ) )
		table.insert( f3_local0, Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_SCORE_DESC" ) )
	else
		table.insert( f3_local0, GetGameModeName() )
		local f3_local1, f3_local2 = nil
		local f3_local3 = false
		local f3_local4 = Engine.GetDvarString( "ui_gametype" )
		local f3_local5 = false
		if f3_local4 ~= nil then
			f3_local5 = IsGameTypeRoundBased( f3_local4 )
			f3_local3 = Engine.GetDvarInt( "scr_" .. f3_local4 .. "_scorelimit" ) > 0
		end
		local f3_local6 = {
			winning = "@LUA_MP_COMMON_WINNING_CAPS",
			losing = "@LUA_MP_COMMON_LOSING_CAPS",
			tied = "@LUA_MP_COMMON_TIED_CAPS"
		}
		table.insert( f3_local0, Engine.Localize( f3_local6[f0_local0()] ) )
		if f3_local5 then
			local f3_local7 = Game.GetOmnvar( "ui_current_round" )
			local f3_local8 = Engine.GetDvarInt( "scr_" .. f3_local4 .. "_halftime" ) == 1
			local f3_local9 = nil
			if f3_local8 then
				local f3_local10 = 2
				if f3_local10 < f3_local7 then
					f3_local9 = Engine.Localize( "@LUA_MP_COMMON_OVERTIME" )
				else
					f3_local9 = Engine.Localize( "@LUA_MP_COMMON_ROUND_NUM_OF_NUM", f3_local7, f3_local10 )
				end
			else
				f3_local9 = Engine.Localize( "@LUA_MP_COMMON_ROUND_NUM", f3_local7 )
			end
			table.insert( f3_local0, f3_local9 )
		end
	end
	f3_arg0.cycle = (f3_arg0.cycle + 1) % #f3_local0
	f3_arg0:setText( f3_local0[f3_arg0.cycle + 1] )
end

LUI.MenuBuilder.registerType( "teamScoresHudDef", function ()
	local f4_local0 = 180
	local f4_local1 = 80
	local f4_local2 = 25
	local f4_local3 = 1
	local f4_local4 = CoD.TextSettings.TitleFontBold
	local f4_local5 = 40
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		bottom = 0,
		left = 0,
		width = 0,
		height = 0,
		yRot = 15,
		xRot = -15
	} )
	self.id = "teamScores_rotation_id"
	self:setUseMotion( true )
	local f4_local7 = LUI.UIVerticalList.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		bottom = 0,
		left = 0,
		width = f4_local0,
		height = f4_local1,
		verticalAlignment = LUI.VerticalAlignment.Bottom,
		spacing = -1
	} )
	f4_local7.id = "teamScores_id"
	self:addElement( f4_local7 )
	local f4_local8 = LUI.UIHorizontalList.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		height = f4_local1 - f4_local2 - 2 * f4_local3,
		top = 0,
		left = 0,
		right = 0,
		spacing = -1
	} )
	f4_local8.id = "scoreArea"
	f4_local7:addElement( f4_local8 )
	local f4_local9 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f4_local9:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		width = (f4_local0 - f4_local3) / 2
	} )
	f4_local9:animateToState( "default" )
	f4_local9.id = "friendlyScoreArea"
	f4_local8:addElement( f4_local9 )
	f4_local8:addElement( HUDSpacer( true ) )
	local f4_local10 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f4_local10:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		right = 0,
		width = (f4_local0 - f4_local3) / 2
	} )
	f4_local10:animateToState( "default" )
	f4_local10.id = "enemyScoreArea"
	f4_local8:addElement( f4_local10 )
	local f4_local11 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -8,
		bottom = 8,
		right = -8,
		left = 8,
		alpha = 0.25,
		color = Swatches.HUD.PrimaryFontColor,
		material = RegisterMaterial( "s1_9slice_glow" )
	} )
	f4_local11:setup9SliceImage()
	f4_local11.id = "friendlyGlow_id"
	f4_local9:addElement( f4_local11 )
	local f4_local12 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		right = 0,
		left = 0,
		alpha = 0.15,
		color = {
			r = 0.15,
			g = 0.15,
			b = 0.15
		},
		material = RegisterMaterial( "white" )
	} )
	f4_local12.id = "friendlyDarken_id"
	f4_local9:addElement( f4_local12 )
	local f4_local13 = LUI.UIText.new( {
		font = f4_local4.Font,
		alignment = LUI.Alignment.Center,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 10,
		left = 0,
		right = 0,
		height = f4_local5
	} )
	f4_local13.id = "friendlyScore_id"
	f4_local9:addElement( f4_local13 )
	local f4_local14 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		right = 0,
		left = 0,
		alpha = 0.15,
		color = {
			r = 0.15,
			g = 0.15,
			b = 0.15
		},
		material = RegisterMaterial( "white" )
	} )
	f4_local14.id = "enemyDarken_id"
	f4_local10:addElement( f4_local14 )
	local f4_local15 = LUI.UIText.new( {
		font = f4_local4.Font,
		alignment = LUI.Alignment.Center,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 10,
		left = 0,
		right = 0,
		height = f4_local5,
		color = Swatches.HUD.ScoreEnemy,
		alpha = 0.5
	} )
	f4_local15.id = "enemyScore_id"
	f4_local10:addElement( f4_local15 )
	f4_local7:addElement( HUDSpacer( false ) )
	local f4_local16 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur", {
		darker = true
	} )
	f4_local16:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		height = f4_local2,
		left = 0,
		right = 0
	} )
	f4_local16:animateToState( "default" )
	f4_local16.id = "roundStatusArea"
	f4_local7:addElement( f4_local16 )
	local f4_local17 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontTiny.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 4,
		height = CoD.TextSettings.TitleFontTiny.Height,
		left = 0,
		right = 0
	} )
	f4_local17.id = "roundStatus_id"
	f4_local17:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f4_local17:registerOmnvarHandler( "ui_current_round", f0_local2 )
	f4_local17:registerEventHandler( "update_round_status", f0_local2 )
	local f4_local18 = LUI.UITimer.new( 1500, "update_round_status" )
	f4_local18.id = "update_round_status"
	f4_local17:addElement( f4_local18 )
	f4_local16:addElement( f4_local17 )
	local f4_local19 = LUI.MenuBuilder.buildItems( {
		type = "timersHudDef"
	}, {} )
	f4_local19:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		right = 0,
		height = CoD.TextSettings.TitleFontSmallBold.Height
	} )
	f4_local19:animateToState( "default" )
	f4_local7:addElement( f4_local19 )
	if GameX.IsPracticeRound() then
		f4_local15:setText( HudGetPersonalBestStat( "kills" ) )
		f4_local13:addElement( LUI.UITimer.new( 500, "practice_round_kill_update" ) )
		f4_local13:registerEventHandler( "practice_round_kill_update", function ( element, event )
			element:setText( Game.GetPlayerKills() or "" )
		end )
	else
		f4_local13:setupUIBindText( "TeamScoreFriendly" )
		f4_local15:setupUIBindText( "TeamScoreEnemy" )
		local f4_local20 = LUI.UIElement.new()
		f4_local20.id = "scoreWatchFriendly"
		f4_local20.matchStatus = matchStatus
		f4_local20.friendlyScore = f4_local13
		f4_local20:setupUIIntWatch( "TeamScoreFriendly" )
		f4_local20:registerEventHandler( "int_watch_alert", f0_local1 )
		f4_local17:addElement( f4_local20 )
		local f4_local21 = LUI.UIElement.new()
		f4_local21.id = "scoreWatchEnemy"
		f4_local21.matchStatus = matchStatus
		f4_local21.friendlyScore = f4_local13
		f4_local21:setupUIIntWatch( "TeamScoreEnemy" )
		f4_local21:registerEventHandler( "int_watch_alert", f0_local1 )
	end
	return self
end )
LockTable( _M )
