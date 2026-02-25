local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = Engine.Localize( "@LUA_MENU_KILLCAM_CAPS" )
f0_local1 = Engine.Localize( "@LUA_MENU_KILLCAM_FINAL_CAPS" )
f0_local2 = Engine.Localize( "@LUA_MENU_KILLCAM_FINAL_SCORE_CAPS" )
local f0_local3 = Engine.Localize( "@LUA_MENU_KILLED_BY_CAPS" )
local f0_local4 = Engine.Localize( "@LUA_MENU_SCORED_BY_CAPS" )
local f0_local5 = RegisterMaterial( "white" )
local f0_local6 = 4
local f0_local7 = 12
local f0_local8 = 0
local f0_local9 = 1
local f0_local10 = function ( f1_arg0, f1_arg1 )
	if not f1_arg0.kcElems then
		f1_arg0.kcElems = {}
		local f1_local0 = {}
		if GameX.GetGameMode() ~= "horde" then
			f1_local0 = {
				"killCamRespawnText",
				"killCamCopycatText",
				"killCamWeaponImage",
				"killCamWeaponHL",
				"killCamWeaponNameText",
				"killCamAbilitiesHL",
				"spectatorPlayerCard",
				"playerCardBg",
				"playerCardPatchBg",
				"playerCardPatch",
				"playerCardQuipText",
				"playerCardClanTagText",
				"playerCardRankIcon",
				"playerCardRankText",
				"playerCardNameText",
				"killCamVictimAttacker",
				"killCamVictimAttackerText",
				"killCamCountDownBar",
				"killCamCountDownTimerText",
				"killCamTextBarsBg",
				"killCamBottom",
				"killCamTitleText",
				"killCamKilledByText"
			}
		else
			f1_local0 = {
				"killCamTextBarsBg"
			}
		end
		for f1_local1 = 1, #f1_local0, 1 do
			f1_arg0.kcElems[f1_local0[f1_local1]] = f1_arg0:getFirstDescendentById( f1_local0[f1_local1] )
		end
	end
end

local f0_local11 = function ( f2_arg0 )
	local f2_local0 = f2_arg0.kcElems.killCamTitleText
	local f2_local1 = f2_arg0.kcElems.killCamKilledByText
	local f2_local2 = f2_arg0.kcElems.killCamCountDownTimerText
	local f2_local3 = Engine.GetDvarString( "ui_game_state" ) == "postgame"
	local f2_local4 = Game.GetOmnvar( "ui_killcam_type" )
	if f2_local3 then
		if f2_local4 == 1 then
			f2_local0:setText( f0_local2 )
		else
			f2_local0:setText( f0_local1 )
		end
		f2_local0:animateToState( "final", 0 )
		f2_local1:animateToState( "final", 0 )
		f2_local2:animateToState( "final", 0 )
	else
		f2_local0:setText( f0_local0 )
	end
end

local f0_local12 = function ( f3_arg0 )
	local f3_local0 = f3_arg0.kcElems.killCamRespawnText
	local f3_local1 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			250
		}
	} )
	f3_local1( f3_local0 )
	f3_local1 = Game.GetOmnvar( "ui_killcam_text" )
	if f3_local1 == "skip" then
		f3_local0:setText( Engine.Localize( "@PLATFORM_PRESS_TO_SKIP_CAPS" ) )
	elseif f3_local1 == "respawn" then
		f3_local0:setText( Engine.Localize( "@PLATFORM_PRESS_TO_RESPAWN_CAPS" ) )
	else
		f3_local0:setText( "" )
	end
end

local f0_local13 = function ( f4_arg0 )
	local f4_local0 = f4_arg0.kcElems.killCamCopycatText
	local f4_local1 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			250
		}
	} )
	f4_local1( f4_local0 )
	if Game.GetOmnvar( "ui_killcam_copycat" ) then
		f4_local0:setText( Engine.Localize( "@PLATFORM_PRESS_TO_COPYCAT" ) )
	else
		f4_local0:setText( "" )
	end
end

local f0_local14 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0.kcElems.killCamCopycatText
	if f5_arg1.value == false then
		f5_local0:setText( "" )
		return 
	else
		
	end
end

