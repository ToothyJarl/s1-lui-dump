local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 250
f0_local1 = 250
f0_local2 = 250
local f0_local3 = 1000
local f0_local4 = 750
local f0_local5 = 250
local f0_local6 = function ( f1_arg0, f1_arg1 )
	if f1_arg0.current_state ~= "active" then
		f1_arg0:animateToState( "active", f0_local0 )
		f1_arg0.current_state = "active"
	end
end

local f0_local7 = function ( f2_arg0, f2_arg1 )
	if f2_arg0.current_state ~= "default" then
		f2_arg0:animateToState( "default", 0 )
		f2_arg0.current_state = "default"
	end
end

local f0_local8 = function ( f3_arg0, f3_arg1 )
	if Game.PlayerHasPerk( "specialty_moreminimap" ) or Engine.GetDvarString( "ui_gametype" ) == "horde" then
		f3_arg0:processEvent( {
			name = "extend"
		} )
	else
		f3_arg0:processEvent( {
			name = "contract"
		} )
	end
end

local f0_local9 = function ( f4_arg0, f4_arg1 )
	assert( f4_arg0 )
	if Game.GetOmnvar( "ui_uav_scrambler_on" ) then
		f4_arg0:dispatchEventToChildren( {
			name = "hud_scrambled_on",
			dispatchChildren = true
		} )
	else
		f4_arg0:dispatchEventToChildren( {
			name = "hud_scrambled_off",
			dispatchChildren = true
		} )
	end
end

local f0_local10 = function ( f5_arg0, f5_arg1 )
	assert( f5_arg0 )
	f0_local8( f5_arg0 )
	f0_local9( f5_arg0 )
end

local f0_local11 = function ( f6_arg0, f6_arg1 )
	local f6_local0 = f6_arg1.name
	local f6_local1 = "default"
	if f6_local0 == "hud_nosignal_on" then
		f6_local1 = "nosignal"
	elseif f6_local0 == "hud_scrambled_on" then
		f6_local1 = "scrambled"
	elseif f6_local0 == "hud_nosignal_off" or f6_local0 == "hud_scrambled_off" then
		f6_local1 = "active"
	end
	f6_arg0:animateToState( f6_local1, 0 )
end

