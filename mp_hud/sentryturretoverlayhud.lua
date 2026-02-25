local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 45
f0_local1 = function ( f1_arg0, f1_arg1 )
	assert( f1_arg1.value )
	if f1_arg1.value then
		f1_arg0:animateToState( "active", 0 )
	else
		f1_arg0:animateToState( "default", 0 )
	end
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	CheckPlayerADS( f2_arg0 )
	f2_arg0:dispatchEventToChildren( {
		name = "set_pitch",
		playerADS = 0
	} )
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg1.playerIsZoomingIn or false
	local f3_local1 = f3_arg1.zoomTime or 0
	if f3_local0 then
		f3_arg0:animateToState( "zoomed", f3_local1 )
	else
		f3_arg0:animateToState( "default", f3_local1 )
	end
end

local f0_local4 = function ( f4_arg0, f4_arg1 )
	assert( f4_arg0 )
	local f4_local0 = Game.GetOmnvar( "ui_sentry_ammo_type" )
	local f4_local1 = {
		"@KILLSTREAKS_SENTRY_MG",
		"@KILLSTREAKS_SENTRY_ENERGY",
		"@KILLSTREAKS_SENTRY_ROCKETS"
	}
	f4_arg0:setText( Engine.Localize( f4_local1[f4_local0] ) )
end

local f0_local5 = function ( f5_arg0, f5_arg1 )
	if (f5_arg1.playerIsZoomingIn or false) and f5_arg0.zoomed_in == false then
		f5_arg0:processEvent( {
			name = "zoom_in",
			dispatchChildren = true
		} )
		f5_arg0.zoomed_in = true
	elseif f5_arg0.zoomed_in == true then
		f5_arg0:processEvent( {
			name = "zoom_out",
			dispatchChildren = true
		} )
		f5_arg0.zoomed_in = false
	end
end

local f0_local6 = function ( f6_arg0 )
	assert( f6_arg0 )
	local f6_local0 = RegisterMaterial( "scorestreak_hud_reticle_bars" )
	local f6_local1 = RegisterMaterial( "scorestreak_hud_reticle_circle" )
	local f6_local2 = RegisterMaterial( "scorestreak_hud_reticle_square" )
	local f6_local3 = 100 * RES_CONVERT
	local f6_local4 = 100 * RES_CONVERT
	local f6_local5 = 24 * RES_CONVERT
	local f6_local6 = 100 * RES_CONVERT
	local f6_local7 = 52 * RES_CONVERT
	local f6_local8 = 52 * RES_CONVERT
	local f6_local9 = 68 * RES_CONVERT
	local f6_local10 = 68 * RES_CONVERT
	local f6_local11
	if f6_arg0 == 1 then
		f6_local11 = 0
		if not f6_local11 then
		
		else
			local self = LUI.UIElement.new( {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				width = f6_local3,
				height = f6_local4,
				alpha = f6_local11
			} )
			self.zoomed_in = false
			if f6_arg0 == 1 then
				self:registerAnimationState( "zoomed_in", {
					scale = -0.3,
					alpha = 0.5
				} )
				self:registerAnimationState( "zoomed_out", {
					scale = -0.5,
					alpha = 0
				} )
				self:registerAnimationState( "bounce", {
					scale = -0.1,
					alpha = 0.5
				} )
				self:registerEventHandler( "zoom_in", function ( element, event )
					local f7_local0 = MBh.AnimateSequence( {
						{
							"zoomed_out",
							0
						},
						{
							"bounce",
							100
						},
						{
							"zoomed_in",
							100
						}
					} )
					f7_local0( element )
				end )
				self:registerEventHandler( "zoom_out", function ( element, event )
					local f8_local0 = MBh.AnimateSequence( {
						{
							"zoomed_in",
							0
						},
						{
							"bounce",
							100
						},
						{
							"zoomed_out",
							100
						}
					} )
					f8_local0( element )
				end )
				local f6_local13 = LUI.UIImage.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f6_local5,
					height = f6_local6,
					material = f6_local0
				} )
				local f6_local14 = LUI.UIImage.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f6_local5,
					height = f6_local6,
					material = f6_local0,
					zRot = 90
				} )
				self:addElement( f6_local13 )
				self:addElement( f6_local14 )
			elseif f6_arg0 == 2 then
				local f6_local13 = LUI.UIImage.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f6_local7,
					height = f6_local8,
					material = f6_local1
				} )
				f6_local13:registerAnimationState( "zoomed_in", {
					scale = 0.6,
					alpha = 0.3
				} )
				f6_local13:registerAnimationState( "zoomed_out", {
					scale = 0,
					alpha = 1
				} )
				f6_local13:registerEventHandler( "zoom_in", MBh.AnimateToState( "zoomed_in", 100 ) )
				f6_local13:registerEventHandler( "zoom_out", MBh.AnimateToState( "zoomed_out", 100 ) )
				local f6_local14 = LUI.UIImage.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f6_local7,
					height = f6_local8,
					material = f6_local1,
					scale = 0.6,
					alpha = 0.3
				} )
				f6_local14:registerAnimationState( "zoomed_in", {
					alpha = 0
				} )
				f6_local14:registerAnimationState( "zoomed_out", {
					alpha = 0.3
				} )
				f6_local14:registerEventHandler( "zoom_in", MBh.AnimateToState( "zoomed_in", 100 ) )
				f6_local14:registerEventHandler( "zoom_out", MBh.AnimateToState( "zoomed_out", 100 ) )
				self:addElement( f6_local13 )
				self:addElement( f6_local14 )
			elseif f6_arg0 == 3 then
				local f6_local13 = LUI.UIImage.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f6_local9,
					height = f6_local10,
					material = f6_local2
				} )
				f6_local13:registerAnimationState( "zoomed_in", {
					scale = 1,
					alpha = 0.3
				} )
				f6_local13:registerAnimationState( "zoomed_out", {
					scale = 0,
					alpha = 1
				} )
				f6_local13:registerEventHandler( "zoom_in", MBh.AnimateToState( "zoomed_in", 100 ) )
				f6_local13:registerEventHandler( "zoom_out", MBh.AnimateToState( "zoomed_out", 100 ) )
				local f6_local14 = LUI.UIImage.new( {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f6_local9,
					height = f6_local10,
					material = f6_local2,
					scale = 1,
					alpha = 0.3
				} )
				f6_local14:registerAnimationState( "zoomed_in", {
					alpha = 0
				} )
				f6_local14:registerAnimationState( "zoomed_out", {
					alpha = 0.3
				} )
				f6_local14:registerEventHandler( "zoom_in", MBh.AnimateToState( "zoomed_in", 100 ) )
				f6_local14:registerEventHandler( "zoom_out", MBh.AnimateToState( "zoomed_out", 100 ) )
				self:addElement( f6_local13 )
				self:addElement( f6_local14 )
			end
			self:registerEventHandler( "update_player_ads", f0_local5 )
			return self
		end
	end
	f6_local11 = 1
