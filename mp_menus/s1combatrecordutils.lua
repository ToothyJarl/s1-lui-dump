CombatRecordBaseWidth = 890
CombatRecordBaseLeft = 250
CombatRecordBaseTop = LUI.MenuTemplate.ListTop
CombatRecordBaseHeight = 532
MenuBaseLeft = 0
CombatRecord = {
	SmallFont = CoD.TextSettings.TitleFontTinyBold,
	PanelDimensions = {
		left = CombatRecordBaseLeft,
		width = CombatRecordBaseWidth,
		top = CombatRecordBaseTop,
		height = CombatRecordBaseHeight
	},
	MenuDimensions = {
		left = MenuBaseLeft,
		width = CombatRecordBaseWidth + CombatRecordBaseLeft - MenuBaseLeft,
		top = CombatRecordBaseTop,
		height = CombatRecordBaseHeight
	},
	GameModes = {
		X = 0,
		Y = 50,
		Width = 282,
		Height = 100,
		XSkip = 304,
		YSkip = 120,
		Image = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0,
				width = 100,
				top = 0,
				height = 100
			}
		},
		TextTitle = {
			Rect = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 110,
				width = 172,
				top = 0,
				height = 20
			}
		},
		Stats = {
			X1 = 110,
			X2 = 230,
			Y = 20,
			Width1 = 120,
			Width2 = 52,
			Height = 18,
			YSkip = 20
		}
	},
	AwardsTable = {
		File = "mp/awardTable.csv",
		Cols = {
			IsMedal = 0,
			ReferenceName = 1,
			Icon = 2,
			Title = 3,
			Desc = 4,
			AwardType = 7
		}
	},
	PerkTable = {
		File = "mp/perkTable.csv",
		Cols = {
			Ref = 1,
			Name = 2,
			Image = 10
		}
	}
}
CareerStatsType = {
	INT_COUNTER = 1,
	INT_PERCENT_OF_100 = 2,
	INT_TIME_IN_SECS_WORDS = 3,
	INT_TIME_IN_SECS_LETTERS = 4,
	RATIO = 5,
	INT_DECIMAL_PERCENT = 6,
	NA_ZERO = 7
}
CombatRecord.CreateInfoPanel = function ( f1_arg0 )
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = CombatRecord.PanelDimensions.left,
		width = CombatRecord.PanelDimensions.width,
		top = CombatRecord.PanelDimensions.top,
		height = CombatRecord.PanelDimensions.height
	} )
	self.controller = f1_arg0
	return self
end

CombatRecord.GetRankInfo = function ( f2_arg0 )
	local f2_local0 = {
		prestige = 0,
		experience = 0
	}
	if Engine.DoWeHaveStats( f2_arg0 ) == true then
		f2_local0.prestige = Engine.GetPlayerDataEx( f2_arg0, CoD.StatsGroup.Ranked, "prestige" ) or 0
		f2_local0.experience = Engine.GetPlayerDataMPXP( f2_arg0 ) or 0
	end
	f2_local0.maxRank = Rank.GetMaxRank()
	f2_local0.maxExperience = Rank.GetRankMaxXP( f2_local0.maxRank, f2_local0.prestige )
	if f2_local0.maxExperience < f2_local0.experience then
		f2_local0.experience = f2_local0.maxExperience
	end
	f2_local0.rank = Lobby.GetRankForXP( f2_local0.experience )
	f2_local0.experience1 = Rank.GetRankMinXP( f2_local0.rank )
	local f2_local1
	if f2_local0.maxRank < f2_local0.rank + 1 then
		f2_local1 = f2_local0.maxRank
		if not f2_local1 then
		
		else
			f2_local0.rank2 = f2_local1
			if f2_local0.maxExperience < Rank.GetRankMaxXP( f2_local0.rank, f2_local0.prestige ) then
				f2_local1 = f2_local0.maxExperience
				if not f2_local1 then
				
				else
					f2_local0.experience2 = f2_local1
					f2_local0.displayRankNum1 = Rank.GetRankDisplay( f2_local0.rank, Engine.IsAliensMode() and CoD.PlayMode.Aliens or CoD.PlayMode.Core )
					f2_local0.displayRankString1 = Rank.GetFullRank( f2_local0.rank )
					if f2_local0.rank < f2_local0.maxRank then
						f2_local0.displayRankString2 = Rank.GetFullRank( f2_local0.rank2 )
					elseif f2_local0.prestige < Rank.GetMasterPrestigeLevel() then
						f2_local0.displayRankString2 = Engine.Localize( "@LUA_MP_FRONTEND_PRESTIGE_NUM", f2_local0.prestige + 1 )
					else
						f2_local0.displayRankString2 = Engine.Localize( "@LUA_MP_FRONTEND_MASTER_PRESTIGE_NUM", AAR.PrestigeToGrandMasterPrestigeLevel( f2_local0.prestige + 1 ) )
					end
					return f2_local0
				end
			end
			f2_local1 = Rank.GetRankMaxXP( f2_local0.rank, f2_local0.prestige )
		end
	end
	f2_local1 = f2_local0.rank + 1
end

CombatRecord.AddTitleText = function ( f3_arg0 )
	local self = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 15,
		width = 200,
		top = 5,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		alignment = LUI.Alignment.Left,
		color = grey_25
	} )
	self:setText( f3_arg0 )
	return self
end

CombatRecord.AddPlayerCardPanel = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	local self = LUI.UIBackgroundPanel.new( f4_arg0 )
	self:addElement( LUI.Playercard.new( {
		scale = f4_arg2
	}, {
		gamertag = Engine.GetUsernameByController( f4_arg1 ),
		clantag = Engine.GetProfileDataUseEliteClanTag( f4_arg1 ) and Clan.GetTag( f4_arg1 ) or Engine.GetCustomClanTag( f4_arg1 ),
		background = Cao.GetCallingCard( f4_arg1 ),
		xuid = Engine.GetXUIDByController( f4_arg1 )
	} ) )
	if f4_arg3 then
		self:addElement( CombatRecord.AddTitleText( f4_arg3 ) )
	end
	return self
