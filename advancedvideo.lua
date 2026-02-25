local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function OptionListIndexToValue( f1_arg0, f1_arg1 )
	return f1_arg0[f1_arg1].value
end

function OptionListValueToIndex( f2_arg0, f2_arg1, f2_arg2 )
	for f2_local3, f2_local4 in pairs( f2_arg0 ) do
		if tostring( f2_local4.value ) == tostring( f2_arg1 ) then
			return f2_local3
		end
	end
	DebugPrint( "WARNING: '" .. tostring( f2_arg1 ) .. "' not found in option list for " .. f2_arg2 .. ":" )
	for f2_local3, f2_local4 in pairs( f2_arg0 ) do
		DebugPrint( "#" .. f2_local3 .. ": " .. f2_local4.text .. " = " .. tostring( f2_local4.value ) )
	end
	return 1
end

function OptionListValueList( f3_arg0 )
	local f3_local0 = {}
	for f3_local4, f3_local5 in pairs( f3_arg0 ) do
		f3_local0[#f3_local0 + 1] = f3_local5.text
	end
	return f3_local0
end

function StringOptionListFromList( f4_arg0 )
	local f4_local0 = {}
	for f4_local4, f4_local5 in pairs( f4_arg0 ) do
		f4_local0[f4_local4] = {
			text = f4_local5,
			value = f4_local5
		}
	end
	return f4_local0
end

function NumberOptionListFromList( f5_arg0 )
	local f5_local0 = {}
	for f5_local4, f5_local5 in pairs( f5_arg0 ) do
		f5_local0[f5_local4] = {
			text = f5_local5,
			value = f5_local4 - 1
		}
	end
	return f5_local0
end

function RefreshOptions()
	local f6_local0 = Engine.GetLuiRoot()
	local f6_local1 = f6_local0:getFirstDescendentById( "advanced_video_option_id" )
	f6_local1:processEvent( {
		name = "content_refresh"
	} )
	f6_local1:processEvent( {
		name = "refresh_disabled"
	} )
	local f6_local2 = f6_local0:getFirstDescendentById( "videoAdapterInfoContainer" )
	f6_local2:processEvent( {
		name = "menu_refresh"
	} )
end

function HighlightCurrentSelectorValue( f7_arg0 )
	local f7_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
	local f7_local1 = f7_local0.selectorPriorValueIndex
	local f7_local2 = Engine.GetLuiRoot()
	local f7_local3 = f7_local2:getFirstDescendentById( "advanced_video_selector_id" )
	if f7_local1 >= 0 then
		local f7_local4 = f7_local3:getFirstDescendentById( "option_" .. f7_local1 .. "_id" )
		if f7_local4 ~= nil then
			local f7_local5 = f7_local4:getFirstDescendentById( "text_label" )
			f7_local5:registerAnimationState( "default", CoD.ColorizeState( Colors.generic_button_text_default_color ) )
			f7_local5:animateToState( "default" )
			f7_local4:processEvent( {
				name = "lose_focus",
				immediate = true
			} )
		end
	end
	local f7_local4 = f7_local3:getFirstDescendentById( "option_" .. f7_arg0 .. "_id" )
	if f7_local4 ~= nil then
		local f7_local5 = f7_local4:getFirstDescendentById( "text_label" )
		f7_local5:registerAnimationState( "default", CoD.ColorizeState( Colors.generic_button_text_focus_color ) )
		f7_local5:animateToState( "default" )
		f7_local4:processEvent( {
			name = "gain_focus",
			immediate = true
		} )
	end
	f7_local0.selectorPriorValueIndex = f7_arg0
	RefreshOptions()
end

function CloseSelector()
	local f8_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
	f8_local0.selectorValues = nil
	f8_local0.selectorUpdateValueFunc = nil
	f8_local0.selectorButtonId = nil
	f8_local0.selectorDefaultDesc = nil
	f8_local0.selectorPriorValueIndex = -1
	local f8_local1 = Engine.GetLuiRoot()
	local f8_local2 = f8_local1:getFirstDescendentById( "advanced_video_selector_parent_id" )
	f8_local2:animateToState( "default" )
	local f8_local3 = f8_local2:getFirstDescendentById( "advanced_video_selector_id" )
	f8_local3:closeChildren()
end

function VideoOptionSelectorFeeder()
	local f9_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
	local f9_local1 = f9_local0.selectorDefaultDesc
	local f9_local2 = f9_local0.selectorValues
	if f9_local2 == nil then
		return 
	end
	local f9_local3 = 16
	local f9_local4 = f9_local0.selectorUpdateValueFunc
	local f9_local5 = {}
	for f9_local9, f9_local10 in pairs( f9_local2 ) do
		if f9_local9 <= f9_local3 then
			f9_local5[#f9_local5 + 1] = {
				type = "UIGenericButton",
				id = "option_" .. f9_local9 .. "_id",
				properties = {
					style = GenericButtonSettings.Styles.GlassButton,
					button_text = Engine.Localize( f9_local10 ),
					desc_text = Engine.Localize( f9_local1 ),
					text_align_with_content = LUI.Alignment.Left,
					button_display_func = function ( f10_arg0, f10_arg1 )
						return Engine.Localize( f9_local2[f9_local9] )
					end,
					button_action_func = function ( f11_arg0, f11_arg1 )
						if f9_local4 then
							f9_local4( f9_local9, f9_local10 )
						end
						HighlightCurrentSelectorValue( f9_local9 )
					end
				}
			}
		end
	end
	return f9_local5
end

function SelectorVideoOptionFactory( f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4, f12_arg5, f12_arg6 )
	local f12_local0 = "option_" .. f12_arg0
	return {
		type = "UIGenericButton",
		id = f12_local0,
		disabledFunc = f12_arg2,
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			variant = GenericButtonSettings.Variants.Info,
			button_text = Engine.Localize( f12_arg0 ),
			desc_text = Engine.Localize( f12_arg1 ),
			text_padding_with_content = 10,
			text_align_with_content = LUI.Alignment.Left,
			button_display_func = function ( f13_arg0, f13_arg1 )
				return f12_arg3()
			end
			,
			button_action_func = function ( f14_arg0, f14_arg1 )
				local f14_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
				f14_local0.selectorDefaultDesc = f12_arg1
				f14_local0.selectorValues = f12_arg4()
				f14_local0.selectorUpdateValueFunc = f12_arg6
				f14_local0.selectorButtonId = f12_local0
				local f14_local1 = Engine.GetLuiRoot()
				local f14_local2 = f14_local1:getFirstDescendentById( "advanced_video_selector_parent_id" )
				f14_local2:animateToState( "visible" )
				local f14_local3 = f14_local2:getFirstDescendentById( "advanced_video_selector_title_id" )
				f14_local3:processEvent( {
					name = "update_title",
					title_text = Engine.Localize( f12_arg0 )
				} )
				local f14_local4 = f14_local2:getFirstDescendentById( "advanced_video_selector_id" )
				f14_local4:closeChildren()
				f14_local4:processEvent( {
					name = "menu_refresh"
				} )
				HighlightCurrentSelectorValue( f12_arg5() )
				local f14_local5 = f14_local1:getFirstDescendentById( "advanced_video_option_id" )
				f14_local5:processEvent( {
					name = "lose_focus",
					immediate = true
				} )
				f14_local0.mainMenu = f14_local5
			end
			
		}
	}
