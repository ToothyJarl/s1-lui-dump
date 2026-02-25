local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function IsPostGame()
	return Engine.GetDvarString( "ui_game_state" ) == "postgame"
end

function GetTeamAndRank( f2_arg0 )
	assert( f2_arg0 and f2_arg0 >= 0 )
	local f2_local0 = nil
	local f2_local1 = GameX.GetGameMode()
	local f2_local2 = nil
	local f2_local3 = Game.GetPlayerTeam( f2_arg0 )
	local f2_local4 = Game.GetNumPlayersOnTeam( f2_local3 )
	for f2_local5 = 1, f2_local4, 1 do
		f2_local0 = GameX.GetPlayerScoreInfoAtRankForGameMode( f2_local3, f2_local5, f2_local1 )
		if f2_local0.client == f2_arg0 then
			f2_local2 = f2_local5
		end
	end
	return f2_local3, f2_local2
end

function CycleClientNums( f3_arg0, f3_arg1 )
	assert( f3_arg0 and f3_arg0 >= 0 )
	assert( math.abs( f3_arg1 ) == 1 )
	local f3_local0 = nil
	local f3_local1 = GameX.GetGameMode()
	local f3_local2, f3_local3 = GetTeamAndRank( f3_arg0 )
	assert( f3_local2 )
	assert( f3_local3 )
	repeat
		f3_local2, f3_local3 = SanitizeTeamAndRank( f3_local2, f3_local3 + f3_arg1 )
		f3_local0 = GameX.GetPlayerScoreInfoAtRankForGameMode( f3_local2, f3_local3, f3_local1 )
		if not f3_local0.isDead then
			
		else
			
		end
		return f3_local0.client
	until f3_local0.client == f3_arg0
end

Views = {
	FirstPerson = 1,
	ThirdPerson = 2,
	Free = 3,
	Max = 3
}
MLG.Views = Views
currentView = Views.Free
MLG.GetCurrentView = function ()
	return currentView
end

MLG.StartFollow = function ()
	if knownState.userPreferences.clientNum and knownState.userPreferences.clientNum >= 0 then
		MLG.FollowClientnum( knownState.userPreferences.clientNum )
	else
		MLG.FollowNext()
		MLG.FollowPrev()
	end
end

function ChangeView( f6_arg0, f6_arg1 )
	assert( f6_arg0.mlgHUD )
	local f6_local0 = currentView
	if f6_arg1 then
		currentView = f6_arg1
	else
		if mapZoomMode == MapZoomModes.FullScreen then
			return 
		end
		currentView = 1 + currentView % Views.Max
	end
	knownState.userPreferences.view = currentView
	if currentView == Views.FirstPerson then
		MLG.SetThirdPerson( false )
	elseif currentView == Views.ThirdPerson then
		MLG.SetThirdPerson( true )
	elseif currentView == Views.Free then
		MLG.StopFollow()
		if f6_local0 ~= currentView then
			Engine.NotifyServer( "mlg_view_change", currentView )
		end
	end
	if f6_local0 == Views.Free and currentView ~= Views.Free then
		MLG.StartFollow()
	end
	if currentView == Views.Free then
		f6_arg0:dispatchEventToRoot( {
			name = "cod_caster_view_free",
			immediate = true
		} )
	else
		f6_arg0:dispatchEventToRoot( {
			name = "cod_caster_view_player",
			immediate = true
		} )
	end
	f6_arg0.mlgHUD:processEvent( {
		name = "view_change"
	} )
	f6_arg0.mlgHUD.hudContainer.hud:processEvent( {
		name = "view_change"
	} )
	f6_arg0.mlgHUD:processEvent( {
		name = "update_mlg_hud_visibility"
	} )
end

function FollowPrev( f7_arg0, f7_arg1 )
	if mapZoomMode == MapZoomModes.FullScreen then
		return 
	end
	local f7_local0 = MLG.GetFollowedClientNum()
	if f7_local0 then
		local f7_local1 = CycleClientNums( f7_local0, -1 )
		if f7_local1 then
			MLG.FollowClientnum( f7_local1 )
		else
			MLG.FollowPrev()
		end
	else
		MLG.FollowPrev()
	end
	if currentView == Views.Free then
		ChangeView( f7_arg0, Views.FirstPerson )
	end
end

function FollowNext( f8_arg0, f8_arg1 )
	if mapZoomMode == MapZoomModes.FullScreen then
		return 
	end
	local f8_local0 = MLG.GetFollowedClientNum()
	if f8_local0 then
		local f8_local1 = CycleClientNums( f8_local0, 1 )
		if f8_local1 then
			MLG.FollowClientnum( f8_local1 )
		else
			MLG.FollowNext()
		end
	else
		MLG.FollowNext()
	end
	if currentView == Views.Free then
		ChangeView( f8_arg0, Views.FirstPerson )
	end
end

function FollowSelectedPlayer( f9_arg0, f9_arg1 )
	local f9_local0 = f9_arg0.mlgHUD.currentPlayerFocus
	if scoreMode ~= ScoreModes.Small or not f9_arg0.mlgHUD.hudContainer.hud:isScoreboardOpen() or not f9_local0 then
		return 
	end
	local f9_local1 = GameX.GetPlayerScoreInfoAtRankForGameMode( f9_local0.team, f9_local0.rank, GameX.GetGameMode() )
	MLG.FollowClientnum( f9_local1.client )
	if currentView == Views.Free then
		ChangeView( f9_arg0, Views.FirstPerson )
	end
end

ScoreModes = {
	Small = 2,
	Large = 3
}
scoreMode = ScoreModes.Small
function ToggleSmallScoreboard( f10_arg0 )
	if scoreMode == ScoreModes.Small and f10_arg0.mlgHUD.hudContainer.hud:isScoreboardOpen() then
		ClearScoreboard( f10_arg0 )
	else
		SetScoreMode( f10_arg0, ScoreModes.Small )
	end
end

function ToggleLargeScoreboard( f11_arg0 )
	if scoreMode == ScoreModes.Large and f11_arg0.mlgHUD.hudContainer.hud:isScoreboardOpen() then
		ClearScoreboard( f11_arg0 )
	else
		SetScoreMode( f11_arg0, ScoreModes.Large )
	end
end

function UpdateScoreboardFocus( f12_arg0 )
	assert( f12_arg0.mlgHUD )
	assert( f12_arg0.mlgHUD.hudContainer )
	assert( f12_arg0.mlgHUD.hudContainer.hud )
	local f12_local0, f12_local1, f12_local2 = nil
	if scoreMode == ScoreModes.Small and f12_arg0.mlgHUD.hudContainer.hud:isScoreboardOpen() then
		f12_local0 = MLG.GetFollowedClientNum()
		if f12_local0 then
			f12_local1, f12_local2 = GetTeamAndRank( f12_local0 )
		else
			if GameX.gameModeIsFFA() then
				local f12_local3 = Teams.free
			end
			f12_local1 = f12_local3 or Teams.allies
			f12_local2 = 1
			local f12_local4 = GameX.GetPlayerScoreInfoAtRankForGameMode( f12_local1, f12_local2, GameX.GetGameMode() )
			if f12_local1 == Teams.allies and not f12_local4 then
				f12_local4 = GameX.GetPlayerScoreInfoAtRankForGameMode( Teams.axis, f12_local2, GameX.GetGameMode() )
			end
			if f12_local4 then
				f12_local0 = f12_local4.client
			end
		end
	end
	if f12_local0 and f12_local1 and f12_local2 then
		f12_arg0.mlgHUD.currentPlayerFocus = {
			team = f12_local1,
			rank = f12_local2
		}
		f12_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "hilite_scoreboard_row",
			team = f12_local1,
			rank = f12_local2
		} )
		MLG.HighlightClientNum( f12_local0 )
	else
		f12_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "hilite_scoreboard_row"
		} )
		f12_arg0.mlgHUD.currentPlayerFocus = nil
		MLG.HighlightClientNum( -1 )
	end
end

function ClearScoreboard( f13_arg0 )
	assert( f13_arg0.mlgHUD )
	assert( f13_arg0.mlgHUD.hudContainer )
	assert( f13_arg0.mlgHUD.hudContainer.hud )
	f13_arg0.mlgHUD.hudContainer.hud:processEvent( {
		name = "close_scoreboard"
	} )
	UpdateScoreboardFocus( f13_arg0 )
	knownState.userPreferences.scoreMode = 1
	f13_arg0.mlgHUD:processEvent( {
		name = "update_mlg_hud_visibility"
	} )
	f13_arg0.mlgHUD:processEvent( {
		name = "scoreboard_state_change"
	} )
end

function SetScoreMode( f14_arg0, f14_arg1 )
	assert( f14_arg0.mlgHUD )
	assert( f14_arg0.mlgHUD.hudContainer )
	assert( f14_arg0.mlgHUD.hudContainer.hud )
	scoreMode = f14_arg1
	if f14_arg1 == ScoreModes.Large then
		f14_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "close_scoreboard",
			immediate = true
		} )
		f14_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "open_scoreboard",
			showLargeScoreboard = true
		} )
		UpdateScoreboardFocus( f14_arg0 )
	elseif f14_arg1 == ScoreModes.Small then
		f14_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "close_scoreboard",
			immediate = true
		} )
		f14_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "open_scoreboard"
		} )
		UpdateScoreboardFocus( f14_arg0 )
	end
	knownState.userPreferences.scoreMode = scoreMode
	f14_arg0.mlgHUD:processEvent( {
		name = "update_mlg_hud_visibility"
	} )
	f14_arg0.mlgHUD:processEvent( {
		name = "scoreboard_state_change"
	} )
end

function MoveScoreboardCursor( f15_arg0, f15_arg1 )
	if not f15_arg0.mlgHUD.currentPlayerFocus then
		UpdateScoreboardFocus( f15_arg0 )
	end
	local f15_local0 = f15_arg0.mlgHUD.currentPlayerFocus
	if f15_local0 then
		f15_local0.rank = f15_local0.rank + f15_arg1
		f15_local0.team, f15_local0.rank = SanitizeTeamAndRank( f15_local0.team, f15_local0.rank )
		f15_arg0.mlgHUD.hudContainer.hud:processEvent( {
			name = "hilite_scoreboard_row",
			team = f15_local0.team,
			rank = f15_local0.rank
		} )
		local f15_local1 = GameX.GetPlayerScoreInfoAtRankForGameMode( f15_local0.team, f15_local0.rank, GameX.GetGameMode() )
		MLG.HighlightClientNum( f15_local1.client )
	end
end

