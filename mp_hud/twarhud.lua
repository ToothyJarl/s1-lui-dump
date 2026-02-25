local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 64
f0_local1 = 64
f0_local2 = 10
local f0_local3 = 10
local f0_local4 = f0_local1
local f0_local5 = 40
local f0_local6 = 300
local f0_local7 = 4
local f0_local8 = 3
local f0_local9 = {}
local f0_local10 = function ( f1_arg0 )
	local f1_local0 = 0
	local f1_local1 = f1_arg0:getFirstDescendentById( "twar_flag_0" )
	while f1_local1 do
		f1_arg0:removeElement( f1_local1 )
		f1_local0 = f1_local0 + 1
		f1_local1 = f1_arg0:getFirstDescendentById( "twar_flag_" .. f1_local0 )
	end
	f0_local9 = {}
	local f1_local2 = RegisterMaterial( "hud_esports_flag_blue" )
	local f1_local3 = RegisterMaterial( "hud_esports_flag_red" )
	local f1_local4 = RegisterMaterial( "hud_esports_flag" )
	local f1_local5 = Game.GetOmnvar( "ui_twar_flag_count" )
	local f1_local6 = f1_local5 * f0_local1 + (f1_local5 - 1) * f0_local2
	for f1_local7 = 0, f1_local5 - 1, 1 do
		local self = LUI.UIImage.new()
		self.id = "twar_flag_" .. f1_local7
		local f1_local11 = 25
		local f1_local12 = -1 * f1_local6 / 2 + f1_local7 * (f0_local1 + f0_local2) + f0_local1
		f0_local9[f1_local7 + 1] = {
			top = f1_local11,
			midX = f1_local12 - f0_local1 * 0.5
		}
		self:registerAnimationState( "neutral", {
			topAnchor = true,
			top = f1_local11,
			right = f1_local12,
			height = f0_local0,
			width = f0_local1,
			alpha = 0
		} )
		self:registerAnimationState( "enemy", {
			material = f1_local3,
			alpha = 1
		} )
		self:registerAnimationState( "friendly", {
			material = f1_local2,
			alpha = 1
		} )
		self:animateToState( "neutral", 0 )
		f1_arg0:addElement( self )
	end
end

local f0_local11 = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5, f2_arg6, f2_arg7 )
	local self = LUI.UIElement.new( CoD.CreateState( f2_arg1, f2_arg2, f2_arg1 + f2_arg3, f2_arg2 + f2_arg4, CoD.AnchorTypes.TopLeft ) )
	f2_arg0:addElement( self )
	local f2_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f2_local1.color = f2_arg5
	f2_local1.alpha = f2_arg5.a or 0.5
	self:addElement( LUI.UIImage.new( f2_local1 ) )
	local f2_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.TopBottomLeft )
	f2_local2.color = f2_arg6
	local f2_local3 = LUI.UIImage.new( f2_local2 )
	if not f2_local3.properties then
		f2_local3.properties = {}
	end
	f2_local3.properties.totalWidth = f2_arg3
	self:addElement( f2_local3 )
	if f2_arg7 then
		local f2_local4 = 16
		local f2_local5 = LUI.UIImage.new( {
			topAnchor = true,
			rightAnchor = true,
			top = -f2_local4 - 2,
			right = f2_local4 * 0.5,
			width = f2_local4,
			height = f2_local4,
			material = RegisterMaterial( "hud_momentum_arrow" ),
			alpha = 1
		} )
		f2_local3:addElement( f2_local5 )
		f2_local5:registerAnimationState( "hidden", {
			alpha = 0
		} )
		f2_local5:registerEventHandler( "momentum_bar_marker_visible", function ( element, event )
			if event.visible then
				element:animateToState( "default" )
			else
				element:animateToState( "hidden" )
			end
		end )
		f2_local5:registerEventHandler( "momentum_bar_marker_color_update", function ( element, event )
			if event.color then
				element:setRGB( event.color.r, event.color.g, event.color.b )
			end
		end )
	end
	f2_local3:registerEventHandler( "momentumFillBarProgressUpdate", function ( element, event )
		local f5_local0 = event.percent or 1
		if f5_local0 < 0 then
			f5_local0 = 0
		elseif f5_local0 > 1 then
			f5_local0 = 1
		end
		local f5_local1 = CoD.CreateState( 0, 0, element.properties.totalWidth * event.percent, 0, CoD.AnchorTypes.TopBottomLeft )
		f5_local1.color = event.fillColor
		local f5_local2 = event.duration or 0
		element:registerAnimationState( "fill", f5_local1 )
		element:animateToState( "fill", f5_local2 )
	end )
	f2_local3:registerEventHandler( "momentumFillBarColorUpdate", function ( element, event )
		element:setRGB( event.color.r, event.color.g, event.color.b )
	end )
	return self