end

function ToggleVideoOptionFactory( f15_arg0, f15_arg1, f15_arg2, f15_arg3, f15_arg4 )
	return {
		type = "UIGenericButton",
		id = "option_" .. f15_arg0,
		disabledFunc = f15_arg2,
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			variant = GenericButtonSettings.Variants.Info,
			button_text = Engine.Localize( f15_arg0 ),
			desc_text = Engine.Localize( f15_arg1 ),
			text_padding_with_content = 10,
			text_align_with_content = LUI.Alignment.Left,
			button_display_func = function ( f16_arg0, f16_arg1 )
				return f15_arg3()
			end
			,
			button_action_func = function ( f17_arg0, f17_arg1 )
				CloseSelector()
				f15_arg4()
				RefreshOptions()
			end
			
		}
	}
end

function CycleVideoOptionFactory( f18_arg0, f18_arg1, f18_arg2, f18_arg3, f18_arg4, f18_arg5 )
	return {
		type = "UIGenericButton",
		id = "option_" .. f18_arg0,
		disabledFunc = f18_arg2,
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
			variant = GenericButtonSettings.Variants.Select,
			button_text = Engine.Localize( f18_arg0 ),
			desc_text = Engine.Localize( f18_arg1 ),
			text_padding_with_content = 10,
			text_align_with_content = LUI.Alignment.Left,
			button_display_func = function ( f19_arg0, f19_arg1 )
				return f18_arg3()
			end
			,
			button_left_func = function ( f20_arg0, f20_arg1 )
				CloseSelector()
				f18_arg4()
				RefreshOptions()
			end
			,
			button_right_func = function ( f21_arg0, f21_arg1 )
				CloseSelector()
				f18_arg5()
				RefreshOptions()
			end
			
		}
	}
end