function AddGameModeInfoCTF( f16_arg0 )
	local f16_local0 = CoD.TextSettings.TitleFontTinyBold
	local f16_local1 = function ( f17_arg0, f17_arg1 )
		local f17_local0 = ""
		if f17_arg1 > 0 then
			local f17_local1 = Game.GetPlayerScoreInfo( f17_arg1 )
			if f17_local1 then
				f17_local0 = f17_local0 .. " " .. f17_local1.name
			end
		end
		f17_arg0:setText( f17_local0 )
	end
	
	local f16_local2 = function ( f18_arg0, f18_arg1 )
		local f18_local0 = function ( f19_arg0, f19_arg1 )
			local f19_local0 = ""
			local f19_local1 = ""
			if f19_arg1 == 0 then
				f19_local1 = "waypoint_esports_ctf_flag"
			elseif f19_arg1 < 0 then
				f19_local1 = "waypoint_esports_ctf_dropped"
			else
				f19_local1 = "waypoint_esports_ctf_taken"
			end
			if f18_arg1 then
				f19_local1 = f19_local1 .. "_red"
			else
				f19_local1 = f19_local1 .. "_blue"
			end
			if f19_arg0.current ~= f19_local1 then
				f19_arg0:setImage( RegisterMaterial( f19_local1 ) )
				f19_arg0.current = f19_local1
			end
		end
		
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
		self.id = "flagInfo_" .. f18_arg0
		local f18_local2, f18_local3 = nil
		if f18_arg1 then
			f18_local2 = -40
			f18_local3 = 0
		else
			f18_local2 = 0
			f18_local3 = 40
		end
		local f18_local4 = LUI.UIImage.new
		local f18_local5 = {}
		local f18_local6
		if f18_arg1 then
			f18_local6 = RegisterMaterial( "waypoint_esports_ctf_flag_red" )
			if not f18_local6 then
			
			else
				f18_local5.material = f18_local6
				f18_local5.topAnchor = false
				f18_local5.bottomAnchor = false
				f18_local5.leftAnchor = not f18_arg1
				f18_local5.rightAnchor = f18_arg1
				f18_local5.top = -20
				f18_local5.bottom = 20
				f18_local5.left = f18_local2
				f18_local5.right = f18_local3
				f18_local4 = f18_local4( f18_local5 )
				f18_local4.id = "flagIcon"
				f18_local4:registerOmnvarHandler( f18_arg0, function ( f20_arg0, f20_arg1 )
					f18_local0( f20_arg0, f20_arg1.value )
				end )
				f18_local5 = LUI.UICountdown.new()
				f18_local5.id = "flagTimer"
				local f18_local7 = f18_local5
				f18_local6 = f18_local5.registerAnimationState
				local f18_local8 = "default"
				local f18_local9 = {}
				local f18_local10
				if f18_arg1 then
					f18_local10 = LUI.HorizontalAlignment.Right
					if not f18_local10 then
					
					else
						f18_local9.alignment = f18_local10
						f18_local9.font = f16_local0.Font
						f18_local9.topAnchor = false
						f18_local9.bottomAnchor = false
						f18_local9.leftAnchor = true
						f18_local9.rightAnchor = true
						f18_local9.top = -1 - f16_local0.Height / 2
						f18_local9.height = f16_local0.Height
						f18_local9.left = 45
						f18_local9.right = -45
						f18_local9.color = Colors.primary_text_color
						f18_local9.alpha = 0
						f18_local6( f18_local7, f18_local8, f18_local9 )
						f18_local5:registerAnimationState( "hidden", {
							alpha = 0
						} )
						f18_local5:registerAnimationState( "visible", {
							alpha = 1
						} )
						f18_local5:animateToState( "default" )
						f18_local5:registerOmnvarHandler( f18_arg0, function ( f21_arg0, f21_arg1 )
							local f21_local0 = Game.GetOmnvar( f18_arg0 )
							if f21_local0 < 0 then
								f21_arg0:setEndTime( Game.GetTime() - f21_local0 * 1000 )
								f21_arg0:animateToState( "visible", 0 )
							else
								f21_arg0:setEndTime( 0 )
								f21_arg0:animateToState( "hidden", 0 )
							end
						end )
						f18_local7 = LUI.UIText.new
						f18_local8 = {
							font = f16_local0.Font
						}
						if f18_arg1 then
							f18_local9 = LUI.HorizontalAlignment.Right
							if not f18_local9 then
							
							else
								f18_local8.alignment = f18_local9
								f18_local8.topAnchor = false
								f18_local8.bottomAnchor = false
								f18_local8.leftAnchor = true
								f18_local8.rightAnchor = true
								f18_local8.top = -1 - f16_local0.Height / 2
								f18_local8.height = f16_local0.Height
								f18_local8.left = 45
								f18_local8.right = -45
								f18_local7 = f18_local7( f18_local8 )
								f18_local7.id = "flagStatus"
								f18_local7:registerOmnvarHandler( f18_arg0, function ( f22_arg0, f22_arg1 )
									f16_local1( f22_arg0, f22_arg1.value )
								end )
								f16_local1( f18_local7, Game.GetOmnvar( f18_arg0 ) )
								f18_local0( f18_local4, Game.GetOmnvar( f18_arg0 ) )
								self:addElement( f18_local4 )
								self:addElement( f18_local5 )
								self:addElement( f18_local7 )
								return self
							end
						end
						f18_local9 = LUI.HorizontalAlignment.Left
					end
				end
				f18_local10 = LUI.HorizontalAlignment.Left
			end
		end
		f18_local6 = RegisterMaterial( "waypoint_esports_ctf_flag_blue" )
	end
	
	local f16_local3 = f16_local2( "ui_mlg_game_mode_status_1", false )
	local f16_local4 = f16_local2( "ui_mlg_game_mode_status_2", true )
	f16_arg0:addElement( f16_local3 )
	f16_arg0:addElement( f16_local4 )
end

function AddGameModeInfoDOM( f23_arg0 )
	local f23_local0 = function ( f24_arg0 )
		local self = LUI.UIText.new( {
			alignment = LUI.Alignment.Left,
			font = CoD.TextSettings.SmallFont.Font,
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			top = 0,
			right = 20,
			height = CoD.TextSettings.SmallFont.Height
		} )
		self.id = "domPoint_" .. f24_arg0
		self:setText( f24_arg0 )
		return self
	end
	
	local f23_local1 = function ( menu, controller )
		local self = LUI.UIHorizontalList.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			alignment = controller
		} )
		self.id = "domPoints_" .. menu
		local f25_local1 = function ( f26_arg0 )
			f26_arg0:closeChildren()
			if menu == Game.GetOmnvar( "ui_mlg_game_mode_status_1" ) then
				f26_arg0:addElement( f23_local0( "A" ) )
			end
			if menu == Game.GetOmnvar( "ui_mlg_game_mode_status_2" ) then
				f26_arg0:addElement( f23_local0( "B" ) )
			end
			if menu == Game.GetOmnvar( "ui_mlg_game_mode_status_3" ) then
				f26_arg0:addElement( f23_local0( "C" ) )
			end
		end
		
		f25_local1( self )
		self:registerOmnvarHandler( "ui_mlg_game_mode_status_1", f25_local1 )
		self:registerOmnvarHandler( "ui_mlg_game_mode_status_2", f25_local1 )
		self:registerOmnvarHandler( "ui_mlg_game_mode_status_3", f25_local1 )
		return self
	end
	
	f23_arg0:addElement( f23_local1( -1, LUI.HorizontalAlignment.Left ) )
	f23_arg0:addElement( f23_local1( 0, LUI.HorizontalAlignment.Center ) )
	f23_arg0:addElement( f23_local1( 1, LUI.HorizontalAlignment.Right ) )
end

function AddGameModeInfoHP( f27_arg0 )
	local f27_local0 = CoD.TextSettings.TitleFontTinyBold
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 5,
		right = -5
	} )
	self.id = "hp_info"
	f27_arg0:addElement( self )
	local f27_local2 = function ( f28_arg0, f28_arg1 )
		local f28_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
		local f28_local1 = Game.GetOmnvar( "ui_mlg_game_mode_status_2" )
		if f28_local0 == 0 then
			if f28_local1 == 0 then
				f28_arg0:animateToState( "default" )
			else
				f28_arg0:animateToState( "atlas" )
			end
		elseif f28_local1 == 0 then
			f28_arg0:animateToState( "sentinel" )
		else
			f28_arg0:animateToState( "contested" )
		end
	end
	
	local f27_local3 = LUI.UIImage.new( {
		material = RegisterMaterial( "waypoint_esports_hardpoint_white" ),
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -20,
		bottom = 20,
		left = -20,
		right = 20
	} )
	f27_local3:registerAnimationState( "sentinel", {
		material = RegisterMaterial( "waypoint_esports_hardpoint_blue" )
	} )
	f27_local3:registerAnimationState( "atlas", {
		material = RegisterMaterial( "waypoint_esports_hardpoint_red" )
	} )
	f27_local3:registerAnimationState( "contested", {
		material = RegisterMaterial( "waypoint_contested" )
	} )
	f27_local3:registerOmnvarHandler( "ui_mlg_game_mode_status_1", f27_local2 )
	f27_local3:registerOmnvarHandler( "ui_mlg_game_mode_status_2", f27_local2 )
	f27_local3.id = "icon"
	self:addElement( f27_local3 )
	local f27_local4 = function ( f29_arg0, f29_arg1 )
		if f29_arg1.value == 0 then
			f29_arg0:setText( "" )
		elseif f29_arg1.value == 1 then
			f29_arg0:setText( Engine.Localize( "ESPORTS_HARDPOINT_1_PLAYER" ) )
		else
			f29_arg0:setText( Engine.Localize( "ESPORTS_HARDPOINT_N_PLAYERS", f29_arg1.value ) )
		end
	end
	
	local f27_local5 = LUI.UIText.new( {
		font = f27_local0.Font,
		alignment = LUI.Alignment.Left,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = -f27_local0.Height / 2 - 2,
		right = 0,
		height = f27_local0.Height
	} )
	f27_local5.id = "numSentinelText"
	f27_local5:registerOmnvarHandler( "ui_mlg_game_mode_status_1", f27_local4 )
	f27_local4( f27_local5, {
		value = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
	} )
	self:addElement( f27_local5 )
	local f27_local6 = LUI.UIText.new( {
		font = f27_local0.Font,
		alignment = LUI.Alignment.Right,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = -f27_local0.Height / 2 - 2,
		right = 0,
		height = f27_local0.Height
	} )
	f27_local6.id = "numAtlasText"
	f27_local6:registerOmnvarHandler( "ui_mlg_game_mode_status_2", f27_local4 )
	f27_local4( f27_local6, {
		value = Game.GetOmnvar( "ui_mlg_game_mode_status_2" )
	} )
	self:addElement( f27_local6 )
end

function BuildGameModeSubTitleElementHP()
	local self = LUI.UICountdown.new( {} )
	self:registerAnimationState( "default", {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 71,
		right = 0,
		height = CoD.TextSettings.TitleFontTiny.Height,
		color = Colors.white,
		alpha = 0.75
	} )
	self.m_decimals = false
	self:animateToState( "default", 0 )
	self.id = "countdown"
	local f30_local1 = function ( f31_arg0, f31_arg1 )
		f31_arg0:setEndTime( Game.GetOmnvar( "ui_hardpoint_timer" ) )
	end
	
	self:registerOmnvarHandler( "ui_hardpoint_timer", f30_local1 )
	f30_local1( self )
	return self
end

