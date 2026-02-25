LUI.UISimpleButtonInternals = {}
LUI.UISimpleButtonInternals.popupActive = function ( f1_arg0, f1_arg1 )
	f1_arg0.m_ignoreMouseFocus = true
end

LUI.UISimpleButtonInternals.popupInactive = function ( f2_arg0, f2_arg1 )
	f2_arg0.m_ignoreMouseFocus = nil
end

LUI.UISimpleButtonInternals.LeftMouseUp = function ( f3_arg0, f3_arg1 )
	if f3_arg0.m_focusable and not f3_arg0.hidden and f3_arg1.inside and not f3_arg0.disabled then
		if f3_arg0.properties.activatedSFX then
			CoD.PlayEventSound( f3_arg0.properties.activatedSFX, 10 )
		else
			CoD.PlayEventSound( f3_arg0.activatedSFX, 10 )
		end
		local f3_local0 = f3_arg0:processEvent( {
			name = "state_activated",
			controller = f3_arg1.controller,
			mouse = true
		} )
		if f3_local0 then
			return f3_local0
		end
	end
end

LUI.UISimpleButtonInternals.GamepadButton = function ( f4_arg0, f4_arg1 )
	if f4_arg0:handleGamepadButton( f4_arg1 ) then
		return true
	elseif f4_arg0:isInFocus() and f4_arg1.down == true and not f4_arg0.disabled then
		if f4_arg1.button == "primary" then
			if f4_arg0.properties.activatedSFX then
				CoD.PlayEventSound( f4_arg0.properties.activatedSFX, 10 )
			else
				CoD.PlayEventSound( f4_arg0.activatedSFX, 10 )
			end
			if f4_arg0:processEvent( {
				name = "state_activated",
				controller = f4_arg1.controller
			} ) then
				return true
			end
		elseif f4_arg1.button == "alt1" then
			CoD.PlayEventSound( f4_arg0.activatedXSFX, 10 )
			if f4_arg0:processEvent( {
				name = "state_activated_alt1",
				controller = f4_arg1.controller
			} ) then
				return true
			end
		elseif f4_arg1.button == "alt2" and f4_arg0:processEvent( {
			name = "state_activated_alt2",
			controller = f4_arg1.controller
		} ) then
			return true
		end
	end
	return f4_arg0:dispatchEventToChildren( f4_arg1 )
end

LUI.UISimpleButtonInternals.gainFocusInternal = function ( f5_arg0, f5_arg1 )
	LUI.UIButton.gainFocus( f5_arg0, f5_arg1 )
	if f5_arg0.properties.focusDescription then
		f5_arg0:dispatchEventToRoot( {
			name = "set_button_info_text",
			text = f5_arg0.properties.focusDescription
		} )
	end
	f5_arg0:processEvent( {
		name = "visual_focused",
		duration = f5_arg1.duration,
		extraNavData = f5_arg1.extraNavData,
		dispatchChildren = true
	} )
	if f5_arg0.highlighted > 0 then
		f5_arg0:processEvent( {
			name = "visual_focused_highlighted",
			duration = f5_arg1.duration,
			dispatchChildren = true
		} )
	elseif f5_arg0.highlighted < 0 then
		f5_arg0:processEvent( {
			name = "visual_focused_lowlighted",
			duration = f5_arg1.duration,
			dispatchChildren = true
		} )
	else
		f5_arg0:processEvent( {
			name = "visual_focused_unlighted",
			duration = f5_arg1.duration,
			dispatchChildren = true
		} )
	end
end

LUI.UISimpleButtonInternals.gainFocus = function ( f6_arg0, f6_arg1 )
	f6_arg0.focused = true
	if f6_arg0.m_focusable and (not f6_arg0:isInFocus() or f6_arg1.isRefresh) and not f6_arg0.hidden then
		LUI.UISimpleButtonInternals.gainFocusInternal( f6_arg0, f6_arg1 )
	end
end

