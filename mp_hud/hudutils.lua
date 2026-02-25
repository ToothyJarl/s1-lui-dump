ScoreboardShared = {
	TeamScoreFont = CoD.TextSettings.BodyFont,
	TeamScoreFontBold = CoD.TextSettings.BodyFontBold,
	HeaderFont = CoD.TextSettings.BodyFontBold18,
	HeaderColor = {
		r = 1,
		g = 1,
		b = 1
	},
	HeaderAlpha = 0.5,
	CellFont = CoD.TextSettings.TitleFontTinyBold,
	CellColor = {
		r = 1,
		g = 1,
		b = 1
	},
	CellAlpha = 1
}
if CoD.UseZombiesStyle then
	ScoreboardShared.HeaderFont = CoD.TextSettings.zmHeaderFontSmall
	ScoreboardShared.TeamScoreFont = ScoreboardShared.HeaderFont
	ScoreboardShared.HeaderAlpha = 1
	ScoreboardShared.CellFont = CoD.TextSettings.TitleFontTiny
end
ZombiesCharIcons = {
	"hud_player_security",
	"hud_player_exec",
	"hud_player_it",
	"hud_player_janitor"
}
ZombiesArkCharIcons = {
	"hud_player_security",
	"hud_player_exec",
	"hud_player_it",
	"hud_player_pilot"
}
function GetZombiesCharIcons( f1_arg0 )
	if f1_arg0 == "mp_zombie_ark" or f1_arg0 == "mp_zombie_h2o" then
		return ZombiesArkCharIcons
	else
		return ZombiesCharIcons
	end
end

SplashTable = {
	File = "mp/splashTable.csv",
	Cols = {
		Ref = 0,
		Name = 1,
		Desc = 2,
		Image = 3,
		Duration = 4,
		Red = 5,
		Green = 6,
		Blue = 7,
		Alpha = 8,
		Sound = 9,
		DontKnow = 10,
		SplashType = 11
	}
}
IntelChallengesTable = {
	File = "mp/intelChallenges.csv",
	Cols = {
		Ref = 0,
		Name = 1,
		Reward = 2,
		Target = 3,
		Available = 4
	}
}
KillCamAbilitiesBitMaskTable = {
	File = "mp/killCamAbilitiesBitMaskTable.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		BitMask = 2
	}
}
XPEventTable = {
	File = "mp/xp_event_table.csv",
	Cols = {
		Ref = 0,
		PlaySplash = 1,
		GiveScore = 2,
		ScoreCallout = 3
	}
}
HordeIconsTable = {
	File = "mp/hordeIcons.csv",
	Cols = {
		Index = 0,
		Ref = 1,
		Name = 2,
		Image = 3,
		Misc = 4
	}
}
HordeMenuTable = {
	File = "mp/hordeMenus.csv",
	Cols = {
		Index = 0,
		Type = 1,
		Ref = 2,
		Icon = 3,
		Text = 4,
		Desc = 5,
		Cost = 6,
		Unlock = 7,
		Modules = 8
	}
}
HordeInfoSplashTable = {
	File = "mp/hordeInfoSplash.csv",
	Cols = {
		Index = 0,
		Type = 1,
		Title = 2,
		Text = 3
	}
}
WeaponClasses = {
	Rifle = 0,
	Sniper = 1,
	MG = 2,
	SMG = 3,
	Spread = 4,
	Pistol = 5,
	Grenade = 6,
	RocketLauncher = 7,
	Turret = 8,
	ThrowingKnife = 9,
	NonPlayer = 10,
	Item = 11,
	Cone = 12,
	Beam = 13,
	Shield = 14,
	Hover = 15,
	Cloak = 16,
	Ping = 17,
	Repulsor = 18,
	Adrenaline = 19,
	Health = 20,
	Mute = 21,
	Underwater = 22,
	Ball = 23
}
WeaponOverlaysTable = {
	File = "mp/weaponOverlays.csv",
	Cols = {
		Index = 0,
		SimpleName = 1,
		BackgroundBlur = 2,
		Reticule = 3,
		Vignette = 4,
		TargetMarker = 5,
		BackgroundOverlay = 6
	}
}
ExoBatteryOmnvars = {
	ExoBattery_0 = {
		level = "ui_exo_battery_level0",
		req = "exo_ability_nrg_req0",
		total = "exo_ability_nrg_total0",
		toggle = "ui_exo_battery_toggle0",
		icon = "ui_exo_battery_iconA"
	},
	ExoBattery_1 = {
		level = "ui_exo_battery_level1",
		req = "exo_ability_nrg_req1",
		total = "exo_ability_nrg_total1",
		toggle = "ui_exo_battery_toggle1",
		icon = "ui_exo_battery_iconB"
	}
}
function ExtractClanTag( f2_arg0 )
	local f2_local0 = ""
	local f2_local1 = f2_arg0
	if Engine.IsConsoleGame() and string.sub( f2_local1, 1, 1 ) == "[" then
		local f2_local2 = string.find( f2_local1, "]" )
		if f2_local2 then
			f2_local0 = string.sub( f2_local1, 1, f2_local2 )
			f2_local1 = string.sub( f2_local1, f2_local2 + 1 )
		end
	end
	return f2_local0, f2_local1
