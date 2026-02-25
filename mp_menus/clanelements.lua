LUI.ClanCard = {}
LUI.ClanStatsWidget = {}
LUI.ClanWarsStatsWidget = {}
LUI.ClanBankWidget = {}
LUI.ClanPlaylistInfoWidget = {}
LUI.ClanIntelWidget = {}
LUI.ClanCard.Dims = {
	RankFont = CoD.TextSettings.TitleFontSmall
}
LUI.ClanStatsWidget.Dims = {
	ProgressLevelFont = CoD.TextSettings.TitleFontSmall
}
function AddClanStatBox( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4 )
	local f1_local0 = CoD.TextSettings.BodyFontSmall
	local f1_local1 = CoD.TextSettings.BodyFont
	local f1_local2 = 10
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, f1_arg3, f1_arg4, CoD.AnchorTypes.TopLeft ) )
	self.id = f1_arg1
	local f1_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f1_local4.alpha = 0.15
	local f1_local5 = LUI.UIBackgroundPanel.new( f1_local4 )
	f1_local5.id = "stat_box_background_id"
	self:addElement( f1_local5 )
	f1_local4 = CoD.CreateState( f1_local2, 5, leftSize, 5 + f1_local0.Height, CoD.AnchorTypes.TopLeft )
	f1_local4.font = f1_local0.Font
	f1_local4.alignment = LUI.Alignment.Left
	f1_local4.color = Colors.primary_text_color
	local f1_local6 = LUI.UIText.new( f1_local4 )
	f1_local6.id = "clan_card_stat_label_id"
	f1_local6:setText( f1_arg2 )
	self:addElement( f1_local6 )
	f1_local4 = CoD.CreateState( f1_local2, 5 + f1_local0.Height, leftSize, 5 + f1_local0.Height + f1_local1.Height, CoD.AnchorTypes.TopLeft )
	f1_local4.font = f1_local1.Font
	f1_local4.alignment = LUI.Alignment.Left
	f1_local4.color = Colors.white
	local f1_local7 = LUI.UIText.new( f1_local4 )
	f1_local7.id = "clan_card_stat_value_id"
	self:addElement( f1_local7 )
	f1_arg0:addElement( self )
	return f1_local7
end

LUI.ClanCard.build = function ( f2_arg0, f2_arg1, f2_arg2 )
	return LUI.ClanCard.new( nil )
end

