local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ()
	if Game.InKillCam() then
		if Game.IsCinematicCameraActive() then
			return false
		elseif Game.IsKillCamEntityActive() then
			return false
		end
	elseif Game.IsSpectatorCameraActive() then
		return false
	end
	return true
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	if not f0_local0() then
		f2_arg0:dispatchEventToChildren( {
			name = "assaultDroneOverlayDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "reconDroneOverlayDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "sentryTurretHudDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "orbitalLaserOverlayDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "bigbenSkylightOverlayDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "seoulSwarmOverlayDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "solarBeamOverlayDef_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "WarbirdHudMain_ended"
		} )
		f2_arg0:dispatchEventToChildren( {
			name = "OSPHudMain_ended"
		} )
	end
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg1.killstreak
	if f3_arg0.openOverlays[f3_local0] then
		return 
	elseif not f0_local0() then
		return 
	else
		local f3_local1 = LUI.MenuBuilder.buildItems( {
			type = f3_local0
		}, f3_arg0.properties, f3_arg0 )
		f3_local1:registerEventHandler( f3_local0 .. "_ended", function ( element, event )
			element:close()
			f3_arg0.openOverlays[f3_local0] = false
		end )
		f3_arg0.openOverlays[f3_local0] = true
		f3_arg0:addElement( f3_local1 )
		f3_local1:processEvent( {
			name = "init_overlay",
			omnvar = f3_arg1.omnvar,
			value = f3_arg1.value,
			dispatchChildren = true
		} )
	end
end

local f0_local3 = function ( f5_arg0, f5_arg1 )
	if f5_arg1.value > 0 then
		f5_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f5_arg0,
			killstreak = "predatorMissileOverlayDef",
			omnvar = f5_arg1.omnvar,
			value = f5_arg1.value
		} )
	elseif f5_arg1.value == 0 then
		f5_arg0:dispatchEventToChildren( {
			name = "predatorMissileOverlayDef_ended"
		} )
	end
end

local f0_local4 = function ( f6_arg0, f6_arg1 )
	if f6_arg1.value > 0 then
		f6_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f6_arg0,
			killstreak = "WarbirdHudMain",
			omnvar = f6_arg1.omnvar,
			value = f6_arg1.value
		} )
	elseif f6_arg1.value == 0 then
		f6_arg0:dispatchEventToChildren( {
			name = "WarbirdHudMain_ended"
		} )
	end
end

local f0_local5 = function ( f7_arg0, f7_arg1 )
	if f7_arg1.value > 0 then
		f7_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f7_arg0,
			killstreak = "OSPHudMain",
			omnvar = f7_arg1.omnvar,
			value = f7_arg1.value
		} )
	elseif f7_arg1.value == 0 then
		f7_arg0:dispatchEventToChildren( {
			name = "OSPHudMain_ended"
		} )
	end
end

local f0_local6 = function ( f8_arg0, f8_arg1 )
	if f8_arg1.value == 1 then
		f8_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f8_arg0,
			killstreak = "MapLocationSelectorMain",
			omnvar = f8_arg1.omnvar,
			value = f8_arg1.value
		} )
	elseif f8_arg1.value == 0 then
		f8_arg0:dispatchEventToChildren( {
			name = "MapLocationSelectorMain_ended"
		} )
	end
end

local f0_local7 = function ( f9_arg0, f9_arg1 )
	if f9_arg1.value == true then
		f9_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f9_arg0,
			killstreak = "assaultDroneOverlayDef",
			omnvar = f9_arg1.omnvar,
			value = f9_arg1.value
		} )
	elseif f9_arg1.value == false then
		f9_arg0:dispatchEventToChildren( {
			name = "assaultDroneOverlayDef_ended"
		} )
	end
end

local f0_local8 = function ( f10_arg0, f10_arg1 )
	if f10_arg1.value == true then
		f10_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f10_arg0,
			killstreak = "reconDroneOverlayDef",
			omnvar = f10_arg1.omnvar,
			value = f10_arg1.value
		} )
	elseif f10_arg1.value == false then
		f10_arg0:dispatchEventToChildren( {
			name = "reconDroneOverlayDef_ended"
		} )
	end
end

local f0_local9 = function ( f11_arg0, f11_arg1 )
	if f11_arg1.value == true then
		f11_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f11_arg0,
			killstreak = "sentryTurretHudDef",
			omnvar = f11_arg1.omnvar,
			value = f11_arg1.value
		} )
	elseif f11_arg1.value == false then
		f11_arg0:dispatchEventToChildren( {
			name = "sentryTurretHudDef_ended"
		} )
	end
end

