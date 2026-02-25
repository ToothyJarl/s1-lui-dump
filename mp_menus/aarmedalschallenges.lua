local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
MenuType = {
	Medals = 1,
	Challenges = 2
}
AwardItemWidth = 90
AwardIconHeight = AwardItemWidth
function GetChallengesData( f1_arg0 )
	local f1_local0 = AAR.GetLastMatchChallenges( f1_arg0 ) or {}
	local f1_local1 = {}
	for f1_local2 = 1, #f1_local0, 1 do
		local f1_local5 = f1_local0[f1_local2]
		local f1_local6 = GetChallengeData( f1_arg0, f1_local5, true )
		local f1_local7 = {}
		if not f1_local6.RewardName or f1_local6.RewardName == "" then
			DebugPrint( "Could not find RewardName for Challenge {" .. f1_local6.Name .. "}, Hiding Reward Name" )
		else
			f1_local7.reward = f1_local6.RewardName
		end
		if not f1_local6.RewardImage or f1_local6.RewardImage == "" then
			DebugPrint( "Could not find RewardImage for Challenge {" .. f1_local6.Name .. "}, Hiding Reward Image." )
		else
			f1_local7.rewardIcon = f1_local6.RewardImage
		end
		f1_local7.id = f1_local5
		f1_local7.name = f1_local6.Name
		f1_local7.desc = f1_local6.Desc
		f1_local7.icon = f1_local6.Image
		f1_local7.type = f1_local6.RewardType
		f1_local1[f1_local2] = f1_local7
	end
	return f1_local1
end

function GetMedalsData( f2_arg0 )
	local f2_local0 = AAR.GetLastMatchMedals( f2_arg0 ) or {}
	local f2_local1 = AAR.GetGameMode( f2_arg0 )
	local f2_local2 = {}
	for f2_local3 = 1, #f2_local0, 1 do
		local f2_local6 = {}
		local f2_local7 = f2_local0[f2_local3]
		local f2_local8 = f2_local7.id
		f2_local6.id = f2_local8
		f2_local6.count = f2_local7.count
		f2_local6.name = Engine.Localize( AAR.GetAwardName( f2_local8 ) )
		f2_local6.desc = Engine.Localize( AAR.GetAwardDesc( f2_local8 ) )
		f2_local6.icon = RegisterMaterial( AAR.GetAwardIcon( f2_local8 ) )
		f2_local2[f2_local3] = f2_local6
	end
	return f2_local2
end

function AwardListItemSetData( f3_arg0, f3_arg1 )
	local f3_local0 = ""
	local f3_local1 = ""
	local f3_local2 = "default"
	if f3_arg1 then
		f3_local0 = f3_arg1.name
		f3_local1 = f3_arg1.desc
		f3_arg0.image:setImage( f3_arg1.icon )
		local f3_local3, f3_local4 = GetMaterialDimensions( f3_arg1.icon )
		f3_arg0.image:registerAnimationState( "resize", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			width = AwardIconHeight * f3_local3 / f3_local4,
			height = AwardIconHeight
		} )
		f3_arg0.image:animateToState( "resize" )
		f3_local2 = "visible"
	end
	f3_arg0.title:setText( f3_local0 )
	f3_arg0.desc:setText( f3_local1 )
	f3_arg0.image:animateToState( f3_local2 )
end

function MedalListItemSetData( f4_arg0, f4_arg1 )
	AwardListItemSetData( f4_arg0, f4_arg1 )
	local f4_local0 = ""
	if f4_arg1 and f4_arg1.count > 1 then
		f4_local0 = Engine.Localize( "@MPUI_X_N", f4_arg1.count )
	end
	f4_arg0.countText:setText( f4_local0 )
end

function MedalsMenuOnSelectItem( f5_arg0, f5_arg1 )
	local f5_local0 = ""
	if GameX.IsPracticeRound() then
		f5_local0 = ""
	elseif f5_arg0.menuType == MenuType.Challenges then
		if f5_arg1.reward and f5_arg1.reward ~= "" then
			f5_local0 = Engine.Localize( "@LUA_MENU_REWARD_X", f5_arg1.reward )
		end
		local f5_local1 = "default"
		local f5_local2 = "default"
		local f5_local3 = "default"
		if f5_arg1.rewardIcon then
			if f5_arg1.type == "icon" then
				if f5_arg0.awardImageContainer.emblem then
					f5_arg0.awardImageContainer.emblem:setImage( f5_arg1.rewardIcon )
					f5_local3 = "visible"
				end
			else
				f5_arg0.awardImageContainer.image:setImage( f5_arg1.rewardIcon )
				f5_local2 = "visible"
			end
			if f5_arg1.type == "title" then
				f5_local1 = "visibleCard"
			else
				f5_local1 = "visibleSquare"
			end
		end
		f5_arg0.awardImageContainer:animateToState( f5_local1 )
		f5_arg0.awardImageContainer.image:animateToState( f5_local2 )
		if f5_arg0.awardImageContainer.emblem then
			f5_arg0.awardImageContainer.emblem:animateToState( f5_local3 )
		end
	end
	f5_arg0.awardText:setText( f5_local0 )
	local f5_local1 = ""
	local f5_local2 = #f5_arg0.list.listData.dataArray
	if f5_local2 > 0 then
		f5_local1 = Engine.Localize( "@MPUI_X_SLASH_Y", f5_arg1.listDataIndex, f5_local2 )
	end
	f5_arg0.itemCount:setText( f5_local1 )
