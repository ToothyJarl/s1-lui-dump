local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 80
f0_local1 = {
	regular = 0,
	none = 1,
	heat = 2,
	energy = 3
}
function shouldWeaponShowAmmo( f1_arg0, f1_arg1 )
	if not f1_arg1 then
		f1_arg1 = Game.GetPlayerWeaponName()
	end
	if f1_arg0.current_weaponName ~= f1_arg1 then
		f1_arg0.current_weaponName = f1_arg1
		f1_arg0.current_showAmmo = false
		if f1_arg1 == "none" then
			f1_arg0.current_showAmmo = false
			return false
		end
		local f1_local0 = string.find( f1_arg1, "_" )
		local f1_local1 = string.sub( f1_arg1, 1, f1_local0 - 1 )
		if f1_local1 == "iw5" or f1_local1 == "iw6" or f1_local1 == "s1" then
			f1_local1 = string.sub( f1_arg1, 1, string.find( f1_arg1, "_", f1_local0 + 1 ) - 1 )
		end
		f1_local1 = Cac.GetWeaponNameFromLootName( f1_local1 )
		if string.find( f1_local1, "riotshield" ) then
			f1_arg0.current_showAmmo = false
			return false
		elseif CoD.WeaponListPrimary[f1_local1] ~= nil or CoD.WeaponListSecondary[f1_local1] ~= nil then
			f1_arg0.current_showAmmo = true
			return true
		else
			f1_arg0.current_showAmmo = false
			return false
		end
	else
		return f1_arg0.current_showAmmo
	end
end

function updateAmmoEmptyText( f2_arg0, f2_arg1 )
	assert( f2_arg1 )
	local f2_local0 = f2_arg1.isPrimary or false
	local f2_local1 = f2_arg1.isSecondary or false
	local f2_local2 = f2_arg1.isStock or false
	local f2_local3 = Game.GetPlayerWeaponDisplayName()
	local f2_local4 = Game.GetPlayerWeaponName()
	local f2_local5 = string.find( f2_local4, "akimbo" ) ~= nil
	local f2_local6 = Game.GetPlayerWeaponClass( 1 )
	local f2_local7 = f2_local6 == WeaponClasses.Sniper
	local f2_local8 = f2_local6 == WeaponClasses.Ball
	local f2_local9 = f2_local6 == WeaponClasses.RocketLauncher
	local f2_local10
	if string.find( f2_local4, "rw1" ) == nil and string.find( f2_local4, "dlcgun10loot8" ) == nil then
		f2_local10 = false
	else
		f2_local10 = true
	end
	local f2_local11
	if string.find( f2_local4, "dlcgun4_" ) == nil and string.find( f2_local4, "dlcgun4loot" ) == nil and string.find( f2_local4, "dlcgun5loot6" ) == nil then
		f2_local11 = false
	else
		f2_local11 = true
	end
	local f2_local12 = Game.GetPlayerStockAmmo()
	local f2_local13 = Game.GetPlayerClipAmmo( 1 )
	local f2_local14 = Game.GetPlayerClipAmmo( 2 )
	local f2_local15 = Game.GetPlayerMaxClipAmmo( 1 )
	local f2_local16
	if f2_local7 then
		f2_local16 = f2_local15 * 0.33
		if not f2_local16 then
		
		else
			if f2_local16 == 0 then
				if f2_local8 or f2_local9 or f2_local10 or f2_local11 then
					local f2_local17 = 0
				end
				f2_local16 = f2_local17 or math.max( 3, math.ceil( f2_local15 * 0.33 ) )
			end
			local f2_local18 = Game.IsStockAmmoHidden()
			if f2_local3 ~= "" and f2_local3 ~= "none" then
				local f2_local19 = "default"
				if f2_local2 and f2_local18 then
					f2_local19 = "hidden"
				elseif f2_local2 and f2_local12 == 0 then
					f2_local19 = "depleted"
				elseif f2_local0 and f2_local13 <= f2_local16 then
					f2_local19 = "depleted"
				elseif f2_local1 and f2_local14 <= f2_local16 then
					f2_local19 = "depleted"
				end
				if f2_arg0.currentState ~= f2_local19 then
					f2_arg0:animateToState( f2_local19 )
					f2_arg0.currentState = f2_local19
				end
			end
		end
	end
	f2_local16 = 0
end

function updateAmmoWarningText( f3_arg0, f3_arg1 )
	assert( f3_arg1 )
	local f3_local0 = Game.GetPlayerWeaponName()
	local f3_local1
	if Game.GetOmnvar( ExoBatteryOmnvars.ExoBattery_1.toggle ) ~= true and Game.GetOmnvar( ExoBatteryOmnvars.ExoBattery_0.toggle ) ~= true then
		f3_local1 = false
	else
		f3_local1 = true
	end
	if shouldWeaponShowAmmo( f3_arg0, f3_local0 ) and not f3_local1 and Game.PlayerCanReloadWeapon() then
		local f3_local2 = Game.GetPlayerStockAmmo()
		local f3_local3 = Game.GetPlayerMaxClipAmmo()
		local f3_local4 = Game.GetPlayerClipAmmo( 1 )
		local f3_local5 = Game.GetPlayerClipAmmo( 2 )
		local f3_local6 = 0.33
		local f3_local7 = ""
		local f3_local8 = "default"
		local f3_local9 = "reset"
		local f3_local10 = string.find( f3_local0, "akimbo" ) ~= nil
		if not (f3_local10 ~= false or f3_local4 ~= 0 or f3_local2 ~= 0) or f3_local10 == true and f3_local4 == 0 and f3_local5 == 0 and f3_local2 == 0 then
			f3_local7 = Engine.Localize( "@WEAPON_NO_AMMO_CAPS" )
			f3_local8 = "no_ammo"
			f3_local9 = "warning"
		elseif f3_local4 <= f3_local3 * f3_local6 or f3_local10 and f3_local5 <= f3_local3 * f3_local6 then
			if f3_local2 == 0 then
				f3_local7 = Engine.Localize( "@PLATFORM_LOW_AMMO_NO_RELOAD_CAPS" )
				f3_local8 = "low_ammo"
				f3_local9 = "caution"
			elseif f3_local4 ~= 0 or f3_local10 and f3_local5 ~= 0 then
				f3_local7 = Engine.Localize( "@PLATFORM_RELOAD_CAPS" )
				f3_local8 = "reloading"
				f3_local9 = "warning"
			end
		end
		f3_arg0:show()
		if f3_arg0.current_state ~= f3_local8 then
			f3_arg0.current_state = f3_local8
			f3_arg0:processEvent( {
				name = "update_message_text",
				dispatchChildren = true,
				text = f3_local7
			} )
			f3_arg0:processEvent( {
				name = f3_local9,
				dispatchChildren = true
			} )
		end
	else
		f3_arg0:hide()
	end
