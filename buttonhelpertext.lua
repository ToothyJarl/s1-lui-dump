local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( "Registering " .. _NAME )
require( "LUI.common_menus.FriendsWidget" )
f0_local0 = nil
if Engine.IsZombiesMode() then
	f0_local0 = CoD.TextSettings.zmHeaderFont
else
	f0_local0 = CoD.TextSettings.TitleFontSmall
end
function OnHelp( f1_arg0, f1_arg1 )
	Engine.Help()
end

function UpdateSignInText( f2_arg0 )
	local f2_local0 = nil
	local f2_local1 = Engine.GetSignedInAsController()
	if f2_local1 >= 0 then
		f2_local0 = Engine.Localize( "@XBOXLIVE_SIGNEDINAS", Engine.MarkLocalized( Engine.GetUsernameByController( f2_local1 ) ) )
	else
		f2_local0 = Engine.Localize( "@XBOXLIVE_NOTSIGNEDIN" )
	end
	f2_arg0:setText( f2_local0 )
end

function AddSignInText( f3_arg0 )
	if f3_arg0.signInText == nil then
		local f3_local0 = f0_local0
		local f3_local1 = CoD.CreateState( 75, 12, 500, 12 + f3_local0.Height, CoD.AnchorTypes.TopLeft )
		f3_local1.font = f3_local0.Font
		f3_local1.alignment = LUI.Alignment.Left
		f3_local1.red = Colors.s1.text_unfocused.r
		f3_local1.green = Colors.s1.text_unfocused.g
		f3_local1.blue = Colors.s1.text_unfocused.b
		
		local signInText = LUI.UIText.new( f3_local1 )
		signInText:setTextStyle( CoD.TextStyle.ForceUpperCase )
		signInText:registerEventHandler( "live_connection", UpdateSignInText )
		f3_arg0:addElement( signInText )
		f3_arg0.signInText = signInText
		
		if Engine.IsZombiesMode() then
			local f3_local3 = LUI.UITimer.new( 1000, "update_zombies_sign_in" )
			f3_local3.id = "update_zombies_sign_in_timer"
			signInText:addElement( f3_local3 )
			signInText:registerEventHandler( "update_zombies_sign_in", UpdateSignInText )
		end
	end
	UpdateSignInText( f3_arg0.signInText )
end

f0_local1 = function ( f4_arg0, f4_arg1 )
	if Engine.IsMultiplayer() then
		SetWaitingForNetworkType( WaitingForNetworkType.None )
	end
	Engine.Exec( "xswitchuser", f4_arg1.controller )
end

function AddSignInAndSwitchUserHelp( f5_arg0 )
	f5_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addSwitchUserButton )
	f5_arg0:processEvent( {
		name = "add_sign_in_text"
	} )
end

