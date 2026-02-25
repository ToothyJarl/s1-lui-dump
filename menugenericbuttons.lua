local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
DebugPrint( "Registering " .. _NAME )
LUI.UIGenericButton = {}
ButtonLabelFont = CoD.TextSettings.TitleFontSmall
f0_local0, f0_local1 = nil
if Engine.IsZombiesMode() then
	ButtonLabelFont = CoD.TextSettings.zmHeaderFont
	f0_local0 = CoD.TextSettings.zmHeaderFont
	f0_local1 = CoD.TextSettings.zmHeaderFont
else
	ButtonLabelFont = CoD.TextSettings.TitleFontSmall
	f0_local0 = CoD.TextSettings.TitleFontSmallBold
	f0_local1 = CoD.TextSettings.BodyFont
end
f0_local2 = function ( f1_arg0, f1_arg1 )
	if f1_arg1 then
		if f1_arg1.itemProps and f1_arg1.itemProps[f1_arg0] ~= nil then
			return f1_arg1.itemProps[f1_arg0]
		elseif f1_arg1.substyle and f1_arg1.substyle[f1_arg0] ~= nil then
			return f1_arg1.substyle[f1_arg0]
		elseif f1_arg1.style and f1_arg1.style[f1_arg0] ~= nil then
			return f1_arg1.style[f1_arg0]
		elseif GenericButtonSettings.Common[f1_arg0] ~= nil then
			return GenericButtonSettings.Common[f1_arg0]
		end
	end
	DebugPrint( "WARNING: MenuGenericButtons tried to read a setting that does not exist (" .. f1_arg0 .. "). You should be worried." )
end

local f0_local3 = function ( f2_arg0, f2_arg1, f2_arg2 )
	local f2_local0 = f2_arg0.align
	if not f2_local0 then
		f2_local0 = LUI.Alignment.Right
	end
	local f2_local1 = f2_arg0.padding or 0
	local f2_local2 = f2_arg0.yOffset or 0
	local f2_local3 = f2_local0 == LUI.Alignment.Right
	local f2_local4 = f2_local0 == LUI.Alignment.Left
	local f2_local5 = 0
	local self = LUI.UIText.new()
	self.id = "text_label"
	local f2_local7 = self
	local f2_local8 = self.registerAnimationState
	local f2_local9 = "default"
	local f2_local10 = CoD.ColorizeState
	local f2_local11 = f2_arg0.text_default_color
	local f2_local12 = {
		alignment = f2_local0,
		font = ButtonLabelFont.Font,
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true
	}
	if f2_local4 then
		local f2_local13 = f2_local1
	end
	f2_local12.left = f2_local13 or 0
	local f2_local14
	if f2_local3 then
		f2_local14 = -f2_local1
		if not f2_local14 then
		
		else
			f2_local12.right = f2_local14
			f2_local12.top = f2_local2 - ButtonLabelFont.Height / 2
			f2_local12.bottom = f2_local2 + ButtonLabelFont.Height / 2
			f2_local12.glow = LUI.GlowState.None
			f2_local8( f2_local7, f2_local9, f2_local10( f2_local11, f2_local12 ) )
			self:animateToState( "default" )
			f2_local8 = CoD.UseZombiesStyle and LUI.GlowState.ElementColor or nil
			f2_local9 = self
			f2_local7 = self.registerAnimationState
			f2_local10 = "focus"
			f2_local11 = CoD.ColorizeState
			f2_local12 = f2_arg0.text_focus_color
			f2_local14 = {
				alignment = f2_local0,
				font = ButtonLabelFont.Font,
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = not f2_local4
			}
			if f2_local4 then
				local f2_local15 = f2_local1
			end
			f2_local14.left = f2_local15 or 0
			local f2_local16
			if f2_local3 then
				f2_local16 = -f2_local1
				if not f2_local16 then
				
				else
					f2_local14.right = f2_local16
					f2_local14.top = f2_local2 - ButtonLabelFont.Height / 2
					f2_local14.bottom = f2_local2 + ButtonLabelFont.Height / 2
					f2_local14.glow = f2_local8
					f2_local7( f2_local9, f2_local10, f2_local11( f2_local12, f2_local14 ) )
					self:registerAnimationState( "locked", CoD.ColorizeState( f2_arg0.text_lock_color, {
						glow = LUI.GlowState.None
					} ) )
					self:registerAnimationState( "disabled", CoD.ColorizeState( f2_arg0.text_disabled_color, {
						glow = LUI.GlowState.None
					} ) )
					self:registerAnimationState( "over_disabled", CoD.ColorizeState( f2_arg0.text_over_disabled_color, {
						glow = LUI.GlowState.None
					} ) )
					self:registerAnimationState( "over_disabled_pulse", CoD.ColorizeState( f2_arg0.text_over_disabled_pulse_color, {
						glow = LUI.GlowState.None
					} ) )
					self:registerEventHandler( "button_over", MBh.AnimateToState( "focus", f2_local5 ) )
					self:registerEventHandler( "button_up", MBh.AnimateToState( "default", f2_local5 ) )
					self:registerEventHandler( "button_over_disable", MBh.AnimateToState( "over_disabled", f2_local5 ) )
					self:registerEventHandler( "button_disable", MBh.AnimateToState( "disabled", f2_local5 ) )
					self:registerEventHandler( "visual_focused_lowlighted", MBh.AnimateToState( "focus", f2_local5 ) )
					self:registerEventHandler( "visual_lowlighted", MBh.AnimateToState( "disabled", f2_local5 ) )
					self:registerEventHandler( "visual_unlighted", function ( element, event )
						if f2_arg2 and f2_arg2.disabled then
							element:animateToState( "disabled", f2_local5 )
						else
							element:animateToState( "default", f2_local5 )
						end
					end )
					if f2_arg0.additional_handlers then
						for f2_local11, f2_local12 in pairs( f2_arg0.additional_handlers ) do
							self:addEventHandler( f2_local11, f2_local12 )
						end
					end
					if not CoD.UseZombiesStyle then
						self:setGlow( Colors.generic_highlight_glow, 0, Colors.generic_highlight_glow_alpha )
					end
					if f2_arg1 then
						self:setText( f2_arg1 )
					end
					return self
				end
			end
			f2_local16 = 0
		end
	end
	f2_local14 = 0
end

local f0_local4 = function ( f4_arg0, f4_arg1 )
	if f4_arg0.properties and f4_arg0.properties.button_display_func then
		local f4_local0 = f4_arg0.properties:button_display_func( f4_arg1 )
		if f4_local0 then
			f4_arg0:setText( f4_local0 )
		end
	end
end

