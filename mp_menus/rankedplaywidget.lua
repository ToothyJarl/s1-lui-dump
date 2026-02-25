local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.RankedPlayWidget = InheritFrom( LUI.UIElement )
RankedPlayWidgetGlobals = {
	UIProgressBarProperties = {
		progress_segments = 2,
		progress_values = {
			0,
			0
		},
		segment_colors = {
			Colors.white,
			{
				r = 0.71,
				g = 0.84,
				b = 0.99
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
		animation_duration = 1500
	},
	DefaultWidgetProperties = {
		controller = nil,
		skip_animation = false,
		ignore_match_data = false,
		start_animation_delay = 1500,
		experience_bar_width = 346,
		experience_bar_height = 28,
		experience_remaining_interval = 32,
		experience_title_font = CoD.TextSettings.BodyFontSmall,
		experience_value_font = CoD.TextSettings.BodyFont,
		experience_remaining_font = CoD.TextSettings.BodyFontSmall,
		experience_title_color = {
			r = 0.71,
			g = 0.84,
			b = 0.99
		},
		experience_value_color = {
			r = 0.71,
			g = 0.84,
			b = 0.99
		},
		experience_remaining_color = {
			r = 0.71,
			g = 0.84,
			b = 0.99
		},
		division_icon_margin = 2,
		division_icon_size = 96,
		division_font = CoD.TextSettings.BodyFontSmall,
		division_color = Colors.white,
		challenge_message_font = CoD.TextSettings.BodyFontSmall,
		challenge_message_color = Colors.white,
		challenge_icon_border = "ui_icon_promotion_border",
		challenge_icons = {
			[RankedPlay.PromotionSlot.Incomplete] = nil,
			[RankedPlay.PromotionSlot.Win] = "ui_icon_promotion_win",
			[RankedPlay.PromotionSlot.Loss] = "ui_icon_promotion_loss"
		},
		challenge_promotion_arrow = "widg_btn_arrow_rt",
		challenge_relegation_arrow = "widg_btn_arrow_lt",
		challenge_arrow_icon_width = 64,
		challenge_division_icon_size = 96,
		challenge_slot_icon_size = 48,
		challenge_icon_padding = 4
	}
}
LUI.RankedPlayWidget.build = function ( f1_arg0, f1_arg1 )
	return LUI.RankedPlayWidget.new( nil, f1_arg1 )
end

LUI.RankedPlayWidget.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self:setClass( LUI.RankedPlayWidget )
	self:PopulateMissingProps( controller )
	self:ValidateProps( controller )
	local f2_local1 = self.properties
	local f2_local2 = Engine.GetLuiRoot()
	if f2_local2:IsMenuInStack( "aar_summary_main" ) then
		local f2_local3 = AAR.GetScopedData()
		self.controller = f2_local1.controller or f2_local3.controller
	else
		self.controller = f2_local1.controller
	end
	if not self.controller then
		DebugPrint( "Must provide a controller if aar_summary_main is not in the menu stack" )
	end
	self:AddTransitionChallengeContainer()
	self:AddDivisionPointsContainer()
	self:CreateAnimationSequences()
	return self
end

LUI.RankedPlayWidget.PopulateMissingProps = function ( f3_arg0, f3_arg1 )
	if not f3_arg1 then
		f3_arg1 = {}
	end
	if not f3_arg0.properties then
		f3_arg0.properties = f3_arg1
	end
	for f3_local3, f3_local4 in pairs( RankedPlayWidgetGlobals.DefaultWidgetProperties ) do
		if f3_arg1[f3_local3] == nil then
			f3_arg1[f3_local3] = f3_local4
		end
	end
end

LUI.RankedPlayWidget.ValidateProps = function ( f4_arg0, f4_arg1 )
	if f4_arg1 then
		
	else
		
	end
end

LUI.RankedPlayWidget.AddDivisionPointsContainer = function ( f5_arg0 )
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:animateToState( "default" )
	local f5_local1 = f5_arg0.properties
	local f5_local2 = LUI.UIProgressBar.new( nil, LUI.ShallowCopy( RankedPlayWidgetGlobals.UIProgressBarProperties ) )
	f5_local2:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f5_local1.experience_bar_width,
		height = f5_local1.experience_bar_height,
		alpha = 1
	} )
	f5_local2:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f5_local2:animateToState( "default" )
	local f5_local3 = LUI.UIText.new()
	f5_local3:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f5_local1.experience_bar_height / 2) - f5_local1.experience_value_font.Height,
		width = f5_local1.experience_bar_width,
		font = f5_local1.experience_title_font.Font,
		height = f5_local1.experience_title_font.Height,
		color = f5_local1.experience_title_color,
		alignment = LUI.Alignment.Center,
		alpha = 0
	} )
	f5_local3:registerAnimationState( "visible", {
		alpha = 1
	} )
	f5_local3:animateToState( "default" )
	local f5_local4 = LUI.UIText.new()
	f5_local4:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f5_local1.experience_bar_height / 2),
		width = f5_local1.experience_bar_width,
		font = f5_local1.experience_value_font.Font,
		height = f5_local1.experience_value_font.Height,
		color = f5_local1.experience_value_color,
		alignment = LUI.Alignment.Center,
		alpha = 0
	} )
	f5_local4:registerAnimationState( "visible", {
		alpha = 1
	} )
	f5_local4:animateToState( "default" )
	local f5_local5 = LUI.UIText.new()
	f5_local5:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f5_local1.experience_bar_height / 2,
		width = f5_local1.experience_bar_width,
		font = f5_local1.experience_remaining_font.Font,
		height = f5_local1.experience_remaining_font.Height,
		color = f5_local1.experience_remaining_color,
		alignment = LUI.Alignment.Right,
		alpha = 1
	} )
	f5_local5:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f5_local5:animateToState( "default" )
	local f5_local6 = LUI.UIImage.new()
	f5_local6:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		right = -(f5_local1.experience_bar_width / 2) - f5_local1.division_icon_margin,
		width = f5_local1.division_icon_size,
		height = f5_local1.division_icon_size,
		alpha = 1
	} )
	f5_local6:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f5_local6:animateToState( "default" )
	local f5_local7 = LUI.UIText.new()
	f5_local7:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f5_local1.division_icon_size / 2 + f5_local1.division_icon_margin,
		width = f5_local1.division_icon_size,
		font = f5_local1.division_font.Font,
		height = f5_local1.division_font.Height,
		color = f5_local1.division_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f5_local7:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f5_local7:animateToState( "default" )
	local f5_local8 = LUI.UIImage.new()
	f5_local8:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		left = f5_local1.experience_bar_width / 2 + f5_local1.division_icon_margin,
		width = f5_local1.division_icon_size,
		height = f5_local1.division_icon_size,
		alpha = 1
	} )
	f5_local8:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f5_local8:animateToState( "default" )
	local f5_local9 = LUI.UIText.new()
	f5_local9:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		top = f5_local1.division_icon_size / 2 + f5_local1.division_icon_margin,
		width = f5_local1.division_icon_size,
		font = f5_local1.division_font.Font,
		height = f5_local1.division_font.Height,
		color = f5_local1.division_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f5_local9:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f5_local9:animateToState( "default" )
	f5_arg0.divisionPointsContainer = self
	f5_arg0.progressBar = f5_local2
	f5_arg0.experienceTitle = f5_local3
	f5_arg0.experienceValue = f5_local4
	f5_arg0.experienceRemaining = f5_local5
	f5_arg0.currentDivision = f5_local6
	f5_arg0.currentDivisionText = f5_local7
	f5_arg0.nextDivision = f5_local8
	f5_arg0.nextDivisionText = f5_local9
	self:addElement( f5_arg0.progressBar )
	f5_arg0.progressBar:addElement( f5_arg0.experienceTitle )
	f5_arg0.progressBar:addElement( f5_arg0.experienceValue )
	f5_arg0.progressBar:addElement( f5_arg0.experienceRemaining )
	self:addElement( f5_arg0.currentDivision )
	f5_arg0.currentDivision:addElement( f5_arg0.currentDivisionText )
	self:addElement( f5_arg0.nextDivision )
	f5_arg0.nextDivision:addElement( f5_arg0.nextDivisionText )
	f5_arg0:addElement( f5_arg0.divisionPointsContainer )