end

CombatRecord.AddProgressBar = function ( f5_arg0 )
	local f5_local0 = 250
	local f5_local1 = 3
	local f5_local2 = (f5_arg0.experience - f5_arg0.experience1) / (f5_arg0.experience2 - f5_arg0.experience1) * (f5_local0 - f5_local1 * 2)
	local self = LUI.UIElement.new( CoD.CreateState( -f5_local0 / 2, 0, f5_local0 / 2, 10, CoD.AnchorTypes.Top ) )
	self:addElement( LUI.UIBorder.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		color = Colors.grey_4,
		borderThickness = 1
	} ) )
	self:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 2,
		bottom = -2,
		left = f5_local1,
		width = f5_local2,
		material = RegisterMaterial( "white" )
	} ) )
	return self
end

CombatRecord.AddCurrentRankPanel = function ( f6_arg0, f6_arg1, f6_arg2 )
	local self = LUI.UIBackgroundPanel.new( f6_arg0 )
	local f6_local1 = LUI.UIVerticalList.new
	local f6_local2 = {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0
	}
	local f6_local3
	if f6_arg2 then
		f6_local3 = 10
		if not f6_local3 then
		
		else
			f6_local2.top = f6_local3
			f6_local2.right = 0
			f6_local2.bottom = 0
			f6_local2.spacing = 6
			f6_local1 = f6_local1( f6_local2 )
			f6_local2 = CombatRecord.GetRankInfo( f6_arg1 )
			f6_local1:addElement( LUI.UIImage.new( {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				left = -50,
				width = 100,
				top = 0,
				height = 100,
				material = RegisterMaterial( Rank.GetRankIcon( f6_local2.rank, f6_local2.prestige, Rank.GetCustomRankIcons( f6_local2.prestige, f6_local2.experience ) ) )
			} ) )
			local f6_local4 = LUI.UIText.new( {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				height = CombatRecord.SmallFont.Height,
				font = CombatRecord.SmallFont.Font,
				alignment = LUI.Alignment.Center
			} )
			f6_local4:setText( Engine.Localize( "LUA_MP_FRONTEND_COMBAT_RANK", f6_local2.displayRankString1 ) )
			f6_local1:addElement( f6_local4 )
			local f6_local5 = LUI.UIText.new( {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				height = CombatRecord.SmallFont.Height,
				font = CombatRecord.SmallFont.Font,
				alignment = LUI.Alignment.Center
			} )
			f6_local5:setText( Engine.Localize( "LUA_MP_FRONTEND_COMBAT_LEVEL", f6_local2.displayRankNum1 ) )
			f6_local1:addElement( f6_local5 )
			self:addElement( f6_local1 )
			if f6_arg2 then
				self:addElement( CombatRecord.AddTitleText( f6_arg2 ) )
			end
			return self
		end
	end
	f6_local3 = 2
end

CombatRecord.AddNextRankPanel = function ( f7_arg0, f7_arg1, f7_arg2 )
	local self = LUI.UIBackgroundPanel.new( f7_arg0 )
	local f7_local1 = LUI.UIVerticalList.new
	local f7_local2 = {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0
	}
	local f7_local3
	if f7_arg2 then
		f7_local3 = 10
		if not f7_local3 then
		
		else
			f7_local2.top = f7_local3
			f7_local2.right = 0
			f7_local2.bottom = 0
			f7_local2.spacing = 3
			f7_local1 = f7_local1( f7_local2 )
			f7_local2 = CombatRecord.GetRankInfo( f7_arg1 )
			f7_local3 = f7_local2.rank == Rank.GetMaxRank()
			local f7_local4 = f7_local2.prestige >= Lobby.GetMaxPrestigeLevel()
			local f7_local5 = f7_local2.experience < f7_local2.maxExperience
			local f7_local6 = LUI.UIImage.new
			local f7_local7 = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				left = -50,
				width = 100,
				top = 0,
				height = 100
			}
			local f7_local8
			if f7_local3 and not f7_local4 then
				f7_local8 = RegisterMaterial( Rank.GetRankIcon( 1, f7_local2.prestige + 1 ) )
				if not f7_local8 then
				
				else
					f7_local7.material = f7_local8
					if f7_local4 and f7_local3 then
						f7_local8 = 0
						if not f7_local8 then
						
						else
							f7_local7.alpha = f7_local8
							f7_local1:addElement( f7_local6( f7_local7 ) )
							if f7_local5 then
								f7_local1:addElement( CombatRecord.AddProgressBar( f7_local2 ) )
							end
							f7_local7 = ""
							if f7_local4 and f7_local3 then
								f7_local7 = Engine.Localize( "LUA_MP_FRONTEND_COMBAT_RECORD_MAX_PRESTIGE" )
							elseif not f7_local5 then
								f7_local7 = Engine.Localize( "LUA_MP_FRONTEND_COMBAT_RECORD_PRESTIGE" )
							else
								f7_local7 = Engine.Localize( "LUA_MP_FRONTEND_PROGRESS", f7_local2.displayRankString2 )
							end
							f7_local8 = LUI.UIText.new( {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								top = 0,
								height = CombatRecord.SmallFont.Height,
								font = CombatRecord.SmallFont.Font,
								alignment = LUI.Alignment.Center
							} )
							f7_local8:setText( f7_local7 )
							f7_local1:addElement( f7_local8 )
							local f7_local9 = LUI.UIText.new( {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								top = 0,
								height = CombatRecord.SmallFont.Height,
								font = CombatRecord.SmallFont.Font,
								alignment = LUI.Alignment.Center
							} )
							f7_local9:setText( Engine.Localize( "LUA_MP_FRONTEND_XP_PROGRESS", f7_local2.experience, f7_local2.experience2 ) )
							if f7_local5 then
								f7_local1:addElement( f7_local9 )
							end
							self:addElement( f7_local1 )
							if f7_arg2 then
								self:addElement( CombatRecord.AddTitleText( f7_arg2 ) )
							end
							return self
						end
					end
					f7_local8 = 1
				end
			end
			f7_local8 = RegisterMaterial( Rank.GetRankIcon( f7_local2.rank2, f7_local2.prestige, Rank.GetCustomRankIcons( f7_local2.prestige, f7_local2.experience2 ) ) )
		end
	end
	f7_local3 = 2