end

function addAmmoWatchers( menu, controller )
	local self = LUI.UIElement.new()
	self:setupUIIntWatch( "ClipAmmoLeft" )
	self.id = "clip_ammo_left_watch"
	self:registerEventHandler( "int_watch_alert", controller )
	local f4_local1 = LUI.UIElement.new()
	f4_local1:setupUIIntWatch( "ClipAmmoRight" )
	f4_local1.id = "clip_ammo_right_watch"
	f4_local1:registerEventHandler( "int_watch_alert", controller )
	local f4_local2 = LUI.UIElement.new()
	f4_local2:setupUIIntWatch( "ClipAmmoMax" )
	f4_local2.id = "max_clip_ammo_watch"
	f4_local2:registerEventHandler( "int_watch_alert", controller )
	local f4_local3 = LUI.UIElement.new()
	f4_local3:setupUIIntWatch( "StockAmmo" )
	f4_local3.id = "stock_ammo_watch"
	f4_local3:registerEventHandler( "int_watch_alert", controller )
	menu:addElement( self )
	menu:addElement( f4_local1 )
	menu:addElement( f4_local2 )
	menu:addElement( f4_local3 )
	menu:registerEventHandler( "weapon_change", controller )
end

function updateWeaponStatus( f5_arg0, f5_arg1 )
	local f5_local0 = Game.GetPlayerWeaponName()
	DebugPrint( "UI Current Weapon " .. tostring( f5_local0 ) )
	local f5_local1 = CoD.UsingRippableLaser( f5_local0 )
	local f5_local2 = CoD.UsingEM1( f5_local0 )
	local f5_local3 = CoD.UsingCombatKnife( f5_local0 )
	local f5_local4 = string.find( f5_local0, "riotshield" )
	local f5_local5 = f5_local2 or f5_local3
	local f5_local6 = string.find( f5_local0, "akimbo" ) ~= nil
	local f5_local7 = f0_local1.regular
	if f5_local3 or f5_local4 then
		f5_local7 = f0_local1.none
	elseif f5_local2 then
		f5_local7 = f0_local1.heat
	elseif f5_local1 then
		f5_local7 = f0_local1.energy
	end
	f5_arg0:processEvent( {
		name = "ammo_type",
		ammoType = f5_local7
	} )
	f5_arg0:processEvent( {
		name = "poll_energy"
	} )
	if f5_local6 then
		f5_arg0:processEvent( {
			name = "activate_akimbo"
		} )
	else
		f5_arg0:processEvent( {
			name = "deactivate_akimbo"
		} )
	end
end

function updateAmmoTypeChangeHandler( f6_arg0 )
	return function ( f7_arg0, f7_arg1 )
		if f7_arg1.ammoType == f6_arg0 then
			f7_arg0:animateToState( "default" )
		else
			f7_arg0:animateToState( "hidden" )
		end
	end
	
end

function toggleVisibility( f8_arg0, f8_arg1 )
	if f8_arg1.value == 1 then
		f8_arg0:animateToState( "hide", 0.2 )
	elseif f8_arg1.value == 0 then
		f8_arg0:animateToState( "unhide", 0.2 )
		local f8_local0 = f8_arg0
		local f8_local1 = f8_arg0.processEvent
		local f8_local2 = {}
		local f8_local3 = "playerstate_client_changed"
		f8_local2.dispatchChildren = true
		f8_local2[1] = f8_local3
		f8_local1( f8_local0, f8_local2 )
	end
end

function showDodgeMeter( f9_arg0, f9_arg1 )
	if f9_arg1.value == false then
		f9_arg0:animateToState( "hidden", 0 )
	elseif f9_arg1.value == true then
		f9_arg0:animateToState( "shown", 0 )
	end
end

function noGauge()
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
	self.id = "noGauge"
	return self
end

