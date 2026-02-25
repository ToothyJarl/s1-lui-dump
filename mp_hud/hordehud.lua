local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
statusFont = CoD.TextSettings.BodyFont.Font
statusFontTitleHeight = CoD.TextSettings.BodyFont.Height - 4
statusFontHeight = CoD.TextSettings.BodyFont.Height - 6
f0_local0 = ""
f0_local1 = 0
f0_local2 = 5
local f0_local3 = function ( f1_arg0, f1_arg1 )
	if f1_arg1.value < 1 then
		return 
	else
		local f1_local0 = MBh.AnimateSequence( {
			{
				"active",
				50
			},
			{
				"default",
				1000
			}
		} )
		f1_local0( f1_arg0 )
	end
end

local f0_local4 = function ( f2_arg0, f2_arg1 )
	if Game.GetOmnvar( "horde_game_ended" ) == false then
		local f2_local0 = Game.GetOmnvar( "ui_horde_armory_type" )
		if f2_arg1.value == 1 then
			local f2_local1 = LUI.FlowManager.IsInStack
			local f2_local2 = Engine.GetLuiRoot()
			if f2_local1( f2_local2.flowManager, "mp_pause_menu" ) then
				Engine.NotifyServer( "horde_reset_armory", 2 )
				if f2_local0 == "none" or f2_local0 == "class" then
					Engine.NotifyServer( "horde_armory_closed", 0 )
				end
			else
				LUI.FlowManager.RequestAddMenu( f2_arg0, "hordeArmoryDef", true, f2_arg1.controller, false )
			end
		elseif f2_local0 == "none" or f2_local0 == "class" then
			Engine.NotifyServer( "horde_armory_closed", 0 )
		end
	end
end

local f0_local5 = function ( f3_arg0, f3_arg1 )
	if IsOnlineMatch() and not Engine.IsUserAGuest( f3_arg1.controller ) then
		f3_arg0:dispatchEventToRoot( {
			name = "loot",
			dispatchChildren = true
		} )
	end
end

local f0_local6 = function ( f4_arg0, f4_arg1 )
	if Game.GetOmnvar( "ui_horde_show_rewards" ) >= 1 then
		LUI.FlowManager.RequestAddMenu( f4_arg0, "hordeArmoryDef", true, f4_arg1.controller, false )
	end
end

local f0_local7 = function ( f5_arg0 )
	return function ( f6_arg0, f6_arg1 )
		local f6_local0 = Game.GetOmnvar( f5_arg0 )
		local f6_local1 = type( f6_local0 ) == "boolean"
		if not (not f6_local1 or f6_local0 ~= true) or not f6_local1 and f6_local0 > 0 then
			f6_arg0:animateToState( "hide", 50 )
		else
			f6_arg0:animateToState( "default", 50 )
		end
	end
	
end

