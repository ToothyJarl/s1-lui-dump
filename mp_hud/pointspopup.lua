local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function flareAnimation()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = -65,
		height = 0,
		left = 25,
		width = 0
	} )
	self.id = "flareAnimation"
	local f1_local1 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		left = -50,
		top = -48,
		width = 100,
		height = 100,
		alpha = 1
	} )
	f1_local1:registerAnimationState( "transparent", {
		alpha = 0.5
	} )
	f1_local1:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f1_local1.id = "flare1Wrapper"
	self:addElement( f1_local1 )
	local f1_local2 = LUI.UIImage.new( {
		material = RegisterMaterial( "score_feed_glow" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		scale = 0
	} )
	f1_local2:registerAnimationState( "expanded", {
		scale = 0.3
	} )
	f1_local2:registerAnimationState( "shrunk", {
		scale = -0.2
	} )
	f1_local2:registerAnimationState( "hidden", {
		scale = -1
	} )
	f1_local2.id = "flare1"
	f1_local1:addElement( f1_local2 )
	local f1_local3 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"transparent",
			300,
			true,
			true
		}
	} )
	local f1_local4 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"expanded",
			150,
			true,
			true
		},
		{
			"shrunk",
			1000,
			true,
			true
		}
	} )
	local f1_local5 = MBh.AnimateSequence( {
		{
			"transparent",
			100
		},
		{
			"default",
			100,
			true,
			true
		},
		{
			"default",
			50
		},
		{
			"hidden",
			100,
			true,
			true
		}
	} )
	local f1_local6 = MBh.AnimateSequence( {
		{
			"shrunk",
			250
		},
		{
			"hidden",
			100,
			true,
			true
		}
	} )
	f1_local1:animateToState( "hidden" )
	f1_local1:registerEventHandler( "open_flare", f1_local3 )
	f1_local1:registerEventHandler( "close_flare", f1_local5 )
	f1_local2:registerEventHandler( "open_flare", f1_local4 )
	f1_local2:registerEventHandler( "close_flare", f1_local6 )
	return self
end

function pointsPopupEvent( f2_arg0 )
	local f2_local0 = 200
	local f2_local1 = CoD.TextSettings.TitleFontBold
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:registerAnimationState( "expanded", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		height = 20,
		left = 0,
		right = 0
	} )
	local f2_local3 = MBh.AnimateSequence( {
		{
			"default",
			f2_local0
		},
		{
			"expanded",
			100
		}
	} )
	f2_local3( self, {} )
	f2_local3 = LUI.UIText.new( {
		alignment = LUI.Alignment.Left,
		font = f2_local1.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = -75,
		right = 0,
		height = 20,
		alpha = 0
	} )
	f2_local3:registerAnimationState( "visible", {
		alpha = 1
	} )
	f2_local3:setText( Engine.Localize( f2_arg0 ) )
	local f2_local4 = MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"default",
			f2_local0
		},
		{
			"visible",
			0
		}
	} )
	f2_local4( f2_local3, {} )
	self:addElement( f2_local3 )
	return self
end

function pointsPopup()
	local f3_local0 = CoD.TextSettings.TitleFontBold
	local self = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 10,
		height = 0,
		left = 20,
		width = 0
	} )
	self.id = "pointsPopup"
	local f3_local2 = function ()
		self.ttl = Game.GetTime() + 1000
		if not self.visible then
			self:processEvent( {
				name = "reset"
			} )
			self:processEvent( {
				name = "open_flare",
				dispatchChildren = true
			} )
		end
		self.visible = true
		if not self.timer then
			self.timer = LUI.UITimer.new( 100, "monitor_ttl" )
			self.timer.id = "timer"
			self:addElement( self.timer )
			self:registerEventHandler( "monitor_ttl", function ( element, event )
				if element.ttl < Game.GetTime() then
					self.timer:close()
					self.timer = nil
					self:processEvent( {
						name = "close_flare",
						dispatchChildren = true
					} )
					self:processEvent( {
						name = "fade"
					} )
					self.visible = false
				end
			end )
		end
	end
	
	self:addElement( flareAnimation() )
	local f3_local3 = LUI.UIText.new( {
		font = f3_local0.Font,
		alignment = LUI.Alignment.Left,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = -75,
		right = 0,
		height = 30,
		alpha = 1
	} )
	f3_local3:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f3_local3.id = "points"
	f3_local3:registerEventHandler( "fade", MBh.AnimateToState( "hidden", 100 ) )
	f3_local3:registerEventHandler( "reset", function ( element, event )
		element:setText( "" )
		element:animateToState( "default" )
	end )
	f3_local3:registerOmnvarHandler( "ui_points_popup", function ( f7_arg0, f7_arg1 )
		if f7_arg1.value > 0 then
			f3_local2()
			f7_arg0:setText( "+" .. f7_arg1.value )
		end
	end )
	self:addElement( f3_local3 )
	local f3_local4 = 0
	local f3_local5 = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 24,
		height = 0,
		left = 0,
		width = 400,
		alpha = 1,
		spacing = 2
	} )
	f3_local5:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f3_local5:registerEventHandler( "fade", MBh.AnimateToState( "hidden", 100 ) )
	f3_local5:registerEventHandler( "reset", function ( element, event )
		element:closeChildren()
		element:animateToState( "default" )
	end )
	f3_local5:registerOmnvarHandler( "ui_points_popup_event", function ( f9_arg0, f9_arg1 )
		local f9_local0 = Engine.TableLookupByRow( XPEventTable.File, f9_arg1.value, XPEventTable.Cols.ScoreCallout )
		if f9_local0 and #f9_local0 > 0 then
			f3_local4 = f3_local4 + 1
			local f9_local1 = pointsPopupEvent( f9_local0 )
			f9_local1:setPriority( -f3_local4 )
			f9_local1.id = "event_" .. f3_local4
			f9_arg0:addElement( f9_local1 )
		end
	end )
	f3_local5.id = "eventsList"
	self:addElement( f3_local5 )
	return self
end

LUI.MenuBuilder.registerType( "pointsPopup", pointsPopup )
LockTable( _M )