local f0_local5 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0.width or 160
	local f5_local1 = f5_arg0.margin or 0
	local f5_local2 = f5_arg0.useText
	local f5_local3 = f5_arg0.yOffset or 0
	local f5_local4 = f5_arg0.useBackground
	local f5_local5 = f5_arg0.useBackgroundBypass
	local f5_local6 = f5_arg0.backgroundMarginTop or 0
	local f5_local7 = f5_arg0.backgroundMarginBottom or 0
	local f5_local8 = f5_arg0.useArrows
	local f5_local9 = f5_arg0.arrowsMargin
	local f5_local10 = f5_arg0.useSlider
	local f5_local11 = f5_arg0.sliderWidth
	local f5_local12 = f5_arg0.sliderHeight
	local f5_local13 = f5_arg0.useCap
	local f5_local14 = f5_arg0.useCap and f5_arg0.capWidth or 0
	local f5_local15 = f5_arg0.useInput
	local f5_local16 = f5_arg0.field_edited_func or nil
	local f5_local17 = f5_arg0.max_length or 20
	local f5_local18 = f5_arg0.password_field or false
	local f5_local19 = f5_arg0.text_alignment
	if not f5_local19 then
		f5_local19 = LUI.Alignment.Left
	end
	local f5_local20 = f5_arg0.keyboard_type
	if not f5_local20 then
		f5_local20 = CoD.KeyboardInputTypes.Normal
	end
	local f5_local21 = f5_arg0.field_name or "Placeholder Field Name"
	local self = LUI.UIElement.new()
	self.id = "button_value"
	self.properties = f5_arg1 or {}
	local f5_local23 = {
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
		width = f5_local0
	}
	if f5_arg0.align == LUI.Alignment.Left then
		f5_local23.rightAnchor = true
		f5_local23.right = -f5_local1
	else
		f5_local23.leftAnchor = true
		f5_local23.left = f5_local1
	end
	self:registerAnimationState( "default", f5_local23 )
	self:animateToState( "default" )
	if f5_local4 then
		local f5_local24 = LUI.UIImage.new()
		f5_local24.id = "background"
		f5_local24:registerAnimationState( "default", {
			material = RegisterMaterial( "white" ),
			red = 0,
			green = 0,
			blue = 0,
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = f5_local6,
			bottom = -f5_local7,
			left = 0,
			right = -f5_local14,
			alpha = 0
		} )
		f5_local24:animateToState( "default" )
		f5_local24:registerAnimationState( "focus", {
			alpha = 1
		} )
		f5_local24:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
		f5_local24:registerEventHandler( "button_over", MBh.AnimateToState( "focus" ) )
		f5_local24:registerEventHandler( "button_over_disable", MBh.AnimateToState( "default" ) )
		self:addElement( f5_local24 )
	end
	if f5_local13 then
		local f5_local24 = LUI.UIImage.new()
		f5_local24.id = "cap"
		f5_local24:registerAnimationState( "default", {
			material = RegisterMaterial( "box_angle_rtcap" ),
			red = 0,
			green = 0,
			blue = 0,
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = true,
			top = f5_local6,
			bottom = -f5_local7,
			left = -f5_local14,
			right = 0,
			alpha = 0
		} )
		f5_local24:animateToState( "default" )
		f5_local24:registerAnimationState( "focus", {
			alpha = 1
		} )
		f5_local24:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
		f5_local24:registerEventHandler( "button_over", MBh.AnimateToState( "focus" ) )
		f5_local24:registerEventHandler( "button_over_disable", MBh.AnimateToState( "default" ) )
		self:addElement( f5_local24 )
	end
	local f5_local24 = function ( f6_arg0, f6_arg1 )
		if self.properties.button_left_func then
			self.properties:button_left_func( f6_arg1 )
		end
		f6_arg0:processEvent( {
			name = "content_arrow_left"
		} )
		self:processEvent( {
			name = "content_refresh"
		} )
	end
	
	local f5_local25 = function ( f7_arg0, f7_arg1 )
		if self.properties.button_right_func then
			self.properties:button_right_func( f7_arg1 )
		end
		self:processEvent( {
			name = "content_refresh"
		} )
		f7_arg0:processEvent( {
			name = "content_arrow_right"
		} )
	end
	
	if f5_local8 then
		local f5_local26 = function ( menu, controller )
			local self = LUI.UIImage.new()
			self.id = "arrow_gfx"
			local f8_local1 = self
			local f8_local2 = self.registerAnimationState
			local f8_local3 = "default"
			local f8_local4 = {
				material = RegisterMaterial( "widg_lobby_arrow_thin" ),
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = false,
				top = 2,
				bottom = -2
			}
			local f8_local5
			if controller then
				f8_local5 = 24
				if not f8_local5 then
				
				else
					f8_local4.left = f8_local5
					if controller then
						f8_local5 = -3
						if not f8_local5 then
						
						else
							f8_local4.right = f8_local5
							f8_local4.alpha = 0
							f8_local2( f8_local1, f8_local3, f8_local4 )
							self:animateToState( "default" )
							self:registerAnimationState( "focus", {
								alpha = 0.5
							} )
							self:registerAnimationState( "pulse", {
								alpha = 0
							} )
							f8_local1 = self
							f8_local2 = self.registerEventHandler
							f8_local3 = "content_arrow_"
							if controller then
								f8_local4 = "left"
								if not f8_local4 then
								
								else
									f8_local2( f8_local1, f8_local3 .. f8_local4, function ( f9_arg0, f9_arg1 )
										if f5_local10 then
											Engine.PlaySound( CoD.SFX.AdjustSlider )
										else
											Engine.PlaySound( CoD.SFX.OtherAdjust )
										end
										local f9_local0 = MBh.AnimateSequence( {
											{
												"pulse",
												100
											},
											{
												"focus",
												200
											}
										} )
										f9_local0( f9_arg0, f9_arg1 )
									end )
									f8_local2 = f5_local3 - 2
									if CoD.UseZombiesStyle then
										f8_local2 = 0
									end
									f8_local1 = LUI.UIButton.new()
									f8_local1.id = "arrow_" .. menu
									f8_local1.m_requireFocusType = FocusType.MouseOver
									f8_local4 = f8_local1
									f8_local3 = f8_local1.registerAnimationState
									f8_local5 = "default"
									local f8_local6 = {
										topAnchor = false,
										bottomAnchor = false,
										leftAnchor = controller,
										rightAnchor = not controller,
										top = f8_local2 - 15,
										bottom = f8_local2 + 15
									}
									local f8_local7 = f5_local9
									local f8_local8
									if controller then
										f8_local8 = 1
										if not f8_local8 then
										
										else
											f8_local7 = f8_local7 * f8_local8
											if controller then
												f8_local8 = 0
												if not f8_local8 then
												
												else
													f8_local6.left = f8_local7 + 12 * f8_local8 - 5
													f8_local7 = f5_local9
													if controller then
														f8_local8 = 1
														if not f8_local8 then
														
														else
															f8_local7 = f8_local7 * f8_local8
															if controller then
																f8_local8 = 1
																if not f8_local8 then
																
																else
																	f8_local6.right = f8_local7 + 12 * f8_local8 + 5
																	f8_local3( f8_local4, f8_local5, f8_local6 )
																	f8_local1:animateToState( "default" )
																	f8_local1:registerEventHandler( "hide_arrows", function ( element, event )
																		self:animateToState( "default" )
																		element.gainFocusSFX = nil
																	end )
																	f8_local1:registerEventHandler( "show_arrows", function ( element, event )
																		self:animateToState( "focus" )
																		element.gainFocusSFX = CoD.SFX.MouseOver
																	end )
																	f8_local1:processEvent( {
																		name = "hide_arrows"
																	} )
																	f8_local1:addElement( self )
																	if controller then
																		f8_local3 = "left"
																		if not f8_local3 then
																		
																		else
																			if controller then
																				f8_local4 = f5_local24
																				if not f8_local4 then
																				
																				else
																					self:registerEventHandler( "button_" .. f8_local3, f8_local4 )
																					if not Engine.IsConsoleGame() then
																						f8_local1:registerEventHandler( "button_action", f8_local4 )
																						f8_local5 = LUI.UIButtonRepeater.new( "leftmouse", "button_action", f8_local1 )
																						f8_local5:disable()
																						f8_local5:registerEventHandler( "button_up", f8_local5.disable )
																						f8_local5:registerEventHandler( "button_over", f8_local5.enable )
																						f8_local5:registerEventHandler( "button_over_disable", f8_local5.disable )
																						f8_local1:addElement( f8_local5 )
																						if f5_local2 then
																							f8_local5:setMinDelay( 240 )
																						end
																					end
																					return f8_local1
																				end
																			end
																			f8_local4 = f5_local25
																		end
																	end
																	f8_local3 = "right"
																end
															end
															f8_local8 = 0
														end
													end
													f8_local8 = -1
												end
											end
											f8_local8 = -1
										end
									end
									f8_local8 = -1
								end
							end
							f8_local4 = "right"
						end
					end
					f8_local5 = 24
				end
			end
			f8_local5 = -3
		end
		
		self:addElement( f5_local26( "left", true ) )
		self:addElement( f5_local26( "right", false ) )
		if f5_arg1.button_left_func then
			self.properties.button_left_func = f5_arg1.button_left_func
		end
		if f5_arg1.button_right_func then
			self.properties.button_right_func = f5_arg1.button_right_func
		end
	end
	if f5_local2 then
		local f5_local26 = f5_local3 - 2
		if CoD.UseZombiesStyle then
			f5_local26 = f5_local3
		end
		local f5_local27 = f0_local0
		local f5_local28 = LUI.UIText.new()
		f5_local28.id = "content_text_label"
		f5_local28:setText( "Placeholder" )
		local f5_local29 = f5_local28
		local f5_local30 = f5_local28.registerAnimationState
		local f5_local31 = "default"
		local f5_local32 = CoD.ColorizeState
		local f5_local33 = f5_arg0.content_default_color
		local f5_local34 = {}
		local f5_local35 = f5_arg0.labelAlign
		if not f5_local35 then
			f5_local35 = LUI.Alignment.Center
		end
		f5_local34.alignment = f5_local35
		f5_local34.font = f5_local27.Font
		f5_local34.topAnchor = false
		f5_local34.bottomAnchor = false
		f5_local34.leftAnchor = false
		f5_local34.rightAnchor = false
		f5_local34.left = -f5_local0 / 2
		f5_local34.right = f5_local0 / 2
		f5_local34.top = f5_local26 - f5_local27.Height / 2
		f5_local34.bottom = f5_local26 + f5_local27.Height / 2
		f5_local34.glow = LUI.GlowState.None
		f5_local30( f5_local29, f5_local31, f5_local32( f5_local33, f5_local34 ) )
		if f5_local4 or f5_local5 then
			f5_local30 = f5_arg0.content_focus_color
			if not f5_local30 then
			
			else
				f5_local29 = CoD.UseZombiesStyle and LUI.GlowState.ElementColor or LUI.GlowState.Orange
				f5_local28:animateToState( "default" )
				f5_local28:registerAnimationState( "focus", CoD.ColorizeState( f5_local30, {
					glow = f5_local29
				} ) )
				f5_local28:registerAnimationState( "locked", CoD.ColorizeState( f5_arg0.content_lock_color, {
					glow = LUI.GlowState.None
				} ) )
				f5_local28:registerAnimationState( "disabled", CoD.ColorizeState( f5_arg0.text_disabled_color, {
					glow = LUI.GlowState.None
				} ) )
				f5_local28:registerAnimationState( "over_disabled", CoD.ColorizeState( f5_arg0.text_over_disabled_pulse_color, {
					glow = LUI.GlowState.None
				} ) )
				f5_local28:registerEventHandler( "button_over", MBh.AnimateToState( "focus" ) )
				f5_local28:registerEventHandler( "button_lock", MBh.AnimateToState( "locked" ) )
				f5_local28:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
				f5_local28:registerEventHandler( "button_over_disable", MBh.AnimateToState( "disabled" ) )
				f5_local28:registerEventHandler( "button_disable", MBh.AnimateToState( "disabled" ) )
				if not f5_local4 then
					f5_local28:registerEventHandler( "button_over_disable", MBh.AnimateToState( "over_disabled" ) )
				end
				f5_local28:registerEventHandler( "content_refresh", f0_local4 )
				f5_local28:registerEventHandler( "menu_create", f0_local4 )
				if f5_arg1.button_display_func then
					f5_local28.properties = f5_arg1 or {}
					f5_local28.properties.button_display_func = f5_arg1.button_display_func
					f0_local4( f5_local28, {} )
				end
				self:addElement( f5_local28 )
			end
		end
		f5_local30 = f5_arg0.content_focus_color_without_bg
	end
	if f5_local10 then
		local f5_local26 = f5_local3 - 2
		if CoD.UseZombiesStyle then
			f5_local26 = 0
		end
		local f5_local27 = LUI.UIElement.new()
		f5_local27.id = "slider"
		f5_local27:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			top = f5_local26 - f5_local12 / 2,
			bottom = f5_local26 + f5_local12 / 2,
			left = -f5_local11 / 2,
			right = f5_local11 / 2
		} )
		f5_local27:animateToState( "default" )
		local f5_local28 = LUI.UIImage.new()
		f5_local28.id = "borderTop"
		f5_local28:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = true,
			top = -3,
			bottom = -1,
			left = -3,
			right = 3,
			alpha = 0.35
		} )
		f5_local28:animateToState( "default" )
		f5_local27:addElement( f5_local28 )
		local f5_local30 = LUI.UIImage.new()
		f5_local30.id = "borderBottom"
		f5_local30:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 1,
			bottom = 3,
			left = -3,
			right = 3,
			alpha = 0.35
		} )
		f5_local30:animateToState( "default" )
		f5_local27:addElement( f5_local30 )
		local f5_local29 = LUI.UIImage.new()
		f5_local29.id = "borderLeft"
		f5_local29:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			top = -1,
			bottom = 1,
			left = -3,
			right = -1,
			alpha = 0.35
		} )
		f5_local29:animateToState( "default" )
		f5_local27:addElement( f5_local29 )
		local f5_local31 = LUI.UIImage.new()
		f5_local31.id = "borderRight"
		f5_local31:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = true,
			top = -1,
			bottom = 1,
			left = 1,
			right = 3,
			alpha = 0.35
		} )
		f5_local31:animateToState( "default" )
		f5_local27:addElement( f5_local31 )
		local f5_local32 = LUI.UIImage.new()
		f5_local32.id = "background"
		f5_local32:setHandleMouseButton( not Engine.IsConsoleGame() )
		f5_local32:registerAnimationState( "default", {
			material = RegisterMaterial( "s1_menu_slider_bar_segments_white" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			red = 0,
			green = 0,
			blue = 0,
			alpha = 0.2
		} )
		f5_local32:animateToState( "default" )
		f5_local27:addElement( f5_local32 )
		local f5_local33 = LUI.UIElement.new()
		f5_local33:setUseStencil( true )
		f5_local33.id = "fill"
		f5_local33:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			top = 1,
			bottom = 0,
			left = 0,
			right = f5_local11
		} )
		f5_local33:animateToState( "default" )
		f5_local27:addElement( f5_local33 )
		local f5_local34 = LUI.UIImage.new()
		f5_local34.id = "fillImage"
		f5_local34:registerAnimationState( "default", {
			material = RegisterMaterial( "s1_menu_slider_bar_segments_white" ),
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			top = 0,
			bottom = 0,
			left = 0,
			width = f5_local11
		} )
		f5_local34:registerAnimationState( "button_over", CoD.ColorizeState( f5_arg0.text_focus_color ) )
		f5_local34:registerAnimationState( "button_up", {
			red = 1,
			green = 1,
			blue = 1
		} )
		f5_local34:registerEventHandler( "button_over", MBh.AnimateToState( "button_over" ) )
		f5_local34:registerEventHandler( "button_up", MBh.AnimateToState( "button_up" ) )
		f5_local34:animateToState( "default" )
		f5_local33:addElement( f5_local34 )
		local f5_local35 = function ( f12_arg0, f12_arg1 )
			if f12_arg0.properties and f12_arg0.properties.button_display_func and f12_arg0.properties.slider_width then
				local f12_local0 = f12_arg0.properties.button_display_func()
				if f12_local0 == nil then
					f12_local0 = 0
				end
				f5_local33:registerAnimationState( "default", {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = true,
					left = 0,
					right = -1 * f12_arg0.properties.slider_width * (1 - f12_local0),
					top = 1,
					bottom = 0
				} )
				f5_local33:animateToState( "default", 0 )
			end
		end
		
		if not Engine.IsConsoleGame() and f5_arg1.button_display_func then
			f5_local32:registerEventHandler( "leftmousedown", function ( element, event )
				if not element.disabled then
					local f13_local0 = element:getWidth()
					local f13_local1, f13_local2, f13_local3, f13_local4 = element:getRect()
					f13_local1, f13_local2 = event.root:pixelsToUnits( f13_local1, f13_local2 )
					local f13_local5, f13_local6 = event.root:pixelsToUnits( event.x, event.y )
					local f13_local7 = (f13_local5 - f13_local1) / f13_local0
					local f13_local8 = f5_arg1.button_display_func()
					local f13_local9
					if f13_local8 < f13_local7 then
						f13_local9 = self.properties.button_right_func
						if not f13_local9 then
						
						else
							local f13_local10 = f13_local8
							local f13_local11 = nil
							while (f13_local7 - f13_local8) * (f13_local7 - f13_local10) > 0 do
								f13_local9( self, event )
								f13_local11 = f13_local10
								f13_local10 = f5_arg1.button_display_func()
								if f13_local11 == f13_local10 then
									break
								end
							end
							self:processEvent( {
								name = "content_refresh"
							}, event )
						end
					end
					f13_local9 = self.properties.button_left_func
				end
			end )
			f5_local32:registerEventHandler( "button_disable", function ( element, event )
				element.disabled = true
			end )
			f5_local32:registerEventHandler( "button_up", function ( element, event )
				element.disabled = false
			end )
		end
		f5_local27:registerEventHandler( "content_refresh", f5_local35 )
		f5_local27:registerEventHandler( "menu_create", f5_local35 )
		if f5_arg1.button_display_func then
			f5_local27.properties = f5_arg1 or {}
			f5_local27.properties.slider_width = f5_local11
			f5_local27.properties.button_display_func = f5_arg1.button_display_func
			f5_local35( f5_local27, {} )
		end
		self:addElement( f5_local27 )
	end
	if f5_local15 then
		local f5_local27 = LUI.MenuBuilder.buildItems( {
			type = "generic_input_field",
			properties = {
				textLeft = 0,
				textAlign = LUI.Alignment.Center,
				field_edited_func = f5_local16,
				max_length = f5_local17,
				password_field = f5_local18,
				verify_string = false,
				filter_profanity = false,
				help_value = "",
				field_name = f5_local21,
				keyboard_type = f5_local20,
				text_alignment = f5_local19
			}
		}, {} )
		f5_local27.id = "input"
		local f5_local30 = f5_local27
		local f5_local28 = f5_local27.registerAnimationState
		local f5_local29 = "default"
		local f5_local31 = {}
		local f5_local32 = f5_arg0.labelAlign
		if not f5_local32 then
			f5_local32 = LUI.Alignment.Center
		end
		f5_local31.alignment = f5_local32
		f5_local31.font = f0_local1.Font
		f5_local31.topAnchor = false
		f5_local31.bottomAnchor = false
		f5_local31.leftAnchor = false
		f5_local31.rightAnchor = false
		f5_local31.left = -f5_local0 / 2
		f5_local31.right = f5_local0 / 2
		f5_local31.top = f5_local3 - f0_local1.Height / 2
		f5_local31.bottom = f5_local3 + f0_local1.Height / 2
		f5_local31.alpha = 1
		f5_local28( f5_local30, f5_local29, f5_local31 )
		f5_local27:animateToState( "default" )
		f5_local27:registerEventHandler( "button_over", function ( element, event )
			MBh.AnimateToState( "focus" )
			element:processEvent( {
				name = "colorize",
				red = f5_arg0.content_focus_color.r,
				green = f5_arg0.content_focus_color.g,
				blue = f5_arg0.content_focus_color.b
			} )
		end )
		f5_local27:registerEventHandler( "button_up", function ( element, event )
			MBh.AnimateToState( "default" )
			element:processEvent( {
				name = "colorize",
				red = f5_arg0.content_default_color.r,
				green = f5_arg0.content_default_color.g,
				blue = f5_arg0.content_default_color.b
			} )
			element:processEvent( {
				name = "edit_unfocus"
			} )
		end )
		self:addElement( f5_local27 )
	end
	return self
