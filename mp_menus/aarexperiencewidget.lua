local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.AARExperienceWidget = InheritFrom( LUI.UIElement )
AARExperienceWidgetGlobals = {
	UIProgressBarProperties = {
		progress_segments = 2,
		progress_values = {
			0,
			0
		},
		segment_colors = {
			Colors.white,
			{
				r = 1,
				g = 0.92,
				b = 0.43
			}
		},
		segment_alphas = {
			0.6,
			1
		},
		border_thickness = 2,
		border_padding = 3,
		border_alpha = 0.35,
		background_alpha = 0,
		animation_duration = 750
	},
	DefaultWidgetProperties = {
		controller = nil,
		skip_animation = false,
		preview_gain = nil,
		prestige_fanfare = false,
		ignore_last_game_unlocks = false,
		experience_gain_sound = "ui_mp_upgrage_xp_bar_fill",
		rankup_slide_sound = nil,
		promotion_sound = "mp_level_up",
		unlock_sound = "ui_cac_reinforce_reveal_item",
		start_animation_delay = 500,
		experience_bar_width = 346,
		experience_bar_height = 28,
		experience_remaining_interval = 32,
		experience_title_font = CoD.TextSettings.BodyFontSmall,
		experience_value_font = CoD.TextSettings.BodyFont,
		experience_remaining_font = CoD.TextSettings.BodyFontSmall,
		experience_title_color = Colors.yellow,
		experience_value_color = Colors.yellow,
		experience_remaining_color = Colors.white,
		rank_icon_margin = 2,
		rank_icon_size = 96,
		rank_font = CoD.TextSettings.BodyFontSmall,
		rank_color = Colors.white,
		promotion_icon_margin = 2,
		promotion_title_font = CoD.TextSettings.BodyFont,
		promotion_name_font = CoD.TextSettings.BodyFontBold24,
		promotion_rank_font = CoD.TextSettings.BodyFontSmall,
		promotion_title_color = Colors.white,
		promotion_name_color = Colors.white,
		promotion_rank_color = Colors.white,
		unlock_icon_margin = 2,
		unlock_title_font = CoD.TextSettings.BodyFont,
		unlock_name_font = CoD.TextSettings.BodyFontBold24,
		unlock_category_font = CoD.TextSettings.BodyFontSmall,
		unlock_title_color = Colors.white,
		unlock_name_color = Colors.white,
		unlock_category_color = Colors.white,
		unlock_inventory_card_width = 384,
		unlock_inventory_card_height = 192,
		unlock_inventory_card_style = LUI.InventoryCard.Style.ArmoryCard,
		normal_icon_size = 160,
		large_icon_size = 192
	}
}
LUI.AARExperienceWidget.build = function ( f1_arg0, f1_arg1 )
	return LUI.AARExperienceWidget.new( nil, f1_arg1 )
end