local f0_local8 = function ( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg0:getChildById( "bodyText" )
	local f7_local1 = f7_arg0:getChildById( "titleText" )
	if tonumber( f7_arg1.value ) == 0 then
		f7_arg0:animateToState( "default", 200 )
		Engine.PlaySound( "ui_leave_screen" )
	else
		f7_local1:setText( Engine.Localize( "@" .. Engine.TableLookup( HordeInfoSplashTable.File, HordeInfoSplashTable.Cols.Index, f7_arg1.value, HordeInfoSplashTable.Cols.Title ) ) )
		f7_local0:setText( Engine.Localize( "@" .. Engine.TableLookup( HordeInfoSplashTable.File, HordeInfoSplashTable.Cols.Index, f7_arg1.value, HordeInfoSplashTable.Cols.Text ) ) )
		f7_arg0:animateToState( "active", 200 )
		f7_local0:animateInLoop( {
			{
				"default",
				400
			},
			{
				"flash",
				400
			},
			{
				"default",
				400
			}
		} )
	end
end

local f0_local9 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = Game.GetOmnvar( "ui_horde_round_drops" )
	local f8_local1 = Game.GetOmnvar( "ui_horde_round_time" )
	local f8_local2 = Game.GetOmnvar( "ui_horde_round_points" )
	local f8_local3 = Game.GetOmnvar( "ui_horde_round_kills" )
	local f8_local4 = Game.GetOmnvar( "ui_horde_round_headshots" )
	local f8_local5 = f8_arg0:getChildById( "supportDropPerf" )
	local f8_local6 = f8_arg0:getChildById( "killsPerf" )
	local f8_local7 = f8_arg0:getChildById( "roundTimePerf" )
	local f8_local8 = f8_arg0:getChildById( "pointsPerf" )
	local f8_local9 = f8_arg0:getChildById( "headShotsPerf" )
	local f8_local10 = f8_arg0:getChildById( "bonusPerf" )
	local f8_local11 = (300 - f8_local1) * 5
	if f8_local11 < 0 then
		f8_local11 = 0
	end
	local f8_local12 = f8_local3 * 50
	local f8_local13 = f8_local0 * 500
	local f8_local14 = f8_local2 * 500
	local f8_local15 = f8_local4 * 50
	local f8_local16 = f8_local11 + f8_local12 + f8_local13 + f8_local14 + f8_local15
	f8_local7:setText( Engine.Localize( "@HORDE_ROUND_TIME_BONUS", f8_local1, f8_local11 ) )
	f8_local6:setText( Engine.Localize( "@HORDE_KILLS_BONUS", f8_local3, f8_local12 ) )
	f8_local5:setText( Engine.Localize( "@HORDE_SUPPORT_DROPS_BONUS", f8_local0, f8_local13 ) )
	f8_local8:setText( Engine.Localize( "@HORDE_SD_UPGRADE_POINT_BONUS", f8_local2, f8_local14 ) )
	f8_local9:setText( Engine.Localize( "@HORDE_HEAD_SHOTS_BONUS", f8_local4, f8_local15 ) )
	f8_local10:setText( Engine.Localize( "@HORDE_ROUND_BONUS", f8_local16 ) )
	if f8_arg1.value == 1 then
		f8_arg0:animateToState( "active", 150 )
	elseif f8_arg1.value == 0 then
		f8_arg0:animateToState( "default", 150 )
	end
end

local f0_local10 = function ( f9_arg0, f9_arg1 )
	
end

local f0_local11 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self.id = "killstreak_limit"
	self:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -445
	} )
	self:animateToState( "default", 0 )
	local f10_local1 = LUI.UIText.new()
	f10_local1.id = "killstreak_limit_text"
	f10_local1:setText( Engine.Localize( "@HORDE_KILLSTREAK_LIMIT" ) )
	f10_local1:setTextStyle( CoD.TextStyle.Shadowed )
	f10_local1:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		height = CoD.TextSettings.TitleFont.Height,
		font = CoD.TextSettings.TitleFont.Font,
		red = Colors.orange.r,
		green = Colors.orange.g,
		blue = Colors.orange.b,
		alignment = LUI.Alignment.Center,
		alpha = 0
	} )
	f10_local1:registerAnimationState( "active", {
		alpha = 1
	} )
	f10_local1:animateToState( "default", 0 )
	f10_local1:registerOmnvarHandler( "ui_killstreak_limit", f0_local3 )
	self:addElement( f10_local1 )
	return self
end

local f0_local12 = function ( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg0:getChildById( "point" .. f0_local1 )
	if f11_local0 ~= nil then
		local f11_local1 = f11_local0:getFirstChild()
		if f11_local1 ~= nil then
			f11_local1:setText( "+" .. f11_arg1.value )
			f11_local0:registerAnimationState( "large", {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = false,
				rightAnchor = false,
				left = math.random( 140, 290 ),
				top = math.random( 40, 190 ),
				width = 102,
				height = CoD.TextSettings.BodyFont.Height * 1.5,
				alpha = 1
			} )
			local f11_local2 = MBh.AnimateSequence( {
				{
					"large",
					0
				},
				{
					"default",
					1000
				}
			} )
			f11_local2( f11_local0, nil )
		end
	end
	f0_local1 = (f0_local1 + 1) % f0_local2
end

local f0_local13 = function ( f12_arg0 )
	local self = LUI.UIElement.new()
	self.id = "point" .. f12_arg0
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		left = 180,
		top = 60,
		width = 128,
		height = CoD.TextSettings.BodyFont.Height,
		alpha = 0
	} )
	self:animateToState( "default", 0 )
	local f12_local1 = LUI.UIText.new()
	f12_local1.id = "point_text"
	f12_local1:setText( "+" .. math.random( 10, 60 ) )
	f12_local1:setTextStyle( CoD.TextStyle.Shadowed )
	f12_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		font = CoD.TextSettings.BodyFont.Font,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alignment = LUI.Alignment.Center
	} )
	f12_local1:animateToState( "default", 0 )
	self:addElement( f12_local1 )
	return self
end

local f0_local14 = function ( f13_arg0, f13_arg1 )
	local f13_local0 = f13_arg0:getFirstDescendentById( "middle" )
	f13_local0:registerAnimationState( "move_bar", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 0,
		width = f13_arg1.value / 100 * f13_local0.m_width,
		height = f13_local0.m_height
	} )
	f13_local0:animateToState( "move_bar", 150 )
end