function heatGauge()
	local f11_local0 = 24
	local f11_local1 = -14
	local f11_local2 = {
		Swatches.HUD.HeatHigh,
		Swatches.HUD.HeatHigh,
		Swatches.HUD.HeatHigh,
		Swatches.HUD.HeatMedium,
		Swatches.HUD.HeatMedium,
		Swatches.HUD.HeatMedium,
		Swatches.HUD.HeatLow,
		Swatches.HUD.HeatLow
	}
	local self = LUI.UIVerticalList.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -5,
		bottom = -5,
		left = 0,
		right = 0,
		alignment = LUI.VerticalAlignment.Bottom,
		spacing = f11_local1,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.id = "heatGauge"
	for f11_local7, f11_local8 in ipairs( f11_local2 ) do
		local f11_local9 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = f11_local0,
			left = -4,
			right = 4,
			alpha = 1 - (f11_local7 - 1) / 10
		} )
		f11_local9:registerAnimationState( "hidden", {
			alpha = 0
		} )
		f11_local9.id = "bar_" .. f11_local7
		local f11_local10 = LUI.UIImage.new( {
			material = RegisterMaterial( "heat_bar" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			color = f11_local8
		} )
		f11_local10:registerAnimationState( "overheat", {
			color = Swatches.HUD.HeatHigh
		} )
		f11_local10:registerAnimationState( "flash", {
			color = Colors.white
		} )
		f11_local9:addElement( f11_local10 )
		local f11_local11 = function ( f12_arg0, f12_arg1 )
			if LUI.clamp( Game.GetOmnvar( "ui_em1_heat" ), 0, 1 ) <= 1 - f11_local7 / #f11_local2 then
				f12_arg0:animateToState( "hidden", 0 )
			else
				f12_arg0:animateToState( "default", 150 )
			end
			if Game.IsWeaponOverheated() then
				if not f12_arg0.overheating then
					local f12_local0 = MBh.AnimateLoop( {
						{
							"flash",
							20
						},
						{
							"overheat",
							250
						}
					} )
					f12_local0( f11_local10, {} )
					f12_arg0.overheating = true
				end
			else
				f11_local10:animateToState( "default" )
				f12_arg0.overheating = false
			end
		end
		
		f11_local9:registerOmnvarHandler( "ui_em1_heat", f11_local11 )
		f11_local11( f11_local9 )
		self:addElement( f11_local9 )
	end
	return self
end

function energyGauge()
	local self = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.HudDigitsFontMedium.Font,
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		top = 12,
		right = 0,
		height = 64,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self.id = "energyGauge"
	self:setText( "100%" )
	self:registerEventHandler( "poll_energy", function ( element, event )
		self:setText( math.floor( 0.5 + LUI.clamp( Game.GetOmnvar( "ui_energy_ammo" ), 0, 1 ) * 100 ) .. "%" )
	end )
	local f13_local1 = LUI.UITimer.new( 80, "poll_energy" )
	f13_local1.id = "timer"
	self:addElement( f13_local1 )
	return self
end

function ammoInfo()
	local f15_local0 = 120
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		width = f15_local0
	} )
	self.id = "ammoInfo"
	local f15_local2 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f15_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	f15_local2:animateToState( "default" )
	f15_local2.id = "background"
	self:addElement( f15_local2 )
	local f15_local3 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		right = 0,
		left = 0,
		top = 0,
		bottom = 0,
		alpha = 1
	} )
	f15_local3.id = "weaponAmmo"
	f15_local3:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f15_local3:registerEventHandler( "ammo_type", updateAmmoTypeChangeHandler( f0_local1.regular ) )
	self:addElement( f15_local3 )
	local f15_local4 = 58
	local f15_local5 = f15_local4 - f15_local4 * 0.7
	local f15_local6 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 5,
		right = 0,
		left = 0,
		height = f15_local4
	} )
	f15_local6:registerAnimationState( "akimbo_on", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 5,
		width = f15_local0 / 2,
		right = 0,
		height = f15_local4 * 0.7
	} )
	f15_local6.id = "rightClipAmmoContainer"
	f15_local6:registerEventHandler( "activate_akimbo", MBh.AnimateToState( "akimbo_on", 100 ) )
	f15_local6:registerEventHandler( "deactivate_akimbo", MBh.AnimateToState( "default", 100 ) )
	f15_local3:addElement( f15_local6 )
	local f15_local7 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -8,
		bottom = 8,
		right = -8,
		left = 8,
		alpha = 0.25,
		color = Swatches.HUD.PrimaryFontColor,
		material = RegisterMaterial( "s1_9slice_glow" )
	} )
	f15_local7:setup9SliceImage()
	f15_local7:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f15_local6:addElement( f15_local7 )
	f15_local6:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -5,
		bottom = f15_local5,
		right = 0,
		left = 0,
		alpha = 0.15,
		color = {
			r = 0.15,
			g = 0.15,
			b = 0.15
		},
		material = RegisterMaterial( "white" )
	} ) )
	local f15_local8 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.HudDigitsFontMedium.Font,
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		right = 0,
		left = 0,
		color = Swatches.HUD.PrimaryFontColor
	} )
	f15_local8:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f15_local8:setupUIBindText( "ClipAmmoRight" )
	f15_local6:addElement( f15_local8 )
	local f15_local9 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 5,
		right = 0,
		left = 0,
		height = f15_local4,
		alpha = 0
	} )
	f15_local9:registerAnimationState( "akimbo_on", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 5,
		width = f15_local0 / 2,
		left = 0,
		height = f15_local4 * 0.7,
		alpha = 1
	} )
	f15_local9.id = "leftClipAmmoContainer"
	f15_local9:registerEventHandler( "activate_akimbo", MBh.AnimateToState( "akimbo_on", 100 ) )
	f15_local9:registerEventHandler( "deactivate_akimbo", MBh.AnimateToState( "default", 100 ) )
	f15_local3:addElement( f15_local9 )
	local f15_local10 = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -8,
		bottom = 8,
		right = -8,
		left = 8,
		alpha = 0.25,
		color = Swatches.HUD.PrimaryFontColor,
		material = RegisterMaterial( "s1_9slice_glow" )
	} )
	f15_local10:setup9SliceImage()
	f15_local10:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f15_local9:addElement( f15_local10 )
	f15_local9:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -5,
		bottom = f15_local5,
		right = 0,
		left = 0,
		alpha = 0.15,
		color = {
			r = 0.15,
			g = 0.15,
			b = 0.15
		},
		material = RegisterMaterial( "white" )
	} ) )
	local f15_local11 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.HudDigitsFontBig.Font,
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		right = 0,
		left = 0,
		color = Swatches.HUD.PrimaryFontColor
	} )
	f15_local11:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f15_local11:setupUIBindText( "ClipAmmoLeft" )
	f15_local9:addElement( f15_local11 )
	local f15_local12 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontSmall.Font,
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = 0,
		left = 0,
		right = 0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		color = Swatches.HUD.SecondaryFontColor,
		alpha = 1
	} )
	f15_local12:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f15_local12:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f15_local12:setupUIBindText( "StockAmmo" )
	f15_local12.id = "stockAmmoText_id"
	f15_local3:addElement( f15_local12 )
	addAmmoWatchers( self, function ( f16_arg0, f16_arg1 )
		updateAmmoEmptyText( f15_local8, {
			isPrimary = true
		} )
		updateAmmoEmptyText( f15_local7, {
			isPrimary = true
		} )
		updateAmmoEmptyText( f15_local11, {
			isSecondary = true
		} )
		updateAmmoEmptyText( f15_local10, {
			isSecondary = true
		} )
		updateAmmoEmptyText( f15_local12, {
			isStock = true
		} )
	end )
	local f15_local13 = noGauge()
	self:addElement( f15_local13 )
	f15_local13:registerEventHandler( "ammo_type", updateAmmoTypeChangeHandler( f0_local1.none ) )
	local f15_local14 = heatGauge()
	self:addElement( f15_local14 )
	f15_local14:registerEventHandler( "ammo_type", updateAmmoTypeChangeHandler( f0_local1.heat ) )
	local f15_local15 = energyGauge()
	self:addElement( f15_local15 )
	f15_local15:registerEventHandler( "ammo_type", updateAmmoTypeChangeHandler( f0_local1.energy ) )
	self:registerEventHandler( "weapon_change", updateWeaponStatus )
	self:registerEventHandler( "playerstate_client_changed", updateWeaponStatus )
	updateWeaponStatus( self, {} )
	return self