function AddGameModeInfoSDSR( f32_arg0 )
	local f32_local0 = Engine.GetDvarString( "ui_gametype" )
	local f32_local1 = CoD.TextSettings.TitleFontTinyBold
	local f32_local2 = function ( menu, controller )
		local self = LUI.UIText.new( {
			font = f32_local1.Font,
			alignment = controller,
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			left = 10,
			top = -f32_local1.Height / 2 - 1,
			right = -10,
			height = f32_local1.Height
		} )
		self.id = "aliveCountText_" .. menu
		f32_arg0:addElement( self )
		self:registerEventHandler( "update_alive_count", function ()
			local f34_local0 = Game.GetOmnvar( "ui_attacking_team" )
			local f34_local1 = 0
			local f34_local2 = Game.GetNumPlayersOnTeam( menu )
			for f34_local3 = 1, f34_local2, 1 do
				local f34_local6 = GameX.GetPlayerScoreInfoAtRankForGameMode( menu, f34_local3, f32_local0 )
				if not f34_local6.isDead then
					f34_local1 = f34_local1 + 1
				end
			end
			if menu == f34_local0 then
				if f34_local1 == 1 then
					self:setText( Engine.Localize( "ESPORTS_1_ATTACKER_ALIVE" ) )
				else
					self:setText( Engine.Localize( "ESPORTS_N_ATTACKERS_ALIVE", f34_local1 ) )
				end
			elseif f34_local1 == 1 then
				self:setText( Engine.Localize( "ESPORTS_1_DEFENDER_ALIVE" ) )
			else
				self:setText( Engine.Localize( "ESPORTS_N_DEFENDERS_ALIVE", f34_local1 ) )
			end
		end )
	end
	
	f32_local2( Teams.allies, LUI.HorizontalAlignment.Left )
	f32_local2( Teams.axis, LUI.HorizontalAlignment.Right )
	local self = LUI.UITimer.new( 200, "update_alive_count" )
	self.id = "update_alive_count_timer"
	f32_arg0:addElement( self )
	local f32_local4 = LUI.UIImage.new( {
		alignment = LUI.HorizontalAlignment.Center,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -20,
		bottom = 20,
		left = -20,
		right = 20,
		alpha = 0
	} )
	f32_local4.id = "bomb_planted_ui"
	f32_local4:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f32_local4:registerAnimationState( "visible", {
		alpha = 1
	} )
	f32_local4:registerAnimationState( "planted_A", {
		material = RegisterMaterial( "waypoint_esports_snd_planted_A" )
	} )
	f32_local4:registerAnimationState( "planted_B", {
		material = RegisterMaterial( "waypoint_esports_snd_planted_B" )
	} )
	f32_local4:registerOmnvarHandler( "ui_mlg_game_mode_status_1", function ( f35_arg0, f35_arg1 )
		if f35_arg1.value == 0 then
			f35_arg0:animateToState( "hidden", 0 )
		elseif f35_arg1.value == 1 then
			f35_arg0:animateToState( "planted_A", 0 )
			f35_arg0:animateToState( "visible", 0 )
		elseif f35_arg1.value == 2 then
			f35_arg0:animateToState( "planted_B", 0 )
			f35_arg0:animateToState( "visible", 0 )
		end
	end )
	f32_arg0:addElement( f32_local4 )
end

function AddGameModeInfoBall( f36_arg0, f36_arg1 )
	local f36_local0 = CoD.TextSettings.TitleFontTinyBold
	local f36_local1 = 0
	local f36_local2 = 1
	local f36_local3 = 2
	local f36_local4 = 3
	local f36_local5 = 4
	local f36_local6 = 5
	local f36_local7 = 6
	local f36_local8 = 7
	local self = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		top = -20,
		bottom = 20,
		alpha = 0
	} )
	self:registerAnimationState( "sentinel", {
		material = RegisterMaterial( "waypoint_esports_uplink_ball_blue" ),
		alpha = 1
	} )
	self:registerAnimationState( "atlas", {
		material = RegisterMaterial( "waypoint_esports_uplink_ball_red" ),
		alpha = 1
	} )
	self:registerAnimationState( "neutral", {
		material = RegisterMaterial( "waypoint_esports_uplink_ball_white" ),
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerAnimationState( "left", {
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		right = 40
	} )
	self:registerAnimationState( "center", {
		leftAnchor = true,
		rightAnchor = false,
		left = f36_arg1 / 2 - 20,
		right = f36_arg1 / 2 + 20
	} )
	self:registerAnimationState( "right", {
		leftAnchor = true,
		rightAnchor = false,
		left = f36_arg1 - 40,
		right = f36_arg1
	} )
	local f36_local10 = function ( f37_arg0, f37_arg1 )
		if f37_arg1.value == f36_local1 then
			self:animateToState( "hidden", 0 )
		elseif f37_arg1.value == f36_local2 then
			self:animateToState( "sentinel", 0 )
			self:animateToState( "left", 0 )
		elseif f37_arg1.value == f36_local3 then
			self:animateToState( "atlas", 0 )
			self:animateToState( "right", 0 )
		elseif f37_arg1.value == f36_local4 then
			self:animateToState( "neutral", 0 )
			self:animateToState( "center", 0 )
		elseif f37_arg1.value == f36_local5 then
			local f37_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
			self:animateToState( "sentinel", 0 )
			self:animateToState( "left", 0 )
			self:animateToState( "center", f37_local0 * 1000 )
		elseif f37_arg1.value == f36_local6 then
			local f37_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
			self:animateToState( "neutral", 0 )
			self:animateToState( "left", 0 )
			self:animateToState( "center", f37_local0 * 1000 )
		elseif f37_arg1.value == f36_local7 then
			local f37_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
			self:animateToState( "atlas", 0 )
			self:animateToState( "right", 0 )
			self:animateToState( "center", f37_local0 * 1000 )
		elseif f37_arg1.value == f36_local8 then
			local f37_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
			self:animateToState( "neutral", 0 )
			self:animateToState( "right", 0 )
			self:animateToState( "center", f37_local0 * 1000 )
		end
	end
	
	self:registerOmnvarHandler( "ui_mlg_game_mode_status_3", f36_local10 )
	f36_local10( self, {
		value = Game.GetOmnvar( "ui_mlg_game_mode_status_3" )
	} )
	self.id = "ballIcon"
	f36_arg0:addElement( self )
	local f36_local11 = LUI.UIText.new( {
		font = f36_local0.Font,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -f36_local0.Height / 2 - 1,
		height = f36_local0.Height,
		left = 45,
		right = -45
	} )
	f36_local11:registerAnimationState( "sentinel", {
		horizontalAlignment = LUI.HorizontalAlignment.Left,
		alpha = 1
	} )
	f36_local11:registerAnimationState( "atlas", {
		horizontalAlignment = LUI.HorizontalAlignment.Right,
		alpha = 1
	} )
	f36_local11:registerAnimationState( "hidden", {
		alpha = 0
	} )
	local f36_local12 = function ( f38_arg0, f38_arg1 )
		local f38_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_2" )
		if f38_arg1.value == f36_local2 and f38_local0 > -1 then
			local f38_local1 = Game.GetPlayerScoreInfo( f38_local0 )
			f36_local11:animateToState( "sentinel", 0 )
			f36_local11:setText( f38_local1.name )
		elseif f38_arg1.value == f36_local3 and f38_local0 > -1 then
			local f38_local1 = Game.GetPlayerScoreInfo( f38_local0 )
			f36_local11:animateToState( "atlas", 0 )
			f36_local11:setText( f38_local1.name )
		else
			f36_local11:animateToState( "hidden", 0 )
		end
	end
	
	f36_local11:registerOmnvarHandler( "ui_mlg_game_mode_status_3", f36_local12 )
	f36_local12( f36_local11, {
		value = Game.GetOmnvar( "ui_mlg_game_mode_status_3" )
	} )
	f36_local11.id = "ballStatus"
	f36_arg0:addElement( f36_local11 )
	local f36_local13 = LUI.UICountdown.new()
	f36_local13:registerAnimationState( "default", {
		alignment = LUI.HorizontalAlignment.Center,
		font = f36_local0.Font,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -f36_local0.Height / 2 - 1,
		height = f36_local0.Height,
		left = 0,
		right = 0,
		color = Colors.primary_text_color,
		alpha = 0
	} )
	f36_local13:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f36_local13:registerAnimationState( "visible", {
		alpha = 1
	} )
	f36_local13:animateToState( "default" )
	local f36_local14 = function ( f39_arg0, f39_arg1 )
		local f39_local0 = Game.GetOmnvar( "ui_mlg_game_mode_status_1" )
		if f39_arg1.value == f36_local1 and f39_local0 >= 0 then
			f39_arg0:setEndTime( Game.GetTime() + f39_local0 * 1000 )
			f39_arg0:animateToState( "visible", 0 )
		else
			f39_arg0:setEndTime( 0 )
			f39_arg0:animateToState( "hidden", 0 )
		end
	end
	
	f36_local13:registerOmnvarHandler( "ui_mlg_game_mode_status_3", f36_local14 )
	f36_local14( f36_local13, {
		value = Game.GetOmnvar( "ui_mlg_game_mode_status_3" )
	} )
	f36_local13.id = "ballTimer"
	f36_arg0:addElement( f36_local13 )
end

function AddGameModeInfoMomentum( f40_arg0, f40_arg1 )
	local f40_local0 = CoD.TextSettings.TitleFontTiny
	local f40_local1 = function ( f41_arg0, f41_arg1 )
		local f41_local0 = Game.GetOmnvar( "ui_twar_capture_team" )
		if f41_local0 == 2 then
			f41_arg0:registerAnimationState( "update", {
				color = CoD.GetSentinelColor(),
				leftAnchor = false,
				rightAnchor = false,
				left = (0 - f40_arg1 / 2) * f41_arg1.value,
				right = 0
			} )
		elseif f41_local0 == 1 then
			f41_arg0:registerAnimationState( "update", {
				color = CoD.GetAtlasColor(),
				leftAnchor = false,
				rightAnchor = false,
				left = 0,
				right = f40_arg1 / 2 * f41_arg1.value
			} )
		else
			f41_arg0:registerAnimationState( "update", {
				color = Colors.white,
				leftAnchor = false,
				rightAnchor = false,
				left = 0,
				right = 0
			} )
		end
		f41_arg0:animateToState( "update", 0 )
	end
	
	local self = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -13,
		bottom = 13,
		left = 0,
		right = 0
	} )
	self.id = "progressBar"
	self:registerOmnvarHandler( "ui_twar_capture_progress", f40_local1 )
	f40_arg0:addElement( self )
	local f40_local3 = function ( f42_arg0, f42_arg1 )
		if f42_arg1.value <= 0 then
			f42_arg0:setText( "" )
		elseif f42_arg1.value == 1 then
			f42_arg0:setText( Engine.Localize( "ESPORTS_HARDPOINT_1_PLAYER" ) )
		else
			f42_arg0:setText( Engine.Localize( "ESPORTS_HARDPOINT_N_PLAYERS", f42_arg1.value ) )
		end
	end
	
	local f40_local4 = LUI.UIText.new( {
		font = f40_local0.Font,
		alignment = LUI.Alignment.Left,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 5,
		top = -f40_local0.Height / 2,
		right = 0,
		height = f40_local0.Height
	} )
	f40_local4.id = "numSentinelText"
	f40_local4:registerOmnvarHandler( "ui_twar_touching_allies", f40_local3 )
	f40_local3( f40_local4, {
		value = Game.GetOmnvar( "ui_twar_touching_allies" )
	} )
	f40_arg0:addElement( f40_local4 )
	local f40_local5 = LUI.UIText.new( {
		font = f40_local0.Font,
		alignment = LUI.Alignment.Right,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = -f40_local0.Height / 2,
		right = -5,
		height = f40_local0.Height
	} )
	f40_local5.id = "numAtlasText"
	f40_local5:registerOmnvarHandler( "ui_twar_touching_axis", f40_local3 )
	f40_local3( f40_local5, {
		value = Game.GetOmnvar( "ui_twar_touching_axis" )
	} )
	f40_arg0:addElement( f40_local5 )
	local f40_local6 = function ( f43_arg0, f43_arg1 )
		local f43_local0 = Game.GetOmnvar( "ui_twar_capture_team" )
		local f43_local1 = Game.GetOmnvar( "ui_twar_touching_allies" )
		local f43_local2 = Game.GetOmnvar( "ui_twar_touching_axis" )
		if f43_local0 == 3 then
			f43_arg0:animateToState( "wait" )
		elseif f43_local1 > 0 then
			if f43_local2 > 0 then
				f43_arg0:animateToState( "contested" )
			else
				f43_arg0:animateToState( "sentinel" )
			end
		elseif f43_local2 > 0 then
			f43_arg0:animateToState( "atlas" )
		else
			f43_arg0:animateToState( "default" )
		end
	end
	
	local f40_local7 = LUI.UIImage.new( {
		material = RegisterMaterial( "waypoint_captureneutral" ),
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -20,
		bottom = 20,
		left = -20,
		right = 20
	} )
	f40_local7:registerAnimationState( "sentinel", {
		material = RegisterMaterial( "waypoint_esports_taking_blue" )
	} )
	f40_local7:registerAnimationState( "atlas", {
		material = RegisterMaterial( "waypoint_esports_taking_red" )
	} )
	f40_local7:registerAnimationState( "contested", {
		material = RegisterMaterial( "waypoint_contested" )
	} )
	f40_local7:registerAnimationState( "wait", {
		material = RegisterMaterial( "waypoint_waitfor_flag_neutral" )
	} )
	f40_local7:registerOmnvarHandler( "ui_twar_capture_team", f40_local6 )
	f40_local7:registerOmnvarHandler( "ui_twar_touching_allies", f40_local6 )
	f40_local7:registerOmnvarHandler( "ui_twar_touching_axis", f40_local6 )
	f40_local7.id = "icon"
	f40_arg0:addElement( f40_local7 )
	local f40_local8 = Engine.Localize( "@MENU_2X" )
	local f40_local9 = Engine.Localize( "@MENU_3X" )
	local f40_local10 = function ( f44_arg0, f44_arg1 )
		if f44_arg1.value < 2 or f44_arg1.value > 3 then
			f44_arg0:animateToState( "default", 0 )
		else
			f44_arg0:animateToState( "visible", 0 )
			if f44_arg1.value == 2 then
				f44_arg0:setText( f40_local8 )
			else
				f44_arg0:setText( f40_local9 )
			end
		end
	end
	
	local f40_local11 = LUI.UIText.new( {
		font = f40_local0.Font,
		alignment = LUI.Alignment.Right,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = -f40_arg1 / 2,
		top = -f40_local0.Height / 2,
		right = -25,
		height = f40_local0.Height,
		alpha = 0,
		color = Colors.white
	} )
	f40_local11:registerAnimationState( "visible", {
		alpha = 1
	} )
	f40_local11:registerOmnvarHandler( "ui_twar_momentum_scale_allies", f40_local10 )
	f40_arg0:addElement( f40_local11 )
	local f40_local12 = LUI.UIText.new( {
		font = f40_local0.Font,
		alignment = LUI.Alignment.Left,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = 25,
		top = -f40_local0.Height / 2,
		right = f40_arg1 / 2,
		height = f40_local0.Height,
		alpha = 0,
		color = Colors.white
	} )
	f40_local12:registerAnimationState( "visible", {
		alpha = 1
	} )
	f40_local12:registerOmnvarHandler( "ui_twar_momentum_scale_axis", f40_local10 )
	f40_arg0:addElement( f40_local12 )