local f0_local15 = function ( f6_arg0 )
	local f6_local0 = f6_arg0.kcElems.killCamWeaponImage
	local f6_local1 = f6_arg0.kcElems.killCamWeaponNameText
	local f6_local2 = {}
	for f6_local3 = 1, f0_local6, 1 do
		f6_local2[f6_local3] = f6_arg0.kcElems.killCamWeaponHL:getChildById( "killCamAttachment" .. f6_local3 )
	end
	local f6_local3 = Game.GetOmnvar( "ui_killcam_killedby_killstreak" )
	local f6_local4 = Game.GetOmnvar( "ui_killcam_killedby_weapon" )
	local f6_local5 = ""
	local f6_local6 = ""
	local f6_local7 = ""
	if f6_local4 ~= -1 then
		f6_local7 = Engine.TableLookupByRow( StatsTable.File, f6_local4, StatsTable.Cols.WeaponImage )
		f6_local6 = Engine.TableLookupByRow( StatsTable.File, f6_local4, StatsTable.Cols.WeaponName )
		f6_local5 = Cac.GetWeaponNameFromLootName( Engine.TableLookupByRow( StatsTable.File, f6_local4, StatsTable.Cols.WeaponRef ) )
	elseif f6_local3 ~= -1 then
		f6_local7 = Engine.TableLookupByRow( KillstreakTable.File, f6_local3, KillstreakTable.Cols.UnearnedIcon )
		f6_local6 = Engine.TableLookupByRow( KillstreakTable.File, f6_local3, KillstreakTable.Cols.Name )
	end
	if f6_local7 == nil or f6_local7 == "" then
		f6_local0:animateToState( "inactive", 0 )
	else
		if CoD.WeaponListPrimary[f6_local5] ~= nil or CoD.WeaponListSecondary[f6_local5] ~= nil or string.find( f6_local5, "knifeonly" ) then
			f6_local0:animateToState( "primaryWeapon", 0 )
		else
			f6_local0:animateToState( "otherWeapon", 0 )
		end
		local f6_local8 = RegisterMaterial( f6_local7 )
		Engine.CacheMaterial( f6_local8 )
		CoD.SetMaterial( f6_local0, f6_local8 )
	end
	local f6_local9 = f6_local1
	local f6_local8 = f6_local1.setText
	local f6_local10
	if f6_local6 and f6_local6 ~= "" then
		f6_local10 = Engine.Localize( f6_local6 )
		if not f6_local10 then
		
		else
			f6_local8( f6_local9, f6_local10 )
			for f6_local8 = 1, #f6_local2, 1 do
				local f6_local11 = Game.GetOmnvar( "ui_killcam_killedby_attachment" .. f6_local8 )
				local f6_local12 = ""
				if f6_local11 ~= -1 then
					f6_local12 = Engine.TableLookupByRow( AttachmentTable.File, f6_local11, AttachmentTable.Cols.Image )
				end
				if f6_local12 == nil or f6_local12 == "" then
					f6_local2[f6_local8]:animateToState( "default", 0 )
				else
					local f6_local13 = RegisterMaterial( f6_local12 )
					Engine.CacheMaterial( f6_local13 )
					CoD.SetMaterial( f6_local2[f6_local8], f6_local13 )
					f6_local2[f6_local8]:animateToState( "active", 0 )
				end
			end
		end
	end
	f6_local10 = ""
end

local f0_local16 = function ( f7_arg0 )
	local f7_local0 = f7_arg0.kcElems.killCamAbilitiesHL:getFirstChild()
	while f7_local0 ~= nil do
		local f7_local1 = f7_local0:getNextSibling()
		f7_local0:close()
		f7_local0 = f7_local1
	end
	if Game.GetOmnvar( "ui_killcam_killedby_killstreak" ) ~= -1 then
		return 
	elseif GameX.UsesFakeLoadout() then
		return 
	end
	local f7_local2 = {}
	local f7_local3 = Game.GetOmnvar( "ui_killcam_killedby_abilities1" )
	local f7_local4 = Game.GetOmnvar( "ui_killcam_killedby_abilities2" )
	for f7_local5 = 1, 24, 1 do
		f7_local2[f7_local5] = hasbit( f7_local3, bit( f7_local5 ) )
		f7_local2[f7_local5 + 24] = hasbit( f7_local4, bit( f7_local5 ) )
	end
	for f7_local5 = 1, #f7_local2, 1 do
		if f7_local2[f7_local5] then
			local f7_local8 = Engine.TableLookup( KillCamAbilitiesBitMaskTable.File, KillCamAbilitiesBitMaskTable.Cols.Index, f7_local5, KillCamAbilitiesBitMaskTable.Cols.Ref )
			local f7_local9 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f7_local8, PerkTable.Cols.Cost )
			local f7_local10 = RegisterMaterial( Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f7_local8, PerkTable.Cols.Image ) )
			local self = LUI.UIImage.new()
			self.id = "killCamAbility" .. f7_local5
			self:registerAnimationState( "default", {
				topAnchor = false,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = false,
				bottom = 0,
				left = 0,
				height = 32,
				width = 32,
				material = f7_local10
			} )
			self:animateToState( "default", 0 )
			f7_arg0.kcElems.killCamAbilitiesHL:addElement( self )
		end
	end