end

CombatRecord.CareerInfoVerticalList = function ( f8_arg0 )
	local self = LUI.UIVerticalList.new( CoD.CreateState( 0, 0, CombatRecord.MenuDimensions.width / 3, 0, CoD.AnchorTypes.TopBottomLeft ) )
	self.id = "careerInfoVL"
	self:addElement( CombatRecord.AddPlayerCardPanel( CoD.CreateState( 0, 0, 0, CombatRecord.MenuDimensions.height / 3, CoD.AnchorTypes.TopLeftRight ), f8_arg0, -0.5, Engine.Localize( "MENU_NAME" ) ) )
	self:addElement( CombatRecord.AddCurrentRankPanel( CoD.CreateState( 0, 0, 0, CombatRecord.MenuDimensions.height / 3, CoD.AnchorTypes.TopLeftRight ), f8_arg0, Engine.Localize( "LUA_MENU_CURRENT_RANK" ) ) )
	self:addElement( CombatRecord.AddNextRankPanel( CoD.CreateState( 0, 0, 0, CombatRecord.MenuDimensions.height / 3, CoD.AnchorTypes.TopLeftRight ), f8_arg0, Engine.Localize( "LUA_MENU_NEXT_RANK" ) ) )
	return self
end

CombatRecord.GetCareerStatsKDRatio = function ( f9_arg0, f9_arg1, f9_arg2 )
	local f9_local0 = nil
	local f9_local1
	if f9_arg2 then
		f9_local1 = Engine.GetPlayerDataEx( f9_arg0, CoD.StatsGroup.Ranked, "weaponStats", f9_arg2, "deaths" )
		if not f9_local1 then
		
		else
			local f9_local2
			if f9_arg2 then
				f9_local2 = Engine.GetPlayerDataEx( f9_arg0, CoD.StatsGroup.Ranked, "weaponStats", f9_arg2, "kills" )
				if not f9_local2 then
				
				else
					if f9_local1 > 0 then
						local f9_local3 = tostring( string.format( "%.2f", f9_local2 / f9_local1 ) )
					end
					return f9_local3 or f9_local2
				end
			end
			f9_local2 = Engine.GetPlayerDataEx( f9_arg0, CoD.StatsGroup.Ranked, "kills" )
		end
	end
	f9_local1 = Engine.GetPlayerDataEx( f9_arg0, CoD.StatsGroup.Ranked, "deaths" )
end

CombatRecord.GetCareerStatsWLRatio = function ( f10_arg0, f10_arg1 )
	local f10_local0 = nil
	local f10_local1 = Engine.GetPlayerDataEx( f10_arg0, CoD.StatsGroup.Ranked, "wins" )
	local f10_local2 = Engine.GetPlayerDataEx( f10_arg0, CoD.StatsGroup.Ranked, "losses" )
	if f10_local2 > 0 then
		local f10_local3 = tostring( string.format( "%.2f", f10_local1 / f10_local2 ) )
	end
	return f10_local3 or f10_local1
end

CombatRecord.GetGameModesWLRatio = function ( f11_arg0, f11_arg1 )
	local f11_local0 = nil
	local f11_local1 = Engine.GetPlayerDataEx( f11_arg0, CoD.StatsGroup.Ranked, "combatRecord", f11_arg1, "wins" )
	local f11_local2 = Engine.GetPlayerDataEx( f11_arg0, CoD.StatsGroup.Ranked, "combatRecord", f11_arg1, "numMatches" ) - f11_local1
	if f11_local2 > 0 then
		local f11_local3 = tostring( string.format( "%.2f", f11_local1 / f11_local2 ) )
	end
	return f11_local3 or f11_local1
end

CombatRecord.GetCareerStatsScorePerMinute = function ( f12_arg0, f12_arg1 )
	local f12_local0 = nil
	local f12_local1 = Engine.GetPlayerDataEx( f12_arg0, CoD.StatsGroup.Ranked, "timePlayedTotal" )
	if f12_local1 >= 60 then
		f12_local0 = tostring( string.format( "%.2f", Engine.GetPlayerDataEx( f12_arg0, CoD.StatsGroup.Ranked, "score" ) / f12_local1 / 60 ) )
	else
		f12_local0 = "0"
	end
	return f12_local0
end

