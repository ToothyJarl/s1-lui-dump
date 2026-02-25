local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
defaultWidth = 300
c = 0.67
height = 50 * c
backgroundCapWidth = 25 * c
completionTimeAnticipation = 200
trackMargin = backgroundCapWidth
trackHeight = 8 * c
trackCapWidth = trackHeight
trackFillHeight = 4 * c
fillMargin = 5
fillHeight = 40 * c
fillCapWidth = 19 * c
borderMargin = 6
borderSegmentScalar = 0.9
borderSegmentHeight = 2 * c
borderSegmentFadeDuration = 250
openingDuration = 150
foldingDuration = 150
postFoldingWaitDuration = 500
fadeDuration = 150
function progressBarBackground( f1_arg0 )
	local f1_local0 = f1_arg0 - 2 * backgroundCapWidth
	local self = LUI.UIHorizontalList.new( {
		alignment = LUI.HorizontalAlignment.Center,
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0.5
	} )
	self.id = "progressBarBackground"
	local f1_local2 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_bg_left_cap" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = backgroundCapWidth
	} )
	f1_local2.id = "leftCap"
	self:addElement( f1_local2 )
	local f1_local3 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0.1 * f1_local0,
		color = Colors.black
	} )
	f1_local3:registerAnimationState( "full", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = f1_local0
	} )
	f1_local3:registerAnimationState( "folded", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	f1_local3.id = "middle"
	self:addElement( f1_local3 )
	local f1_local4 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_bg_right_cap" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = backgroundCapWidth
	} )
	f1_local4.id = "rightCap"
	self:addElement( f1_local4 )
	self.unfold = function ( f2_arg0 )
		f1_local3:animateToState( "full", openingDuration, true, true )
	end
	
	self.fold = function ( f3_arg0 )
		f1_local3:animateToState( "folded", foldingDuration, true, true )
	end
	
	return self
end

function progressBarTrack( f4_arg0 )
	local f4_local0 = f4_arg0 - 2 * (trackMargin + trackCapWidth)
	local self = LUI.UIHorizontalList.new( {
		alignment = LUI.HorizontalAlignment.Center,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = trackMargin,
		right = -trackMargin,
		top = -trackHeight / 2,
		bottom = trackHeight / 2
	} )
	self.id = "progressBarTrack"
	local f4_local2 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_length_left_cap" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = trackCapWidth
	} )
	f4_local2.id = "leftCap"
	self:addElement( f4_local2 )
	local f4_local3 = LUI.UIImage.new( {
		material = RegisterMaterial( "white" ),
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -trackFillHeight / 2,
		bottom = trackFillHeight / 2,
		left = 0,
		right = 0.2 * f4_local0
	} )
	f4_local3:registerAnimationState( "full", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -trackFillHeight / 2,
		bottom = trackFillHeight / 2,
		left = 0,
		right = f4_local0
	} )
	f4_local3:registerAnimationState( "folded", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -trackFillHeight / 2,
		bottom = trackFillHeight / 2,
		left = 0,
		right = 0
	} )
	f4_local3.id = "middle"
	self:addElement( f4_local3 )
	local f4_local4 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_length_right_cap" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = trackCapWidth
	} )
	f4_local4.id = "rightCap"
	self:addElement( f4_local4 )
	self.unfold = function ( f5_arg0 )
		f4_local3:animateToState( "full", openingDuration, true, true )
	end
	
	self.fold = function ( f6_arg0 )
		f4_local3:animateToState( "folded", foldingDuration, true, true )
	end
	
	return self
end

function progressBarFill( f7_arg0 )
	local f7_local0 = f7_arg0 - 2 * (fillMargin + fillCapWidth)
	local self = LUI.UIHorizontalList.new( {
		alignment = LUI.HorizontalAlignment.Left,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = fillMargin,
		right = -fillMargin,
		top = -fillHeight / 2,
		bottom = fillHeight / 2
	} )
	self:registerAnimationState( "folded", {
		alignment = LUI.HorizontalAlignment.Center
	} )
	self.id = "progressBarFill"
	local f7_local2 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_fill_left_cap" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = fillCapWidth
	} )
	f7_local2.id = "leftCap"
	self:addElement( f7_local2 )
	local f7_local3 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_fill_mid" ),
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -fillHeight / 2,
		bottom = fillHeight / 2,
		left = 0,
		right = 0
	} )
	f7_local3.id = "middle"
	f7_local3:registerAnimationState( "full", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -fillHeight / 2,
		bottom = fillHeight / 2,
		left = 0,
		right = f7_local0
	} )
	self:addElement( f7_local3 )
	local f7_local4 = LUI.UIImage.new( {
		material = RegisterMaterial( "progress_bar_fill_right_cap" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = fillCapWidth
	} )
	f7_local4.id = "rightCap"
	self:addElement( f7_local4 )
	self.completeIn = function ( f8_arg0, f8_arg1, f8_arg2 )
		f8_arg0:animateToState( "default" )
		f7_local3:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			top = -fillHeight / 2,
			bottom = fillHeight / 2,
			left = 0,
			right = LUI.clamp( f8_arg2, 0, 1 ) * f7_local0
		} )
		f7_local3:animateToState( "default" )
		f7_local3:animateToState( "full", f8_arg1 )
	end
	
	self.fold = function ( f9_arg0 )
		f9_arg0:animateToState( "folded", foldingDuration, true, true )
		f7_local3:animateToState( "default", foldingDuration, true, true )
	end
	
	return self
end