end

local f0_local17 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = f8_arg0.kcElems.spectatorPlayerCard
	local f8_local1 = f8_arg0.kcElems.killCamKilledByText
	if f8_arg1 == -1 then
		f8_local0:animateToState( "default", 0 )
		f8_local1:setText( "" )
	else
		f8_local0:animateToState( "active", 0 )
		f8_local0:processEvent( {
			name = "update_playercard_for_clientnum",
			clientNum = f8_arg1
		} )
		local f8_local2 = Game.GetOmnvar( "ui_killcam_type" )
		if not GameX.IsPracticeRound() then
			if f8_local2 == 1 then
				f8_local1:setText( f0_local4 )
			else
				f8_local1:setText( f0_local3 )
			end
		end
	end
end

local f0_local18 = function ( f9_arg0 )
	f0_local17( f9_arg0, Game.GetOmnvar( "ui_killcam_killedby_id" ) )
end

local f0_local19 = function ( f10_arg0 )
	f0_local17( f10_arg0, Game.GetOmnvar( "ui_killcam_victim_id" ) )
end

local f0_local20 = function ( f11_arg0, f11_arg1 )
	if f11_arg1.value <= 0 then
		f11_arg0:processEvent( {
			name = "killcam_off"
		} )
		return 
	elseif GameX.GetGameMode() ~= "horde" then
		f0_local11( f11_arg0 )
		f0_local12( f11_arg0 )
		f0_local13( f11_arg0 )
		f0_local15( f11_arg0 )
		if not GameX.IsPracticeRound() then
			f0_local18( f11_arg0 )
		end
		f11_arg0.kcElems.killCamBottom:animateToState( "active", 0 )
		f11_arg0.kcElems.killCamTitleText:animateToState( "active", 0 )
		f11_arg0:dispatchEventToChildren( {
			name = "killcam_on"
		} )
	end
	f11_arg0:processEvent( {
		name = "killcam_on"
	} )
	f11_arg0:animateToState( "active", 0 )
end

local f0_local21 = function ( f12_arg0, f12_arg1 )
	local f12_local0 = f12_arg0.kcElems.killCamCountDownBar
	local f12_local1 = f12_arg0.kcElems.killCamVictimAttacker
	local f12_local2 = f12_arg0.kcElems.killCamVictimAttackerText
	local f12_local3 = f12_arg0.kcElems.spectatorPlayerCard
	local f12_local4 = f12_arg0.kcElems.killCamBottom
	local f12_local5 = f12_arg0.kcElems.killCamTitleText
	f12_local0:animateToState( "inactive", 0 )
	if f12_arg1.value == f0_local8 then
		f0_local19( f12_arg0 )
		f12_arg0:animateToState( "active", 0 )
		f12_local4:animateToState( "default", 0 )
		local f12_local6 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"active",
				250
			},
			{
				"active",
				1250
			},
			{
				"default",
				250
			}
		} )
		f12_local6( f12_local3 )
		f12_local2:setText( "" )
		f12_local6 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"active",
				250
			},
			{
				"active",
				1250
			},
			{
				"default",
				250
			}
		} )
		f12_local6( f12_local1 )
	elseif f12_arg1.value == f0_local9 then
		f0_local18( f12_arg0 )
		f12_arg0:animateToState( "active", 0 )
		f12_local5:animateToState( "inactive", 0 )
		local f12_local6 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"active",
				250
			},
			{
				"active",
				4500
			}
		} )
		f12_local6( f12_local3 )
		f12_local2:setText( "" )
		f12_local6 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"active",
				250
			},
			{
				"active",
				2000
			},
			{
				"default",
				250
			}
		} )
		f12_local6( f12_local1 )
		f12_local6 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"active",
				250
			}
		} )
		f12_local6( f12_local4 )
	else
		f12_arg0:animateToState( "default", 0 )
	end
end

