LUI.UIBackgroundPanel = InheritFrom( LUI.UIElement )
LUI.UIBackgroundPanel.build = function ( f1_arg0, f1_arg1 )
	return LUI.UIBackgroundPanel.new( nil, f1_arg1 )
end

LUI.UIBackgroundPanel.new = function ( f2_arg0, f2_arg1 )
	if not f2_arg1 then
		f2_arg1 = {}
	end
	if not f2_arg0 then
		f2_arg0 = {}
	end
	if CoD.UseZombiesStyle then
		return LUI.UIBackgroundPanel.zombiesNew( f2_arg0, f2_arg1 )
	elseif Engine.IsCurrentGen() then
		f2_arg0.material = RegisterMaterial( "white_multiply" )
		f2_arg0.red = 0.9
		f2_arg0.green = 0.9
		f2_arg0.blue = 0.9
		f2_arg0.alpha = 1
	else
		if Engine.InFrontend() and Engine.IsMultiplayer() then
			f2_arg0.material = RegisterMaterial( "distort_fe_bkgnd_ui_blur_mip0" )
		else
			f2_arg0.material = RegisterMaterial( "distort_fe_bkgnd_ui_blur" )
		end
		f2_arg0.red = 1
		f2_arg0.green = 1
		f2_arg0.blue = 1
		f2_arg0.alpha = 1
	end
	local self = LUI.UIImage.new( f2_arg0 )
	self:setClass( LUI.UIBackgroundPanel )
	self:setupTiles( 256 )
	local f2_local1 = Engine.InFrontend()
	if f2_local1 then
		f2_local1 = Engine.IsMultiplayer()
	end
	if f2_local1 then
		local f2_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f2_local2.material = RegisterMaterial( "white_depth" )
		f2_local2.red = 1
		f2_local2.green = 1
		f2_local2.blue = 1
		f2_local2.alpha = 0.08
		self:addElement( LUI.UIImage.new( f2_local2 ) )
	else
		local f2_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f2_local2.material = RegisterMaterial( "white_depth" )
		f2_local2.red = 0
		f2_local2.green = 0
		f2_local2.blue = 0
		f2_local2.alpha = 0.35
		local f2_local3 = LUI.UIImage.new( f2_local2 )
		self:addElement( f2_local3 )
		f2_local3:registerAnimationState( "lowlighted", {
			alpha = 0
		} )
		f2_local3:registerEventHandler( "visual_lowlighted", MBh.AnimateToState( "lowlighted" ) )
		f2_local3:registerEventHandler( "visual_unlighted", MBh.AnimateToState( "default" ) )
		local f2_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f2_local4.material = RegisterMaterial( "white_depth" )
		f2_local4.red = 1
		f2_local4.green = 1
		f2_local4.blue = 1
		f2_local4.alpha = 0.08
		self:addElement( LUI.UIImage.new( f2_local4 ) )
	end
	local f2_local2 = true
	if f2_arg1.drawBorder ~= nil then
		f2_local2 = f2_arg1.drawBorder
	end
	if f2_local2 then
		local f2_local3 = f2_arg1.borderAlpha
		if not f2_local3 then
			f2_local3 = 0.65
		end
		local f2_local4 = CoD.CreateState( -1, -1, 1, 1, CoD.AnchorTypes.All )
		f2_local4.alpha = f2_local3
		f2_local4.color = {
			r = f2_local3,
			g = f2_local3,
			b = f2_local3
		}
		f2_local4.material = RegisterMaterial( "s1_9slice_border" )
		local f2_local5 = LUI.UIImage.new( f2_local4 )
		f2_local5:setup9SliceImage()
		self:addElement( f2_local5 )
	end
	return self
end

LUI.UIBackgroundPanel.zombiesNew = function ( menu, controller )
	local self = LUI.UIElement.new( menu )
	self:setClass( LUI.UIBackgroundPanel )
	if not controller.hideInZombies then
		self:addElement( LUI.UIImage.new( {
			material = RegisterMaterial( "white" ),
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0.4,
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			top = CoD.ZombiesSpacing,
			left = CoD.ZombiesSpacing,
			right = -CoD.ZombiesSpacing,
			bottom = -CoD.ZombiesSpacing
		} ) )
	end
	return self
end

LUI.UIBackgroundPanel.id = "LUIBackgroundPanel"
