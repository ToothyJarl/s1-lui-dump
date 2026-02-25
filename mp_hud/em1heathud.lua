local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0 )
	return function ( f2_arg0, f2_arg1 )
		Engine.SetUI3DWindows( f1_arg0, 0, 0, 0.5, 0.5 )
		f2_arg0:setUI3DWindow( f1_arg0 )
	end
	
end

f0_local1 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = -492 * (1 - f3_arg1.value * 0.95)
	local f3_local1 = 1 - f3_arg1.value
	local f3_local2 = 0.7 - f3_arg1.value
	if f3_local2 < 0 then
		f3_local2 = 0
	end
	f3_arg0:registerAnimationState( "hot", {
		red = f3_arg1.value,
		green = f3_local2,
		blue = f3_local1,
		alpha = 0.8,
		rightAnchor = true,
		right = f3_local0,
		leftAnchor = true,
		left = 20
	} )
	f3_arg0:animateToState( "hot", 50, false, false, true )
end

function UpdateEm1Visibility( f4_arg0, f4_arg1 )
	local f4_local0 = CoD.UsingEM1( Game.GetPlayerWeaponName() )
	local f4_local1 = f4_arg0
	local f4_local2 = f4_arg0.animateToState
	local f4_local3
	if f4_local0 then
		f4_local3 = "active"
		if not f4_local3 then
		
		else
			f4_local2( f4_local1, f4_local3 )
		end
	end
	f4_local3 = "default"
end

f0_local2 = function ()
	return {
		type = "UIElement",
		id = "Em1HeatHudMainId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 0,
				left = 0,
				bottom = 0,
				right = 0,
				alpha = 0
			},
			active = {
				alpha = 1
			}
		},
		handlers = {
			menu_create = f0_local0( 1 ),
			weapon_change = UpdateEm1Visibility
		},
		children = {
			{
				type = "Em1FlushBackground"
			},
			{
				type = "Em1HeatBarBorder"
			},
			{
				type = "Em1HeatBar"
			}
		}
	}
end

local f0_local3 = function ()
	return {
		type = "UIImage",
		id = "Em1HeatBarId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 60,
				left = 20,
				bottom = -412,
				right = -492,
				material = RegisterMaterial( "hudcolorbarsimple" ),
				red = 0,
				green = 0.7,
				blue = 1,
				alpha = 0.8
			}
		},
		handlers = {
			omnvar_update = {
				ui_em1_heat = f0_local1
			}
		}
	}
end

local f0_local4 = function ()
	return {
		type = "UIImage",
		id = "Em1HeatBarBorderId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 0,
				left = 0,
				bottom = -450,
				right = 0,
				material = RegisterMaterial( "mtl_em1_heatbar_border" ),
				alpha = 1
			}
		}
	}
end

local f0_local5 = function ()
	return {
		type = "UIImage",
		id = "Em1FlushBackgroundId",
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				bottomAnchor = true,
				rightAnchor = true,
				top = 0,
				left = 0,
				bottom = 0,
				right = 0,
				material = RegisterMaterial( "ui_transparent" ),
				alpha = 1
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "Em1HeatHudMain", f0_local2 )
LUI.MenuBuilder.registerDef( "Em1HeatBar", f0_local3 )
LUI.MenuBuilder.registerDef( "Em1HeatBarBorder", f0_local4 )
LUI.MenuBuilder.registerDef( "Em1FlushBackground", f0_local5 )
LockTable( _M )