local f0_local15 = function ( f14_arg0, f14_arg1, f14_arg2, f14_arg3, f14_arg4, f14_arg5, f14_arg6, f14_arg7, f14_arg8 )
	local f14_local0 = RegisterMaterial( f14_arg6 )
	local f14_local1 = RegisterMaterial( f14_arg7 )
	local self = LUI.UIHorizontalList.new()
	self.id = f14_arg0
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = f14_arg2,
		left = f14_arg1,
		height = f14_arg5,
		width = f14_arg4,
		alignment = LUI.Alignment.Left,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self:registerOmnvarHandler( f14_arg8, f0_local14 )
	local f14_local3 = LUI.UIImage.new()
	f14_local3.id = "middle"
	f14_local3.m_width = f14_arg4
	f14_local3.m_height = f14_arg5
	f14_local3:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 0,
		height = f14_arg5,
		width = 0,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		material = f14_local0,
		alpha = 1
	} )
	f14_local3:registerAnimationState( "full", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 0,
		height = f14_arg5,
		width = f14_arg4,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		material = f14_local0,
		alpha = 1
	} )
	f14_local3:animateToState( "default", 0 )
	local f14_local4 = LUI.UIImage.new()
	f14_local4.id = "end"
	f14_local4:registerAnimationState( "default", {
		topAnchor = true,
		rightAnchor = true,
		top = 0,
		right = 0,
		height = f14_arg5,
		width = f14_arg3,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		material = f14_local1,
		alpha = 1
	} )
	f14_local4:animateToState( "default", 0 )
	self:addElement( f14_local3 )
	return self
end

local f0_local16 = function ( f15_arg0, f15_arg1 )
	local f15_local0 = f15_arg1.value
	if f15_local0 > 1 then
		f15_arg0:setText( f15_arg1.value .. " " .. Engine.Localize( "@HORDE_ENEMIES_LEFT" ) )
	elseif f15_local0 == 1 then
		f15_arg0:setText( f15_arg1.value .. " " .. Engine.Localize( "@HORDE_ENEMY_LEFT" ) )
	end
	if f15_local0 == 0 then
		f15_arg0:animateToState( "default", 1 )
	elseif f15_local0 <= 5 then
		local f15_local1 = MBh.AnimateSequence( {
			{
				"active",
				0,
				true,
				true
			},
			{
				"pulse",
				50,
				true,
				true
			},
			{
				"active",
				200,
				true,
				true
			}
		} )
		f15_local1( f15_arg0, {} )
	end
end

local f0_local17 = function ( f16_arg0, f16_arg1 )
	f16_arg0:setText( f16_arg1.value )
end

local f0_local18 = function ( f17_arg0, f17_arg1 )
	local f17_local0 = Game.GetOmnvar( "ui_horde_flip" )
	if f17_local0 > 1 then
		f17_arg0:setText( f17_local0 )
		f17_arg0:animateToState( "active", 150 )
	end
end

local f0_local19 = function ( f18_arg0, f18_arg1 )
	local f18_local0 = Game.GetOmnvar( "ui_horde_count_type" )
	local f18_local1 = Engine.Localize( "@HORDE_UI_DEFENDED" )
	if f18_local0 == "horde_collect" then
		f18_local1 = Engine.Localize( "@HORDE_UI_COLLECTED" )
	elseif f18_local0 == "horde_defend" then
		f18_local1 = Engine.Localize( "@HORDE_UI_DEFENDED" )
	elseif f18_local0 == "horde_intel" then
		f18_local1 = Engine.Localize( "@HORDE_UI_INTEL_GATHERED" )
	elseif f18_local0 == "horde_defuse" then
		f18_local1 = Engine.Localize( "@HORDE_UI_DEFUSED" )
	elseif f18_local0 == "horde_uplink" then
		f18_local1 = Engine.Localize( "@HORDE_UI_UPLINK" )
	end
	f18_arg0:setText( f18_local1 )
	local f18_local2 = MBh.AnimateSequence( {
		{
			"active",
			50
		},
		{
			"default",
			1000
		}
	} )
	f18_local2( f18_arg0 )
end

local f0_local20 = function ( f19_arg0, f19_arg1 )
	f19_arg0:setText( f19_arg1.value )
end

local f0_local21 = function ( f20_arg0, f20_arg1 )
	if f20_arg1.value > 0 then
		f20_arg0:animateToState( "active", 500 )
	elseif f20_arg1.value == 0 then
		f20_arg0:animateToState( "default", 50 )
	end
end

local f0_local22 = function ( f21_arg0, f21_arg1 )
	local f21_local0 = Game.GetOmnvar( "ui_horde_count_type" )
	local f21_local1 = Game.GetOmnvar( "ui_horde_objcount_1" )
	local f21_local2 = Game.GetOmnvar( "ui_horde_objcount_2" )
	local f21_local3 = Game.GetOmnvar( "ui_horde_objcount_3" )
	if f21_arg1.value > 0 then
		f21_arg0:setRGB( Colors.white.r, Colors.white.g, Colors.white.b )
		f21_arg0:animateToState( "active", 500 )
	elseif f21_arg1.value == 0 then
		f21_arg0:animateToState( "default", 50 )
	end
	if f21_arg1.omnvar == "ui_horde_objmax_1" then
		if f21_local0 == "horde_collect" then
			f21_arg0:setText( Engine.Localize( "@HORDE_STATUS_COLLECTED", f21_local1, f21_arg1.value ) )
		elseif f21_local0 == "horde_defend" then
			f21_arg0:setText( Engine.Localize( "@HORDE_STATUS_DEFEND", f21_local1, f21_arg1.value ) )
		elseif f21_local0 == "horde_intel" then
			f21_arg0:setText( Engine.Localize( "@HORDE_STATUS_INTEL", f21_local1, f21_arg1.value ) )
		elseif f21_local0 == "horde_defuse" then
			f21_arg0:setText( Engine.Localize( "@HORDE_STATUS_DEFUSED", f21_local1, f21_arg1.value ) )
		elseif f21_local0 == "horde_uplink" then
			f21_arg0:setText( Engine.Localize( "@HORDE_STATUS_UPLINK", f21_local1, f21_arg1.value ) )
		end
	end