end

LUI.RankedPlayWidget.AddTransitionChallengeContainer = function ( f6_arg0 )
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:registerAnimationState( "challenge_complete", {
		alpha = 1
	} )
	self:animateToState( "default" )
	local f6_local1 = f6_arg0.properties
	local f6_local2 = LUI.UIImage.new()
	f6_local2:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		right = -(f6_local1.challenge_arrow_icon_width / 2 + f6_local1.challenge_icon_padding),
		bottom = -(f6_local1.challenge_message_font.Height * 0.5),
		width = f6_local1.challenge_division_icon_size,
		height = f6_local1.challenge_division_icon_size,
		alpha = 1
	} )
	f6_local2:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f6_local2:animateToState( "default" )
	local f6_local3 = LUI.UIImage.new()
	f6_local3:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		left = f6_local1.challenge_arrow_icon_width / 2 + f6_local1.challenge_icon_padding,
		bottom = -(f6_local1.challenge_message_font.Height * 0.5),
		width = f6_local1.challenge_division_icon_size,
		height = f6_local1.challenge_division_icon_size,
		alpha = 1
	} )
	f6_local3:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f6_local3:animateToState( "default" )
	local f6_local4 = LUI.UIElement.new()
	f6_local4:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		bottom = -(f6_local1.challenge_message_font.Height * 0.5),
		width = f6_local1.challenge_arrow_icon_width,
		height = f6_local1.challenge_division_icon_size,
		alpha = 1
	} )
	f6_local4:animateToState( "default" )
	local f6_local5 = LUI.UIImage.new()
	f6_local5:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f6_local1.challenge_arrow_icon_width,
		height = f6_local1.challenge_division_icon_size / 2,
		alpha = 1
	} )
	f6_local5:registerAnimationState( "relegation", {
		material = RegisterMaterial( f6_local1.challenge_relegation_arrow )
	} )
	f6_local5:registerAnimationState( "promotion", {
		material = RegisterMaterial( f6_local1.challenge_promotion_arrow )
	} )
	f6_local5:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f6_local5:animateToState( "default" )
	local f6_local6 = LUI.UIText.new()
	f6_local6:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f6_local1.experience_bar_width * 2,
		font = f6_local1.challenge_message_font.Font,
		height = f6_local1.challenge_message_font.Height,
		color = f6_local1.challenge_message_color,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	f6_local6:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f6_local6:animateToState( "default" )
	local f6_local7 = LUI.UIElement.new()
	f6_arg0.challengeContainer = self
	f6_arg0.leftChallengeDivision = f6_local2
	f6_arg0.rightChallengeDivision = f6_local3
	f6_arg0.challengeArrow = f6_local5
	f6_arg0.challengeMessage = f6_local6
	f6_arg0.challengeSlotsContainer = f6_local7
	f6_local4:addElement( f6_arg0.challengeArrow )
	self:addElement( f6_arg0.leftChallengeDivision )
	self:addElement( f6_arg0.rightChallengeDivision )
	self:addElement( f6_local4 )
	self:addElement( f6_arg0.challengeMessage )
	self:addElement( f6_arg0.challengeSlotsContainer )
	f6_arg0:addElement( f6_arg0.challengeContainer )