end

function IsGameTypeRoundBased( f3_arg0 )
	assert( f3_arg0 )
	return Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f3_arg0, GameTypesTable.Cols.RoundBased ) == "1"
end

function IsMLGMatch()
	return Engine.GetDvarBool( "xblive_competitionmatch" )
end

function ScoreboardTruncate( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = ScoreboardShared.CellFont
	local f5_local1, f5_local2, f5_local3, f5_local4 = GetTextDimensions( f5_arg0, f5_local0.Font, f5_local0.Height )
	if f5_arg1 < f5_local3 then
		f5_arg0 = string.sub( f5_arg0, 1, f5_arg2 ) .. Engine.Localize( "@MENU_ELLIPSIS" )
	end
	return f5_arg0
end

function GetMapName()
	local f6_local0 = ""
	local f6_local1 = Engine.GetDvarString( "ui_mapname" )
	if f6_local1 then
		f6_local0 = Game.GetMapDisplayName( f6_local1 )
	end
	return f6_local0
end

function GetGameModeName()
	local f7_local0 = nil
	local f7_local1 = Engine.GetOnlineGame()
	if f7_local1 then
		f7_local1 = not Engine.GetDvarBool( "xblive_privatematch" )
	end
	if Engine.IsZombiesMode() == false and f7_local1 then
		f7_local0 = Playlist.GetPlaylistName( Playlist.GetPlaylistIdFromNum( Engine.GetDvarInt( "playlist" ) ) )
	else
		local f7_local2 = GameX.GetGameMode()
		f7_local0 = Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f7_local2, GameTypesTable.Cols.Name ) )
		if MatchRules.IsUsingMatchRulesData() and MatchRules.GetData( "modePrefix" ) == "cl_" then
			local f7_local3 = Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f7_local2, GameTypesTable.Cols.ClassicName )
			if f7_local3 and #f7_local3 > 0 then
				f7_local0 = Engine.Localize( f7_local3 )
			end
		end
	end
	return f7_local0
end

function GetEnemyTeam( f8_arg0 )
	if f8_arg0 == Teams.free then
		return Teams.free
	elseif f8_arg0 == Teams.allies then
		return Teams.axis
	elseif f8_arg0 == Teams.axis then
		return Teams.allies
	else
		assert( false, "Unexpected team" )
	end
end

function CanChangeTeam()
	local f9_local0 = GameX.GetGameMode()
	local f9_local1
	if f9_local0 ~= "aliens" and Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f9_local0, GameTypesTable.Cols.TeamChoice ) == "1" == true and GameX.IsRankedMatch() == false then
		f9_local1 = not MLG.IsMLGSpectator()
	else
		f9_local1 = false
	end
	return f9_local1
end

function AreKillstreaksEquipped()
	for f10_local0 = 0, 4, 1 do
		if Game.GetOmnvar( "ks_icon" .. tostring( f10_local0 ) ) ~= 0 then
			return true
		end
	end
	return false
end

function HUDSpacer( f11_arg0 )
	local f11_local0 = LUI.UIImage.new
	local f11_local1 = {}
	local f11_local2 = RegisterMaterial
	local f11_local3
	if f11_arg0 then
		f11_local3 = "hud_divider_vertical"
		if not f11_local3 then
		
		else
			f11_local1.material = f11_local2( f11_local3 )
			f11_local1.topAnchor = f11_arg0
			f11_local1.bottomAnchor = f11_arg0
			f11_local1.leftAnchor = not f11_arg0
			f11_local1.rightAnchor = not f11_arg0
			f11_local1.top = 0
			if f11_arg0 then
				f11_local2 = 0
				if not f11_local2 then
				
				else
					f11_local1.bottom = f11_local2
					f11_local1.left = 0
					if not f11_arg0 then
						f11_local2 = 0
						if not f11_local2 then
						
						else
							f11_local1.right = f11_local2
							if f11_arg0 then
								f11_local2 = 2
								if not f11_local2 then
								
								else
									f11_local1.width = f11_local2
									if not f11_arg0 then
										f11_local2 = 2
										if not f11_local2 then
										
										else
											f11_local1.height = f11_local2
											f11_local1.alpha = 0.15
											f11_local0 = f11_local0( f11_local1 )
											f11_local0.id = "spacer"
											return f11_local0
										end
									end
									f11_local2 = nil
								end
							end
							f11_local2 = nil
						end
					end
					f11_local2 = nil
				end
			end
			f11_local2 = nil
		end
	end
	f11_local3 = "hud_divider_horizontal"