end

local f0_local6 = function ( f18_arg0, f18_arg1 )
	local f18_local0 = f18_arg0.margin or 0
	local f18_local1 = f18_arg0.width or 50
	local f18_local2 = (f18_arg0.yOffset or 0) - 2
	local f18_local3 = -f18_local0 - f18_local1 / 2
	local f18_local4 = 5
	if Engine.IsRightToLeftLanguage() then
		f18_local3 = f18_local3 * -1
	end
	local self = LUI.UIImage.new()
	self.id = "checkbox"
	self.properties = {
		isVisible = true
	}
	local f18_local6 = {
		material = RegisterMaterial( "box_empty" ),
		topAnchor = false,
		bottomAnchor = false,
		top = f18_local2 - 6,
		bottom = f18_local2 + 6,
		left = f18_local3 - f18_local4,
		right = f18_local3 + f18_local4,
		alpha = 1
	}
	if Engine.IsRightToLeftLanguage() then
		f18_local6.leftAnchor = true
		f18_local6.rightAnchor = false
	else
		f18_local6.leftAnchor = false
		f18_local6.rightAnchor = true
	end
	self:registerAnimationState( "default", f18_local6 )
	self:animateToState( "default" )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerEventHandler( "show_checkbox", function ( element, event )
		element.properties.isVisible = true
		if event.showBox ~= nil then
			element.properties.isVisible = event.showBox
		end
		element:animateToState( element.properties.isVisible and "default" or "hidden", 0 )
	end )
	local f18_local7 = LUI.UIImage.new()
	f18_local7.id = "checkmark"
	f18_local7.properties = {
		isChecked = false
	}
	local f18_local8 = Colors.frontend_hilite
	if f18_arg0.negativeColor then
		f18_local8 = Colors.frontend_lowlite
	end
	f18_local7:registerAnimationState( "default", {
		material = RegisterMaterial( "white" ),
		color = f18_local8,
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 2,
		bottom = -2,
		left = 2,
		right = -2,
		alpha = 0
	} )
	f18_local7:animateToState( "default" )
	f18_local7:registerAnimationState( "checked", {
		alpha = 1
	} )
	f18_local7:registerEventHandler( "toggle_checked", function ( element, event )
		event.name = "set_checked"
		event.checkBox = not element.properties.isChecked
		element:processEvent( event )
	end )
	f18_local7:registerEventHandler( "set_checked", function ( element, event )
		element.properties.isChecked = true
		if event.checkBox ~= nil then
			element.properties.isChecked = event.checkBox
		end
		element:animateToState( element.properties.isChecked and "checked" or "default", 0 )
	end )
	self:addElement( f18_local7 )
	return self
