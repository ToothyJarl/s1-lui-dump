local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.AARRankedPlaySummary = InheritFrom( LUI.UIElement )
AARRankedPlaySummaryGlobals = {
	DefaultProperties = {
		max_team_size = 4,
		ranked_play_width = 700,
		ranked_play_height = 500,
		player_matchup_height = 140,
		season_title_font = CoD.TextSettings.BodyFont,
		season_end_font = CoD.TextSettings.BodyFont24,
		season_title_color = Colors.white,
		season_end_color = Colors.white,
		matchup_title_font = CoD.TextSettings.BodyFont,
		matchup_fairness_font = CoD.TextSettings.BodyFont24,
		matchup_vs_font = CoD.TextSettings.BodyFont,
		matchup_title_color = Colors.white,
		matchup_fairness_color = Colors.white,
		matchup_vs_color = Colors.white,
		matchup_padding = 16,
		player_padding = 4,
		player_separation = 25,
		player_font = CoD.TextSettings.BodyFontSmall,
		player_division_size = 32,
		ally_color = Colors.white,
		enemy_color = Colors.white
	}
}
LUI.AARRankedPlaySummary.build = function ( menu, controller )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:setClass( LUI.AARRankedPlaySummary )
	self:PopulateMissingProps( controller )
	self:ValidateProps( controller )
	local f1_local1 = self.properties
	local f1_local2 = LUI.UIElement.new()
	f1_local2:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		top = AAR.Layout.NavTabBot + 12,
		width = f1_local1.ranked_play_width
	} )
	f1_local2:animateToState( "default" )
	self.contentRoot = f1_local2
	self:addElement( self.contentRoot )
	self:AddRankedPlaySummary()
	self:addElement( LUI.mp_menus.AARCommon.aar_shared_elems( nil, {
		navTabID = "aar_navigation_tab_ranked_id",
		aarType = controller.aarType
	} ) )
	self:Refresh()
	return self
end

LUI.AARRankedPlaySummary.PopulateMissingProps = function ( f2_arg0, f2_arg1 )
	if not f2_arg1 then
		f2_arg1 = {}
	end
	if not f2_arg0.properties then
		f2_arg0.properties = f2_arg1
	end
	for f2_local3, f2_local4 in pairs( AARRankedPlaySummaryGlobals.DefaultProperties ) do
		if f2_arg1[f2_local3] == nil then
			f2_arg1[f2_local3] = f2_local4
		end
	end
end

LUI.AARRankedPlaySummary.ValidateProps = function ( f3_arg0, f3_arg1 )
	if f3_arg1 then
		
	else
		
	end
end

