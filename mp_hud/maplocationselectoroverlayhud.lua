local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function initMapLocationSelectorHud( f1_arg0, f1_arg1 )
	assert( f1_arg1.value )
	if f1_arg1.value then
		f1_arg0:animateToState( "active", 0 )
	else
		f1_arg0:animateToState( "default", 0 )
	end
end

f0_local0 = function ( f2_arg0, f2_arg1 )
	assert( f2_arg0 )
	if Game.GetOmnvar( "ui_map_location_blocked" ) == 1 then
		f2_arg0:show()
	else
		f2_arg0:hide()
	end
end

f0_local1 = function ()
	local f3_local0 = {
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapMap,
			id = "MapLocationSelectorMap_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapPointers,
			id = "MapLocationSelectorPointers_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapSentries,
			id = "MapLocationSelectorSentries_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapFriends,
			id = "MapLocationSelectorFriends_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapEnemies,
			id = "MapLocationSelectorEnemies_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapPortableRadars,
			id = "MapLocationSelectorPortableRadars_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapTrophySystems,
			id = "MapLocationSelectorTrophySystems_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapScramblers,
			id = "MapLocationSelectorScramblers_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapVehicles,
			id = "MapLocationSelectorVehicles_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapPlanes,
			id = "MapLocationSelectorPlanes_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapPlayer,
			id = "MapLocationSelectorPlayer_id"
		},
		{
			ownerDraw = CoD.Ownerdraw.CGPlayerFullmapLocationSelector,
			id = "MapLocationSelectorLocationSelector_id"
		}
	}
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self.id = "MapLocationSelectorOwnerDrawContainer_id"
	for f3_local2 = 1, #f3_local0, 1 do
		local f3_local5 = {
			topAnchor = true,
			leftAnchor = true,
			bottomAnchor = true,
			rightAnchor = true
		}
		local f3_local6 = f3_local0[f3_local2]
		local f3_local7 = LUI.MenuBuilder.buildItems( {
			type = "UIOwnerdraw"
		}, {
			ownerDraw = f3_local6.ownerDraw
		}, self )
		f3_local7.id = f3_local6.id
		if f3_local6.ownerDraw == CoD.Ownerdraw.CGPlayerFullmapMap then
			f3_local5.alpha = 0.5
		end
		f3_local7:registerAnimationState( "default", f3_local5 )
		f3_local7:animateToState( "default", 0 )
		self:addElement( f3_local7 )
	end
	return self
end

f0_local2 = function ()
	local f4_local0 = {
		material = RegisterMaterial( "scorestreak_hud_dotted_background" ),
		width = 224 * RES_CONVERT,
		height = 64 * RES_CONVERT
	}
	local f4_local1 = {
		material = RegisterMaterial( "scorestreak_hud_warning" ),
		width = 48 * RES_CONVERT,
		height = 48 * RES_CONVERT
	}
	local f4_local2 = CoD.TextSettings.BodyFontBold18
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 100,
		height = 50,
		left = 0,
		right = 0,
		alpha = 0
	} )
	self.id = "MapLocationSelectorMessageContainer_id"
	self:registerOmnvarHandler( "ui_map_location_blocked", f0_local0 )
	local f4_local4 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f4_local0.width,
		height = f4_local0.height,
		material = f4_local0.material,
		color = Colors.red
	} )
	f4_local4.id = "MapLocationSelectorMessageBackground_id"
	local f4_local5 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -22,
		width = f4_local1.width,
		height = f4_local1.height,
		material = f4_local1.material,
		color = Colors.red
	} )
	f4_local5.id = "MapLocationSelectorMessageWarningIcon_id"
	local f4_local6 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = -8,
		height = f4_local2.Height,
		left = 0,
		right = 0,
		font = f4_local2.Font,
		alignment = LUI.Alignment.Center,
		glow = LUI.GlowState.ElementColor,
		color = Colors.red
	} )
	f4_local6.id = "MapLocationSelectorMessageText_id"
	f4_local6:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f4_local6:setText( Engine.Localize( "@KILLSTREAKS_AIRSTRIKE_BLOCKED" ) )
	self:addElement( f4_local4 )
	self:addElement( f4_local5 )
	self:addElement( f4_local6 )
	f0_local0( self )
	return self