end

local f0_local23 = function ( f22_arg0, f22_arg1 )
	local f22_local0 = Game.GetOmnvar( "ui_horde_count_type" )
	local f22_local1 = Game.GetOmnvar( "ui_horde_objmax_1" )
	local f22_local2 = Game.GetOmnvar( "ui_horde_objmax_2" )
	local f22_local3 = Game.GetOmnvar( "ui_horde_objmax_3" )
	if f22_arg1.omnvar == "ui_horde_objcount_1" then
		if f22_arg1.value < f22_local1 then
			if f22_local0 == "horde_collect" then
				f22_arg0:setText( Engine.Localize( "@HORDE_STATUS_COLLECTED", f22_arg1.value, f22_local1 ) )
			elseif f22_local0 == "horde_defend" then
				f22_arg0:setText( Engine.Localize( "@HORDE_STATUS_DEFEND", f22_arg1.value, f22_local1 ) )
			elseif f22_local0 == "horde_intel" then
				f22_arg0:setText( Engine.Localize( "@HORDE_STATUS_INTEL", f22_arg1.value, f22_local1 ) )
			elseif f22_local0 == "horde_defuse" then
				f22_arg0:setText( Engine.Localize( "@HORDE_STATUS_DEFUSED", f22_arg1.value, f22_local1 ) )
			elseif f22_local0 == "horde_uplink" then
				f22_arg0:setText( Engine.Localize( "@HORDE_STATUS_UPLINK", f22_arg1.value, f22_local1 ) )
			end
		else
			f22_arg0:setRGB( 0, 255, 0 )
			if f22_local0 == "horde_collect" then
				f22_arg0:setText( Engine.Localize( "@HORDE_COLLECT_COMPLETED" ) )
			elseif f22_local0 == "horde_defend" then
				f22_arg0:setText( Engine.Localize( "@HORDE_DEFEND_COMPLETED" ) )
			elseif f22_local0 == "horde_intel" then
				f22_arg0:setText( Engine.Localize( "@HORDE_INTEL_COMPLETED" ) )
			elseif f22_local0 == "horde_defuse" then
				f22_arg0:setText( Engine.Localize( "@HORDE_DEFUSE_COMPLETED" ) )
			elseif f22_local0 == "horde_uplink" then
				f22_arg0:setText( Engine.Localize( "@HORDE_UPLINK_COMPLETED" ) )
			end
		end
	end
	local f22_local4 = MBh.AnimateSequence( {
		{
			"pulse",
			50
		},
		{
			"active",
			100
		}
	} )
	f22_local4( f22_arg0 )
end