end

local f0_local7 = function ( f9_arg0 )
	assert( f9_arg0 )
	local f9_local0 = {
		defaultWidth = 60,
		zoomedWidth = 110,
		defaultOffset = 20,
		zoomedOffset = 40
	}
	local f9_local1 = {
		defaultWidth = 55,
		zoomedWidth = 90,
		defaultOffset = 30,
		zoomedOffset = 50
	}
	local f9_local2 = {
		defaultWidth = 75,
		zoomedWidth = 106,
		defaultOffset = 38,
		zoomedOffset = 58
	}
	if f9_arg0 == 1 then
		return f9_local0
	elseif f9_arg0 == 2 then
		return f9_local1
	elseif f9_arg0 == 3 then
		return f9_local2
	else
		
	end
end

local f0_local8 = function ( f10_arg0 )
	assert( f10_arg0 )
	local f10_local0 = Game.GetOmnvar( "ui_sentry_ammo_type" )
	local f10_local1 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f10_local2 = RegisterMaterial( "scorestreak_hud_arc_tech_sm" )
	local f10_local3 = RegisterMaterial( "scorestreak_hud_arc_ticked" )
	local f10_local4 = RegisterMaterial( "scorestreak_hud_arc_thin" )
	local f10_local5 = 700 * RES_CONVERT
	local f10_local6 = 700 * RES_CONVERT
	local f10_local7 = 16 * RES_CONVERT
	local f10_local8 = 16 * RES_CONVERT
	local f10_local9 = 60 * RES_CONVERT
	local f10_local10 = 276 * RES_CONVERT
	local f10_local11 = 136 * RES_CONVERT
	local f10_local12 = 460 * RES_CONVERT
	local f10_local13 = 100 * RES_CONVERT
	local f10_local14 = 452 * RES_CONVERT
	local f10_local15 = 24 * RES_CONVERT
	local f10_local16 = CoD.TextSettings.TitleFontTiny
	local f10_local17 = f0_local7( f10_local0 )
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f10_local5,
		height = f10_local6
	} )
	self.id = f10_arg0 .. "_id"
	local f10_local19 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f10_local7,
		height = f10_local8,
		material = f10_local1
	} )
	f10_local19.id = f10_arg0 .. "Dot_id"
	local f10_local20 = f0_local6( f10_local0 )
	f10_local20.id = f10_arg0 .. "OuterReticle_id"
	local f10_local21 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		right = -f10_local17.defaultOffset,
		width = f10_local17.defaultWidth,
		alpha = 1
	} )
	f10_local21.id = f10_arg0 .. "CenterLineLeft_id"
	f10_local21:registerAnimationState( "zoomed", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		right = -f10_local17.zoomedOffset,
		width = f10_local17.zoomedWidth,
		height = SCORESTREAK_HUD_LINE_HEIGHT,
		alpha = 0.5
	} )
	f10_local21:registerEventHandler( "update_player_ads", f0_local3 )
	local f10_local22 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = f10_local17.defaultOffset,
		width = f10_local17.defaultWidth,
		alpha = 1
	} )
	f10_local22.id = f10_arg0 .. "CenterLineRight_id"
	f10_local22:registerAnimationState( "zoomed", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = f10_local17.zoomedOffset,
		width = f10_local17.zoomedWidth,
		height = SCORESTREAK_HUD_LINE_HEIGHT,
		alpha = 0.5
	} )
	f10_local22:registerEventHandler( "update_player_ads", f0_local3 )
	local f10_local23 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 50,
		width = f10_local9,
		height = f10_local10,
		material = f10_local2
	} )
	f10_local23.id = f10_arg0 .. "ArcTechLeft_id"
	local f10_local24 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = -50,
		width = f10_local9,
		height = f10_local10,
		material = f10_local2,
		zRot = 180
	} )
	f10_local24.id = f10_arg0 .. "ArcTechRight_id"
	local f10_local25 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 30,
		width = f10_local11,
		height = f10_local12,
		material = f10_local3
	} )
	f10_local25.id = f10_arg0 .. "ArcTickedLeft_id"
	local f10_local26 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = -30,
		width = f10_local11,
		height = f10_local12,
		material = f10_local3,
		zRot = 180
	} )
	f10_local26.id = f10_arg0 .. "ArcTickedRight_id"
	local f10_local27 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		width = f10_local13,
		height = f10_local14,
		material = f10_local4
	} )
	f10_local27.id = f10_arg0 .. "ArcThinLeft_id"
	local f10_local28 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = 0,
		width = f10_local13,
		height = f10_local14,
		material = f10_local4,
		zRot = 180
	} )
	f10_local28.id = f10_arg0 .. "ArcThinRight_id"
	local f10_local29 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -110,
		right = 55,
		width = 180
	} )
	f10_local29.id = f10_arg0 .. "OuterLineTopLeft_id"
	local f10_local30 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 95,
		right = 52,
		width = 50
	} )
	f10_local30.id = f10_arg0 .. "OuterLineBottomLeft_id"
	local f10_local31 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = -110,
		left = -55,
		width = 180
	} )
	f10_local31.id = f10_arg0 .. "OuterLineTopRight_id"
	local f10_local32 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 95,
		left = -52,
		width = 50
	} )
	f10_local32.id = f10_arg0 .. "OuterLineBottomRight_id"
	local f10_local33 = CreateScorestreakDottedLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		right = 23,
		width = 76,
		height = f10_local15
	}, true, 3, true, false, true )
	f10_local33.id = f10_arg0 .. "OuterLineDottedLeft_id"
	local f10_local34 = CreateScorestreakDottedLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		left = -23,
		width = 76,
		height = f10_local15
	}, true, 3 )
	f10_local34.id = f10_arg0 .. "OuterLineDottedRight_id"
	local f10_local35 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -125,
		right = 25,
		width = 100,
		height = f10_local16.Height,
		font = f10_local16.Font,
		alignment = LUI.Alignment.Right,
		glow = LUI.GlowState.Orange
	} )
	f10_local35.id = f10_arg0 .. "ScorestreakName_id"
	f10_local35:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f10_local35:setText( Engine.Localize( "@KILLSTREAKS_SENTRY" ) )
	local f10_local36 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = -125,
		left = -25,
		width = 100,
		height = f10_local16.Height,
		font = f10_local16.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange
	} )
	f10_local36.id = f10_arg0 .. "SentryTypeName_id"
	f10_local36:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f10_local36:registerOmnvarHandler( "ui_sentry_ammo_type", f0_local4 )
	f0_local4( f10_local36 )
	self:addElement( f10_local19 )
	self:addElement( f10_local20 )
	self:addElement( f10_local21 )
	self:addElement( f10_local22 )
	self:addElement( f10_local23 )
	self:addElement( f10_local24 )
	self:addElement( f10_local25 )
	self:addElement( f10_local26 )
	self:addElement( f10_local27 )
	self:addElement( f10_local28 )
	self:addElement( f10_local29 )
	self:addElement( f10_local30 )
	self:addElement( f10_local31 )
	self:addElement( f10_local32 )
	self:addElement( f10_local33 )
	self:addElement( f10_local34 )
	self:addElement( f10_local35 )
	self:addElement( f10_local36 )
	return self
