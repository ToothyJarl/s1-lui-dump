local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = Engine.UsingSplitscreenUpscaling()
f0_local1 = 89.6
f0_local2 = 512
local f0_local3 = 250
local f0_local4 = 200
if f0_local0 then
	f0_local4 = 240
end
local f0_local5 = 50
local f0_local6 = 106.67
if f0_local0 then
	f0_local5 = 5
	f0_local6 = 80
end
local f0_local7 = 40
local f0_local8 = 20
local f0_local9 = 9
local f0_local10 = 16 * f0_local8
local f0_local11 = 16 * f0_local9
function HasSplashData( f1_arg0 )
	local f1_local0 = Engine.TableLookupByRow( SplashTable.File, f1_arg0, SplashTable.Cols.Ref )
	if not f1_local0 or #f1_local0 == 0 then
		return false
	else
		return true
	end
end

function GetSplashData( f2_arg0 )
	local f2_local0 = Engine.TableLookupByRow( SplashTable.File, f2_arg0, SplashTable.Cols.Ref )
	if not f2_local0 or #f2_local0 == 0 then
		return 
	else
		return tonumber( Engine.TableLookupByRow( SplashTable.File, f2_arg0, SplashTable.Cols.Duration ) ) * 1000, Engine.TableLookupByRow( SplashTable.File, f2_arg0, SplashTable.Cols.Image ), Engine.Localize( Engine.TableLookupByRow( SplashTable.File, f2_arg0, SplashTable.Cols.Name ), Game.GetOmnvar( "ui_challenge_splash_optional_number" ) ), Engine.TableLookup( SplashTable.File, 0, f2_local0, SplashTable.Cols.Desc ), f2_local0
	end
end

function GetChallengeSplashData( f3_arg0 )
	local f3_local0 = Engine.TableLookup( "mp/allchallengestable.csv", 27, f3_arg0, 0 )
	if not f3_local0 or #f3_local0 == 0 then
		return 
	end
	local f3_local1 = Game.GetOmnvar( "ui_challenge_splash_tier" )
	local f3_local2 = Game.GetOmnvar( "ui_challenge_splash_optional_number" )
	local f3_local3 = tonumber( Engine.TableLookup( SplashTable.File, 0, f3_local0, SplashTable.Cols.Duration ) ) * 1000
	local f3_local4 = Engine.TableLookup( SplashTable.File, 0, f3_local0, SplashTable.Cols.Image )
	if not f3_local4 or f3_local4 == "" then
		f3_local4 = "ui_challenge_unlocked"
	end
	return f3_local3, f3_local4, GetChallengeNameWithTier( f3_local0, f3_local1 ), Engine.Localize( Engine.TableLookup( SplashTable.File, 0, f3_local0, SplashTable.Cols.Desc ), f3_local2 ), f3_local0
end

function GetStreakFromSupportName( f4_arg0 )
	local f4_local0 = "_"
	local f4_local1 = ""
	for f4_local5 in string.gmatch( f4_arg0, "([^" .. f4_local0 .. "]+)" ) do
		if f4_local5 == "coop" then
			return f4_local1
		elseif f4_local1 == "" then
			f4_local1 = f4_local5
		else
			f4_local1 = f4_local1 .. "_" .. f4_local5
		end
	end
	return f4_arg0
end