function VideoOptionFactory( f22_arg0 )
	local f22_local0 = f22_arg0 or {}
	local f22_local1 = f22_local0.title
	local f22_local2 = f22_local0.desc or ""
	local f22_local3 = f22_local0.dvar
	f22_local0.isDisabledFunc = f22_local0.isDisabledFunc or function ()
		return false
	end
	
	f22_local0.getOptionListFunc = f22_local0.getOptionListFunc or function ()
		return f22_local0.optionList
	end
	
	f22_local0.getDisabledValueFunc = f22_local0.getDisabledValueFunc or function ()
		local f25_local0 = f22_local0.getOptionListFunc()
		return f25_local0[1].value
	end
	
	f22_local0.getCurrentValueFunc = f22_local0.getCurrentValueFunc or function ()
		if f22_local0.isDisabledFunc() then
			return f22_local0.getDisabledValueFunc()
		else
			return LUI.PCOptions.GetDvarValue( f22_local0.dvar )
		end
	end
	
	f22_local0.getValuesFunc = f22_local0.getValuesFunc or function ()
		return OptionListValueList( f22_local0.getOptionListFunc() )
	end
	
	f22_local0.getValueIndexFunc = f22_local0.getValueIndexFunc or function ()
		return OptionListValueToIndex( f22_local0.getOptionListFunc(), f22_local0.getCurrentValueFunc(), f22_local3 )
	end
	
	f22_local0.getDisplayTextFunc = f22_local0.getDisplayTextFunc or function ()
		if f22_local0.isDisabledFunc() and f22_local0.getDisabledDisplayTextFunc ~= nil then
			return Engine.Localize( f22_local0.getDisabledDisplayTextFunc() )
		else
			local f29_local0 = f22_local0.getValuesFunc()
			return Engine.Localize( f29_local0[f22_local0.getValueIndexFunc()] )
		end
	end
	
	f22_local0.setValueFunc = f22_local0.setValueFunc or function ( f30_arg0 )
		LUI.PCOptions.SetDvarValue( f22_local3, f30_arg0 )
	end
	
	if f22_local0.style == "toggle" then
		return ToggleVideoOptionFactory( f22_local1, f22_local2, f22_local0.isDisabledFunc, f22_local0.getDisplayTextFunc, function ()
			local f31_local0 = f22_local0.getOptionListFunc()
			f22_local0.setValueFunc( OptionListIndexToValue( f31_local0, 1 + (OptionListValueToIndex( f31_local0, f22_local0.getCurrentValueFunc(), f22_local3 ) - 1 + 1) % #f31_local0 ) )
			Engine.Exec( "vid_sync" )
			LUI.PCOptions.TransferSettingsToGame()
			if f22_local0.updateValueFunc then
				f22_local0.updateValueFunc()
			else
				Engine.Exec( "vid_reconfig" )
			end
		end
		 )
	elseif f22_local0.style == "cycle" then
		return CycleVideoOptionFactory( f22_local1, f22_local2, f22_local0.isDisabledFunc, f22_local0.getDisplayTextFunc, function ()
			local f32_local0 = f22_local0.getOptionListFunc()
			f22_local0.setValueFunc( OptionListIndexToValue( f32_local0, 1 + (OptionListValueToIndex( f32_local0, f22_local0.getCurrentValueFunc(), f22_local3 ) - 1 + #f32_local0 - 1) % #f32_local0 ) )
			Engine.Exec( "vid_sync" )
			LUI.PCOptions.TransferSettingsToGame()
			if f22_local0.updateValueFunc then
				f22_local0.updateValueFunc()
			else
				Engine.Exec( "vid_reconfig" )
			end
		end
		, function ()
			local f33_local0 = f22_local0.getOptionListFunc()
			f22_local0.setValueFunc( OptionListIndexToValue( f33_local0, 1 + (OptionListValueToIndex( f33_local0, f22_local0.getCurrentValueFunc(), f22_local3 ) - 1 + 1) % #f33_local0 ) )
			Engine.Exec( "vid_sync" )
			LUI.PCOptions.TransferSettingsToGame()
			if f22_local0.updateValueFunc then
				f22_local0.updateValueFunc()
			else
				Engine.Exec( "vid_reconfig" )
			end
		end
		 )
	else
		return SelectorVideoOptionFactory( f22_local1, f22_local2, f22_local0.isDisabledFunc, f22_local0.getDisplayTextFunc, f22_local0.getValuesFunc, f22_local0.getValueIndexFunc, function ( f34_arg0, f34_arg1 )
			f22_local0.setValueFunc( OptionListIndexToValue( f22_local0.getOptionListFunc(), f34_arg0 ) )
			Engine.Exec( "vid_sync" )
			LUI.PCOptions.TransferSettingsToGame()
			if f22_local0.updateValueFunc then
				f22_local0.updateValueFunc()
			else
				Engine.Exec( "vid_reconfig" )
			end
		end
		 )
	end
end

function CreateExtraSpace()
	return {
		type = "UIElement",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				topAnchor = true,
				bottomAnchor = false,
				top = 0,
				bottom = 33.33
			}
		}
	}
end

function GetDivider( f36_arg0 )
	return {
		type = "UIElement",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				left = 0,
				right = 0,
				topAnchor = true,
				bottomAnchor = false,
				top = 0,
				bottom = 33.33
			}
		},
		children = {
			{
				type = "UIText",
				id = "divider_" .. f36_arg0,
				properties = {
					text = Engine.Localize( f36_arg0 )
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = -10,
						height = CoD.TextSettings.TitleFontMedium.Height,
						font = CoD.TextSettings.TitleFontMedium.Font,
						alignment = LUI.Alignment.Left,
						color = Colors.s1.text_focused,
						alpha = 1
					},
					invisible = {
						alpha = 0
					}
				}
			}
		}
	}
end

function AdvancedVideoOptionsFeeder()
	local f37_local0 = {
		[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_DISPLAY_OPTIONS" ),
		[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@PLATFORM_UI_ADAPTER",
			dvar = "ui_r_adapter",
			getOptionListFunc = function ()
				return StringOptionListFromList( Engine.GetAdapterList() )
			end
			,
			updateValueFunc = function ()
				Engine.Exec( "vid_restart" )
			end
			,
			isDisabledFunc = function ()
				return not Engine.CanVidRestart()
			end
			,
			getDisabledValueFunc = function ()
				return LUI.PCOptions.GetDvarValue( "ui_r_adapter" )
			end
			
		} ),
		[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@LUA_MENU_DISPLAY_MODE",
			dvar = "ui_r_displayMode",
			optionList = {
				{
					text = "@LUA_MENU_MODE_FULLSCREEN",
					value = "fullscreen"
				},
				{
					text = "@LUA_MENU_MODE_WINDOWED_NO_BORDER",
					value = "windowed_no_border"
				},
				{
					text = "@LUA_MENU_MODE_WINDOWED",
					value = "windowed"
				}
			}
		} ),
		[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@PLATFORM_UI_MONITOR",
			dvar = "ui_r_monitor",
			getOptionListFunc = function ()
				return StringOptionListFromList( Engine.GetMonitorList() )
			end
			,
			isDisabledFunc = function ()
				return Engine.GetDvarBool( "r_fullscreen" ) == false
			end
			,
			getDisabledValueFunc = function ()
				return LUI.PCOptions.GetDvarValue( "ui_r_monitor" )
			end
			
		} ),
		[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@MENU_SCREEN_REFRESH_RATE",
			desc = "@PLATFORM_SCREEN_REFRESH_RATE_DESCRIPTION",
			dvar = "ui_r_refreshRate",
			getOptionListFunc = function ()
				return StringOptionListFromList( Engine.GetRefreshRateList() )
			end
			,
			isDisabledFunc = function ()
				local f46_local0
				if Engine.GetDvarBool( "r_fullscreen" ) ~= false and Engine.GetDvarBool( "r_fullscreenWindow" ) ~= true then
					f46_local0 = false
				else
					f46_local0 = true
				end
				return f46_local0
			end
			,
			getDisabledValueFunc = function ()
				return LUI.PCOptions.GetDvarValue( "ui_r_refreshRate" )
			end
			
		} ),
		[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@MENU_SYNC_EVERY_FRAME",
			desc = "@PLATFORM_SYNC_EVERY_FRAME_DESCRIPTION",
			dvar = "ui_r_vsync",
			style = "toggle",
			optionList = {
				{
					text = "@MENU_ON",
					value = 1
				},
				{
					text = "@MENU_OFF",
					value = 0
				}
			},
			updateValueFunc = function ()
				
			end
			
		} ),
		[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@PLATFORM_MONITOR_ASPECT_RATIO",
			desc = "@PLATFORM_ASPECT_RATIO_DESCRIPTION",
			dvar = "ui_r_aspectRatio",
			optionList = {
				{
					text = "@MENU_AUTO",
					value = "auto"
				},
				{
					text = "@MENU_STANDARD_4_3",
					value = "standard"
				},
				{
					text = "@MENU_WIDE_16_10",
					value = "wide 16:10"
				},
				{
					text = "@MENU_WIDE_16_9",
					value = "wide 16:9"
				}
			}
		} )
	}
	if Engine.IsMultiplayer() then
		local f37_local1 = {}
		local f37_local2 = SliderBounds.FOV.Max - SliderBounds.FOV.Min
		for f37_local3 = 0, f37_local2, 1 do
			local f37_local6 = tostring( SliderBounds.FOV.Min + f37_local3 )
			f37_local1[f37_local3 + 1] = {
				text = Engine.MarkLocalized( f37_local6 ),
				value = f37_local6
			}
		end
		f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@PLATFORM_FOV",
			desc = "@PLATFORM_FOV_OPTION_SUB",
			dvar = "ui_cg_fov",
			style = "cycle",
			optionList = f37_local1,
			updateValueFunc = function ()
				
			end
		} )
	end
	local f37_local1 = {
		{
			width = 640,
			height = 480,
			aspect = "4:3"
		},
		{
			width = 800,
			height = 600,
			aspect = "4:3"
		},
		{
			width = 1024,
			height = 768,
			aspect = "4:3"
		},
		{
			width = 1280,
			height = 720,
			aspect = "16:9"
		},
		{
			width = 1280,
			height = 800,
			aspect = "16:10"
		},
		{
			width = 1440,
			height = 900,
			aspect = "16:10"
		},
		{
			width = 1600,
			height = 1200,
			aspect = "4:3"
		},
		{
			width = 1680,
			height = 1050,
			aspect = "16:10"
		},
		{
			width = 1920,
			height = 1080,
			aspect = "16:9"
		},
		{
			width = 1920,
			height = 1200,
			aspect = "16:10"
		},
		{
			width = 2048,
			height = 1536,
			aspect = "4:3"
		},
		{
			width = 2560,
			height = 1440,
			aspect = "16:9"
		},
		{
			width = 2560,
			height = 1600,
			aspect = "16:10"
		},
		{
			width = 3840,
			height = 2160,
			aspect = "16:9"
		}
	}
	local f37_local2 = function ( f50_arg0, f50_arg1 )
		local f50_local0 = 1
		while f37_local1[f50_local0] do
			if f37_local1[f50_local0].width == f50_arg0 and f37_local1[f50_local0].height == f50_arg1 then
				return f50_local0
			end
			f50_local0 = f50_local0 + 1
		end
		return 0
	end
	
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@LUA_MENU_VIDEO_MODE",
		dvar = "ui_r_mode",
		getDisplayTextFunc = function ()
			return Engine.GetDisplayWidth() .. "x" .. Engine.GetDisplayHeight()
		end,
		getDisabledValueFunc = getDisplayTextFunc,
		isDisabledFunc = function ()
			local f52_local0
			if Engine.GetDvarBool( "r_fullscreen" ) ~= true or Engine.GetDvarBool( "r_fullscreenWindow" ) ~= true then
				f52_local0 = false
			else
				f52_local0 = true
			end
			return f52_local0
		end,
		getOptionListFunc = function ()
			local f53_local0 = Engine.GetDisplayWidth()
			local f53_local1 = Engine.GetDisplayHeight()
			local f53_local2 = {}
			if Engine.GetDvarBool( "r_fullscreen" ) == true and Engine.GetDvarBool( "r_fullscreenWindow" ) == false then
				return StringOptionListFromList( Engine.GetModeList() )
			elseif Engine.GetDvarBool( "r_fullscreen" ) == true and Engine.GetDvarBool( "r_fullscreenWindow" ) == true then
				f53_local2[1] = {
					text = f53_local0 .. "x" .. f53_local1,
					value = 1
				}
				return f53_local2
			elseif f37_local2( f53_local0, f53_local1 ) == 0 then
				f53_local2[1] = {
					text = f53_local0 .. "x" .. f53_local1,
					value = 1
				}
			end
			for f53_local6, f53_local7 in pairs( f37_local1 ) do
				f53_local2[#f53_local2 + 1] = {
					text = f53_local7.width .. "x" .. f53_local7.height .. " (" .. f53_local7.aspect .. ")",
					value = f53_local6 + 1
				}
			end
			return f53_local2
		end,
		getCurrentValueFunc = function ()
			if Engine.GetDvarBool( "r_fullscreen" ) == true and Engine.GetDvarBool( "r_fullscreenWindow" ) == false then
				return LUI.PCOptions.GetDvarValue( "r_mode" )
			elseif Engine.GetDvarBool( "r_fullscreen" ) == true and Engine.GetDvarBool( "r_fullscreenWindow" ) == true then
				return 1
			else
				return f37_local2( Engine.GetDisplayWidth(), Engine.GetDisplayHeight() ) + 1
			end
		end,
		setValueFunc = function ( f55_arg0 )
			if Engine.GetDvarBool( "r_fullscreen" ) == true and Engine.GetDvarBool( "r_fullscreenWindow" ) == false then
				LUI.PCOptions.SetDvarValue( "ui_r_mode", f55_arg0 )
			elseif f55_arg0 > 1 then
				Engine.Exec( "window " .. f37_local1[f55_arg0 - 1].width .. " " .. f37_local1[f55_arg0 - 1].height )
			end
		end,
		updateValueFunc = function ()
			if Engine.GetDvarBool( "r_fullscreen" ) == true and Engine.GetDvarBool( "r_fullscreenWindow" ) == false then
				Engine.Exec( "vid_reconfig" )
			end
		end
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_IMAGE_QUALITY",
		desc = "@PLATFORM_IMAGE_QUALITY_DESCRIPTION",
		dvar = "ui_r_imageQuality",
		getOptionListFunc = function ()
			return NumberOptionListFromList( Engine.GetUIImageQualityOptions() )
		end
	} )
	f37_local0[#f37_local0 + 1] = CreateExtraSpace()
	f37_local0[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_TEXTURE_OPTIONS" )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_TEXTURE_RESOLUTION",
		desc = "@PLATFORM_TEXTURE_RESOLUTION_DESCRIPTION",
		dvar = "ui_r_picmip",
		optionList = {
			{
				text = "@MENU_LOW",
				value = 3
			},
			{
				text = "@MENU_NORMAL",
				value = 2
			},
			{
				text = "@MENU_HIGH",
				value = 1
			},
			{
				text = "@MENU_EXTRA",
				value = 0
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_NORMAL_MAP_RESOLUTION",
		desc = "@PLATFORM_NORMAL_MAP_RESOLUTION_DESCRIPTION",
		dvar = "ui_r_picmip_bump",
		optionList = {
			{
				text = "@MENU_LOW",
				value = 3
			},
			{
				text = "@MENU_NORMAL",
				value = 2
			},
			{
				text = "@MENU_HIGH",
				value = 1
			},
			{
				text = "@MENU_EXTRA",
				value = 0
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_SPECULAR_MAP_RESOLUTION",
		desc = "@PLATFORM_SPECULAR_MAP_RESOLUTION_DESCRIPTION",
		dvar = "ui_r_picmip_spec",
		optionList = {
			{
				text = "@MENU_LOW",
				value = 3
			},
			{
				text = "@MENU_NORMAL",
				value = 2
			},
			{
				text = "@MENU_HIGH",
				value = 1
			},
			{
				text = "@MENU_EXTRA",
				value = 0
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_FILL_MEMORY_TEXTURES",
		desc = "@PLATFORM_FILL_MEMORY_TEXTURES_DESCRIPTION",
		dvar = "ui_r_fill_texture_memory",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = false
			},
			{
				text = "@MENU_ON",
				value = true
			}
		},
		isDisabledFunc = function ()
			return Engine.HasNoDedicatedVRAM()
		end
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@LUA_MENU_ANISOTROPIC_FILTERING",
		desc = "@PLATFORM_ANISOTROPIC_FILTERING_DESCRIPTION",
		dvar = "ui_r_texFilterAnisoMin",
		optionList = {
			{
				text = "@MENU_LOW",
				value = 1
			},
			{
				text = "@MENU_NORMAL",
				value = 8
			},
			{
				text = "@MENU_HIGH",
				value = 16
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = CreateExtraSpace()
	f37_local0[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_SHADOW_OPTIONS" )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_SHADOWS",
		desc = "@PLATFORM_SHADOWS_DESCRIPTION",
		dvar = "ui_sm_enable",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = false
			},
			{
				text = "@MENU_ON",
				value = true
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_SHADOW_MAP_RESOLUTION",
		desc = "@PLATFORM_SHADOW_MAP_RESOLUTION_DESCRIPTION",
		dvar = "ui_sm_tileResolution",
		optionList = {
			{
				text = "@MENU_NORMAL",
				value = "Normal"
			},
			{
				text = "@MENU_HIGH",
				value = "High"
			},
			{
				text = "@MENU_EXTRA",
				value = "Extra"
			}
		},
		isDisabledFunc = function ()
			return Engine.GetDvarBool( "sm_enable" ) == false
		end
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_CACHED_SUN_SHADOWS",
		desc = "@PLATFORM_CACHED_SUN_SHADOWS_DESCRIPTION",
		dvar = "ui_sm_cacheSunShadow",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = "Disabled"
			},
			{
				text = "@MENU_ON",
				value = "Enabled"
			}
		},
		isDisabledFunc = function ()
			return Engine.GetDvarBool( "sm_enable" ) == false
		end
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_CACHED_SPOT_SHADOWS",
		desc = "@PLATFORM_CACHED_SPOT_SHADOWS_DESCRIPTION",
		dvar = "ui_sm_cacheSpotShadows",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = "Disabled"
			},
			{
				text = "@MENU_ON",
				value = "Enabled"
			}
		},
		isDisabledFunc = function ()
			local f61_local0
			if Engine.GetDvarBool( "sm_enable" ) ~= false and Engine.GetDvarBool( "r_amdGPU" ) ~= true then
				f61_local0 = false
			else
				f61_local0 = true
			end
			return f61_local0
		end
	} )
	f37_local0[#f37_local0 + 1] = CreateExtraSpace()
	f37_local0[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_POST_PROCESS_OPTIONS" )
	if not Engine.IsMultiplayer() then
		f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@MENU_DOF",
			desc = "@PLATFORM_DOF_DESCRIPTION",
			dvar = "ui_r_dof_limit",
			optionList = {
				{
					text = "@MENU_OFF",
					value = 0
				},
				{
					text = "@PLATFORM_LOW_QUALITY",
					value = 1
				},
				{
					text = "@PLATFORM_MEDIUM_QUALITY",
					value = 2
				},
				{
					text = "@PLATFORM_HIGH_QUALITY",
					value = 3
				}
			}
		} )
	else
		f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@MENU_DOF",
			desc = "@PLATFORM_DOF_DESCRIPTION",
			dvar = "ui_r_dof_limit",
			style = "toggle",
			optionList = {
				{
					text = "@MENU_OFF",
					value = 0
				},
				{
					text = "@MENU_ON",
					value = 2
				}
			}
		} )
	end
	if not Engine.IsMultiplayer() then
		f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@PLATFORM_MOTIONBLUR",
			desc = "@PLATFORM_MOTIONBLUR_DESCRIPTION",
			dvar = "ui_r_mbLimit",
			optionList = {
				{
					text = "@MENU_OFF",
					value = 0
				},
				{
					text = "@PLATFORM_LOW_QUALITY",
					value = 1
				},
				{
					text = "@PLATFORM_MEDIUM_QUALITY",
					value = 2
				},
				{
					text = "@PLATFORM_HIGH_QUALITY",
					value = 3
				}
			}
		} )
	end
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_SSAO",
		desc = "@PLATFORM_SSAO_DESCRIPTION",
		dvar = "ui_r_ssaoLimit",
		optionList = {
			{
				text = "@MENU_OFF",
				value = 0
			},
			{
				text = "@MENU_NORMAL",
				value = 1
			},
			{
				text = "@PLATFORM_HBAO",
				value = 3
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_MDAO",
		desc = "@PLATFORM_MDAO_DESCRIPTION",
		dvar = "ui_r_mdaoLimit",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = 0
			},
			{
				text = "@MENU_ON",
				value = 2
			}
		},
		isDisabledFunc = function ()
			local f62_local0
			if LUI.PCOptions.GetDvarValue( "ui_r_ssaoLimit" ) ~= "0" and LUI.PCOptions.GetDvarValue( "ui_r_depthPrepass" ) ~= "None" then
				f62_local0 = false
			else
				f62_local0 = true
			end
			return f62_local0
		end
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_SUBSURFACE_SCATTERING",
		desc = "@PLATFORM_SUBSURFACE_SCATTERING_DESCRIPTION",
		dvar = "ui_r_sssLimit",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = 0
			},
			{
				text = "@MENU_ON",
				value = 1
			}
		},
		isDisabledFunc = function ()
			return LUI.PCOptions.GetDvarValue( "ui_r_depthPrepass" ) == "None"
		end
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_DEPTH_PREPASS",
		desc = "@PLATFORM_DEPTH_PREPASS_DESCRIPTION",
		dvar = "ui_r_depthPrepass",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = "None"
			},
			{
				text = "@MENU_ON",
				value = "All"
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = CreateExtraSpace()
	f37_local0[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_ANTI_ALIASING_OPTIONS" )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_POST_AA",
		desc = "@PLATFORM_POST_AA_DESCRIPTION",
		dvar = "ui_r_postAA",
		optionList = {
			{
				text = "@MENU_OFF",
				value = "None"
			},
			{
				text = "@PLATFORM_FXAA",
				value = "FXAA"
			},
			{
				text = "@PLATFORM_SMAA_1X",
				value = "SMAA 1x"
			},
			{
				text = "@PLATFORM_SMAA_T2X",
				value = "SMAA T2x"
			},
			{
				text = "@PLATFORM_FILMIC_SMAA_1X",
				value = "Filmic SMAA 1x"
			},
			{
				text = "@PLATFORM_FILMIC_SMAA_T2X",
				value = "Filmic SMAA T2x"
			}
		}
	} )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_SUPERSAMPLING",
		desc = "@PLATFORM_SUPERSAMPLING_DESCRIPTION",
		dvar = "ui_r_ssaaSamples",
		optionList = {
			{
				text = "@MENU_OFF",
				value = 1
			},
			{
				text = "@MENU_2X",
				value = 2
			},
			{
				text = "@MENU_4X",
				value = 4
			},
			{
				text = "@MENU_8X",
				value = 8
			},
			{
				text = "@MENU_16X",
				value = 16
			}
		}
	} )
	if 0 ~= Engine.GetDvarInt( "enable_video_options_preload_shader_controls" ) then
		f37_local0[#f37_local0 + 1] = CreateExtraSpace()
		f37_local0[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_SHADER_PRELOAD" )
		f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
			title = "@PLATFORM_UI_SHADER_PRELOAD",
			desc = "@PLATFORM_SHADER_PRELOAD_DESCRIPTION",
			dvar = "ui_r_preloadShaders",
			style = "toggle",
			optionList = {
				{
					text = "@MENU_OFF",
					value = false
				},
				{
					text = "@MENU_ON",
					value = true
				}
			}
		} )
		if not Engine.IsMultiplayer() then
			f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
				title = "@PLATFORM_UI_SHADER_PRELOAD_AFTER_CINEMATIC",
				desc = "@PLATFORM_SHADER_PRELOAD_AFTER_CINEMATIC_DESCRIPTION",
				dvar = "ui_r_preloadShadersAfterCinematic",
				style = "toggle",
				optionList = {
					{
						text = "@MENU_OFF",
						value = true
					},
					{
						text = "@MENU_ON",
						value = false
					}
				},
				isDisabledFunc = function ()
					return LUI.PCOptions.GetDvarValue( "ui_r_preloadShaders" ) == "false"
				end
			} )
		end
	end
	f37_local0[#f37_local0 + 1] = CreateExtraSpace()
	f37_local0[#f37_local0 + 1] = GetDivider( "@PLATFORM_UI_MISCELLANEOUS_OPTIONS" )
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@MENU_BULLET_IMPACTS",
		desc = "@PLATFORM_BULLET_IMPACTS_DESCRIPTION",
		dvar = "ui_fx_marks",
		style = "toggle",
		optionList = {
			{
				text = "@MENU_OFF",
				value = false
			},
			{
				text = "@MENU_ON",
				value = true
			}
		}
	} )
	local f37_local3 = {}
	local f37_local4 = 8
	local f37_local5 = 2
	for f37_local7 = 0, f37_local4 - f37_local5, 1 do
		local f37_local9 = f37_local5 + f37_local7
		f37_local3[f37_local7 + 1] = {
			text = Engine.MarkLocalized( tostring( f37_local9 ) ),
			value = f37_local9
		}
	end
	f37_local0[#f37_local0 + 1] = VideoOptionFactory( {
		title = "@PLATFORM_UI_DLIGHT_FORCE_LIMIT",
		desc = "@PLATFORM_DLIGHT_FORCE_LIMIT_DESCRIPTION",
		dvar = "ui_r_dlightForceLimit",
		style = "cycle",
		optionList = f37_local3
	} )
	return f37_local0
