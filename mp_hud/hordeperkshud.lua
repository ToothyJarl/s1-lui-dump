local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	local f1_local0 = 42
	local f1_local1 = 42
	local f1_local2, f1_local3, f1_local4, f1_local5, f1_local6, f1_local7 = nil
	local f1_local8 = Engine.GetLuiRoot()
	if f1_arg1.value > 0 then
		f1_local3 = Engine.TableLookup( HordeMenuTable.File, HordeMenuTable.Cols.Index, f1_arg1.value, HordeMenuTable.Cols.Icon )
		f1_local4 = Engine.TableLookup( HordeMenuTable.File, HordeMenuTable.Cols.Index, f1_arg1.value, HordeMenuTable.Cols.Ref )
		f1_local5 = f1_arg0:getChildById( "horde_hud_perk_container_" .. f1_local4 )
		if f1_local5 then
			f1_local6 = f1_local5:getChildById( "horde_hud_perk_image_bg" .. f1_local4 )
			f1_local7 = f1_local5:getChildById( "horde_hud_perk_image_" .. f1_local4 )
		end
		f1_local2 = RegisterMaterial( f1_local3 )
	elseif f1_arg1.value < 0 then
		f1_local4 = Engine.TableLookup( HordeMenuTable.File, HordeMenuTable.Cols.Ref, f1_arg1.value * -1, HordeMenuTable.Cols.Ref )
		f1_local5 = f1_arg0:getChildById( "horde_hud_perk_container_" .. f1_local4 )
		if f1_local5 then
			f1_local6 = f1_local5:getChildById( "horde_hud_perk_image_bg" .. f1_local4 )
			f1_local7 = f1_local5:getChildById( "horde_hud_perk_image_" .. f1_local4 )
		end
	end
	if f1_arg1.value > 0 and not f1_local7 then
		f1_local8.hordePlayerPerks[#f1_local8.hordePlayerPerks + 1] = f1_local4
		local self = LUI.UIElement.new()
		self.id = "horde_hud_perk_container_" .. f1_local4
		self:registerAnimationState( "default", {
			topAnchor = false,
			leftAnchor = true,
			bottomAnchor = true,
			rightAnchor = false,
			bottom = 0,
			left = 0,
			height = f1_local0,
			width = f1_local1,
			material = f1_local2,
			red = Colors.white.r,
			green = Colors.white.g,
			blue = Colors.white.b,
			alpha = 1
		} )
		self:animateToState( "default", 0 )
		local f1_local10 = LUI.UIImage.new()
		f1_local10.id = "horde_hud_perk_image_bg" .. f1_local4
		f1_local10:registerAnimationState( "default", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			top = -f1_local0 / 2.1,
			left = -f1_local1 / 2.1,
			bottom = f1_local0 / 1.9,
			right = f1_local1 / 1.9,
			material = f1_local2,
			red = Colors.black.r,
			green = Colors.black.g,
			blue = Colors.black.b,
			alpha = 0
		} )
		f1_local10:registerAnimationState( "opening", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			top = -f1_local0 / 1.4,
			left = -f1_local1 / 1.4,
			bottom = f1_local0 / 1.2,
			right = f1_local1 / 1.2,
			material = f1_local2,
			red = Colors.black.r,
			green = Colors.black.g,
			blue = Colors.black.b,
			alpha = 0.1
		} )
		f1_local10:registerAnimationState( "active", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			top = -f1_local0 / 2.1,
			left = -f1_local1 / 2.1,
			bottom = f1_local0 / 1.9,
			right = f1_local1 / 1.9,
			material = f1_local2,
			red = Colors.black.r,
			green = Colors.black.g,
			blue = Colors.black.b,
			alpha = 0.5
		} )
		f1_local10:animateToState( "default", 0 )
		local f1_local11 = LUI.UIImage.new()
		f1_local11.id = "horde_hud_perk_image_" .. f1_local4
		f1_local11:registerAnimationState( "default", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			top = -f1_local0 / 2,
			left = -f1_local1 / 2,
			bottom = f1_local0 / 2,
			right = f1_local1 / 2,
			material = f1_local2,
			red = Colors.white.r,
			green = Colors.white.g,
			blue = Colors.white.b,
			alpha = 0
		} )
		f1_local11:registerAnimationState( "opening", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			top = -f1_local0 / 1.3,
			left = -f1_local1 / 1.3,
			bottom = f1_local0 / 1.3,
			right = f1_local1 / 1.3,
			material = f1_local2,
			red = Colors.white.r,
			green = Colors.white.g,
			blue = Colors.white.b,
			alpha = 0.5
		} )
		f1_local11:registerAnimationState( "active", {
			topAnchor = false,
			leftAnchor = false,
			bottomAnchor = false,
			rightAnchor = false,
			top = -f1_local0 / 2,
			left = -f1_local1 / 2,
			bottom = f1_local0 / 2,
			right = f1_local1 / 2,
			material = f1_local2,
			red = Colors.white.r,
			green = Colors.white.g,
			blue = Colors.white.b,
			alpha = 1
		} )
		f1_local11:animateToState( "default", 0 )
		self:addElement( f1_local10 )
		self:addElement( f1_local11 )
		f1_arg0:addElement( self )
		local f1_local12 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"opening",
				100
			},
			{
				"active",
				50
			}
		} )
		f1_local12( f1_local10 )
		f1_local12 = MBh.AnimateSequence( {
			{
				"default",
				0
			},
			{
				"opening",
				100
			},
			{
				"active",
				50
			}
		} )
		f1_local12( f1_local11 )
	elseif f1_local7 then
		
	else
		f1_local5 = f1_arg0:getFirstChild()
		while f1_local5 ~= nil do
			local self = f1_local5:getNextSibling()
			f1_local5:close()
			f1_local5 = self
		end
	end