function OnMedalSplash( f5_arg0, f5_arg1, f5_arg2, f5_arg3, f5_arg4, f5_arg5, f5_arg6, f5_arg7 )
	if not f5_arg2 or not f5_arg1 then
		return 
	elseif not f5_arg3 then
		f5_arg3 = ""
	end
	if not f5_arg4 then
		f5_arg4 = ""
	end
	if f5_arg5 == "double_xp" then
		f5_arg2 = Cac.GetRewardImageUsingLanguage( f5_arg2 )
	end
	f5_arg0.medal:registerAnimationState( "correctIcon", {
		alpha = 0,
		material = RegisterMaterial( f5_arg2 )
	} )
	local f5_local0 = MBh.AnimateSequence( {
		{
			"correctIcon",
			0
		},
		{
			"correctIcon",
			160
		},
		{
			"visible",
			0
		},
		{
			"visible",
			f5_arg1 - 160 - f0_local11
		},
		{
			"correctIcon",
			f0_local11
		},
		{
			"default",
			0
		}
	} )
	f5_local0( f5_arg0.medal, {} )
	if f5_arg6 then
		f5_local0 = Engine.GetDvarInt( "scr_xpscale" )
		local f5_local1
		if f5_arg7 then
			f5_local1 = Engine.Inventory_GetDoubleXPExpiryDuration( f5_arg7 )
			if not f5_local1 then
			
			elseif not Engine.GetDvarBool( "xblive_privatematch" ) and not GameX.IsPracticeRound() and Engine.GetDvarString( "ui_gametype" ) ~= "horde" and (f5_local0 > 1 or tonumber( f5_local1 ) > 0) and f5_arg5 ~= "double_xp" then
				local f5_local2 = RegisterMaterial( Cac.GetXpImage( f5_local1, f5_local0 ) )
				f5_arg0.doubleXP:registerAnimationState( "intro", {
					material = f5_local2,
					alpha = 1,
					skewAngleY = -5
				} )
				f5_arg0.doubleXP:registerAnimationState( "outro", {
					material = f5_local2,
					alpha = 0,
					skewAngleY = 0
				} )
				f5_arg0.doubleXP:registerAnimationState( "visible", {
					material = f5_local2,
					alpha = 1,
					skewAngleY = -5
				} )
				local f5_local3 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"intro",
						160
					},
					{
						"visible",
						0
					},
					{
						"visible",
						f5_arg1 - 160 - f0_local11
					},
					{
						"outro",
						f0_local11
					},
					{
						"default",
						0
					}
				} )
				f5_local3( f5_arg0.doubleXP, {} )
			else
				f5_arg0.doubleXP:animateToState( "default", 0 )
			end
		end
		f5_local1 = 0
	end
	f5_local0 = {}
	for f5_local1 = 0, f0_local8 - 1, 1 do
		table.insert( f5_local0, {
			"intro_" .. f5_local1,
			16
		} )
	end
	table.insert( f5_local0, {
		"default",
		0
	} )
	table.insert( f5_local0, {
		"default",
		f5_arg1 - f0_local10 - f0_local11
	} )
	for f5_local1 = 0, f0_local9 - 1, 1 do
		table.insert( f5_local0, {
			"outro_" .. f5_local1,
			16
		} )
	end
	table.insert( f5_local0, {
		"default",
		0
	} )
	local f5_local1 = MBh.AnimateSequence( f5_local0 )
	f5_local1( f5_arg0.glitch, {} )
	f5_arg0.title:setText( f5_arg3 )
	f5_local1 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"visible",
			f0_local10
		},
		{
			"visible",
			f5_arg1 - f0_local10 - f0_local11
		},
		{
			"default",
			f0_local11
		},
		{
			"default",
			0
		}
	} )
	f5_local1( f5_arg0.title, {} )
	f5_arg0.description:setText( f5_arg4 )
	f5_local1 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"visible",
			f0_local10
		},
		{
			"visible",
			f5_arg1 - f0_local10 - f0_local11
		},
		{
			"default",
			f0_local11
		},
		{
			"default",
			0
		}
	} )
	f5_local1( f5_arg0.description, {} )
end

function UpdateSplashPlayerCard( f6_arg0, f6_arg1 )
	local f6_local0 = f6_arg1.value
	if f6_local0 == -1 then
		f6_arg0:animateToState( "default", 0 )
		return 
	else
		local f6_local1 = tonumber( Engine.TableLookupByRow( SplashTable.File, f6_local0, SplashTable.Cols.Duration ) ) * 1000
		local f6_local2 = Game.GetOmnvar( "ui_splash_playercard_optional_number" )
		f6_arg0:processEvent( {
			name = "update_playercard_for_clientnum",
			clientNum = Game.GetOmnvar( "ui_splash_playercard_clientnum" )
		} )
		f6_arg0:setSplashCardData( Engine.Localize( Engine.TableLookupByRow( SplashTable.File, f6_local0, SplashTable.Cols.Name ), f6_local2 ) )
		f6_arg0:showSplashCard( f6_local1 )
	end