CommonEvents = {
	addSelectButton = {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@LUA_MENU_SELECT" ),
		side = "right",
		clickable = true,
		showMouseHelp = true,
		priority = -1000
	},
	removeSelectButton = {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = ""
	},
	addBackButton = {
		name = "add_button_helper_text",
		button_ref = "button_secondary",
		helper_text = Engine.Localize( "@LUA_MENU_BACK" ),
		side = "right",
		clickable = true,
		priority = -2000
	},
	addFriendsButton = {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = Engine.Localize( "@LUA_MENU_FRIENDS" ),
		side = "right",
		clickable = true,
		priority = -1000,
		func = LUI.FriendsWidget.OpenFriends
	},
	removeFriendsButton = {
		name = "add_button_helper_text",
		button_ref = "button_alt2",
		helper_text = ""
	},
	addGameSummaryButton = {
		name = "add_button_helper_text",
		button_ref = "button_select",
		helper_text = Engine.Localize( "@LUA_MENU_MATCH_SUMMARY" ),
		side = "right",
		clickable = true
	},
	addRightStickButton = {
		name = "add_button_helper_text",
		button_ref = "button_right_stick",
		helper_text = Engine.Localize( "@LUA_MENU_ROTATE" ),
		side = "right",
		clickable = false
	},
	removeRightStickButton = {
		name = "add_button_helper_text",
		button_ref = "button_right_stick",
		helper_text = ""
	},
	addHelpButton = {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = Engine.Localize( "@LUA_MENU_HELP_CAPS" ),
		side = "right",
		clickable = true,
		priority = -500,
		func = OnHelp
	},
	addSwitchUserButton = {
		name = "add_button_helper_text",
		button_ref = "button_select",
		helper_text = Engine.Localize( "@LUA_MENU_SWITCH_USER" ),
		side = "right",
		clickable = true,
		priority = -500,
		func = f0_local1
	},
	addRestrictedHelp = {
		name = "add_button_helper_text",
		id = "restricted",
		image_name = CoD.Material.RestrictedIcon,
		helper_text = Engine.Localize( "@LUA_MENU_RESTRICTED" ),
		side = "top_right",
		clickable = false,
		priority = -1000
	},
	removeRestrictedHelp = {
		name = "add_button_helper_text",
		id = "restricted",
		image_name = CoD.Material.RestrictedIcon,
		helper_text = "",
		side = "top_right",
		clickable = false,
		priority = -1000
	}
}
function AddHelperTextObject( f6_arg0, f6_arg1, f6_arg2, f6_arg3 )
	local f6_local0 = assert
	local f6_local1 = f6_arg1.button_ref
	if not f6_local1 then
		f6_local1 = f6_arg1.image_name and f6_arg1.id
	end
	f6_local0( f6_local1 )
	assert( f6_arg1.helper_text or f6_arg1.helper_text_func )
	f6_local0 = nil
	f6_local1 = f6_arg1.func or f6_arg2
	local f6_local2 = f6_arg1.helper_text
	if not f6_local2 then
		f6_local2 = f6_arg1.helper_text_func()
	end
	if f6_arg1.side and f6_arg1.side == "left" then
		f6_local0 = f6_arg0:getChildById( "left_button_helper_list_id" )
	elseif f6_arg1.side and f6_arg1.side == "top_right" then
		local f6_local3 = f6_arg0:getParent()
		local f6_local4 = f6_local3:getParent()
		local f6_local5 = f6_local4:getChildById( "top_button_helper_text_main_id" )
		local f6_local6 = f6_local5:getChildById( "top_container" )
		f6_local0 = f6_local6:getChildById( "top_right_button_helper_list_id" )
	else
		f6_local0 = f6_arg0:getChildById( "right_button_helper_list_id" )
	end
	assert( f6_local0 )
	local f6_local3 = (f6_arg1.button_ref or f6_arg1.id) .. "_id"
	local f6_local4 = f6_local0:getChildById( f6_local3 )
	if f6_local4 and f6_local2 ~= f6_local4.currentText then
		f6_local4:close()
		f6_local4 = nil
	end
	if not f6_local4 and f6_local2 ~= "" then
		f6_local4 = helper_text_item( f6_arg1.button_ref2 and ButtonMap[f6_arg1.button_ref2] or nil, f6_local2, f6_arg1.button_ref and ButtonMap[f6_arg1.button_ref] or nil, f6_arg1.width, f6_arg1.priority, f6_arg1.ignorePopups or false, f6_arg1.image_name, f6_arg1.glow, f6_arg3, f6_arg1.clickable, false, f6_arg1.showMouseHelp )
		f6_local4.id = f6_local3
		if f6_arg1.clickable == true and ButtonMap[f6_arg1.button_ref] then
			f6_local4.triggers_event = f6_arg1.button_ref
		end
		if Engine.IsConsoleGame() then
			f6_local4:makeNotFocusable()
		end
		f6_local0:addElement( f6_local4 )
	end
	if f6_local4 then
		if f6_local4.bindButton and f6_local1 ~= f6_local4.bindButton.func then
			f6_local4.bindButton:close()
			f6_local4.bindButton = nil
		end
		if not f6_local4.bindButton and f6_local1 then
			f6_local4.bindButton = LUI.UIBindButton.new()
			f6_local4.bindButton:registerEventHandler( f6_arg1.button_ref, f6_local1 )
			f6_local4.bindButton.func = f6_local1
			f6_local4:addElement( f6_local4.bindButton )
		end
	end
end