end

function dodgeMeter()
	local self = LUI.UIElement.new( {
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
	self.id = "dodgeMeterId"
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerAnimationState( "shown", {
		alpha = 1
	} )
	self:registerOmnvarHandler( "ui_dodge_meter_toggle", showDodgeMeter )
	local f17_local1 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = -6,
		bottom = -3,
		left = -50,
		right = 50,
		material = RegisterMaterial( "hudcolorbarsimple" ),
		red = 1,
		green = 1,
		blue = 1,
		alpha = 0.15
	} )
	f17_local1.id = "dodgeMeterBarId"
	self:addElement( f17_local1 )
	local f17_local2 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = -9,
		bottom = 0,
		left = -50,
		right = -2,
		material = RegisterMaterial( "hudcolorbarsimple" ),
		red = 1,
		green = 1,
		blue = 1,
		alpha = 0.3
	} )
	f17_local2.id = "dodgeMeterBracket0Id"
	f17_local2:registerAnimationState( "faded", {
		alpha = 0.07
	} )
	f17_local2:registerAnimationState( "bright", {
		alpha = 0.2
	} )
	self:addElement( f17_local2 )
	local f17_local3 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = -9,
		bottom = 0,
		left = 2,
		right = 50,
		material = RegisterMaterial( "hudcolorbarsimple" ),
		red = 1,
		green = 1,
		blue = 1,
		alpha = 0.3
	} )
	f17_local3.id = "dodgeMeterBracket1Id"
	f17_local3:registerAnimationState( "faded", {
		alpha = 0.07
	} )
	f17_local3:registerAnimationState( "bright", {
		alpha = 0.2
	} )
	self:addElement( f17_local3 )
	local f17_local4 = LUI.UITimer.new( 50, "poll_dodge_energy" )
	f17_local4.id = "dodgeMeterTimerId"
	self:addElement( f17_local4 )
	self:registerEventHandler( "poll_dodge_energy", function ( element, event )
		local f18_local0 = element:getChildById( "dodgeMeterBarId" )
		local f18_local1 = element:getChildById( "dodgeMeterBracket0Id" )
		local f18_local2 = element:getChildById( "dodgeMeterBracket1Id" )
		local f18_local3 = Game.GetPlayerDodgeCurrentMeter()
		local f18_local4 = Game.GetPlayerDodgeMaxMeter()
		if f18_local4 <= 0 or f18_local4 == nil then
			f18_local4 = 1
		end
		if f18_local3 == nil then
			f18_local3 = 0
		end
		f18_local0:registerAnimationState( "dodge_nrg", {
			rightAnchor = false,
			right = f18_local3 / f18_local4 * 100 - 50,
			leftAnchor = false,
			left = -50
		} )
		f18_local0:animateToState( "dodge_nrg", 50, false, false, true )
		if f18_local3 < 50000 then
			f18_local1:animateToState( "faded", 100, false, false, true )
			f18_local2:animateToState( "faded", 100, false, false, true )
		elseif f18_local3 < 100000 then
			f18_local1:animateToState( "bright", 100, false, false, true )
			f18_local2:animateToState( "faded", 100, false, false, true )
		else
			f18_local1:animateToState( "bright", 100, false, false, true )
			f18_local2:animateToState( "bright", 100, false, false, true )
		end
	end )
	return self
end