local f0_local24 = function ()
	local f23_local0 = 256
	local f23_local1 = 512
	local f23_local2 = CoD.TextSettings.BodyFont
	local f23_local3 = CoD.TextSettings.TitleFont
	local f23_local4 = 270
	local f23_local5 = 140
	local f23_local6 = 16
	local f23_local7 = -5
	local self = LUI.UIElement.new()
	self.id = "objStatusRoot"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = true,
		top = f23_local6,
		right = f23_local7,
		width = f23_local4,
		height = f23_local5,
		perspective = 1280,
		yRot = -15,
		z = -50,
		alpha = 0
	} )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	local f23_local9 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f23_local9:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0
	} )
	f23_local9:animateToState( "default" )
	f23_local9.id = "objStatusBlur"
	local f23_local10 = LUI.UIImage.new()
	f23_local10.id = "objStatusBackground"
	f23_local10:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		width = f23_local4,
		height = f23_local5,
		material = RegisterMaterial( "black" ),
		alpha = 0.2
	} )
	f23_local10:animateToState( "default", 0 )
	local f23_local11 = LUI.UIText.new()
	f23_local11.id = "objTitleText"
	f23_local11:setTextStyle( CoD.TextStyle.Shadowed )
	f23_local11:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 14,
		left = 0,
		width = 270,
		height = statusFontTitleHeight,
		font = statusFont,
		alignment = LUI.Alignment.Center,
		red = Colors.yellow.r,
		green = Colors.yellow.g,
		blue = Colors.yellow.b,
		alpha = 1
	} )
	f23_local11:registerAnimationState( "active", {
		alpha = 1
	} )
	f23_local11:animateToState( "default", 0 )
	f23_local11:setText( Engine.Localize( "@HORDE_OBJECTIVE_PROGRESS" ) )
	local f23_local12 = LUI.UIText.new()
	f23_local12.id = "objText1"
	f23_local12:setTextStyle( CoD.TextStyle.Shadowed )
	f23_local12:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 50,
		left = 10,
		width = 270,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.Alignment.Left,
		alpha = 0
	} )
	f23_local12:registerAnimationState( "active", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 50,
		left = 10,
		width = 270,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.Alignment.Left,
		alpha = 1
	} )
	f23_local12:registerAnimationState( "pulse", {
		height = statusFontHeight + 4
	} )
	f23_local12:animateToState( "default", 0 )
	f23_local12:setText( "" )
	f23_local12:setRGB( Colors.white.r, Colors.white.g, Colors.white.b )
	f23_local12:registerOmnvarHandler( "ui_horde_objmax_1", f0_local22 )
	f23_local12:registerOmnvarHandler( "ui_horde_objcount_1", f0_local23 )
	local f23_local13 = LUI.UIText.new()
	f23_local13.id = "objText2"
	f23_local13:setTextStyle( CoD.TextStyle.Shadowed )
	f23_local13:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 80,
		left = 10,
		width = 270,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.Alignment.Left,
		alpha = 0
	} )
	f23_local13:registerAnimationState( "active", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 80,
		left = 10,
		width = 270,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.Alignment.Left,
		alpha = 1
	} )
	f23_local13:registerAnimationState( "pulse", {
		height = statusFontHeight + 4
	} )
	f23_local13:animateToState( "default", 0 )
	f23_local13:setText( "" )
	f23_local13:setRGB( Colors.white.r, Colors.white.g, Colors.white.b )
	f23_local13:registerOmnvarHandler( "ui_horde_objmax_2", f0_local22 )
	f23_local13:registerOmnvarHandler( "ui_horde_objcount_2", f0_local23 )
	local f23_local14 = LUI.UIText.new()
	f23_local14.id = "objText3"
	f23_local14:setTextStyle( CoD.TextStyle.Shadowed )
	f23_local14:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 110,
		left = 10,
		width = 270,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.Alignment.Left,
		alpha = 0
	} )
	f23_local14:registerAnimationState( "active", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 110,
		left = 10,
		width = 270,
		height = f23_local2.Height - 6,
		font = f23_local2.Font,
		alignment = LUI.Alignment.Left,
		alpha = 1
	} )
	f23_local14:registerAnimationState( "pulse", {
		height = statusFontHeight + 4
	} )
	f23_local14:animateToState( "default", 0 )
	f23_local14:setText( "" )
	f23_local14:setRGB( Colors.white.r, Colors.white.g, Colors.white.b )
	f23_local14:registerOmnvarHandler( "ui_horde_objmax_3", f0_local22 )
	f23_local14:registerOmnvarHandler( "ui_horde_objcount_3", f0_local23 )
	self:addElement( f23_local9 )
	self:addElement( f23_local10 )
	self:addElement( f23_local11 )
	self:addElement( f23_local12 )
	self:addElement( f23_local13 )
	self:addElement( f23_local14 )
	self:setUseMotion( true )
	self:registerOmnvarHandler( "ui_horde_show_objstatus", f0_local21 )
	return self
end

