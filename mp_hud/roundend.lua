local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
summaryY = -250
contentY = -125
contentYFFA = -110
splitscreenOffset = 100
compactSplitscreenOffset = 30
teamWidth = 160
teamOffsetFromCenter = 90
teamEmblems = {
	myTeam = {
		[Teams.allies] = "s1_ui_icon_logo_sentinel",
		[Teams.axis] = "s1_ui_icon_logo_atlas"
	},
	otherTeam = {
		[Teams.allies] = "s1_ui_icon_logo_sentinel",
		[Teams.axis] = "s1_ui_icon_logo_atlas"
	}
}
defaultScale = 0
splitScreenWithClockScale = -0.2
titleStrings = {
	"MP_DRAW",
	"MP_ROUND_DRAW",
	"MP_ROUND_WIN",
	"MP_ROUND_LOSS",
	"MP_VICTORY",
	"MP_DEFEAT",
	"MP_HALFTIME",
	"MP_OVERTIME",
	"MP_ROUNDEND",
	"MP_INTERMISSION",
	"MP_SWITCHING_SIDES",
	"MP_MATCH_BONUS_IS",
	"MP_MATCH_TIE",
	"MP_GAME_END",
	"SPLASHES_BLANK"
}
reasonStrings = {
	"MP_SCORE_LIMIT_REACHED",
	"MP_TIME_LIMIT_REACHED",
	"MP_PLAYERS_FORFEITED",
	"MP_TARGET_DESTROYED",
	"MP_BOMB_DEFUSED",
	"MP_SENTINEL_ELIMINATED",
	"MP_ATLAS_ELIMINATED",
	"MP_SENTINEL_FORFEITED",
	"MP_ATLAS_FORFEITED",
	"MP_ENEMIES_ELIMINATED",
	"MP_MATCH_TIE",
	"GAME_OBJECTIVECOMPLETED",
	"GAME_OBJECTIVEFAILED",
	"MP_SWITCHING_SIDES",
	"MP_ROUND_LIMIT_REACHED",
	"MP_ENDED_GAME",
	"MP_HOST_ENDED_GAME",
	"HORDE_SURVIVORS_ELIMINATED",
	"HORDE_ZOMBIES_COMPLETED",
	"HORDE_ZOMBIES_EXTRACTION_FAILED",
	"MP_SURVIVORS_ELIMINATED",
	"MP_INFECTED_ELIMINATED",
	"MP_SURVIVORS_FORFEITED",
	"MP_INFECTED_FORFEITED"
}
f0_local0 = function ()
	if not GameX.gameModeIsFFA() and Engine.UsingSplitscreenUpscaling() and Game.GetOmnvar( "ui_round_end_stopwatch" ) > 0 then
		return true
	else
		return false
	end
end

f0_local1 = function ()
	if f0_local0() then
		return splitScreenWithClockScale
	else
		return defaultScale
	end
end

f0_local2 = function ()
	if Engine.UsingSplitscreenUpscaling() then
		if f0_local0() then
			return compactSplitscreenOffset
		else
			return splitscreenOffset
		end
	else
		return 0
	end
end

function summary()
	local f4_local0 = Game.GetOmnvar( "ui_round_end_title" )
	local f4_local1 = Game.GetOmnvar( "ui_round_end_reason" )
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = summaryY + f0_local2(),
		height = 0,
		left = 0,
		right = 0
	} )
	self.id = "summary"
	if f4_local1 > 0 then
		local f4_local3 = Engine.Localize( reasonStrings[f4_local1] )
		local f4_local4 = LUI.UIText.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			top = 0,
			right = 0,
			height = 24,
			alignment = LUI.Alignment.Center,
			font = CoD.TextSettings.TitleFontMedium.Font,
			color = Swatches.RoundEnd.Reason
		} )
		f4_local4.id = "reasonText"
		f4_local4:setText( f4_local3 )
		self:addElement( f4_local4 )
	end
	if f4_local0 > 0 then
		local f4_local3 = Engine.Localize( titleStrings[f4_local0] )
		local f4_local4 = LUI.UIText.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			top = 24,
			right = 0,
			height = 40,
			alignment = LUI.Alignment.Center,
			font = CoD.TextSettings.TitleFont.Font
		} )
		f4_local4.id = "titleText"
		f4_local4:setTextStyle( CoD.TextStyle.ForceUpperCase )
		f4_local4:setText( f4_local3 )
		self:addElement( f4_local4 )
	end
	local f4_local3 = Game.GetOmnvar( "ui_round_end_match_bonus" )
	if f4_local3 and f4_local3 > 0 then
		local f4_local4 = LUI.UIText.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			top = 60,
			right = 0,
			height = 24,
			color = Swatches.RoundEnd.MatchBonus,
			alignment = LUI.Alignment.Center,
			glow = LUI.GlowState.Orange,
			font = CoD.TextSettings.TitleFontMedium.Font
		} )
		f4_local4.id = "matchBonusTitle"
		f4_local4:setText( Engine.Localize( "LUA_MENU_MATCH_BONUS", f4_local3 ) )
		self:addElement( f4_local4 )
	end
	return self