end

function OnVideoChange( f65_arg0, f65_arg1 )
	LUI.PCOptions.TransferSettingsToUI()
	local f65_local0 = Engine.GetLuiRoot()
	local f65_local1 = f65_local0:getFirstDescendentById( "advanced_video_option_id" )
	f65_local1:processEvent( {
		name = "content_refresh"
	} )
	f65_local1:processEvent( {
		name = "refresh_disabled"
	} )
	local f65_local2 = f65_local0:getFirstDescendentById( "videoAdapterInfoContainer" )
	f65_local2:processEvent( {
		name = "menu_refresh"
	} )
	local f65_local3 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
	if f65_local3.selectorButtonId ~= nil then
		local f65_local4 = f65_local0:getFirstDescendentById( f65_local3.selectorButtonId )
		f65_local4:processEvent( {
			name = "button_action"
		} )
	end
end

function GetVideoAdapterInfoElement()
	local f66_local0 = CoD.TextSettings.TitleFontMedium
	local f66_local1 = CoD.TextSettings.TitleFontSmall
	return {
		type = "UIElement",
		id = "videoAdapterInfoContainer",
		childrenFeeder = function ()
			local f67_local0 = Engine.GetEstimatedVRAMUsageFromUISettingsMB()
			local f67_local1 = Engine.GetAvailableTextureMemMB()
			local f67_local2 = Colors.white
			local f67_local3, f67_local4 = nil
			if Engine.ShouldWarnLowVRAM() then
				f67_local3 = Colors.red
			else
				f67_local3 = Colors.white
			end
			if Engine.HasNoDedicatedVRAM() then
				f67_local4 = tostring( f67_local0 ) .. Engine.Localize( "@PLATFORM_UI_MB_USED" )
			else
				f67_local4 = tostring( f67_local0 ) .. " / " .. tostring( f67_local1 ) .. " " .. Engine.Localize( "@PLATFORM_UI_MB_USED" )
			end
			return {
				{
					type = "UIText",
					id = "videoAdapterTitle",
					properties = {
						text = Engine.Localize( "@PLATFORM_UI_VIDEO_ADAPTER" )
					},
					states = {
						default = {
							font = f66_local0.Font,
							alignment = LUI.Alignment.Right,
							top = 140,
							left = 85,
							width = 485,
							height = f66_local0.Height,
							color = Colors.s1.text_focused,
							alpha = 1
						}
					}
				},
				{
					type = "UIText",
					id = "videoAdapter",
					properties = {
						text = LUI.PCOptions.GetDvarValue( "r_adapterName" )
					},
					states = {
						default = {
							font = f66_local1.Font,
							alignment = LUI.Alignment.Right,
							top = 170,
							left = 85,
							width = 485,
							height = f66_local1.Height,
							alpha = 1
						}
					}
				},
				{
					type = "UIText",
					id = "videoAdapterMemoryTitle",
					properties = {
						text = Engine.Localize( "@PLATFORM_UI_DEDICATED_VIDEO_MEMORY" )
					},
					states = {
						default = {
							font = f66_local0.Font,
							alignment = LUI.Alignment.Right,
							top = 210,
							left = 85,
							width = 485,
							height = f66_local0.Height,
							color = Colors.s1.text_focused,
							alpha = 1
						}
					}
				},
				{
					type = "UIText",
					id = "videoAdapterMemory",
					properties = {
						text = Engine.Localize( "@PLATFORM_UI_MEGA_BYTE_ABREV", tostring( f67_local1 ) )
					},
					states = {
						default = {
							font = f66_local1.Font,
							alignment = LUI.Alignment.Right,
							top = 240,
							left = 85,
							width = 485,
							height = f66_local1.Height,
							alpha = 1,
							color = f67_local3
						}
					}
				}
			}
		end
		
	}