CareerStatsInfoTable = {
	{
		text = "LUA_MENU_KILLS_CAPS",
		statVarName = "kills",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MENU_WINS_CAPS",
		statVarName = "wins",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MENU_SCORE_CAPS",
		statVarName = "score",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "MPUI_COMBATRECORD_KD_RATIO",
		getStatValueFunc = CombatRecord.GetCareerStatsKDRatio
	},
	{
		text = "LUA_MP_FRONTEND_WL_RATIO_CAPS",
		getStatValueFunc = CombatRecord.GetCareerStatsWLRatio
	},
	{
		text = "LUA_MP_FRONTEND_SCORE_PER_MINUTE_CAPS",
		getStatValueFunc = CombatRecord.GetCareerStatsScorePerMinute
	}
}
CareerDetailsInfoTable = {
	{
		text = "LUA_MP_FRONTEND_COMBAT_TIME_CAPS",
		statVarName = "timePlayedTotal",
		statsType = CareerStatsType.INT_TIME_IN_SECS_LETTERS
	},
	{
		text = "LUA_MENU_KILLS_CAPS",
		statVarName = "kills",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MENU_DEATHS_CAPS",
		statVarName = "deaths",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MENU_WINS_CAPS",
		statVarName = "wins",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MP_FRONTEND_WL_RATIO_CAPS",
		getStatValueFunc = CombatRecord.GetCareerStatsWLRatio
	},
	{
		text = "LUA_MENU_SCORE_CAPS",
		statVarName = "score",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MP_FRONTEND_SCORE_PER_MINUTE_CAPS",
		getStatValueFunc = CombatRecord.GetCareerStatsScorePerMinute
	},
	{
		text = "LUA_MENU_ACCURACY_CAPS",
		statVarName = "accuracy",
		statsType = CareerStatsType.INT_PERCENT_OF_100
	},
	{
		text = "LUA_MP_FRONTEND_GAMES_PLAYED_CAPS",
		statVarName = "gamesPlayed",
		statsType = CareerStatsType.INT_COUNTER
	}
}
CombatRecord.WeaponStatDetailsTable = {
	{
		text = "LUA_MENU_KILLS_CAPS",
		statVarName = "TotalKills",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "MPUI_COMBATRECORD_KD_RATIO",
		statVarName = "TotalKD",
		statsType = CareerStatsType.RATIO
	},
	{
		text = "MPUI_COMBATRECORD_HEADSHOTS",
		statVarName = "TotalHeadShots",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MENU_ACCURACY_CAPS",
		statVarName = "TotalAccuracy",
		statsType = CareerStatsType.INT_DECIMAL_PERCENT
	}
}
CombatRecord.LauncherStatDetailsTable = {
	{
		text = "LUA_MENU_KILLS_CAPS",
		statVarName = "kills",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MP_FRONTEND_USED",
		statVarName = "shots",
		statsType = CareerStatsType.INT_COUNTER
	}
}
CombatRecord.GameModesStatDetailsTable = {
	{
		text = "LUA_MENU_WINS_CAPS",
		statVarName = "wins",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MP_FRONTEND_WL_RATIO_CAPS",
		getStatValueFunc = CombatRecord.GetGameModesWLRatio
	}
}
CombatRecord.ScoreStreakStatDetailsTable = {
	{
		text = "LUA_MP_FRONTEND_SCORESTREAK_EARNED",
		statConcat = "earned",
		statsType = CareerStatsType.INT_COUNTER
	},
	{
		text = "LUA_MENU_KILLS_CAPS",
		statConcat = "kill",
		statsType = CareerStatsType.INT_COUNTER
	}
}
GameModesList = {
	"war",
	"ctf",
	"dm",
	"dom",
	"conf",
	"sd",
	"hp",
	"sr",
	"infect",
	"gun",
	"ball",
	"twar"
}
CombatRecord.GetCareerStatsInfoString = function ( f13_arg0, f13_arg1 )
	local f13_local0 = nil
	if f13_arg0 == CareerStatsType.INT_COUNTER then
		f13_local0 = tostring( f13_arg1 )
	elseif f13_arg0 == CareerStatsType.INT_PERCENT_OF_100 then
		f13_local0 = tostring( f13_arg1 / 100 ) .. Engine.Localize( "@MPUI_COMBATRECORD_PERCENT" )
	elseif f13_arg0 == CareerStatsType.INT_TIME_IN_SECS_WORDS or f13_arg0 == CareerStatsType.INT_TIME_IN_SECS_LETTERS then
		if f13_arg0 == CareerStatsType.INT_TIME_IN_SECS_WORDS then
			local f13_local1 = Engine.FormatTimeDaysHoursMinutesTight( math.floor( f13_arg1 ) )
		end
		f13_local0 = f13_local1 or Engine.FormatTimeDaysHoursMinutesSecondsTight( math.floor( f13_arg1 ) )
	elseif f13_arg0 == CareerStatsType.RATIO then
		f13_local0 = tostring( string.format( "%.2f", f13_arg1 ) )
	elseif f13_arg0 == CareerStatsType.INT_DECIMAL_PERCENT then
		f13_local0 = tostring( math.floor( string.format( "%.2f", f13_arg1 ) * 100 ) ) .. Engine.Localize( "@MPUI_COMBATRECORD_PERCENT" )
	elseif f13_arg0 == CareerStatsType.NA_ZERO then
		if f13_arg1 > 0 then
			local f13_local2 = tostring( f13_arg1 )
		end
		f13_local0 = f13_local2 or Engine.Localize( "@MPUI_COMBATRECORD_NA" )
	end
	if not f13_local0 or f13_local0 == "" then
		f13_local0 = Engine.Localize( "@MPUI_COMBATRECORD_NA" )
	end
	return f13_local0
end

CombatRecord.GetRankedStatsInfoString = function ( f14_arg0, f14_arg1 )
	local f14_local0 = nil
	if f14_arg1.getStatValueFunc then
		f14_local0 = f14_arg1.getStatValueFunc( f14_arg0, f14_arg1 )
	elseif f14_arg1.statVarName and f14_arg1.statsType then
		f14_local0 = CombatRecord.GetCareerStatsInfoString( f14_arg1.statsType, Engine.GetPlayerDataEx( f14_arg0, CoD.StatsGroup.Ranked, f14_arg1.statVarName ) )
	end
	return f14_local0
end

CombatRecord.GetTotalStatsInfoString = function ( f15_arg0, f15_arg1 )
	return CombatRecord.GetCareerStatsInfoString( f15_arg0.statsType, f15_arg1[f15_arg0.statVarName] )
end