LUI.AARExperienceWidget.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self:setClass( LUI.AARExperienceWidget )
	self:PopulateMissingProps( controller )
	self:ValidateProps( controller )
	local f2_local1 = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f2_local1:registerAnimationState( "visible", {
		alpha = 1
	} )
	f2_local1:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local1:animateToState( "hidden" )
	local f2_local2 = self.properties
	local f2_local3 = LUI.UIProgressBar.new( nil, LUI.ShallowCopy( AARExperienceWidgetGlobals.UIProgressBarProperties ) )
	f2_local3:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f2_local2.experience_bar_width,
		height = f2_local2.experience_bar_height,
		alpha = 1
	} )
	f2_local3:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local3:animateToState( "default" )
	local f2_local4 = LUI.UIText.new()
	f2_local4:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f2_local2.experience_bar_height / 2) - f2_local2.experience_value_font.Height,
		width = f2_local2.experience_bar_width,
		font = f2_local2.experience_title_font.Font,
		height = f2_local2.experience_title_font.Height,
		color = f2_local2.experience_title_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local4:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local4:animateToState( "default" )
	local f2_local5 = LUI.UIText.new()
	f2_local5:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f2_local2.experience_bar_height / 2),
		width = f2_local2.experience_bar_width,
		font = f2_local2.experience_value_font.Font,
		height = f2_local2.experience_value_font.Height,
		color = f2_local2.experience_value_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local5:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local5:animateToState( "default" )
	local f2_local6 = LUI.UIText.new()
	f2_local6:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.experience_bar_height / 2,
		width = f2_local2.experience_bar_width,
		font = f2_local2.experience_remaining_font.Font,
		height = f2_local2.experience_remaining_font.Height,
		color = f2_local2.experience_remaining_color,
		alignment = LUI.Alignment.Right,
		alpha = 1
	} )
	f2_local6:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local6:animateToState( "default" )
	local f2_local7 = LUI.UITimer.new( f2_local2.experience_remaining_interval, "remaining_xp_update", nil, false, false, false, true )
	f2_local7.id = "remaining_xp_timer"
	local f2_local8 = LUI.UIImage.new()
	f2_local8:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		right = -(f2_local2.experience_bar_width / 2) - f2_local2.rank_icon_margin,
		width = f2_local2.rank_icon_size,
		height = f2_local2.rank_icon_size,
		alpha = 1
	} )
	f2_local8:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local8:animateToState( "default" )
	local f2_local9 = LUI.UIText.new()
	f2_local9:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.rank_icon_size / 2 + f2_local2.rank_icon_margin,
		width = f2_local2.rank_icon_size,
		font = f2_local2.rank_font.Font,
		height = f2_local2.rank_font.Height,
		color = f2_local2.rank_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local9:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local9:animateToState( "default" )
	local f2_local10 = LUI.UIImage.new()
	f2_local10:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		left = f2_local2.experience_bar_width / 2 + f2_local2.rank_icon_margin,
		width = f2_local2.rank_icon_size,
		height = f2_local2.rank_icon_size,
		alpha = 1,
		yRot = 0
	} )
	f2_local10:registerAnimationState( "rankup_move", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f2_local2.rank_icon_size,
		height = f2_local2.rank_icon_size,
		yRot = 360
	} )
	f2_local10:registerAnimationState( "rankup_grow", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f2_local2.large_icon_size,
		height = f2_local2.large_icon_size
	} )
	f2_local10:registerAnimationState( "promotion_complete", {
		alpha = 0
	} )
	f2_local10:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local10:animateToState( "default" )
	local f2_local11 = LUI.UIText.new()
	f2_local11:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.rank_icon_size / 2 + f2_local2.rank_icon_margin,
		width = f2_local2.rank_icon_size,
		font = f2_local2.rank_font.Font,
		height = f2_local2.rank_font.Height,
		color = f2_local2.rank_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local11:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local11:animateToState( "default" )
	local f2_local12 = LUI.UIText.new()
	f2_local12:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f2_local2.large_icon_size / 2),
		width = f2_local2.experience_bar_width,
		font = f2_local2.promotion_title_font.Font,
		height = f2_local2.promotion_title_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 0
	} )
	f2_local12:registerAnimationState( "promotion_slide", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f2_local2.large_icon_size / 2) - f2_local2.promotion_icon_margin,
		width = f2_local2.experience_bar_width,
		font = f2_local2.promotion_title_font.Font,
		height = f2_local2.promotion_title_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local12:animateToState( "default" )
	local f2_local13 = LUI.UIText.new()
	f2_local13:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2,
		width = f2_local2.experience_bar_width,
		font = f2_local2.promotion_title_font.Font,
		height = f2_local2.promotion_title_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 0
	} )
	f2_local13:registerAnimationState( "promotion_slide", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2 + f2_local2.promotion_icon_margin,
		width = f2_local2.experience_bar_width,
		font = f2_local2.promotion_name_font.Font,
		height = f2_local2.promotion_name_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local13:animateToState( "default" )
	local f2_local14 = LUI.UIText.new()
	f2_local14:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2 + f2_local2.promotion_name_font.Height,
		width = f2_local2.experience_bar_width,
		font = f2_local2.promotion_rank_font.Font,
		height = f2_local2.promotion_title_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 0
	} )
	f2_local14:registerAnimationState( "promotion_slide", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f2_local2.experience_bar_width,
		top = f2_local2.large_icon_size / 2 + f2_local2.promotion_name_font.Height + f2_local2.promotion_icon_margin,
		font = f2_local2.promotion_rank_font.Font,
		height = f2_local2.promotion_rank_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local14:animateToState( "default" )
	local f2_local15 = LUI.InventoryImageContainer.new( f2_local2.normal_icon_size, nil, nil, f2_local1, self )
	LUI.InventoryImage.new( f2_local15 )
	LUI.InventoryEmblemImage.new( f2_local15 )
	LUI.InventoryNewSticker.new( f2_local2.normal_icon_size, f2_local15 )
	f2_local15:registerAnimationState( "unlock_visible", {
		scale = 0,
		alpha = 1
	} )
	f2_local15:registerAnimationState( "unlock_grow", {
		scale = f2_local2.large_icon_size / f2_local2.normal_icon_size - 1
	} )
	f2_local15:registerAnimationState( "unlock_complete", {
		alpha = 1
	} )
	f2_local15:animateToState( "default" )
	local f2_local16 = LUI.UIText.new()
	f2_local16:registerAnimationState( "default", {
		alpha = 0
	} )
	f2_local16:registerAnimationState( "unlock_visible", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f2_local2.large_icon_size / 2) - f2_local2.unlock_icon_margin,
		width = f2_local2.experience_bar_width,
		font = f2_local2.unlock_title_font.Font,
		height = f2_local2.unlock_title_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local16:animateToState( "default" )
	local f2_local17 = LUI.UIText.new()
	f2_local17:registerAnimationState( "default", {
		alpha = 0
	} )
	f2_local17:registerAnimationState( "unlock_visible", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2 + f2_local2.unlock_icon_margin,
		width = f2_local2.experience_bar_width * 2,
		font = f2_local2.unlock_name_font.Font,
		height = f2_local2.unlock_name_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local17:registerAnimationState( "unlock_grow", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2 + f2_local2.unlock_icon_margin,
		width = f2_local2.experience_bar_width * 2,
		font = f2_local2.unlock_name_font.Font,
		height = f2_local2.unlock_title_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local17:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local17:animateToState( "hidden" )
	local f2_local18 = LUI.UIText.new()
	f2_local18:registerAnimationState( "default", {
		alpha = 0
	} )
	f2_local18:registerAnimationState( "unlock_visible", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2 + f2_local2.unlock_name_font.Height + f2_local2.unlock_icon_margin,
		width = f2_local2.experience_bar_width,
		font = f2_local2.unlock_category_font.Font,
		height = f2_local2.unlock_category_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local18:registerAnimationState( "unlock_grow", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f2_local2.large_icon_size / 2 + f2_local2.unlock_name_font.Height + f2_local2.unlock_icon_margin,
		width = f2_local2.experience_bar_width,
		font = f2_local2.unlock_category_font.Font,
		height = f2_local2.unlock_name_font.Height,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f2_local18:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f2_local18:animateToState( "hidden" )
	local f2_local19 = LUI.UIElement.new()
	f2_local19:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f2_local2.unlock_inventory_card_width,
		height = f2_local2.unlock_inventory_card_height,
		alpha = 0
	} )
	f2_local19:registerAnimationState( "unlock_visible", {
		alpha = 1
	} )
	f2_local19:registerAnimationState( "unlock_complete", {
		alpha = 1
	} )
	f2_local19:animateToState( "default" )
	local f2_local20 = LUI.InventoryCard.new( f2_local2.unlock_inventory_card_style, 1, f2_local2.unlock_inventory_card_width, f2_local2.unlock_inventory_card_height, 0, 0 )
	f2_local20:makeNotFocusable()
	self.widgetContainer = f2_local1
	self.progressBar = f2_local3
	self.experienceTitle = f2_local4
	self.experienceValue = f2_local5
	self.experienceRemaining = f2_local6
	self.remainingExperienceTimer = f2_local7
	self.currentRank = f2_local8
	self.currentRankText = f2_local9
	self.nextRank = f2_local10
	self.nextRankText = f2_local11
	self.promotionTitle = f2_local12
	self.promotionRankName = f2_local13
	self.promotionRank = f2_local14
	self.unlockIconContainer = f2_local15
	self.unlockTitle = f2_local16
	self.unlockItemName = f2_local17
	self.unlockItemCategory = f2_local18
	self.inventoryCardHolder = f2_local19
	self.inventoryCard = f2_local20
	f2_local1:addElement( self.progressBar )
	self.progressBar:addElement( self.experienceTitle )
	self.progressBar:addElement( self.experienceValue )
	self.progressBar:addElement( self.experienceRemaining )
	f2_local1:addElement( self.remainingExperienceTimer )
	f2_local1:addElement( self.currentRank )
	self.currentRank:addElement( self.currentRankText )
	f2_local1:addElement( self.nextRank )
	self.nextRank:addElement( self.nextRankText )
	self.nextRank:addElement( self.promotionTitle )
	self.nextRank:addElement( self.promotionRankName )
	self.nextRank:addElement( self.promotionRank )
	f2_local1:addElement( self.inventoryCardHolder )
	self.inventoryCardHolder:addElement( self.inventoryCard )
	f2_local1:addElement( self.unlockTitle )
	f2_local1:addElement( self.unlockItemName )
	f2_local1:addElement( self.unlockItemCategory )
	self:addElement( self.widgetContainer )
	local f2_local21 = Engine.GetLuiRoot()
	if f2_local21:IsMenuInStack( "aar_summary_main" ) then
		local f2_local22 = AAR.GetScopedData()
		self.controller = f2_local2.controller or f2_local22.controller
	else
		self.controller = f2_local2.controller
	end
	if not self.controller then
		DebugPrint( "Must provide a controller if aar_summary_main is not in the menu stack" )
	end
	self:CreateAnimationSequences()
	return self
end

LUI.AARExperienceWidget.PopulateMissingProps = function ( f3_arg0, f3_arg1 )
	if not f3_arg1 then
		f3_arg1 = {}
	end
	if not f3_arg0.properties then
		f3_arg0.properties = f3_arg1
	end
	for f3_local3, f3_local4 in pairs( AARExperienceWidgetGlobals.DefaultWidgetProperties ) do
		if f3_arg1[f3_local3] == nil then
			f3_arg1[f3_local3] = f3_local4
		end
	end
end

LUI.AARExperienceWidget.ValidateProps = function ( f4_arg0, f4_arg1 )
	if f4_arg1 then
		local f4_local0 = assert
		local f4_local1 = f4_arg1.experience_title_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.experience_title_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.experience_value_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.experience_value_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.experience_remaining_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.experience_remaining_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.rank_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.rank_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.promotion_title_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.promotion_title_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.promotion_name_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.promotion_name_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.promotion_rank_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.promotion_rank_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.unlock_title_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.unlock_title_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.unlock_name_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.unlock_name_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
		f4_local0 = assert
		f4_local1 = f4_arg1.unlock_category_font.Font
		if f4_local1 then
			f4_local1 = f4_arg1.unlock_category_font.Height
		end
		f4_local0( f4_local1, "Invalid Font Table" )
	end
end

LUI.AARExperienceWidget.CreateAnimationSequences = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0.properties
	if not f5_arg1 then
		f5_arg1 = {}
	end
	if f5_local0.skip_animation and f5_arg1.name == "widget_play" then
		f5_local0.skip_animation = false
	end
	local f5_local1 = Rank.GetMaxRank()
	local f5_local2 = 0
	local f5_local3 = 0
	local f5_local4 = 0
	local f5_local5 = {}
	if not f5_local0.ignore_last_game_unlocks then
		f5_local5 = AAR.GetItemsUnlockedLastGame( f5_arg0.controller ) or {}
	end
	if f5_local0.prestige_fanfare then
		f5_local2 = 0
		f5_local3 = 0
		f5_local4 = 0
	elseif f5_local0.preview_gain and f5_local0.skip_animation then
		f5_local2 = f5_arg1.gained_xp or f5_local0.preview_gain
		f5_local4 = f5_arg1.previous_xp or AAR.GetCareerExperience( f5_arg0.controller )
		f5_local3 = f5_arg1.final_xp or f5_local4 + f5_local2
	else
		f5_local2 = f5_local0.preview_gain or f5_arg1.gained_xp or AAR.GetRoundTotalXP( f5_arg0.controller )
		f5_local3 = f5_arg1.final_xp or AAR.GetCareerExperience( f5_arg0.controller )
		f5_local4 = f5_arg1.previous_xp or f5_local3 - f5_local2
	end
	local f5_local6 = AAR.GetRankForXP( f5_local4 )
	local f5_local7 = AAR.GetRankForXP( f5_local3 )
	if f5_local0.skip_animation then
		f5_local6 = f5_local7
	end
	f5_arg0.sequence_data = {}
	for f5_local8 = f5_local6, f5_local7, 1 do
		local f5_local11
		if f5_local8 == f5_local6 then
			f5_local11 = f5_local0.start_animation_delay
			if not f5_local11 then
			
			else
				local f5_local12 = AAR.GetPrestigeLevel( f5_arg0.controller )
				local f5_local13 = Rank.GetRankMinXP( f5_local8 )
				local f5_local14 = Rank.GetRankMaxXP( f5_local8, f5_local12 )
				local f5_local15 = LUI.clamp( f5_local4, f5_local13, f5_local14 )
				local f5_local16 = LUI.clamp( f5_local3, f5_local13, f5_local14 )
				local f5_local17 = AAR.GetRankForXP( f5_local15 ) < AAR.GetRankForXP( f5_local16 )
				local f5_local18 = f5_local0.prestige_fanfare
				local f5_local19 = nil
				local f5_local20 = f5_local8 + 1
				local f5_local21 = f5_local12
				if f5_local1 < f5_local20 then
					if f5_local12 < Lobby.GetMaxPrestigeLevel() then
						f5_local20 = 0
						f5_local21 = f5_local12 + 1
					else
						f5_local20 = f5_local8
						f5_local21 = f5_local12
					end
				end
				if f5_local18 then
					f5_local19 = AAR.GetItemsUnlockedAtPrestige( f5_local12 ) or {}
					f5_local20 = 0
					f5_local21 = f5_local12
					f5_local12 = f5_local12 - 1
					f5_local13 = 0
					f5_local14 = 1
					f5_local15 = 0
					f5_local16 = 1
				else
					if f5_local17 then
						local f5_local22 = AAR.GetItemsUnlockedAtRank( AAR.GetRankForXP( f5_local16 ) )
					end
					f5_local19 = f5_local22 or {}
					if f5_local8 == f5_local7 then
						for f5_local26, f5_local27 in pairs( f5_local5 ) do
							if (f5_local27.Rank == nil or f5_local27.Rank == 0) and (f5_local27.Challenge ~= nil or f5_local27.Prestige ~= nil and f5_local27.Prestige ~= 0) then
								table.insert( f5_local19, f5_local27 )
							end
						end
					end
				end
				f5_arg0.sequence_data[#f5_arg0.sequence_data + 1] = {
					start_animation_delay = f5_local11,
					gained_xp = f5_local2,
					prestige = f5_local12,
					next_prestige = f5_local21,
					previous_rank = f5_local8,
					next_rank = f5_local20,
					rank_min_xp = f5_local13,
					rank_max_xp = f5_local14,
					start_xp = f5_local15,
					end_xp = f5_local16,
					rankup = f5_local17,
					prestige_up = f5_local18,
					unlocked_items = f5_local19
				}
			end
		end
		f5_local11 = 0
	end
	local f5_local8 = f5_arg0.sequence_data[1]
	if f5_local8.previous_rank ~= f5_local1 or f5_local8.start_xp ~= f5_local8.rank_max_xp then
		f5_local9 = false
	else
		local f5_local9 = true
	end
	if f5_local9 or f5_local8.prestige_up then
		f5_arg0.experienceTitle:animateToState( "hidden" )
		f5_arg0.experienceValue:animateToState( "hidden" )
	end
	if not f5_arg0.initialized then
		f5_arg0.progressBar.properties.progress_min = f5_local8.rank_min_xp
		f5_arg0.progressBar.properties.progress_max = f5_local8.rank_max_xp
		f5_arg0.progressBar.properties.progress_values = {
			f5_local8.start_xp,
			f5_local8.start_xp
		}
	else
		f5_arg0.initialized = false
		f5_arg0.progressBar:processEvent( {
			name = "progress_refresh",
			initializing = true,
			ignoreAnimationDuration = true,
			min = f5_local8.rank_min_xp,
			max = f5_local8.rank_max_xp,
			oldValues = {
				f5_local8.start_xp,
				f5_local8.start_xp
			},
			newValues = {
				f5_local8.start_xp,
				f5_local8.start_xp
			}
		} )
	end
	f5_arg0.progressBar:registerEventHandler( "initialize_complete_2", function ( element, event )
		f5_arg0:PlayAnimationSequences()
	end )
	f5_arg0.remainingExperienceTimer:registerEventHandler( "remaining_xp_update", function ( element, event )
		f5_arg0:RemainingXpAnimationFrame()
	end )
	f5_arg0.progressBar:registerEventHandler( "progress_complete_2", function ( element, event )
		f5_arg0:StartRankupAnimation()
	end )
	f5_arg0.nextRank:registerEventHandler( "transition_complete_rankup_move", function ( element, event )
		f5_arg0:StartPromotedAnimation()
	end )
	f5_arg0.nextRank:registerEventHandler( "transition_complete_promotion_complete", function ( element, event )
		f5_arg0:StartUnlockedItemsAnimation()
	end )
	f5_arg0.unlockIconContainer:registerEventHandler( "transition_complete_unlock_complete", function ( element, event )
		f5_arg0:UnlockedNextItemAnimation()
	end )
	f5_arg0.inventoryCardHolder:registerEventHandler( "transition_complete_unlock_complete", function ( element, event )
		f5_arg0:UnlockedNextItemAnimation()
	end )
	f5_arg0:registerEventHandler( "menu_close", LUI.AARExperienceWidget.RemainingXpStopSound )
	f5_arg0:registerEventHandler( "widget_play", LUI.AARExperienceWidget.CreateAnimationSequences )
end

LUI.AARExperienceWidget.PlayAnimationSequences = function ( f13_arg0 )
	if not f13_arg0.initialized then
		f13_arg0.sequence_index = 0
		f13_arg0.initialized = true
	end
	f13_arg0.widgetContainer:animateToState( "visible" )
	f13_arg0:dispatchEventToParent( {
		name = "widget_initialized"
	} )
	assert( #f13_arg0.sequence_data > 0, "Failed to create an animation sequence" )
	f13_arg0:StartGainXpAnimation()
end

LUI.AARExperienceWidget.StartGainXpAnimation = function ( f14_arg0 )
	local f14_local0 = f14_arg0.properties
	f14_arg0.sequence_index = (f14_arg0.sequence_index or 0) + 1
	local f14_local1 = f14_arg0.sequence_data[f14_arg0.sequence_index]
	if f14_local1 then
		f14_arg0.experienceTitle:setText( Engine.Localize( "@LUA_MENU_TOTAL_XP_EARNED_CAPS" ) )
		f14_arg0.experienceValue:setText( f14_local1.gained_xp )
		f14_arg0.experienceRemaining:setText( f14_arg0:GetRemainingXpText( f14_local1.rank_max_xp - f14_local1.start_xp ) )
		local f14_local2 = nil
		if f14_local1.prestige_up then
			if f14_local1.prestige <= Rank.GetMasterPrestigeLevel() then
				f14_local2 = Engine.Localize( "@LUA_MP_FRONTEND_PRESTIGE_NUM", f14_local1.prestige )
			else
				f14_local2 = Engine.Localize( "@LUA_MP_FRONTEND_MASTER_PRESTIGE_NUM", AAR.PrestigeToGrandMasterPrestigeLevel( f14_local1.prestige ) )
			end
		else
			f14_local2 = Engine.Localize( "@LUA_MP_FRONTEND_COMBAT_RANK", f14_local1.previous_rank + 1 )
		end
		f14_arg0.currentRankText:setText( f14_local2 )
		local f14_local3 = nil
		if not (f14_local1.next_rank ~= 0 or f14_local1.next_prestige <= 0) or f14_local1.prestige_up then
			if f14_local1.next_prestige <= Rank.GetMasterPrestigeLevel() then
				f14_local3 = Engine.Localize( "@LUA_MP_FRONTEND_PRESTIGE_NUM", f14_local1.next_prestige )
			else
				f14_local3 = Engine.Localize( "@LUA_MP_FRONTEND_MASTER_PRESTIGE_NUM", AAR.PrestigeToGrandMasterPrestigeLevel( f14_local1.next_prestige ) )
			end
		else
			f14_local3 = Engine.Localize( "@LUA_MP_FRONTEND_COMBAT_RANK", f14_local1.next_rank + 1 )
		end
		f14_arg0.nextRankText:setText( f14_local3 )
		local f14_local4 = Rank.GetCustomRankIcons( f14_local1.prestige, f14_local1.end_xp )
		local f14_local5 = Rank.GetCustomRankIcons( f14_local1.prestige, f14_local1.rank_max_xp )
		f14_arg0.currentRank:setImage( RegisterMaterial( Rank.GetRankIcon( f14_local1.previous_rank, f14_local1.prestige, f14_local4 ) ) )
		f14_arg0.nextRank:setImage( RegisterMaterial( Rank.GetRankIcon( f14_local1.next_rank, f14_local1.next_prestige, f14_local5 ) ) )
		f14_arg0.currentRank:animateToState( "default" )
		f14_arg0.nextRank:animateToState( "default" )
		f14_arg0.currentRankText:animateToState( "default" )
		f14_arg0.nextRankText:animateToState( "default" )
		f14_arg0.progressBar:animateToState( "default" )
		local f14_local6 = {
			name = "progress_refresh",
			target = f14_arg0,
			ignoreAnimationDuration = f14_local0.skip_animation,
			min = f14_local1.rank_min_xp,
			max = f14_local1.rank_max_xp,
			oldValues = {
				f14_local1.start_xp,
				f14_local1.start_xp
			},
			newValues = {
				f14_local1.start_xp,
				f14_local1.end_xp
			}
		}
		local f14_local7 = 0
		if not f14_local0.skip_animation then
			f14_local7 = f14_local1.start_animation_delay
		end
		f14_arg0:DelayCallFunc( f14_local7, function ()
			f14_arg0.progressBar:processEvent( f14_local6 )
			f14_arg0:StartRemainingXpAnimation()
		end )
	else
		f14_arg0.currentRank:animateToState( "default" )
		f14_arg0.nextRank:animateToState( "default" )
		f14_arg0.currentRankText:animateToState( "default" )
		f14_arg0.nextRankText:animateToState( "default" )
		f14_arg0.progressBar:animateToState( "default" )
		f14_arg0:dispatchEventToParent( {
			name = "widget_sequences_complete",
			dispatchChildren = true
		} )
	end
end

LUI.AARExperienceWidget.GetRemainingXpText = function ( f16_arg0, f16_arg1 )
	local f16_local0 = f16_arg0.properties
	local f16_local1 = f16_arg0.sequence_data[f16_arg0.sequence_index]
	local f16_local2 = Rank.GetMaxRank()
	if f16_local1 then
		local f16_local3
		if f16_local1.previous_rank ~= f16_local2 or f16_local1.start_xp ~= f16_local1.rank_max_xp then
			f16_local3 = false
		else
			f16_local3 = true
		end
		local f16_local4 = f16_local3
		local f16_local5
		if f16_local1.previous_rank ~= f16_local1.next_rank or f16_local1.prestige ~= f16_local1.next_prestige then
			f16_local5 = false
		else
			f16_local5 = f16_local4 and true
		end
		if f16_local1.prestige_up then
			return ""
		elseif f16_local5 then
			return Engine.Localize( "@LUA_MP_FRONTEND_COMBAT_RECORD_MAX_PRESTIGE" )
		elseif f16_local3 then
			return Engine.Localize( "@LUA_MP_FRONTEND_COMBAT_RECORD_PRESTIGE" )
		else
			return Engine.Localize( "@LUA_MENU_XP_REMAINING", f16_arg1 )
		end
	else
		return ""
	end
end

LUI.AARExperienceWidget.StartRemainingXpAnimation = function ( f17_arg0 )
	local f17_local0 = f17_arg0.properties
	local f17_local1 = f17_arg0.sequence_data[f17_arg0.sequence_index]
	if f17_local1 then
		if not f17_local0.skip_animation then
			if f17_arg0.progressBar.properties.animation_duration ~= 0 and f17_local0.experience_remaining_interval and f17_local0.experience_remaining_interval > 0 then
				f17_local1.remaining_xp = f17_local1.rank_max_xp - f17_local1.start_xp
				f17_local1.remaining_xp_delta = f17_local1.end_xp - f17_local1.start_xp
				LUI.UITimer.Enable( f17_arg0.remainingExperienceTimer )
				LUI.UITimer.Reset( f17_arg0.remainingExperienceTimer )
			end
		else
			f17_arg0.experienceRemaining:setText( f17_arg0:GetRemainingXpText( f17_local1.rank_max_xp - f17_local1.end_xp ) )
		end
	end
end

LUI.AARExperienceWidget.RemainingXpAnimationFrame = function ( f18_arg0 )
	local f18_local0 = f18_arg0.properties
	local f18_local1 = f18_arg0.sequence_data[f18_arg0.sequence_index]
	local f18_local2 = f18_arg0.progressBar:GetSegmentAnimationTimeLeft( 2 )
	if f18_local1 then
		f18_arg0.experienceRemaining:setText( f18_arg0:GetRemainingXpText( math.floor( f18_local1.remaining_xp - f18_local1.remaining_xp_delta * LUI.clamp( (f18_arg0.progressBar.properties.animation_duration - f18_local2) / f18_arg0.progressBar.properties.animation_duration, 0, 1 ) ) ) )
		if f18_local0.experience_gain_sound and f18_local0.experience_gain_sound ~= "" then
			local f18_local3 = f18_arg0.experience_sound_idx
			local f18_local4 = Engine.IsSoundPlaying
			local f18_local5 = f18_local4( f18_arg0.experience_sound_idx )
			local f18_local6 = Engine
			f18_local6 = f18_local4.PlaySound
			f18_local6 = f18_local4( f18_local0.experience_gain_sound )
			f18_arg0.experience_sound_idx = f18_local6
		end
	end
	local f18_local4 = f18_local3 and f18_local5 or f18_local6
	if not f18_local2 or f18_local2 == 0 or f18_local1 == nil then
		LUI.UITimer.Stop( f18_arg0.remainingExperienceTimer )
		LUI.UITimer.Disable( f18_arg0.remainingExperienceTimer )
		f18_arg0:RemainingXpStopSound()
	end
end

LUI.AARExperienceWidget.RemainingXpStopSound = function ( f19_arg0 )
	if f19_arg0.experience_sound_idx and Engine.IsSoundPlaying( f19_arg0.experience_sound_idx ) then
		Engine.StopSound( f19_arg0.experience_sound_idx )
		f19_arg0.experience_sound_idx = nil
	end
end

LUI.AARExperienceWidget.StartRankupAnimation = function ( f20_arg0 )
	local f20_local0 = f20_arg0.properties
	local f20_local1 = f20_arg0.sequence_data[f20_arg0.sequence_index]
	if (f20_local1.rankup or f20_local1.prestige_up) and not f20_local0.skip_animation then
		local f20_local2 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"default",
				300
			},
			{
				"hidden",
				300
			}
		} )
		f20_local2( f20_arg0.currentRank )
		f20_local2 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"default",
				300
			},
			{
				"hidden",
				300
			}
		} )
		f20_local2( f20_arg0.progressBar )
		f20_local2 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"default",
				300
			},
			{
				"rankup_move",
				350
			}
		} )
		f20_local2( f20_arg0.nextRank )
		if f20_local0.rankup_slide_sound and f20_local0.rankup_slide_sound ~= "" then
			Engine.PlaySound( f20_local0.rankup_slide_sound )
		end
	else
		f20_arg0:StartPromotedAnimation( true )
	end
