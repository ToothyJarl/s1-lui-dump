local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	assert( f1_arg1 )
	local f1_local0 = Game.GetOmnvar( f1_arg0.properties.omnvars.toggle )
	if f1_local0 then
		f1_arg0:processEvent( {
			name = "active"
		} )
	else
		f1_arg0:processEvent( {
			name = "inactive"
		} )
	end
	local f1_local1
	if f1_arg0.properties.index == 0 then
		f1_local1 = ExoBatteryOmnvars.ExoBattery_1
		if not f1_local1 then
		
		else
			local f1_local2 = Game.GetOmnvar( f1_local1.toggle )
			local f1_local3 = f1_arg0:getParent()
			if f1_local3 ~= nil then
				if f1_local2 and f1_local0 then
					f1_local3:processEvent( {
						name = "offset",
						dispatchChildren = true
					} )
				else
					f1_local3:processEvent( {
						name = "reset",
						dispatchChildren = true
					} )
				end
			end
		end
	end
	f1_local1 = ExoBatteryOmnvars.ExoBattery_0
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = assert
	local f2_local1 = f2_arg0.properties.mask_width
	if f2_local1 then
		f2_local1 = f2_arg0.properties.omnvars
	end
	f2_local0( f2_local1 )
	assert( f2_arg1 )
	f2_local0 = f2_arg1.value
	if not f2_local0 then
		f2_local0 = Game.GetOmnvar( f2_arg0.properties.omnvars.level )
	end
	f2_local1 = Game.GetOmnvar( f2_arg0.properties.omnvars.req )
	local f2_local2 = Game.GetOmnvar( f2_arg0.properties.omnvars.total )
	local f2_local3 = 0
	local f2_local4 = f2_arg0.properties.mask_width * 0.78
	local f2_local5 = f2_arg0.properties.mask_width * 0.23
	local f2_local6 = f2_local4 - f2_local5
	if f2_local2 == 0 then
		f2_local3 = 0
	else
		f2_local3 = math.ceil( f2_local0 / f2_local2 * f2_local6 ) + f2_local5
	end
	f2_arg0:registerAnimationState( "updated", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		width = f2_local3
	} )
	f2_arg0:animateToState( "updated" )
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	f0_local1( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg1.value
	if not f3_local0 then
		f3_local0 = Game.GetOmnvar( f3_arg0.properties.omnvars.level )
	end
	local f3_local1 = Game.GetOmnvar( f3_arg0.properties.omnvars.req )
	local f3_local2 = f3_arg0:getParent()
	if f3_local0 < f3_local1 then
		f3_local2:processEvent( {
			name = "low",
			dispatchChildren = true
		} )
	else
		f3_local2:processEvent( {
			name = "normal",
			dispatchChildren = true
		} )
	end
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	assert( f4_arg1 )
	local f4_local0 = "specialty_ks_null"
	local f4_local1 = Engine.TableLookup( PerkTable.File, PerkTable.Cols.Ref, f4_arg1.value, PerkTable.Cols.Image )
	if f4_local1 ~= "" then
		f4_local0 = f4_local1
	else
		assert( "Exo ability image reference missing from Perks table!" )
	end
	CoD.SetMaterial( f4_arg0, RegisterMaterial( f4_local0 ) )
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = Game.PlayerHasPerk( "specialty_extended_battery" )
	local f5_local1 = "white"
	if f5_arg0.isFrame then
		if f5_local0 then
			local f5_local2 = "hud_battery_border_ext"
		end
		f5_local1 = f5_local2 or "hud_battery_border"
	else
		if f5_local0 then
			local f5_local3 = "hud_battery_bar_ext"
		end
		f5_local1 = f5_local3 or "hud_battery_bar"
	end
	CoD.SetMaterial( f5_arg0, RegisterMaterial( f5_local1 ) )
end

local f0_local5 = function ( f6_arg0 )
	local f6_local0 = assert
	local f6_local1 = f6_arg0
	local f6_local2 = f6_arg0.name
	if f6_local2 then
		f6_local2 = f6_arg0.omnvars
		if f6_local2 then
			f6_local2 = f6_local1 and f6_arg0.index
		end
	end
	f6_local0( f6_local2, "Not all necessary properties for ExoBatteryHudOverlay were specified!" )
	f6_local0 = f6_arg0.name
	f6_local2 = f6_arg0.omnvars
	local f6_local3 = f6_arg0.index
	local f6_local4 = 96
	local f6_local5 = 48
	local f6_local6 = 90
	local f6_local7
	if f6_local3 == 0 then
		f6_local7 = -f6_local6
		if not f6_local7 then
		
		else
			local f6_local8 = GameX.IsSplitscreen()
			local f6_local9
			if f6_local8 then
				f6_local9 = -80
				if not f6_local9 then
				
				else
					local f6_local10
					if f6_local8 then
						f6_local10 = -0.25
						if not f6_local10 then
						
						else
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
							self.id = f6_local0 .. "_id"
							self.properties = f6_arg0
							self:registerAnimationState( "active", {
								alpha = 1
							} )
							self:registerAnimationState( "inactive", {
								alpha = 0
							} )
							self:registerEventHandler( "active", MBh.AnimateToState( "active", 150 ) )
							self:registerEventHandler( "inactive", MBh.AnimateToState( "inactive", 150 ) )
							self:registerOmnvarHandler( f6_local2.toggle, f0_local0 )
							self:registerEventHandler( "playerstate_client_changed", f0_local0 )
							local f6_local12 = LUI.UIElement.new( {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = false,
								bottom = f6_local9,
								width = f6_local4,
								height = f6_local5,
								scale = f6_local10
							} )
							f6_local12.id = f6_local0 .. "_exoBatteryContainer_id"
							f6_local12:registerAnimationState( "offset", {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = false,
								bottom = f6_local9,
								left = f6_local7,
								width = f6_local4,
								height = f6_local5,
								scale = f6_local10
							} )
							f6_local12:registerEventHandler( "offset", MBh.AnimateToState( "offset", 100, true, true ) )
							f6_local12:registerEventHandler( "reset", MBh.AnimateToState( "default", 100, true, true ) )
							local f6_local13 = LUI.UIImage.new( {
								width = 128,
								height = 32,
								material = RegisterMaterial( "s1_dotted_background" ),
								alpha = 1
							} )
							f6_local13.id = f6_local0 .. "_exoBatteryBackground_id"
							f6_local13:registerAnimationState( "normal", {
								color = Swatches.HUD.ActiveState,
								alpha = 1
							} )
							f6_local13:registerAnimationState( "low", {
								color = Swatches.HUD.InactiveState,
								alpha = 1
							} )
							f6_local13:registerEventHandler( "normal", MBh.AnimateToState( "normal", 100 ) )
							f6_local13:registerEventHandler( "low", MBh.AnimateToState( "low", 100 ) )
							local f6_local14 = LUI.UIImage.new( {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 0,
								left = 0,
								right = 0,
								alpha = 1
							} )
							f6_local14.id = f6_local0 .. "_exoBatteryFrame_id"
							f6_local14.isFrame = true
							f6_local14:registerAnimationState( "normal", {
								color = Swatches.HUD.ActiveState,
								alpha = 1
							} )
							f6_local14:registerAnimationState( "low", {
								color = Swatches.HUD.InactiveState,
								alpha = 1
							} )
							f6_local14:registerEventHandler( "normal", MBh.AnimateToState( "normal", 100 ) )
							f6_local14:registerEventHandler( "low", MBh.AnimateToState( "low", 100 ) )
							f6_local14:registerEventHandler( "playerstate_client_changed", f0_local4 )
							local f6_local15 = LUI.UIImage.new( {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = false,
								top = 0,
								bottom = 0,
								left = 0,
								width = f6_local4,
								alpha = 1
							} )
							f6_local15.id = f6_local0 .. "_exoBatteryFill_id"
							f6_local15.isFrame = false
							f6_local15:registerAnimationState( "normal", {
								color = Swatches.HUD.ActiveState,
								alpha = 1
							} )
							f6_local15:registerAnimationState( "low", {
								color = Swatches.HUD.InactiveState,
								alpha = 1
							} )
							f6_local15:registerEventHandler( "normal", MBh.AnimateToState( "normal", 100 ) )
							f6_local15:registerEventHandler( "low", MBh.AnimateToState( "low", 100 ) )
							f6_local15:registerEventHandler( "playerstate_client_changed", f0_local4 )
							local f6_local16 = LUI.UIElement.new( {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = false,
								top = 0,
								bottom = 0,
								left = 0,
								width = 0
							} )
							f6_local16.id = f6_local0 .. "_exoBatteryStencil_id"
							f6_local16.properties = {
								mask_width = f6_local4,
								omnvars = f6_local2
							}
							f6_local16:setUseStencil( true )
							f6_local16:registerOmnvarHandler( f6_local2.level, f0_local2 )
							f6_local16:registerEventHandler( "playerstate_client_changed", f0_local1 )
							local f6_local17 = LUI.UIImage.new( {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = false,
								bottom = 64,
								width = 64,
								height = 64,
								alpha = 0
							} )
							f6_local17.id = f6_local0 .. "_exoIcon_id"
							f6_local17:registerOmnvarHandler( f6_local2.icon, f0_local3 )
							local f6_local18 = LUI.UIElement.new( {} )
							f6_local18.id = f6_local0 .. "_perk_watch_id"
							f6_local18:setupUIIntWatch( "PlayerPerkChanged", Game.GetPerkIndexForName( "specialty_extended_battery" ) )
							f6_local18:registerEventHandler( "int_watch_alert", function ( element, event )
								f0_local4( element.fill, event )
								f0_local4( element.frame, event )
							end )
							f6_local18.fill = f6_local15
							f6_local18.frame = f6_local14
							f6_local12:addElement( f6_local18 )
							f6_local16:addElement( f6_local15 )
							f6_local12:addElement( f6_local13 )
							f6_local12:addElement( f6_local16 )
							f6_local12:addElement( f6_local14 )
							f6_local12:addElement( f6_local17 )
							self:addElement( f6_local12 )
							self:processEvent( {
								name = "playerstate_client_changed",
								dispatchChildren = true
							} )
							return self
						end
					end
					f6_local10 = 0
				end
			end
			f6_local9 = -200
		end
	end
	f6_local7 = f6_local6
end

LUI.MenuBuilder.registerType( "ExoBatteriesContainer", function ()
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
	self.id = "ExoBatteriesContainer_id"
	self:addElement( f0_local5( {
		name = "ExoBatteryHudOverlay0",
		omnvars = ExoBatteryOmnvars.ExoBattery_0,
		index = 0
	} ) )
	self:addElement( f0_local5( {
		name = "ExoBatteryHudOverlay1",
		omnvars = ExoBatteryOmnvars.ExoBattery_1,
		index = 1
	} ) )
	return self
end )
LockTable( _M )