end

local f0_local12 = function ( f7_arg0 )
	local f7_local0 = 80
	local f7_local1 = f0_local1
	local f7_local2 = 3
	local f7_local3 = f7_local0 * 0.8
	local f7_local4 = math.ceil( #f0_local9 * 0.5 )
	local self = LUI.UIElement.new( CoD.CreateState( f0_local9[f7_local4].midX, f0_local9[f7_local4].top, 0, 0, CoD.AnchorTypes.Top ) )
	f7_arg0.m_neutralFlagWidget = self
	f7_arg0:addElement( self )
	self:registerEventHandler( "momentum_neutral_flag_change", function ( element, event )
		local f8_local0 = f0_local9[event.newFlagIndex + 1]
		element:registerAnimationState( "default", CoD.CreateState( f8_local0.midX, f8_local0.top, 0, 0, CoD.AnchorTypes.Top ) )
		element:animateToState( "default" )
	end )
	f7_arg0.m_progressBar = f0_local11( self, -f7_local3 * 0.5, 8, f7_local3, f7_local2, {
		r = 0.6,
		g = 0.6,
		b = 0.6
	}, Colors.s1.team1 )
	local f7_local6 = 4
	local f7_local7 = CoD.CreateState( -f7_local1 * 0.5 + f7_local6, 0, f7_local1 * 0.5 + f7_local6, f7_local1, CoD.AnchorTypes.TopLeft )
	f7_local7.material = RegisterMaterial( "hud_esports_flag" )
	self:addElement( LUI.UIImage.new( f7_local7 ) )
	local f7_local8 = CoD.TextSettings.HudDigitalSmallFont
	local f7_local9 = 18
	local f7_local10 = 17
	local f7_local11 = -16
	local f7_local12 = f7_local11 - f7_local0 * 0.5
	local f7_local13 = CoD.CreateState( f7_local12, f7_local10, f7_local11, f7_local10 + f7_local9, CoD.AnchorTypes.TopLeft )
	f7_local13.font = f7_local8.Font
	f7_local13.color = Colors.s1.team1_mlg
	f7_local13.alignment = LUI.Alignment.Right
	
	local m_teamCountFriendly = LUI.UIText.new( f7_local13 )
	m_teamCountFriendly:setTextStyle( CoD.TextStyle.Outlined )
	m_teamCountFriendly:setText( "0" )
	self:addElement( m_teamCountFriendly )
	f7_arg0.m_teamCountFriendly = m_teamCountFriendly
	
	local f7_local15 = CoD.CreateState( f7_local12, f7_local10 + f7_local9, f7_local11, f7_local10 + f7_local9 * 2, CoD.AnchorTypes.TopLeft )
	f7_local15.font = f7_local8.Font
	f7_local15.color = Colors.s1.overload_red
	f7_local15.alignment = LUI.Alignment.Right
	
	local m_teamCountEnemy = LUI.UIText.new( f7_local15 )
	m_teamCountEnemy:setTextStyle( CoD.TextStyle.Outlined )
	m_teamCountEnemy:setText( "0" )
	self:addElement( m_teamCountEnemy )
	f7_arg0.m_teamCountEnemy = m_teamCountEnemy
	
end

local f0_local13 = function ( f9_arg0, f9_arg1 )
	local f9_local0 = f9_arg0:getParent()
	if f9_local0 ~= nil then
		f9_local0:removeElement( f9_arg0 )
	end
	f9_arg1:addElement( f9_arg0 )
end

local f0_local14 = function ( f10_arg0 )
	local f10_local0 = Game.GetPlayerTeam()
	if f10_local0 ~= Teams.allies and f10_local0 ~= Teams.axis then
		if f10_arg0.teamInitTimer == nil then
			f10_arg0.teamInitTimer = LUI.UITimer.new( 500, "uplink_init_flags_owner" )
			f10_arg0:addElement( f10_arg0.teamInitTimer )
			f10_arg0:registerEventHandler( "uplink_init_flags_owner", function ( element, event )
				f0_local14( element )
			end )
		end
		return 
	elseif f10_arg0.teamInitTimer then
		LUI.UITimer.Stop( f10_arg0.teamInitTimer )
		f10_arg0:removeElement( f10_arg0.teamInitTimer )
		f10_arg0.teamInitTimer = nil
	end
	local f10_local1 = Game.GetOmnvar( "ui_twar_flag_count" )
	local f10_local2 = Game.GetOmnvar( "ui_twar_ally_flag_count" )
	local f10_local3 = f10_local1 - f10_local2 - 1
	for f10_local4 = 0, f10_local1 - 1, 1 do
		local f10_local7 = f10_arg0:getFirstDescendentById( "twar_flag_" .. f10_local4 )
		if f10_local7 ~= nil then
			if not (f10_local0 ~= Teams.allies or f10_local4 ~= f10_local2) or f10_local0 == Teams.axis and f10_local4 == f10_local3 then
				f10_local7:animateToState( "neutral", 0 )
				f10_arg0.m_neutralFlagWidget:processEvent( {
					name = "momentum_neutral_flag_change",
					newFlagIndex = f10_local4
				} )
			end
			if not (f10_local0 ~= Teams.allies or f10_local4 >= f10_local2) or f10_local0 == Teams.axis and f10_local4 < f10_local3 then
				f10_local7:animateToState( "friendly", 0 )
			else
				f10_local7:animateToState( "enemy", 0 )
			end
		end
	end
end

local f0_local15 = function ( f12_arg0 )
	local f12_local0 = Game.GetPlayerTeam()
	local f12_local1 = Game.GetOmnvar( "ui_twar_touching_allies" )
	local f12_local2 = Game.GetOmnvar( "ui_twar_touching_axis" )
	local f12_local3 = f12_local1
	local f12_local4 = f12_local2
	if f12_local0 == Teams.axis then
		f12_local3 = f12_local2
		f12_local4 = f12_local1
	end
	f12_arg0.m_teamCountFriendly:setText( "" .. f12_local3 )
	f12_arg0.m_teamCountEnemy:setText( "" .. f12_local4 )
end

local f0_local16 = function ( f13_arg0 )
	local f13_local0 = Game.GetOmnvar( "ui_twar_capture_team" )
	if f13_local0 == 0 then
		f13_arg0.m_progressBar:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = 0
		} )
	elseif f13_local0 == Game.GetPlayerTeam() then
		f13_arg0.m_progressBar:processEvent( {
			name = "momentumFillBarColorUpdate",
			dispatchChildren = true,
			color = Colors.s1.team1_mlg
		} )
	else
		f13_arg0.m_progressBar:processEvent( {
			name = "momentumFillBarColorUpdate",
			dispatchChildren = true,
			color = Colors.s1.overload_red
		} )
	end