end

function advanced_video()
	LUI.PCOptions.TransferSettingsToUI()
	local f68_local0 = {
		type = "UIElement",
		id = "advanced_video_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			}
		},
		handlers = {
			menu_create = function ( f69_arg0, f69_arg1 )
				local f69_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
				f69_local0.selectorValues = nil
				f69_local0.selectorUpdateValueFunc = nil
				f69_local0.selectorButtonId = nil
				f69_local0.selectorDefaultDesc = nil
				f69_local0.selectorPriorValueIndex = -1
				Engine.ExecNow( "profile_menuDvarsSetup" )
				f69_arg0:registerEventHandler( "onVideoChange", OnVideoChange )
				f69_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
				PersistentBackground.Hide( 1 )
			end,
			menu_close = function ( f70_arg0, f70_arg1 )
				Engine.ExecNow( "profile_menuDvarsFinish" )
				PersistentBackground.Show( 1 )
			end
		}
	}
	local f68_local1 = {}
	local f68_local2 = {
		type = "UIImage",
		id = "advanced_video_bg_1_id",
		states = {
			default = {
				leftAnchor = true,
				topAnchor = true,
				top = 25,
				bottom = 660,
				left = 40,
				right = 685,
				alpha = 0.5,
				material = RegisterMaterial( "white" ),
				color = Colors.black
			}
		}
	}
	local f68_local3 = {
		type = "generic_menu_title",
		properties = {
			menu_title = Engine.Localize( "@LUA_MENU_ADVANCED_VIDEO" )
		}
	}
	local f68_local4 = {
		type = "UIVerticalList",
		id = "advanced_video_option_id",
		properties = {
			exclusiveController = MBh.Property( "exclusiveController" )
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = GenericMenuDims.menu_top,
				bottom = GenericMenuDims.menu_bottom,
				left = GenericMenuDims.menu_left,
				right = GenericMenuDims.menu_right_wide
			}
		},
		handlers = {
			menu_create = function ( f71_arg0 )
				local self = nil
				local f71_local1 = 10
				local f71_local2 = 13
				self = LUI.UIVerticalScrollbar.new( {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = false,
					width = f71_local1,
					top = GenericMenuDims.menu_top,
					height = f71_local2 * LUI.MenuTemplate.ButtonStyle.height,
					left = GenericMenuDims.menu_right_wide + 10
				}, f71_arg0, f71_local1 )
				local f71_local3 = f71_arg0:getParent()
				f71_local3:addElement( self )
				ListPaging.InitList( f71_arg0, f71_local2, 10, false, false, {
					containerWidth = GenericMenuDims.menu_right_wide - GenericMenuDims.menu_left,
					containerHeight = 32
				}, self )
			end
		},
		childrenFeeder = AdvancedVideoOptionsFeeder
	}
	local f68_local5 = GetVideoAdapterInfoElement()
	local f68_local6 = {
		type = "UIElement",
		id = "advanced_video_selector_parent_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = 40,
				bottom = 600,
				left = 720,
				right = 1200,
				alpha = 0
			},
			visible = {
				alpha = 1
			},
			hidden = {
				alpha = 0
			}
		},
		children = {
			{
				type = "generic_menu_titlebar",
				id = "advanced_video_selector_title_id",
				properties = {
					title_bar_text = "",
					fill_alpha = 1,
					border_alpha = 1
				},
				states = {
					default = {
						leftAnchor = true,
						topAnchor = true,
						top = 0,
						right = 460,
						bottom = GenericTitleBarDims.TitleBarHeight
					}
				}
			},
			{
				type = "UIVerticalList",
				id = "advanced_video_selector_id",
				states = {
					default = {
						leftAnchor = true,
						topAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight,
						right = 460
					}
				},
				childrenFeeder = VideoOptionSelectorFeeder
			}
		}
	}
	local f68_local7 = {
		type = "button_helper_text_main",
		id = "button_helper_text_id"
	}
	local f68_local8 = {
		type = "UIBindButton",
		id = "back_button",
		handlers = {
			button_secondary = function ( f72_arg0, f72_arg1 )
				local f72_local0 = Engine.GetLuiRoot()
				local f72_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
				if f72_local1.selectorValues then
					CloseSelector()
					f72_local1.mainMenu:processEvent( {
						name = "gain_focus",
						immediate = true
					} )
				else
					LUI.FlowManager.RequestLeaveMenu( f72_arg0 )
				end
			end
		}
	}
	local f68_local9 = LUI.MenuTemplate.GetMenuDescriptionType( nil, 7, 210, -600, 650, 300 )
	f68_local0.children = f68_local2
	return f68_local0
end

LUI.MenuBuilder.registerDef( "advanced_video", advanced_video )
LockTable( _M )