end

function AddGameModeInfo( f45_arg0, f45_arg1 )
	local f45_local0 = Engine.GetDvarString( "ui_gametype" )
	if f45_local0 == "ctf" then
		AddGameModeInfoCTF( f45_arg0 )
	elseif f45_local0 == "dom" then
		AddGameModeInfoDOM( f45_arg0 )
	elseif f45_local0 == "hp" then
		AddGameModeInfoHP( f45_arg0 )
	elseif f45_local0 == "sd" then
		AddGameModeInfoSDSR( f45_arg0 )
	elseif f45_local0 == "sr" then
		AddGameModeInfoSDSR( f45_arg0 )
	elseif f45_local0 == "ball" then
		AddGameModeInfoBall( f45_arg0, f45_arg1 )
	elseif f45_local0 == "twar" then
		AddGameModeInfoMomentum( f45_arg0, f45_arg1 )
	end
end

function BuildGameModeSubTitleElementRoundBased( f46_arg0 )
	local f46_local0 = "scr_" .. f46_arg0 .. "_halftime"
	local self = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 71,
		right = 0,
		height = CoD.TextSettings.TitleFontTiny.Height,
		color = Colors.white,
		alpha = 0.75
	} )
	self.id = "roundStatus_id"
	self.hasHalftime = Engine.GetDvarInt( f46_local0 ) == 1
	local f46_local2 = function ( f47_arg0, f47_arg1 )
		if f47_arg0.hasHalftime then
			if f47_arg1.value > 2 then
				f47_arg0:setText( Engine.Localize( "@LUA_MP_COMMON_OVERTIME" ) )
			else
				f47_arg0:setText( Engine.Localize( "@LUA_MP_COMMON_ROUND_NUM_OF_NUM", f47_arg1.value, 2 ) )
			end
		else
			f47_arg0:setText( Engine.Localize( "@LUA_MP_COMMON_ROUND_NUM", f47_arg1.value ) )
		end
	end
	
	f46_local2( self, {
		value = Game.GetOmnvar( "ui_current_round" )
	} )
	self:registerOmnvarHandler( "ui_current_round", f46_local2 )
	return self
end

function BuildGameModeSubTitleElement()
	local f48_local0 = nil
	local f48_local1 = false
	local f48_local2 = Engine.GetDvarString( "ui_gametype" )
	if f48_local2 == "ctf" then
		f48_local0 = BuildGameModeSubTitleElementRoundBased( f48_local2 )
	elseif f48_local2 == "hp" then
		f48_local0 = BuildGameModeSubTitleElementHP()
	elseif f48_local2 == "sd" then
		f48_local0 = BuildGameModeSubTitleElementRoundBased( f48_local2 )
	elseif f48_local2 == "sr" then
		f48_local0 = BuildGameModeSubTitleElementRoundBased( f48_local2 )
	elseif f48_local2 == "ball" then
		f48_local0 = BuildGameModeSubTitleElementRoundBased( f48_local2 )
	elseif f48_local2 == "twar" then
		f48_local1 = true
	else
		f48_local1 = true
	end
	assert( f48_local1 or f48_local0 ~= nil )
	return f48_local0
end

function BuildMomentumFlagIcons( f49_arg0, f49_arg1 )
	f49_arg0:closeChildren()
	local f49_local0 = Game.GetOmnvar( "ui_twar_flag_count" )
	local f49_local1 = Game.GetOmnvar( "ui_twar_ally_flag_count" )
	local f49_local2 = nil
	local f49_local3 = function ( f50_arg0, f50_arg1 )
		if f50_arg0.index <= f50_arg1.value then
			f50_arg0:animateToState( "sentinel", 0 )
		elseif f50_arg0.index == f50_arg1.value + 1 then
			f50_arg0:animateToState( "neutral", 0 )
		else
			f50_arg0:animateToState( "atlas", 0 )
		end
	end
	
	for f49_local4 = 1, f49_local0, 1 do
		local self = LUI.UIImage.new( {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			top = 22,
			height = 32,
			left = 40 * (f49_local4 - (f49_local0 + 1) / 2) - 16,
			width = 32
		} )
		self:registerAnimationState( "sentinel", {
			material = RegisterMaterial( "waypoint_esports_ctf_flag_blue" )
		} )
		self:registerAnimationState( "atlas", {
			material = RegisterMaterial( "waypoint_esports_ctf_flag_red" )
		} )
		self:registerAnimationState( "neutral", {
			material = RegisterMaterial( "waypoint_esports_ctf_flag_neutral" )
		} )
		self.index = f49_local4
		self.id = "flagIcon" .. f49_local4
		self:registerOmnvarHandler( "ui_twar_ally_flag_count", f49_local3 )
		f49_local3( self, {
			value = f49_local1
		} )
		f49_arg0:addElement( self )
	end
end

function large_scoreboard()
	local f51_local0 = Engine.GetDvarString( "ui_gametype" )
	local f51_local1 = 360
	local self = LUI.UIElement.new()
	self.id = "large_scoreboard"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -40,
		height = 80,
		left = -f51_local1 / 2,
		right = f51_local1 / 2
	} )
	self:animateToState( "default" )
	local f51_local3 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_bg_blur" ),
		color = Colors.grey_75,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -30,
		height = 192,
		right = 0,
		width = 192
	} )
	f51_local3.id = "backgroundSentinelBlur"
	self:addElement( f51_local3 )
	local f51_local4 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_bg" ),
		color = CoD.GetSentinelColor(),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -30,
		height = 192,
		right = 0,
		width = 192
	} )
	f51_local4.id = "backgroundSentinel"
	self:addElement( f51_local4 )
	local f51_local5 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_bg_blur" ),
		yRot = 180,
		color = Colors.grey_75,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -30,
		height = 192,
		width = 192,
		left = 0
	} )
	f51_local5.id = "backgroundAtlasBlur"
	self:addElement( f51_local5 )
	local f51_local6 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_bg" ),
		color = CoD.GetAtlasColor(),
		yRot = 180,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -30,
		height = 192,
		width = 192,
		left = 0
	} )
	f51_local6.id = "backgroundAtlas"
	self:addElement( f51_local6 )
	local f51_local7 = Engine.ToUpperCase( Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, GameX.GetGameMode(), GameTypesTable.Cols.Name ) ) ) .. " - " .. GetMapName()
	local f51_local8 = CoD.TextSettings.TitleFontTinyBold
	local f51_local9 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = f51_local8.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 10,
		right = 0,
		height = f51_local8.Height
	} )
	f51_local9.id = "gameRules"
	f51_local9:setText( f51_local7 )
	self:addElement( f51_local9 )
	local f51_local10, f51_local11, f51_local12, f51_local13 = GetTextDimensions( f51_local7, f51_local8.Font, f51_local8.Height )
	local f51_local14 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_top_bracket" ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 10,
		height = 24,
		width = 96,
		right = -f51_local12 / 2
	} )
	f51_local14.id = "nameFrameLeft"
	self:addElement( f51_local14 )
	local f51_local15 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_top_bracket" ),
		yRot = 180,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 10,
		height = 24,
		width = 96,
		left = f51_local12 / 2
	} )
	f51_local15.id = "nameFrameRight"
	self:addElement( f51_local15 )
	local f51_local16 = nil
	if f51_local0 == "twar" then
		f51_local16 = 40
	else
		f51_local16 = 47
	end
	local f51_local17 = LUI.UICountdown.new()
	f51_local17.id = "gameTimer"
	f51_local17:registerAnimationState( "default", {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontSmallBold.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = f51_local16,
		right = 0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		color = Colors.primary_text_color
	} )
	f51_local17:animateToState( "default" )
	f51_local17:registerAnimationState( "yellow", {
		color = Colors.yellow
	} )
	f51_local17:registerAnimationState( "red", {
		color = Colors.red
	} )
	f51_local17:registerOmnvarHandler( "ui_bomb_timer", function ( f52_arg0, f52_arg1 )
		if f52_arg1.value == 0 then
			f52_arg0:animateToState( "default", 0 )
		else
			f52_arg0:animateInSequence( {
				{
					"yellow",
					0
				},
				{
					"yellow",
					f52_arg0:getEndTime() - Game.GetTime() - 7500
				},
				{
					"red",
					0
				}
			} )
		end
	end )
	self:addElement( f51_local17 )
	local f51_local18 = BuildGameModeSubTitleElement()
	if f51_local18 ~= nil then
		self:addElement( f51_local18 )
	end
	if f51_local0 == "twar" then
		local f51_local19 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0
		} )
		f51_local19:registerOmnvarHandler( "ui_twar_flag_count", BuildMomentumFlagIcons )
		BuildMomentumFlagIcons( f51_local19, {} )
		self:addElement( f51_local19 )
	else
		local f51_local19 = LUI.UIText.new( {
			alignment = LUI.Alignment.Center,
			font = CoD.TextSettings.TitleFontMediumLargeBold.Font,
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			left = -60,
			top = 47,
			width = 0,
			height = CoD.TextSettings.TitleFontMediumLarge.Height,
			color = CoD.GetSentinelColor()
		} )
		f51_local19:setupUIBindText( "TeamScoreFriendly" )
		f51_local19.id = "sentinelScore"
		self:addElement( f51_local19 )
		local f51_local20 = LUI.UIText.new( {
			alignment = LUI.Alignment.Center,
			font = CoD.TextSettings.TitleFontMediumLargeBold.Font,
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			left = 60,
			top = 47,
			width = 0,
			height = CoD.TextSettings.TitleFontMediumLarge.Height,
			color = CoD.GetAtlasColor()
		} )
		f51_local20:setupUIBindText( "TeamScoreEnemy" )
		f51_local20.id = "atlasScore"
		self:addElement( f51_local20 )
	end
	local f51_local19 = function ( f53_arg0 )
		return function ( f54_arg0, f54_arg1 )
			local f54_local0 = Game.GetPlayerTeam( Game.GetPlayerstateClientnum() )
			if mlgIconClearEnabled then
				f54_arg0:animateToState( "hidden" )
			else
				f54_arg0:animateToState( "default" )
			end
		end
		
	end
	
	local f51_local20 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_logo_sentinel" ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 11,
		height = 96,
		right = -85,
		width = 96,
		color = CoD.GetSentinelColor(),
		alpha = 1
	} )
	f51_local20:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f51_local20:registerEventHandler( "mlg_icon_clear_enabled_change", f51_local19( Teams.allies ) )
	f51_local20.id = "sentinelEmblem"
	self:addElement( f51_local20 )
	local f51_local21 = f51_local19( Teams.allies )
	f51_local21( f51_local20 )
	f51_local21 = LUI.UIImage.new( {
		material = RegisterMaterial( "hud_esports_scoreboard_logo_atlas" ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 10,
		height = 96,
		width = 96,
		left = 85,
		color = CoD.GetAtlasColor(),
		alpha = 1
	} )
	f51_local21:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f51_local21:registerEventHandler( "mlg_icon_clear_enabled_change", f51_local19( Teams.axis ) )
	f51_local21.id = "atlasEmblem"
	self:addElement( f51_local21 )
	local f51_local22 = f51_local19( Teams.axis )
	f51_local22( f51_local21 )
	f51_local22 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 23,
		height = 28,
		left = 41,
		right = -41
	} )
	f51_local22.id = "modeInfoBG"
	self:addElement( f51_local22 )
	AddGameModeInfo( f51_local22, f51_local1 - 82 )
	return self
