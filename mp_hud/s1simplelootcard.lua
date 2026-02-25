local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
DebugPrint( "Registering " .. _NAME )
f0_local0 = function ( f1_arg0 )
	local f1_local0 = 5
	local f1_local1 = 10
	local f1_local2 = 64
	local f1_local3 = 64
	local f1_local4 = 60
	local f1_local5 = 60
	return {
		{
			type = "UIElement",
			id = "simpleLootCard_iconContainer",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					top = 0,
					width = f1_local4,
					height = f1_local5
				}
			},
			children = {
				{
					type = "UIBackgroundPanel",
					id = "simpleLootCard_iconBackground",
					properties = {
						drawBorder = false
					},
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true
						}
					}
				},
				{
					type = "UIImage",
					id = "simpleLootCard_iconMaterial",
					states = {
						default = {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							width = f1_local2,
							height = f1_local3,
							material = RegisterMaterial( "s1_cac_loot_icon_gold" )
						}
					}
				}
			}
		},
		{
			type = "UIElement",
			id = "simpleLootCard_textContainer",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					top = f1_local5
				}
			},
			children = {
				{
					type = "UIBackgroundPanel",
					id = "simpleLootCard_textBackground",
					properties = {
						drawBorder = false
					},
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true
						}
					}
				},
				{
					type = "UIText",
					id = "simpleLootCard_headerText",
					properties = {
						text = Engine.Localize( "@MENU_LOOT_YOU_RECEIVED_CAPS" )
					},
					states = {
						default = {
							topAnchor = true,
							bottomAnchor = false,
							leftAnchor = true,
							rightAnchor = true,
							top = f1_local0,
							left = f1_local1,
							right = -f1_local1,
							height = CoD.TextSettings.TitleFontTiny.Height,
							font = CoD.TextSettings.TitleFontTiny.Font,
							alignment = LUI.Alignment.Center,
							color = Swatches.HUD.HighlightAlt
						}
					}
				},
				{
					type = "UIText",
					id = "simpleLootCard_messageText",
					properties = {
						text = Engine.Localize( "@MENU_LOOT_1_NEW_ITEM_CAPS" ),
						glowColor = Swatches.HUD.HighlightAlt
					},
					states = {
						default = {
							topAnchor = false,
							bottomAnchor = true,
							leftAnchor = true,
							rightAnchor = true,
							bottom = 0,
							height = CoD.TextSettings.TitleFontSmall.Height,
							font = CoD.TextSettings.TitleFontSmall.Font,
							alignment = LUI.Alignment.Center,
							color = Swatches.HUD.HighlightAlt
						}
					},
					handlers = {
						menu_create = function ( f2_arg0, f2_arg1 )
							local f2_local0 = f2_arg0:getParent()
							f2_local0 = f2_local0:getParent()
							local f2_local1, f2_local2, f2_local3, f2_local4 = GetTextDimensions( f2_arg0.properties.text, CoD.TextSettings.TitleFontSmall.Font, CoD.TextSettings.TitleFontSmall.Height )
							f2_local0:registerAnimationState( "updated", {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = false,
								bottom = -50,
								width = f2_local3 - f2_local1 + f1_local1 * 2,
								height = 64 + CoD.TextSettings.TitleFontSmall.Height + CoD.TextSettings.TitleFontSmall.Height
							} )
							f2_local0:animateToState( "updated", 0 )
						end
						
					}
				}
			}
		}
	}
end

function SimpleLootCard()
	return {
		type = "UIElement",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				bottom = -50,
				width = 120,
				height = 64 + CoD.TextSettings.TitleFontSmall.Height + CoD.TextSettings.TitleFontSmall.Height,
				alpha = 0,
				scale = 0
			},
			visible = {
				scale = 0,
				alpha = 1
			},
			pausedAnimState = {},
			hidden = {
				scale = -0.9,
				alpha = 0
			}
		},
		handlers = {
			partial_refresh = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"visible",
					100
				},
				{
					"pausedAnimState",
					3000
				},
				{
					"hidden",
					100
				},
				{
					"default",
					0
				}
			} )
		},
		childrenFeeder = f0_local0
	}
end

LUI.MenuBuilder.registerNewDef( "SimpleLootCard", SimpleLootCard )
LockTable( _M )
