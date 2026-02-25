local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
require( "LUI.LUISimpleText" )
CacEditSelectDims = {
	itemWidth = 112,
	itemHeight = 156,
	boxSpacing = 6,
	boxSize = 0,
	boxSize = CacEditSelectDims.itemWidth - CacEditSelectDims.boxSpacing * 2
}
f0_local0 = function ( f1_arg0 )
	return {
		{
			type = "ItemButtonBase",
			id = "item_button_base",
			properties = {
				boxSpacing = CacEditSelectDims.boxSpacing,
				boxWidth = CacEditSelectDims.boxSize,
				boxHeight = CacEditSelectDims.boxSize
			}
		}
	}
end

f0_local1 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg1( f2_arg0 )
	local f2_local1 = -11
	local f2_local2 = 83
	local f2_local3 = CoD.TextSettings.TitleFontSmall
	f2_local0[#f2_local0 + 1] = {
		type = "UIText",
		id = "CacEditButtonStreak_costText",
		properties = {
			text = MBh.Property( "costText" ),
			textStyle = CoD.TextStyle.Shadowed
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = f2_local2,
				bottom = f2_local2 + f2_local3.Height,
				left = 0,
				right = f2_local1,
				font = f2_local3.Font,
				horizontalAlignment = LUI.HorizontalAlignment.Right,
				verticalAlignment = LUI.VerticalAlignment.Top,
				color = Colors.s1.background_rarity1,
				glow = LUI.GlowState.None
			},
			focused = {
				color = Colors.s1.text_focused,
				glow = LUI.GlowState.Orange
			},
			unfocused = {
				color = Colors.s1.text_unfocused,
				glow = LUI.GlowState.None
			}
		},
		handlers = {
			visual_focused = MBh.AnimateToState( "focused", 0, true, true ),
			visual_unfocused = MBh.AnimateToState( "unfocused", 0, true, true )
		}
	}
	return f2_local0
end

function CacEditWeaponSelectButton()
	return {
		type = "UISimpleButtonInternals",
		id = "CacEditWeaponSelectButton",
		properties = {},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = CacEditSelectDims.itemWidth,
				top = 0,
				bottom = CacEditSelectDims.itemHeight
			}
		},
		childrenFeeder = f0_local0
	}
end

function CacEditRemoveWeaponButton()
	return {
		type = "CacEditWeaponSelectButton",
		id = "CacEditRemoveWeaponButton",
		properties = {
			noLootCard = true,
			icon = RegisterMaterial( "s1_cac_button_bg_remove_all" )
		}
	}
end

function CacEditStreakSelectButton()
	return {
		type = "CacEditWeaponSelectButton",
		id = "CacEditStreakSelectButton",
		childrenFeeder = function ( f6_arg0 )
			return f0_local1( f6_arg0, f0_local0 )
		end
		
	}
end

f0_local2 = function ( f7_arg0, f7_arg1 )
	if f7_arg1.newProps.icon then
		f7_arg0:setImage( f7_arg1.newProps.icon )
		f7_arg0:animateToState( "default" )
	end
end

local f0_local3 = function ( f8_arg0, f8_arg1 )
	local f8_local0 = f8_arg1.newProps
	local f8_local1 = nil
	if f8_local0 then
		local f8_local2 = Cac.GetUnlockItemRef( LUI.CacLayout.ClassLoc, f8_local0.weaponCategory, f8_local0.lootName )
		local f8_local3 = LUI.InventoryUtils.GetUnlockTypeFromWeaponCategory( f8_local0.weaponCategory )
		if f8_local3 and f8_local3 ~= "" and f8_local2 and f8_local2 ~= "" then
			f8_local1 = LUI.InventoryUtils.GetLootData( nil, nil, {
				Type = f8_local3,
				ItemId = f8_local2
			} )
		end
	end
	LUI.InventoryCard.SetData( f8_arg0, f8_local1 )
end