end

function teamDetails( f5_arg0 )
	local f5_local0 = assert
	local f5_local1
	if f5_arg0 ~= Teams.allies and f5_arg0 ~= Teams.axis then
		f5_local1 = false
	else
		f5_local1 = true
	end
	f5_local0( f5_local1 )
	f5_local0 = Engine.GetDvarString( "ui_gametype" )
	f5_local1 = MLG.IsMLGSpectator() and Teams.allies or Game.GetPlayerTeam()
	local f5_local2 = f5_arg0 == f5_local1
	local f5_local3 = Swatches.RoundEnd.OtherTeam
	local f5_local4 = -20
	local f5_local5 = -3
	local f5_local6 = nil
	if f5_local0 == "infect" then
		if f5_arg0 == Teams.allies then
			local f5_local7 = "MPUI_ROGUES"
		end
		f5_local6 = f5_local7 or "MPUI_MERCS"
	else
		if f5_arg0 == Teams.allies then
			local f5_local8 = "LUA_MENU_ALLIES"
		end
		f5_local6 = f5_local8 or "LUA_MENU_AXIS"
	end
	local f5_local9 = Game.GetOmnvar( "ui_round_end_friendly_score" )
	if f5_arg0 ~= f5_local1 then
		f5_local9 = Game.GetOmnvar( "ui_round_end_enemy_score" )
	end
	assert( f5_local9 )
	local self = LUI.UIElement.new()
	self.id = "teamDetails_" .. f5_arg0
	local f5_local11 = teamEmblems.otherTeam
	if f5_local2 and not MLG.IsMLGSpectator() then
		f5_local11 = teamEmblems.myTeam
	end
	local f5_local12 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		left = -teamWidth / 2,
		width = teamWidth,
		height = teamWidth,
		material = RegisterMaterial( f5_local11[f5_arg0] )
	} )
	f5_local12.id = "emblem"
	if GameX.GetGameMode() ~= "horde" then
		self:addElement( f5_local12 )
	end
	local f5_local13 = CoD.TextSettings.TitleFontSmall
	local f5_local14 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = teamWidth + f5_local4,
		right = 0,
		height = f5_local13.Height,
		alignment = LUI.Alignment.Center,
		font = f5_local13.Font
	} )
	f5_local14.id = "teamName"
	f5_local14:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f5_local14:setText( Engine.Localize( f5_local6 ) )
	if GameX.GetGameMode() ~= "horde" then
		self:addElement( f5_local14 )
	end
	local f5_local15 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = teamWidth + f5_local4 + f5_local13.Height + f5_local5,
		right = 0,
		height = 50,
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.HudDigitsFontMedium.Font
	} )
	f5_local15.id = "teamScore"
	f5_local15:setText( f5_local9 )
	if GameX.GetGameMode() ~= "horde" then
		self:addElement( f5_local15 )
	end
	return self
end