function weaponInfo()
	local f19_local0 = {
		[0] = "LUA_MP_COMMON_FIRE_RATE_AUTO"
	}
	local f19_local1 = "LUA_MP_COMMON_FIRE_RATE_SINGLE"
	local f19_local2 = "LUA_MP_COMMON_FIRE_RATE_BURST"
	local self = "LUA_MP_COMMON_FIRE_RATE_BURST"
	local f19_local4 = "LUA_MP_COMMON_FIRE_RATE_BURST"
	local f19_local5 = "LUA_MP_COMMON_FIRE_RATE_DOUBLE"
	f19_local0[1] = f19_local1
	f19_local0[2] = f19_local2
	f19_local0[3] = self
	f19_local0[4] = f19_local4
	f19_local0[5] = f19_local5
	f19_local1 = 4000
	f19_local2 = 500
	self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = true,
		top = 0,
		bottom = -f0_local0,
		width = 400,
		right = 0
	} )
	self.id = "weaponInfo"
	f19_local4 = function ( f20_arg0, f20_arg1 )
		local f20_local0 = Game.GetPlayerWeaponName()
		local f20_local1 = f20_arg1 and f20_arg1.display_name
		if not f20_local1 then
			f20_local1 = Game.GetPlayerWeaponDisplayName()
		end
		local f20_local2 = nil
		if f20_local0 and shouldWeaponShowAmmo( {}, f20_local0 ) then
			local f20_local3 = Game.GetPlayerWeaponPrimaryFireType()
			assert( f19_local0[f20_local3] )
			f20_local2 = f19_local0[f20_local3]
		end
		if f20_local1 and f20_local2 then
			f20_local1 = f20_local1 .. " ?? " .. Engine.Localize( f20_local2 )
		end
		f20_arg0.tooltip = nil
		local f20_local3
		if Game.AnyUnderbarrelWeaponEquipped() and f20_arg0.prevName == f20_local1 then
			f20_local3 = false
		else
			f20_local3 = true
		end
		if Game.IsWeaponAltModeUsable() > 0 then
			if not (not f20_local0 or not CoD.UsingXMG( f20_local0 )) or not Game.AnyUnderbarrelWeaponEquipped() then
				f20_arg0.tooltip = Engine.Localize( "LUA_MP_COMMON_TOGGLE_LOCKDOWN" )
			elseif not (not f20_local0 or not CoD.UsingDLCGun2( f20_local0 )) or not Game.AnyUnderbarrelWeaponEquipped() then
				f20_arg0.tooltip = Engine.Localize( "LUA_MP_COMMON_TOGGLE_DLCGUN2" )
			elseif Game.AnyUnderbarrelWeaponEquipped() then
				f20_arg0.tooltip = Engine.Localize( "LUA_MP_COMMON_TOGGLE_UGL" )
			end
		end
		f20_arg0.prevName = f20_local1
		local f20_local4 = 0
		local f20_local5 = Game.GetPlayerWeaponBaseName()
		if f20_local5 then
			local f20_local6 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Ref, Cac.StripMPSuffix( f20_local5 ), StatsTable.Cols.GUID )
			if f20_local6 and #f20_local6 > 0 and f20_local6 ~= "0x0000000" then
				f20_local4 = Cac.GetLootRarity( f20_local6 )
			end
		end
		local f20_local6 = Colors.white
		if f20_local4 then
			local f20_local7 = Cac.RarityData[f20_local4 + 1]
			if f20_local7 and f20_local7.TextColor then
				f20_local6 = f20_local7.TextColor
			end
		end
		f20_arg0:setRGB( f20_local6.r, f20_local6.g, f20_local6.b )
		if f20_local1 then
			f20_arg0:setText( f20_local1 )
			if f20_arg0.tooltip then
				if f20_local3 then
					local f20_local8 = MBh.AnimateSequence( {
						{
							"default",
							0
						},
						{
							"default",
							f19_local1
						},
						{
							"tooltip",
							0
						}
					} )
					f20_local8( f20_arg0, {} )
				else
					f20_arg0:animateToState( "tooltip" )
				end
			elseif MLG.IsMLGSpectator() then
				f20_arg0:animateToState( "default" )
			else
				local f20_local8 = MBh.AnimateSequence( {
					{
						"default",
						0
					},
					{
						"default",
						f19_local1
					},
					{
						"hidden",
						f19_local2
					}
				} )
				f20_local8( f20_arg0, {} )
			end
		else
			f20_arg0:animateToState( "hidden", f19_local2 )
		end
	end
	
	f19_local5 = LUI.UIText.new( {
		topAnchor = false,
		rightAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		bottom = -2,
		right = 0,
		left = 0,
		height = CoD.TextSettings.TitleFontTiny.Height,
		font = CoD.TextSettings.TitleFontTiny.Font,
		alignment = LUI.Alignment.Right,
		alpha = 1
	} )
	f19_local5:registerAnimationState( "tooltip", {
		alpha = 1
	} )
	f19_local5:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f19_local5.id = "weaponInfoWeaponName"
	f19_local5:registerEventHandler( "weapon_change", f19_local4 )
	f19_local5:registerEventHandler( "playerstate_client_changed", f19_local4 )
	f19_local5:registerEventHandler( LUI.FormatAnimStateFinishEvent( "tooltip" ), function ( element, event )
		if element.tooltip then
			element:setText( element.tooltip )
		end
	end )
	self:addElement( f19_local5 )
	f19_local4( f19_local5 )
	return self
end

function grenadeInfo( f22_arg0, f22_arg1 )
	local f22_local0 = 60
	local f22_local1 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur", {
		darker = true
	} )
	f22_local1:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = f22_local0
	} )
	f22_local1:animateToState( "default" )
	local self = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 5,
		height = 48,
		left = -22.5,
		width = 45,
		color = Swatches.HUD.ActiveState
	} )
	self.id = "grenadeIcon"
	self:setupUIBindImage( f22_arg0 )
	self:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f22_local1:addElement( self )
	local f22_local3 = LUI.UIText.new( {
		alignment = LUI.Alignment.Center,
		font = CoD.TextSettings.TitleFontTiny.Font,
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		bottom = -2,
		right = 0,
		height = CoD.TextSettings.TitleFontTiny.Height
	} )
	f22_local3.id = "grenadeText"
	f22_local1:addElement( f22_local3 )
	local f22_local4 = LUI.UIElement.new()
	f22_local4:setupUIIntWatch( f22_arg1 )
	f22_local4.id = "lethalGrenadeAmmoWatch_id"
	f22_local4:registerEventHandler( "int_watch_alert", function ( element, event )
		if event.oldValue > 0 ~= event.newValue > 0 then
			if event.newValue > 0 then
				self:animateToState( "default", 100 )
			else
				self:animateToState( "depleted", 100 )
			end
		end
		f22_local3:setText( "x" .. event.newValue )
	end )
	f22_local1:addElement( f22_local4 )
	return f22_local1
end