end

LoadoutTabs = {
	Min = 1,
	None = 1,
	Name = 2,
	Primary = 3,
	Secondary = 4,
	Perks = 5,
	Max = 5
}
loadoutTab = LoadoutTabs.Name
function NextLoadoutTab( f55_arg0, f55_arg1 )
	SetLoadoutTab( f55_arg0, 1 + loadoutTab % LoadoutTabs.Max )
end

function PreviousLoadoutTab( f56_arg0, f56_arg1 )
	local f56_local0 = loadoutTab - 1
	if loadoutTab == LoadoutTabs.Min then
		f56_local0 = LoadoutTabs.Max
	end
	SetLoadoutTab( f56_arg0, f56_local0 )
end

function SetLoadoutTab( f57_arg0, f57_arg1 )
	assert( f57_arg0.mlgHUD )
	assert( f57_arg0.mlgHUD.loadout )
	loadoutTab = f57_arg1
	if loadoutTab ~= LoadoutTabs.None then
		f57_arg0.mlgHUD.loadout:processEvent( {
			name = "refresh_tab"
		} )
	end
	f57_arg0.mlgHUD:processEvent( {
		name = "update_mlg_hud_visibility"
	} )
	knownState.userPreferences.loadoutTab = loadoutTab
end

function PopulateLoadoutTab( f58_arg0 )
	f58_arg0:closeChildren()
	local f58_local0 = 0
	if loadoutTab == LoadoutTabs.Name then
		
	elseif loadoutTab == LoadoutTabs.Primary or loadoutTab == LoadoutTabs.Secondary then
		local f58_local1 = 140
		local f58_local2 = 32
		local f58_local3 = "ui_mlg_loadout_primary_"
		local f58_local4 = 3
		if loadoutTab == LoadoutTabs.Secondary then
			f58_local3 = "ui_mlg_loadout_secondary_"
			f58_local4 = 2
		end
		local f58_local5 = Game.GetOmnvar( f58_local3 .. "weapon" )
		local f58_local6 = Engine.TableLookupByRow( StatsTable.File, f58_local5, StatsTable.Cols.WeaponImage )
		if f58_local6 and #f58_local6 > 0 and f58_local5 > 0 then
			local f58_local7 = RegisterMaterial( f58_local6 )
			Engine.CacheMaterial( f58_local7 )
			local self = LUI.UIImage.new( {
				material = f58_local7,
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = -f58_local1 / 4,
				height = f58_local1 / 2,
				left = 0,
				width = f58_local1
			} )
			self.id = "weapon"
			f58_arg0:addElement( self )
			f58_local0 = f58_local0 + f58_local1
			local f58_local9 = LUI.UIHorizontalList.new( {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = false,
				top = 0,
				bottom = 0,
				left = 0,
				right = 3 * f58_local2,
				horizontalAlignment = LUI.HorizontalAlignment.Center
			} )
			f58_local9.id = "attachments"
			f58_arg0:addElement( f58_local9 )
			for f58_local10 = 0, f58_local4 - 1, 1 do
				local f58_local13 = Game.GetOmnvar( f58_local3 .. "attachment_" .. f58_local10 )
				local f58_local14 = Engine.TableLookupByRow( AttachmentTable.File, f58_local13, AttachmentTable.Cols.Image )
				if Engine.TableLookupByRow( AttachmentTable.File, f58_local13, AttachmentTable.Cols.Ref ) ~= "none" and f58_local14 and #f58_local14 > 0 then
					local f58_local15 = LUI.UIImage.new( {
						material = RegisterMaterial( f58_local14 ),
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = -f58_local2 / 2,
						height = f58_local2,
						left = 0,
						width = f58_local2
					} )
					f58_local15.id = "attachment_" .. f58_local10
					f58_local9:addElement( f58_local15 )
				end
				f58_local0 = f58_local0 + f58_local2
			end
		end
	elseif loadoutTab == LoadoutTabs.Perks then
		local f58_local1 = 64
		local f58_local2 = {
			0,
			2,
			4,
			1,
			3,
			5
		}
		for f58_local3 = 0, 5, 1 do
			local f58_local7 = f58_local2[f58_local3 + 1]
			local self = Game.GetOmnvar( "ui_mlg_loadout_perk_" .. f58_local7 )
			local f58_local9 = Engine.TableLookupByRow( PerkTable.File, self, PerkTable.Cols.Image )
			local f58_local10 = Engine.TableLookupByRow( PerkTable.File, self, PerkTable.Cols.Ref )
			local f58_local11 = nil
			if f58_local10 ~= "specialty_null" and f58_local9 and #f58_local9 > 0 then
				f58_local11 = LUI.UIImage.new( {
					material = RegisterMaterial( f58_local9 ),
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = false,
					top = -f58_local1 / 2,
					height = f58_local1,
					left = 0,
					width = f58_local1
				} )
				f58_local11.id = "perk_" .. f58_local7
				f58_arg0:addElement( f58_local11 )
			end
			if f58_local11 or f58_local7 < 3 then
				f58_local0 = f58_local0 + f58_local1
			end
		end
	end
	return f58_local0
end