CombatRecord.GetWeaponStatsInfoString = function ( f16_arg0, f16_arg1, f16_arg2 )
	return CombatRecord.GetCareerStatsInfoString( f16_arg1.statsType, Engine.GetPlayerDataEx( f16_arg0, CoD.StatsGroup.Ranked, "weaponStats", Cac.StripMPSuffix( f16_arg2 ), f16_arg1.statVarName ) )
end

CombatRecord.GetGameModeStatsInfoString = function ( f17_arg0, f17_arg1, f17_arg2 )
	local f17_local0 = nil
	if f17_arg1.getStatValueFunc then
		f17_local0 = f17_arg1.getStatValueFunc( f17_arg0, f17_arg2 )
	elseif f17_arg1.statVarName and f17_arg1.statsType then
		f17_local0 = CombatRecord.GetCareerStatsInfoString( f17_arg1.statsType, Engine.GetPlayerDataEx( f17_arg0, CoD.StatsGroup.Ranked, "combatRecord", f17_arg2, f17_arg1.statVarName ) )
	end
	return f17_local0
end

CombatRecord.GetScoreStreakStatsInfoString = function ( f18_arg0, f18_arg1, f18_arg2 )
	local f18_local0 = nil
	local f18_local1 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f18_arg2, KillstreakTable.Cols.Type )
	local f18_local2 = Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f18_arg2, KillstreakTable.Cols.AlternateName )
	if f18_arg1.statConcat == "kill" and f18_local2 ~= "" then
		f18_arg2 = f18_local2
	end
	if f18_arg1.statConcat and f18_arg1.statsType then
		local f18_local3
		if f18_arg1.statConcat ~= "kill" or f18_local1 ~= "support" then
			f18_local3 = Engine.GetPlayerDataEx( f18_arg0, CoD.StatsGroup.Common, "awards", f18_arg2 .. "_" .. f18_arg1.statConcat )
			if not f18_local3 then
			
			else
				f18_local0 = CombatRecord.GetCareerStatsInfoString( f18_arg1.statsType, f18_local3 )
			end
		end
		f18_local3 = 0
	end
	return f18_local0
end

CombatRecord.AddPanelInfo = function ( menu, controller )
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( 0, -(CombatRecord.PanelDimensions.height * 0.4), 0, 0, CoD.AnchorTypes.BottomLeftRight ) )
	self.id = "infoContainer"
	local f19_local1 = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 10,
		bottom = 0,
		spacing = 10
	} )
	f19_local1.id = "panelInfoVL"
	local f19_local2 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		height = CoD.TextSettings.TitleFontMedium.Height,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Center
	} )
	f19_local2:setText( menu )
	f19_local1:addElement( f19_local2 )
	local f19_local3 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		height = CombatRecord.SmallFont.Height,
		font = CombatRecord.SmallFont.Font,
		alignment = LUI.Alignment.Center
	} )
	f19_local3:setText( controller )
	f19_local1:addElement( f19_local3 )
	self:addElement( f19_local1 )
	return self
end