local f0_local4 = function ( f9_arg0, f9_arg1 )
	local f9_local0 = f9_arg0.boxSpacing + f9_arg0.boxHeight + 7
	local f9_local1 = CoD.TextSettings.TitleFontTinyBold
	local f9_local2 = 0
	local f9_local3 = f9_arg0.thumbnailFillButton and 0 or f9_arg0.regOffset or 8
	local f9_local4 = math.min( f9_arg0.boxWidth, f9_arg0.boxHeight ) * 0.9
	local f9_local5 = 1
	local f9_local6 = 0.35
	local f9_local7 = Colors.s1.text_unfocused
	local f9_local8 = Colors.s1.text_focused
	local f9_local9, f9_local10, f9_local11, f9_local12 = nil
	if f9_arg0.noLootCard then
		f9_local9 = "UIImage"
		f9_local11 = {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true,
			left = f9_local3,
			right = -f9_local3,
			top = f9_local3,
			bottom = -f9_local3,
			alpha = 1
		}
		f9_local12 = f0_local2
	else
		f9_local9 = "InventoryCard"
		f9_local10 = {
			cardStyle = LUI.InventoryCard.Style.TitlelessButtonContent,
			cardIndex = f9_arg1,
			cardWidth = f9_local4,
			cardHeight = f9_local4
		}
		f9_local11 = {
			leftAnchor = false,
			rightAnchor = false,
			topAnchor = false,
			bottomAnchor = false,
			width = f9_arg0.boxWidth,
			height = f9_arg0.boxHeight,
			alpha = 1
		}
		f9_local12 = f0_local3
	end
	return {
		{
			type = "UIElement",
			id = "box_root",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = false,
					left = f9_arg0.boxSpacing,
					top = f9_arg0.boxSpacing,
					width = f9_arg0.boxWidth,
					height = f9_arg0.boxHeight
				}
			},
			children = {
				{
					type = "UIBackgroundPanel",
					id = "bkg_panel",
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
					id = "bkg_focus",
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true,
							material = RegisterMaterial( "white" ),
							alpha = 0
						},
						focused = {
							alpha = 0
						},
						highlighted = {
							color = Colors.s1.background_equipped,
							alpha = Colors.s1.background_equipped.a
						}
					},
					handlers = {
						visual_focused_unlighted = MBh.AnimateToState( "focused", 0 ),
						visual_focused_highlighted = MBh.AnimateToState( "highlighted", 0 ),
						visual_focused_lowlighted = MBh.AnimateToState( "focused", 0 ),
						visual_unfocused_unlighted = MBh.AnimateToState( "default", 0 ),
						visual_unfocused_highlighted = MBh.AnimateToState( "highlighted", 0 ),
						visual_unfocused_lowlighted = MBh.AnimateToState( "default", 0 )
					}
				},
				{
					type = f9_local9,
					id = "item_image",
					properties = f9_local10,
					states = {
						default = f9_local11,
						visual_unfocused = {
							alpha = 1
						},
						visual_focused = {
							alpha = 1
						},
						visual_unfocused_lowlighted = {
							alpha = f9_local6
						},
						visual_focused_lowlighted = {
							alpha = f9_local6
						}
					},
					handlers = {
						menu_create = function ( f10_arg0, f10_arg1 )
							f10_arg0:processEvent( {
								name = "element_refresh",
								immediate = true,
								newProps = f10_arg0.properties
							} )
						end
						,
						visual_focused_unlighted = MBh.AnimateToState( "visual_focused", f9_local2, true, true ),
						visual_focused_lowlighted = MBh.AnimateToState( "visual_focused_lowlighted", f9_local2, true, true ),
						visual_focused_highlighted = MBh.AnimateToState( "visual_focused", f9_local2, true, true ),
						visual_unfocused_unlighted = MBh.AnimateToState( "visual_unfocused", f9_local2, true, true ),
						visual_unfocused_lowlighted = MBh.AnimateToState( "visual_unfocused_lowlighted", f9_local2, true, true ),
						visual_unfocused_highlighted = MBh.AnimateToState( "visual_unfocused", f9_local2, true, true ),
						element_refresh = f9_local12
					}
				},
				{
					type = "UIImage",
					id = "eqipped_indicator",
					states = {
						default = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true,
							material = RegisterMaterial( "s1_cao_selection_box_equipped" ),
							alpha = 0
						},
						visual_highlighted = {
							alpha = 0.8
						},
						visual_unlighted = {
							alpha = 0
						}
					},
					handlers = {
						visual_highlighted = MBh.AnimateToState( "visual_highlighted", 0 ),
						visual_unlighted = MBh.AnimateToState( "visual_unlighted", 0 )
					}
				},
				{
					type = "generic_highlight",
					id = "item_focus_highlight"
				}
			}
		},
		{
			type = "UIText",
			id = "item_label",
			properties = {
				text = f9_arg0.label
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = f9_local0,
					left = f9_arg0.boxSpacing,
					right = -f9_arg0.boxSpacing,
					height = f9_local1.Height,
					font = f9_local1.Font,
					horizontalAlignment = LUI.HorizontalAlignment.Center,
					verticalAlignment = LUI.VerticalAlignment.Top,
					color = f9_local7,
					glow = LUI.GlowState.None
				},
				focused = {
					color = f9_local8,
					glow = LUI.GlowState.Orange
				},
				focused_lowlighted = {
					color = Colors.s1.text_disabled,
					glow = LUI.GlowState.Orange
				},
				unfocused_lowlighted = {
					color = Colors.s1.text_disabled,
					glow = LUI.GlowState.None
				}
			},
			handlers = {
				visual_focused_unlighted = MBh.AnimateToState( "focused", f9_local2, true, true ),
				visual_focused_highlighted = MBh.AnimateToState( "focused", f9_local2, true, true ),
				visual_focused_lowlighted = MBh.AnimateToState( "focused_lowlighted", f9_local2, true, true ),
				visual_unfocused_unlighted = MBh.AnimateToState( "default", f9_local2, true, true ),
				visual_unfocused_highlighted = MBh.AnimateToState( "default", f9_local2, true, true ),
				visual_unfocused_lowlighted = MBh.AnimateToState( "unfocused_lowlighted", f9_local2, true, true )
			}
		}
	}
end

function ItemButtonBase()
	return {
		type = "UIElement",
		id = "ItemButtonBase",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = 0,
				top = 0,
				bottom = 0
			}
		},
		childrenFeeder = f0_local4
	}
end

LUI.MenuBuilder.registerNewDef( "CacEditRemoveWeaponButton", CacEditRemoveWeaponButton )
LUI.MenuBuilder.registerNewDef( "CacEditWeaponSelectButton", CacEditWeaponSelectButton )
LUI.MenuBuilder.registerNewDef( "CacEditStreakSelectButton", CacEditStreakSelectButton )
LUI.MenuBuilder.registerNewDef( "ItemButtonBase", ItemButtonBase )
LockTable( _M )