end

function UpdateChallengeSplash( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg1.value
	if f7_local0 == -1 then
		f7_arg0:animateToState( "default", 0 )
		return 
	else
		local f7_local1, f7_local2, f7_local3, f7_local4, f7_local5 = GetChallengeSplashData( f7_local0 )
		OnMedalSplash( f7_arg0, f7_local1, f7_local2, f7_local3, f7_local4, f7_local5, false, f7_arg1.controller )
	end
end

function createCardSplashElement( f8_arg0 )
	local self = LUI.UIElement.new()
	self.id = f8_arg0
	if not Engine.UsingSplitscreenUpscaling() then
		self:registerAnimationState( "default", {
			topAnchor = true,
			leftAnchor = true,
			bottomAnchor = false,
			rightAnchor = false,
			top = f0_local3,
			left = -f0_local4,
			height = f0_local1,
			width = f0_local4,
			alpha = 0
		} )
		self:registerAnimationState( "active", {
			topAnchor = true,
			leftAnchor = true,
			bottomAnchor = false,
			rightAnchor = false,
			top = f0_local3,
			left = 5,
			height = f0_local1,
			width = f0_local4,
			alpha = 1
		} )
		self:registerAnimationState( "opening", {
			topAnchor = true,
			leftAnchor = true,
			bottomAnchor = false,
			rightAnchor = false,
			top = f0_local3,
			left = 25,
			height = f0_local1,
			width = f0_local4,
			alpha = 1
		} )
		self:registerAnimationState( "leave", {
			topAnchor = true,
			leftAnchor = true,
			bottomAnchor = false,
			rightAnchor = false,
			top = f0_local3,
			left = -f0_local4,
			height = f0_local1,
			width = f0_local4,
			alpha = 0
		} )
	else
		self:registerAnimationState( "default", {
			topAnchor = true,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = true,
			top = 0,
			right = f0_local4,
			height = f0_local1,
			width = f0_local4,
			alpha = 0
		} )
		self:registerAnimationState( "active", {
			topAnchor = true,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = true,
			top = 0,
			right = 0,
			height = f0_local1,
			width = f0_local4,
			alpha = 1
		} )
		self:registerAnimationState( "opening", {
			topAnchor = true,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = true,
			top = 0,
			right = -20,
			height = f0_local1,
			width = f0_local4,
			alpha = 1
		} )
		self:registerAnimationState( "leave", {
			topAnchor = true,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = true,
			top = 0,
			right = f0_local4,
			height = f0_local1,
			width = f0_local4,
			alpha = 0
		} )
	end
	self:animateToState( "default", 0 )
	local f8_local1 = LUI.UIText.new()
	f8_local1.id = "cardSplashDescId"
	f8_local1:setText( "" )
	f8_local1:setTextStyle( CoD.TextStyle.Shadowed )
	f8_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 0,
		height = 0,
		width = f0_local2,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Left
	} )
	f8_local1:animateToState( "default", 0 )
	f8_local1:registerAnimationState( "active", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 8,
		height = CoD.TextSettings.TitleFontMedium.Height,
		width = f0_local2,
		red = 1,
		green = 1,
		blue = 1
	} )
	f8_local1:registerAnimationState( "friendly", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 8,
		height = CoD.TextSettings.TitleFontMedium.Height,
		width = f0_local2,
		red = Colors.cyan.r,
		green = Colors.cyan.g,
		blue = Colors.cyan.b
	} )
	f8_local1:registerAnimationState( "enemy", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 8,
		height = CoD.TextSettings.TitleFontMedium.Height,
		width = f0_local2,
		red = Colors.orange.r,
		green = Colors.orange.g,
		blue = Colors.orange.b
	} )
	local f8_local2 = LUI.MenuBuilder.BuildRegisteredType( "playercard" )
	local f8_local3 = LUI.Playercard.Layouts[f8_local2.card.layoutName]
	local f8_local4 = f8_local3.width
	local f8_local5 = f8_local3.height
	local f8_local6 = LUI.UIElement.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = CoD.TextSettings.TitleFontMedium.Height + 8,
		scale = f0_local4 / f8_local4 / f8_local5 / f8_local5 - 1,
		alpha = 0.65
	} )
	f8_local2.id = "player_card_class_item_id"
	f8_local6:addElement( f8_local2 )
	self:addElement( f8_local6 )
	self:addElement( f8_local1 )
	self.setSplashCardData = function ( f9_arg0, f9_arg1 )
		local f9_local0 = f9_arg0:getChildById( "cardSplashDescId" )
		f9_local0:setText( f9_arg1 )
		f9_local0:animateToState( "active", 0 )
	end
	
	self.showSplashCard = function ( f10_arg0, f10_arg1 )
		local f10_local0 = MBh.AnimateSequence( {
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
			},
			{
				"active",
				f10_arg1
			},
			{
				"leave",
				150
			}
		} )
		f10_local0( f10_arg0 )
	end
	
	return self