function exoAbilityInfo( f24_arg0, f24_arg1 )
	local f24_local0 = 60
	local f24_local1 = Game.PlayerHasPerk( "specialty_extended_battery" )
	local f24_local2 = function ()
		local f25_local0 = Game.GetOmnvar( f24_arg1.level )
		local f25_local1 = Game.GetOmnvar( f24_arg1.total )
		if f25_local1 == 0 then
			f25_local1 = 1
		end
		return f25_local0 / f25_local1
	end
	
	local f24_local3 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur", {
		darker = true
	} )
	f24_local3:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		bottom = 0,
		left = 0,
		right = f24_local0
	} )
	f24_local3:animateToState( "default" )
	local self = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 5,
		height = 48,
		left = -22.5,
		width = 45,
		color = Swatches.HUD.ActiveState
	} )
	self.id = "abilityIcon"
	self:setupUIBindImage( f24_arg0 )
	self:registerAnimationState( "depleted", {
		color = Swatches.HUD.InactiveState
	} )
	f24_local3:addElement( self )
	local f24_local5 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		bottom = -2,
		height = 21,
		left = -21,
		right = 21
	} )
	f24_local5.id = "battery"
	f24_local3:addElement( f24_local5 )
	local f24_local6 = LUI.UIImage.new( {
		material = RegisterMaterial( "battery_frame" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0.35
	} )
	f24_local6.id = "batteryBG"
	f24_local5:addElement( f24_local6 )
	local f24_local7 = LUI.UIHorizontalList.new
	local f24_local8 = {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 5,
		right = -4
	}
	local f24_local9
	if f24_local1 then
		f24_local9 = 0.67
		if not f24_local9 then
		
		else
			f24_local8.spacing = f24_local9
			f24_local7 = f24_local7( f24_local8 )
			f24_local7.id = "ticks"
			f24_local5:addElement( f24_local7 )
			f24_local1 = false
			if f24_local1 then
				f24_local8 = 10
				if not f24_local8 then
				
				else
					f24_local9 = nil
					for f24_local10 = 1, f24_local8, 1 do
						local f24_local13 = f24_local10
						local f24_local14 = "battery_cell"
						if f24_local13 == 1 then
							f24_local14 = "battery_cell_left"
						elseif f24_local13 == f24_local8 then
							f24_local14 = "battery_cell_right"
						end
						if f24_local1 then
							f24_local14 = f24_local14 .. "_extended"
							f24_local9 = 2.67
						else
							f24_local9 = 32 / f24_local8
						end
						local f24_local15 = LUI.UIImage.new( {
							material = RegisterMaterial( f24_local14 ),
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = true,
							rightAnchor = false,
							top = -5,
							bottom = 5,
							left = 0,
							right = f24_local9,
							alpha = 1
						} )
						f24_local15:registerAnimationState( "hidden", {
							alpha = 0
						} )
						f24_local15.id = "tick_" .. f24_local13
						f24_local7:addElement( f24_local15 )
						local f24_local16 = function ( f26_arg0 )
							local f26_local0 = (f24_local13 - 0.5) / f24_local8 <= f24_local2()
							local f26_local1 = f26_arg0
							local f26_local2 = f26_arg0.animateToState
							local f26_local3
							if f26_local0 then
								f26_local3 = "default"
								if not f26_local3 then
								
								else
									f26_local2( f26_local1, f26_local3 )
								end
							end
							f26_local3 = "hidden"
						end
						
						f24_local16( f24_local15 )
						f24_local15:registerEventHandler( "playerstate_client_changed", f24_local16 )
						f24_local15:registerOmnvarHandler( "ui_current_round", f24_local16 )
						f24_local15:registerOmnvarHandler( f24_arg1.level, function ( f27_arg0, f27_arg1 )
							f24_local16( f27_arg0 )
						end )
					end
					return f24_local3
				end
			end
			f24_local8 = 5
		end
	end
	f24_local9 = 0
end

function weaponInfoHudDef()
	local f28_local0 = -1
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
	self.id = "baseWeaponInfoHud"
	local f28_local2 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		yRot = -15,
		xRot = -15,
		z = -50
	} )
	f28_local2.id = "weaponInfoHud"
	f28_local2:registerOmnvarHandler( "horde_hide_drone_hud", toggleVisibility )
	f28_local2:registerAnimationState( "unhide", {
		alpha = 1
	} )
	f28_local2:registerAnimationState( "hide", {
		alpha = 0
	} )
	f28_local2:setUseMotion( true )
	self:addElement( f28_local2 )
	f28_local2:addElement( weaponInfo() )
	local f28_local3 = LUI.UIHorizontalList.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		height = f0_local0,
		bottom = 0,
		left = 0,
		right = 0,
		alignment = LUI.HorizontalAlignment.Right,
		spacing = f28_local0
	} )
	f28_local3.id = "hlist"
	f28_local2:addElement( f28_local3 )
	local f28_local4 = ammoInfo()
	f28_local4:setPriority( 0 )
	f28_local3:addElement( f28_local4 )
	local f28_local5 = function ()
		local f29_local0 = Game.GetPlayerFragWeapon() ~= "none"
		local f29_local1 = Game.GetPlayerSmokeWeapon() ~= "none"
		local f29_local2 = Game.GetPlayerSmokeWeapon() == "s1_tactical_insertion_device_mp"
		local f29_local3 = Game.PlayerHasPerk( "specialty_wildcard_duallethals" )
		local f29_local4 = Game.PlayerHasPerk( "specialty_wildcard_dualtacticals" )
		local f29_local5 = f29_local4 and f29_local0
		if f29_local5 and not f28_local3.extraExoInfo then
			local extraExoInfo = exoAbilityInfo( "FragMaterial", ExoBatteryOmnvars.ExoBattery_1 )
			extraExoInfo.id = "exoInfo_2"
			extraExoInfo:setPriority( 2 )
			f28_local3:addElement( extraExoInfo )
			f28_local3.extraExoInfo = extraExoInfo
			
		elseif f28_local3.extraExoInfo and not f29_local5 then
			f28_local3.extraExoInfo:close()
			f28_local3.extraExoInfo = nil
		end
		local f29_local7 = f29_local1
		local extraExoInfo
		if not f29_local3 then
			extraExoInfo = not f29_local2
		else
			extraExoInfo = false
		end
		if extraExoInfo and not f28_local3.exoInfo then
			local exoInfo = exoAbilityInfo( "FlashMaterial", ExoBatteryOmnvars.ExoBattery_0 )
			exoInfo.id = "exoInfo_1"
			exoInfo:setPriority( 4 )
			f28_local3:addElement( exoInfo )
			f28_local3.exoInfo = exoInfo
			
		elseif f28_local3.exoInfo and not extraExoInfo then
			f28_local3.exoInfo:close()
			f28_local3.exoInfo = nil
		end
		local exoInfo = f29_local0 and not f29_local4
		if exoInfo and not f28_local3.grenadeInfo then
			local grenadeInfo = grenadeInfo( "FragMaterial", "LethalCount" )
			grenadeInfo.id = "grenadeInfo_1"
			grenadeInfo:setPriority( 2 )
			f28_local3:addElement( grenadeInfo )
			f28_local3.grenadeInfo = grenadeInfo
			
		elseif f28_local3.grenadeInfo and not exoInfo then
			f28_local3.grenadeInfo:close()
			f28_local3.grenadeInfo = nil
		end
		if not f29_local2 then
			local f29_local10 = f29_local3
		end
		local grenadeInfo = f29_local10 and f29_local1
		if grenadeInfo and not f28_local3.extraGrenadeInfo then
			local extraGrenadeInfo = grenadeInfo( "FlashMaterial", "TacticalCount" )
			extraGrenadeInfo.id = "grenadeInfo_2"
			extraGrenadeInfo:setPriority( 4 )
			f28_local3:addElement( extraGrenadeInfo )
			f28_local3.extraGrenadeInfo = extraGrenadeInfo
			
		elseif f28_local3.extraGrenadeInfo and not grenadeInfo then
			f28_local3.extraGrenadeInfo:close()
			f28_local3.extraGrenadeInfo = nil
		end
		local extraGrenadeInfo = 0
		local f29_local12
		if f29_local5 then
			f29_local12 = 1
			if not f29_local12 then
			
			else
				extraGrenadeInfo = extraGrenadeInfo + f29_local12
				if grenadeInfo then
					f29_local12 = 1
					if not f29_local12 then
					
					else
						extraGrenadeInfo = extraGrenadeInfo + f29_local12
						if extraExoInfo then
							f29_local12 = 1
							if not f29_local12 then
							
							else
								extraGrenadeInfo = extraGrenadeInfo + f29_local12
								if exoInfo then
									f29_local12 = 1
									if not f29_local12 then
									
									else
										extraGrenadeInfo = extraGrenadeInfo + f29_local12
										if extraGrenadeInfo == 0 then
											f28_local3.spacer1:animateToState( "hidden" )
											f28_local3.spacer2:animateToState( "hidden" )
										elseif extraGrenadeInfo == 1 then
											f28_local3.spacer1:animateToState( "default" )
											f28_local3.spacer2:animateToState( "hidden" )
										else
											f28_local3.spacer1:animateToState( "default" )
											f28_local3.spacer2:animateToState( "default" )
										end
									end
								end
								f29_local12 = 0
							end
						end
						f29_local12 = 0
					end
				end
				f29_local12 = 0
			end
		end
		f29_local12 = 0
	end
	
	f28_local3.spacer1 = HUDSpacer( true )
	f28_local3.spacer1.id = "spacer1"
	f28_local3.spacer1:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f28_local3.spacer1:setPriority( 1 )
	f28_local3:addElement( f28_local3.spacer1 )
	f28_local3.spacer2 = HUDSpacer( true )
	f28_local3.spacer2.id = "spacer2"
	f28_local3.spacer2:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f28_local3.spacer2:setPriority( 3 )
	f28_local3:addElement( f28_local3.spacer2 )
	local f28_local6 = LUI.UITimer.new( 100, "refresh_grenade_config" )
	f28_local6.id = "grenadeConfigTimer"
	f28_local2:addElement( f28_local6 )
	f28_local2:registerEventHandler( "refresh_grenade_config", f28_local5 )
	f28_local2:registerEventHandler( "playerstate_client_changed", f28_local5 )
	f28_local5()
	if not Engine.InFrontend() and not Engine.IsSurvivalMode() then
		local f28_local7 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0
		} )
		f28_local7.id = "lootInfoContainer_id"
		f28_local7:addElement( lootGrantedHudDef() )
		self:addElement( f28_local7 )
	end
	if not Engine.InFrontend() then
		local f28_local7 = LUI.MenuBuilder.buildItems( {
			type = "killstreakInfoHudDef"
		}, {} )
		f28_local7:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			height = 0,
			bottom = -f0_local0 - 20,
			left = 0,
			right = 0
		} )
		f28_local7:animateToState( "default" )
		f28_local2:addElement( f28_local7 )
	end
	return self