local f0_local22 = function ()
	local f13_local0 = RegisterMaterial( "killcam_header_bg_bar" )
	local self = LUI.UIElement.new()
	self.id = "killCamTextBarsBg"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "inactive", {
		alpha = 0
	} )
	local f13_local2 = LUI.UIImage.new()
	f13_local2.id = "topHeaderBg"
	f13_local2:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		top = 0,
		height = 145,
		material = f13_local0,
		alpha = 0.5
	} )
	f13_local2:animateToState( "default", 0 )
	local f13_local3 = LUI.UIImage.new()
	f13_local3.id = "bottomHeaderBg"
	f13_local3:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -145,
		top = 0,
		material = f13_local0,
		alpha = 0.5
	} )
	f13_local3:animateToState( "default", 0 )
	self:addElement( f13_local2 )
	self:addElement( f13_local3 )
	return self
end

local f0_local23 = function ()
	local self = LUI.UIElement.new()
	self.id = "killCamCountDownBar"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		right = 0,
		bottom = 0,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "inactive", {
		alpha = 0
	} )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	local f14_local1 = LUI.UICountdown.new( {} )
	f14_local1.id = "killCamCountDownTimerText"
	f14_local1:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -250,
		height = CoD.TextSettings.TitleFontLarge.Height,
		font = CoD.TextSettings.TitleFontLarge.Font,
		alignment = LUI.Alignment.Center,
		alpha = 0.6
	} )
	f14_local1:animateToState( "default", 0 )
	f14_local1:registerAnimationState( "final", {
		alpha = 0
	} )
	f14_local1:registerEventHandler( "killcam_on", function ( element, event )
		element:setEndTime( Game.GetOmnvar( "ui_killcam_end_milliseconds" ) )
	end )
	local f14_local2 = LUI.UIText.new()
	f14_local2.id = "killCamKilledByText"
	f14_local2:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -150,
		height = CoD.TextSettings.TitleFontMedium.Height,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Center,
		red = 0.81,
		green = 0.25,
		blue = 0.25
	} )
	f14_local2:animateToState( "default", 0 )
	f14_local2:registerAnimationState( "final", {
		red = 1,
		green = 1,
		blue = 1
	} )
	self:addElement( f14_local1 )
	self:addElement( f14_local2 )
	return self
end

local f0_local24 = function ()
	local self = LUI.UIElement.new()
	self.id = "killCamBottom"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		right = 0,
		left = 0,
		alpha = 0
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	local f16_local1 = LUI.UIText.new()
	f16_local1.id = "killCamTitleText"
	f16_local1:setText( "" )
	f16_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		top = 26,
		height = CoD.TextSettings.TitleFont.Height,
		font = CoD.TextSettings.TitleFont.Font,
		alignment = LUI.Alignment.Center,
		alpha = 1,
		red = 0.81,
		green = 0.25,
		blue = 0.25
	} )
	f16_local1:animateToState( "default", 0 )
	f16_local1:registerAnimationState( "inactive", {
		alpha = 0
	} )
	f16_local1:registerAnimationState( "active", {
		alpha = 1
	} )
	f16_local1:registerAnimationState( "final", {
		red = 1,
		green = 1,
		blue = 1
	} )
	f16_local1:registerEventHandler( "toggle_cam_header", function ( element, event )
		if event.scoreboardExists then
			element:animateToState( "active", 100 )
		else
			element:animateToState( "inactive", 100 )
		end
	end )
	local f16_local2 = LUI.UIText.new()
	f16_local2.id = "killCamRespawnText"
	f16_local2:setText( "" )
	f16_local2:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -215,
		height = CoD.TextSettings.TitleFontMediumLarge.Height,
		font = CoD.TextSettings.TitleFontMediumLarge.Font,
		alignment = LUI.Alignment.Center
	} )
	f16_local2:animateToState( "default", 0 )
	local f16_local3 = LUI.UIText.new()
	f16_local3.id = "killCamCopycatText"
	f16_local3:setText( "" )
	f16_local3:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -35,
		right = 0,
		height = CoD.TextSettings.BodyFont.Height,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Center
	} )
	f16_local3:animateToState( "default", 0 )
	local f16_local4 = LUI.UIHorizontalList.new()
	f16_local4.id = "killCamWeaponHL"
	f16_local4:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -80,
		left = 100,
		height = 32,
		width = 512,
		alignment = LUI.Alignment.Left,
		spacing = 15
	} )
	f16_local4:animateToState( "default", 0 )
	local f16_local5 = LUI.UIText.new()
	f16_local5.id = "killCamWeaponNameText"
	f16_local5:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -55,
		left = 90,
		height = CoD.TextSettings.BodyFont.Height,
		width = 256,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Left
	} )
	f16_local5:animateToState( "default", 0 )
	local f16_local6 = LUI.UIImage.new()
	f16_local6.id = "killCamWeaponImage"
	f16_local6:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = 0,
		left = 0,
		height = 76,
		width = 150,
		material = f0_local5,
		alpha = 1
	} )
	f16_local6:animateToState( "default", 0 )
	f16_local6:registerAnimationState( "primaryWeapon", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = 0,
		left = 0,
		height = 76,
		width = 150,
		alpha = 1
	} )
	f16_local6:registerAnimationState( "killstreakWeapon", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = 0,
		left = 0,
		height = 64,
		width = 64,
		alpha = 1
	} )
	f16_local6:registerAnimationState( "otherWeapon", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = 0,
		left = 0,
		height = 64,
		width = 64,
		alpha = 1
	} )
	f16_local6:registerAnimationState( "inactive", {
		alpha = 0
	} )
	f16_local4:addElement( f16_local6 )
	for f16_local7 = 1, f0_local6, 1 do
		local f16_local10 = LUI.UIImage.new()
		f16_local10.id = "killCamAttachment" .. f16_local7
		f16_local10:registerAnimationState( "default", {
			topAnchor = false,
			leftAnchor = true,
			bottomAnchor = true,
			rightAnchor = false,
			bottom = 0,
			left = 0,
			height = 32,
			width = 32,
			material = f0_local5,
			alpha = 0
		} )
		f16_local10:animateToState( "default", 0 )
		f16_local10:registerAnimationState( "active", {
			alpha = 1
		} )
		f16_local4:addElement( f16_local10 )
	end
	local f16_local7 = LUI.UIHorizontalList.new()
	f16_local7.id = "killCamAbilitiesHL"
	f16_local7:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -26,
		left = 90,
		height = 32,
		width = 512,
		alignment = LUI.Alignment.Left,
		spacing = 0
	} )
	f16_local7:animateToState( "default", 0 )
	self:addElement( f16_local1 )
	self:addElement( f16_local2 )
	self:addElement( f16_local3 )
	self:addElement( f16_local4 )
	self:addElement( f16_local7 )
	self:addElement( f16_local5 )
	return self