end

local f0_local9 = function ( f11_arg0 )
	assert( f11_arg0 )
	local f11_local0 = f0_local0
	local f11_local1 = 127
	local f11_local2 = CoD.TextSettings.TitleFontMedium
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 1,
		hideInKillcam = true
	} )
	self.id = f11_arg0 .. "_id"
	local f11_local4 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f11_local0,
		left = f11_local1,
		right = 0,
		height = f11_local2.Height,
		font = f11_local2.Font,
		alignment = LUI.Alignment.Left,
		glow = LUI.GlowState.Orange
	} )
	f11_local4.id = f11_arg0 .. "Zoom_id"
	f11_local4:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f11_local4:setTextLocalize( "@KILLSTREAKS_SENTRY_ZOOM", true )
	local f11_local5 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f11_local0,
		left = f11_local1,
		right = -f11_local1,
		height = f11_local2.Height,
		font = f11_local2.Font,
		alignment = LUI.Alignment.Center,
		glow = LUI.GlowState.Orange
	} )
	f11_local5.id = f11_arg0 .. "Exit_id"
	f11_local5:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f11_local5:setTextLocalize( "@KILLSTREAKS_EXIT", true )
	local f11_local6 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -f11_local0,
		left = 0,
		right = -f11_local1,
		height = f11_local2.Height,
		font = f11_local2.Font,
		alignment = LUI.Alignment.Right,
		glow = LUI.GlowState.Orange
	} )
	f11_local6.id = f11_arg0 .. "Fire_id"
	f11_local6:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f11_local6:setTextLocalize( "@KILLSTREAKS_SENTRY_FIRE", true )
	self:addElement( f11_local4 )
	self:addElement( f11_local5 )
	self:addElement( f11_local6 )
	return self