end

local f0_local17 = function ( f14_arg0, f14_arg1 )
	f0_local16( f14_arg0 )
end

local f0_local18 = function ( f15_arg0 )
	f15_arg0.m_progressBar:processEvent( {
		name = "momentumFillBarProgressUpdate",
		dispatchChildren = true,
		percent = Game.GetOmnvar( "ui_twar_capture_progress" )
	} )
end

local f0_local19 = function ( f16_arg0, f16_arg1 )
	f0_local18( f16_arg0 )
end

local f0_local20 = function ( f17_arg0, f17_arg1 )
	f0_local10( f17_arg0 )
	f0_local14( f17_arg0 )
end

local f0_local21 = function ( f18_arg0, f18_arg1 )
	f0_local14( f18_arg0 )
end

local f0_local22 = function ( f19_arg0, f19_arg1 )
	f0_local14( f19_arg0 )
	f0_local18( f19_arg0 )
	f0_local16( f19_arg0 )
	f0_local15( f19_arg0 )
end

local f0_local23 = function ( f20_arg0, f20_arg1 )
	f0_local15( f20_arg0 )
end

local f0_local24 = function ()
	local self = LUI.UIElement.new()
	self.id = "twar_flags_hud"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = 0,
		right = 0,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self:registerOmnvarHandler( "ui_twar_flag_count", f0_local20 )
	self:registerOmnvarHandler( "ui_twar_ally_flag_count", f0_local21 )
	self:registerOmnvarHandler( "ui_twar_capture_progress", f0_local19 )
	self:registerOmnvarHandler( "ui_twar_capture_team", f0_local17 )
	self:registerOmnvarHandler( "ui_team_selected", f0_local22 )
	self:registerOmnvarHandler( "ui_twar_touching_allies", f0_local23 )
	self:registerOmnvarHandler( "ui_twar_touching_axis", f0_local23 )
	f0_local10( self )
	f0_local12( self )
	f0_local14( self )
	return self