function loadout()
	local f59_local0 = 65
	local f59_local1 = -1
	local f59_local2 = 25
	local f59_local3 = 80
	local f59_local4 = 192
	local f59_local5 = -35
	local f59_local6 = 96
	local f59_local7 = 35
	local f59_local8 = 48
	local f59_local9 = 20
	local f59_local10 = 20
	local self = LUI.UIVerticalList.new()
	self.id = "loadout"
	local f59_local12 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = f59_local2,
		left = 0,
		right = 0,
		perspective = 1280,
		yRot = 12
	} )
	f59_local12.id = "titleArea"
	self:addElement( f59_local12 )
	local f59_local13 = LUI.UIBackgroundPanel.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	f59_local13.id = "backgroundBlur"
	f59_local12:addElement( f59_local13 )
	local f59_local14 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -f59_local4 / 2,
		height = f59_local4,
		left = f59_local5,
		width = f59_local6,
		alpha = 0
	} )
	f59_local14.id = "teamIcon"
	f59_local12:addElement( f59_local14 )
	local f59_local15 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -f59_local4 / 2,
		height = f59_local4,
		left = f59_local5,
		width = f59_local6,
		alpha = 0,
		material = RegisterMaterial( "hud_esports_nameplate_left_blur" ),
		color = Colors.black
	} )
	f59_local15.id = "teamIconBlur"
	f59_local12:addElement( f59_local15 )
	local f59_local16 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -f59_local4 / 2,
		height = f59_local4,
		left = f59_local5 + f59_local6,
		right = f59_local7 - f59_local8,
		alpha = 0,
		material = RegisterMaterial( "hud_esports_nameplate_repeat" )
	} )
	f59_local16.id = "backgroundMid"
	f59_local12:addElement( f59_local16 )
	local f59_local17 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -f59_local4 / 2,
		height = f59_local4,
		left = f59_local5 + f59_local6,
		right = f59_local7 - f59_local8,
		alpha = 0,
		material = RegisterMaterial( "hud_esports_nameplate_repeat_blur" ),
		color = Colors.black
	} )
	f59_local17.id = "backgroundMidBlur"
	f59_local12:addElement( f59_local17 )
	local f59_local18 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = -f59_local4 / 2,
		height = f59_local4,
		width = f59_local8,
		right = f59_local7,
		alpha = 0,
		material = RegisterMaterial( "hud_esports_nameplate_right" )
	} )
	f59_local18.id = "backgroundRight"
	f59_local12:addElement( f59_local18 )
	local f59_local19 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = -f59_local4 / 2,
		height = f59_local4,
		width = f59_local8,
		right = f59_local7,
		alpha = 0,
		material = RegisterMaterial( "hud_esports_nameplate_right_blur" ),
		color = Colors.black
	} )
	f59_local19.id = "backgroundRightBlur"
	f59_local12:addElement( f59_local19 )
	local f59_local20 = LUI.UIText.new( {
		alignment = LUI.Alignment.Left,
		font = CoD.TextSettings.TitleFontMediumBold.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 20,
		top = 0,
		right = 0,
		height = CoD.TextSettings.TitleFontSmallBold.Height,
		color = Colors.white
	} )
	f59_local20.id = "playerName"
	f59_local12:addElement( f59_local20 )
	local f59_local21 = LUI.UIText.new( {
		alignment = LUI.Alignment.Right,
		font = CoD.TextSettings.TitleFontTinyBold.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 5,
		right = -20,
		height = CoD.TextSettings.TitleFontTinyBold.Height
	} )
	f59_local21.id = "tabName"
	f59_local21:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f59_local12:addElement( f59_local21 )
	local f59_local22 = LUI.UIBackgroundPanel.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = f59_local3,
		left = 0,
		right = 0
	} )
	f59_local22.id = "contentArea"
	self:addElement( f59_local22 )
	local f59_local23 = LUI.UIHorizontalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 5,
		bottom = -5,
		left = 0,
		right = 0,
		horizontalAlignment = LUI.HorizontalAlignment.Center,
		spacing = f59_local10
	} )
	f59_local23.id = "content"
	f59_local22:addElement( f59_local23 )
	self:registerEventHandler( "playerstate_client_changed", function ( element, event )
		local f60_local0 = Game.GetPlayerClientnum()
		local f60_local1 = Game.GetPlayerstateClientnum()
		if f60_local0 ~= f60_local1 then
			local f60_local2 = Game.GetPlayerScoreInfo( f60_local1 )
			if f60_local2 ~= nil then
				f59_local20:setText( f60_local2.name )
			else
				f59_local20:setText( "" )
			end
			self.mlgHUD:processEvent( {
				name = "update_mlg_hud_visibility"
			} )
		end
	end )
	self:registerOmnvarHandler( "ui_mlg_loadout_primary_weapon", function ( f61_arg0, f61_arg1 )
		f61_arg0:processEvent( {
			name = "refresh_tab"
		} )
	end )
	self:registerEventHandler( "refresh_tab", function ( element, event )
		local f62_local0 = 20
		local f62_local1 = CoD.TextSettings.TitleFontSmallBold.Height
		local f62_local2 = false
		local f62_local3 = 1
		local f62_local4 = 0
		local f62_local5 = 25
		local f62_local6 = 80
		local f62_local7, f62_local8 = nil
		if loadoutTab == LoadoutTabs.Name then
			f59_local21:setText( "" )
			f62_local0 = 60
			f62_local1 = CoD.TextSettings.TitleFontMediumLargeBold.Height
			f62_local2 = true
			f62_local3 = 0
			f62_local4 = 100
			f62_local5 = CoD.TextSettings.TitleFontMediumLargeBold.Height + 20
			f62_local6 = 0
			if Game.GetPlayerTeam( Game.GetPlayerstateClientnum() ) == Teams.allies then
				f62_local7 = RegisterMaterial( "hud_esports_nameplate_left_sentinel" )
				f62_local8 = CoD.GetSentinelColor()
			else
				f62_local7 = RegisterMaterial( "hud_esports_nameplate_left_atlas" )
				f62_local8 = CoD.GetAtlasColor()
			end
		elseif loadoutTab == LoadoutTabs.Primary then
			f59_local21:setText( Engine.Localize( "MPUI_PRIMARY_WEAPON" ) )
		elseif loadoutTab == LoadoutTabs.Secondary then
			f59_local21:setText( Engine.Localize( "MPUI_SECONDARY_WEAPON" ) )
		elseif loadoutTab == LoadoutTabs.Perks then
			f59_local21:setText( Engine.Localize( "ESPORTS_PERKS" ) )
		end
		local f62_local9, f62_local10, f62_local11, f62_local12 = GetTextDimensions( f59_local20:getText(), CoD.TextSettings.TitleFontMediumBold.Font, f62_local1 )
		local f62_local13 = nil
		if loadoutTab == LoadoutTabs.Name then
			f62_local13 = f62_local0 + f62_local11 + 10
		else
			local f62_local14, f62_local15, f62_local16, f62_local17 = GetTextDimensions( f59_local21:getText(), CoD.TextSettings.TitleFontTinyBold.Font, CoD.TextSettings.TitleFontTinyBold.Height )
			f62_local13 = f62_local0 + f62_local11 + 10 + f62_local16 + 20
		end
		local f62_local14 = math.max( f62_local13, PopulateLoadoutTab( f59_local23 ) + f59_local10 * math.max( 0, f59_local23:getNumChildren() ) + 20 )
		element:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = f62_local2,
			rightAnchor = false,
			bottom = -f59_local0,
			left = f62_local3 * -f62_local14 / 2 + f62_local4,
			width = f62_local14,
			height = f62_local5 + f59_local1 + f62_local6
		} )
		element:animateToState( "default" )
		local f62_local15 = f59_local12
		local f62_local16 = f62_local15
		f62_local15 = f62_local15.registerAnimationState
		local f62_local17 = "refresh"
		local f62_local18 = {}
		local f62_local19
		if f62_local7 then
			f62_local19 = 1280
			if not f62_local19 then
			
			else
				f62_local18.perspective = f62_local19
				if f62_local7 then
					f62_local19 = 12
					if not f62_local19 then
					
					else
						f62_local18.yRot = f62_local19
						f62_local15( f62_local16, f62_local17, f62_local18 )
						f59_local12:animateToState( "refresh" )
						f59_local20:registerAnimationState( "refresh", {
							leftAnchor = true,
							rightAnchor = true,
							left = f62_local0,
							right = 0,
							height = f62_local1
						} )
						f59_local20:animateToState( "refresh" )
						f62_local15 = f59_local13
						f62_local16 = f62_local15
						f62_local15 = f62_local15.registerAnimationState
						f62_local17 = "refresh"
						f62_local18 = {}
						if not f62_local7 then
							f62_local19 = 1
							if not f62_local19 then
							
							else
								f62_local18.alpha = f62_local19
								f62_local15( f62_local16, f62_local17, f62_local18 )
								f59_local13:animateToState( "refresh" )
								f62_local15 = f59_local14
								f62_local16 = f62_local15
								f62_local15 = f62_local15.registerAnimationState
								f62_local17 = "refresh"
								f62_local18 = {}
								if f62_local7 then
									f62_local19 = 1
									if not f62_local19 then
									
									else
										f62_local18.alpha = f62_local19
										f62_local18.material = f62_local7
										f62_local18.color = f62_local8
										f62_local15( f62_local16, f62_local17, f62_local18 )
										f59_local14:animateToState( "refresh" )
										f62_local15 = f59_local15
										f62_local16 = f62_local15
										f62_local15 = f62_local15.registerAnimationState
										f62_local17 = "refresh"
										f62_local18 = {}
										if f62_local7 then
											f62_local19 = 1
											if not f62_local19 then
											
											else
												f62_local18.alpha = f62_local19
												f62_local15( f62_local16, f62_local17, f62_local18 )
												f59_local15:animateToState( "refresh" )
												f62_local15 = f59_local16
												f62_local16 = f62_local15
												f62_local15 = f62_local15.registerAnimationState
												f62_local17 = "refresh"
												f62_local18 = {}
												if f62_local7 then
													f62_local19 = 1
													if not f62_local19 then
													
													else
														f62_local18.alpha = f62_local19
														f62_local18.color = f62_local8
														f62_local15( f62_local16, f62_local17, f62_local18 )
														f59_local16:animateToState( "refresh" )
														f62_local15 = f59_local17
														f62_local16 = f62_local15
														f62_local15 = f62_local15.registerAnimationState
														f62_local17 = "refresh"
														f62_local18 = {}
														if f62_local7 then
															f62_local19 = 1
															if not f62_local19 then
															
															else
																f62_local18.alpha = f62_local19
																f62_local15( f62_local16, f62_local17, f62_local18 )
																f59_local17:animateToState( "refresh" )
																f62_local15 = f59_local18
																f62_local16 = f62_local15
																f62_local15 = f62_local15.registerAnimationState
																f62_local17 = "refresh"
																f62_local18 = {}
																if f62_local7 then
																	f62_local19 = 1
																	if not f62_local19 then
																	
																	else
																		f62_local18.alpha = f62_local19
																		f62_local18.color = f62_local8
																		f62_local15( f62_local16, f62_local17, f62_local18 )
																		f59_local18:animateToState( "refresh" )
																		f62_local15 = f59_local19
																		f62_local16 = f62_local15
																		f62_local15 = f62_local15.registerAnimationState
																		f62_local17 = "refresh"
																		f62_local18 = {}
																		if f62_local7 then
																			f62_local19 = 1
																			if not f62_local19 then
																			
																			else
																				f62_local18.alpha = f62_local19
																				f62_local15( f62_local16, f62_local17, f62_local18 )
																				f59_local19:animateToState( "refresh" )
																				f59_local22:registerAnimationState( "refresh", {
																					height = f62_local6
																				} )
																				f59_local22:animateToState( "refresh" )
																			end
																		end
																		f62_local19 = 0
																	end
																end
																f62_local19 = 0
															end
														end
														f62_local19 = 0
													end
												end
												f62_local19 = 0
											end
										end
										f62_local19 = 0
									end
								end
								f62_local19 = 0
							end
						end
						f62_local19 = 0
					end
				end
				f62_local19 = 0
			end
		end
		f62_local19 = 0
	end )
	return self
end

function large_map()
	local self = LUI.UIElement.new()
	self.id = "largeMap"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:registerAnimationState( "bigger", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = 320,
		height = 320,
		top = 0,
		left = -30
	} )
	self:registerAnimationState( "fullscreen", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = 500,
		height = 500,
		top = -225,
		left = -250
	} )
	self:registerEventHandler( "show_standard_map", function ( element, event )
		element:animateToState( "default", 150 )
	end )
	self:registerEventHandler( "show_bigger_map", function ( element, event )
		element:animateToState( "default", 0 )
		element:animateToState( "bigger", 0 )
		element:animateToState( "visible", 150 )
	end )
	self:registerEventHandler( "show_fullscreen_map", function ( element, event )
		element:animateToState( "default", 0 )
		element:animateToState( "fullscreen", 0 )
		element:animateToState( "visible", 150 )
	end )
	self:registerEventHandler( "killcam_change", function ( element, event )
		if event.value then
			knownState.userPreferences.mapZoomMode = mapZoomMode
			SetMapZoomMode( self, MapZoomModes.Standard )
		end
	end )
	self:animateToState( "default" )
	local f63_local1 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0.8
	} )
	f63_local1:setupMinimap( CoD.CompassType.Full )
	self:addElement( f63_local1 )
	local f63_local2 = LUI.UIElement.new()
	f63_local2:setupMinimapIcons( CoD.CompassType.Full )
	f63_local2.properties = {
		drawPlayer = true
	}
	f63_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		right = 0,
		left = 0,
		alpha = 0.8
	} )
	f63_local2:animateToState( "default" )
	f63_local1:addElement( f63_local2 )
	return self
end

MapZoomModes = {
	Standard = 1,
	Bigger = 2,
	FullScreen = 3,
	Max = 3
}
mapZoomMode = MapZoomModes.Bigger
function CycleMapZoom( f68_arg0, f68_arg1 )
	SetMapZoomMode( f68_arg0, 1 + mapZoomMode % MapZoomModes.Max )
end