local f0_local25 = function ()
	local f24_local0 = 56
	local f24_local1 = 206
	local f24_local2 = CoD.TextSettings.BodyFont
	local f24_local3 = CoD.TextSettings.BodyFont
	local f24_local4 = 250
	local self = LUI.UIElement.new()
	self.id = "horde_hud_round"
	self:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		left = 10,
		bottom = -50,
		height = f24_local0,
		width = f24_local1,
		perspective = 1280,
		yRot = 15,
		z = -50,
		alpha = 1
	} )
	self:registerAnimationState( "hide", {
		alpha = 0
	} )
	self:animateToState( "default", 0 )
	local f24_local6 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f24_local6:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		width = 180
	} )
	f24_local6:animateToState( "default" )
	f24_local6.id = "roundBG"
	local f24_local7 = LUI.UIText.new()
	f24_local7.id = "round_text"
	f24_local7:setTextStyle( CoD.TextStyle.Shadowed )
	f24_local7:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 6,
		left = 10,
		width = 64,
		height = f24_local2.Height,
		font = f24_local2.Font,
		alignment = LUI.Alignment.Left,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f24_local7:registerAnimationState( "active", {
		alpha = 1
	} )
	f24_local7:animateToState( "default", 0 )
	f24_local7:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			500
		}
	} ) )
	f24_local7:setText( Engine.Localize( "@MP_HORDE_ROUND_NUM" ) )
	local f24_local8 = LUI.UIText.new()
	f24_local8.id = "round_number_bg"
	f24_local8:setText( "888" )
	f24_local8:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		left = 79,
		bottom = -6,
		height = f24_local3.Height,
		width = 80,
		font = f24_local3.Font,
		alignment = LUI.Alignment.Right,
		red = 0,
		green = 0,
		blue = 0,
		alpha = 0
	} )
	f24_local8:registerAnimationState( "active", {
		alpha = 0.15
	} )
	f24_local8:animateToState( "default", 0 )
	f24_local8:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			500
		}
	} ) )
	local f24_local9 = LUI.UIText.new()
	f24_local9.id = "round_number"
	f24_local9:setText( "1" )
	f24_local9:setTextStyle( CoD.TextStyle.Shadowed )
	f24_local9:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		left = 79,
		bottom = -6,
		height = f24_local3.Height,
		width = 80,
		font = f24_local3.Font,
		alignment = LUI.Alignment.Right,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f24_local9:registerAnimationState( "active", {
		alpha = 1
	} )
	f24_local9:animateToState( "default", 0 )
	f24_local9:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			500
		}
	} ) )
	f24_local9:registerOmnvarHandler( "ui_horde_round_number", f0_local17 )
	local f24_local10 = LUI.UIText.new()
	f24_local10.id = "roundNumberFlip"
	f24_local10:setText( "2" )
	f24_local10:setTextStyle( CoD.TextStyle.Shadowed )
	f24_local10:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		left = 150,
		bottom = -24,
		height = f24_local3.Height / 2,
		width = 16,
		font = f24_local3.Font,
		alignment = LUI.Alignment.Right,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f24_local10:registerAnimationState( "active", {
		alpha = 1
	} )
	f24_local10:animateToState( "default", 0 )
	f24_local10:registerOmnvarHandler( "ui_horde_round_number", f0_local18 )
	local f24_local11 = LUI.UIText.new()
	f24_local11.id = "round_enemies_left"
	f24_local11:setText( "0 Enemies Left" )
	f24_local11:setTextStyle( CoD.TextStyle.Shadowed )
	f24_local11:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		left = -160,
		bottom = -30,
		height = f24_local3.Height - 8,
		width = 196,
		font = f24_local3.Font,
		alignment = LUI.Alignment.Right,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		font = f24_local2.Font,
		alpha = 0
	} )
	f24_local11:registerAnimationState( "active", {
		alpha = 1,
		height = f24_local2.Height - 8,
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		left = -160,
		bottom = -30,
		width = 196
	} )
	f24_local11:registerAnimationState( "pulse", {
		height = f24_local2.Height - 2,
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		left = -160,
		bottom = -30,
		width = 196
	} )
	f24_local11:animateToState( "default", 0 )
	f24_local11:registerOmnvarHandler( "ui_horde_enemies_left", f0_local16 )
	local f24_local12 = LUI.UIImage.new()
	f24_local12.id = "upgradePointsIcon"
	f24_local12:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 60,
		left = 136,
		height = 24,
		width = 24,
		material = RegisterMaterial( "upgrade_point_icon" ),
		red = Colors.yellow.r,
		green = Colors.yellow.g,
		blue = Colors.yellow.b,
		alpha = 1
	} )
	f24_local12:animateToState( "default", 0 )
	local f24_local13 = LUI.UIText.new()
	f24_local13.id = "upgradePointsText"
	f24_local13:setText( Engine.Localize( "0" ) )
	f24_local13:setTextStyle( CoD.TextStyle.Shadowed )
	f24_local13:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 60,
		left = 84,
		width = 50,
		height = CoD.TextSettings.TitleFont.Height,
		font = CoD.TextSettings.TitleFont.Font,
		alignment = LUI.Alignment.Right,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f24_local13:registerAnimationState( "active", {
		alignment = LUI.Alignment.Right,
		alpha = 1
	} )
	f24_local13:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			500
		}
	} ) )
	f24_local13:registerOmnvarHandler( "ui_horde_player_points", f0_local20 )
	local f24_local14 = LUI.UIText.new()
	f24_local14.id = "upgradePointsTitle"
	f24_local14:setText( Engine.Localize( "@HORDE_SD_UPGRADE_POINT" ) )
	f24_local14:setTextStyle( CoD.TextStyle.Shadowed )
	f24_local14:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 60,
		left = 4,
		width = 80,
		height = CoD.TextSettings.TitleFontSmall.Height,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f24_local14:registerAnimationState( "active", {
		alignment = LUI.Alignment.Left,
		alpha = 1
	} )
	f24_local14:animateToState( "default", 0 )
	f24_local14:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			500
		}
	} ) )
	self:addElement( f24_local6 )
	self:addElement( f24_local7 )
	self:addElement( f24_local8 )
	self:addElement( f24_local9 )
	self:addElement( f24_local10 )
	self:addElement( f24_local11 )
	self:addElement( f24_local14 )
	self:addElement( f24_local13 )
	self:addElement( f24_local12 )
	self:registerOmnvarHandler( "ui_horde_zombie_hud", f0_local7( "ui_horde_zombie_hud" ) )
	self:registerOmnvarHandler( "ui_exo_suit_enabled", f0_local7( "ui_exo_suit_enabled" ) )
	self:registerEventHandler( "playerstate_client_changed", f0_local7( "ui_exo_suit_enabled" ) )
	self:setUseMotion( true )
	return self
end