CombatRecord.GetWeaponList = function ( f20_arg0, f20_arg1, f20_arg2, f20_arg3 )
	local f20_local0 = {}
	local f20_local1 = Cac.GetWeaponIterator( f20_arg1, false, true, f20_arg2 )
	while f20_local1:GetWeaponName() ~= nil do
		local f20_local2 = f20_local1:GetWeaponName()
		local f20_local3, f20_local4, f20_local5 = nil
		if f20_arg0 then
			f20_local3, f20_local4, f20_local5 = Cac.GetItemLockState( f20_arg0, nil, f20_local2, true )
		end
		if f20_local4 ~= Cac.ItemLockStatus.BaseWeaponKillswitched and f20_local2 ~= "tracking_drone_mp" then
			f20_local0[#f20_local0 + 1] = Cac.StripMPSuffix( f20_local2 )
		end
		f20_local1:Advance()
	end
	local f20_local2 = Cac.NullWeaponName_Primary
	if not (not f20_arg3 or f20_arg2) or f20_arg3 and f20_arg2 == f20_local2 then
		f20_local0[#f20_local0 + 1] = f20_local2
	end
	return f20_local0
end

CombatRecord.GetKillSortedWeaponData = function ( f21_arg0 )
	local f21_local0 = {}
	local f21_local1 = Cac.GetWeaponIterator( {
		Cac.Weapons.Primary,
		Cac.Weapons.Secondary
	}, true )
	f21_local1.weaponNameArray[#f21_local1.weaponNameArray + 1] = Cac.NullWeaponName_Primary
	while f21_local1:GetWeaponName() ~= nil do
		local f21_local2 = f21_local1:GetWeaponName()
		local f21_local3 = nil
		local f21_local4, f21_local5, f21_local6 = Cac.GetItemLockState( f21_arg0, nil, f21_local2, true )
		if f21_local5 ~= Cac.ItemLockStatus.BaseWeaponKillswitched then
			local f21_local7 = Engine.GetCombatRecordWeaponStatsData( f21_arg0, CombatRecord.GetWeaponList( f21_arg0, {
				Cac.Weapons.Primary,
				Cac.Weapons.Secondary
			}, f21_local2, true ) )
			f21_local0[#f21_local0 + 1] = {
				itemName = f21_local2,
				weaponKills = f21_local7.TotalKills,
				itemString = Engine.Localize( Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, f21_local2, StatsTable.Cols.Name ) )
			}
		end
		f21_local1:Advance()
	end
	table.sort( f21_local0, function ( f22_arg0, f22_arg1 )
		if f22_arg0.weaponKills == f22_arg1.weaponKills then
			return f22_arg0.itemString < f22_arg1.itemString
		else
			return f22_arg1.weaponKills < f22_arg0.weaponKills
		end
	end )
	return f21_local0
end

CombatRecord.GetShotSortedLauncherData = function ( f23_arg0 )
	local f23_local0 = {}
	local f23_local1 = Cac.GetWeaponIterator( {
		Cac.Weapons.Lethal
	}, true )
	while f23_local1:GetWeaponName() ~= nil do
		local f23_local2 = f23_local1:GetWeaponName()
		if f23_local2 ~= "tracking_drone_mp" then
			local f23_local3 = nil
			local f23_local4 = CombatRecord.PerkTable
			f23_local0[#f23_local0 + 1] = {
				itemName = f23_local2,
				launcherUsed = Engine.GetPlayerDataEx( f23_arg0, CoD.StatsGroup.Ranked, "weaponStats", Cac.StripMPSuffix( f23_local2 ), "shots" ),
				itemString = Engine.Localize( Engine.TableLookup( CombatRecord.PerkTable.File, CombatRecord.PerkTable.Cols.Ref, f23_local2, CombatRecord.PerkTable.Cols.Name ) )
			}
		end
		f23_local1:Advance()
	end
	table.sort( f23_local0, function ( f24_arg0, f24_arg1 )
		if f24_arg0.launcherUsed == f24_arg1.launcherUsed then
			return f24_arg0.itemString < f24_arg1.itemString
		else
			return f24_arg1.launcherUsed < f24_arg0.launcherUsed
		end
	end )
	return f23_local0
end

CombatRecord.GetGameModesList = function ()
	local f25_local0 = {}
	local f25_local1 = 1
	while Engine.TableLookupByRow( GameTypesTable.File, f25_local1, GameTypesTable.Cols.Ref ) ~= "" do
		f25_local0[#f25_local0 + 1] = Engine.TableLookupByRow( GameTypesTable.File, f25_local1, GameTypesTable.Cols.Ref )
		f25_local1 = f25_local1 + 1
	end
	return f25_local0
end

CombatRecord.GetWinSortedGameModeData = function ( f26_arg0 )
	local f26_local0 = {}
	for f26_local4, f26_local5 in ipairs( GameModesList ) do
		f26_local0[#f26_local0 + 1] = {
			itemName = f26_local5,
			modeWins = Engine.GetPlayerDataEx( f26_arg0, CoD.StatsGroup.Ranked, "combatRecord", f26_local5, "wins" ),
			itemString = Engine.Localize( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f26_local5, GameTypesTable.Cols.Name ) )
		}
	end
	table.sort( f26_local0, function ( f27_arg0, f27_arg1 )
		if f27_arg0.modeWins == f27_arg1.modeWins then
			return f27_arg0.itemString < f27_arg1.itemString
		else
			return f27_arg1.modeWins < f27_arg0.modeWins
		end
	end )
	return f26_local0
end

CombatRecord.GetEarnedSortedScoreStreakData = function ( f28_arg0 )
	local f28_local0 = {}
	for f28_local4, f28_local5 in ipairs( CombatRecord.GetWeaponList( f28_arg0, {
		Cac.Weapons.Streak
	} ) ) do
		f28_local0[#f28_local0 + 1] = {
			itemName = f28_local5,
			itemEarned = Engine.GetPlayerDataEx( f28_arg0, CoD.StatsGroup.Common, "awards", f28_local5 .. "_earned" ),
			itemString = Engine.Localize( Engine.TableLookup( KillstreakTable.File, KillstreakTable.Cols.Ref, f28_local5, KillstreakTable.Cols.Name ) )
		}
	end
	table.sort( f28_local0, function ( f29_arg0, f29_arg1 )
		if f29_arg0.itemEarned == f29_arg1.itemEarned then
			return f29_arg0.itemString < f29_arg1.itemString
		else
			return f29_arg1.itemEarned < f29_arg0.itemEarned
		end
	end )
	return f28_local0
end

CombatRecord.GetBestSortedMedals = function ( f30_arg0, f30_arg1 )
	local f30_local0 = {}
	local f30_local1 = {}
	local f30_local2 = 0
	while true do
		local f30_local3 = tonumber( Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f30_local2, CombatRecord.AwardsTable.Cols.IsMedal ) )
		if f30_local3 == nil then
			table.sort( f30_local0, function ( f31_arg0, f31_arg1 )
				return f31_arg1.value < f31_arg0.value
			end )
			for f30_local3 = 1, math.min( f30_arg1, #f30_local0 ), 1 do
				local f30_local6 = f30_local0[f30_local3].row
				f30_local1[#f30_local1 + 1] = {
					medalName = f30_local0[f30_local3].ref,
					medalMaterial = Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f30_local6, CombatRecord.AwardsTable.Cols.Icon ),
					medalTitle = Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f30_local6, CombatRecord.AwardsTable.Cols.Title ),
					count = f30_local0[f30_local3].value
				}
			end
			return f30_local1
		elseif f30_local3 == 1 then
			local f30_local4 = Engine.TableLookupByRow( CombatRecord.AwardsTable.File, f30_local2, CombatRecord.AwardsTable.Cols.ReferenceName )
			if f30_local4 and f30_local4 ~= "" then
				f30_local0[#f30_local0 + 1] = {
					row = f30_local2,
					ref = f30_local4,
					value = Engine.GetPlayerDataEx( f30_arg0, CoD.StatsGroup.Common, "bests", f30_local4 ) or 0
				}
			end
		end
		f30_local2 = f30_local2 + 1
	end
end

CombatRecord.Border = function ( f32_arg0 )
	local self = LUI.UIBorder.new( {
		alpha = 0
	} )
	self:registerAnimationState( "focused", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = f32_arg0 or 0,
		top = 0,
		bottom = 0,
		alpha = 1,
		borderThickness = 3,
		color = Colors.s1Hud_canary
	} )
	self:registerEventHandler( "button_over", MBh.AnimateToState( "focused", 0 ) )
	self:registerEventHandler( "button_up", MBh.AnimateToState( "default", 0 ) )
	return self
end