function roundEndFFA()
	local f6_local0 = Game.GetPlayerClientnum()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "roundEndFFA"
	local f6_local2 = LUI.UIVerticalList.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = contentYFFA + f0_local2(),
		height = 0,
		left = 0,
		right = 0,
		spacing = -5
	} )
	f6_local2.id = "vlist"
	self:addElement( f6_local2 )
	local f6_local3 = {
		"LUA_MP_COMMON_ROUND_END_1ST",
		"LUA_MP_COMMON_ROUND_END_2ND",
		"LUA_MP_COMMON_ROUND_END_3RD"
	}
	for f6_local4 = 1, #f6_local3, 1 do
		local f6_local7 = Game.GetPlayerScoreInfoAtRank( Teams.free, f6_local4 )
		if f6_local7 and f6_local7.name then
			local f6_local8 = f6_local0 == f6_local7.client
			local f6_local9 = CoD.TextSettings.TitleFont50
			local f6_local10
			if f6_local4 == 1 then
				f6_local10 = 36
				if not f6_local10 then
				
				else
					local f6_local11
					if f6_local4 == 1 then
						f6_local11 = f6_local8
					else
						f6_local11 = false
					end
					local f6_local12
					if f6_local11 then
						f6_local12 = Swatches.RoundEnd.FFAMeWinning
						if not f6_local12 then
						
						else
							local f6_local13 = LUI.UIText.new( {
								font = f6_local9.Font,
								alignment = LUI.Alignment.Center,
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								top = 0,
								right = 0,
								height = f6_local10,
								color = f6_local12
							} )
							f6_local13.id = "rank_" .. f6_local4
							f6_local13:setText( Engine.Localize( f6_local3[f6_local4] ) )
							f6_local2:addElement( f6_local13 )
							local f6_local14 = LUI.UIText.new( {
								font = f6_local9.Font,
								alignment = LUI.Alignment.Center,
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								top = 0,
								right = 0,
								height = f6_local10,
								color = f6_local12
							} )
							f6_local14.id = "player_" .. f6_local4
							f6_local14:setText( f6_local7.name )
							f6_local2:addElement( f6_local14 )
							local f6_local15 = LUI.UIElement.new( {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 25,
								left = 0,
								right = 0
							} )
							f6_local15.id = "spacer_" .. f6_local4
							f6_local2:addElement( f6_local15 )
						end
					end
					f6_local12 = Swatches.RoundEnd.FFAPlayer
				end
			end
			f6_local10 = 28
		end
	end
	return self
end

function roundEndTeamBased()
	local f7_local0 = Game.GetPlayerTeam()
	if f7_local0 ~= Teams.allies and f7_local0 ~= Teams.axis then
		f7_local0 = Teams.allies
	end
	local f7_local1
	if f7_local0 == Teams.allies then
		f7_local1 = Teams.axis
		if not f7_local1 then
		
		else
			local self = LUI.UIElement.new( {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			} )
			self.id = "roundEndTeamBased"
			local f7_local3 = contentY + f0_local2()
			local f7_local4 = teamDetails( f7_local0 )
			f7_local4:registerAnimationState( "default", {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				top = f7_local3,
				height = 0,
				left = -teamOffsetFromCenter,
				width = 0
			} )
			f7_local4:animateToState( "default" )
			self:addElement( f7_local4 )
			local f7_local5 = teamDetails( f7_local1 )
			f7_local5:registerAnimationState( "default", {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				top = f7_local3,
				height = 0,
				left = teamOffsetFromCenter,
				width = 0,
				alpha = 0.25
			} )
			f7_local5:animateToState( "default" )
			self:addElement( f7_local5 )
			if Game.GetOmnvar( "ui_round_end_stopwatch" ) > 0 then
				local f7_local6 = LUI.UIVerticalList.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					top = f7_local3 + 250,
					height = CoD.TextSettings.TitleFontBold.Height + CoD.TextSettings.TitleFontSmall.Height,
					left = -150,
					width = 300
				} )
				local f7_local7 = LUI.UIText.new( {
					font = CoD.TextSettings.TitleFontSmall.Font,
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					height = CoD.TextSettings.TitleFontSmall.Height,
					left = 0,
					right = 0
				} )
				f7_local7:setText( Engine.Localize( "LUA_MP_COMMON_TIME_TO_BEAT_CAPS" ) )
				f7_local6:addElement( f7_local7 )
				local f7_local8 = LUI.UIText.new( {
					font = CoD.TextSettings.TitleFontBold.Font,
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					height = CoD.TextSettings.TitleFontBold.Height,
					left = 0,
					right = 0
				} )
				f7_local8:setText( FormatTimeMinutesSeconds( Game.GetOmnvar( "ui_round_end_stopwatch" ) ) )
				f7_local6:addElement( f7_local8 )
				self:addElement( f7_local6 )
			end
			return self
		end
	end
	f7_local1 = Teams.allies
end

function roundEnd()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "roundEnd"
	local f8_local1 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		color = Colors.black,
		alpha = 0.5
	} )
	f8_local1.id = "darken"
	self:addElement( f8_local1 )
	local f8_local2 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		scale = f0_local1()
	} )
	f8_local2.id = "scaledElements"
	self:addElement( f8_local2 )
	f8_local2:addElement( summary() )
	if GameX.gameModeIsFFA() then
		f8_local2:addElement( roundEndFFA() )
	else
		f8_local2:addElement( roundEndTeamBased() )
	end
	return self
end

LUI.MenuBuilder.registerType( "roundEnd", roundEnd )
LUI.FlowManager.RegisterStackPushBehaviour( "roundEnd", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "roundEnd", PersistentBackground.StackFunc( PersistentBackground.Variants.OptionsBackground ) )
LockTable( _M )