end

LUI.AARExperienceWidget.StartPromotedAnimation = function ( f21_arg0, f21_arg1 )
	local f21_local0 = f21_arg0.properties
	local f21_local1 = f21_arg0.sequence_data[f21_arg0.sequence_index]
	if not f21_local0.skip_animation and not f21_arg1 then
		f21_arg0.promotionTitle:setText( Engine.Localize( "@RANK_PROMOTED" ) )
		f21_arg0.promotionRankName:setText( Engine.Localize( Engine.GetRankName( f21_local1.next_rank ) ) )
		f21_arg0.promotionRank:setText( Engine.Localize( "@LUA_MP_FRONTEND_COMBAT_RANK", f21_local1.next_rank + 1 ) )
		f21_arg0.nextRankText:animateToState( "hidden" )
		local f21_local2 = MBh.AnimateSequence( {
			{
				"rankup_grow",
				1500
			},
			{
				"rankup_grow",
				1500
			},
			{
				"promotion_complete",
				0
			}
		} )
		f21_local2( f21_arg0.nextRank )
		f21_local2 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"promotion_slide",
				200
			},
			{
				"promotion_slide",
				2800
			},
			{
				"default",
				0
			}
		} )
		f21_local2( f21_arg0.promotionTitle )
		f21_local2 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"promotion_slide",
				200
			},
			{
				"promotion_slide",
				2800
			},
			{
				"default",
				0
			}
		} )
		f21_local2( f21_arg0.promotionRankName )
		f21_local2 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"promotion_slide",
				200
			},
			{
				"promotion_slide",
				2800
			},
			{
				"default",
				0
			}
		} )
		f21_local2( f21_arg0.promotionRank )
		if f21_local0.promotion_sound and f21_local0.promotion_sound ~= "" then
			Engine.PlaySound( f21_local0.promotion_sound )
		end
	else
		f21_arg0:StartUnlockedItemsAnimation()
	end