end

local f0_local25 = function ()
	local self = LUI.UIElement.new()
	self.id = "killCamVictimAttacker"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnhor = false,
		bottomAnchor = false,
		rightAnchor = true,
		top = 110,
		right = 0,
		height = CoD.TextSettings.BodyFont.Height,
		width = 512,
		alpha = 0
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	local f18_local1 = LUI.UIText.new()
	f18_local1.id = "killCamVictimAttackerText"
	f18_local1:setText( "" )
	f18_local1:setTextStyle( CoD.TextStyle.Shadowed )
	f18_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Right
	} )
	f18_local1:animateToState( "default", 0 )
	self:addElement( f18_local1 )
	return self
end

LUI.MenuBuilder.registerType( "killCamHudDef", function ()
	local self = LUI.UIElement.new()
	self.id = "killCamHudId"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		alpha = 0
	} )
	self:animateToState( "default", 0 )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "menu_create", f0_local10 )
	self:registerOmnvarHandler( "ui_killcam_end_milliseconds", f0_local20 )
	self:registerOmnvarHandler( "ui_killcam_copycat", f0_local14 )
	if GameX.GetGameMode() ~= "horde" then
		self:registerOmnvarHandler( "ui_killcam_victim_or_attacker", f0_local21 )
	end
	self:registerEventHandler( "killcam_on", MBh.AnimateToState( "active", 0 ) )
	self:registerEventHandler( "killcam_off", function ( element, event )
		local f20_local0 = MBh.DoMultiple
		local f20_local1 = {}
		local f20_local2 = MBh.AnimateToState( "default", 0 )
		local f20_local3 = MBh.EmitOmnvarUpdateEventToRoot( "ui_predator_missile" )
		f20_local0 = f20_local0( f20_local2 )
		f20_local0( element, event )
	end )
	self:addElement( f0_local22() )
	if GameX.GetGameMode() ~= "horde" then
		self:addElement( f0_local23() )
		if GameX.IsSplitscreen() then
			self:addElement( PlayerCard( 160, -110, 35 ) )
		else
			self:addElement( PlayerCard( 160, -110, 95 ) )
		end
		self:addElement( f0_local24() )
		self:addElement( f0_local25() )
	end
	self:addElement( LUI.MenuBuilder.buildItems( {
		type = "talkerHudDef"
	}, self.properties, self ) )
	return self
end )
LockTable( _M )