function ClearHelperTextObjects( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg1.side == "all"
	if f7_arg1.side == "left" or f7_local0 then
		local f7_local1 = f7_arg0:getChildById( "left_button_helper_list_id" )
		f7_local1:closeChildren()
	end
	if f7_arg1.side == "top_right" or f7_local0 then
		local f7_local1 = f7_arg0:getParent()
		local f7_local2 = f7_local1:getParent()
		local f7_local3 = f7_local2:getChildById( "top_button_helper_text_main_id" )
		local f7_local4 = f7_local3:getChildById( "top_container" )
		local f7_local5 = f7_local4:getChildById( "top_right_button_helper_list_id" )
		f7_local5:closeChildren()
	end
	if f7_arg1.side == "right" or f7_local0 then
		local f7_local1 = f7_arg0:getChildById( "right_button_helper_list_id" )
		f7_local1:closeChildren()
	end
	return true
end

function sendButtonEvent( f8_arg0, f8_arg1 )
	if f8_arg0.triggers_event and f8_arg1.mouse == true then
		local f8_local0 = {
			name = "gamepad_button",
			immediate = true,
			down = true
		}
		assert( ButtonMap[f8_arg0.triggers_event].raw_button )
		f8_local0.button = ButtonMap[f8_arg0.triggers_event].raw_button
		f8_local0.controller = f8_arg1.controller
		f8_arg0:dispatchEventToRoot( f8_local0 )
	end
end

function helper_text_item( f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4, f9_arg5, f9_arg6, f9_arg7, f9_arg8, f9_arg9, f9_arg10, f9_arg11 )
	local f9_local0 = Engine.IsConsoleGame()
	if not f9_local0 then
		f9_local0 = Engine.IsGamepadEnabled()
	end
	local f9_local1 = f0_local0
	local f9_local2 = f9_local1.Height
	local f9_local3
	if f9_local0 then
		f9_local3 = 24
		if not f9_local3 then
		
		else
			local f9_local4 = 20
			local f9_local5, f9_local6 = nil
			local f9_local7 = 10
			local f9_local8 = 12
			local f9_local9 = f9_local8
			local f9_local10 = f9_local8
			local f9_local11 = Engine.GetCurrentLanguage()
			if Engine.IsZombiesMode() and f9_local11 ~= 6 and f9_local11 ~= 7 then
				f9_local7 = 14
			end
			f9_arg1 = Engine.ToUpperCase( f9_arg1 )
			if f9_arg0 then
				if f9_local0 and f9_arg0.string then
					f9_local5 = Engine.Localize( f9_arg0.string )
					f9_local9 = f9_local7
				elseif f9_arg11 and f9_arg0.keyboard_mouse_string then
					f9_local5 = Engine.Localize( f9_arg0.keyboard_mouse_string )
				elseif f9_arg0.keyboard_string then
					f9_local5 = Engine.Localize( f9_arg0.keyboard_string )
				end
				if f9_local5 and #f9_arg1 then
					f9_local5 = f9_local5 .. " "
				end
			end
			if f9_arg2 then
				if f9_local0 and f9_arg2.string then
					f9_local6 = Engine.Localize( f9_arg2.string )
					f9_local10 = f9_local7
				elseif f9_arg11 and f9_arg2.keyboard_mouse_string then
					f9_local6 = Engine.Localize( f9_arg2.keyboard_mouse_string )
				elseif f9_arg2.keyboard_string then
					f9_local6 = Engine.Localize( f9_arg2.keyboard_string )
				end
				if f9_local6 and (#f9_arg1 or f9_local5) then
					f9_local6 = " " .. f9_local6
				end
			end
			local f9_local12 = f9_arg3
			local f9_local13 = 0
			local f9_local14 = 0
			local f9_local15 = 0
			local f9_local16, f9_local17, f9_local18, f9_local19 = nil
			if f9_arg0 then
				local self, f9_local21, f9_local22, f9_local23 = GetTextDimensions( f9_local5, f9_local1.Font, f9_local3 )
				f9_local19 = f9_local23
				f9_local18 = f9_local22
				f9_local17 = f9_local21
				f9_local13 = f9_local18 - self
			elseif f9_arg6 then
				f9_local13 = f9_local4 + 2
			end
			local self, f9_local21, f9_local22, f9_local23 = GetTextDimensions( f9_arg1, f9_local1.Font, f9_local2 )
			f9_local19 = f9_local23
			f9_local18 = f9_local22
			f9_local17 = f9_local21
			f9_local15 = f9_local18 - self
			if f9_arg2 then
				self, f9_local21, f9_local22, f9_local23 = GetTextDimensions( f9_local6, f9_local1.Font, f9_local3 )
				f9_local19 = f9_local23
				f9_local18 = f9_local22
				f9_local17 = f9_local21
				f9_local14 = f9_local18 - self
			end
			if not f9_arg3 then
				f9_local12 = f9_local13 + f9_local15 + f9_local14
			end
			self = LUI.UIButton.new()
			self.id = "helper_text_item"
			self:registerAnimationState( "default", {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = true,
				left = 0,
				right = f9_local12,
				top = 0,
				bottom = 0,
				alpha = 1
			} )
			self.helpButtonWidth = f9_local12
			self:registerAnimationState( "hide", {
				alpha = 0
			} )
			self:animateToState( "default" )
			self.m_disableNavigation = true
			self.m_requireFocusType = FocusType.MouseOver
			self:registerEventHandler( "button_action", sendButtonEvent )
			self:registerEventHandler( "rebind", function ( element, event )
				if event.buttonLeft and event.buttonLeft == f9_arg0 then
					element.m_ignoreMouseFocus = nil
				end
			end )
			if f9_arg8 then
				self:registerEventHandler( f9_arg8, function ( element, event )
					if event.hide then
						element:animateToState( "hide" )
					else
						element:animateToState( "default" )
					end
				end )
			end
			if f9_arg5 then
				self:registerEventHandler( "popup_active", nil )
				self:registerEventHandler( "popup_inactive", nil )
			end
			if f9_local5 then
				f9_local21 = LUI.UIText.new()
				f9_local21.id = "left"
				f9_local21:setText( f9_local5 )
				f9_local21:registerAnimationState( "default", CoD.ColorizeState( Colors.frontend_hilite, {
					font = f9_local1.Font,
					alignment = LUI.Alignment.Left,
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					left = 0,
					right = 0,
					top = f9_local9,
					height = f9_local3
				} ) )
				f9_local21:animateToState( "default" )
				self:addElement( f9_local21 )
			end
			f9_local21 = LUI.UIText.new()
			f9_local21.id = "helper_text_text"
			f9_local21:setText( f9_arg1 )
			if f9_arg10 then
				local f9_local24 = CoD.UsingController()
				local f9_local25 = Colors.s1.text_focused
			end
			f9_local21:registerAnimationState( "default", CoD.ColorizeState( f9_local24 and f9_local25 or Colors.s1.text_unfocused, {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				left = f9_local13,
				right = 0,
				top = f9_local8,
				height = f9_local2,
				font = f9_local1.Font,
				alignment = LUI.Alignment.Left,
				glow = f9_arg7
			} ) )
			f9_local21:animateToState( "default" )
			if f9_arg9 then
				self.listenMouseEnterLeave = true
				f9_local21:registerAnimationState( "over", CoD.ColorizeState( Colors.s1.text_focused ) )
				f9_local21:registerEventHandler( "button_up_mouse", MBh.AnimateToState( "default" ) )
				f9_local21:registerEventHandler( "button_over_mouse", MBh.AnimateToState( "over" ) )
			else
				self.properties = self.properties or {}
				self.properties.muteAction = true
			end
			self.currentText = f9_arg1
			self:addElement( f9_local21 )
			if f9_local6 then
				f9_local23 = LUI.UIText.new()
				f9_local23.id = "right"
				f9_local23:setText( f9_local6 )
				f9_local23:registerAnimationState( "default", CoD.ColorizeState( Colors.frontend_hilite, {
					font = f9_local1.Font,
					alignment = LUI.Alignment.Left,
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					left = f9_local13 + f9_local15,
					right = 0,
					top = f9_local10,
					height = f9_local3
				} ) )
				f9_local23:animateToState( "default" )
				self:addElement( f9_local23 )
			end
			if f9_arg6 then
				f9_local23 = LUI.UIImage.new()
				f9_local23:registerAnimationState( "default", {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = false,
					left = 0,
					width = f9_local4,
					top = f9_local9,
					height = f9_local4,
					material = RegisterMaterial( f9_arg6 )
				} )
				f9_local23:animateToState( "default" )
				self:addElement( f9_local23 )
			end
			if f9_arg4 then
				self:setPriority( f9_arg4 )
			end
			return self
		end
	end
	f9_local3 = f9_local2
end

function button_helper_text_main_postbuild( f12_arg0 )
	f12_arg0:setupFullWindowElement()
end

function button_helper_text_main()
	return {
		type = "UIElement",
		id = "button_helper_text_main_root_id",
		postBuildHandler = button_helper_text_main_postbuild,
		children = {
			{
				type = "UIElement",
				id = "button_helper_text_main_id",
				properties = {
					left_inset = 75,
					right_inset = -75,
					top_margin = GenericFooterDims.TopMargin_WithBackground,
					bottom_margin = -35,
					height = GenericFooterDims.Height,
					spacing = 9,
					background_alpha = 1,
					background_panel_alpha = 1
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = false,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = MBh.Property( "top_margin" ),
						bottom = 0,
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				handlers = {
					show_button_helper_text = MBh.AnimateToState( "default" ),
					hide_button_helper_text = MBh.AnimateToState( "hidden" )
				},
				children = {
					{
						type = "UIBackgroundPanel",
						id = "help_bkg",
						properties = {
							hideInZombies = true,
							background_panel_alpha = MBh.Property( "background_panel_alpha" )
						},
						states = {
							default = {
								leftAnchor = true,
								topAnchor = true,
								rightAnchor = true,
								bottomAnchor = true,
								alpha = MBh.Property( "background_panel_alpha" )
							}
						}
					},
					{
						type = "UIText",
						id = "ds_text",
						properties = {
							text = "",
							background_alpha = MBh.Property( "background_alpha" )
						},
						states = {
							default = CoD.ColorizeState( Colors.build_number, {
								leftAnchor = false,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = true,
								left = 0,
								right = -70,
								bottom = -10,
								height = f0_local0.Height,
								font = f0_local0.Font,
								alignment = LUI.Alignment.Right,
								alpha = 0
							} ),
							visible = {
								alpha = MBh.Property( "background_alpha" )
							}
						},
						handlers = {
							menu_create = MBh.EmitEvent( "update_ds_text" ),
							update_ds_text = function ( f14_arg0, f14_arg1 )
								if Engine.GetDvarBool( "ds_info_enable" ) then
									f14_arg0:animateToState( "visible" )
									f14_arg0:setText( Engine.GetDvarString( "ds_info" ) or "" )
								else
									f14_arg0:animateToState( "default" )
								end
							end
							
						},
						children = {
							{
								type = "UITimer",
								id = "ds_text_refresh_timer",
								properties = {
									event = {
										name = "update_ds_text"
									},
									interval = 1000
								}
							}
						}
					},
					{
						type = "UIElement",
						id = "container",
						properties = {
							height = MBh.Property( "height" ),
							spacing = MBh.Property( "spacing" ),
							left_inset = MBh.Property( "left_inset" ),
							right_inset = MBh.Property( "right_inset" )
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = 0,
								height = MBh.Property( "height" )
							}
						},
						children = {
							{
								type = "UIHorizontalList",
								id = "left_button_helper_list_id",
								properties = {
									spacing = MBh.Property( "spacing" ),
									left_inset = MBh.Property( "left_inset" )
								},
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = true,
										topAnchor = true,
										bottomAnchor = true,
										left = MBh.Property( "left_inset" ),
										right = 0,
										top = 0,
										bottom = 0,
										alignment = LUI.Alignment.Left,
										spacing = MBh.Property( "spacing" )
									}
								}
							},
							{
								type = "UIHorizontalList",
								id = "right_button_helper_list_id",
								properties = {
									spacing = MBh.Property( "spacing" ),
									right_inset = MBh.Property( "right_inset" )
								},
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = true,
										topAnchor = true,
										bottomAnchor = true,
										left = 0,
										right = MBh.Property( "right_inset" ),
										top = 0,
										bottom = 0,
										alignment = LUI.Alignment.Right,
										spacing = MBh.Property( "spacing" )
									}
								}
							}
						},
						handlers = {
							add_button_helper_text = AddHelperTextObject,
							clear_button_helper_text = ClearHelperTextObjects,
							add_sign_in_text = AddSignInText
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "top_button_helper_text_main_id",
				properties = {
					left_inset = 75,
					right_inset = -75,
					height = GenericFooterDims.Height,
					spacing = 9
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				children = {
					{
						type = "UIElement",
						id = "top_container",
						properties = {
							height = MBh.Property( "height" ),
							spacing = MBh.Property( "spacing" ),
							left_inset = S1MenuDims.safe_area_horz - 20,
							right_inset = -S1MenuDims.safe_area_horz - 20
						},
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = S1MenuDims.safe_area_vert,
								height = MBh.Property( "height" )
							}
						},
						children = {
							{
								type = "UIHorizontalList",
								id = "top_right_button_helper_list_id",
								properties = {
									spacing = MBh.Property( "spacing" ),
									right_inset = -S1MenuDims.safe_area_horz - 20
								},
								states = {
									default = {
										leftAnchor = true,
										rightAnchor = true,
										topAnchor = true,
										bottomAnchor = true,
										left = 0,
										right = -S1MenuDims.safe_area_horz - 17,
										top = 0,
										bottom = 0,
										alignment = LUI.Alignment.Right,
										spacing = MBh.Property( "spacing" )
									}
								}
							}
						}
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerNewDef( "button_helper_text_main", button_helper_text_main )
LockTable( _M )