local f0_local26 = function ()
	local f25_local0 = 64
	local f25_local1 = 500
	local f25_local2 = CoD.TextSettings.BodyFont
	local f25_local3 = 250
	local f25_local4 = RegisterMaterial( "hud_safeguard_levelback" )
	local self = LUI.UIElement.new()
	self.id = "horde_hud_weapon_support"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 170,
		left = -4,
		height = 32,
		width = 400,
		yRot = 15,
		z = -50,
		alpha = 1
	} )
	self:registerAnimationState( "hide", {
		alpha = 0
	} )
	self:registerAnimationState( "centered", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 200,
		left = 426,
		height = 32,
		width = 270,
		perspective = 0,
		yRot = 0,
		alpha = 1
	} )
	self:registerAnimationState( "centered_flash", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 170,
		left = 506,
		height = 32,
		width = 270,
		perspective = 0,
		yRot = 0,
		alpha = 0.6
	} )
	self:animateToState( "default", 0 )
	self:registerOmnvarHandler( "ui_horde_award_points", f0_local12 )
	self:registerOmnvarHandler( "ui_horde_show_armory", f0_local4 )
	self:registerOmnvarHandler( "ui_horde_show_rewards", f0_local6 )
	self:registerOmnvarHandler( "ui_horde_support_bar_highlight", f0_local10 )
	self:registerOmnvarHandler( "ui_hud_static", f0_local7( "ui_hud_static" ) )
	self:registerOmnvarHandler( "ui_horde_zombie_hud", f0_local7( "ui_horde_zombie_hud" ) )
	self:registerOmnvarHandler( "ui_horde_loot_unlocked", f0_local5 )
	local f25_local6 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f25_local6:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		width = 270
	} )
	f25_local6:animateToState( "default" )
	f25_local6.id = "bar_bg"
	local f25_local7 = LUI.UIText.new()
	f25_local7.id = "supportDropText"
	f25_local7:setText( Engine.Localize( "@MP_HORDE_NEXT_AIR_DROP" ) )
	f25_local7:setTextStyle( CoD.TextStyle.Shadowed )
	f25_local7:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 36,
		left = 0,
		width = 200,
		height = CoD.TextSettings.BodyFont.Height - 8,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Left,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f25_local7:registerAnimationState( "active", {
		alignment = LUI.Alignment.Left,
		alpha = 1
	} )
	f25_local7:animateToState( "default", 0 )
	f25_local7:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"active",
			500
		}
	} ) )
	local f25_local8 = LUI.UIText.new()
	f25_local8.id = "countUpdateText"
	f25_local8:setText( Engine.Localize( "" ) )
	f25_local8:setTextStyle( CoD.TextStyle.Shadowed )
	f25_local8:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 40,
		left = 400,
		width = 384,
		height = CoD.TextSettings.BodyFont.Height + 10,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Center,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 0
	} )
	f25_local8:registerAnimationState( "active", {
		alpha = 1
	} )
	f25_local8:registerAnimationState( "pulse", {
		alpha = 0.75
	} )
	f25_local8:animateToState( "default", 0 )
	f25_local8:registerOmnvarHandler( "ui_horde_count", f0_local19 )
	for f25_local9 = 0, f0_local2 - 1, 1 do
		self:addElement( f0_local13( f25_local9 ) )
	end
	if not MatchRules.GetData( "hordeData", "supportDropsOff" ) then
		self:addElement( f25_local6 )
		self:addElement( f0_local15( "supportDrop", 0, 0, 16, 270, 32, "hud_safeguard_support_bar", "hud_safeguard_support_end", "ui_horde_support_drop_progress" ) )
		self:addElement( f25_local7 )
	end
	self:addElement( f25_local8 )
	self:addElement( f0_local11() )
	self:setUseMotion( true )
	return self
end

local f0_local27 = function ()
	local self = LUI.UIElement.new()
	self.id = "infoContainer"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 420,
		left = -500,
		height = 400,
		width = 400,
		alpha = 0
	} )
	self:registerAnimationState( "active", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 420,
		left = 0,
		height = 400,
		width = 400,
		alpha = 1
	} )
	local f26_local1 = LUI.UIText.new()
	f26_local1.id = "titleText"
	f26_local1:setText( "Title" )
	f26_local1:setTextStyle( CoD.TextStyle.Shadowed )
	f26_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 0,
		width = 192,
		height = CoD.TextSettings.BodyFont.Height,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Left,
		red = Colors.yellow.r,
		green = Colors.yellow.g,
		blue = Colors.yellow.b,
		alpha = 1
	} )
	f26_local1:animateToState( "default", 0 )
	local f26_local2 = LUI.UIText.new()
	f26_local2.id = "bodyText"
	f26_local2:setText( "This is where the body text will describe to players information about the game" )
	f26_local2:setTextStyle( CoD.TextStyle.Shadowed )
	f26_local2:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 24,
		left = 0,
		width = 384,
		height = CoD.TextSettings.BodyFontSmall.Height + 3,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Left,
		red = 1,
		green = 1,
		blue = 1,
		alpha = 1
	} )
	f26_local2:registerAnimationState( "flash", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 24,
		left = 0,
		width = 384,
		height = CoD.TextSettings.BodyFontSmall.Height + 3,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Left,
		red = 0.5,
		green = 0.5,
		blue = 0.5,
		alpha = 1
	} )
	f26_local2:animateToState( "default", 0 )
	local f26_local3 = LUI.UIText.new()
	f26_local3.id = "dismissText"
	f26_local3:setText( Engine.Localize( "@HORDE_INFO_DISMISS" ) )
	f26_local3:setTextStyle( CoD.TextStyle.Shadowed )
	f26_local3:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 75,
		left = 0,
		width = 384,
		height = CoD.TextSettings.BodyFontSmall.Height + 2,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Left,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 1
	} )
	f26_local3:animateToState( "default", 0 )
	self:addElement( f26_local1 )
	self:addElement( f26_local2 )
	self:addElement( f26_local3 )
	self:animateToState( "default", 0 )
	self:registerOmnvarHandler( "ui_horde_show_infosplash", f0_local8 )
	return self