function progressBarBorder( f10_arg0 )
	local f10_local0 = {
		"progress_bar_border_left",
		"white",
		"white",
		"progress_bar_border_right"
	}
	local self = LUI.UIHorizontalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = borderMargin,
		bottom = -borderMargin,
		left = 0,
		right = 0,
		alignment = LUI.HorizontalAlignment.Center,
		spacing = 1,
		alpha = 1
	} )
	self:registerAnimationState( "folded", {
		alpha = 0
	} )
	self.id = "progressBarBorder"
	self.segments = {}
	for f10_local5, f10_local6 in ipairs( f10_local0 ) do
		local f10_local7 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			top = 0,
			bottom = 0,
			left = 0,
			right = borderSegmentScalar * f10_arg0 / #f10_local0,
			alpha = 1
		} )
		f10_local7:registerAnimationState( "inactive", {
			alpha = 0.35
		} )
		f10_local7.id = "segment_" .. f10_local5
		local f10_local8 = LUI.UIImage.new( {
			material = RegisterMaterial( f10_local6 ),
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			height = borderSegmentHeight,
			left = 0,
			right = 0
		} )
		f10_local8.id = "borderTop"
		f10_local7:addElement( f10_local8 )
		local f10_local9 = LUI.UIImage.new( {
			material = RegisterMaterial( f10_local6 ),
			bottomAnchor = true,
			topAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			bottom = 0,
			top = -borderSegmentHeight,
			left = 0,
			right = 0
		} )
		f10_local9.id = "borderBottom"
		f10_local7:addElement( f10_local9 )
		local f10_local10 = MBh.AnimateSequence( {
			{
				"default",
				f10_local5 * 80
			},
			{
				"inactive",
				200,
				true,
				true
			}
		} )
		f10_local10( f10_local7, {} )
		self.segments[f10_local5] = f10_local7
		self:addElement( f10_local7 )
	end
	self.refreshBorders = function ( f11_arg0, f11_arg1 )
		for f11_local3, f11_local4 in ipairs( f11_arg0.segments ) do
			local f11_local5 = f11_local3 / #f11_arg0.segments <= f11_arg1
			if f11_local5 then
				if not f11_local4.active then
					f11_local4:animateToState( "default", borderSegmentFadeDuration )
				end
			elseif f11_local4.active then
				f11_local4:animateToState( "inactive", borderSegmentFadeDuration )
			end
			f11_local4.active = f11_local5
		end
	end
	
	f10_local2 = LUI.UITimer.new( 100, "border_update" )
	f10_local2.id = "borderTimer"
	self:addElement( f10_local2 )
	self:registerEventHandler( "border_update", function ( element, event )
		if element.startTime and element.endTime then
			local f12_local0 = borderSegmentFadeDuration
			if not Engine.InFrontend() then
				f12_local0 = f12_local0 + Game.GetTime()
			end
			element:refreshBorders( (f12_local0 - element.startTime) / (element.endTime - element.startTime) )
		end
	end )
	self.unfold = function ( f13_arg0 )
		f13_arg0:animateToState( "default", openingDuration, true, true )
	end
	
	self.fold = function ( f14_arg0 )
		f14_arg0:animateToState( "folded", foldingDuration, true, true )
	end
	
	self.completeIn = function ( f15_arg0, f15_arg1, f15_arg2 )
		local f15_local0 = 0
		if not Engine.InFrontend() then
			f15_local0 = Game.GetTime()
		end
		f15_arg0.endTime = f15_local0 + f15_arg1 * (1 - f15_arg2)
		f15_arg0.startTime = f15_local0 - f15_arg1 * f15_arg2
		f15_arg0:refreshBorders( f15_arg2 )
	end
	
	return self
end

function progressBar( f16_arg0, f16_arg1 )
	if not f16_arg1 then
		f16_arg1 = {}
	end
	local f16_local0 = f16_arg1.width or defaultWidth
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self.id = "progressBar"
	local f16_local2 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 0,
		height = height,
		left = -f16_local0 / 2,
		width = f16_local0,
		alpha = 1
	} )
	f16_local2:registerAnimationState( "folded", {} )
	f16_local2:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f16_local2.id = "progressBarInner"
	self:addElement( f16_local2 )
	local f16_local3 = progressBarBackground( f16_local0 )
	f16_local2:addElement( f16_local3 )
	local f16_local4 = progressBarTrack( f16_local0 )
	f16_local2:addElement( f16_local4 )
	local f16_local5 = progressBarFill( f16_local0 )
	f16_local2:addElement( f16_local5 )
	local f16_local6 = progressBarBorder( f16_local0 )
	f16_local2:addElement( f16_local6 )
	self.completeIn = function ( f17_arg0, f17_arg1, f17_arg2 )
		f17_arg1 = f17_arg1 - completionTimeAnticipation
		f16_local4:unfold()
		f16_local3:unfold()
		f16_local6:unfold()
		f16_local2.folding = false
		f16_local2:animateToState( "default", 0 )
		f17_arg1 = math.max( 0, f17_arg1 )
		if not f17_arg2 then
			f17_arg2 = 0
		end
		f16_local5:completeIn( f17_arg1, f17_arg2 )
		f16_local6:completeIn( f17_arg1, f17_arg2 )
	end
	
	self.fold = function ( f18_arg0 )
		f16_local3:fold()
		f16_local4:fold()
		f16_local5:fold()
		f16_local6:fold()
		f16_local2.folding = true
		f16_local2:registerEventHandler( LUI.FormatAnimStateFinishEvent( "hidden" ), function ( element, event )
			if element.folding then
				self:dispatchEventToParent( {
					name = "folded"
				} )
			end
		end )
		local f18_local0 = MBh.AnimateSequence( {
			{
				"folded",
				foldingDuration
			},
			{
				"folded",
				postFoldingWaitDuration
			},
			{
				"hidden",
				fadeDuration
			}
		} )
		f18_local0( f16_local2, {} )
	end
	
	return self
end

LUI.MenuBuilder.registerType( "progressBar", progressBar )
LockTable( _M )