end

local f0_local10 = function ( f12_arg0, f12_arg1 )
	assert( f12_arg0 )
	local f12_local0 = RegisterMaterial( "scorestreak_hud_timer_bracket" )
	local f12_local1 = RegisterMaterial( "scorestreak_hud_reticle_dot" )
	local f12_local2 = 550 * RES_CONVERT
	local f12_local3 = 24 * RES_CONVERT
	local f12_local4 = 16 * RES_CONVERT
	local f12_local5 = 16 * RES_CONVERT
	local f12_local6 = 240 * RES_CONVERT
	local f12_local7 = 24 * RES_CONVERT
	local f12_local8 = f12_arg1.leftAligned
	local f12_local9 = f12_arg1.rightAligned
	local f12_local10 = f12_local2 * 0.5 + 20
	local f12_local11 = {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f12_local2,
		height = f12_local3
	}
	if f12_local8 then
		f12_local11.left = -f12_local10
		f12_local11.zRot = -90
	elseif f12_local9 then
		f12_local11.right = f12_local10
		f12_local11.zRot = 90
	end
	local self = LUI.UIElement.new( f12_local11 )
	self.id = f12_arg0
	local f12_local13 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		width = f12_local4,
		height = f12_local5,
		material = f12_local1,
		scale = -0.5
	} )
	local f12_local14 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = f12_local6,
		right = 0,
		height = f12_local3,
		material = f12_local0
	} )
	local f12_local15 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 0,
		right = 0,
		width = f12_local6,
		height = f12_local7,
		material = f12_local0
	} )
	self:addElement( f12_local13 )
	self:addElement( f12_local14 )
	self:addElement( f12_local15 )
	return self
end

local f0_local11 = function ( f13_arg0, f13_arg1 )
	assert( f13_arg0 )
	local f13_local0 = RegisterMaterial( "scorestreak_hud_arrow_sm" )
	local f13_local1 = 28 * RES_CONVERT
	local f13_local2 = 20 * RES_CONVERT
	local f13_local3 = f13_arg1.leftAligned
	local f13_local4 = f13_arg1.rightAligned
	local f13_local5 = f13_local1 * 0.5
	local f13_local6 = {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f13_local1,
		height = f13_local2,
		material = f13_local0
	}
	if f13_local3 then
		f13_local6.left = f13_local5
		f13_local6.zRot = 90
	elseif f13_local4 then
		f13_local6.right = -f13_local5
		f13_local6.zRot = -90
	end
	local self = LUI.UIImage.new( f13_local6 )
	self.id = f13_arg0
	return self