end

function showLootNotification( f30_arg0, f30_arg1 )
	local f30_local0 = f30_arg1.lootEventType
	if f30_local0 == 0 or f30_local0 == 2 and not Engine.Inventory_IsItemLootRoll( f30_arg1.itemGUID ) then
		f30_arg0:animateToState( "hidden", 0 )
	else
		Engine.PlaySound( "mp_supply_drop_notify" )
		f30_arg0:processEvent( {
			name = "partial_refresh"
		} )
	end
end

function lootGrantedHud_menuCreate( f31_arg0, f31_arg1 )
	f31_arg0.childRecord.lootGrantedHud:animateToState( "hidden", 0 )
end

function lootGrantedHudDef()
	local self = LUI.UIElement.new()
	self.id = "lootGrantedHudContainer"
	self:registerAnimationState( "default", {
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
	self:animateToState( "default", 0 )
	local f32_local1 = LUI.MenuBuilder.buildItems( {
		type = "SimpleLootCard"
	}, {
		weaponIconDisplayed = "Always"
	}, self )
	f32_local1.id = "lootGrantedHud"
	f32_local1:registerEventHandler( "loot", showLootNotification )
	self:addElement( f32_local1 )
	lootGrantedHud_menuCreate( self )
	return self
end

function lowAmmoWarningHudDef()
	local f33_local0
	if Engine.UsingSplitscreenUpscaling() then
		f33_local0 = -270
		if not f33_local0 then
		
		else
			local f33_local1 = 32
			local self = LUI.UIElement.new( {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				bottom = f33_local0,
				width = 400,
				height = 32
			} )
			self.id = "lowAmmoWarningHud"
			local f33_local3 = LUI.UIImage.new( {
				width = 128,
				height = f33_local1,
				material = RegisterMaterial( "s1_dotted_background" ),
				alpha = 0
			} )
			f33_local3.id = "lowAmmoWarningBackground_id"
			f33_local3:registerAnimationState( "warning", {
				color = Swatches.HUD.Warning,
				alpha = 1
			} )
			f33_local3:registerAnimationState( "caution", {
				color = Swatches.HUD.Caution,
				alpha = 1
			} )
			f33_local3:registerEventHandler( "warning", MBh.AnimateToState( "warning", 100 ) )
			f33_local3:registerEventHandler( "caution", MBh.AnimateToState( "caution", 100 ) )
			f33_local3:registerEventHandler( "reset", MBh.AnimateToState( "default", 100 ) )
			local f33_local4 = LUI.UIText.new( {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 3,
				left = 0,
				right = 0,
				height = CoD.TextSettings.HudMessageFont.Height,
				font = CoD.TextSettings.TitleFontLarge.Font,
				alignment = LUI.Alignment.Center,
				color = Swatches.HUD.Normal,
				alpha = 0
			} )
			f33_local4.id = "lowAmmoWarningMessageText_id"
			f33_local4:setText( "" )
			f33_local4:registerAnimationState( "warning", {
				color = Swatches.HUD.Warning,
				alpha = 1
			} )
			f33_local4:registerAnimationState( "caution", {
				color = Swatches.HUD.Caution,
				alpha = 1
			} )
			f33_local4:registerAnimationState( "caution_off", {
				color = Swatches.HUD.Caution,
				alpha = 0
			} )
			f33_local4:registerEventHandler( "warning", MBh.AnimateToState( "warning", 100 ) )
			f33_local4:registerEventHandler( "caution", MBh.AnimateToState( "caution", 100 ) )
			f33_local4:registerEventHandler( "reset", MBh.AnimateToState( "default", 100 ) )
			f33_local4:registerEventHandler( "flash_low_ammo", MBh.AnimateLoop( {
				{
					"caution",
					500
				},
				{
					"caution_off",
					0
				}
			} ) )
			f33_local4:registerEventHandler( "update_message_text", function ( element, event )
				assert( event )
				element:setText( event.text )
			end )
			local f33_local5 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur", {
				darker = true
			} )
			f33_local5.id = "messageBlur_id"
			f33_local5:registerAnimationState( "default", {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				height = f33_local1,
				left = 140,
				right = -140,
				alpha = 0
			} )
			f33_local5:registerAnimationState( "warning", {
				alpha = 1
			} )
			f33_local5:registerEventHandler( "warning", MBh.AnimateToState( "warning", 100 ) )
			f33_local5:registerEventHandler( "caution", MBh.AnimateToState( "warning", 100 ) )
			f33_local5:registerEventHandler( "reset", MBh.AnimateToState( "default", 100 ) )
			f33_local5:animateToState( "default" )
			local f33_local6 = LUI.UIImage.new( {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = -12,
				bottom = 12,
				left = 130,
				right = -130,
				alpha = 0,
				color = Swatches.HUD.Normal,
				material = RegisterMaterial( "s1_9slice_glow" )
			} )
			f33_local6:setup9SliceImage()
			f33_local6:registerAnimationState( "warning", {
				color = Swatches.HUD.Warning,
				alpha = 0.15
			} )
			f33_local6:registerAnimationState( "caution", {
				color = Swatches.HUD.Caution,
				alpha = 0.15
			} )
			f33_local6:registerAnimationState( "caution_off", {
				color = Swatches.HUD.Caution,
				alpha = 0
			} )
			f33_local6:registerEventHandler( "warning", MBh.AnimateToState( "warning", 100 ) )
			f33_local6:registerEventHandler( "caution", MBh.AnimateToState( "caution", 100 ) )
			f33_local6:registerEventHandler( "reset", MBh.AnimateToState( "default", 100 ) )
			f33_local6:registerEventHandler( "flash_low_ammo", MBh.AnimateLoop( {
				{
					"caution",
					500
				},
				{
					"caution_off",
					0
				}
			} ) )
			local f33_local7 = function ( f35_arg0, f35_arg1 )
				updateAmmoWarningText( self, {} )
			end
			
			f33_local7()
			addAmmoWatchers( self, f33_local7 )
			self:registerOmnvarHandler( ExoBatteryOmnvars.ExoBattery_0.toggle, updateAmmoWarningText )
			self:registerOmnvarHandler( ExoBatteryOmnvars.ExoBattery_1.toggle, updateAmmoWarningText )
			self:addElement( f33_local5 )
			self:addElement( f33_local3 )
			self:addElement( f33_local4 )
			self:addElement( f33_local6 )
			return self
		end
	end
	f33_local0 = -210
end

LUI.MenuBuilder.registerType( "weaponInfoHudDef", weaponInfoHudDef )
LUI.MenuBuilder.registerType( "lowAmmoWarningHudDef", lowAmmoWarningHudDef )
LUI.MenuBuilder.registerType( "lootGrantedHudDef", lootGrantedHudDef )
LockTable( _M )