end

function medalSplash()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = f0_local5,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "basicSplash"
	local f11_local1 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		height = f0_local6,
		left = -f0_local6 / 2,
		width = f0_local6,
		alpha = 0
	} )
	f11_local1:registerAnimationState( "visible", {
		alpha = 1
	} )
	f11_local1.id = "icon"
	self.medal = f11_local1
	self:addElement( f11_local1 )
	
	local doubleXP = LUI.UIImage.new( {
		material = RegisterMaterial( Cac.GetRewardImageUsingLanguage( "item_usage_reward_double_xp" ) ),
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f0_local6 + f0_local7 / 2,
		height = f0_local7,
		right = f0_local6 / 2,
		width = f0_local7,
		skewAngleY = 0,
		alpha = 0
	} )
	self:addElement( doubleXP )
	self.doubleXP = doubleXP
	
	local f11_local3 = "medal_glitch_default"
	local f11_local4 = "medal_glitch_intro_"
	local f11_local5 = "medal_glitch_outro_"
	if Engine.IsZombiesMode() then
		f11_local3 = "hud_glitch_drop_default"
		f11_local4 = "hud_glitch_drop_intro_"
		f11_local5 = "hud_glitch_drop_outro_"
	end
	local f11_local6 = LUI.UIImage.new( {
		material = RegisterMaterial( f11_local3 ),
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		height = f0_local6,
		left = -f0_local6 / 2,
		width = f0_local6
	} )
	for f11_local7 = 0, f0_local8 - 1, 1 do
		f11_local6:registerAnimationState( "intro_" .. f11_local7, {
			material = RegisterMaterial( f11_local4 .. string.format( "%02d", f11_local7 + 1 ) )
		} )
	end
	for f11_local7 = 0, f0_local9 - 1, 1 do
		f11_local6:registerAnimationState( "outro_" .. f11_local7, {
			material = RegisterMaterial( f11_local5 .. string.format( "%02d", f11_local7 + 1 ) )
		} )
	end
	f11_local6.id = "glitch"
	self.glitch = f11_local6
	self:addElement( f11_local6 )
	local f11_local7 = CoD.TextSettings.TitleFontMedium
	local f11_local8 = Colors.s1Hud_cardboardYellow
	if Engine.IsZombiesMode() then
		f11_local8 = Colors.white
	end
	local f11_local9 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = f11_local7.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = -200,
		top = f0_local6 + 10,
		right = 200,
		height = f11_local7.Height,
		color = f11_local8,
		alpha = 0
	} )
	f11_local9:registerAnimationState( "visible", {
		glow = LUI.GlowState.Blue,
		alpha = 1
	} )
	f11_local9.id = "title"
	self.title = f11_local9
	self:addElement( f11_local9 )
	local f11_local10 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.BodyFont24.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = -200,
		top = CoD.TextSettings.BodyFontBold.Height + f0_local6 + 10,
		right = 200,
		height = CoD.TextSettings.BodyFont24.Height,
		alpha = 0
	} )
	f11_local10:registerAnimationState( "visible", {
		glow = LUI.GlowState.Blue,
		alpha = 1
	} )
	f11_local10.id = "description"
	self.description = f11_local10
	self:addElement( f11_local10 )
	self:registerOmnvarHandler( "ui_splash_idx", function ( f12_arg0, f12_arg1 )
		local f12_local0 = f12_arg1.value
		if HasSplashData( f12_local0 ) then
			local f12_local1, f12_local2, f12_local3, f12_local4, f12_local5 = GetSplashData( f12_local0 )
			OnMedalSplash( self, f12_local1, f12_local2, f12_local3, nil, f12_local5, not Engine.IsZombiesMode(), f12_arg1.controller )
		else
			DebugPrint( "Could not find splashIdx (" .. f12_local0 .. ")" )
		end
	end )
	self:registerOmnvarHandler( "ui_rankup_splash_idx", function ( f13_arg0, f13_arg1 )
		if f13_arg1.value then
			local f13_local0 = f13_arg1.value
			if HasSplashData( f13_local0 ) then
				local f13_local1, f13_local2, f13_local3, f13_local4, f13_local5 = GetSplashData( f13_local0 )
				local f13_local6 = Game.GetOmnvar( "ui_rank_splash_rank" )
				local f13_local7 = Game.GetOmnvar( "ui_rank_splash_prestige" )
				if f13_local6 and f13_local7 then
					OnMedalSplash( self, f13_local1, Rank.GetRankIcon( f13_local6, f13_local7 ), f13_local3, Engine.Localize( f13_local4, f13_local6 + 1 ), f13_local5, false, f13_arg1.controller )
					if Engine.ShouldGrantCSDReward( f13_local6 ) then
						f13_arg0:dispatchEventToRoot( {
							name = "loot"
						} )
					end
				end
			else
				DebugPrint( "Could not find splashIdx (" .. f13_local0 .. ")" )
			end
		end
	end )
	self:registerEventHandler( "splashes_hud_medal_request", function ( element, event )
		if event.splashRef then
			local f14_local0 = Engine.TableLookupGetRowNum( SplashTable.File, SplashTable.Cols.Ref, event.splashRef )
			local f14_local1 = Engine.TableLookupByRow( SplashTable.File, f14_local0, SplashTable.Cols.Sound )
			if HasSplashData( f14_local0 ) then
				local f14_local2, f14_local3, f14_local4, f14_local5, f14_local6 = GetSplashData( f14_local0 )
				local f14_local7 = event.rank
				local f14_local8 = event.prestige
				if f14_local7 and f14_local8 then
					f14_local3 = Rank.GetRankIcon( f14_local7, f14_local8 )
					Engine.PlaySound( f14_local1 )
				end
				OnMedalSplash( self, f14_local2, f14_local3, f14_local4, nil, f14_local6, false, event.controller )
			else
				DebugPrint( "Could not find splashIdx (" .. f14_local0 .. ")" )
			end
		end
	end )
	return self
end

function splashesHudDef()
	local f15_local0 = RegisterMaterial( "white" )
	local f15_local1 = RegisterMaterial( "hud_message_bg" )
	local f15_local2 = RegisterMaterial( "popup_backing" )
	local self = LUI.UIElement.new()
	self.id = "splashesHud"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = 0,
		right = 0
	} )
	self:animateToState( "default", 0 )
	if not Engine.IsZombiesMode() then
		local f15_local4 = createCardSplashElement( "playerCardId" )
		f15_local4:registerOmnvarHandler( "ui_splash_playercard_idx", UpdateSplashPlayerCard )
		f15_local4:registerEventHandler( "splashes_hud_playercard_request", UpdateSplashPlayerCard )
		self:addElement( f15_local4 )
	end
	local f15_local4 = medalSplash()
	f15_local4:registerOmnvarHandler( "ui_challenge_splash_idx", UpdateChallengeSplash )
	f15_local4:registerEventHandler( "splashes_hud_challenge_request", UpdateChallengeSplash )
	self:addElement( f15_local4 )
	return self
end

LUI.MenuBuilder.registerType( "splashesHudDef", splashesHudDef )
LockTable( _M )