LUI.UISimpleButtonInternals.loseFocus = function ( f7_arg0, f7_arg1 )
	f7_arg0.focused = nil
	local f7_local0 = f7_arg0:isInFocus()
	LUI.UIElement.loseFocus( f7_arg0, f7_arg1 )
	if f7_arg0.m_focusable and f7_local0 and not f7_arg0.hidden then
		f7_arg0:processEvent( {
			name = "visual_unfocused",
			duration = f7_arg1.duration,
			dispatchChildren = true
		} )
		if f7_arg0.highlighted > 0 then
			f7_arg0:processEvent( {
				name = "visual_unfocused_highlighted",
				duration = f7_arg1.duration,
				dispatchChildren = true
			} )
		elseif f7_arg0.highlighted < 0 then
			f7_arg0:processEvent( {
				name = "visual_unfocused_lowlighted",
				duration = f7_arg1.duration,
				dispatchChildren = true
			} )
		else
			f7_arg0:processEvent( {
				name = "visual_unfocused_unlighted",
				duration = f7_arg1.duration,
				dispatchChildren = true
			} )
		end
	end
end

LUI.UISimpleButtonInternals.gainHighlight = function ( f8_arg0, f8_arg1 )
	if f8_arg0.highlighted <= 0 then
		f8_arg0.highlighted = 1
		if not f8_arg0.hidden then
			f8_arg0:processEvent( {
				name = "visual_highlighted",
				duration = f8_arg1.duration,
				dispatchChildren = true
			} )
			if f8_arg0.disabled then
				f8_arg0:processEvent( {
					name = "visual_disabled_highlighted",
					duration = f8_arg1.duration,
					dispatchChildren = true
				} )
			elseif f8_arg0:isInFocus() then
				f8_arg0:processEvent( {
					name = "visual_focused_highlighted",
					duration = f8_arg1.duration,
					dispatchChildren = true
				} )
			else
				f8_arg0:processEvent( {
					name = "visual_unfocused_highlighted",
					duration = f8_arg1.duration,
					dispatchChildren = true
				} )
			end
		end
	end
end

LUI.UISimpleButtonInternals.gainLowlight = function ( f9_arg0, f9_arg1 )
	if f9_arg0.highlighted >= 0 then
		f9_arg0.highlighted = -1
		if not f9_arg0.hidden then
			f9_arg0:processEvent( {
				name = "visual_lowlighted",
				duration = f9_arg1.duration,
				dispatchChildren = true
			} )
			if f9_arg0.disabled then
				f9_arg0:processEvent( {
					name = "visual_disabled_lowlighted",
					duration = f9_arg1.duration,
					dispatchChildren = true
				} )
			elseif f9_arg0:isInFocus() then
				f9_arg0:processEvent( {
					name = "visual_focused_lowlighted",
					duration = f9_arg1.duration,
					dispatchChildren = true
				} )
			else
				f9_arg0:processEvent( {
					name = "visual_unfocused_lowlighted",
					duration = f9_arg1.duration,
					dispatchChildren = true
				} )
			end
		end
	end
end

LUI.UISimpleButtonInternals.loseHighlight = function ( f10_arg0, f10_arg1 )
	if f10_arg0.highlighted ~= 0 then
		f10_arg0.highlighted = 0
		if not f10_arg0.hidden then
			f10_arg0:processEvent( {
				name = "visual_unlighted",
				duration = f10_arg1.duration,
				dispatchChildren = true
			} )
			if f10_arg0.disabled then
				f10_arg0:processEvent( {
					name = "visual_disabled_unlighted",
					duration = f10_arg1.duration,
					dispatchChildren = true
				} )
			elseif f10_arg0:isInFocus() then
				f10_arg0:processEvent( {
					name = "visual_focused_unlighted",
					duration = f10_arg1.duration,
					dispatchChildren = true
				} )
			else
				f10_arg0:processEvent( {
					name = "visual_unfocused_unlighted",
					duration = f10_arg1.duration,
					dispatchChildren = true
				} )
			end
		end
	end
end

LUI.UISimpleButtonInternals.hide = function ( f11_arg0, f11_arg1 )
	if not f11_arg0.hidden then
		f11_arg0.hidden = true
		f11_arg0:processEvent( {
			name = "visual_hidden",
			duration = f11_arg1.duration,
			dispatchChildren = true
		} )
	end
end

