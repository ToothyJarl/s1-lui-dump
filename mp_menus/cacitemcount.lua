LUI.CacItemCount = InheritFrom( LUI.UIElement )
LUI.CacItemCount.build = function ( f1_arg0, f1_arg1 )
	local f1_local0 = LUI.CacItemCount.new()
	f1_local0:Refresh()
	return f1_local0
end

LUI.CacItemCount.new = function ()
	local f2_local0 = CoD.TextSettings.TitleFontSmall
	local f2_local1 = Cac.GetMaxEquippedWeaponCount( LUI.CacLayout.ClassLoc )
	local f2_local2 = 30
	local f2_local3 = 6
	local f2_local4 = 3
	local f2_local5 = f2_local2 * f2_local1 + f2_local4 * (f2_local1 - 1)
	local self = LUI.UIElement.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		left = -f2_local5 / 2,
		width = f2_local5,
		height = f2_local0.Height + f2_local3
	} )
	self:setClass( LUI.CacItemCount )
	local f2_local7 = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = false,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		left = -f2_local5 / 2,
		width = f2_local5,
		height = f2_local0.Height,
		horizontalAlignment = LUI.HorizontalAlignment.Right,
		verticalAlignment = LUI.VerticalAlignment.Top,
		width = f2_local5,
		font = f2_local0.Font,
		color = Colors.white,
		alpha = 1
	} )
	f2_local7:registerAnimationState( "full", {
		color = Colors.s1.text_focused,
		alpha = 1
	} )
	f2_local7:registerAnimationState( "overload", {
		color = Colors.s1.overload_red,
		alpha = 1
	} )
	local f2_local8 = {}
	for f2_local9 = 1, f2_local1, 1 do
		local f2_local12 = LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = (f2_local2 + f2_local4) * (f2_local9 - 1),
			top = f2_local0.Height,
			width = f2_local2,
			height = f2_local3,
			material = RegisterMaterial( "white" ),
			color = Colors.white,
			alpha = 0.35
		} )
		f2_local12:registerAnimationState( "highlighted", {
			color = Colors.s1.text_focused,
			alpha = 1
		} )
		f2_local12:registerAnimationState( "full", {
			color = Colors.s1.text_focused,
			alpha = 1
		} )
		f2_local12:registerAnimationState( "overload", {
			color = Colors.s1.overload_red,
			alpha = 1
		} )
		f2_local8[f2_local9] = f2_local12
	end
	self.count = f2_local7
	self.points = f2_local8
	for f2_local9 = 1, #self.points, 1 do
		self:addElement( self.points[f2_local9] )
	end
	self:addElement( self.count )
	return self
end

LUI.CacItemCount.Refresh = function ( f3_arg0 )
	local f3_local0 = Cac.GetEquippedWeaponCount( LUI.CacLayout.ClassLoc )
	local f3_local1 = Cac.GetMaxEquippedWeaponCount( LUI.CacLayout.ClassLoc )
	f3_arg0.count:setText( tostring( f3_local0 ) .. "/" .. tostring( f3_local1 ) )
	if f3_local0 == f3_local1 then
		f3_arg0.count:animateToState( "full" )
	elseif f3_local1 < f3_local0 then
		f3_arg0.count:animateToState( "overload" )
	else
		f3_arg0.count:animateToState( "default" )
	end
	local f3_local2 = "highlighted"
	if f3_local0 == f3_local1 then
		f3_local2 = "full"
	elseif f3_local1 < f3_local0 then
		f3_local2 = "overload"
	end
	for f3_local3 = 1, f3_local0, 1 do
		if f3_arg0.points[f3_local3] then
			f3_arg0.points[f3_local3]:animateToState( f3_local2 )
		end
	end
	for f3_local3 = f3_local0 + 1, f3_local1, 1 do
		if f3_arg0.points[f3_local3] then
			f3_arg0.points[f3_local3]:animateToState( "default" )
		end
	end
end

LUI.MenuBuilder.registerType( "CacItemCount", LUI.CacItemCount.build )