end

function AwardListItem( menu, controller )
	local self = LUI.UIElement.new()
	self.id = "medal_item_" .. menu
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false
	} )
	self:animateToState( "default" )
	local f6_local1 = LUI.UIButton.new()
	f6_local1:makeFocusable()
	f6_local1.m_ignoreMouseFocus = true
	f6_local1:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = AwardItemWidth,
		height = AwardIconHeight,
		scale = 0
	} )
	f6_local1:animateToState( "default" )
	self.button = f6_local1
	self:addElement( f6_local1 )
	local f6_local2 = 1
	local f6_local3 = LUI.UIElement.new()
	f6_local3:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		scale = 0
	} )
	f6_local3:registerAnimationState( "focused", {
		scale = 1
	} )
	f6_local3:animateToState( "default" )
	f6_local3:registerEventHandler( "list_select", MBh.AnimateToState( "focused", LUI.UIHorizontalSlideList.AnimTime ) )
	f6_local3:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
	end )
	f6_local1:addElement( f6_local3 )
	local f6_local4 = LUI.UIImage.new()
	f6_local4:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		alpha = 0
	} )
	f6_local4:registerAnimationState( "visible", {
		alpha = 1
	} )
	f6_local4:animateToState( "default" )
	self.image = f6_local4
	f6_local3:addElement( f6_local4 )
	local f6_local5 = AwardIconHeight / (f6_local2 + 1)
	local f6_local6 = CoD.TextSettings.TitleFontSmallBold
	local f6_local7 = 13
	local f6_local8 = 130
	local f6_local9 = 720
	if Engine.GetCurrentLanguage() == 16 then
		f6_local8 = 720
	end
	local f6_local10 = LUI.UIText.new()
	f6_local10:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f6_local7,
		height = f6_local6.Height,
		width = f6_local8,
		font = f6_local6.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_unfocused
	} )
	f6_local10:registerAnimationState( "focused", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f6_local7 + f6_local5,
		height = f6_local6.Height,
		width = f6_local8,
		color = Colors.s1.text_focused
	} )
	f6_local10:animateToState( "default" )
	f6_local10:registerEventHandler( "list_select", MBh.AnimateToState( "focused", LUI.UIHorizontalSlideList.AnimTime ) )
	f6_local10:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
	end )
	self.title = f6_local10
	f6_local1:addElement( f6_local10 )
	if controller then
		local f6_local11 = -4
		local f6_local12 = LUI.UIText.new()
		f6_local12:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			bottom = f6_local11,
			height = f6_local6.Height,
			width = f6_local8,
			font = f6_local6.Font,
			alignment = LUI.Alignment.Center,
			color = Colors.s1.text_unfocused
		} )
		f6_local12:registerAnimationState( "focused", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			bottom = f6_local11 - f6_local5,
			height = f6_local6.Height,
			width = f6_local8,
			color = Colors.s1.text_focused
		} )
		f6_local12:animateToState( "default" )
		f6_local12:registerEventHandler( "list_select", MBh.AnimateToState( "focused", LUI.UIHorizontalSlideList.AnimTime ) )
		f6_local12:registerEventHandler( "list_unselect", function ( element, event )
			element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
		end )
		self.countText = f6_local12
		f6_local1:addElement( f6_local12 )
	end
	local f6_local11 = CoD.TextSettings.BodyFont18
	local f6_local12 = f6_local7 + f6_local6.Height * 3
	local f6_local13 = LUI.UIText.new()
	f6_local13:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f6_local12,
		height = f6_local11.Height,
		width = f6_local9,
		font = f6_local11.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_unfocused,
		alpha = 0
	} )
	f6_local13:registerAnimationState( "focused", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f6_local12 + f6_local5,
		height = f6_local11.Height,
		width = f6_local9,
		color = Colors.s1.text_focused,
		alpha = 1
	} )
	f6_local13:animateToState( "default" )
	f6_local13:registerEventHandler( "list_select", MBh.AnimateToState( "focused", LUI.UIHorizontalSlideList.AnimTime ) )
	f6_local13:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
	end )
	self.desc = f6_local13
	f6_local1:addElement( f6_local13 )
	return self
end

function MedalListItem( f11_arg0 )
	return AwardListItem( f11_arg0, true )
end