local f0_local10 = function ( f12_arg0, f12_arg1 )
	if f12_arg1.value == true then
		f12_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f12_arg0,
			killstreak = "TramTurretHudMain",
			omnvar = f12_arg1.omnvar,
			value = f12_arg1.value
		} )
	elseif f12_arg1.value == false then
		f12_arg0:dispatchEventToChildren( {
			name = "TramTurretHudMain_ended"
		} )
	end
end

local f0_local11 = function ( f13_arg0, f13_arg1 )
	if f13_arg1.value == true then
		f13_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f13_arg0,
			killstreak = "orbitalLaserOverlayDef",
			omnvar = f13_arg1.omnvar,
			value = f13_arg1.value
		} )
	elseif f13_arg1.value == false then
		f13_arg0:dispatchEventToChildren( {
			name = "orbitalLaserOverlayDef_ended"
		} )
	end
end

local f0_local12 = function ( f14_arg0, f14_arg1 )
	if f14_arg1.value == true then
		f14_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f14_arg0,
			killstreak = "bigbenSkylightOverlayDef",
			omnvar = f14_arg1.omnvar,
			value = f14_arg1.value
		} )
	elseif f14_arg1.value == false then
		f14_arg0:dispatchEventToChildren( {
			name = "bigbenSkylightOverlayDef_ended"
		} )
	end
end

local f0_local13 = function ( f15_arg0, f15_arg1 )
	if f15_arg1.value == true then
		f15_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f15_arg0,
			killstreak = "seoulSwarmOverlayDef",
			omnvar = f15_arg1.omnvar,
			value = f15_arg1.value
		} )
	elseif f15_arg1.value == false then
		f15_arg0:dispatchEventToChildren( {
			name = "seoulSwarmOverlayDef_ended"
		} )
	end
end

local f0_local14 = function ( f16_arg0, f16_arg1 )
	if f16_arg1.value == true then
		f16_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f16_arg0,
			killstreak = "solarBeamOverlayDef",
			omnvar = f16_arg1.omnvar,
			value = f16_arg1.value
		} )
	elseif f16_arg1.value == false then
		f16_arg0:dispatchEventToChildren( {
			name = "solarBeamOverlayDef_ended"
		} )
	end
end

local f0_local15 = function ( f17_arg0, f17_arg1 )
	if f17_arg1.value == true then
		f17_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f17_arg0,
			killstreak = "exoSuitOverlayDef",
			omnvar = f17_arg1.omnvar,
			value = f17_arg1.value
		} )
	elseif f17_arg1.value == false then
		f17_arg0:dispatchEventToChildren( {
			name = "exoSuitOverlayDef_ended"
		} )
	end
end

local f0_local16 = function ( f18_arg0, f18_arg1 )
	if f18_arg1.value == true then
		f18_arg0:dispatchEventToRoot( {
			name = "add_overlay",
			target = f18_arg0,
			killstreak = "DamTurretHudMain",
			omnvar = f18_arg1.omnvar,
			value = f18_arg1.value
		} )
	elseif f18_arg1.value == false then
		f18_arg0:dispatchEventToChildren( {
			name = "DamTurretHudMain_ended"
		} )
	end
end

local f0_local17 = function ( f19_arg0, f19_arg1 )
	local f19_local0 = Engine.GetDvarString( "mapname" )
	local f19_local1 = Game.GetOmnvar( "ui_predator_missile" )
	local f19_local2 = Game.GetOmnvar( "ui_warbird_toggle" )
	local f19_local3 = Game.GetOmnvar( "ui_assaultdrone_toggle" )
	local f19_local4 = Game.GetOmnvar( "ui_recondrone_toggle" )
	local f19_local5 = Game.GetOmnvar( "ui_sentry_toggle" )
	local f19_local6 = Game.GetOmnvar( "ui_detroit_tram_turret" )
	local f19_local7 = Game.GetOmnvar( "ui_orbital_laser" )
	local f19_local8 = Game.GetOmnvar( "ui_exo_suit_enabled" )
	local f19_local9 = Game.GetOmnvar( "ui_solar_beam" )
	local f19_local10 = Game.GetOmnvar( "ui_osp_toggle" )
	local f19_local11 = Game.GetOmnvar( "ui_damturret_toggle" )
	f0_local3( f19_arg0, {
		name = "ui_predator_missile",
		value = f19_local1
	} )
	f0_local4( f19_arg0, {
		name = "ui_warbird_toggle",
		value = f19_local2
	} )
	f0_local7( f19_arg0, {
		name = "ui_assaultdrone_toggle",
		value = f19_local3
	} )
	f0_local8( f19_arg0, {
		name = "ui_recondrone_toggle",
		value = f19_local4
	} )
	f0_local9( f19_arg0, {
		name = "ui_sentry_toggle",
		value = f19_local5
	} )
	f0_local10( f19_arg0, {
		name = "ui_detroit_tram_turret",
		value = f19_local6
	} )
	f0_local11( f19_arg0, {
		name = "ui_orbital_laser",
		value = f19_local7
	} )
	f0_local15( f19_arg0, {
		name = "ui_exo_suit_enabled",
		value = f19_local8
	} )
	f0_local5( f19_arg0, {
		name = "ui_osp_toggle",
		value = f19_local10
	} )
	f0_local16( f19_arg0, {
		name = "ui_damturret_toggle",
		value = f19_local11
	} )
	if f19_local0 == "mp_bigben2" then
		f0_local12( f19_arg0, {
			name = "ui_bigben_skylight",
			value = f19_local9
		} )
	elseif f19_local0 == "mp_seoul2" then
		f0_local13( f19_arg0, {
			name = "ui_seoul_swarm",
			value = f19_local9
		} )
	elseif f19_local0 == "mp_solar" then
		f0_local14( f19_arg0, {
			name = "ui_solar_beam",
			value = f19_local9
		} )
	end