LUI.UISimpleButtonInternals.unhide = function ( f12_arg0, f12_arg1 )
	if f12_arg0.hidden then
		f12_arg0.hidden = nil
		if f12_arg0.focused then
			LUI.UISimpleButtonInternals.gainFocusInternal( f12_arg0, f12_arg1 )
			if f12_arg0.highlighted > 0 then
				f12_arg0:processEvent( {
					name = "visual_highlighted",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
			elseif f12_arg0.highlighted < 0 then
				f12_arg0:processEvent( {
					name = "visual_lowlighted",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
			else
				f12_arg0:processEvent( {
					name = "visual_unlighted",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
			end
		else
			if f12_arg0.disabled then
				f12_arg0:processEvent( {
					name = "visual_disabled",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
			else
				f12_arg0:processEvent( {
					name = "visual_unfocused",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
			end
			if f12_arg0.highlighted > 0 then
				f12_arg0:processEvent( {
					name = "visual_highlighted",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
				if f12_arg0.disabled then
					f12_arg0:processEvent( {
						name = "visual_disabled_highlighted",
						duration = f12_arg1.duration,
						dispatchChildren = true
					} )
				else
					f12_arg0:processEvent( {
						name = "visual_unfocused_highlighted",
						duration = f12_arg1.duration,
						dispatchChildren = true
					} )
				end
			elseif f12_arg0.highlighted < 0 then
				f12_arg0:processEvent( {
					name = "visual_lowlighted",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
				if f12_arg0.disabled then
					f12_arg0:processEvent( {
						name = "visual_disabled_lowlighted",
						duration = f12_arg1.duration,
						dispatchChildren = true
					} )
				else
					f12_arg0:processEvent( {
						name = "visual_unfocused_lowlighted",
						duration = f12_arg1.duration,
						dispatchChildren = true
					} )
				end
			else
				f12_arg0:processEvent( {
					name = "visual_unlighted",
					duration = f12_arg1.duration,
					dispatchChildren = true
				} )
				if f12_arg0.disabled then
					f12_arg0:processEvent( {
						name = "visual_disabled_unlighted",
						duration = f12_arg1.duration,
						dispatchChildren = true
					} )
				else
					f12_arg0:processEvent( {
						name = "visual_unfocused_unlighted",
						duration = f12_arg1.duration,
						dispatchChildren = true
					} )
				end
			end
		end
	end
end

LUI.UISimpleButtonInternals.ElementEnableInternal = function ( f13_arg0, f13_arg1 )
	f13_arg0.disabled = false
	f13_arg0:makeFocusable()
	f13_arg0:dispatchEventToParent( {
		name = "update_navigation"
	} )
	f13_arg0:processEvent( {
		name = "visual_unfocused",
		duration = f13_arg1.duration,
		dispatchChildren = true
	} )
	if f13_arg0.highlighted > 0 then
		f13_arg0:processEvent( {
			name = "visual_unfocused_highlighted",
			duration = f13_arg1.duration,
			dispatchChildren = true
		} )
	elseif f13_arg0.highlighted < 0 then
		f13_arg0:processEvent( {
			name = "visual_unfocused_lowlighted",
			duration = f13_arg1.duration,
			dispatchChildren = true
		} )
	else
		f13_arg0:processEvent( {
			name = "visual_unfocused_unlighted",
			duration = f13_arg1.duration,
			dispatchChildren = true
		} )
	end
end

LUI.UISimpleButtonInternals.ElementDisableInternal = function ( f14_arg0, f14_arg1 )
	f14_arg0.disabled = true
	f14_arg0:makeNotFocusable()
	f14_arg0:dispatchEventToParent( {
		name = "update_navigation"
	} )
	f14_arg0:processEvent( {
		name = "visual_disabled",
		duration = f14_arg1.duration,
		dispatchChildren = true
	} )
	if f14_arg0.highlighted > 0 then
		f14_arg0:processEvent( {
			name = "visual_disabled_highlighted",
			duration = f14_arg1.duration,
			dispatchChildren = true
		} )
	elseif f14_arg0.highlighted < 0 then
		f14_arg0:processEvent( {
			name = "visual_disabled_lowlighted",
			duration = f14_arg1.duration,
			dispatchChildren = true
		} )
	else
		f14_arg0:processEvent( {
			name = "visual_disabled_unlighted",
			duration = f14_arg1.duration,
			dispatchChildren = true
		} )
	end
end

LUI.UISimpleButtonInternals.RefreshDisable = function ( f15_arg0, f15_arg1 )
	local f15_local0
	if f15_arg0.disabledFunc ~= nil then
		f15_local0 = f15_arg0:disabledFunc()
		if not f15_local0 then
		
		else
			if f15_local0 and not f15_arg0.disabled then
				LUI.UISimpleButtonInternals.ElementDisableInternal( f15_arg0, f15_arg1 )
			elseif not f15_local0 and f15_arg0.disabled then
				LUI.UISimpleButtonInternals.ElementEnableInternal( f15_arg0, f15_arg1 )
			end
		end
	end
	f15_local0 = f15_arg0.disabledManually or f15_arg0.disabledByDefinition
end

LUI.UISimpleButtonInternals.ElementEnable = function ( f16_arg0, f16_arg1 )
	f16_arg0.disabledManually = false
	f16_arg0:dispatchEventToChildren( f16_arg1 )
	LUI.UISimpleButtonInternals.RefreshDisable( f16_arg0, {} )
end

LUI.UISimpleButtonInternals.ElementDisable = function ( f17_arg0, f17_arg1 )
	f17_arg0.disabledManually = true
	f17_arg0:dispatchEventToChildren( f17_arg1 )
	LUI.UISimpleButtonInternals.RefreshDisable( f17_arg0, {} )
end

LUI.UISimpleButtonInternals.updateProperties = function ( f18_arg0, f18_arg1 )
	if f18_arg1.horizontalIndent == nil then
		f18_arg1.horizontalIndent = 0
	end
	if f18_arg1.verticalIndent == nil then
		f18_arg1.verticalIndent = 0
	end
	if f18_arg1.horizontalAlignment == LUI.HorizontalAlignment.Full then
		f18_arg1.leftAnchor = true
		f18_arg1.rightAnchor = true
		f18_arg1.left = 0
		f18_arg1.right = 0
	elseif f18_arg1.horizontalAlignment == LUI.HorizontalAlignment.Right then
		if f18_arg1.buttonWidth == nil then
			f18_arg1.leftAnchor = true
			f18_arg1.rightAnchor = true
			f18_arg1.left = 0
			f18_arg1.right = -f18_arg1.horizontalIndent
		else
			f18_arg1.leftAnchor = false
			f18_arg1.rightAnchor = true
			f18_arg1.left = -f18_arg1.horizontalIndent - f18_arg1.buttonWidth
			f18_arg1.right = -f18_arg1.horizontalIndent
		end
	elseif f18_arg1.horizontalAlignment == LUI.HorizontalAlignment.Center then
		if f18_arg1.buttonWidth == nil then
			f18_arg1.leftAnchor = true
			f18_arg1.rightAnchor = true
			f18_arg1.left = 0
			f18_arg1.right = 0
		else
			f18_arg1.leftAnchor = false
			f18_arg1.rightAnchor = false
			f18_arg1.left = -f18_arg1.buttonWidth / 2
			f18_arg1.right = f18_arg1.buttonWidth / 2
		end
	elseif f18_arg1.buttonWidth == nil then
		f18_arg1.leftAnchor = true
		f18_arg1.rightAnchor = true
		f18_arg1.left = f18_arg1.horizontalIndent
		f18_arg1.right = 0
	else
		f18_arg1.leftAnchor = true
		f18_arg1.rightAnchor = false
		f18_arg1.left = f18_arg1.horizontalIndent
		f18_arg1.right = f18_arg1.horizontalIndent + f18_arg1.buttonWidth
	end
	if f18_arg1.verticalAlignment == LUI.VerticalAlignment.Full then
		f18_arg1.topAnchor = true
		f18_arg1.bottomAnchor = true
		f18_arg1.top = 0
		f18_arg1.bottom = 0
	elseif f18_arg1.verticalAlignment == LUI.VerticalAlignment.Bottom then
		if f18_arg1.buttonHeight == nil then
			f18_arg1.topAnchor = true
			f18_arg1.bottomAnchor = true
			f18_arg1.top = 0
			f18_arg1.bottom = -f18_arg1.verticalIndent
		else
			f18_arg1.topAnchor = false
			f18_arg1.bottomAnchor = true
			f18_arg1.top = -f18_arg1.verticalIndent - f18_arg1.buttonHeight
			f18_arg1.bottom = -f18_arg1.verticalIndent
		end
	elseif f18_arg1.verticalAlignment == LUI.VerticalAlignment.Middle then
		if f18_arg1.buttonHeight == nil then
			f18_arg1.topAnchor = true
			f18_arg1.bottomAnchor = true
			f18_arg1.top = 0
			f18_arg1.bottom = 0
		else
			f18_arg1.topAnchor = false
			f18_arg1.bottomAnchor = false
			f18_arg1.top = -f18_arg1.buttonHeight / 2
			f18_arg1.bottom = f18_arg1.buttonHeight / 2
		end
	elseif f18_arg1.buttonHeight == nil then
		f18_arg1.topAnchor = true
		f18_arg1.bottomAnchor = true
		f18_arg1.top = f18_arg1.verticalIndent
		f18_arg1.bottom = 0
	else
		f18_arg1.topAnchor = true
		f18_arg1.bottomAnchor = false
		f18_arg1.top = f18_arg1.verticalIndent
		f18_arg1.bottom = f18_arg1.verticalIndent + f18_arg1.buttonHeight
	end
end

LUI.UISimpleButtonInternals.build = function ( f19_arg0, f19_arg1 )
	return LUI.UISimpleButtonInternals.new()
end

LUI.UISimpleButtonInternals.rebuild = function ( f20_arg0 )
	f20_arg0.highlighted = 0
end

LUI.UISimpleButtonInternals.buildProperties = function ( f21_arg0 )
	assert( f21_arg0 and f21_arg0.properties )
	LUI.UISimpleButtonInternals.updateProperties( f21_arg0, f21_arg0.properties )
end

LUI.UISimpleButtonInternals.postbuild = function ( f22_arg0, f22_arg1, f22_arg2 )
	f22_arg0.disabledByDefinition = f22_arg1.disabled
	LUI.UISimpleButtonInternals.RefreshDisable( f22_arg0, {} )
	if f22_arg0.disabled then
		f22_arg0:processEvent( {
			name = "disable"
		} )
	end
	if f22_arg1.highlighted ~= nil then
		if f22_arg1.highlighted > 0 then
			f22_arg0:processEvent( {
				name = "gain_highlight"
			} )
		elseif f22_arg1.highlighted < 0 then
			f22_arg0:processEvent( {
				name = "gain_lowlight"
			} )
		end
	end
end

LUI.UISimpleButtonInternals.new = function ( f23_arg0 )
	local self = LUI.UIElement.new( f23_arg0 )
	self.id = "LUISimpleButtonInternals"
	self.focusable = true
	self:setHandleMouse( true )
	self:setupUIButton()
	self.disabled = false
	self.highlighted = 0
	self.gainFocusSFX = CoD.SFX.MouseOver
	self.activatedSFX = CoD.SFX.MouseClick
	self.activatedXSFX = CoD.SFX.ButtonX
	self:registerEventHandler( "leftmouseup", LUI.UISimpleButtonInternals.LeftMouseUp )
	self:registerEventHandler( "gamepad_button", LUI.UISimpleButtonInternals.GamepadButton )
	self:registerEventHandler( "gain_focus", LUI.UISimpleButtonInternals.gainFocus )
	self:registerEventHandler( "lose_focus", LUI.UISimpleButtonInternals.loseFocus )
	self:registerEventHandler( "gain_highlight", LUI.UISimpleButtonInternals.gainHighlight )
	self:registerEventHandler( "gain_lowlight", LUI.UISimpleButtonInternals.gainLowlight )
	self:registerEventHandler( "lose_highlight", LUI.UISimpleButtonInternals.loseHighlight )
	self:registerEventHandler( "hide", LUI.UISimpleButtonInternals.hide )
	self:registerEventHandler( "unhide", LUI.UISimpleButtonInternals.unhide )
	self:registerEventHandler( "popup_active", LUI.UISimpleButtonInternals.popupActive )
	self:registerEventHandler( "popup_inactive", LUI.UISimpleButtonInternals.popupInactive )
	self:registerEventHandlerIfFree( "enable", LUI.UISimpleButtonInternals.ElementEnable )
	self:registerEventHandlerIfFree( "disable", LUI.UISimpleButtonInternals.ElementDisable )
	self:registerEventHandler( "refresh_disable", LUI.UISimpleButtonInternals.RefreshDisable )
	return self
end