function SetMapZoomMode( f69_arg0, f69_arg1 )
	assert( f69_arg0.mlgHUD )
	assert( f69_arg0.mlgHUD.hudContainer )
	assert( f69_arg0.mlgHUD.hudContainer.hud )
	mapZoomMode = f69_arg1
	if mapZoomMode == MapZoomModes.Standard then
		f69_arg0.mlgHUD.hudContainer.hud.useMLGMinimap = false
		f69_arg0.mlgHUD:processEvent( {
			name = "show_standard_map"
		} )
	else
		f69_arg0.mlgHUD.hudContainer.hud.useMLGMinimap = true
		if mapZoomMode == MapZoomModes.Bigger then
			f69_arg0.mlgHUD:processEvent( {
				name = "show_bigger_map"
			} )
		elseif mapZoomMode == MapZoomModes.FullScreen then
			f69_arg0.mlgHUD:processEvent( {
				name = "show_fullscreen_map"
			} )
		end
	end
	f69_arg0.mlgHUD:processEvent( {
		name = "map_zoom_change"
	} )
	f69_arg0.mlgHUD:processEvent( {
		name = "update_mlg_hud_visibility"
	} )
	f69_arg0.mlgHUD.hudContainer.hud:processEvent( {
		name = "mlg_minimap_change"
	} )
end

Overlays = {
	None = 1,
	Help = 2,
	Max = 2
}
currentOverlay = Overlays.Help
function ToggleOverlays( f70_arg0 )
	assert( f70_arg0.mlgHUD )
	currentOverlay = 1 + currentOverlay % Overlays.Max
	f70_arg0.mlgHUD:processEvent( {
		name = "update_mlg_hud_visibility"
	} )
end

mpHudEnabled = true
function ToggleMPHud( f71_arg0, f71_arg1 )
	if currentView ~= Views.Free then
		mpHudEnabled = not mpHudEnabled
		f71_arg0.mlgHUD:processEvent( {
			name = "mlg_hud_enabled_change"
		} )
		f71_arg0.mlgHUD.hudContainer:processEvent( {
			name = "mlg_hud_enabled_change"
		} )
	end
end

function MLGHud_isMPHudEnabled()
	return mpHudEnabled
end

mlgIconClearEnabled = false
function ToggleMLGIconClear( f73_arg0, f73_arg1 )
	mlgIconClearEnabled = not mlgIconClearEnabled
	f73_arg0.mlgHUD:processEvent( {
		name = "mlg_icon_clear_enabled_change"
	} )
	f73_arg0.mlgHUD.hudContainer.hud:processEvent( {
		name = "mlg_icon_clear_enabled_change"
	} )
end

function MLGHud_isMLGIconClearEnabled()
	return mlgIconClearEnabled
end

f0_local0 = 0
f0_local1 = 1
function help_lines()
	local f75_local0 = CoD.TextSettings.TitleFontTiny
	local self = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 5,
		bottom = 0,
		left = 0,
		right = 0,
		spacing = 0
	} )
	self.id = "vlist"
	local f75_local2 = {}
	for f75_local3 = 1, 3, 1 do
		local f75_local6 = LUI.UIHorizontalList.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = f75_local0.Height,
			left = 0,
			right = 0,
			alignment = LUI.HorizontalAlignment.Center,
			spacing = 2
		} )
		f75_local6.id = "line_" .. f75_local3
		self:addElement( f75_local6 )
		f75_local2[f75_local3] = f75_local6
	end
	self.addHelpText = function ( f76_arg0, f76_arg1, f76_arg2, f76_arg3 )
		assert( f75_local2[f76_arg0] )
		assert( #f76_arg2 > 0 )
		local f76_local0 = ""
		for f76_local1 = 1, #f76_arg2, 1 do
			if CoD.UsingController() then
				f76_local0 = f76_local0 .. Engine.Localize( f76_arg2[f76_local1].string )
			else
				f76_local0 = f76_local0 .. Engine.Localize( f76_arg2[f76_local1].keyboard_string )
			end
			if f76_local1 < #f76_arg2 then
				f76_local0 = f76_local0 .. "/"
			end
		end
		local f76_local1, f76_local2, f76_local3, f76_local4 = GetTextDimensions( f76_local0, f75_local0.Font, f75_local0.Height )
		local self = LUI.UIText.new( {
			font = f75_local0.Font,
			alignment = LUI.Alignment.Left,
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			top = 0,
			width = f76_local3,
			height = f75_local0.Height,
			alpha = 0.4
		} )
		self.id = "help_buttons_" .. f76_arg1
		self:setText( f76_local0 )
		local f76_local6 = Engine.ToUpperCase( Engine.Localize( f76_arg1 ) )
		local f76_local7, f76_local8, f76_local9, f76_local10 = GetTextDimensions( f76_local6, f75_local0.Font, f75_local0.Height )
		local f76_local11 = LUI.UIText.new( {
			font = f75_local0.Font,
			alignment = LUI.Alignment.Left,
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0,
			top = 0,
			width = f76_local9,
			height = f75_local0.Height
		} )
		f76_local11.id = "help_action_" .. f76_arg1
		f76_local11:setText( f76_local6 )
		if f76_arg3 == f0_local0 then
			f75_local2[f76_arg0]:addElement( self )
			f75_local2[f76_arg0]:addElement( f76_local11 )
		else
			f75_local2[f76_arg0]:addElement( f76_local11 )
			f75_local2[f76_arg0]:addElement( self )
		end
		local f76_local12 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			top = 0,
			bottom = 0,
			left = 0,
			right = 15
		} )
		f76_local12.id = "spacer_" .. f76_arg1
		f75_local2[f76_arg0]:addElement( f76_local12 )
	end
	
	return self
end

function help_keyboard()
	local f77_local0 = help_lines()
	if mapZoomMode ~= MapZoomModes.FullScreen then
		f77_local0.addHelpText( 1, "ESPORTS_CYCLE_PLAYERS", {
			ButtonMap.button_page_up,
			ButtonMap.button_page_down
		}, f0_local0 )
		f77_local0.addHelpText( 1, "ESPORTS_CYCLE_LOADOUT", {
			ButtonMap.button_end
		}, f0_local0 )
	end
	f77_local0.addHelpText( 1, "ESPORTS_BROWSE_PLAYERS", {
		ButtonMap.button_ins,
		ButtonMap.button_del,
		ButtonMap.button_action
	}, f0_local1 )
	f77_local0.addHelpText( 2, "ESPORTS_CHANGE_VIEW", {
		ButtonMap.button_alt2
	}, f0_local0 )
	f77_local0.addHelpText( 2, "ESPORTS_MINIMAP", {
		ButtonMap.button_alt1
	}, f0_local1 )
	f77_local0.addHelpText( 3, "ESPORTS_TOGGLE_LARGE_SCOREBOARD", {
		ButtonMap.button_right_trigger
	}, f0_local0 )
	f77_local0.addHelpText( 3, "ESPORTS_TOGGLE_SCOREBOARD", {
		ButtonMap.button_select
	}, f0_local0 )
	f77_local0.addHelpText( 3, "ESPORTS_HIDE_HELPER", {
		ButtonMap.button_start
	}, f0_local1 )
	f77_local0.addHelpText( 1, "ESPORTS_COD_VISION", {
		ButtonMap.button_home
	}, f0_local0 )
	if currentView ~= Views.Free then
		local f77_local1 = ""
		if mpHudEnabled then
			f77_local1 = "ESPORTS_HIDE_PLAYER_HUD"
		else
			f77_local1 = "ESPORTS_SHOW_PLAYER_HUD"
		end
		f77_local0.addHelpText( 2, f77_local1, {
			ButtonMap.button_shoulderr
		}, f0_local1 )
	end
	return f77_local0
end

function help_controller( f78_arg0 )
	local f78_local0 = help_lines()
	f78_local0.addHelpText( 1, "ESPORTS_HIDE_HELPER", {
		ButtonMap.button_secondary
	}, f0_local0 )
	if mapZoomMode ~= MapZoomModes.FullScreen then
		f78_local0.addHelpText( 2, "ESPORTS_CYCLE_PLAYERS", {
			ButtonMap.button_dpad_up,
			ButtonMap.button_dpad_down
		}, f0_local0 )
		f78_local0.addHelpText( 2, "ESPORTS_CYCLE_LOADOUT", {
			ButtonMap.button_dpad_left,
			ButtonMap.button_dpad_right
		}, f0_local0 )
		local f78_local1 = 1 + currentView % Views.Max
		local f78_local2 = ""
		if f78_local1 == Views.FirstPerson then
			f78_local2 = "ESPORTS_FIRST_PERSON"
		elseif f78_local1 == Views.ThirdPerson then
			f78_local2 = "ESPORTS_THIRD_PERSON"
		elseif f78_local1 == Views.Free then
			f78_local2 = "ESPORTS_FREE_CAMERA"
		end
		f78_local0.addHelpText( 1, f78_local2, {
			ButtonMap.button_alt2
		}, f0_local0 )
	end
	f78_local0.addHelpText( 1, "ESPORTS_MINIMAP", {
		ButtonMap.button_left_trigger
	}, f0_local0 )
	f78_local0.addHelpText( 1, "ESPORTS_COD_VISION", {
		ButtonMap.button_alt1
	}, f0_local0 )
	f78_local0.addHelpText( 1, "ESPORTS_TOGGLE_LARGE_SCOREBOARD", {
		ButtonMap.button_select
	}, f0_local0 )
	local f78_local1 = ""
	if scoreMode == ScoreModes.Small and f78_arg0 and f78_arg0.mlgHUD and f78_arg0.mlgHUD.hudContainer and f78_arg0.mlgHUD.hudContainer.hud and f78_arg0.mlgHUD.hudContainer.hud:isScoreboardOpen() then
		f78_local1 = "ESPORTS_UNFOCUS_SCOREBOARD"
	else
		f78_local1 = "ESPORTS_FOCUS_SCOREBOARD"
	end
	f78_local0.addHelpText( 1, f78_local1, {
		ButtonMap.button_right_trigger
	}, f0_local0 )
	if currentView ~= Views.Free then
		local f78_local2 = ""
		if mpHudEnabled then
			f78_local2 = "ESPORTS_HIDE_PLAYER_HUD"
		else
			f78_local2 = "ESPORTS_SHOW_PLAYER_HUD"
		end
		f78_local0.addHelpText( 1, f78_local2, {
			ButtonMap.button_shoulderr
		}, f0_local0 )
	end
	return f78_local0
end

function help()
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		height = 80,
		bottom = 1,
		left = -1,
		right = 1
	} )
	self.id = "help"
	local f79_local1 = function ( f80_arg0, f80_arg1 )
		f80_arg0:closeChildren()
		local self = LUI.UIBackgroundPanel.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0
		} )
		self.id = "blurBG"
		f80_arg0:addElement( self )
		local f80_local1 = LUI.UIImage.new( {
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
			alpha = 0.25
		} )
		f80_local1.id = "darken"
		f80_arg0:addElement( f80_local1 )
		if CoD.UsingController() then
			f80_arg0:addElement( help_controller( f80_arg0 ) )
		else
			f80_arg0:addElement( help_keyboard() )
		end
	end
	
	self:registerEventHandler( "rebuild_help", f79_local1 )
	self:registerEventHandler( "map_zoom_change", MBh.EmitEvent( "rebuild_help" ) )
	self:registerEventHandler( "view_change", MBh.EmitEvent( "rebuild_help" ) )
	self:registerEventHandler( "scoreboard_state_change", MBh.EmitEvent( "rebuild_help" ) )
	self:registerEventHandler( "mlg_hud_enabled_change", MBh.EmitEvent( "rebuild_help" ) )
	f79_local1( self )
	return self
end

function OpenPauseMenu( f81_arg0, f81_arg1 )
	assert( f81_arg0.mlgHUD )
	f81_arg0:dispatchEventToRoot( {
		name = "toggle_pause"
	} )