CombatRecord.TemplateProps = {
	GameModes = {
		categoryMaterial = "ui_challenge_team_deathmatch",
		rightPanelTitle = "LUA_MP_FRONTEND_KD_TRENDS",
		infoTitle = "MPUI_COMBATRECORD_GAMEMODES_CAPS",
		infoDesc = "LUA_MP_FRONTEND_COMBAT_RECORD_GAME_MODES_DESC",
		showTrends = true
	},
	Weapons = {
		categoryMaterial = "ui_challenge_weapon_challenges",
		rightPanelTitle = "LUA_MP_FRONTEND_FAVORITE_WEAPON",
		favoriteCategoryArray = {
			Cac.Weapons.Primary,
			Cac.Weapons.Secondary
		},
		infoTitle = "MPUI_COMBATRECORD_WEAPONS_CAPS",
		infoDesc = "LUA_MP_FRONTEND_COMBAT_RECORD_WEAPONS_DESC",
		addKnife = true,
		favoriteStatsFunction = Engine.GetCombatRecordWeaponStatsData,
		favoriteImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -175,
			right = 175,
			top = 90,
			height = 175
		},
		favoriteStat = "MostLethal",
		lookupTable = StatsTable
	},
	Launcher = {
		categoryMaterial = "ui_challenge_exo",
		rightPanelTitle = "LUA_MP_FRONTEND_FAVORITE_LAUNCHER",
		favoriteCategoryArray = {
			Cac.Weapons.Lethal
		},
		infoTitle = "MENU_EQUIPMENT_CAPS",
		infoDesc = "LUA_MP_FRONTEND_COMBAT_RECORD_LAUNCHER_DESC",
		favoriteStatsFunction = Engine.GetCombatRecordWeaponStatsData,
		favoriteImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -75,
			right = 75,
			top = 100,
			height = 150
		},
		favoriteStat = "MostUsed",
		lookupTable = CombatRecord.PerkTable,
		concatenateMP = true
	},
	Scorestreaks = {
		categoryMaterial = "ui_challenge_scorestreaks",
		rightPanelTitle = "LUA_MP_FRONTEND_FAVORITE_SCORESTREAK",
		favoriteCategoryArray = {
			Cac.Weapons.Streak
		},
		infoTitle = "MENU_SCORESTREAKS_CAPS",
		infoDesc = "LUA_MP_FRONTEND_COMBAT_RECORD_SCORESTREAK_DESC",
		favoriteStatsFunction = Engine.GetScoreStreaksStatsData,
		favoriteImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -75,
			right = 75,
			top = 100,
			height = 150
		},
		favoriteStat = "MostEarned",
		lookupTable = KillstreakTable
	}
}
CombatRecord.InputTable = {
	WeaponDetails = {
		MenuTitle = "MPUI_COMBATRECORD_WEAPONS_CAPS",
		OverviewState = {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = 25,
			top = 60,
			right = 0,
			bottom = 0,
			spacing = 220
		},
		OverviewCategoryTable = CombatRecord.WeaponStatDetailsTable,
		StatTextUpdateHandler = function ( f33_arg0, f33_arg1 )
			f33_arg0:setText( CombatRecord.GetTotalStatsInfoString( f33_arg0.itemDetails, Engine.GetCombatRecordWeaponStatsData( f33_arg1.controllerIndex, CombatRecord.GetWeaponList( f33_arg1.controllerIndex, {
				Cac.Weapons.Primary,
				Cac.Weapons.Secondary
			}, f33_arg1.itemName, true ) ) ) )
		end,
		ItemListFunction = CombatRecord.GetKillSortedWeaponData,
		ImageLookupTable = StatsTable,
		ImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -150,
			right = 150,
			top = 0,
			height = 150
		},
		getItemListStatString = function ( f34_arg0 )
			return Engine.Localize( "LUA_MENU_N_KILLS", f34_arg0.weaponKills )
		end
	},
	LauncherDetails = {
		MenuTitle = "LUA_MENU_EXO_LAUNCHER_CAPS",
		OverviewState = {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = 350,
			top = 60,
			right = 0,
			bottom = 0,
			spacing = 250
		},
		OverviewCategoryTable = CombatRecord.LauncherStatDetailsTable,
		StatTextUpdateHandler = function ( f35_arg0, f35_arg1 )
			f35_arg0:setText( CombatRecord.GetWeaponStatsInfoString( f35_arg1.controllerIndex, f35_arg0.itemDetails, f35_arg1.itemName ) )
		end,
		ItemListFunction = CombatRecord.GetShotSortedLauncherData,
		ImageLookupTable = CombatRecord.PerkTable,
		ImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -75,
			right = 75,
			top = 20,
			height = 150
		},
		getItemListStatString = function ( f36_arg0 )
			return Engine.Localize( "LUA_MP_FRONTEND_N_USED", f36_arg0.launcherUsed )
		end
	},
	GameModeDetails = {
		MenuTitle = "MPUI_COMBATRECORD_GAMEMODES_CAPS",
		OverviewState = {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = 350,
			top = 60,
			right = 0,
			bottom = 0,
			spacing = 250
		},
		OverviewCategoryTable = CombatRecord.GameModesStatDetailsTable,
		StatTextUpdateHandler = function ( f37_arg0, f37_arg1 )
			f37_arg0:setText( CombatRecord.GetGameModeStatsInfoString( f37_arg1.controllerIndex, f37_arg0.itemDetails, f37_arg1.itemName ) )
		end,
		ItemListFunction = CombatRecord.GetWinSortedGameModeData,
		ImageLookupTable = GameTypesTable,
		ImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -75,
			right = 75,
			top = 20,
			height = 150
		},
		getItemListStatString = function ( f38_arg0 )
			return Engine.Localize( "LUA_MP_FRONTEND_N_WINS", f38_arg0.modeWins )
		end
	},
	ScorestreakDetails = {
		MenuTitle = "MENU_SCORESTREAKS_CAPS",
		OverviewState = {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = 350,
			top = 60,
			right = 0,
			bottom = 0,
			spacing = 250
		},
		OverviewCategoryTable = CombatRecord.ScoreStreakStatDetailsTable,
		StatTextUpdateHandler = function ( f39_arg0, f39_arg1 )
			f39_arg0:setText( CombatRecord.GetScoreStreakStatsInfoString( f39_arg1.controllerIndex, f39_arg0.itemDetails, f39_arg1.itemName ) )
		end,
		ItemListFunction = CombatRecord.GetEarnedSortedScoreStreakData,
		ImageLookupTable = KillstreakTable,
		ImageState = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = -75,
			right = 75,
			top = 20,
			height = 150
		},
		getItemListStatString = function ( f40_arg0 )
			return Engine.Localize( "LUA_MP_FRONTEND_N_EARNED", f40_arg0.itemEarned )
		end
	}
}
function GetTrendsStatsData( f41_arg0 )
	local f41_local0 = {}
	if Engine.DoWeHaveStats( f41_arg0 ) == true then
		local f41_local1 = math.min( Engine.GetPlayerDataEx( f41_arg0, CoD.StatsGroup.Ranked, "combatRecord", "numTrends" ), 5 )
		if f41_local1 > 0 then
			for f41_local2 = 1, f41_local1, 1 do
				local f41_local5 = {
					kills = Engine.GetPlayerDataEx( f41_arg0, CoD.StatsGroup.Ranked, "combatRecord", "trend", f41_local2 - 1, "kills" ),
					deaths = Engine.GetPlayerDataEx( f41_arg0, CoD.StatsGroup.Ranked, "combatRecord", "trend", f41_local2 - 1, "deaths" )
				}
				if f41_local5.deaths > 0 then
					f41_local5.kd = f41_local5.kills / f41_local5.deaths
				else
					f41_local5.kd = f41_local5.kills
				end
				f41_local0[f41_local2] = f41_local5
			end
		end
	end
	return f41_local0