end

local f0_local3 = function ()
	local f5_local0 = {
		material = RegisterMaterial( "scorestreak_hud_vertical_line_ticked" ),
		width = 20 * RES_CONVERT,
		height = 832 * RES_CONVERT
	}
	local f5_local1 = {
		material = RegisterMaterial( "scorestreak_hud_doublearrow" ),
		width = 100 * RES_CONVERT,
		height = 80 * RES_CONVERT
	}
	local f5_local2 = {
		material = RegisterMaterial( "scorestreak_hud_timer_bracket" ),
		width = 240 * RES_CONVERT,
		height = 24 * RES_CONVERT
	}
	local f5_local3 = CoD.TextSettings.TitleFontTiny
	local f5_local4 = Scorestreaks.GlowColor.ButtonPrompt
	local f5_local5 = 50
	local f5_local6 = 236
	local f5_local7 = 10
	f5_local3.Width = 16
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = 700,
		height = 560
	} )
	self.id = "MapLocationSelectorCompassContainer_id"
	local f5_local9 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = 0,
		width = f5_local0.width,
		height = f5_local0.height,
		material = f5_local0.material
	} )
	f5_local9.id = "MapLocationSelectorCompassVertLineLeft_id"
	local f5_local10 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = 0,
		width = f5_local0.width,
		height = f5_local0.height,
		material = f5_local0.material
	} )
	f5_local10.id = "MapLocationSelectorCompassVertLineRight_id"
	local f5_local11 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		right = -f5_local7,
		width = f5_local2.width,
		height = f5_local2.height,
		material = f5_local2.material
	} )
	f5_local11.id = "MapLocationSelectorCompassBracketLeft_id"
	local f5_local12 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		left = f5_local2.width + f5_local7,
		right = f5_local7,
		height = f5_local2.height,
		material = f5_local2.material
	} )
	f5_local12.id = "MapLocationSelectorCompassBracketRight_id"
	local f5_local13 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -10,
		width = f5_local1.width,
		height = f5_local1.height,
		material = f5_local1.material,
		zRot = 180,
		scale = -0.45
	} )
	f5_local13.id = "MapLocationSelectorCompassDoubleArrow_id"
	local f5_local14 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		bottom = 0,
		width = f5_local3.Width,
		height = f5_local3.Height,
		font = f5_local3.Font,
		alignment = LUI.Alignment.Center,
		glow = f5_local4
	} )
	f5_local14.id = "MapLocationSelectorCompassTextNorth_id"
	f5_local14:setText( Engine.Localize( "@KILLSTREAKS_STRAFING_RUN_COMPASS_N" ) )
	local f5_local15 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		width = f5_local3.Width,
		height = f5_local3.Height,
		font = f5_local3.Font,
		alignment = LUI.Alignment.Center,
		glow = f5_local4
	} )
	f5_local15.id = "MapLocationSelectorCompassTextSouth_id"
	f5_local15:setText( Engine.Localize( "@KILLSTREAKS_STRAFING_RUN_COMPASS_S" ) )
	local f5_local16 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = f5_local0.width + 4,
		width = f5_local3.Width,
		height = f5_local3.Height,
		font = f5_local3.Font,
		alignment = LUI.Alignment.Center,
		glow = f5_local4
	} )
	f5_local16.id = "MapLocationSelectorCompassTextWest_id"
	f5_local16:setText( Engine.Localize( "@KILLSTREAKS_STRAFING_RUN_COMPASS_W" ) )
	local f5_local17 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		right = -(f5_local0.width + 4),
		width = f5_local3.Width,
		height = f5_local3.Height,
		font = f5_local3.Font,
		alignment = LUI.Alignment.Center,
		glow = f5_local4
	} )
	f5_local17.id = "MapLocationSelectorCompassTextEast_id"
	f5_local17:setText( Engine.Localize( "@KILLSTREAKS_STRAFING_RUN_COMPASS_E" ) )
	local f5_local18 = LUI.UIText.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -200,
		right = -8,
		width = 200,
		height = f5_local3.Height,
		font = f5_local3.Font,
		alignment = LUI.Alignment.Right,
		glow = f5_local4
	} )
	f5_local18.id = "MapLocationSelectorCompassTextStreakName_id"
	f5_local18:setTextStyle( CoD.TextStyle.ForceUpperCase )
	f5_local18:setText( Engine.Localize( "@KILLSTREAKS_STRAFING_RUN" ) )
	local f5_local19 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -f5_local6,
		right = 0,
		width = f5_local5,
		alpha = 0.5
	} )
	f5_local19.id = "MapLocationSelectorCompassLineTopLeft_id"
	local f5_local20 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = -f5_local6,
		left = 0,
		width = f5_local5,
		alpha = 0.5
	} )
	f5_local19.id = "MapLocationSelectorCompassLineTopRight_id"
	local f5_local21 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		bottom = f5_local6,
		right = 0,
		width = f5_local5,
		alpha = 0.5
	} )
	f5_local19.id = "MapLocationSelectorCompassLineBottomLeft_id"
	local f5_local22 = CreateScorestreakLine( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		bottom = f5_local6,
		left = 0,
		width = f5_local5,
		alpha = 0.5
	} )
	f5_local19.id = "MapLocationSelectorCompassLineBottomRight_id"
	self:addElement( f5_local9 )
	self:addElement( f5_local10 )
	self:addElement( f5_local11 )
	self:addElement( f5_local12 )
	self:addElement( f5_local13 )
	self:addElement( f5_local14 )
	self:addElement( f5_local15 )
	self:addElement( f5_local16 )
	self:addElement( f5_local17 )
	self:addElement( f5_local18 )
	self:addElement( f5_local19 )
	self:addElement( f5_local20 )
	self:addElement( f5_local21 )
	self:addElement( f5_local22 )
	return self