end

local f0_local12 = function ( f14_arg0, f14_arg1 )
	assert( f14_arg0 )
	local f14_local0 = f14_arg1.horizontalOffset or 100
	local f14_local1 = f14_arg1.visibleWidth or 30
	local f14_local2 = f14_arg1.visibleHeight or 340
	local f14_local3 = f14_arg1.leftAligned
	local f14_local4 = f14_arg1.rightAligned
	if not (f14_local3 ~= nil or f14_local4 ~= nil) or not f14_local3 and not f14_local4 then
		f14_local3 = true
	end
	if not (f14_local3 ~= nil or f14_local4 ~= nil) or f14_local3 and f14_local4 then
		f14_local4 = false
	end
	local f14_local5 = {
		topAnchor = false,
		bottomAnchor = false,
		width = f14_local1,
		height = f14_local2,
		alpha = 1,
		hideInKillcam = true
	}
	if f14_local3 then
		f14_local5.leftAnchor = true
		f14_local5.left = f14_local0
	elseif f14_local4 then
		f14_local5.rightAnchor = true
		f14_local5.right = -f14_local0
	end
	local self = LUI.UIElement.new( f14_local5 )
	self.id = f14_arg0
	self:registerEventHandler( "init_overlay", function ( element, event )
		element:dispatchEventToChildren( {
			name = "init_pitch"
		} )
	end )
	local f14_local7 = LUI.MenuBuilder.BuildAddChild( self, {
		type = "ScorestreakHUDPitchIndicator"
	} )
	f14_local7.id = f14_arg0 .. "Indicator_id"
	local f14_local8 = f0_local10( f14_arg0 .. "Brackets_id", {
		leftAligned = f14_local3,
		rightAligned = f14_local4
	} )
	local f14_local9 = f0_local11( f14_arg0 .. "Arrow_id", {
		leftAligned = f14_local3,
		rightAligned = f14_local4
	} )
	self:addElement( f14_local7 )
	self:addElement( f14_local8 )
	self:addElement( f14_local9 )
	return self
end

local f0_local13 = function ( f16_arg0 )
	assert( f16_arg0 )
	local f16_local0 = LUI.MenuBuilder.BuildRegisteredType( "ScorestreakHUDHorizontalTimer", {} )
	f16_local0.id = f16_arg0
	local f16_local1 = -600
	if GameX.IsSplitscreen() then
		f16_local1 = -300
	end
	f16_local0:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		top = f16_local1,
		bottom = 0
	} )
	f16_local0:animateToState( "default", 0 )
	f16_local0:dispatchEventToChildren( {
		name = "scorestreak_timer_set_color",
		color = Colors.s1Hud_red
	} )
	f16_local0:registerEventHandler( "init_overlay", function ( element, event )
		element:dispatchEventToChildren( {
			name = "scorestreak_timer_set_time",
			duration = math.floor( Game.GetOmnvar( "ui_sentry_lifespan" ) ) * 1000,
			isCountingDown = true
		} )
	end )
	return f16_local0
end

LUI.MenuBuilder.registerType( "sentryTurretHudDef", function ()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0
	} )
	self.id = "sentryTurretHudDef_id"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", f0_local1 )
	self:registerEventHandler( "sentry_turrent_hud_refresh", f0_local2 )
	local f18_local1 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDVignette"
	}, {}, self )
	f18_local1.id = "sentryTurretVignette_id"
	local f18_local2 = f0_local13( "sentryTurretHorizontalTimer" )
	local f18_local3 = f0_local8( "sentryTurretReticle" )
	local f18_local4 = f0_local9( "sentryTurretControls" )
	local f18_local5 = f0_local12( "sentryTurretPitchIndicatorLeft", {
		leftAligned = true
	} )
	local f18_local6 = f0_local12( "sentryTurretPitchIndicatorRight", {
		rightAligned = true
	} )
	local f18_local7 = LUI.UITimer.new( 20, {
		name = "sentry_turrent_hud_refresh"
	}, "hud" )
	f18_local7.id = "sentryTurretRefreshTimer_id"
	self:addElement( f18_local1 )
	self:addElement( f18_local2 )
	self:addElement( f18_local5 )
	self:addElement( f18_local6 )
	self:addElement( f18_local3 )
	self:addElement( f18_local4 )
	self:addElement( f18_local7 )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "StreakHudStaticOverlay"
	} )
	return self
end )
LockTable( _M )