end

function CalculatePlayerCardWidthAndScale( f12_arg0, f12_arg1 )
	local f12_local0 = LUI.Playercard.Layouts[f12_arg0]
	local f12_local1 = f12_local0.width
	local f12_local2 = f12_local0.height
	return f12_arg1 * f12_local1 / f12_local2, f12_arg1 / f12_local2 - 1
end

function UpdatePlayerCard( f13_arg0, f13_arg1 )
	local f13_local0 = Game.GetPlayerstateClientnum()
	if f13_arg0.currentClientNum ~= f13_local0 then
		local f13_local1 = nil
		if f13_local0 >= 0 then
			f13_local1 = Game.GetPlayerScoreInfo( f13_local0 )
		end
		if f13_local1 and Game.GetPlayerClientnum() ~= f13_local0 then
			local f13_local2 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"opening",
					150
				},
				{
					"active",
					150
				}
			} )
			f13_local2( f13_arg0 )
			f13_arg0:processEvent( {
				name = "update_playercard_for_clientnum",
				clientNum = f13_local0
			} )
		else
			f13_arg0:animateToState( "default", 0 )
		end
		f13_arg0.currentClientNum = f13_local0
	end
end

function PlayerCard( f14_arg0, f14_arg1, f14_arg2 )
	local f14_local0 = LUI.MenuBuilder.BuildRegisteredType( "playercard" )
	local f14_local1, f14_local2 = CalculatePlayerCardWidthAndScale( f14_local0.card.layoutName, f14_arg0 )
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = f14_arg2,
		left = f14_arg1,
		right = 0,
		scale = f14_local2
	} )
	self.id = "playercard"
	local f14_local4 = LUI.UIElement.new()
	f14_local4.id = "spectatorPlayerCard"
	f14_local4:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		bottom = 0,
		left = -512,
		height = f14_arg0,
		width = f14_local1,
		alpha = 0
	} )
	f14_local4:registerAnimationState( "opening", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		bottom = 0,
		left = -(f14_local1 / 2) + 10,
		height = f14_arg0,
		width = f14_local1,
		alpha = 1
	} )
	f14_local4:registerAnimationState( "active", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		bottom = 0,
		left = -(f14_local1 / 2),
		height = f14_arg0,
		width = f14_local1,
		alpha = 1
	} )
	f14_local4:animateToState( "default", 0 )
	f14_local4:registerEventHandler( "refresh_playercard", UpdatePlayerCard )
	f14_local4:addElement( f14_local0 )
	self:addElement( f14_local4 )
	return self
end

function HudGetRoundBestStat( f15_arg0 )
	return Engine.GetPlayerDataEx( -1, CoD.StatsGroup.Common, "round", "awards", f15_arg0 )
end

function HudGetPersonalBestStat( f16_arg0 )
	return Engine.GetPlayerDataEx( -1, CoD.StatsGroup.Common, "bests", f16_arg0 )
end

function SanitizeTeamAndRank( f17_arg0, f17_arg1 )
	local f17_local0 = Game.GetNumPlayersOnTeam( f17_arg0 )
	if f17_arg1 <= 0 or f17_local0 < f17_arg1 then
		if Game.GetNumPlayersOnTeam( GetEnemyTeam( f17_arg0 ) ) > 0 then
			f17_local0 = Game.GetNumPlayersOnTeam( GetEnemyTeam( f17_arg0 ) )
		end
		if f17_arg1 <= 0 then
			f17_arg1 = f17_local0
		else
			f17_arg1 = 1
		end
	end
	return f17_arg0, f17_arg1
end

function IsUsingLeftyButtonsLayout()
	if not CoD.UsingController() then
		return false
	else
		local f18_local0 = {
			buttons_lefty = true,
			buttons_lefty_alt = true
		}
		local f18_local1 = Engine.GetLuiRoot()
		assert( f18_local1 )
		assert( f18_local1.m_controllerIndex )
		return f18_local0[Engine.GetProfileData( "gpadButtonsConfig" )] ~= nil
	end
end

function GetPrivateMatchSpectateAllowedLevel()
	local f19_local0 = MatchRules.GetData( "commonOption", "spectateModeAllowed" )
	if Engine.GetDvarBool( "xblive_competitionmatch" ) and Engine.GetDvarBool( "xblive_privatematch" ) then
		f19_local0 = 0
	end
	if f19_local0 == nil then
		f19_local0 = Engine.GetDvarInt( "scr_game_spectatetype" )
	end
	return f19_local0
end

hordePlayerPerks = {}
hordeScorestreakUpgrades = {}