end

function CommonButtonBackgroundFactory( f22_arg0 )
	if not f22_arg0.depth then
		local f22_local0 = CoD.Depths.Default
	end
	local f22_local1 = f22_arg0.whiteMaterial
	if not f22_local1 then
		f22_local1 = RegisterMaterial( "white_depth" )
	end
	local f22_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f22_local2.material = f22_local1
	f22_local2.alpha = 0
	local f22_local3 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f22_local3.material = f22_local1
	f22_local3.alpha = 0.25
	local f22_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f22_local4.material = f22_local1
	f22_local4.alpha = 0.25
	if CoD.UseZombiesStyle then
		f22_local2.left = CoD.ZombiesSpacing
		f22_local3.left = CoD.ZombiesSpacing
		f22_local2.top = CoD.ZombiesSpacing
		f22_local3.top = CoD.ZombiesSpacing
		f22_local2.right = -CoD.ZombiesSpacing
		f22_local3.right = -CoD.ZombiesSpacing
		f22_local2.bottom = -CoD.ZombiesSpacing
		f22_local3.bottom = -CoD.ZombiesSpacing
		f22_local2.color = CoD.ZombiesBkgColor
		f22_local3.color = f22_local2.color
		f22_local3.alpha = f22_local2.alpha
	end
	local self = LUI.UIImage.new( f22_local2 )
	self.id = "bg_common"
	self:registerAnimationState( "default", f22_local2 )
	self:registerAnimationState( "focus", f22_local3 )
	self:registerAnimationState( "focusedLowlight", f22_local4 )
	self:registerEventHandler( "button_over", MBh.AnimateToState( "focus", 0 ) )
	self:registerEventHandler( "button_over_disable", MBh.AnimateToState( "focus", 0 ) )
	self:registerEventHandler( "button_up", MBh.AnimateToState( "default", 250, true ) )
	self:registerEventHandler( "button_disable", MBh.AnimateToState( "default", 250, true ) )
	self:registerEventHandler( "visual_focused_lowlighted", MBh.AnimateToState( "focusedLowlight", 0 ) )
	return self