end

CombatRecord.KDTrendsPanel = function ( f42_arg0, f42_arg1 )
	local f42_local0 = GetTrendsStatsData( f42_arg0 )
	local f42_local1 = #f42_local0
	local self = LUI.UIElement.new( f42_arg1 )
	local f42_local3 = 12
	if f42_local1 > 1 then
		local f42_local4 = f42_arg1.width
		local f42_local5 = f42_arg1.height
		local f42_local6 = f42_local4 / (f42_local1 - 1)
		local f42_local7 = f42_local0[1] and f42_local0[1].kd or 0
		local f42_local8 = 0
		if f42_local1 > 0 then
			for f42_local9 = 1, f42_local1, 1 do
				local f42_local12 = f42_local0[f42_local9].kd
				if f42_local12 < f42_local7 then
					f42_local7 = f42_local12
				end
				if f42_local8 < f42_local12 then
					f42_local8 = f42_local12
				end
			end
		end
		for f42_local9 = 1, f42_local1, 1 do
			local f42_local12 = CoD.CreateState( (f42_local9 - 1) * f42_local6, 0, f42_local9 * f42_local6, 0, CoD.AnchorTypes.TopBottomLeft )
			local f42_local13
			if f42_local9 ~= f42_local1 then
				f42_local13 = LUI.UIBackgroundPanel.new( f42_local12 )
				if not f42_local13 then
				
				else
					f42_local13.id = "trendSectionBackground" .. f42_local9
					self:addElement( f42_local13 )
					local f42_local14 = 0.5
					local f42_local15 = 0.5
					local f42_local16 = f42_local0[f42_local9].kd
					local f42_local17 = f42_local0[f42_local9 + 1] and f42_local0[f42_local9 + 1].kd or 0
					if f42_local7 < f42_local8 then
						f42_local14 = 1 - (f42_local16 - f42_local7) / (f42_local8 - f42_local7)
						f42_local15 = 1 - (f42_local17 - f42_local7) / (f42_local8 - f42_local7)
					end
					local f42_local18 = f42_local14 * f42_local5 - f42_local3 / 2
					local f42_local19 = f42_local15 * f42_local5 - f42_local3 / 2
					if f42_local9 ~= f42_local1 then
						local f42_local20 = f42_local16 < f42_local17
						local f42_local21 = CoD.CreateState( 0, f42_local18 + f42_local3 / 2, 0, f42_local19 + f42_local3 / 2, CoD.AnchorTypes.TopLeftRight )
						f42_local21.color = Colors.grey_6
						f42_local13:addElement( LUI.UILine.new( f42_local21 ) )
					end
					f42_local13:addElement( LUI.UIImage.new( {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -f42_local3 / 2,
						top = f42_local18,
						height = f42_local3,
						width = f42_local3,
						zRot = 45,
						material = RegisterMaterial( "white" ),
						color = Colors.sea_green
					} ) )
					local f42_local21 = LUI.UIText.new( {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = -50,
						top = 195,
						height = CombatRecord.SmallFont.Height,
						width = 100,
						alignment = LUI.Alignment.Center,
						font = CombatRecord.SmallFont.Font
					} )
					f42_local21:setText( string.format( "%.2f", f42_local16 ) )
					f42_local13:addElement( f42_local21 )
				end
			end
			f42_local13 = LUI.UIElement.new( f42_local12 )
		end
	else
		local f42_local4 = LUI.UIText.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = false,
			left = 0,
			right = 0,
			top = 0,
			height = CombatRecord.SmallFont.Height,
			alignment = LUI.Alignment.Center,
			font = CombatRecord.SmallFont.Font
		} )
		f42_local4:setText( Engine.Localize( "LUA_MP_FRONTEND_MISSING_KD_TRENDS" ) )
		self:addElement( f42_local4 )
	end
	return self
end