end

local f0_local28 = function ()
	local self = LUI.UIElement.new()
	self.id = "roundStatsContainer"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = true,
		top = 24,
		right = 500,
		height = 260,
		width = 300,
		alpha = 0,
		perspective = 1280,
		yRot = 0,
		z = -50
	} )
	self:registerAnimationState( "active", {
		topAnchor = true,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = true,
		top = 24,
		right = 0,
		height = 260,
		width = 300,
		alpha = 1,
		perspective = 1280,
		yRot = -15,
		z = -50
	} )
	local f27_local1 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f27_local1:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0
	} )
	f27_local1:animateToState( "default" )
	f27_local1.id = "roundStatsBlur"
	local f27_local2 = LUI.UIImage.new()
	f27_local2.id = "bg"
	f27_local2:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		height = 260,
		width = 300,
		material = RegisterMaterial( "black" ),
		alpha = 0.2
	} )
	f27_local2:animateToState( "default", 0 )
	local f27_local3 = LUI.UIText.new()
	f27_local3.id = "titleText"
	f27_local3:setText( Engine.Localize( "@HORDE_ROUND_PERFORMANCE" ) )
	f27_local3:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local3:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 4,
		left = 0,
		width = 284,
		height = statusFontTitleHeight,
		font = statusFont,
		alignment = LUI.Alignment.Center,
		red = Colors.yellow.r,
		green = Colors.yellow.g,
		blue = Colors.yellow.b,
		alpha = 1
	} )
	f27_local3:animateToState( "default", 0 )
	local f27_local4 = LUI.UIText.new()
	f27_local4.id = "roundTimePerf"
	f27_local4:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local4:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 40,
		left = 4,
		width = 296,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		alpha = 1
	} )
	local f27_local5 = LUI.UIText.new()
	f27_local5.id = "killsPerf"
	f27_local5:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local5:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 70,
		left = 4,
		width = 296,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		alpha = 1
	} )
	local f27_local6 = LUI.UIText.new()
	f27_local6.id = "pointsPerf"
	f27_local6:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local6:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 100,
		left = 4,
		width = 296,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		alpha = 1
	} )
	local f27_local7 = LUI.UIText.new()
	f27_local7.id = "supportDropPerf"
	f27_local7:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local7:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 130,
		left = 4,
		width = 296,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		alpha = 1
	} )
	local f27_local8 = LUI.UIText.new()
	f27_local8.id = "headShotsPerf"
	f27_local8:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local8:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 160,
		left = 4,
		width = 296,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		alpha = 1
	} )
	local f27_local9 = LUI.UIText.new()
	f27_local9.id = "bonusPerf"
	f27_local9:setTextStyle( CoD.TextStyle.Shadowed )
	f27_local9:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 210,
		left = 4,
		width = 296,
		height = statusFontHeight,
		font = statusFont,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		alpha = 1
	} )
	f27_local4:animateToState( "default", 0 )
	f27_local5:animateToState( "default", 0 )
	f27_local6:animateToState( "default", 0 )
	f27_local7:animateToState( "default", 0 )
	f27_local8:animateToState( "default", 0 )
	f27_local9:animateToState( "default", 0 )
	self:addElement( f27_local1 )
	self:addElement( f27_local2 )
	self:addElement( f27_local3 )
	self:addElement( f27_local4 )
	self:addElement( f27_local5 )
	self:addElement( f27_local7 )
	self:addElement( f27_local6 )
	self:addElement( f27_local8 )
	self:addElement( f27_local9 )
	self:animateToState( "default", 0 )
	self:registerOmnvarHandler( "ui_horde_show_roundstats", f0_local9 )
	self:setUseMotion( true )
	return self
end

LUI.MenuBuilder.registerType( "hordeHudDef", f0_local26 )
LUI.MenuBuilder.registerType( "hordeInfoSplashDef", f0_local27 )
LUI.MenuBuilder.registerType( "hordeRoundStatsDef", f0_local28 )
LUI.MenuBuilder.registerType( "hordeRoundHudDef", f0_local25 )
LUI.MenuBuilder.registerType( "hordeObjectiveStatusDef", f0_local24 )
LockTable( _M )
