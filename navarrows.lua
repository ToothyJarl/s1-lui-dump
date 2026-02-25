LUI.NavArrows = InheritFrom( LUI.UIElement )
LUI.NavArrows.ArrowWidth = 30
LUI.NavArrows.ArrowHeight = LUI.NavArrows.ArrowWidth * 2
LUI.NavArrows.Left = 1
LUI.NavArrows.Right = 2
LUI.NavArrows.Both = 3
function SetArrowVisInternal( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = "hidden"
	if f1_arg2 == 1 then
		if f1_arg1.mouseIsOver then
			local f1_local1 = "mouseOver"
		end
		f1_local0 = f1_local1 or "visible"
	end
	f1_arg0:animateToState( f1_local0 )
	f1_arg1.disabled = f1_arg2 ~= 1
end

LUI.NavArrows.SetVisibility = function ( f2_arg0, f2_arg1, f2_arg2 )
	if f2_arg1 == LUI.NavArrows.Both or f2_arg1 == LUI.NavArrows.Left then
		SetArrowVisInternal( f2_arg0.leftArrow, f2_arg0.leftArrowButton, f2_arg2 )
	end
	if f2_arg1 == LUI.NavArrows.Both or f2_arg1 == LUI.NavArrows.Right then
		SetArrowVisInternal( f2_arg0.rightArrow, f2_arg0.rightArrowButton, f2_arg2 )
	end
end

function MakeArrowInternal( f3_arg0, f3_arg1, f3_arg2, f3_arg3 )
	f3_arg0.material = RegisterMaterial( f3_arg1 )
	f3_arg0.alpha = 1
	f3_arg0.color = Colors.white
	local self = LUI.UIImage.new( f3_arg0 )
	self:registerAnimationState( "visible", f3_arg0 )
	self:registerAnimationState( "mouseOver", {
		alpha = 1,
		color = Colors.s1.text_focused
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:animateToState( "visible" )
	self.id = f3_arg2
	local f3_local1 = LUI.UIButton.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f3_local1.requireFocusType = FocusType.MouseOver
	if f3_arg3 ~= nil then
		f3_local1:registerEventHandler( "button_action", f3_arg3 )
		local f3_local2 = LUI.UIButtonRepeater.new( "leftmouse", "button_action", f3_local1 )
		f3_local2:disable()
		f3_local1:addElement( f3_local2 )
		f3_local1.listenMouseEnterLeave = true
		f3_local1:registerEventHandler( "button_up_mouse", function ( element, event )
			self:animateToState( "visible" )
			f3_local2:disable( event )
		end )
		f3_local1:registerEventHandler( "button_over_mouse", function ( element, event )
			self:animateToState( "mouseOver" )
			f3_local2:enable( event )
		end )
	end
	f3_local1.id = f3_arg2 .. "_button"
	self.arrowButton = f3_local1
	self:addElement( f3_local1 )
	return self
end

LUI.NavArrows.new = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3 )
	if f6_arg2 == nil then
		f6_arg2 = 640
	end
	local f6_local0 = f6_arg3 or CoD.CreateState( -f6_arg2 + DesignGridDims.horz_gutter, 0, f6_arg2 - DesignGridDims.horz_gutter, 0, CoD.AnchorTypes.None )
	f6_local0.alpha = 1
	local self = LUI.UIElement.new( f6_local0 )
	self:registerAnimationState( "visible", f6_local0 )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.id = "nav_arrows_container"
	local f6_local2 = LUI.NavArrows.ArrowHeight / 2
	
	local leftArrowButton = MakeArrowInternal( CoD.CreateState( -LUI.NavArrows.ArrowWidth, -f6_local2, 0, f6_local2, CoD.AnchorTypes.Left ), "widg_btn_arrow_lt", "nav_arrows_left", f6_arg0 )
	self.leftArrow = leftArrowButton
	self:addElement( leftArrowButton )
	self.leftArrowButton = leftArrowButton.arrowButton
	
	local rightArrowButton = MakeArrowInternal( CoD.CreateState( 0, -f6_local2, LUI.NavArrows.ArrowWidth, f6_local2, CoD.AnchorTypes.Right ), "widg_btn_arrow_rt", "nav_arrows_right", f6_arg1 )
	self.rightArrow = rightArrowButton
	self:addElement( rightArrowButton )
	self.rightArrowButton = rightArrowButton.arrowButton
	
	return self
end

LUI.NavBumpers = {}
function MakeBumperInternal( f7_arg0, f7_arg1, f7_arg2, f7_arg3, f7_arg4 )
	local f7_local0 = CoD.AnchorTypes.TopBottomLeft
	local f7_local1 = LUI.Alignment.Left
	local f7_local2 = ButtonMap.button_shoulderl
	if f7_arg2 then
		f7_local0 = CoD.AnchorTypes.TopBottomRight
		f7_local1 = LUI.Alignment.Right
		f7_local2 = ButtonMap.button_shoulderr
	end
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, f7_local0 ) )
	f7_arg0:addElement( self )
	self:registerAnimationState( "enabled", {
		alpha = 1
	} )
	self:registerAnimationState( "disabled", {
		alpha = 0.2
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	local f7_local4 = self
	local f7_local5 = self.animateToState
	local f7_local6
	if f7_arg4 then
		f7_local6 = "hidden"
		if not f7_local6 then
		
		else
			f7_local5( f7_local4, f7_local6, 0 )
			if CoD.UsingController() then
				f7_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
				f7_local5.font = CoD.TextSettings.TitleFontMedium.Font
				f7_local5.alignment = f7_local1
				f7_local4 = LUI.UIText.new( f7_local5 )
				self:addElement( f7_local4 )
				f7_local4:setText( Engine.Localize( f7_local2.string ) )
			else
				f7_local5 = 0.6
				f7_local4 = LUI.NavArrows.ArrowWidth * f7_local5
				f7_local6 = LUI.NavArrows.ArrowHeight * f7_local5
				local f7_local7
				if f7_arg2 then
					f7_local7 = "widg_btn_arrow_rt"
					if not f7_local7 then
					
					else
						local f7_local8 = MakeArrowInternal( {
							topAnchor = false,
							bottomAnchor = true,
							leftAnchor = not f7_arg2,
							rightAnchor = f7_arg2,
							width = f7_local4,
							bottom = 3,
							height = f7_local6
						}, f7_local7, f7_arg1, f7_arg3 )
						self:addElement( f7_local8 )
						self.arrow = f7_local8
					end
				end
				f7_local7 = "widg_btn_arrow_lt"
			end
			return self
		end
	end
	f7_local6 = "enabled"
end

LUI.NavBumpers.SetBumpersEnabled = function ( f8_arg0, f8_arg1, f8_arg2 )
	if f8_arg0.tabLeft.arrow then
		f8_arg0.tabLeft.arrow.arrowButton.disabled = not f8_arg1
	end
	if f8_arg0.tabRight.arrow then
		f8_arg0.tabRight.arrow.arrowButton.disabled = not f8_arg1
	end
end

LUI.NavBumpers.new = function ( f9_arg0, f9_arg1, f9_arg2, f9_arg3 )
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", f9_arg0 )
	self:animateToState( "default" )
	self.tabLeft = MakeBumperInternal( self, "bumper_left", false, f9_arg1, f9_arg3 )
	self.tabRight = MakeBumperInternal( self, "bumper_right", true, f9_arg2, f9_arg3 )
	local f9_local1 = LUI.UIBindButton.new()
	self:addElement( f9_local1 )
	f9_local1:registerEventHandler( "button_shoulderl", f9_arg1 )
	f9_local1:registerEventHandler( "button_shoulderr", f9_arg2 )
	return self
end