function MedalsChallengesBase( f12_arg0, f12_arg1, f12_arg2 )
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true
	} )
	self:animateToState( "default" )
	self:registerEventHandler( "list_focus", function ( element, event )
		MedalsMenuOnSelectItem( element, event.itemData )
	end )
	self.menuType = f12_arg2
	local f12_local1 = nil
	if f12_arg2 == MenuType.Medals then
		f12_local1 = "aar_navigation_tab_medals_id"
	else
		f12_local1 = "aar_navigation_tab_challenges_id"
	end
	self:addElement( LUI.mp_menus.AARCommon.aar_shared_elems( nil, {
		navTabID = f12_local1,
		aarType = f12_arg1.aarType
	} ) )
	local f12_local2 = AwardListItem
	local f12_local3 = AwardListItemSetData
	if f12_arg2 == MenuType.Medals then
		f12_local2 = MedalListItem
		f12_local3 = MedalListItemSetData
	end
	local f12_local4 = LUI.UIHorizontalSlideList.new( CoD.CreateState( 200, 230, 1080, 270, CoD.AnchorTypes.TopLeft ), 7, f12_local2 )
	self.list = f12_local4
	self:addElement( f12_local4 )
	local f12_local5 = CoD.TextSettings.TitleFontSmallBold
	local f12_local6 = 460
	local f12_local7 = LUI.UIText.new()
	f12_local7:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = f12_local6,
		height = f12_local5.Height,
		font = f12_local5.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_focused
	} )
	f12_local7:animateToState( "default" )
	self.awardText = f12_local7
	self:addElement( f12_local7 )
	if f12_arg2 == MenuType.Challenges then
		local f12_local8 = 64
		local f12_local9 = f12_local8
		local f12_local10 = f12_local8 * 472 / 256
		local f12_local11 = LUI.UIElement.new()
		f12_local11:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			top = f12_local6 + 30,
			height = f12_local8,
			width = f12_local9,
			alpha = 0
		} )
		f12_local11:registerAnimationState( "visibleSquare", {
			alpha = 1,
			width = f12_local9
		} )
		f12_local11:registerAnimationState( "visibleCard", {
			alpha = 1,
			width = f12_local10
		} )
		f12_local11:animateToState( "default" )
		local f12_local12 = LUI.UIImage.new()
		f12_local12:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			alpha = 0
		} )
		f12_local12:registerAnimationState( "visible", {
			alpha = 1
		} )
		f12_local12:animateToState( "default" )
		f12_local11.image = f12_local12
		f12_local11:addElement( f12_local12 )
		if Engine.InFrontend() then
			local f12_local13 = LUI.UIEmblemImage.new()
			f12_local13:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				alpha = 0
			} )
			f12_local13:registerAnimationState( "visible", {
				alpha = 1
			} )
			f12_local13:animateToState( "default" )
			f12_local11.emblem = f12_local13
			f12_local11:addElement( f12_local13 )
		end
		self.awardImageContainer = f12_local11
		self:addElement( f12_local11 )
	end
	local f12_local8 = CoD.TextSettings.TitleFont
	local f12_local9 = LUI.UIText.new()
	f12_local9:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -100,
		height = f12_local8.Height,
		font = f12_local8.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.white
	} )
	f12_local9:animateToState( "default" )
	self.itemCount = f12_local9
	self:addElement( f12_local9 )
	local f12_local10 = AAR.GetScopedData()
	f12_local10 = f12_local10.controller
	local f12_local11 = nil
	if f12_arg2 == MenuType.Medals then
		f12_local11 = GetMedalsData( f12_local10 )
	else
		f12_local11 = GetChallengesData( f12_local10 )
	end
	HorizSlideListSetData( f12_local4, f12_local11, f12_local3, false )
	f12_local4:processEvent( {
		name = "gain_focus",
		duration = 0
	} )
	return self
end

function MedalsMenu( f14_arg0, f14_arg1 )
	return MedalsChallengesBase( f14_arg0, f14_arg1, MenuType.Medals )
end

function ChallengesMenu( f15_arg0, f15_arg1 )
	return MedalsChallengesBase( f15_arg0, f15_arg1, MenuType.Challenges )
end

LUI.MenuBuilder.registerType( "aar_medals_main", MedalsMenu )
LUI.MenuBuilder.registerType( "aar_challenges_main", ChallengesMenu )
LUI.FlowManager.RegisterStackPushBehaviour( "aar_medals_main", PersistentBackground.StackFunc( PersistentBackground.Variants.AARMedalBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "aar_medals_main", PersistentBackground.StackFunc( PersistentBackground.Variants.AARMedalBackground ) )
LUI.FlowManager.RegisterStackPushBehaviour( "aar_challenges_main", PersistentBackground.StackFunc( PersistentBackground.Variants.AARChallengeBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "aar_challenges_main", PersistentBackground.StackFunc( PersistentBackground.Variants.AARChallengeBackground ) )
LockTable( _M )