end

LUI.RankedPlayWidget.RefreshChallengeSlots = function ( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg0.properties
	local f7_local1 = f7_arg0.challengeSlotsContainer
	if f7_local1 then
		if not f7_local1.slots or #f7_local1.slots ~= #f7_arg1 then
			f7_local1:closeChildren()
			f7_local1.slots = {}
			local f7_local2 = f7_local0.challenge_slot_icon_size * #f7_arg1 + f7_local0.challenge_icon_padding * (#f7_arg1 - 1)
			f7_local1:registerAnimationState( "default", {
				leftAnchor = false,
				topAnchor = false,
				rightAnchor = false,
				bottomAnchor = false,
				left = -(f7_local2 / 2),
				top = f7_local0.challenge_message_font.Height,
				width = f7_local2,
				height = f7_local0.challenge_slot_icon_size,
				alpha = 1
			} )
			f7_local1:registerAnimationState( "hidden", {
				alpha = 0
			} )
			f7_local1:animateToState( "default" )
			for f7_local3 = 1, #f7_arg1, 1 do
				local self = LUI.UIImage.new()
				self:registerAnimationState( "default", {
					leftAnchor = true,
					topAnchor = true,
					rightAnchor = false,
					bottomAnchor = false,
					left = (f7_local3 - 1) * (f7_local0.challenge_slot_icon_size + f7_local0.challenge_icon_padding),
					width = f7_local0.challenge_slot_icon_size,
					height = f7_local0.challenge_slot_icon_size,
					material = RegisterMaterial( f7_local0.challenge_icon_border ),
					alpha = 1
				} )
				self:animateToState( "default" )
				local f7_local7 = LUI.UIImage.new()
				f7_local7:registerAnimationState( "default", {
					leftAnchor = true,
					topAnchor = true,
					rightAnchor = false,
					bottomAnchor = false,
					left = (f7_local3 - 1) * (f7_local0.challenge_slot_icon_size + f7_local0.challenge_icon_padding),
					width = f7_local0.challenge_slot_icon_size,
					height = f7_local0.challenge_slot_icon_size,
					alpha = 0
				} )
				f7_local7:registerAnimationState( "visible", {
					alpha = 1
				} )
				f7_local7:animateToState( "default" )
				f7_local1:addElement( self )
				f7_local1:addElement( f7_local7 )
				table.insert( f7_local1.slots, f7_local7 )
			end
		end
		for f7_local2 = 1, #f7_arg1, 1 do
			local f7_local8 = f7_local0.challenge_icons[f7_arg1[f7_local2]]
			if f7_local8 and f7_local8 ~= "" then
				f7_local1.slots[f7_local2]:setImage( RegisterMaterial( f7_local8 ) )
				f7_local1.slots[f7_local2]:animateToState( "visible" )
			else
				f7_local1.slots[f7_local2]:animateToState( "default" )
			end
		end
	end
end

LUI.RankedPlayWidget.AddPromotionSequenceItem = function ( f8_arg0, f8_arg1, f8_arg2 )
	assert( f8_arg0.sequence_data ~= nil, "Must create a sequence_data table first" )
	local f8_local0 = f8_arg0.controller
	table.insert( f8_arg0.sequence_data, {
		in_promotion = true,
		left_division = f8_arg1,
		right_division = f8_arg2,
		challenge_message = RankedPlay.GetPlayerPromotionMessage( f8_local0 ),
		challenge_slots = RankedPlay.GetPlayerAllPromotionSlots( f8_local0 )
	} )
end

LUI.RankedPlayWidget.AddRelegationSequenceItem = function ( f9_arg0, f9_arg1, f9_arg2 )
	assert( f9_arg0.sequence_data ~= nil, "Must create a sequence_data table first" )
	local f9_local0 = f9_arg0.controller
	table.insert( f9_arg0.sequence_data, {
		in_relegation = true,
		left_division = f9_arg2,
		right_division = f9_arg1,
		challenge_message = RankedPlay.GetPlayerRelegationMessage( f9_local0 ),
		challenge_slots = RankedPlay.GetPlayerAllRelegationSlots( f9_local0 )
	} )
end

LUI.RankedPlayWidget.AddProgressSequenceItem = function ( f10_arg0, f10_arg1, f10_arg2, f10_arg3 )
	assert( f10_arg0.sequence_data ~= nil, "Must create a sequence_data table first" )
	local f10_local0 = f10_arg0.properties
	local f10_local1 = f10_arg0.controller
	local f10_local2 = RankedPlay.GetDivisionFromDP( f10_arg3 )
	local f10_local3 = RankedPlay.GetPlayerNextDivision( f10_local1 )
	local f10_local4 = RankedPlay.GetDivisionMinDP( f10_local2 ) or 0
	local f10_local5 = RankedPlay.GetDivisionMaxDP( f10_local2 ) or f10_local4
	local f10_local6 = RankedPlay.GetPlayerIsMaxDivision( f10_local1 )
	local f10_local7, f10_local8, f10_local9 = nil
	if f10_local6 then
		f10_local3 = RankedPlay.Divisions.GrandMaster
	end
	if f10_local4 == f10_local5 then
		f10_local7 = Engine.Localize( "@LUA_MENU_ROUND_DP", f10_arg3 )
	else
		f10_local7 = Engine.Localize( "@LUA_MENU_DP_REMAINING", f10_local5 - f10_arg3 )
	end
	if f10_arg2 ~= 0 and not RankedPlay.GetPlayerPromotionSuccessful( f10_local1 ) then
		local f10_local10 = f10_arg2 > 0
		local f10_local11 = Engine.Localize
		local f10_local12
		if f10_local10 then
			f10_local12 = "@LUA_MENU_TOTAL_DP_EARNED_CAPS"
			if not f10_local12 then
			
			else
				f10_local8 = f10_local11( f10_local12 )
				if f10_local10 then
					f10_local11 = "+"
					if not f10_local11 then
					
					else
						f10_local9 = f10_local11 .. f10_arg2
					end
				end
				f10_local11 = ""
			end
		end
		f10_local12 = "@LUA_MENU_TOTAL_DP_LOST_CAPS"
	end
	local f10_local10 = #f10_arg0.sequence_data == 0
	local f10_local11 = table.insert
	local f10_local12 = f10_arg0.sequence_data
	local f10_local13 = {}
	local f10_local14
	if f10_local10 then
		f10_local14 = f10_local0.start_animation_delay
		if not f10_local14 then
		
		else
			f10_local13.start_animation_delay = f10_local14
			f10_local13.previous_division_name = RankedPlay.GetDivisionName( f10_local2 )
			f10_local13.previous_division_icon = RankedPlay.GetDivisionIcon( f10_local2 )
			f10_local13.next_division_name = RankedPlay.GetDivisionName( f10_local3 )
			f10_local13.next_division_icon = RankedPlay.GetDivisionIcon( f10_local3 )
			f10_local13.division_min_dp = f10_local4
			f10_local13.division_max_dp = f10_local5
			f10_local13.experience_remaining = f10_local7
			f10_local13.experience_title = f10_local8
			f10_local13.experience_value = f10_local9
			f10_local13.challenge_slots = RankedPlay.GetPlayerAllRelegationSlots( f10_local1 )
			f10_local13.start_dp = f10_arg1
			f10_local13.end_dp = f10_arg3
			f10_local11( f10_local12, f10_local13 )
		end
	end
	f10_local14 = 0
end

LUI.RankedPlayWidget.CreateAnimationSequences = function ( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg0.properties
	if not f11_arg1 then
		f11_arg1 = {}
	end
	local f11_local1 = f11_arg0.controller
	local f11_local2 = RankedPlay.GetPlayerDP( f11_local1 )
	local f11_local3
	if not f11_local0.ignore_match_data then
		f11_local3 = RankedPlay.GetPlayerMatchDP( f11_local1 )
		if not f11_local3 then
		
		else
			local f11_local4 = f11_local2 - f11_local3
			local f11_local5 = RankedPlay.GetDivisionFromDP( f11_local4 )
			local f11_local6 = RankedPlay.GetDivisionMaxDP( f11_local5 ) or RankedPlay.GetDivisionMinDP( f11_local5 ) or 0
			local f11_local7 = RankedPlay.GetDivisionFromDP( f11_local2 )
			local f11_local8 = RankedPlay.GetDivisionMinDP( f11_local7 ) or 0
			local f11_local9 = RankedPlay.GetDivisionMaxDP( f11_local7 ) or f11_local8
			local f11_local10 = RankedPlay.GetPlayerIsMinDivision( f11_local1 )
			local f11_local11 = RankedPlay.GetPlayerIsMaxDivision( f11_local1 )
			local f11_local12
			if f11_local0.ignore_match_data then
				f11_local12 = RankedPlay.GetPlayerHasRelegationMark( f11_local1 )
			else
				f11_local12 = true
			end
			f11_arg0.sequence_data = {}
			if not f11_local11 and f11_local4 == f11_local2 and f11_local2 == f11_local9 then
				f11_arg0:AddPromotionSequenceItem( f11_local5, RankedPlay.GetPlayerNextDivision( f11_local1 ) )
			elseif f11_local12 and not f11_local10 and f11_local4 == f11_local2 and f11_local2 == f11_local8 then
				f11_arg0:AddRelegationSequenceItem( f11_local5, RankedPlay.GetPlayerPreviousDivision( f11_local1 ) )
			elseif f11_local5 < f11_local7 then
				f11_arg0:AddPromotionSequenceItem( f11_local5, f11_local7 )
				f11_arg0:AddProgressSequenceItem( f11_local4, f11_local3, f11_local2 )
			elseif f11_local12 and f11_local7 < f11_local5 then
				f11_arg0:AddRelegationSequenceItem( f11_local5, RankedPlay.GetPlayerPreviousDivision( f11_local1 ) )
				f11_arg0:AddProgressSequenceItem( f11_local4, f11_local3, f11_local2 )
			elseif not f11_local11 and f11_local2 == f11_local9 then
				f11_arg0:AddProgressSequenceItem( f11_local4, f11_local3, f11_local2 )
				f11_arg0:AddPromotionSequenceItem( f11_local7, RankedPlay.GetPlayerNextDivision( f11_local1 ) )
			elseif f11_local12 and not f11_local10 and f11_local2 == f11_local8 then
				f11_arg0:AddProgressSequenceItem( f11_local4, f11_local3, f11_local2 )
				f11_arg0:AddRelegationSequenceItem( f11_local7, RankedPlay.GetPlayerPreviousDivision( f11_local1 ) )
			else
				f11_arg0:AddProgressSequenceItem( f11_local4, f11_local3, f11_local2 )
			end
			if not f11_arg0.initialized then
				f11_arg0.progressBar.properties.progress_min = f11_local8
				f11_arg0.progressBar.properties.progress_max = f11_local9
				f11_arg0.progressBar.properties.progress_values = {
					f11_local4,
					f11_local4
				}
			else
				f11_arg0.initialized = false
				f11_arg0.progressBar:processEvent( {
					name = "progress_refresh",
					initializing = true,
					ignoreAnimationDuration = true,
					min = f11_local8,
					max = f11_local9,
					oldValues = {
						f11_local4,
						f11_local4
					},
					newValues = {
						f11_local4,
						f11_local4
					}
				} )
			end
			f11_arg0.progressBar:registerEventHandler( "initialize_complete_2", function ( element )
				f11_arg0:PlayAnimationSequences()
			end )
			f11_arg0.progressBar:registerEventHandler( "progress_complete_2", function ( element )
				f11_arg0:PlayAnimationStep()
			end )
			f11_arg0.challengeContainer:registerEventHandler( "transition_complete_challenge_complete", function ( element )
				f11_arg0:PlayAnimationStep()
			end )
		end
	end
	f11_local3 = 0
end

LUI.RankedPlayWidget.PlayAnimationSequences = function ( f15_arg0 )
	local f15_local0 = f15_arg0.properties
	if not f15_arg0.initialized then
		f15_arg0.sequence_index = 0
		f15_arg0.initialized = true
	end
	f15_arg0:dispatchEventToParent( {
		name = "widget_initialized"
	} )
	assert( #f15_arg0.sequence_data > 0, "Failed to create an animation sequence" )
	if f15_local0.skip_animation then
		f15_arg0.sequence_index = #f15_arg0.sequence_data - 1
	end
	f15_arg0:PlayAnimationStep()
end

LUI.RankedPlayWidget.PlayAnimationStep = function ( f16_arg0 )
	local f16_local0 = f16_arg0.properties
	f16_arg0.sequence_index = (f16_arg0.sequence_index or 0) + 1
	local f16_local1 = f16_arg0.sequence_data[f16_arg0.sequence_index]
	if f16_local1 then
		if f16_local1.in_promotion then
			f16_arg0:PlayPromotionStep()
		elseif f16_local1.in_relegation then
			f16_arg0:PlayRelegationStep()
		else
			f16_arg0:PlayProgressStep()
		end
	else
		f16_arg0:dispatchEventToParent( {
			name = "widget_sequences_complete"
		} )
	end
end

LUI.RankedPlayWidget.PlayPromotionStep = function ( f17_arg0 )
	local f17_local0 = f17_arg0.properties
	local f17_local1 = f17_arg0.sequence_data[f17_arg0.sequence_index]
	if f17_local1 then
		f17_arg0.leftChallengeDivision:setImage( RankedPlay.GetDivisionIcon( f17_local1.left_division ) )
		f17_arg0.rightChallengeDivision:setImage( RankedPlay.GetDivisionIcon( f17_local1.right_division ) )
		f17_arg0.challengeArrow:animateToState( "promotion" )
		f17_arg0.challengeMessage:setText( f17_local1.challenge_message )
		f17_arg0:RefreshChallengeSlots( f17_local1.challenge_slots )
		f17_arg0.divisionPointsContainer:animateToState( "default", 250 )
		local f17_local2 = MBh.AnimateSequence( {
			{
				"visible",
				250
			},
			{
				"visible",
				1750
			},
			{
				"challenge_complete",
				0
			}
		} )
		f17_local2( f17_arg0.challengeContainer )
	end
end

LUI.RankedPlayWidget.PlayRelegationStep = function ( f18_arg0 )
	local f18_local0 = f18_arg0.properties
	local f18_local1 = f18_arg0.sequence_data[f18_arg0.sequence_index]
	if f18_local1 then
		f18_arg0.leftChallengeDivision:setImage( RankedPlay.GetDivisionIcon( f18_local1.left_division ) )
		f18_arg0.rightChallengeDivision:setImage( RankedPlay.GetDivisionIcon( f18_local1.right_division ) )
		f18_arg0.challengeArrow:animateToState( "relegation" )
		f18_arg0.challengeMessage:setText( f18_local1.challenge_message )
		f18_arg0:RefreshChallengeSlots( f18_local1.challenge_slots )
		f18_arg0.divisionPointsContainer:animateToState( "default", 250 )
		local f18_local2 = MBh.AnimateSequence( {
			{
				"visible",
				250
			},
			{
				"visible",
				1750
			},
			{
				"challenge_complete",
				0
			}
		} )
		f18_local2( f18_arg0.challengeContainer )
	end
end

LUI.RankedPlayWidget.PlayProgressStep = function ( f19_arg0 )
	local f19_local0 = f19_arg0.properties
	local f19_local1 = f19_arg0.sequence_data[f19_arg0.sequence_index]
	if f19_local1 then
		if f19_local1.experience_title then
			f19_arg0.experienceTitle:setText( f19_local1.experience_title )
		end
		if f19_local1.experience_value then
			f19_arg0.experienceValue:setText( f19_local1.experience_value )
		end
		f19_arg0.experienceRemaining:setText( f19_local1.experience_remaining )
		f19_arg0.currentDivisionText:setText( f19_local1.previous_division_name )
		f19_arg0.nextDivisionText:setText( f19_local1.next_division_name )
		f19_arg0.currentDivision:setImage( f19_local1.previous_division_icon )
		f19_arg0.nextDivision:setImage( f19_local1.next_division_icon )
		f19_arg0.experienceTitle:animateToState( f19_local1.experience_title and "visible" or "default" )
		f19_arg0.experienceValue:animateToState( f19_local1.experience_value and "visible" or "default" )
		local f19_local2 = {
			name = "progress_refresh",
			ignoreAnimationDuration = f19_local0.skip_animation,
			min = f19_local1.division_min_dp,
			max = f19_local1.division_max_dp,
			oldValues = {
				f19_local1.start_dp,
				f19_local1.start_dp
			},
			newValues = {
				f19_local1.start_dp,
				f19_local1.end_dp
			}
		}
		f19_arg0:delayCallFunc( f19_local1.start_animation_delay or 0, function ()
			f19_arg0.progressBar:processEvent( f19_local2 )
		end )
		f19_arg0.challengeContainer:animateToState( "default", 250 )
		f19_arg0.divisionPointsContainer:animateToState( "visible", 250 )
	end
end

LUI.MenuBuilder.registerType( "RankedPlayWidget", LUI.RankedPlayWidget.build )
LockTable( _M )