end

LUI.MenuBuilder.registerType( "MapLocationSelectorMain", function ()
	local f6_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	local f6_local1 = f6_local0
	f6_local1.alpha = 0
	local f6_local2 = f6_local0
	f6_local2.material = RegisterMaterial( "white" )
	f6_local2.color = Colors.black
	f6_local2.alpha = 0.75
	local self = LUI.UIElement.new( f6_local1 )
	self.id = "MapLocationSelectorMain_id"
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerEventHandler( "init_overlay", initMapLocationSelectorHud )
	local f6_local4 = LUI.UIImage.new( f6_local2 )
	f6_local4.id = "MapLocationSelectorBackground_id"
	local f6_local5 = LUI.MenuBuilder.buildItems( {
		type = "ScorestreakHUDVignette"
	}, {}, self )
	f6_local5.id = "MapLocationSelectorVignette_id"
	local f6_local6 = f0_local1()
	local f6_local7 = f0_local2()
	local f6_local8 = f0_local3()
	self:addElement( f6_local4 )
	self:addElement( f6_local5 )
	self:addElement( f6_local6 )
	self:addElement( f6_local7 )
	self:addElement( f6_local8 )
	if Engine.IsPC() and not Engine.IsGamepadEnabled() then
		local f6_local9, f6_local10, f6_local11, f6_local12 = GameX.GetAdjustedSafeZoneSize()
		local f6_local13 = 15
		local f6_local14 = CoD.TextSettings.TitleFontTiny
		local f6_local15 = LUI.UIText.new( {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			left = f6_local9 + f6_local13,
			right = f6_local11 - f6_local13,
			bottom = f6_local12 - f6_local13,
			height = f6_local14.Height,
			font = f6_local14.Font,
			alignment = LUI.Alignment.Right
		} )
		f6_local15.id = "MapLocationSelectorHelpText_id"
		f6_local15:setText( Engine.Localize( "@PLATFORM_UI_RIGHT_CLICK_DRAG_ROTATE" ) )
		self:addElement( f6_local15 )
	end
	return self
end )
LockTable( _M )