end

knownState = {
	isKillCam = nil,
	userPreferences = {}
}
function MLGHudControls()
	local self = LUI.UIBindButton.new()
	if CoD.UsingController() then
		self:registerEventHandler( "gamepad_button", function ( element, event )
			if IsPostGame() or Engine.GetLuiInUse() or knownState.isKillCam then
				return false
			elseif (event.button == "up" or event.button == "down" or event.button == "left" or event.button == "right") and event.qualifier ~= "dpad" then
				return false
			elseif event.button == "primary" then
				return FollowSelectedPlayer( element, event )
			else
				LUI.UIBindButton.GamepadButton( element, event )
				return true
			end
		end )
		local f82_local1 = function ( f84_arg0 )
			local f84_local0 = assert
			local f84_local1
			if f84_arg0 < 0 or f84_arg0 > 3 then
				f84_local1 = false
			else
				f84_local1 = true
			end
			f84_local0( f84_local1, "Invalid camera preset requested" )
			return function ( f85_arg0, f85_arg1 )
				if scoreMode == ScoreModes.Small and f85_arg0.mlgHUD.hudContainer.hud:isScoreboardOpen() then
					if f85_arg1.name == "button_up" then
						MoveScoreboardCursor( f85_arg0, -1 )
					elseif f85_arg1.name == "button_down" then
						MoveScoreboardCursor( f85_arg0, 1 )
					end
				elseif f85_arg1.name == "button_up" then
					FollowPrev( f85_arg0, f85_arg1 )
				elseif f85_arg1.name == "button_down" then
					FollowNext( f85_arg0, f85_arg1 )
				end
			end
			
		end
		
		self:registerEventHandler( "button_secondary", ToggleOverlays )
		self:registerEventHandler( "button_alt1", function ()
			MLG.TogglePlayerOutlines()
		end )
		self:registerEventHandler( "button_alt2", function ( element, event )
			ChangeView( element, nil )
		end )
		self:registerEventHandler( "button_left_trigger", CycleMapZoom )
		self:registerEventHandler( "button_start", OpenPauseMenu )
		self:registerEventHandler( "button_select", ToggleLargeScoreboard )
		self:registerEventHandler( "button_right_trigger", ToggleSmallScoreboard )
		self:registerEventHandler( "button_shoulderr", ToggleMPHud )
		self:registerEventHandler( "button_shoulderl", ToggleMLGIconClear )
		self:registerEventHandler( "button_up", f82_local1( 0 ) )
		self:registerEventHandler( "button_down", f82_local1( 2 ) )
		self:registerEventHandler( "button_right", NextLoadoutTab )
		self:registerEventHandler( "button_left", PreviousLoadoutTab )
	else
		self:registerEventHandler( "gamepad_button", function ( element, event )
			if event.down then
				if event.button == "page_up" or event.button == "page_down" or event.button == "ins" or event.button == "del" or event.button == "home" or event.button == "end" then
					element:processEvent( {
						name = event.button
					} )
					return true
				elseif event.button == "primary" then
					return FollowSelectedPlayer( element, event )
				end
			end
			return LUI.UIBindButton.GamepadButton( element, event )
		end )
		self:registerEventHandler( "button_alt2", function ( element, event )
			ChangeView( element, nil )
		end )
		self:registerEventHandler( "button_select", ToggleSmallScoreboard )
		self:registerEventHandler( "button_start", ToggleOverlays )
		self:registerEventHandler( "button_alt1", CycleMapZoom )
		self:registerEventHandler( "page_up", FollowPrev )
		self:registerEventHandler( "page_down", FollowNext )
		self:registerEventHandler( "ins", function ( element, event )
			MoveScoreboardCursor( element, -1 )
		end )
		self:registerEventHandler( "del", function ( element, event )
			MoveScoreboardCursor( element, 1 )
		end )
		self:registerEventHandler( "home", function ()
			MLG.TogglePlayerOutlines()
		end )
		self:registerEventHandler( "end", NextLoadoutTab )
		self:registerEventHandler( "button_shoulderr", ToggleMPHud )
		self:registerEventHandler( "button_shoulderl", ToggleMLGIconClear )
		self:registerEventHandler( "button_right_trigger", ToggleLargeScoreboard )
	end
	return self
end

function OnRoundStart( f93_arg0, f93_arg1 )
	if not (Game.GetPlayerClientnum() ~= Game.GetPlayerstateClientnum()) then
		currentView = Views.Free
	elseif MLG.IsThirdPerson() then
		currentView = Views.ThirdPerson
	else
		currentView = Views.FirstPerson
	end
	local f93_local0 = knownState.userPreferences
	if f93_local0.mapZoomMode then
		SetMapZoomMode( f93_arg0, f93_local0.mapZoomMode )
	else
		SetMapZoomMode( f93_arg0, mapZoomMode )
	end
	if f93_local0.view then
		ChangeView( f93_arg0, f93_local0.view )
	else
		ChangeView( f93_arg0, currentView )
	end
	if f93_local0.loadoutTab then
		SetLoadoutTab( f93_arg0, f93_local0.loadoutTab )
	else
		SetLoadoutTab( f93_arg0, loadoutTab )
	end
	if f93_local0.scoreMode == 1 then
		ClearScoreboard( f93_arg0 )
	elseif f93_local0.scoreMode then
		SetScoreMode( f93_arg0, f93_local0.scoreMode )
	else
		SetScoreMode( f93_arg0, scoreMode )
	end
	if currentView ~= Views.Free and f93_local0.clientNum then
		MLG.FollowClientnum( f93_local0.clientNum )
	else
		
	end
end

followedClientNum = -1
function UpdateTimer( f94_arg0, f94_arg1 )
	assert( f94_arg0.hudContainer )
	if Game.InKillCam() ~= knownState.isKillCam then
		knownState.isKillCam = Game.InKillCam()
		UpdateHUDVisibility( f94_arg0 )
		f94_arg0:processEvent( {
			name = "killcam_change",
			value = knownState.isKillCam
		} )
	end
	local f94_local0 = MLG.GetFollowedClientNum() or -1
	if f94_local0 ~= followedClientNum then
		followedClientNum = f94_local0
		if followedClientNum >= 0 and not knownState.isKillCam then
			knownState.userPreferences.clientNum = f94_local0
		end
	end
end

function UpdateHUDVisibility( f95_arg0 )
	local f95_local0 = Engine.GetLuiRoot()
	local f95_local1 = f95_local0:AnyActiveMenusInStack()
	local f95_local2 = IsPostGame()
	local f95_local3 = knownState.isKillCam
	local f95_local4 = Game.GetPlayerClientnum() ~= Game.GetPlayerstateClientnum()
	local f95_local5 = f95_local2 or f95_local1 or f95_local3
	local f95_local6 = {
		[f95_arg0.largeScoreboard] = true,
		[f95_arg0.help] = currentOverlay ~= Overlays.None,
		[f95_arg0.largeMap] = mapZoomMode ~= MapZoomModes.Standard
	}
	local f95_local7 = f95_arg0.loadout
	local f95_local8 = f95_local4
	local f95_local9
	if currentView == Views.Free or mapZoomMode == MapZoomModes.FullScreen or loadoutTab == LoadoutTabs.None then
		f95_local9 = false
	else
		f95_local9 = f95_local8 and true
	end
	f95_local6[f95_local7] = f95_local9
	for f95_local16, f95_local11 in pairs( f95_local6 ) do
		if f95_local11 then
			f95_local11 = not f95_local5
		end
		if f95_local16.visible ~= f95_local11 then
			local f95_local12 = f95_local16
			local f95_local13 = f95_local16.animateToState
			local f95_local14
			if f95_local11 then
				f95_local14 = "default"
				if not f95_local14 then
				
				else
					local f95_local15
					if f95_local16 == f95_arg0.largeMap then
						f95_local15 = 0
						if not f95_local15 then
						
						else
							f95_local13( f95_local12, f95_local14, f95_local15 )
							f95_local16.visible = f95_local11
						end
					end
					f95_local15 = 150
				end
			end
			f95_local14 = "hidden"
		end
	end
end

function addWidget( f96_arg0, f96_arg1, f96_arg2, f96_arg3 )
	f96_arg2.mlgHUD = f96_arg0
	local self = LUI.UIElement.new()
	self.id = "wrapper_for_" .. f96_arg2.id
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 1
	} )
	if f96_arg3 then
		self:animateToState( "hidden" )
	else
		self:animateToState( "default" )
	end
	self:addElement( f96_arg2 )
	if f96_arg1 then
		f96_arg0.static:addElement( self )
	else
		f96_arg0.scalable:addElement( self )
	end
	return self
end

function initControls( f97_arg0 )
	if f97_arg0.bind then
		f97_arg0.bind:close()
		f97_arg0.bind = nil
	end
	f97_arg0.bind = MLGHudControls()
	f97_arg0.bind.mlgHUD = f97_arg0
	f97_arg0:addElement( f97_arg0.bind )
end

function MLGHud( f98_arg0 )
	local self = LUI.UIElement.new()
	self.mlgHUD = self
	self.hudContainer = f98_arg0
	self.id = "MLGHud"
	self.addWidget = addWidget
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	self:registerEventHandler( "init_hud", OnRoundStart )
	self:registerEventHandler( "update_mlg_hud_visibility", UpdateHUDVisibility )
	self:registerEventHandler( "non_empty_menu_stack", UpdateHUDVisibility )
	self:registerEventHandler( "empty_menu_stack", function ( element, event )
		UpdateHUDVisibility( element, event )
		initControls( self )
		self:processEvent( {
			name = "rebuild_help"
		} )
	end )
	self:registerDvarHandler( "ui_game_state", UpdateHUDVisibility )
	self.scalable = LUI.UIElement.new()
	self.scalable.id = "scalable"
	self:addElement( self.scalable )
	local f98_local1 = function ()
		local f100_local0, f100_local1, f100_local2, f100_local3 = GameX.GetAdjustedSafeZoneSize()
		local f100_local4 = 15
		self.scalable:registerAnimationState( "current", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			left = f100_local0 + f100_local4,
			top = f100_local1 + f100_local4,
			right = f100_local2 - f100_local4,
			bottom = f100_local3 - f100_local4
		} )
		self.scalable:animateToState( "current" )
	end
	
	self:registerEventHandler( "update_hud_margins", f98_local1 )
	f98_local1()
	self.static = LUI.UIElement.new()
	self.static.id = "static"
	self.static:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.static:animateToState( "default" )
	self:addElement( self.static )
	self.loadout = self:addWidget( true, loadout(), true )
	self.largeMap = self:addWidget( false, large_map() )
	self.largeScoreboard = self:addWidget( false, large_scoreboard() )
	self.help = self:addWidget( true, help() )
	initControls( self )
	local f98_local2 = LUI.UITimer.new( 60, {
		name = "timer_update",
		dispatchChildren = true
	}, nil, false, element, false )
	f98_local2.id = "updateTimer"
	self:addElement( f98_local2 )
	self:registerEventHandler( "timer_update", UpdateTimer )
	OnRoundStart( self )
	self:processEvent( {
		name = "playerstate_client_changed"
	} )
	local f98_local3 = table.insert
	local f98_local4 = Engine.GetLuiRoot()
	f98_local3( f98_local4.inputHungryElements, self )
	return self
end

LUI.MenuBuilder.registerType( "mlg_hud", MLGHud )
LockTable( _M )