LUI.MenuBuilder.registerType( "minimapHudDef", function ()
	local f7_local0 = 136
	local f7_local1 = 150
	local f7_local2 = 270
	local f7_local3 = 16
	local f7_local4 = -5
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = f7_local3,
		left = f7_local4,
		width = f7_local0,
		height = f7_local1,
		yRot = 15,
		xRot = 15,
		z = -50
	} )
	self.id = "minimapHud"
	self:registerAnimationState( "extended", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = f7_local3,
		left = f7_local4,
		width = f7_local2,
		height = f7_local1,
		yRot = 15,
		xRot = 15,
		z = -50
	} )
	self:registerEventHandler( "extend", MBh.AnimateToState( "extended", 0 ) )
	self:registerEventHandler( "contract", MBh.AnimateToState( "default", 0 ) )
	self:registerEventHandler( "playerstate_client_changed", f0_local10 )
	self:registerOmnvarHandler( "ui_minimap_extend_grace_period", f0_local10 )
	self:registerOmnvarHandler( "ui_uav_scrambler_on", f0_local9 )
	self:setUseMotion( true )
	local f7_local6 = LUI.UIElement.new( {} )
	f7_local6:setupUIIntWatch( "PlayerPerkChanged", Game.GetPerkIndexForName( "specialty_moreminimap" ) )
	f7_local6:registerEventHandler( "int_watch_alert", function ( element, event )
		f0_local8( element:getParent(), event )
	end )
	self:addElement( f7_local6 )
	local f7_local7 = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f7_local7.id = "minimapWrapper_id"
	self:addElement( f7_local7 )
	local f7_local8 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
	f7_local8:animateToState( "default" )
	f7_local8.id = "background"
	f7_local7:addElement( f7_local8 )
	local f7_local9 = LUI.MenuBuilder.BuildAddChild
	local f7_local10 = f7_local7
	local f7_local11 = {
		type = "UIMinimap",
		id = "minimap",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				alpha = 0
			},
			active = {
				alpha = 0.5
			},
			nosignal = {
				alpha = 0.05
			},
			scrambled = {
				alpha = 0.15
			}
		}
	}
	local f7_local12 = {
		hud_off = function ( f9_arg0, f9_arg1 )
			f0_local7( f9_arg0, f9_arg1 )
			f9_arg0:dispatchEventToChildren( f9_arg1 )
		end,
		hud_on = function ( f10_arg0, f10_arg1 )
			f10_arg0:dispatchEventToChildren( f10_arg1 )
			local f10_local0 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"active",
					f0_local1
				}
			} )
			f10_local0( f10_arg0 )
		end
	}
	local f7_local13 = MBh.AnimateSequence
	local f7_local14 = {}
	local f7_local15 = {
		"active",
		0
	}
	local f7_local16 = {}
	local f7_local17 = "default"
	local f7_local18 = math.random( 10, 50 )
	f7_local16 = f7_local17
	f7_local17 = {}
	f7_local18 = "active"
	local f7_local19 = math.random( 10, 50 )
	f7_local17 = f7_local18
	f7_local18 = {}
	f7_local19 = "default"
	local f7_local20 = math.random( 10, 50 )
	f7_local18 = f7_local19
	f7_local19 = {}
	f7_local20 = "active"
	local f7_local21 = math.random( 10, 50 )
	f7_local19 = f7_local20
	f7_local20 = {}
	f7_local21 = "default"
	local f7_local22 = math.random( 10, 50 )
	f7_local20 = f7_local21
	f7_local21 = {}
	f7_local22 = "active"
	local f7_local23 = math.random( 10, 50 )
	f7_local21 = f7_local22
	f7_local22 = {}
	f7_local23 = "default"
	local f7_local24 = math.random( 50, 100 )
	f7_local22 = f7_local23
	f7_local23 = {
		"active",
		250
	}
	f7_local14[1] = f7_local15
	f7_local14[2] = f7_local16
	f7_local14[3] = f7_local17
	f7_local14[4] = f7_local18
	f7_local14[5] = f7_local19
	f7_local14[6] = f7_local20
	f7_local14[7] = f7_local21
	f7_local14[8] = f7_local22
	f7_local14[9] = f7_local23
	f7_local12.hud_shake = f7_local13( f7_local14 )
	f7_local12.hud_nosignal_on = f0_local11
	f7_local12.hud_nosignal_off = f0_local11
	f7_local12.hud_scrambled_on = f0_local11
	f7_local12.hud_scrambled_off = f0_local11
	f7_local11.handlers = f7_local12
	f7_local9( f7_local10, f7_local11 )
	LUI.MenuBuilder.BuildAddChild( f7_local7, {
		type = "UIMinimapIcons",
		id = "minimapIcons",
		properties = {
			drawPlayer = true
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				alpha = 0
			},
			active = {
				alpha = 1
			},
			nosignal = {
				alpha = 0.05
			},
			scrambled = {
				alpha = 0
			}
		},
		handlers = {
			hud_off = f0_local7,
			hud_on = function ( f11_arg0, f11_arg1 )
				if not Game.GetOmnvar( "ui_uav_scrambler_on" ) then
					local f11_local0 = MBh.AnimateSequence( {
						{
							"default",
							0
						},
						{
							"default",
							f0_local1
						},
						{
							"active",
							f0_local2
						}
					} )
					f11_local0( f11_arg0 )
				end
			end,
			hud_nosignal_on = f0_local11,
			hud_nosignal_off = f0_local11,
			hud_scrambled_on = f0_local11,
			hud_scrambled_off = f0_local11
		}
	} )
	LUI.MenuBuilder.BuildAddChild( f7_local7, {
		type = "UICompass",
		id = "minimapCompass",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				bottom = -4,
				left = 0,
				right = 0,
				height = 16,
				material = RegisterMaterial( "minimap_tickertape_mp" ),
				alpha = 0
			},
			active = {
				alpha = 1
			},
			nosignal = {
				alpha = 0.05
			},
			scrambled = {
				alpha = 0
			}
		},
		handlers = {
			hud_off = f0_local7,
			hud_on = function ( f12_arg0, f12_arg1 )
				if not Game.GetOmnvar( "ui_uav_scrambler_on" ) then
					local f12_local0 = MBh.AnimateSequence( {
						{
							"default",
							0
						},
						{
							"default",
							f0_local1 + f0_local2
						},
						{
							"active",
							f0_local3,
							true,
							true
						}
					} )
					f12_local0( f12_arg0 )
				end
			end,
			hud_nosignal_on = f0_local11,
			hud_nosignal_off = f0_local11,
			hud_scrambled_on = f0_local11,
			hud_scrambled_off = f0_local11
		}
	} )
	f7_local9 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f7_local9.alpha = 0
	f7_local10 = LUI.UIImage.new( f7_local9 )
	CoD.SetMaterial( f7_local10, RegisterMaterial( "ui_hud_glitch_scrambled" ) )
	f7_local10.id = "minimapScramblerGlitch_id"
	f7_local10:registerAnimationState( "scrambled_on", {
		alpha = 1
	} )
	f7_local10:registerAnimationState( "scrambled_off", {
		alpha = 0
	} )
	f7_local10:registerEventHandler( "hud_scrambled_on", MBh.AnimateToState( "scrambled_on", 0 ) )
	f7_local10:registerEventHandler( "hud_scrambled_off", MBh.AnimateToState( "scrambled_off", 0 ) )
	self:addElement( f7_local10 )
	f0_local10( self, {
		name = "INIT"
	} )
	return self
end )
LockTable( _M )