end

f0_local1 = function ()
	local self = LUI.UIHorizontalList.new()
	self.id = "horde_hud_perks"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		spacing = 0
	} )
	self:animateToState( "default", 0 )
	self:registerOmnvarHandler( "ui_horde_update_perk", f0_local0 )
	return self
end

LUI.MenuBuilder.registerType( "hordePerksHudDef", function ()
	local f3_local0 = 250
	local f3_local1 = 32
	local f3_local2 = 416
	local f3_local3 = 12
	local f3_local4 = 205
	local self = LUI.UIElement.new()
	self.id = "horde_hud_perks_container"
	self:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -f3_local3,
		left = f3_local3 + f3_local4,
		height = f3_local1,
		width = 0
	} )
	self:registerAnimationState( "active", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -f3_local3,
		left = f3_local3 + f3_local4,
		height = f3_local1,
		width = f3_local2,
		alpha = 1
	} )
	self:registerAnimationState( "hide", {
		alpha = 0
	} )
	self:registerAnimationState( "opening", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = false,
		bottom = -f3_local3,
		left = f3_local3 + f3_local4,
		height = f3_local1,
		width = f3_local2 + 40,
		alpha = 1
	} )
	self:animateToState( "default", 0 )
	self:registerEventHandler( "hud_on", MBh.AnimateSequence( {
		{
			"default",
			0
		},
		{
			"opening",
			f3_local0 / 2
		},
		{
			"active",
			f3_local0 / 2
		}
	} ) )
	self:addElement( f0_local1() )
	self:registerOmnvarHandler( "ui_horde_zombie_hud", function ( f4_arg0, f4_arg1 )
		f4_arg0:animateToState( "hide", 50 )
	end )
	self:registerOmnvarHandler( "ui_exo_suit_enabled", function ( f5_arg0, f5_arg1 )
		if f5_arg1.value == true then
			f5_arg0:animateToState( "hide", 50 )
		else
			f5_arg0:animateToState( "default", 50 )
		end
	end )
	self:registerOmnvarHandler( "ui_hud_static", function ( f6_arg0, f6_arg1 )
		if f6_arg1.value > 0 then
			f6_arg0:animateToState( "hide", 50 )
		elseif f6_arg1.value == 0 then
			f6_arg0:animateToState( "active", 50 )
		end
	end )
	return self
end )
LockTable( _M )