end

local f0_local25 = function ( f22_arg0 )
	if Game.GetOmnvar( "ui_twar_momentum_bar_visible" ) == 0 then
		f22_arg0:animateToState( "hidden" )
	else
		f22_arg0:animateToState( "default" )
	end
end

local f0_local26 = function ( f23_arg0, f23_arg1 )
	f0_local25( f23_arg0 )
	if f23_arg1 == 2 then
		f23_arg0.m_multiplier2x:animateToState( "active" )
		f23_arg0.m_multiplier3x:animateToState( "default" )
	elseif f23_arg1 == 3 then
		f23_arg0.m_multiplier2x:animateToState( "default" )
		f23_arg0.m_multiplier3x:animateToState( "active" )
	else
		f23_arg0.m_multiplier2x:animateToState( "default" )
		f23_arg0.m_multiplier3x:animateToState( "default" )
	end
end

local f0_local27 = function ( f24_arg0, f24_arg1, f24_arg2, f24_arg3, f24_arg4 )
	f0_local25( f24_arg0 )
	local f24_local0 = f24_arg0.m_friendlyBar1
	local f24_local1 = f24_arg0.m_friendlyBar2
	if not f24_arg1 then
		f24_local0 = f24_arg0.m_enemyBar1
		f24_local1 = f24_arg0.m_enemyBar2
	end
	if f24_arg3 < 2 then
		f24_local0:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = f24_arg2,
			duration = f24_arg4
		} )
		f24_local1:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = 0,
			fillColor = Colors.orange
		} )
		if f24_arg1 then
			f24_local0:processEvent( {
				name = "momentum_bar_marker_visible",
				dispatchChildren = true,
				visible = true
			} )
			f24_local1:processEvent( {
				name = "momentum_bar_marker_visible",
				dispatchChildren = true,
				visible = false
			} )
			f24_local1:processEvent( {
				name = "momentum_bar_marker_color_update",
				dispatchChildren = true,
				color = Colors.white
			} )
		end
	elseif f24_arg3 < 3 then
		f24_local0:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = 1
		} )
		f24_local1:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = f24_arg2,
			fillColor = Colors.orange,
			duration = f24_arg4
		} )
		if f24_arg1 then
			f24_local0:processEvent( {
				name = "momentum_bar_marker_visible",
				dispatchChildren = true,
				visible = false
			} )
			f24_local1:processEvent( {
				name = "momentum_bar_marker_visible",
				dispatchChildren = true,
				visible = true
			} )
			f24_local1:processEvent( {
				name = "momentum_bar_marker_color_update",
				dispatchChildren = true,
				color = Colors.white
			} )
		end
	else
		local f24_local2 = 1
		if f24_arg4 > 0 then
			f24_local2 = f24_arg4 / Game.GetOmnvar( "ui_twar_momentum_maxed_time" ) * 1000
		end
		f24_local0:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = 1
		} )
		f24_local1:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = f24_local2
		} )
		f24_local1:processEvent( {
			name = "momentumFillBarProgressUpdate",
			dispatchChildren = true,
			percent = f24_arg2,
			fillColor = Colors.red,
			duration = f24_arg4
		} )
		if f24_arg1 then
			f24_local0:processEvent( {
				name = "momentum_bar_marker_visible",
				dispatchChildren = true,
				visible = false
			} )
			f24_local1:processEvent( {
				name = "momentum_bar_marker_visible",
				dispatchChildren = true,
				visible = true
			} )
			f24_local1:processEvent( {
				name = "momentum_bar_marker_color_update",
				dispatchChildren = true,
				color = Colors.red
			} )
		end
	end
end

