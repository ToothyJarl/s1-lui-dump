local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0 )
	return function ( f2_arg0, f2_arg1 )
		Engine.SetUI3DWindows( f1_arg0, 0, 0, 0.5, 0.5 )
		f2_arg0:setUI3DWindow( f1_arg0 )
		f2_arg0:setupUIIntWatch( "ShotCountRight" )
		f2_arg0:dispatchEventToChildren( f2_arg1 )
	end
	
end

f0_local1 = function ( f3_arg0, f3_arg1 )
	if f3_arg0.active then
		local f3_local0 = Game.GetPlayerShotCount( 1 )
		local f3_local1 = Game.GetSignatureShotCount( 1 )
		if f3_local0 < f3_local1 then
			f3_arg0:processEvent( {
				name = "off"
			} )
		elseif f3_local0 == f3_local1 + 1 then
			f3_arg0:processEvent( {
				name = "on"
			} )
		end
	end
end

function UpdateHBRa3Visibility( f4_arg0, f4_arg1 )
	f4_arg0.active = CoD.UsingHBRa3( Game.GetPlayerWeaponName() )
	f4_arg0:animateToState( f4_arg0.active and "active" or "default" )
end

f0_local2 = function ()
	return {
		type = "UIImage",
		id = "HBRa3SignatureHudMainId",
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
				alpha = 0
			},
			active = {
				alpha = 1
			}
		},
		handlers = {
			init_overlay = f0_local0( 1 ),
			weapon_change = UpdateHBRa3Visibility,
			int_watch_alert = f0_local1
		},
		children = {
			{
				type = "HBRa3ScreenImage"
			}
		}
	}
end

local f0_local3 = function ()
	return {
		type = "UIImage",
		id = "HBRa3ScreenImageId",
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
				material = RegisterMaterial( "mtl_em1_heatbar_border" ),
				red = 1,
				green = 0,
				blue = 0,
				alpha = 0
			},
			on = {
				alpha = 0.75
			},
			off = {
				alpha = 0.1
			}
		},
		handlers = {
			on = MBh.AnimateLoop( {
				{
					"on",
					250
				},
				{
					"off",
					250
				}
			} ),
			off = MBh.AnimateToState( "off", 0 )
		}
	}
end

LUI.MenuBuilder.registerDef( "HBRa3SignatureHudMain", f0_local2 )
LUI.MenuBuilder.registerDef( "HBRa3ScreenImage", f0_local3 )
LockTable( _M )