end

function addButtonBorder( f23_arg0 )
	local self = LUI.UIBackgroundPanel.new( nil, {
		borderAlpha = f23_arg0.borderAlpha
	} )
	self.id = "border"
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0
	} )
	self:animateToState( "default" )
	local f23_local1 = LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" )
	f23_local1.id = "border_highlight"
	self:addElement( f23_local1 )
	return self
end

function GradientButtonBackgroundFactory( f24_arg0 )
	local self = LUI.UIElement.new()
	self.id = "background"
	local f24_local1 = 1
	if f24_arg0.itemProps.backgroundHidden then
		f24_local1 = 0
	end
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = 0,
		bottom = 0,
		alpha = f24_local1
	} )
	self:animateToState( "default" )
	self:addElement( addButtonBorder( {
		borderAlpha = 0.45
	} ) )
	return self
end

function FlatButtonBackgroundFactory( f25_arg0 )
	local self = LUI.UIElement.new()
	self.id = "container"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	self:addElement( addButtonBorder( {
		borderAlpha = 0.45
	} ) )
	return self
end

function GlassButtonBackgroundFactory( f26_arg0 )
	local f26_local0 = f0_local2( "ghost_height", f26_arg0 ) or 0
	local f26_local1 = f0_local2( "ghost_width", f26_arg0 ) or 0
	local self = LUI.UIElement.new()
	self.id = "container"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = f26_local0,
		left = 0,
		right = f26_local1
	} )
	self:animateToState( "default" )
	self:addElement( addButtonBorder( {
		borderAlpha = 0.45
	} ) )
	local f26_local3 = LUI.UIImage.new()
	f26_local3.id = "lock"
	f26_local3:registerAnimationState( "default", CoD.ColorizeState( Colors.frontend_hilite, {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = -f0_local2( "lock_padding", f26_arg0 ),
		left = 0,
		right = -f26_local1,
		alpha = 0
	} ) )
	f26_local3:registerAnimationState( "visible", {
		alpha = 1
	} )
	f26_local3:animateToState( "default" )
	f26_local3:registerEventHandler( "button_lock", MBh.AnimateToState( "visible" ) )
	f26_local3:registerEventHandler( "button_unlock", MBh.AnimateToState( "default" ) )
	self:addElement( f26_local3 )
	if not f26_arg0.disablePadlock then
		local f26_local4 = f0_local2( "y_offset", f26_arg0 ) - 2
		local f26_local5 = LUI.UIImage.new()
		f26_local5.id = "padlock"
		local f26_local6 = {
			material = RegisterMaterial( "icon_lock_mini" ),
			topAnchor = true,
			bottomAnchor = false,
			top = f0_local2( "height", f26_arg0 ) / 2 + f26_local4 - f0_local2( "padlock_height", f26_arg0 ) / 2,
			bottom = f0_local2( "height", f26_arg0 ) / 2 + f26_local4 + f0_local2( "padlock_height", f26_arg0 ) / 2,
			alpha = 0
		}
		if Engine.IsRightToLeftLanguage() then
			f26_local6.leftAnchor = true
			f26_local6.rightAnchor = false
			f26_local6.left = f0_local2( "padlock_margin", f26_arg0 )
			f26_local6.right = f0_local2( "padlock_margin", f26_arg0 ) + f0_local2( "padlock_width", f26_arg0 )
		else
			f26_local6.leftAnchor = false
			f26_local6.rightAnchor = true
			f26_local6.left = -f0_local2( "padlock_margin", f26_arg0 ) - f0_local2( "padlock_width", f26_arg0 )
			f26_local6.right = -f0_local2( "padlock_margin", f26_arg0 )
		end
		f26_local5:registerAnimationState( "default", f26_local6 )
		f26_local5:animateToState( "default" )
		f26_local5:registerAnimationState( "visible", {
			alpha = 1,
			red = Colors.white.r,
			green = Colors.white.g,
			blue = Colors.white.b
		} )
		f26_local5:registerAnimationState( "visible_over", {
			alpha = 1,
			red = Colors.white.r,
			green = Colors.white.g,
			blue = Colors.white.b
		} )
		f26_local5:registerEventHandler( "button_over", MBh.AnimateToState( "default" ) )
		f26_local5:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
		f26_local5:registerEventHandler( "button_disable", MBh.AnimateToState( "visible" ) )
		f26_local5:registerEventHandler( "button_over_disable", MBh.AnimateToState( "visible_over" ) )
		self:addElement( f26_local5 )
	end
	return self
end

function MakeFocusGraphic( f27_arg0, f27_arg1, f27_arg2, f27_arg3, f27_arg4, f27_arg5 )
	local f27_local0 = {
		topAnchor = true,
		leftAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		top = f27_arg0,
		left = f27_arg1,
		width = f27_arg3,
		height = f27_arg2,
		material = RegisterMaterial( f27_arg4 ),
		alpha = 0
	}
	local f27_local1 = {
		alpha = f27_arg5 or 1
	}
	local self = LUI.UIImage.new( f27_local0 )
	self:registerAnimationState( "focus", f27_local1 )
	self:registerEventHandler( "button_over", MBh.AnimateToState( "focus", 0 ) )
	self:registerEventHandler( "button_over_disable", MBh.AnimateToState( "focus", 0 ) )
	self:registerEventHandler( "button_up", MBh.AnimateToState( "default", 0 ) )
	self:registerEventHandler( "button_disable", MBh.AnimateToState( "default", 0 ) )
	return self
end