local f0_local28 = function ( f25_arg0, f25_arg1, f25_arg2, f25_arg3 )
	f0_local26( f25_arg0, f25_arg2 )
	f0_local27( f25_arg0, true, f25_arg1, f25_arg2, f25_arg3 )
end

local f0_local29 = function ( f26_arg0, f26_arg1, f26_arg2, f26_arg3 )
	f0_local27( f26_arg0, false, f26_arg1, f26_arg2, f26_arg3 )
end

local f0_local30 = function ( f27_arg0 )
	local f27_local0 = Game.GetPlayerTeam()
	local f27_local1 = Game.GetOmnvar( "ui_twar_momentum_allies" )
	local f27_local2 = Game.GetOmnvar( "ui_twar_momentum_scale_allies" )
	local f27_local3 = Game.GetOmnvar( "ui_twar_momentum_end_time_allies" )
	local f27_local4 = 100
	if f27_local3 > 0 then
		f27_local4 = f27_local3 - Game.GetTime()
	end
	if f27_local0 == Teams.allies then
		f0_local28( f27_arg0, f27_local1, f27_local2, f27_local4 )
	elseif f27_local0 == Teams.axis then
		f0_local29( f27_arg0, f27_local1, f27_local2, f27_local4 )
	end
end

local f0_local31 = function ( f28_arg0, f28_arg1 )
	f0_local30( f28_arg0 )
end

local f0_local32 = function ( f29_arg0 )
	local f29_local0 = Game.GetPlayerTeam()
	local f29_local1 = Game.GetOmnvar( "ui_twar_momentum_axis" )
	local f29_local2 = Game.GetOmnvar( "ui_twar_momentum_scale_axis" )
	local f29_local3 = Game.GetOmnvar( "ui_twar_momentum_end_time_axis" )
	local f29_local4 = 100
	if f29_local3 > 0 then
		f29_local4 = f29_local3 - Game.GetTime()
	end
	if f29_local0 == Teams.axis then
		f0_local28( f29_arg0, f29_local1, f29_local2, f29_local4 )
	elseif f29_local0 == Teams.allies then
		f0_local29( f29_arg0, f29_local1, f29_local2, f29_local4 )
	end
end

local f0_local33 = function ( f30_arg0, f30_arg1 )
	f0_local32( f30_arg0 )
end

local f0_local34 = function ( f31_arg0, f31_arg1 )
	f0_local30( f31_arg0 )
	f0_local32( f31_arg0 )
end