end

LUI.AARExperienceWidget.StartUnlockedItemsAnimation = function ( f22_arg0 )
	local f22_local0 = f22_arg0.properties
	local f22_local1 = f22_arg0.sequence_data[f22_arg0.sequence_index]
	if f22_local1.unlocked_items and not f22_local0.skip_animation and #f22_local1.unlocked_items > 0 then
		f22_arg0.progressBar:animateToState( "hidden" )
		f22_arg0.currentRank:animateToState( "hidden" )
		f22_arg0.nextRank:animateToState( "hidden" )
		f22_arg0:UnlockedNextItemAnimation()
	else
		f22_arg0:StartGainXpAnimation()
	end
end

LUI.AARExperienceWidget.UnlockedNextItemAnimation = function ( f23_arg0 )
	local f23_local0 = f23_arg0.properties
	local f23_local1 = f23_arg0.sequence_data[f23_arg0.sequence_index]
	f23_local1.unlock_index = f23_local1.unlock_index or 0
	local f23_local2 = nil
	while f23_local1.unlock_index < #f23_local1.unlocked_items do
		f23_local1.unlock_index = f23_local1.unlock_index + 1
		local f23_local3 = f23_local1.unlocked_items[f23_local1.unlock_index]
		if not (not f23_local3.Type or not f23_local3.ItemId) or f23_local3.Guid then
			f23_local2 = f23_local3
			local f23_local4 = nil
			if f23_local3.Guid then
				f23_local4 = LUI.InventoryUtils.GetLootData( f23_local3.Guid )
			else
				f23_local4 = LUI.InventoryUtils.GetLootData( nil, nil, f23_local3 )
			end
			if f23_local4 then
				local f23_local5 = f23_local4.name
				if not f23_local5 then
				
				else
					f23_local2.name = f23_local5
					f23_local2.category = f23_local4.category or ""
					f23_local2.lootData = f23_local4
					if f23_local2.category == "" or f23_local4.image == nil and f23_local4.emblem == nil then
						f23_local2 = nil
					end
				end
				f23_local5 = f23_local4.lootName
				if not f23_local5 then
					f23_local5 = f23_local4.weaponName or ""
				end
				f23_local2.name = f23_local5
				f23_local2.category = f23_local4.category or ""
				f23_local2.lootData = f23_local4
				if f23_local2.category == "" or f23_local4.image == nil and f23_local4.emblem == nil then
					f23_local2 = nil
				end
			end
			f23_local2 = nil
		end
		f23_local2 = nil
	end
	if f23_local2 then
		f23_arg0.unlockTitle:setText( Engine.Localize( "@LUA_MENU_YOU_HAVE_UNLOCKED" ) )
		f23_arg0.unlockItemName:setText( f23_local2.name )
		f23_arg0.unlockItemCategory:setText( f23_local2.category )
		f23_arg0.inventoryCardHolder:animateToState( "default" )
		f23_arg0.unlockIconContainer:animateToState( "default" )
		if f23_local2.lootData and f23_local2.lootData.guid then
			LUI.InventoryCard.SetData( f23_arg0.inventoryCard, f23_local2.lootData )
			local f23_local3 = MBh.AnimateSequence( {
				{
					"unlock_visible",
					150
				},
				{
					"unlock_visible",
					700
				},
				{
					"unlock_complete",
					0
				}
			} )
			f23_local3( f23_arg0.inventoryCardHolder )
		elseif f23_local2.lootData and (f23_local2.lootData.image or f23_local2.lootData.emblem) then
			LUI.InventoryImageContainer.Update( f23_arg0.unlockIconContainer, f23_local2.lootData )
			local f23_local3 = MBh.AnimateSequence( {
				{
					"unlock_visible",
					150
				},
				{
					"unlock_grow",
					200
				},
				{
					"unlock_visible",
					150
				},
				{
					"unlock_visible",
					350
				},
				{
					"unlock_complete",
					0
				}
			} )
			f23_local3( f23_arg0.unlockIconContainer )
		else
			f23_arg0:UnlockedNextItemAnimation()
			return 
		end
		f23_local1.has_unlocked_item = true
		f23_arg0.unlockTitle:animateToState( "unlock_visible" )
		local f23_local3 = MBh.AnimateSequence( {
			{
				"unlock_visible",
				0
			},
			{
				"unlock_visible",
				150
			},
			{
				"unlock_grow",
				200
			},
			{
				"unlock_visible",
				150
			},
			{
				"unlock_visible",
				350
			}
		} )
		f23_local3( f23_arg0.unlockItemName )
		f23_local3 = MBh.AnimateSequence( {
			{
				"unlock_visible",
				0
			},
			{
				"unlock_visible",
				150
			},
			{
				"unlock_grow",
				200
			},
			{
				"unlock_visible",
				150
			},
			{
				"unlock_visible",
				350
			}
		} )
		f23_local3( f23_arg0.unlockItemCategory )
		if f23_local0.unlock_sound and f23_local0.unlock_sound ~= "" then
			Engine.PlaySound( f23_local0.unlock_sound )
		end
	else
		local f23_local3 = 0
		if f23_local1.has_unlocked_item then
			f23_local3 = 500
		end
		f23_arg0:DelayCallFunc( f23_local3, function ()
			f23_arg0:EndUnlockedItemAnimation()
		end )
	end
end

LUI.AARExperienceWidget.EndUnlockedItemAnimation = function ( f25_arg0 )
	f25_arg0.unlockIconContainer:animateToState( "default" )
	f25_arg0.inventoryCardHolder:animateToState( "default" )
	f25_arg0.unlockTitle:animateToState( "default" )
	f25_arg0.unlockItemName:animateToState( "default" )
	f25_arg0.unlockItemCategory:animateToState( "default" )
	f25_arg0:StartGainXpAnimation()
end

LUI.AARExperienceWidget.DelayCallFunc = function ( f26_arg0, f26_arg1, f26_arg2 )
	if not f26_arg1 or f26_arg1 == 0 then
		f26_arg2()
	else
		f26_arg0.timerIdx = (f26_arg0.timerIdx or 0) + 1
		local self = LUI.UITimer.new( f26_arg1, "delay_complete", nil, true )
		self.id = "delay_timer_" .. f26_arg0.timerIdx
		f26_arg0:registerEventHandler( "delay_complete", function ()
			f26_arg2()
			self:close()
		end )
		f26_arg0:addElement( self )
	end
end

LUI.MenuBuilder.registerType( "AARExperienceWidget", LUI.AARExperienceWidget.build )
LockTable( _M )