LUI.AARRankedPlaySummary.AddRankedPlaySummary = function ( f4_arg0 )
	local f4_local0 = f4_arg0.properties
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = 0,
		top = 0,
		width = f4_local0.ranked_play_width,
		height = f4_local0.ranked_play_height
	} )
	self:animateToState( "default" )
	local f4_local2 = LUI.UIText.new()
	f4_local2:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 16,
		alignment = LUI.Alignment.Center,
		font = f4_local0.season_title_font.Font,
		height = f4_local0.season_title_font.Height
	} )
	f4_local2:animateToState( "default" )
	local f4_local3 = LUI.UIText.new()
	f4_local3:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 16 + f4_local0.season_title_font.Height,
		alignment = LUI.Alignment.Center,
		font = f4_local0.season_end_font.Font,
		height = f4_local0.season_end_font.Height
	} )
	f4_local3:animateToState( "default" )
	local f4_local4 = LUI.RankedPlayWidget.new( CoD.CreateState( 0, f4_local0.season_title_font.Height + f4_local0.season_end_font.Height + 300, 0, 0, CoD.AnchorTypes.TopLeftRight ) )
	local f4_local5 = LUI.UIText.new()
	f4_local5:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		bottom = -(20 + f4_local0.player_matchup_height + f4_local0.matchup_fairness_font.Height),
		alignment = LUI.Alignment.Center,
		font = f4_local0.matchup_title_font.Font,
		height = f4_local0.matchup_title_font.Height,
		color = f4_local0.matchup_title_color
	} )
	f4_local5:animateToState( "default" )
	local f4_local6 = LUI.UIText.new()
	f4_local6:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		bottom = -(20 + f4_local0.player_matchup_height),
		alignment = LUI.Alignment.Center,
		font = f4_local0.matchup_fairness_font.Font,
		height = f4_local0.matchup_fairness_font.Height,
		color = f4_local0.matchup_fairness_color
	} )
	f4_local6:animateToState( "default" )
	local f4_local7 = LUI.UIElement.new()
	f4_local7:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		bottom = -16,
		height = f4_local0.player_matchup_height
	} )
	f4_local7:animateToState( "default" )
	local f4_local8 = LUI.UIText.new()
	f4_local8:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 16 + f4_local0.season_title_font.Height,
		alignment = LUI.Alignment.Center,
		font = f4_local0.matchup_vs_font.Font,
		height = f4_local0.matchup_vs_font.Height,
		align = LUI.Alignment.Middle,
		color = f4_local0.matchup_vs_color
	} )
	f4_local8:setText( Engine.Localize( "@LUA_MENU_VERSUS" ) )
	f4_local8:animateToState( "default" )
	local f4_local9 = {}
	for f4_local10 = 1, f4_local0.max_team_size, 1 do
		f4_local9[#f4_local9 + 1] = f4_arg0:CreatePlayerRow( Teams.allies, f4_local10 )
	end
	local f4_local10 = {}
	for f4_local11 = 1, f4_local0.max_team_size, 1 do
		f4_local10[#f4_local10 + 1] = f4_arg0:CreatePlayerRow( Teams.axis, f4_local11 )
	end
	f4_arg0.rankedPlayContainer = self
	f4_arg0.seasonTitle = f4_local2
	f4_arg0.seasonEnd = f4_local3
	f4_arg0.matchupTitle = f4_local5
	f4_arg0.matchupFairness = f4_local6
	f4_arg0.rankedPlayWidget = f4_local4
	f4_arg0.allies = f4_local9
	f4_arg0.axis = f4_local10
	f4_local7:addElement( f4_local8 )
	for f4_local11 = 1, #f4_arg0.allies, 1 do
		f4_local7:addElement( f4_arg0.allies[f4_local11] )
	end
	for f4_local11 = 1, #f4_arg0.axis, 1 do
		f4_local7:addElement( f4_arg0.axis[f4_local11] )
	end
	self:addElement( f4_arg0.seasonTitle )
	self:addElement( f4_arg0.seasonEnd )
	self:addElement( f4_arg0.rankedPlayWidget )
	self:addElement( f4_arg0.matchupTitle )
	self:addElement( f4_arg0.matchupFairness )
	self:addElement( f4_local7 )
	f4_arg0.contentRoot:addElement( f4_arg0.rankedPlayContainer )
end

LUI.AARRankedPlaySummary.CreatePlayerRow = function ( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = f5_arg0.properties
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		top = (f5_arg2 - 1) * (f5_local0.player_division_size + f5_local0.player_padding),
		height = f5_local0.player_division_size,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	local f5_local2 = LUI.UIText.new()
	local f5_local3 = LUI.UIImage.new()
	f5_local3:registerAnimationState( "visible", {
		alpha = 1
	} )
	if f5_arg1 == Teams.allies then
		f5_local2:registerAnimationState( "default", {
			leftAnchor = true,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = false,
			right = -(f5_local0.player_separation + f5_local0.player_division_size + 4),
			font = f5_local0.player_font.Font,
			height = f5_local0.player_font.Height,
			alignment = LUI.Alignment.Right,
			color = f5_local0.ally_color
		} )
		f5_local3:registerAnimationState( "default", {
			leftAnchor = false,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = false,
			right = -f5_local0.player_separation,
			width = f5_local0.player_division_size,
			height = f5_local0.player_division_size,
			alpha = 0
		} )
	elseif f5_arg1 == Teams.axis then
		f5_local2:registerAnimationState( "default", {
			leftAnchor = true,
			topAnchor = false,
			rightAnchor = true,
			bottomAnchor = false,
			left = f5_local0.player_separation + f5_local0.player_division_size + 4,
			font = f5_local0.player_font.Font,
			height = f5_local0.player_font.Height,
			alignment = LUI.Alignment.Left,
			color = f5_local0.enemy_color
		} )
		f5_local3:registerAnimationState( "default", {
			leftAnchor = true,
			topAnchor = false,
			rightAnchor = false,
			bottomAnchor = false,
			left = f5_local0.player_separation,
			width = f5_local0.player_division_size,
			height = f5_local0.player_division_size,
			alpha = 0
		} )
	end
	f5_local2:animateToState( "default" )
	f5_local3:animateToState( "default" )
	self.gamertag = f5_local2
	self.divisionIcon = f5_local3
	self:addElement( f5_local2 )
	self:addElement( f5_local3 )
	return self
end

LUI.AARRankedPlaySummary.Refresh = function ( f6_arg0 )
	local f6_local0 = AAR.GetScopedData()
	local f6_local1 = f6_local0.controller
	if f6_local1 then
		f6_arg0.seasonTitle:setText( RankedPlay.GetCurrentSeason( f6_local1 ) )
		f6_arg0.seasonEnd:setText( RankedPlay.GetSeasonEndDate( f6_local1 ) )
		f6_arg0.matchupTitle:setText( AAR.GetMatchTeamSuccessString( f6_local1 ) )
		f6_arg0.matchupFairness:setText( RankedPlay.GetMatchBalanceString( f6_local1 ) )
		local f6_local2 = AAR.GetMatchPlayers( f6_local1 )
		local f6_local3 = 1
		local f6_local4 = 1
		for f6_local5 = 1, #f6_local2, 1 do
			local f6_local8 = f6_local2[f6_local5]
			local f6_local9 = nil
			if f6_local8.team == "allies" then
				f6_local9 = f6_arg0.allies[f6_local3]
				f6_local3 = f6_local3 + 1
			elseif f6_local8.team == "axis" then
				f6_local9 = f6_arg0.axis[f6_local4]
				f6_local4 = f6_local4 + 1
			end
			if f6_local9 and f6_local8.gamertag then
				f6_local9.gamertag:setText( f6_local8.gamertag )
				if f6_local8.division then
					f6_local9.divisionIcon:setImage( RankedPlay.GetDivisionIcon( f6_local8.division ) )
					f6_local9.divisionIcon:animateToState( "visible" )
				else
					f6_local9.divisionIcon:animateToState( "hidden" )
				end
				f6_local9:animateToState( "visible" )
			end
		end
	end
end

LUI.MenuBuilder.registerType( "AARRankedPlaySummary", LUI.AARRankedPlaySummary.build )
LockTable( _M )