local f0_local35 = function ( f32_arg0 )
	local f32_local0 = 12
	local f32_local1 = 14
	local f32_local2 = 6
	local f32_local3 = 460
	local f32_local4 = 48
	local f32_local5 = 34
	local f32_local6 = 194
	local f32_local7 = 10
	local f32_local8 = 4
	local f32_local9 = {
		r = 0.8,
		g = 0.37,
		b = 0.2,
		a = 0.3
	}
	local f32_local10 = CoD.TextSettings.HudDigitalSmallFont
	if CoD.IsUsingAspectRatio( 1.33 ) then
		local self = 0.75
		f32_local0 = f32_local0 * self
		f32_local2 = f32_local2 * self
		f32_local3 = f32_local3 * self
		f32_local5 = f32_local5 * self
		f32_local6 = f32_local6 * self
	end
	local self = LUI.UIElement.new( {
		bottomAnchor = true,
		width = f32_local3,
		height = f32_local4,
		top = -f32_local4 - 15
	} )
	f32_arg0:addElement( self )
	local f32_local12 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f32_local12.material = RegisterMaterial( "hud_momentum_meter_bracket" )
	self:addElement( LUI.UIImage.new( f32_local12 ) )
	self:addElement( LUI.UIImage.new( {
		topAnchor = true,
		leftAnchor = true,
		top = f32_local1,
		left = f32_local0,
		width = f32_local5,
		height = f32_local7,
		color = Colors.s1.team1_mlg
	} ) )
	self:addElement( LUI.UIImage.new( {
		topAnchor = true,
		leftAnchor = true,
		top = f32_local1 + f32_local7 + f32_local2,
		left = f32_local0,
		width = f32_local5,
		height = f32_local8,
		color = Colors.s1.overload_red
	} ) )
	f32_arg0.m_friendlyBar1 = f0_local11( self, f32_local0 + f32_local5 + f32_local2, f32_local1, f32_local6, f32_local7, f32_local9, Colors.orange, true )
	f32_arg0.m_friendlyBar2 = f0_local11( self, f32_local0 + f32_local5 + f32_local2 + f32_local6 + f32_local2, f32_local1, f32_local6, f32_local7, f32_local9, Colors.orange, true )
	f32_arg0.m_enemyBar1 = f0_local11( self, f32_local0 + f32_local5 + f32_local2, f32_local1 + f32_local7 + f32_local2, f32_local6, f32_local8, f32_local9, Colors.orange )
	f32_arg0.m_enemyBar2 = f0_local11( self, f32_local0 + f32_local5 + f32_local2 + f32_local6 + f32_local2, f32_local1 + f32_local7 + f32_local2, f32_local6, f32_local8, f32_local9, Colors.orange )
	local f32_local13 = Engine.Localize( "@MENU_2X" )
	local f32_local14 = Engine.Localize( "@MENU_3X" )
	local f32_local15 = -8
	local f32_local16, f32_local17, f32_local18, f32_local19 = GetTextDimensions( f32_local13, f32_local10.Font, f32_local10.Height )
	
	local m_multiplier2x = LUI.UIText.new( {
		topAnchor = false,
		leftAnchor = true,
		left = f32_local0 + f32_local5 + f32_local2 + f32_local6 + f32_local2 * 0.5 - f32_local18 * 0.5,
		top = f32_local10.Height + f32_local15,
		height = f32_local10.Height,
		font = f32_local10.Font,
		color = Colors.white,
		alpha = 0.3
	} )
	m_multiplier2x:setText( f32_local13 )
	m_multiplier2x:registerAnimationState( "active", {
		alpha = 1
	} )
	m_multiplier2x:setGlow( Colors.white, 0.25, 0.25 )
	self:addElement( m_multiplier2x )
	f32_arg0.m_multiplier2x = m_multiplier2x
	
	local m_multiplier3x = LUI.UIText.new( {
		topAnchor = false,
		leftAnchor = true,
		left = f32_local0 + f32_local5 + f32_local2 + f32_local6 + f32_local2 + f32_local6 + f32_local2 * 0.5 - f32_local18 * 0.5,
		top = f32_local10.Height + f32_local15,
		height = f32_local10.Height,
		font = f32_local10.Font,
		color = Colors.red,
		alpha = 0.3
	} )
	m_multiplier3x:setText( f32_local14 )
	m_multiplier3x:registerAnimationState( "active", {
		alpha = 1
	} )
	m_multiplier3x:setGlow( Colors.red, 0.25, 0.25 )
	self:addElement( m_multiplier3x )
	f32_arg0.m_multiplier3x = m_multiplier3x
	
	local f32_local22 = LUI.UIText.new( {
		topAnchor = true,
		rightAnchor = true,
		right = -f32_local3,
		top = 16,
		width = 500,
		height = f32_local10.Height,
		font = f32_local10.Font,
		alignment = LUI.Alignment.Right
	} )
	f32_local22:setText( Engine.Localize( "@MPUI_TWAR_CAPS" ) )
	self:addElement( f32_local22 )
	f0_local27( f32_arg0, true, 0, 1, 0 )
	f0_local27( f32_arg0, false, 0, 1, 0 )
	return self
end

local f0_local36 = function ()
	local f33_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f33_local0.alpha = 1
	local self = LUI.UIElement.new( f33_local0 )
	self.id = "twar_momentum_hud"
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerOmnvarHandler( "ui_twar_momentum_allies", f0_local31 )
	self:registerOmnvarHandler( "ui_twar_momentum_axis", f0_local33 )
	self:registerOmnvarHandler( "ui_twar_momentum_scale_allies", f0_local31 )
	self:registerOmnvarHandler( "ui_twar_momentum_scale_axis", f0_local33 )
	self:registerOmnvarHandler( "ui_twar_momentum_bar_visible", f0_local34 )
	self:registerOmnvarHandler( "ui_team_selected", f0_local34 )
	f0_local35( self )
	return self
end

LUI.MenuBuilder.registerType( "twarFlagsHudDef", f0_local24 )
LUI.MenuBuilder.registerType( "twarMomentumHudDef", f0_local36 )
LockTable( _M )