LUI.ClanCard.new = function ( f3_arg0, f3_arg1 )
	local f3_local0 = 100
	local f3_local1 = 350
	local f3_local2 = 444
	local f3_local3 = 80
	local f3_local4 = 70
	local f3_local5 = 10
	local f3_local6 = 40
	local f3_local7 = 6
	if not f3_arg0 then
		f3_arg0 = CoD.CreateState( 0, 0, f3_local2, f3_local3, CoD.AnchorTypes.TopLeft )
	end
	local self = LUI.UIElement.new( f3_arg0 )
	self.id = "clan_card_id"
	local f3_local9 = LUI.UIElement.new( CoD.CreateState( 0, 0, f3_local2, f3_local3, CoD.AnchorTypes.TopLeft ) )
	f3_local9.id = "clan_card_top_id"
	self:addElement( f3_local9 )
	local f3_local10 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f3_local10.alpha = 0
	self.cardBG = LUI.UIImage.new( f3_local10 )
	f3_local9:addElement( self.cardBG )
	f3_local10 = CoD.CreateState( f3_local7, -f3_local4 / 2, f3_local7 + f3_local4, f3_local4 / 2, CoD.AnchorTypes.Left )
	f3_local10.material = RegisterMaterial( "emblem_default" )
	self.clanEmblem = LUI.UIElement.new( f3_local10 )
	self.clanEmblem.id = "emblem"
	f3_local9:addElement( self.clanEmblem )
	f3_local10 = CoD.CreateState( f3_local0, 0, f3_local1, 0, CoD.AnchorTypes.TopBottomLeft )
	f3_local10.verticalAlignment = LUI.Alignment.Center
	local f3_local11 = LUI.UIVerticalList.new( f3_local10 )
	f3_local11.id = "nameList"
	f3_local9:addElement( f3_local11 )
	f3_local10 = CoD.CreateState( 0, 0, 0, CoD.TextSettings.TitleFontSmall.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local10.font = CoD.TextSettings.TitleFontSmall.Font
	f3_local10.alignment = LUI.Alignment.Left
	f3_local10.color = Colors.white
	f3_local10.textStyle = CoD.TextStyle.Shadowed
	self.clanTag = LUI.UIText.new( f3_local10 )
	self.clanTag.id = "clan_card_clan_tag_id"
	f3_local11:addElement( self.clanTag )
	f3_local10 = CoD.CreateState( 0, 0, 0, CoD.TextSettings.TitleFontMedium.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local10.font = CoD.TextSettings.TitleFontMedium.Font
	f3_local10.alignment = LUI.Alignment.Left
	f3_local10.color = Colors.white
	f3_local10.textStyle = CoD.TextStyle.Shadowed
	self.clanName = LUI.UIText.new( f3_local10 )
	self.clanName.id = "clan_card_clan_name_id"
	f3_local11:addElement( self.clanName )
	f3_local10 = CoD.CreateState( 0, 0, 0, CoD.TextSettings.BodyFontSmall.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local10.font = CoD.TextSettings.BodyFontSmall.Font
	f3_local10.alignment = LUI.Alignment.Left
	f3_local10.color = Colors.primary_text_color
	f3_local10.textStyle = CoD.TextStyle.Shadowed
	self.clanMotto = LUI.UIText.new( f3_local10 )
	self.clanMotto.id = "clan_card_clan_motto_id"
	f3_local11:addElement( self.clanMotto )
	f3_local10 = CoD.CreateState( f3_local1, 0, -f3_local7, 0, CoD.AnchorTypes.All )
	f3_local10.spacing = 0
	f3_local10.verticalAlignment = LUI.Alignment.Center
	local f3_local12 = LUI.UIVerticalList.new( f3_local10 )
	f3_local12.id = "levelList"
	f3_local9:addElement( f3_local12 )
	f3_local10 = CoD.CreateState( 0, 0, 0, CoD.TextSettings.TitleFontSmall.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local10.font = CoD.TextSettings.TitleFontSmall.Font
	f3_local10.alignment = LUI.Alignment.Right
	f3_local10.color = Colors.white
	self.clanGroup = LUI.UIText.new( f3_local10 )
	self.clanGroup.id = "clan_card_group_id"
	f3_local12:addElement( self.clanGroup )
	local f3_local13 = LUI.ClanCard.Dims.RankFont
	local f3_local14 = f3_local13.Height
	f3_local10 = CoD.CreateState( 0, 0, 0, f3_local13.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local10.alignment = LUI.Alignment.Right
	local f3_local15 = LUI.UIElement.new( f3_local10 )
	f3_local12:addElement( f3_local15 )
	f3_local10 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f3_local10.font = f3_local13.Font
	f3_local10.alignment = LUI.Alignment.Right
	f3_local10.color = Colors.white
	self.clanLevelText = LUI.UIText.new( f3_local10 )
	self.clanLevelText.id = "clan_card_clan_level_text_id"
	f3_local15:addElement( self.clanLevelText )
	f3_local10 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.TopBottomRight )
	f3_local10.material = RegisterMaterial( "rank_pvt1" )
	self.clanLevelIcon = LUI.UIImage.new( f3_local10 )
	self.clanLevelIcon.id = "emblem"
	self.clanLevelIcon.iconSize = f3_local14
	f3_local15:addElement( self.clanLevelIcon )
	self:registerEventHandler( "update_clan_card", LUI.ClanCard.FeedContent )
	LUI.ClanCard.FeedContent( self, f3_arg1 )
	return self
end

LUI.ClanCard.FeedContent = function ( f4_arg0, f4_arg1 )
	if not f4_arg1 then
		f4_arg1 = {}
	end
	if f4_arg1.clan_background then
		f4_arg0.cardBG:setImage( RegisterMaterial( f4_arg1.clan_background ) )
		f4_arg0.cardBG:setAlpha( 1 )
	end
	if f4_arg1.clanName then
		f4_arg0.clanName:setText( f4_arg1.clanName )
		f4_arg0.clanName:setTextStyle( CoD.TextStyle.Shadowed )
	end
	if f4_arg1.tag then
		f4_arg0.clanTag:setText( f4_arg1.tag )
		f4_arg0.clanTag:setTextStyle( CoD.TextStyle.Shadowed )
	end
	if f4_arg1.level then
		f4_arg0.clanLevelText:setText( f4_arg1.level )
		f4_arg0.clanGroup:setText( Engine.Localize( GetClanGroupName( f4_arg1.level ) ) )
		f4_arg0.clanGroup:setTextStyle( CoD.TextStyle.Shadowed )
		local f4_local0, f4_local1, f4_local2, f4_local3 = GetTextDimensions( f4_arg1.level, LUI.ClanCard.Dims.RankFont.Font, LUI.ClanCard.Dims.RankFont.Height )
		local f4_local4 = f4_local2 - f4_local0
		local f4_local5 = GetClanLevelIcon( f4_arg1.level )
		local f4_local6 = CoD.CreateState( -f4_local4 - LUI.ClanCard.Dims.RankFont.Height, 0, -f4_local4, 0, CoD.AnchorTypes.TopBottomRight )
		f4_local6.material = RegisterMaterial( f4_local5 )
		f4_arg0.clanLevelIcon:registerAnimationState( "default", f4_local6 )
		f4_arg0.clanLevelIcon:animateToState( "default" )
	end
	if f4_arg1.motto then
		f4_arg0.clanMotto:setText( f4_arg1.motto )
	end
	if f4_arg1.localEmblemStore then
		f4_arg0.clanEmblem:setupEmblem( EmblemDataSource.Clan, f4_arg1.localEmblemStore )
	end
	if f4_arg1.remoteEmblemStore then
		f4_arg0.clanEmblem:setupEmblem( EmblemDataSource.RemoteClan )
	end
end

LUI.ClanStatsWidget.build = function ( f5_arg0, f5_arg1, f5_arg2 )
	return LUI.ClanStatsWidget.new( nil )
end

LUI.ClanStatsWidget.new = function ( f6_arg0, f6_arg1 )
	if not f6_arg0 then
		f6_arg0 = CoD.CreateState( 600, 140, 1150, 340, CoD.AnchorTypes.TopLeft )
	end
	local f6_local0 = f6_arg0.right - f6_arg0.left
	local f6_local1 = f6_arg0.bottom - f6_arg0.top
	local f6_local2 = f6_local1 * 0.5
	local f6_local3 = 2
	local f6_local4 = 3
	local f6_local5 = (f6_local0 - f6_local3 * (f6_local4 - 1)) / f6_local4
	local f6_local6 = f6_local1 - f6_local2 - f6_local3
	local self = LUI.UIElement.new( f6_arg0 )
	self.id = "clan_stats_widget"
	LUI.ClanStatsWidget.AddLevelProgressBar( self, f6_local0, f6_local2 )
	local f6_local8 = CoD.CreateState( 0, f6_local2 + f6_local3, 0, 0, CoD.AnchorTypes.All )
	f6_local8.spacing = f6_local3
	local f6_local9 = LUI.UIHorizontalList.new( f6_local8 )
	f6_local9.id = "clan_card_stats_id"
	self:addElement( f6_local9 )
	self.memberCount = AddClanStatBox( f6_local9, "clan_member_count_id", Engine.Localize( "LUA_MENU_CLAN_MEMBERS" ), f6_local5, f6_local6 )
	self.kdRatio = AddClanStatBox( f6_local9, "clan_kd_id", Engine.Localize( "LUA_MENU_CLAN_KD_RATIO" ), f6_local5, f6_local6 )
	self.winPercent = AddClanStatBox( f6_local9, "clan_win_id", Engine.Localize( "LUA_MENU_CLAN_WIN_PERCENTAGE" ), f6_local5, f6_local6 )
	self:registerEventHandler( "update_clan_card", LUI.ClanStatsWidget.FeedContent )
	LUI.ClanStatsWidget.FeedContent( self, f6_arg1 )
	return self
end

LUI.ClanStatsWidget.AddLevelProgressBar = function ( f7_arg0, f7_arg1, f7_arg2 )
	local f7_local0 = 440
	local f7_local1 = 12
	local f7_local2 = 7
	local f7_local3 = 10
	local f7_local4 = 0
	local f7_local5 = f7_local4 + f7_local1 + f7_local2
	local f7_local6 = f7_local0 / 2
	local f7_local7 = LUI.ClanStatsWidget.Dims.ProgressLevelFont
	local f7_local8 = CoD.TextSettings.TitleFontTiny
	local f7_local9 = 40
	local f7_local10 = Colors.grey_6
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, f7_arg1, f7_arg2, CoD.AnchorTypes.TopLeft ) )
	self.id = "ClanCard_level_bar_container_id"
	local f7_local12 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f7_local12.alpha = 0.15
	local f7_local13 = LUI.UIBackgroundPanel.new( f7_local12 )
	f7_local13.id = "progress_bar_background_id"
	self:addElement( f7_local13 )
	local f7_local14 = Colors.upgrades_yellow
	f7_local12 = CoD.CreateState( f7_local3, f7_local5, f7_local3 + f7_local9, f7_local5 + f7_local9, CoD.AnchorTypes.TopLeft )
	f7_local12.alpha = 0
	local f7_local15 = LUI.UIImage.new( f7_local12 )
	f7_local15.id = "clan_stats_cur_level_icon"
	f7_local15:setRGB( f7_local14.r, f7_local14.g, f7_local14.b )
	self:addElement( f7_local15 )
	f7_local12 = CoD.CreateState( f7_local3 + f7_local9 + 2, f7_local5 + f7_local9 / 2 - f7_local7.Height, f7_arg1 / 2, f7_local5 + f7_local9 / 2, CoD.AnchorTypes.TopLeft )
	f7_local12.font = f7_local7.Font
	f7_local12.alignment = LUI.Alignment.Left
	local f7_local16 = LUI.UIText.new( f7_local12 )
	f7_local16.id = "clan_stats_cur_level"
	f7_local16:setRGB( f7_local14.r, f7_local14.g, f7_local14.b )
	self:addElement( f7_local16 )
	f7_local12 = CoD.CreateState( f7_local3 + f7_local9 + 2, f7_local5 + f7_local9 / 2, f7_arg1 / 2, f7_local5 + f7_local9 / 2 + f7_local8.Height, CoD.AnchorTypes.TopLeft )
	f7_local12.font = f7_local8.Font
	f7_local12.alignment = LUI.Alignment.Left
	local f7_local17 = LUI.UIText.new( f7_local12 )
	f7_local17.id = "clan_card_xp_earned_id"
	f7_local17:setRGB( f7_local10.r, f7_local10.g, f7_local10.b )
	self:addElement( f7_local17 )
	f7_local12 = CoD.CreateState( -f7_local6, f7_local4, f7_local6, f7_local4 + f7_local1, CoD.AnchorTypes.Top )
	f7_local12.borderThickness = 1
	f7_local12.color = Colors.grey_6
	local f7_local18 = LUI.UIBorder.new( f7_local12 )
	f7_local18.id = "ClanCard_level_bar_bg_id"
	self:addElement( f7_local18 )
	local f7_local19 = Colors.upgrades_yellow
	f7_local12 = CoD.CreateState( 1, 1, -1, -1, CoD.AnchorTypes.TopBottomLeft )
	f7_local12.material = RegisterMaterial( "btn_cas_fill_f" )
	local f7_local20 = LUI.UIImage.new( {
		f7_local12
	} )
	f7_local20.id = "ClanCard_level_bar_id"
	f7_local20.maxWidth = f7_local0 - 2
	f7_local20:setRGB( f7_local19.r, f7_local19.g, f7_local19.b )
	f7_local18:addElement( f7_local20 )
	f7_local12 = CoD.CreateState( -f7_local3 - f7_local9, f7_local5, -f7_local3, f7_local5 + f7_local9, CoD.AnchorTypes.TopRight )
	f7_local12.alpha = 0
	local f7_local21 = LUI.UIImage.new( f7_local12 )
	f7_local21.id = "clan_stats_next_level_icon"
	self:addElement( f7_local21 )
	f7_local12 = CoD.CreateState( -f7_arg1 / 2, f7_local5 + f7_local9 / 2 - f7_local7.Height, -f7_local3, f7_local5 + f7_local9 / 2, CoD.AnchorTypes.TopRight )
	f7_local12.font = f7_local7.Font
	f7_local12.alignment = LUI.Alignment.Left
	local f7_local22 = LUI.UIText.new( f7_local12 )
	f7_local22.id = "clan_stats_next_level"
	self:addElement( f7_local22 )
	f7_local12 = CoD.CreateState( -f7_arg1 / 2, f7_local5 + f7_local9 / 2, -f7_local3, f7_local5 + f7_local9 / 2 + f7_local8.Height, CoD.AnchorTypes.TopRight )
	f7_local12.font = f7_local8.Font
	f7_local12.alignment = LUI.Alignment.Right
	local f7_local23 = LUI.UIText.new( f7_local12 )
	f7_local23.id = "clan_card_xp_to_next_id"
	f7_local23:setRGB( f7_local10.r, f7_local10.g, f7_local10.b )
	self:addElement( f7_local23 )
	f7_arg0.XPFillBar = f7_local20
	f7_arg0.xpEarnedText = f7_local17
	f7_arg0.xpToNextText = f7_local23
	f7_arg0.curLevelText = f7_local16
	f7_arg0.nextLevelText = f7_local22
	f7_arg0.curLevelIcon = f7_local15
	f7_arg0.nextLevelIcon = f7_local21
	f7_arg0:addElement( self )
end

LUI.ClanStatsWidget.FeedContent = function ( f8_arg0, f8_arg1 )
	if not f8_arg1 then
		f8_arg1 = {}
	end
	if f8_arg1.level and f8_arg1.nextLevelProgress and f8_arg1.xp and f8_arg1.xpToNext then
		local f8_local0 = LUI.ClanStatsWidget.Dims.ProgressLevelFont
		local f8_local1 = CoD.TextSettings.TitleFontTiny
		local f8_local2 = 40
		local f8_local3 = 10
		local f8_local4 = f8_arg1.level + 1
		local f8_local5 = f8_arg1.xpToNext == 0
		local f8_local6
		if f8_local5 or Engine.TableLookup( ClanLevelInfo.File, ClanLevelInfo.Cols.Level, f8_arg1.level, ClanLevelInfo.Cols.Icon ) == "" or Engine.TableLookup( ClanLevelInfo.File, ClanLevelInfo.Cols.Level, f8_local4, ClanLevelInfo.Cols.Icon ) ~= "" then
			f8_local6 = false
		else
			f8_local6 = true
		end
		local f8_local7 = Engine.Localize( "CLANS_XP_EARNED", f8_arg1.xp )
		if f8_local5 then
			f8_arg0.curLevelText:setText( Engine.Localize( "CLANS_MAX_LEVEL" ) )
		else
			f8_arg0.curLevelText:setText( Engine.Localize( "CLANS_LEVEL_N", f8_arg1.level ) )
		end
		f8_arg0.xpEarnedText:setText( f8_local7 )
		f8_arg0.curLevelIcon:registerAnimationState( "newPosition", {
			leftAnchor = true,
			rightAnchor = false,
			left = f8_local3,
			right = f8_local3 + f8_local2,
			material = RegisterMaterial( GetClanLevelIcon( f8_arg1.level ) ),
			alpha = 1
		} )
		f8_arg0.curLevelIcon:animateToState( "newPosition" )
		if f8_local5 then
			f8_arg0.nextLevelText:setText( "" )
			f8_arg0.xpToNextText:setText( "" )
			f8_arg0.nextLevelIcon:setAlpha( 0 )
		else
			local f8_local8 = Engine.Localize( "CLANS_XP_TO_NEXT", f8_arg1.xpToNext )
			local f8_local9
			if f8_local6 then
				f8_local9 = Engine.Localize( "CLANS_MAX_LEVEL" )
				if not f8_local9 then
				
				else
					local f8_local10 = 0
					local f8_local11 = 0
					local f8_local12, f8_local13, f8_local14, f8_local15 = GetTextDimensions( f8_local9, f8_local0.Font, f8_local0.Height )
					f8_local11 = f8_local14 - f8_local12
					local f8_local16, f8_local17, f8_local18, f8_local19 = GetTextDimensions( f8_local8, f8_local1.Font, f8_local1.Height )
					f8_local15 = f8_local19
					f8_local14 = f8_local18
					f8_local13 = f8_local17
					f8_local16 = math.max( f8_local11, f8_local14 - f8_local16 )
					f8_arg0.nextLevelText:registerAnimationState( "newPosition", {
						leftAnchor = false,
						rightAnchor = true,
						left = -f8_local3 - f8_local16,
						right = -f8_local3
					} )
					f8_arg0.nextLevelText:animateToState( "newPosition" )
					f8_arg0.nextLevelText:setText( f8_local9 )
					f8_arg0.xpToNextText:setText( f8_local8 )
					f8_local18 = GetClanLevelIcon
					if f8_local6 then
						f8_local19 = "MAX"
						if not f8_local19 then
						
						else
							f8_arg0.nextLevelIcon:registerAnimationState( "newPosition", {
								leftAnchor = false,
								rightAnchor = true,
								left = -f8_local3 - f8_local16 - 2 - f8_local2,
								right = -f8_local3 - f8_local16 - 2,
								material = RegisterMaterial( f8_local18( f8_local19 ) ),
								alpha = 1
							} )
							f8_arg0.nextLevelIcon:animateToState( "newPosition" )
						end
					end
					f8_local19 = f8_local4
				end
			end
			f8_local9 = Engine.Localize( "CLANS_LEVEL_N", f8_local4 )
		end
		local f8_local8 = CoD.CreateState( 1, 1, f8_arg1.nextLevelProgress * f8_arg0.XPFillBar.maxWidth, -1, CoD.AnchorTypes.TopBottomLeft )
		f8_local8.material = RegisterMaterial( "btn_cas_fill_f" )
		f8_arg0.XPFillBar:registerAnimationState( "default", f8_local8 )
		f8_arg0.XPFillBar:animateToState( "default", 0 )
	end
	if f8_arg1.kdRatio then
		f8_arg0.kdRatio:setText( string.format( "%2.2f", f8_arg1.kdRatio ) )
	end
	if f8_arg1.winPercent then
		f8_arg0.winPercent:setText( string.format( "%2.2f", f8_arg1.winPercent ) )
	end
	if f8_arg1.memberCount then
		f8_arg0.memberCount:setText( f8_arg1.memberCount )
	end
end

LUI.ClanWarsStatsWidget.build = function ( f9_arg0, f9_arg1, f9_arg2 )
	return LUI.ClanWarsStatsWidget.new( nil )
end

LUI.ClanWarsStatsWidget.new = function ( f10_arg0, f10_arg1 )
	if not f10_arg0 then
		f10_arg0 = CoD.CreateState( 600, 140, 1150, 340, CoD.AnchorTypes.TopLeft )
	end
	local f10_local0 = f10_arg1.controller or 0
	local f10_local1 = f10_arg0.right - f10_arg0.left
	local f10_local2 = f10_arg0.bottom - f10_arg0.top
	local f10_local3 = CoD.TextSettings.TitleFontSmall
	local f10_local4 = 2
	local f10_local5 = 4
	local f10_local6 = (f10_local1 - f10_local4 * (f10_local5 - 1)) / f10_local5
	local f10_local7 = f10_local2 - f10_local3.Height - f10_local4
	local self = LUI.UIElement.new( f10_arg0 )
	self.id = "clan_stats_widget"
	local f10_local9 = CoD.CreateState( 0, 0, 400, f10_local3.Height, CoD.AnchorTypes.TopLeft )
	f10_local9.font = f10_local3.Font
	f10_local9.alignment = LUI.Alignment.Left
	f10_local9.color = Colors.primary_text_color
	
	local clanWarLabel = LUI.UIText.new( f10_local9 )
	clanWarLabel.id = "clan_war_label_id"
	self:addElement( clanWarLabel )
	self.clanWarLabel = clanWarLabel
	
	f10_local9 = CoD.CreateState( -150, 0, 0, f10_local3.Height, CoD.AnchorTypes.TopRight )
	f10_local9.font = f10_local3.Font
	f10_local9.alignment = LUI.Alignment.Right
	f10_local9.color = Colors.s1.text_focused
	f10_local9.glow = LUI.GlowState.Orange
	f10_local9.alpha = 1
	
	local engagedText = LUI.UIText.new( f10_local9 )
	engagedText.id = "clan_war_engaged_id"
	engagedText:setText( Engine.Localize( "CLANS_ENGAGED" ) )
	engagedText:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:addElement( engagedText )
	self.engagedText = engagedText
	
	local f10_local12 = CoD.CreateState( 0, f10_local3.Height + f10_local4, 0, 0, CoD.AnchorTypes.All )
	f10_local12.spacing = f10_local4
	local f10_local13 = LUI.UIHorizontalList.new( f10_local12 )
	f10_local13.id = "clan_card_stats_id"
	self:addElement( f10_local13 )
	self.cwRank = AddClanStatBox( f10_local13, "clan_wars_rank_id", Engine.Localize( "LUA_MENU_RANK_CAPS" ), f10_local6, f10_local7 )
	self.cwPoints = AddClanStatBox( f10_local13, "clan_wars_points_id", Engine.ToUpperCase( Engine.Localize( "CLANS_POINTS" ) ), f10_local6, f10_local7 )
	self.cwWins = AddClanStatBox( f10_local13, "clan_wars_wins_id", Engine.Localize( "LUA_MENU_WINS_CAPS" ), f10_local6, f10_local7 )
	self.cwNodesHeld = AddClanStatBox( f10_local13, "clan_wars_holding", Engine.ToUpperCase( Engine.Localize( "CLANS_NODES_HELD" ) ), f10_local6, f10_local7 )
	self:registerEventHandler( "update_clan_war_info", LUI.ClanWarsStatsWidget.FeedContent )
	LUI.ClanWarsStatsWidget.FeedContent( self, f10_arg1 )
	return self
end

LUI.ClanWarsStatsWidget.FeedContent = function ( f11_arg0, f11_arg1 )
	if not f11_arg1 then
		f11_arg1 = {}
	end
	if f11_arg1.cwName then
		f11_arg0.cwName:setText( f11_arg1.cwName )
	end
	if f11_arg1.cwRank then
		f11_arg0.cwRank:setText( CoD.GetPlacementStringForNum( f11_arg1.cwRank ) )
	end
	if f11_arg1.cwPoints then
		f11_arg0.cwPoints:setText( f11_arg1.cwPoints )
	end
	if f11_arg1.cwWins then
		f11_arg0.cwWins:setText( f11_arg1.cwWins )
	end
	if f11_arg1.cwNodesHeld then
		f11_arg0.cwNodesHeld:setText( f11_arg1.cwNodesHeld )
	end
	if f11_arg1.cwDivision then
		f11_arg0.clanWarLabel:setText( Engine.Localize( "CLANS_CLAN_WARS_WITH_NAME", Engine.Localize( GetClanDivisionName( f11_arg1.cwDivision ) ) ) )
	end
	if f11_arg1.cwActive ~= nil then
		f11_arg0.engagedText:animateToState( f11_arg1.cwActive and "default" or "hidden" )
	end
end

LUI.ClanBankWidget.build = function ( f12_arg0, f12_arg1, f12_arg2 )
	return LUI.ClanBankWidget.new( nil )
end

LUI.ClanBankWidget.new = function ( f13_arg0, f13_arg1 )
	if not f13_arg0 then
		f13_arg0 = CoD.CreateState( 0, 510, CoD.DesignGridHelper( 5, 1 ), 570, CoD.AnchorTypes.TopLeft )
	end
	local f13_local0 = f13_arg0.right - f13_arg0.left
	local f13_local1 = f13_arg0.bottom - f13_arg0.top
	local f13_local2 = 4
	local f13_local3 = f13_local0 - 0
	local f13_local4 = CoD.TextSettings.TitleFontSmall
	local f13_local5 = CoD.TextSettings.TitleFontMedium
	local f13_local6 = CoD.CreateState( 0, f13_local2, 0, f13_local2 + f13_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f13_local6.font = f13_local4.Font
	f13_local6.alignment = LUI.Alignment.Center
	f13_local6.color = Colors.white
	local f13_local7 = CoD.CreateState( 0, f13_local2 + f13_local4.Height, 0, f13_local2 + f13_local4.Height + f13_local5.Height, CoD.AnchorTypes.TopLeftRight )
	f13_local7.font = f13_local5.Font
	f13_local7.alignment = LUI.Alignment.Center
	f13_local7.color = Colors.s1.text_focused
	f13_local7.glow = LUI.GlowState.Orange
	local self = LUI.UIElement.new( f13_arg0 )
	self.id = "clan_bank_widget"
	local f13_local9 = CoD.CreateState( 0, 0, f13_local3, 0, CoD.AnchorTypes.TopBottomLeft )
	f13_local9.alpha = 0.15
	local f13_local10 = LUI.UIBackgroundPanel.new( f13_local9 )
	f13_local10.id = "my_bank_id"
	self:addElement( f13_local10 )
	local f13_local11 = LUI.UIText.new( f13_local6 )
	f13_local11.id = "my_bank_label"
	f13_local11:setText( Engine.ToUpperCase( Engine.Localize( "CLANS_MY_BANK" ) ) )
	f13_local10:addElement( f13_local11 )
	
	local myBank = LUI.UIText.new( f13_local7 )
	myBank.id = "my_bank_value"
	f13_local10:addElement( myBank )
	self.myBank = myBank
	
	self:registerEventHandler( "update_clan_bank", LUI.ClanBankWidget.FeedContent )
	LUI.ClanBankWidget.FeedContent( element, f13_arg1 )
	return self
end

LUI.ClanBankWidget.FeedContent = function ( f14_arg0, f14_arg1 )
	if not f14_arg1 then
		f14_arg1 = {}
	end
	if f14_arg1.tokenCount then
		assert( f14_arg0.myBank )
		f14_arg0.myBank:setText( f14_arg1.tokenCount )
	end
end

LUI.ClanPlaylistInfoWidget.build = function ( f15_arg0, f15_arg1, f15_arg2 )
	return LUI.ClanPlaylistInfoWidget.new( nil )
end

LUI.ClanPlaylistInfoWidget.new = function ( f16_arg0, f16_arg1 )
	if not f16_arg0 then
		local f16_local0 = CoD.DesignGridHelper( 9, 1 )
		f16_arg0 = CoD.CreateState( f16_local0, 524, f16_local0 + CoD.DesignGridHelper( 8 ), 608, CoD.AnchorTypes.TopLeft )
	end
	local f16_local0 = f16_arg0.right - f16_arg0.left
	local f16_local1 = f16_arg0.bottom - f16_arg0.top
	local f16_local2 = 10
	local f16_local3 = 4
	local f16_local4 = (f16_local0 - f16_local2 * 2) * 0.75
	local f16_local5 = CoD.TextSettings.BodyFont18
	local f16_local6 = (f16_local0 - f16_local2 * 2) / 3
	local self = LUI.UIElement.new( f16_arg0 )
	self.id = "clan_playlist_info_widget"
	self.bonusWidth = f16_local6
	self.bonusFont = f16_local5
	local f16_local8 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f16_local8.alpha = 0.15
	local f16_local9 = LUI.UIBackgroundPanel.new( f16_local8 )
	f16_local9.id = "background"
	self:addElement( f16_local9 )
	f16_local8 = CoD.CreateState( f16_local2, f16_local3, f16_local4, f16_local3 + f16_local5.Height, CoD.AnchorTypes.TopLeft )
	f16_local8.font = f16_local5.Font
	f16_local8.alignment = LUI.Alignment.Left
	f16_local8.color = Colors.primary_text_color
	
	local clanName = LUI.UIText.new( f16_local8 )
	clanName.id = "clanName"
	self:addElement( clanName )
	self.clanName = clanName
	
	local f16_local11 = f16_local3 + f16_local5.Height + 2
	f16_local8 = CoD.CreateState( f16_local2 - 6, f16_local11, f16_local2 - 2, f16_local11 + f16_local5.Height, CoD.AnchorTypes.TopLeft )
	f16_local8.color = Colors.red
	local f16_local12 = LUI.UIImage.new( f16_local8 )
	f16_local12.id = "targetStrip"
	self:addElement( f16_local12 )
	f16_local8 = CoD.CreateState( f16_local2, f16_local11, -f16_local2, f16_local11 + f16_local5.Height, CoD.AnchorTypes.TopLeftRight )
	f16_local8.font = f16_local5.Font
	f16_local8.alignment = LUI.Alignment.Left
	f16_local8.color = Colors.primary_text_color
	
	local target = LUI.UIText.new( f16_local8 )
	target.id = "clanTarget"
	self:addElement( target )
	self.target = target
	
	local f16_local14 = f16_local11 + f16_local5.Height + 2
	f16_local8 = CoD.CreateState( f16_local2 - 6, f16_local14, f16_local2 - 2, f16_local14 + f16_local5.Height, CoD.AnchorTypes.TopLeft )
	f16_local8.color = Colors.yellow
	local f16_local15 = LUI.UIImage.new( f16_local8 )
	f16_local15.id = "modStrip"
	self:addElement( f16_local15 )
	f16_local8 = CoD.CreateState( f16_local2, f16_local14, -f16_local2, f16_local14 + f16_local5.Height, CoD.AnchorTypes.TopLeftRight )
	f16_local8.font = f16_local5.Font
	f16_local8.alignment = LUI.Alignment.Left
	f16_local8.color = Colors.primary_text_color
	local f16_local16 = LUI.UIText.new( f16_local8 )
	f16_local16.id = "modifierLabel"
	f16_local16:setText( Engine.Localize( "LUA_MENU_CLAN_WARS_BONUS" ) )
	self:addElement( f16_local16 )
	local f16_local17 = f16_local14 + f16_local5.Height + 2
	f16_local8 = CoD.CreateState( f16_local2, f16_local17, -f16_local2, f16_local17 + f16_local5.Height, CoD.AnchorTypes.TopLeftRight )
	f16_local8.alignment = LUI.Alignment.Left
	f16_local8.color = Colors.primary_text_color
	
	local modifierList = LUI.UIHorizontalList.new( f16_local8 )
	modifierList.id = "modifierList"
	self:addElement( modifierList )
	self.modifierList = modifierList
	
	self:registerEventHandler( "update_clan_playlist_info", LUI.ClanPlaylistInfoWidget.FeedContent )
	LUI.ClanPlaylistInfoWidget.FeedContent( self, f16_arg1 )
	return self
end

LUI.ClanPlaylistInfoWidget.FeedContent = function ( f17_arg0, f17_arg1 )
	if not f17_arg1 then
		f17_arg1 = {}
	end
	if f17_arg1.clanName then
		assert( f17_arg0.clanName )
		f17_arg0.clanName:setText( f17_arg1.clanName )
	end
	if f17_arg1.activeTarget then
		assert( f17_arg0.target )
		f17_arg0.target:setText( Engine.Localize( "CLANS_ACTIVE_TARGET_LABEL", GetClanWarsActiveTargetName( f17_arg1.activeTarget ) ) )
	end
	if f17_arg1.modifierList then
		assert( f17_arg0.modifierList )
		f17_arg0.modifierList:closeChildren()
		local f17_local0 = #f17_arg1.modifierList
		local f17_local1 = CoD.CreateState( 0, 0, f17_arg0.bonusWidth, 0, CoD.AnchorTypes.TopBottomLeft )
		f17_local1.font = f17_arg0.bonusFont.Font
		f17_local1.alignment = LUI.Alignment.Left
		f17_local1.color = Colors.primary_text_color
		for f17_local2 = 1, math.min( f17_local0, 3 ), 1 do
			local f17_local5 = f17_arg1.modifierList[f17_local2].gametypeAbbrv
			local f17_local6 = f17_arg1.modifierList[f17_local2].modValue
			local self = LUI.UIText.new( f17_local1 )
			self.id = "mod" .. f17_local2
			self:setText( Engine.Localize( "CLANS_BONUS_NAME_PERCENT", f17_local5, f17_local6 ) )
			f17_arg0.modifierList:addElement( self )
		end
		if f17_local0 < 1 then
			local f17_local2 = LUI.UIText.new( f17_local1 )
			f17_local2.id = "mod_none"
			f17_local2:setText( Engine.Localize( "MENU_NONE" ) )
			f17_arg0.modifierList:addElement( f17_local2 )
		end
	end
end

LUI.ClanIntelWidget.build = function ( f18_arg0, f18_arg1, f18_arg2 )
	return LUI.ClanIntelWidget.new( nil )
end

LUI.ClanIntelWidget.new = function ( f19_arg0, f19_arg1 )
	if not f19_arg0 then
		f19_arg0 = CoD.CreateState( 0, 300, CoD.DesignGridHelper( 5, 1 ), 520, CoD.AnchorTypes.TopLeft )
	end
	local f19_local0 = f19_arg0.right - f19_arg0.left
	local f19_local1 = f19_arg0.bottom - f19_arg0.top
	local f19_local2 = 2
	local f19_local3 = CoD.TextSettings.TitleFontSmall
	local self = LUI.UIElement.new( f19_arg0 )
	self.id = "clan_bank_widget"
	local f19_local5 = CoD.CreateState( 0, 0, 0, f19_local3.Height, CoD.AnchorTypes.TopLeftRight )
	f19_local5.font = f19_local3.Font
	f19_local5.alignment = LUI.Alignment.Left
	f19_local5.color = Colors.primary_text_color
	local f19_local6 = LUI.UIText.new( f19_local5 )
	f19_local6.id = "intelHeader"
	f19_local6:setText( Engine.Localize( "CLANS_CLAN_INTEL" ) )
	self:addElement( f19_local6 )
	f19_local5 = CoD.CreateState( 0, f19_local3.Height, 0, 0, CoD.AnchorTypes.All )
	f19_local5.spacing = f19_local2
	
	local intelList = LUI.UIVerticalList.new( f19_local5 )
	intelList.id = "intelList"
	self:addElement( intelList )
	self.intelList = intelList
	
	self.populateIntel = LUI.ClanIntelWidget.PopulateIntel
	return self
end

LUI.ClanIntelWidget.AddIntelItem = function ( f20_arg0, f20_arg1, f20_arg2 )
	local f20_local0 = 50
	local f20_local1 = LUI.MenuGenericButtons.TitleFontTiny
	local f20_local2 = CoD.TextSettings.TitleFontSmall
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, f20_local0, CoD.AnchorTypes.TopLeftRight ) )
	local f20_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f20_local4.alpha = 0.15
	local f20_local5 = LUI.UIBackgroundPanel.new( f20_local4 )
	f20_local5.id = "background"
	self:addElement( f20_local5 )
	f20_local4 = CoD.CreateState( LUI.MenuTemplate.ButtonStyle.text_padding_without_content, -f20_local1.Height, 0, 0, CoD.AnchorTypes.LeftRight )
	f20_local4.font = f20_local1.Font
	f20_local4.alignment = LUI.Alignment.Left
	f20_local4.color = Colors.grey_6
	local f20_local6 = LUI.UIText.new( f20_local4 )
	f20_local6.id = "intelTitle"
	f20_local6:setText( f20_arg1 )
	self:addElement( f20_local6 )
	f20_local4 = CoD.CreateState( LUI.MenuTemplate.ButtonStyle.text_padding_without_content, 0, 0, f20_local2.Height, CoD.AnchorTypes.LeftRight )
	f20_local4.font = f20_local2.Font
	f20_local4.alignment = LUI.Alignment.Left
	f20_local4.color = Colors.primary_text_color
	local f20_local7 = LUI.UIText.new( f20_local4 )
	f20_local7.id = "intelBody"
	f20_local7:setText( f20_arg2 )
	self:addElement( f20_local7 )
	f20_arg0.intelList:addElement( self )
end

LUI.ClanIntelWidget.PopulateIntel = function ( f21_arg0, f21_arg1, f21_arg2 )
	local f21_local0 = 3
	local f21_local1 = {}
	local f21_local2 = nil
	if f21_arg2 then
		f21_local2 = Clan.GetRemoteClanIntelData( f21_arg1 )
	else
		f21_local2 = Clan.GetIntelData( f21_arg1 )
	end
	if #f21_local1 < f21_local0 and f21_local2.lastUnlock and f21_local2.lastUnlock ~= "" then
		f21_local1[#f21_local1 + 1] = {
			title = Engine.Localize( "CLANS_LAST_UNLOCK" ),
			body = Engine.Localize( f21_local2.lastUnlock )
		}
	end
	if #f21_local1 < f21_local0 and f21_local2.activeTarget and f21_local2.activeTarget > 0 then
		f21_local1[#f21_local1 + 1] = {
			title = Engine.Localize( "CLANS_ACTIVE_TARGET" ),
			body = GetClanWarsActiveTargetName( f21_local2.activeTarget )
		}
	end
	if #f21_local1 < f21_local0 and f21_local2.cwRank and f21_local2.cwRank > 0 then
		f21_local1[#f21_local1 + 1] = {
			title = Engine.Localize( "CLANS_WARS_RANK" ),
			body = CoD.GetPlacementStringForNum( f21_local2.cwRank )
		}
	end
	if #f21_local1 < f21_local0 and f21_local2.modifierList and #f21_local2.modifierList > 0 then
		for f21_local3 = 1, #f21_local2.modifierList, 1 do
			f21_local1[#f21_local1 + 1] = {
				title = Engine.Localize( "LUA_MENU_CLAN_WARS_BONUS" ),
				body = Engine.Localize( "CLANS_BONUS_NAME_PERCENT", f21_local2.modifierList[f21_local3].bonusName, f21_local2.modifierList[f21_local3].modValue )
			}
			if f21_local0 <= #f21_local1 then
				break
			end
		end
	end
	if #f21_local1 < 1 then
		local f21_local3 = ""
		if f21_arg2 then
			f21_local3 = Clan.GetRemoteName()
		else
			f21_local3 = Clan.GetName( f21_arg1 )
		end
		f21_local1[#f21_local1 + 1] = {
			title = Engine.Localize( "MENU_CLAN_CREATED" ),
			body = f21_local3
		}
	end
	f21_arg0.intelList:closeChildren()
	for f21_local3 = 1, #f21_local1, 1 do
		LUI.ClanIntelWidget.AddIntelItem( f21_arg0, f21_local1[f21_local3].title, f21_local1[f21_local3].body )
	end
end

LUI.MenuBuilder.registerType( "ClanCard", LUI.ClanCard.build )
LUI.MenuBuilder.registerType( "ClanStatsWidget", LUI.ClanStatsWidget.build )
LUI.MenuBuilder.registerType( "ClanWarsStatsWidget", LUI.ClanWarsStatsWidget.build )
LUI.MenuBuilder.registerType( "ClanBankWidget", LUI.ClanBankWidget.build )
LUI.MenuBuilder.registerType( "ClanIntelWidget", LUI.ClanIntelWidget.build )