end

local f0_local18 = function ( f20_arg0, f20_arg1 )
	local f20_local0 = f20_arg0:getFirstChild()
	while f20_local0 do
		f20_local0:processEvent( f20_arg1 )
		f20_local0 = f20_local0:getNextSibling()
	end
end

LUI.MenuBuilder.registerType( "overlayHudDef", function ()
	local f21_local0 = Engine.GetDvarString( "mapname" )
	local self = LUI.UIElement.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = 0,
		right = 0
	} )
	self.id = "overlayId"
	self.openOverlays = {}
	local f21_local2 = LUI.MenuBuilder.buildItems( {
		type = "HBRa3SignatureHudMain"
	}, self.properties, self )
	f21_local2:processEvent( {
		name = "init_overlay"
	} )
	self:addElement( f21_local2 )
	local f21_local3 = LUI.MenuBuilder.buildItems( {
		type = "AccuracyGreeble1HudMain"
	}, self.properties, self )
	f21_local3:processEvent( {
		name = "init_overlay"
	} )
	self:addElement( f21_local3 )
	local f21_local4 = LUI.MenuBuilder.buildItems( {
		type = "AccuracyGreeble2HudMain"
	}, self.properties, self )
	f21_local4:processEvent( {
		name = "init_overlay"
	} )
	self:addElement( f21_local4 )
	if f21_local0 == "mp_refraction" then
		local f21_local5 = LUI.MenuBuilder.buildItems( {
			type = "RefractionFinalCountdownMain"
		}, self.properties, self )
		f21_local5:processEvent( {
			name = "init_overlay"
		} )
		self:addElement( f21_local5 )
	end
	self:registerOmnvarHandler( "ui_predator_missile", f0_local3 )
	self:registerOmnvarHandler( "ui_warbird_toggle", f0_local4 )
	self:registerOmnvarHandler( "ui_osp_toggle", f0_local5 )
	self:registerOmnvarHandler( "ui_map_location_selector", f0_local6 )
	self:registerOmnvarHandler( "ui_assaultdrone_toggle", f0_local7 )
	self:registerOmnvarHandler( "ui_recondrone_toggle", f0_local8 )
	self:registerOmnvarHandler( "ui_sentry_toggle", f0_local9 )
	self:registerOmnvarHandler( "ui_detroit_tram_turret", f0_local10 )
	self:registerOmnvarHandler( "ui_orbital_laser", f0_local11 )
	self:registerOmnvarHandler( "ui_exo_suit_enabled", f0_local15 )
	self:registerOmnvarHandler( "ui_damturret_toggle", f0_local16 )
	if f21_local0 == "mp_bigben2" then
		self:registerOmnvarHandler( "ui_solar_beam", f0_local12 )
	elseif f21_local0 == "mp_seoul2" then
		self:registerOmnvarHandler( "ui_solar_beam", f0_local13 )
	elseif f21_local0 == "mp_solar" then
		self:registerOmnvarHandler( "ui_solar_beam", f0_local14 )
	end
	self:registerEventHandler( "add_overlay", f0_local2 )
	self:registerEventHandler( "playerstate_client_changed", f0_local17 )
	self:registerEventHandler( "refresh_controls", f0_local18 )
	self:registerEventHandler( "camera_client_changed", f0_local1 )
	f0_local17( self, {} )
	return self
end )
LockTable( _M )