LUI.UIGenericButton.new = function ( f28_arg0, f28_arg1, f28_arg2 )
	if not f28_arg1 then
		f28_arg1 = {}
	end
	local f28_local0 = f28_arg1.childNum
	if not f28_arg2 then
		f28_arg2 = f28_local0 or 0
	end
	local f28_local1 = nil
	local f28_local2 = f28_arg1.style
	if not f28_local2 then
		f28_local2 = GenericButtonSettings.Styles.GradientButton
	end
	local f28_local3 = f28_arg1.variant
	if not f28_local3 then
		f28_local3 = GenericButtonSettings.Variants.Plain
	end
	local f28_local4 = f28_local3 == GenericButtonSettings.Variants.Checkbox
	local f28_local5 = f28_local3 == GenericButtonSettings.Variants.Plain
	local f28_local6 = f28_local3 == GenericButtonSettings.Variants.Info
	local f28_local7 = f28_local3 == GenericButtonSettings.Variants.Select
	local f28_local8 = f28_local3 == GenericButtonSettings.Variants.Slider
	local f28_local9 = f28_local3 == GenericButtonSettings.Variants.Input
	local f28_local10 = f28_local8 or f28_local7 or f28_local6 or f28_local9
	local f28_local11 = false
	if f28_local2 == GenericButtonSettings.Styles.FlatButton then
		f28_local1 = f28_arg1.substyle or GenericButtonSettings.Styles.FlatButton.SubStyles.Default
	elseif f28_local2 == GenericButtonSettings.Styles.GlassButton then
		f28_local1 = f28_arg1.substyle or GenericButtonSettings.Styles.GlassButton.SubStyles.Default
	end
	if not f28_local1 then
		f28_local1 = {}
	end
	local f28_local12 = {
		style = f28_local2,
		substyle = f28_local1,
		itemProps = f28_arg1
	}
	local self = LUI.UIButton.new()
	self.id = f28_arg1.id or "UIGenericButton"
	self.properties = self.properties or {}
	local f28_local14 = self
	local f28_local15 = self.registerAnimationState
	local f28_local16 = "default"
	local f28_local17 = {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = f0_local2( "height", f28_local12 )
	}
	local f28_local18
	if f28_local2 == GenericButtonSettings.Styles.GradientButton then
		f28_local18 = -f0_local2( "focus_animation_distance", f28_local12 )
		if not f28_local18 then
		
		else
			f28_local17.right = f28_local18
			f28_local17.left = 0
			f28_local15( f28_local14, f28_local16, f28_local17 )
			self:animateToState( "default" )
			f28_local15 = LUI.UIElement.new()
			f28_local15.id = "button"
			self:addElement( f28_local15 )
			f28_local14 = not f0_local2( "disable_height_guard", f28_local12 )
			if f28_local11 then
				f28_local17 = f28_local15
				f28_local16 = f28_local15.registerAnimationState
				f28_local18 = "default"
				local f28_local19 = {
					leftAnchor = true,
					rightAnchor = false,
					topAnchor = true,
					bottomAnchor = not f28_local14,
					top = 0
				}
				local f28_local20
				if f28_local14 then
					f28_local20 = f0_local2( "height", f28_local12 )
					if not f28_local20 then
					
					else
						f28_local19.bottom = f28_local20
						f28_local19.left = -f0_local2( "lt_cap_width", f28_local12 ) - f0_local2( "rt_cap_width", f28_local12 )
						f28_local19.right = 0
						f28_local16( f28_local17, f28_local18, f28_local19 )
						f28_local17 = f28_local15
						f28_local16 = f28_local15.registerAnimationState
						f28_local18 = "ready"
						f28_local19 = {
							leftAnchor = true,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = not f28_local14,
							left = 0,
							right = 0,
							top = 0
						}
						if f28_local14 then
							f28_local20 = f0_local2( "height", f28_local12 )
							if not f28_local20 then
							
							else
								f28_local19.bottom = f28_local20
								f28_local16( f28_local17, f28_local18, f28_local19 )
								f28_local17 = MBh.AnimateSequence( {
									{
										"default",
										0,
										false,
										false
									},
									{
										"ready",
										f0_local2( "slide_in_min_duration", f28_local12 ) + f0_local2( "slide_in_duration_step", f28_local12 ) * f28_arg2,
										false,
										true
									}
								} )
								f28_local17( f28_local15, {} )
								if f28_arg2 == 1 then
									Engine.PlaySound( CoD.SFX.ChangeScreen )
								end
							end
						end
						f28_local20 = 0
					end
				end
				f28_local20 = 0
			else
				f28_local17 = f28_local15
				f28_local16 = f28_local15.registerAnimationState
				f28_local18 = "default"
				local f28_local19 = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = not f28_local14,
					left = 0,
					right = 0,
					top = 0
				}
				local f28_local20
				if f28_local14 then
					f28_local20 = f0_local2( "height", f28_local12 )
					if not f28_local20 then
					
					else
						f28_local19.bottom = f28_local20
						f28_local16( f28_local17, f28_local18, f28_local19 )
						f28_local15:animateToState( "default" )
					end
				end
				f28_local20 = 0
			end
			f28_local16 = {
				style = f28_local2,
				substyle = f28_local1,
				itemProps = f28_arg1,
				useActionButton = f28_local6 or f28_local5 or f28_local9
			}
			f28_local17 = assert
			if f0_local2( "force_disable_action_button", f28_local12 ) then
				f28_local18 = not f0_local2( "force_enable_action_button", f28_local12 )
			else
				f28_local18 = true
			end
			f28_local17( f28_local18, "Trying to force enable and force disable the button prompt." )
			f28_local17 = f28_local16.useActionButton
			if f28_local17 then
				f28_local17 = not f0_local2( "force_disable_action_button", f28_local12 )
			end
			f28_local16.useActionButton = f28_local17
			f28_local17 = f28_local16.useActionButton
			if not f28_local17 then
				f28_local17 = f0_local2( "force_enable_action_button", f28_local12 )
			end
			f28_local16.useActionButton = f28_local17
			f28_local17 = f28_local16.useActionButton
			if f28_local17 then
				f28_local17 = Engine.IsConsoleGame()
				if not f28_local17 then
					f28_local17 = Engine.IsGamepadEnabled()
				end
			end
			f28_local16.useActionButton = f28_local17
			if not f28_local5 and not f28_local6 and not f28_local9 then
				f28_local17 = f0_local2( "force_enable_action_button", f28_local12 )
				if f28_local17 then
				
				else
					f28_local16.extendOnFocus = f28_local17
					f28_local16.disablePadlock = f0_local2( "disable_padlock", f28_local12 )
					f28_local16.actionButtonMargin = f0_local2( "action_button_margin", f28_local12 )
					f28_local15:addElement( CommonButtonBackgroundFactory( f28_local16 ) )
					if f28_local2 == GenericButtonSettings.Styles.GradientButton then
						f28_local15:addElement( GradientButtonBackgroundFactory( f28_local16 ) )
					elseif f28_local2 == GenericButtonSettings.Styles.FlatButton then
						f28_local15:addElement( FlatButtonBackgroundFactory( f28_local16 ) )
					elseif f28_local2 == GenericButtonSettings.Styles.GlassButton then
						f28_local15:addElement( GlassButtonBackgroundFactory( f28_local16 ) )
					end
					if CoD.UseZombiesStyle then
						if f0_local2( "zombiesDisableFocusGraphic", f28_local12 ) then
							f28_arg1.text_padding_without_content = GenericButtonSettings.Common.text_padding_with_content
						end
						if not f28_local10 and (not (f0_local2( "text_align_without_content", f28_local12 ) == LUI.Alignment.Left) or f0_local2( "text_padding_without_content", f28_local12 ) == CoD.ZombiesFocusGraphicPadding) then
							local f28_local21 = 118
							local f28_local22 = MakeFocusGraphic( -50, -10, f28_local21, f28_local21 * 332 / 168, "ui_menu_splatter_zm" )
							f28_local15:addElement( f28_local22 )
							f28_local22:setPriority( -1000 )
							local f28_local23 = 70
							f28_local15:addElement( MakeFocusGraphic( -16, -35, f28_local23, f28_local23 * 228 / 100, "ui_menu_highlight_zm" ) )
						end
					end
					f28_local18 = {
						yOffset = f0_local2( "y_offset", f28_local12 ),
						text_focus_color = f0_local2( "text_focus_color", f28_local12 ),
						text_lock_color = f0_local2( "text_lock_color", f28_local12 ),
						text_default_color = f0_local2( "text_default_color", f28_local12 ),
						text_disabled_color = f0_local2( "text_disabled_color", f28_local12 ),
						text_over_disabled_color = f0_local2( "text_over_disabled_color", f28_local12 ),
						text_over_disabled_pulse_color = f0_local2( "text_over_disabled_pulse_color", f28_local12 ),
						overDisabledAnimationDuration = f0_local2( "over_disabled_animation_duration", f28_local12 )
					}
					if f28_local10 then
						f28_local18.padding = f0_local2( "text_padding_with_content", f28_local12 )
						f28_local18.align = f0_local2( "text_align_with_content", f28_local12 )
					else
						f28_local18.padding = f0_local2( "text_padding_without_content", f28_local12 )
						f28_local18.align = f0_local2( "text_align_without_content", f28_local12 )
					end
					f28_local18.align = LUI.AdjustAlignmentForLanguage( f28_local18.align )
					if f28_local2 == GenericButtonSettings.Styles.FlatButton or f28_local2 == GenericButtonSettings.Styles.GlassButton then
						f28_local18.additional_handlers = {
							button_lock = function ( f29_arg0, f29_arg1 )
								if not Engine.IsConsoleGame() then
									self.m_ignoreMouseFocus = true
									if not Engine.IsGamepadEnabled() then
										self:processEvent( {
											name = "lose_focus",
											immediate = true
										} )
										self.m_ignoreMouseFocus = true
										self.m_mouseOver = nil
									end
								end
								f29_arg0:animateToState( "locked" )
							end,
							button_unlock = function ( f30_arg0, f30_arg1 )
								if not f30_arg1.graphicsOnly then
									if self.disabled then
										return 
									end
									f30_arg0:animateToState( "default" )
									if not Engine.IsConsoleGame() then
										self.m_ignoreMouseFocus = false
										if not Engine.IsGamepadEnabled() then
											self.m_focusable = true
										end
									end
									self:processEvent( {
										name = "button_up",
										immediate = true,
										dispatchChildren = true
									} )
								end
							end
						}
					end
					self.textLabel = f0_local3( f28_local18, f28_arg1.button_text, self )
					self.setText = function ( f31_arg0, f31_arg1 )
						self.textLabel:setText( f31_arg1 )
					end
					
					f28_local15:addElement( self.textLabel )
					if f28_local10 then
						local f28_local19 = {
							align = f28_local18.align
						}
						local f28_local20
						if not f28_local8 then
							f28_local20 = not f28_local9
						else
							f28_local20 = false
						end
						f28_local19.useText = f28_local20
						f28_local19.useInput = f28_local9
						f28_local19.field_edited_func = f0_local2( "field_edited_func", f28_local12 )
						f28_local19.max_length = f0_local2( "max_length", f28_local12 )
						f28_local19.password_field = f0_local2( "password_field", f28_local12 )
						f28_local19.keyboard_type = f0_local2( "keyboard_type", f28_local12 )
						f28_local19.field_name = f0_local2( "field_name", f28_local12 )
						f28_local19.text_alignment = f0_local2( "text_alignment", f28_local12 )
						f28_local19.useBackground = false
						if not f28_local6 then
							f28_local20 = not f28_local9
						else
							f28_local20 = false
						end
						f28_local19.useArrows = f28_local20
						f28_local19.arrowsMargin = f0_local2( "content_arrows_margin", f28_local12 )
						f28_local19.useSlider = f28_local8
						f28_local19.sliderWidth = f0_local2( "content_slider_width", f28_local12 )
						f28_local19.sliderHeight = f0_local2( "content_slider_height", f28_local12 )
						f28_local20 = f28_local19.useBackground
						if f28_local20 then
							f28_local20 = f28_local2 == GenericButtonSettings.Styles.GradientButton
						end
						f28_local19.useCap = f28_local20
						f28_local19.margin = f0_local2( "content_margin", f28_local12 )
						f28_local19.width = f0_local2( "content_width", f28_local12 )
						f28_local19.yOffset = f0_local2( "y_offset", f28_local12 )
						f28_local19.backgroundMarginTop = f0_local2( "content_background_margin_top", f28_local12 )
						f28_local19.backgroundMarginBottom = f0_local2( "content_background_margin_bottom", f28_local12 )
						f28_local19.capWidth = f0_local2( "content_cap_width", f28_local12 )
						f28_local19.labelAlign = f0_local2( "label_align", f28_local12 )
						f28_local19.text_focus_color = f0_local2( "text_focus_color", f28_local12 )
						f28_local19.content_default_color = f0_local2( "content_default_color", f28_local12 )
						f28_local19.content_lock_color = f0_local2( "content_lock_color", f28_local12 )
						f28_local19.content_focus_color = f0_local2( "content_focus_color", f28_local12 )
						f28_local19.content_focus_color_without_bg = f0_local2( "content_focus_color_without_bg", f28_local12 )
						f28_local19.text_disabled_color = f0_local2( "text_disabled_color", f28_local12 )
						f28_local19.text_over_disabled_color = f0_local2( "text_over_disabled_color", f28_local12 )
						f28_local19.text_over_disabled_pulse_color = f0_local2( "text_over_disabled_pulse_color", f28_local12 )
						if f28_local2 == GenericButtonSettings.Styles.FlatButton then
							f28_local20 = f0_local2( "background_bypass", f28_local12 )
						else
							f28_local20 = false
						end
						f28_local19.useBackgroundBypass = f28_local20
						f28_local15:addElement( f0_local5( f28_local19, f28_arg1 ) )
					elseif f28_local4 then
						f28_local15:addElement( f0_local6( {
							margin = f0_local2( "content_margin", f28_local12 ),
							width = f0_local2( "content_width", f28_local12 ),
							yOffset = f0_local2( "y_offset", f28_local12 ),
							negativeColor = f0_local2( "negative_color", f28_local12 )
						}, f28_arg1 ) )
					end
					local f28_local19 = function ( f32_arg0, f32_arg1 )
						if f32_arg0.properties.desc_text then
							local f32_local0 = ""
							if type( f32_arg0.properties.desc_text ) == "string" then
								f32_local0 = f32_arg0.properties.desc_text
							elseif type( f32_arg0.properties.desc_text ) == "function" then
								f32_local0 = f32_arg0.properties:desc_text( f32_arg1 )
								assert( type( f32_local0 ) == "string" )
							end
							f32_arg0:dispatchEventToRoot( {
								name = "set_button_info_text",
								text = f32_local0,
								immediate = true
							} )
						end
					end
					
					self.properties.desc_text = f28_arg1.desc_text
					self.properties.button_over_func = f28_arg1.button_over_func
					self:registerEventHandler( "button_over", function ( element, event )
						if Engine.IsDevelopmentBuild then
							Engine.OnButtonOverName( element.id )
						end
						f28_local19( element, event )
						if element.properties.button_over_func then
							element.properties:button_over_func( event )
						end
						if f28_local10 and not f28_local6 then
							element:processEvent( {
								name = "show_arrows"
							} )
						end
					end )
					self.properties.button_up_func = f28_arg1.button_up_func
					self:registerEventHandler( "button_up", function ( element, event )
						if element.properties.button_up_func then
							element.properties:button_up_func( event )
						end
						if f28_local10 and not f28_local6 then
							element:processEvent( {
								name = "hide_arrows"
							} )
						end
					end )
					self.properties.button_action_func = f28_arg1.button_action_func
					self:registerEventHandler( "button_action", function ( element, event )
						if not element:isClosed() and not element:isInFocus() then
							element:dispatchEventToRoot( {
								name = "lose_focus",
								controller = event.controller,
								immediate = true
							} )
							element:processEvent( {
								name = "gain_focus",
								controller = event.controller,
								immediate = true
							} )
						end
						if f28_local4 then
							element:processEvent( {
								name = "toggle_checked"
							} )
						end
						if f28_local9 and not event.mouse then
							element:dispatchEventToChildren( event )
						end
						if element.properties.button_action_func then
							element.properties:button_action_func( event )
							if f28_local2 == GenericButtonSettings.Styles.FlatButton and f0_local2( "use_locking", f28_local12 ) then
								element:processEvent( {
									name = "button_lock",
									dispatchChildren = true
								} )
							end
						end
					end )
					if f28_local2 == GenericButtonSettings.Styles.FlatButton and f0_local2( "use_locking", f28_local12 ) then
						self:registerEventHandler( "restore_focus", function ( element, event )
							element:processEvent( {
								name = "button_unlock",
								dispatchChildren = true
							} )
							return LUI.UIElement.restoreFocus( element, event )
						end )
					end
					self.properties.button_over_disable_func = f28_arg1.button_over_disable_func
					self:registerEventHandler( "button_over_disable", function ( element, event )
						f28_local19( element, event )
						if element.properties.button_over_disable_func then
							element.properties:button_over_disable_func( event )
						end
						if f28_local10 and not f28_local6 then
							element:processEvent( {
								name = "hide_arrows"
							} )
						end
					end )
					self:registerEventHandler( "lose_focus", function ( element, event )
						LUI.UIElement.loseFocus( element, event )
						if element.disabled then
							element:processEvent( {
								name = "button_disable",
								dispatchChildren = true
							} )
						else
							local f38_local0 = element.m_ignoreMouseFocus
							if f38_local0 then
								f38_local0 = event.focusType == FocusType.MouseOver
							end
							if not f38_local0 then
								element:processEvent( {
									name = "button_up",
									dispatchChildren = true
								} )
							end
						end
					end )
					local f28_local20 = Engine.GetCurrentLanguage() == 16
					local f28_local21 = function ( f39_arg0 )
						if f28_local20 then
							f39_arg0.leftAnchor = true
							f39_arg0.left = 10
						else
							f39_arg0.rightAnchor = true
							f39_arg0.right = -10
						end
						return f39_arg0
					end
					
					if f28_arg1.canShowRestricted then
						local f28_local24 = LUI.UIImage.new()
						f28_local24:registerAnimationState( "default", f28_local21( {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							width = 20,
							height = 20,
							material = RegisterMaterial( CoD.Material.RestrictedIcon ),
							alpha = 0
						} ) )
						f28_local24:registerAnimationState( "visible", {
							alpha = 1
						} )
						f28_local24:animateToState( "default" )
						self:addElement( f28_local24 )
						f28_local24:registerEventHandler( "update_restricted", function ( element, event )
							local f40_local0 = "default"
							if event.isRestricted then
								f40_local0 = "visible"
							end
							element:animateToState( f40_local0, 0 )
						end )
					end
					if f28_arg1.canShowCODPoints and CoDPoints.Enabled() then
						local f28_local24 = LUI.UIImage.new()
						local f28_local22 = LUI.UIText.new()
						local f28_local23 = f28_local21( {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							width = 20,
							height = 20,
							material = RegisterMaterial( CoD.Material.CoDPoints ),
							alpha = 0
						} )
						local f28_local25 = {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = true,
							rightAnchor = true,
							left = 35,
							right = -35,
							height = f0_local0.Height,
							font = f0_local0.Font
						}
						local f28_local26
						if f28_local20 then
							f28_local26 = LUI.Alignment.Left
							if not f28_local26 then
							
							else
								f28_local25.alignment = f28_local26
								f28_local25.color = Colors.generic_button_text_focus_color
								f28_local25.alpha = 0
								f28_local24:registerAnimationState( "default", f28_local23 )
								f28_local22:registerAnimationState( "default", f28_local25 )
								f28_local24:animateToState( "default" )
								f28_local22:animateToState( "default" )
								self:addElement( f28_local24 )
								self:addElement( f28_local22 )
								f28_local22:registerEventHandler( "update_cod_points", function ( element, event )
									element:setText( event.codPoints or "" )
									element:setAlpha( event.codPoints and 1 or 0 )
								end )
								f28_local24:registerEventHandler( "update_cod_points", function ( element, event )
									element:setAlpha( event.codPoints and 1 or 0 )
								end )
							end
						end
						f28_local26 = LUI.Alignment.Right
					end
					local f28_local24 = false
					if f28_arg1.canShowNewSticker and LUI.InventoryUtils.GetAnyItemNewStickerState() then
						for f28_local26, f28_local27 in pairs( Cac.BreadcrumbCategoryIndex ) do
							if f28_local27 ~= Cac.BreadcrumbCategoryIndex.Primary_Camo and f28_local27 ~= Cac.BreadcrumbCategoryIndex.Secondary_Camo and f28_local27 ~= Cac.BreadcrumbCategoryIndex.Primary_Reticle and f28_local27 ~= Cac.BreadcrumbCategoryIndex.Secondary_Reticle and f28_local27 ~= Cac.BreadcrumbCategoryIndex.StreakModules and LUI.InventoryUtils.GetCategoryNewStickerState( f28_local27 ) then
								f28_local24 = true
							end
						end
					elseif f28_arg1.shouldShowNewStoreSticker then
						f28_local24 = true
					end
					if f28_local24 then
						local f28_local22 = LUI.UIImage.new()
						local f28_local23 = {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							width = 20,
							height = 20,
							material = RegisterMaterial( CoD.Material.NewSticker ),
							alpha = 1
						}
						local f28_local25 = {
							alpha = 0
						}
						f28_local22:registerAnimationState( "default", f28_local21( f28_local23 ) )
						f28_local22:registerAnimationState( "hidden", f28_local25 )
						f28_local22:animateToState( "default" )
						self:addElement( f28_local22 )
						if f28_arg1.newStickerUpdateFunction ~= nil then
							f28_local22:registerEventHandler( "update_new_sticker", f28_arg1.newStickerUpdateFunction )
							f28_arg1.newStickerUpdateFunction( f28_local22 )
						end
					end
					if f28_arg1.canShowDlcLocked then
						local f28_local22 = LUI.UIImage.new()
						f28_local22:registerAnimationState( "default", f28_local21( {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							width = 20,
							height = 20,
							material = RegisterMaterial( CoD.Material.DlcLockedIcon ),
							alpha = 0
						} ) )
						f28_local22:registerAnimationState( "visible", {
							alpha = 1
						} )
						f28_local22:animateToState( "default" )
						self:addElement( f28_local22 )
						f28_local22:registerEventHandler( "update_dlc_lock", function ( element, event )
							local f43_local0 = "default"
							if event.isDlcLocked then
								f43_local0 = "visible"
							end
							element:animateToState( f43_local0, 0 )
						end )
					end
					if f28_arg1.canShowLocked then
						local f28_local22 = LUI.UIImage.new()
						f28_local22:registerAnimationState( "default", f28_local21( {
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = false,
							width = 40,
							height = 40,
							material = RegisterMaterial( CoD.Material.LockedIcon ),
							alpha = 0
						} ) )
						f28_local22:registerAnimationState( "visible", {
							alpha = 1
						} )
						f28_local22:animateToState( "default" )
						self:addElement( f28_local22 )
						f28_local22:registerEventHandler( "update_lock", function ( element, event )
							local f44_local0 = "default"
							if event.isLocked then
								f44_local0 = "visible"
							end
							element:animateToState( f44_local0, 0 )
						end )
					end
					if f28_arg1.canShowLoadingIcon then
						local f28_local22 = f0_local2( "loading_icon_height", f28_local12 )
						local f28_local25 = LUI.UIImage.new( {
							material = RegisterMaterial( CoD.Material.LoadingAnim ),
							topAnchor = false,
							bottomAnchor = false,
							leftAnchor = false,
							rightAnchor = true,
							left = f0_local2( "loading_icon_margin", f28_local12 ),
							width = f28_local22,
							top = -0.5 * f28_local22,
							height = f28_local22,
							alpha = 0
						} )
						f28_local25.id = "loadingImage"
						f28_local25:registerAnimationState( "shown", {
							alpha = 1
						} )
						f28_local25:registerEventHandler( "enable", MBh.AnimateToState( "default" ) )
						f28_local25:registerEventHandler( "disable", MBh.AnimateToState( "shown" ) )
						if self.disabled then
							f28_local25:animateToState( "shown" )
						end
						self:addElement( f28_local25 )
					end
					return self
				end
			end
			f28_local17 = not f0_local2( "force_disable_action_button", f28_local12 )
		end
	end
	f28_local18 = 0
end

LUI.MenuBuilder.registerType( "UIGenericButton", LUI.UIGenericButton.new )
LockTable( _M )
