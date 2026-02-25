local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
function UISimpleText()
	return {
		type = "UISimpleTextInternals",
		id = "UISimpleText",
		focusable = false,
		states_locked = true,
		states = {
			default = {
				alpha = 1,
				fromProperties = {
					leftAnchor = "leftAnchor",
					rightAnchor = "rightAnchor",
					topAnchor = "topAnchor",
					bottomAnchor = "bottomAnchor",
					left = "left",
					right = "right",
					top = "top",
					bottom = "bottom",
					horizontalAlignment = "horizontalAlignment",
					verticalAlignment = "verticalAlignment",
					color = "defaultColors",
					font = "font",
					xRot = "xRot",
					yRot = "yRot",
					zRot = "zRot",
					glow = "glow",
					skewAngleX = "skewAngleX",
					skewAngleY = "skewAngleY"
				}
			},
			unfocused = {
				alpha = 1,
				fromProperties = {
					color = "defaultColors"
				}
			},
			focused = {
				alpha = 1,
				fromProperties = {
					color = "focusColors"
				}
			},
			disabled = {
				alpha = 0.5,
				fromProperties = {
					color = "defaultColors"
				}
			},
			highlighted = {
				alpha = 1,
				fromProperties = {
					color = "highlightColors"
				}
			},
			focused_highlighted = {
				alpha = 1,
				fromProperties = {
					color = "focusHighlightColors"
				}
			},
			lowlighted = {
				alpha = 1,
				fromProperties = {
					color = "lowlightColors"
				}
			},
			focused_lowlighted = {
				alpha = 1,
				fromProperties = {
					color = "focusLowlightColors"
				}
			},
			hidden = {
				alpha = 0
			}
		},
		handlers = {
			visual_disabled = MBh.AnimateToState( "disabled", 0 ),
			visual_focused_unlighted = MBh.AnimateToState( "focused", 0 ),
			visual_unfocused_unlighted = MBh.AnimateToState( "unfocused", 0 ),
			visual_focused_highlighted = MBh.AnimateToState( "focused_highlighted", 0 ),
			visual_unfocused_highlighted = MBh.AnimateToState( "highlighted", 0 ),
			visual_focused_lowlighted = MBh.AnimateToState( "focused_lowlighted", 0 ),
			visual_unfocused_lowlighted = MBh.AnimateToState( "lowlighted", 0 ),
			visual_hidden = MBh.AnimateToState( "hidden", 0 )
		}
	}
end

LUI.MenuBuilder.registerDef( "UISimpleText", UISimpleText )
LockTable( _M )
