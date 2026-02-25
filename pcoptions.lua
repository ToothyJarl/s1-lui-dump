local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.PCOptionsMenu = InheritFrom( LUI.GroupedOptionsBase )
Category = {
	Video = 1,
	Audio = 2,
	Control = 3,
	Voice = 4,
	Optimal = 5,
	SystemInfo = 6
}
f0_local0 = nil
function ButtonMenuAction( f1_arg0, f1_arg1 )
	collectgarbage( "collect" )
	local f1_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f1_arg0 )
	if f1_local0.lockedButton == nil then
		f1_local0.lockedButton = f1_local0.currentOptionsCategory
	end
	LUI.FlowManager.RequestAddMenu( f1_arg0, f1_arg0.properties.menu, true, f1_arg1.controller, false )
end

function ChatDisableFunc( f2_arg0, f2_arg1 )
	local f2_local0 = SinglePlayerDisabled( f2_arg0, f2_arg1 )
	if not f2_local0 then
		f2_local0 = GamepadDisabledFunc( f2_arg0, f2_arg1 )
	end
	return f2_local0
end

function GamepadDisabledFunc( f3_arg0, f3_arg1 )
	return Engine.IsGamepadEnabled()
end

function OnVideoChange( f4_arg0, f4_arg1 )
	TransferSettingsToUI()
	local f4_local0 = Engine.GetLuiRoot()
	local f4_local1 = f4_local0:getFirstDescendentById( "pc_controls_window_content" )
	f4_local1:processEvent( {
		name = "pre_menu_refresh"
	} )
	f4_local1:processEvent( {
		name = "menu_refresh"
	} )
	f4_local1:processEvent( {
		name = "gain_focus"
	} )
end

function SetDvarValue( f5_arg0, f5_arg1 )
	if Engine.GetDvarType( f5_arg0 ) == nil then
		Engine.SetDvarFromString( f5_arg0, tostring( f5_arg1 ) )
	elseif Engine.GetDvarType( f5_arg0 ) == DvarTypeTable.DvarInt then
		Engine.SetDvarInt( f5_arg0, tonumber( f5_arg1 ) )
	elseif Engine.GetDvarType( f5_arg0 ) == DvarTypeTable.DvarFloat then
		Engine.SetDvarFloat( f5_arg0, tonumber( f5_arg1 ) )
	elseif Engine.GetDvarType( f5_arg0 ) == DvarTypeTable.DvarBool then
		if type( f5_arg1 ) == "boolean" then
			Engine.SetDvarBool( f5_arg0, f5_arg1 )
		elseif type( f5_arg1 ) == "string" and f5_arg1 == "true" then
			Engine.SetDvarBool( f5_arg0, true )
		elseif type( f5_arg1 ) == "string" and f5_arg1 == "false" then
			Engine.SetDvarBool( f5_arg0, false )
		else
			Engine.SetDvarBool( f5_arg0, tonumber( f5_arg1 ) ~= 0 )
		end
	elseif Engine.GetDvarType( f5_arg0 ) == DvarTypeTable.DvarEnum then
		if type( f5_arg1 ) == "string" then
			Engine.SetDvarString( f5_arg0, f5_arg1 )
		else
			Engine.SetDvarInt( f5_arg0, f5_arg1 )
		end
	elseif Engine.GetDvarType( f5_arg0 ) == DvarTypeTable.DvarString then
		Engine.SetDvarString( f5_arg0, tostring( f5_arg1 ) )
	else
		DebugPrint( "WARNING: Unsupported SetDvarValue type " .. tostring( Engine.GetDvarType( f5_arg0 ) ) .. " for dvar " .. f5_arg0 )
	end
end

function GetDvarValue( f6_arg0 )
	if Engine.GetDvarType( f6_arg0 ) == DvarTypeTable.DvarInt then
		return tostring( Engine.GetDvarInt( f6_arg0 ) )
	elseif Engine.GetDvarType( f6_arg0 ) == DvarTypeTable.DvarFloat then
		return tostring( Engine.GetDvarFloat( f6_arg0 ) )
	elseif Engine.GetDvarType( f6_arg0 ) == DvarTypeTable.DvarBool then
		return tostring( Engine.GetDvarBool( f6_arg0 ) )
	elseif Engine.GetDvarType( f6_arg0 ) == DvarTypeTable.DvarEnum then
		return Engine.GetDvarString( f6_arg0 )
	elseif Engine.GetDvarType( f6_arg0 ) == DvarTypeTable.DvarString then
		return Engine.GetDvarString( f6_arg0 )
	else
		DebugPrint( "WARNING: Unsupported GetDvarValue type " .. tostring( Engine.GetDvarType( f6_arg0 ) ) .. " for dvar " .. f6_arg0 )
		return ""
	end
end

function TransferSettingsToUI()
	DebugPrint( "TransferSettingsToUI" )
	local f7_local0 = Engine.GetDvarBool( "r_fullscreen" )
	local f7_local1 = Engine.GetDvarBool( "r_fullscreenWindow" )
	if f7_local0 and not f7_local1 then
		SetDvarValue( "ui_r_displayMode", "fullscreen" )
	elseif f7_local0 and f7_local1 then
		SetDvarValue( "ui_r_displayMode", "windowed_no_border" )
	elseif not f7_local0 then
		SetDvarValue( "ui_r_displayMode", "windowed" )
	end
	SetDvarValue( "ui_r_adapter", GetDvarValue( "r_adapter" ) )
	SetDvarValue( "ui_r_monitor", GetDvarValue( "r_monitor" ) )
	SetDvarValue( "ui_r_mode", GetDvarValue( "r_mode" ) )
	SetDvarValue( "ui_r_refreshRate", GetDvarValue( "r_refreshRate" ) )
	SetDvarValue( "ui_r_vsync", GetDvarValue( "r_vsync" ) )
	if Engine.IsMultiplayer() then
		SetDvarValue( "ui_cg_fov", GetDvarValue( "cg_fov" ) )
	end
	SetDvarValue( "ui_r_aspectratio", GetDvarValue( "r_aspectratio" ) )
	SetDvarValue( "ui_r_imageQuality", GetDvarValue( "r_imageQuality" ) )
	SetDvarValue( "ui_r_fill_texture_memory", GetDvarValue( "r_fill_texture_memory" ) )
	SetDvarValue( "ui_r_picmip", GetDvarValue( "r_picmip" ) )
	SetDvarValue( "ui_r_picmip_bump", GetDvarValue( "r_picmip_bump" ) )
	SetDvarValue( "ui_r_picmip_spec", GetDvarValue( "r_picmip_spec" ) )
	SetDvarValue( "ui_r_texFilterAnisoMin", GetDvarValue( "r_texFilterAnisoMin" ) )
	SetDvarValue( "ui_sm_enable", GetDvarValue( "sm_enable" ) )
	SetDvarValue( "ui_sm_tileResolution", GetDvarValue( "sm_tileResolution" ) )
	SetDvarValue( "ui_sm_cacheSunShadow", GetDvarValue( "sm_cacheSunShadow" ) )
	SetDvarValue( "ui_sm_cacheSpotShadows", GetDvarValue( "sm_cacheSpotShadows" ) )
	SetDvarValue( "ui_r_dof_limit", GetDvarValue( "r_dof_limit" ) )
	SetDvarValue( "ui_r_mbLimit", GetDvarValue( "r_mbLimit" ) )
	SetDvarValue( "ui_r_ssaoLimit", GetDvarValue( "r_ssaoLimit" ) )
	SetDvarValue( "ui_r_mdaoLimit", GetDvarValue( "r_mdaoLimit" ) )
	SetDvarValue( "ui_r_sssLimit", GetDvarValue( "r_sssLimit" ) )
	SetDvarValue( "ui_r_depthPrepass", GetDvarValue( "r_depthPrepass" ) )
	SetDvarValue( "ui_r_postAA", GetDvarValue( "r_postAA" ) )
	SetDvarValue( "ui_r_ssaaSamples", GetDvarValue( "r_ssaaSamples" ) )
	SetDvarValue( "ui_r_preloadShaders", GetDvarValue( "r_preloadShaders" ) )
	SetDvarValue( "ui_r_preloadShadersAfterCinematic", GetDvarValue( "r_preloadShadersAfterCinematic" ) )
	SetDvarValue( "ui_fx_marks", GetDvarValue( "fx_marks" ) )
	SetDvarValue( "ui_r_dlightForceLimit", GetDvarValue( "r_dlightForceLimit" ) )
end

function TransferSettingsToGame()
	DebugPrint( "TransferSettingsToGame" )
	local f8_local0 = GetDvarValue( "ui_r_displayMode" )
	if f8_local0 == "fullscreen" then
		SetDvarValue( "r_fullscreen", true )
		SetDvarValue( "r_fullscreenWindow", false )
	elseif f8_local0 == "windowed_no_border" then
		SetDvarValue( "r_fullscreen", true )
		SetDvarValue( "r_fullscreenWindow", true )
	elseif f8_local0 == "windowed" then
		SetDvarValue( "r_fullscreen", false )
	else
		DebugPrint( "WARNING: Unsupported display mode " .. f8_local0 )
	end
	SetDvarValue( "r_adapter", Engine.GetDvarString( "ui_r_adapter" ) )
	SetDvarValue( "r_monitor", Engine.GetDvarString( "ui_r_monitor" ) )
	SetDvarValue( "r_mode", Engine.GetDvarString( "ui_r_mode" ) )
	SetDvarValue( "r_refreshRate", Engine.GetDvarString( "ui_r_refreshRate" ) )
	SetDvarValue( "r_vsync", Engine.GetDvarString( "ui_r_vsync" ) )
	if Engine.IsMultiplayer() then
		SetDvarValue( "cg_fov", Engine.GetDvarString( "ui_cg_fov" ) )
	end
	SetDvarValue( "r_aspectratio", Engine.GetDvarString( "ui_r_aspectratio" ) )
	SetDvarValue( "r_imageQuality", Engine.GetDvarString( "ui_r_imageQuality" ) )
	SetDvarValue( "r_fill_texture_memory", Engine.GetDvarString( "ui_r_fill_texture_memory" ) )
	SetDvarValue( "r_picmip", Engine.GetDvarString( "ui_r_picmip" ) )
	SetDvarValue( "r_picmip_bump", Engine.GetDvarString( "ui_r_picmip_bump" ) )
	SetDvarValue( "r_picmip_spec", Engine.GetDvarString( "ui_r_picmip_spec" ) )
	SetDvarValue( "r_texFilterAnisoMin", Engine.GetDvarString( "ui_r_texFilterAnisoMin" ) )
	SetDvarValue( "sm_enable", Engine.GetDvarString( "ui_sm_enable" ) )
	SetDvarValue( "sm_tileResolution", Engine.GetDvarString( "ui_sm_tileResolution" ) )
	SetDvarValue( "sm_cacheSunShadow", Engine.GetDvarString( "ui_sm_cacheSunShadow" ) )
	SetDvarValue( "sm_cacheSpotShadows", Engine.GetDvarString( "ui_sm_cacheSpotShadows" ) )
	SetDvarValue( "r_dof_limit", Engine.GetDvarString( "ui_r_dof_limit" ) )
	SetDvarValue( "r_mbLimit", Engine.GetDvarString( "ui_r_mbLimit" ) )
	SetDvarValue( "r_ssaoLimit", Engine.GetDvarString( "ui_r_ssaoLimit" ) )
	SetDvarValue( "r_mdaoLimit", Engine.GetDvarString( "ui_r_mdaoLimit" ) )
	SetDvarValue( "r_sssLimit", Engine.GetDvarString( "ui_r_sssLimit" ) )
	SetDvarValue( "r_depthPrepass", Engine.GetDvarString( "ui_r_depthPrepass" ) )
	SetDvarValue( "r_postAA", Engine.GetDvarString( "ui_r_postAA" ) )
	SetDvarValue( "r_ssaaSamples", Engine.GetDvarString( "ui_r_ssaaSamples" ) )
	SetDvarValue( "r_preloadShaders", Engine.GetDvarString( "ui_r_preloadShaders" ) )
	SetDvarValue( "r_preloadShadersAfterCinematic", Engine.GetDvarString( "ui_r_preloadShadersAfterCinematic" ) )
	SetDvarValue( "fx_marks", Engine.GetDvarString( "ui_fx_marks" ) )
	SetDvarValue( "r_dlightForceLimit", Engine.GetDvarString( "ui_r_dlightForceLimit" ) )
end

function LeavePCOptionsMenu( f9_arg0, f9_arg1 )
	if Engine.InFrontend() then
		if PersistentBackground.IsCurrent( PersistentBackground.Variants.OptionsBackground ) then
			PersistentBackground.Hide( PersistentBackground.Duration )
		elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.MPBackground ) then
			PersistentBackground.ChangeBackground( CoD.Background.DefaultStatic, CoD.Background.Default )
		elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
			PersistentBackground.PopStackedBackground()
		end
	end
	LUI.FlowManager.RequestLeaveMenu( f9_arg0 )
end

function optimal_notice()
	return {
		type = "generic_yesno_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_RESET_SYSTEM_DEFAULTS" ),
			message_text = Engine.Localize( "@MENU_RESTORE_DEFAULTS" ),
			yes_action = function ( f11_arg0, f11_arg1 )
				Engine.SetRecommended()
				Engine.Exec( "wait; wait; r_applyPicmip;" )
			end
			,
			no_action = function ( f12_arg0, f12_arg1 )
				DebugPrint( "Running generic_onfirmation_popup no action" )
			end
			,
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_NO" )
		}
	}
end

function OptionFactory( f13_arg0, f13_arg1, f13_arg2, f13_arg3, f13_arg4, f13_arg5, f13_arg6 )
	local f13_local0 = nil
	local f13_local1 = 1
	local f13_local2 = Engine.GetDvarType( f13_arg0 )
	if f13_local2 == DvarTypeTable.DvarString then
		f13_local0 = Engine.GetDvarString( f13_arg0 )
	elseif f13_local2 == DvarTypeTable.DvarInt then
		f13_local0 = Engine.GetDvarInt( f13_arg0 )
	elseif f13_local2 == DvarTypeTable.DvarBool then
		f13_local0 = Engine.GetDvarBool( f13_arg0 )
	end
	for f13_local6, f13_local7 in pairs( f13_arg3 ) do
		if tostring( f13_local7.value ) == tostring( f13_local0 ) then
			f13_local1 = f13_local6
			break
		end
	end
	f13_local3 = function ( f14_arg0, f14_arg1 )
		if f13_local2 == DvarTypeTable.DvarString then
			Engine.SetDvarString( f13_arg0, f13_arg3[f13_local1].value )
		elseif f13_local2 == DvarTypeTable.DvarInt then
			Engine.SetDvarInt( f13_arg0, f13_arg3[f13_local1].value )
		elseif f13_local2 == DvarTypeTable.DvarBool then
			Engine.SetDvarBool( f13_arg0, f13_arg3[f13_local1].value )
		end
		if f13_arg5 then
			Engine.Exec( "vid_sync" )
			TransferSettingsToGame()
			Engine.Exec( "vid_reconfig" )
		end
		OptionsWindowTriggerPartialRefresh( f14_arg0, f14_arg1 )
	end
	
	f13_local4 = {
		type = "UIGenericButton",
		id = "option_" .. f13_arg0,
		disabledFunc = f13_arg4 or function ()
			return false
		end
		
	}
	f13_local5 = {
		style = GenericButtonSettings.Styles.GlassButton,
		substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
		variant = GenericButtonSettings.Variants.Select,
		button_text = Engine.Localize( f13_arg1 )
	}
	if f13_arg2 then
		f13_local6 = Engine.Localize( f13_arg2 )
		if not f13_local6 then
		
		else
			f13_local5.desc_text = f13_local6
			f13_local5.text_padding_with_content = 10
			f13_local5.text_align_with_content = LUI.Alignment.Left
			f13_local5.button_display_func = function ( f16_arg0, f16_arg1 )
				local f16_local0
				if not f13_arg6 then
					f16_local0 = Engine.Localize( f13_arg3[f13_local1].text )
					if not f16_local0 then
					
					else
						return f16_local0
					end
				end
				f16_local0 = f13_arg3[f13_local1].text
			end
			
			f13_local5.button_left_func = function ( f17_arg0, f17_arg1 )
				f13_local1 = 1 + (#f13_arg3 + f13_local1 - 1 - 1) % #f13_arg3
				f13_local3( f17_arg0, f17_arg1 )
			end
			
			f13_local5.button_right_func = function ( f18_arg0, f18_arg1 )
				f13_local1 = 1 + (f13_local1 - 1 + 1) % #f13_arg3
				f13_local3( f18_arg0, f18_arg1 )
			end
			
			f13_local4.properties = f13_local5
			f13_local4.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" )
			}
			return f13_local4
		end
	end
	f13_local6 = ""
end

function AdvOptionFactory( f19_arg0, f19_arg1, f19_arg2, f19_arg3, f19_arg4, f19_arg5, f19_arg6 )
	local f19_local0 = nil
	local f19_local1 = 1
	local f19_local2 = {}
	local f19_local3 = 1
	local f19_local4 = Engine.GetDvarType( f19_arg0 )
	if f19_local4 == DvarTypeTable.DvarString then
		f19_local0 = Engine.GetDvarString( f19_arg0 )
	elseif f19_local4 == DvarTypeTable.DvarInt then
		f19_local0 = Engine.GetDvarInt( f19_arg0 )
	elseif f19_local4 == DvarTypeTable.DvarBool then
		f19_local0 = Engine.GetDvarBool( f19_arg0 )
	end
	for f19_local8, f19_local9 in pairs( f19_arg3 ) do
		if f19_local9.enabled then
			f19_local2[f19_local3] = f19_local9
			if f19_local9.default then
				f19_local1 = f19_local3
			end
			f19_local3 = f19_local3 + 1
		end
	end
	for f19_local8, f19_local9 in pairs( f19_local2 ) do
		if f19_local9.value == f19_local0 then
			f19_local1 = f19_local8
			break
		end
	end
	if f19_local2[f19_local1].value ~= f19_local0 then
		f19_local0 = f19_local2[f19_local1].value
		if f19_local4 == DvarTypeTable.DvarString then
			Engine.SetDvarString( f19_arg0, f19_local0 )
		elseif f19_local4 == DvarTypeTable.DvarInt then
			Engine.SetDvarInt( f19_arg0, f19_local0 )
		elseif f19_local4 == DvarTypeTable.DvarBool then
			Engine.SetDvarBool( f19_arg0, f19_local0 )
		end
	end
	f19_local5 = function ( f20_arg0, f20_arg1 )
		if f19_local4 == DvarTypeTable.DvarString then
			Engine.SetDvarString( f19_arg0, f19_local2[f19_local1].value )
		elseif f19_local4 == DvarTypeTable.DvarInt then
			Engine.SetDvarInt( f19_arg0, f19_local2[f19_local1].value )
		elseif f19_local4 == DvarTypeTable.DvarBool then
			Engine.SetDvarBool( f19_arg0, f19_local2[f19_local1].value )
		end
		if f19_arg5 then
			Engine.Exec( "vid_sync" )
			TransferSettingsToGame()
			Engine.Exec( "vid_reconfig" )
		end
		OptionsWindowTriggerPartialRefresh( f20_arg0, f20_arg1 )
	end
	
	f19_local6 = {
		type = "UIGenericButton",
		id = "option_" .. f19_arg0,
		disabledFunc = f19_arg4 or function ()
			return false
		end
		
	}
	f19_local7 = {
		style = GenericButtonSettings.Styles.GlassButton,
		substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
		variant = GenericButtonSettings.Variants.Select,
		button_text = Engine.Localize( f19_arg1 )
	}
	if f19_arg2 then
		f19_local8 = Engine.Localize( f19_arg2 )
		if not f19_local8 then
		
		else
			f19_local7.desc_text = f19_local8
			f19_local7.text_padding_with_content = 10
			f19_local7.text_align_with_content = LUI.Alignment.Left
			f19_local7.button_display_func = function ( f22_arg0, f22_arg1 )
				local f22_local0
				if not f19_arg6 then
					f22_local0 = Engine.Localize( f19_local2[f19_local1].text )
					if not f22_local0 then
					
					else
						return f22_local0
					end
				end
				f22_local0 = f19_local2[f19_local1].text
			end
			
			f19_local7.button_left_func = function ( f23_arg0, f23_arg1 )
				f19_local1 = 1 + (#f19_local2 + f19_local1 - 1 - 1) % #f19_local2
				f19_local5( f23_arg0, f23_arg1 )
			end
			
			f19_local7.button_right_func = function ( f24_arg0, f24_arg1 )
				f19_local1 = 1 + (f19_local1 - 1 + 1) % #f19_local2
				f19_local5( f24_arg0, f24_arg1 )
			end
			
			f19_local6.properties = f19_local7
			f19_local6.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" )
			}
			return f19_local6
		end
	end
	f19_local8 = ""
end

function OptionFactoryProfileData( f25_arg0, f25_arg1, f25_arg2, f25_arg3, f25_arg4, f25_arg5, f25_arg6 )
	local f25_local0 = Engine.GetProfileData( f25_arg0 )
	local f25_local1 = 1
	for f25_local5, f25_local6 in pairs( f25_arg4 ) do
		if f25_local6.value == f25_local0 then
			f25_local1 = f25_local5
			break
		end
	end
	f25_local2 = function ( f26_arg0, f26_arg1 )
		Engine.Exec( f25_arg1 )
		if f25_arg6 then
			Engine.Exec( "vid_sync" )
			TransferSettingsToGame()
			Engine.Exec( "vid_reconfig" )
		end
		OptionsWindowTriggerPartialRefresh( f26_arg0, f26_arg1 )
	end
	
	f25_local3 = {
		type = "UIGenericButton",
		id = "option_" .. f25_arg0,
		disabledFunc = f25_arg5 or function ()
			return false
		end
		
	}
	f25_local4 = {
		style = GenericButtonSettings.Styles.GlassButton,
		variant = GenericButtonSettings.Variants.Select,
		button_text = Engine.Localize( f25_arg2 )
	}
	if f25_arg3 then
		f25_local5 = Engine.Localize( f25_arg3 )
		if not f25_local5 then
		
		else
			f25_local4.desc_text = f25_local5
			f25_local4.text_padding_with_content = 10
			f25_local4.text_align_with_content = LUI.Alignment.Left
			f25_local4.button_display_func = function ( f28_arg0, f28_arg1 )
				return Engine.Localize( f25_arg4[f25_local1].text )
			end
			
			f25_local4.button_left_func = function ( f29_arg0, f29_arg1 )
				f25_local1 = 1 + (#f25_arg4 + f25_local1 - 1 - 1) % #f25_arg4
				f25_local2( f29_arg0, f29_arg1 )
			end
			
			f25_local4.button_right_func = function ( f30_arg0, f30_arg1 )
				f25_local1 = 1 + (f25_local1 - 1 + 1) % #f25_arg4
				f25_local2( f30_arg0, f30_arg1 )
			end
			
			f25_local3.properties = f25_local4
			f25_local3.handlers = {
				element_refresh = MBh.EmitEvent( "content_refresh" )
			}
			return f25_local3
		end
	end
	f25_local5 = ""
end

function PCOptionsMainCreate( f31_arg0 )
	if Engine.InFrontend() and not Engine.IsMultiplayer() then
		PersistentBackground.ProcessEvent( {
			name = "update_sp_persistent_background",
			newImage = RegisterMaterial( CoD.Background.SPOptionsStatic ),
			newVideo = CoD.Background.SPOptions
		} )
	end
	if Engine.IsMultiplayer() and Engine.InFrontend() then
		if Lobby.virtualLobbyStarted or Engine.GetDvarBool( "virtualLobbyActive" ) then
			PersistentBackground.Set( PersistentBackground.Variants.OptionsBackground )
			PersistentBackground.Show( PersistentBackground.Duration )
		elseif PersistentBackground.UseCoopBkg then
			PersistentBackground.PushStackedBackground( CoD.CoopBackground.Options )
		else
			PersistentBackground.ChangeBackground( CoD.Background.DefaultOptionsStatic, CoD.Background.DefaultOptions )
		end
	end
	Engine.ExecNow( "profile_menuDvarsSetup" )
	local f31_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f31_arg0 )
	if not f31_local0.currentOptionsCategory then
		f31_local0.currentOptionsCategory = "video_options"
	end
end

function SliderOptionFactory( f32_arg0, f32_arg1, f32_arg2, f32_arg3, f32_arg4, f32_arg5, f32_arg6, f32_arg7, f32_arg8, f32_arg9, f32_arg10 )
	local f32_local0 = function ( f33_arg0, f33_arg1, f33_arg2, f33_arg3, f33_arg4 )
		local f33_local0 = Engine.GetDvarFloat( f32_arg0 )
		if f33_local0 then
			Engine.SetDvarFloat( f32_arg0, math.min( f33_arg3, math.max( f33_arg2, f33_local0 + f33_arg4 ) ) )
			if f32_arg10 ~= nil then
				f33_arg0:dispatchEventToRoot( {
					name = f32_arg10,
					immediate = true
				} )
			end
		end
		Engine.MenuDvarsFinish( f33_arg1.controller )
	end
	
	local f32_local1 = {
		type = "UIGenericButton",
		id = "options_" .. f32_arg0,
		disabledFunc = f32_arg9 or function ()
			return false
		end
		
	}
	local f32_local2 = {
		style = GenericButtonSettings.Styles.GlassButton,
		substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
		variant = GenericButtonSettings.Variants.Slider,
		button_text = Engine.Localize( f32_arg1 )
	}
	local f32_local3
	if f32_arg2 then
		f32_local3 = Engine.Localize( f32_arg2 )
		if not f32_local3 then
		
		else
			f32_local2.desc_text = f32_local3
			f32_local2.text_padding_with_content = 10
			f32_local2.text_align_with_content = LUI.Alignment.Left
			f32_local2.button_display_func = function ( f35_arg0, f35_arg1 )
				local f35_local0 = Engine.GetDvarFloat( f32_arg0 )
				if f35_local0 then
					local f35_local1 = (f35_local0 - f32_arg3) / (f32_arg4 - f32_arg3)
					if f32_arg8 then
						f35_local1 = 1 - f35_local1
					end
					return f35_local1
				else
					
				end
			end
			
			f32_local2.button_left_func = function ( f36_arg0, f36_arg1 )
				f32_local0( f36_arg0, f36_arg1, f32_arg3, f32_arg4, -f32_arg5 )
			end
			
			f32_local2.button_right_func = function ( f37_arg0, f37_arg1 )
				f32_local0( f37_arg0, f37_arg1, f32_arg3, f32_arg4, f32_arg5 )
			end
			
			f32_local2.button_over_func = f32_arg6
			f32_local2.button_up_func = f32_arg7
			f32_local1.properties = f32_local2
			return f32_local1
		end
	end
	f32_local3 = ""
end

function OptionsFeeder()
	local f38_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "pc_controls" )
	local f38_local1 = f38_local0.currentOptionsCategory
	if f38_local1 == Category.Video then
		return VideoOptionsFeeder()
	elseif f38_local1 == Category.Audio then
		return AudioOptionsFeeder()
	elseif f38_local1 == Category.Voice then
		return VoiceOptionsFeeder()
	elseif f38_local1 == Category.Control then
		return ControlOptionsFeeder()
	else
		
	end
end

function PCOptionsMainClose( f39_arg0, f39_arg1 )
	Engine.ExecNow( "profile_menuDvarsFinish" )
	Engine.Exec( "updategamerprofile" )
end

LUI.PCOptionsMenu.OnMainButtonSelect = function ( f40_arg0, f40_arg1, f40_arg2 )
	local f40_local0 = f40_arg2.subOptionsData.category
	if f40_local0 == Category.Optimal then
		local f40_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f40_arg0 )
		f40_local1.lockedButton = nil
		f40_arg0.list:dispatchEventToChildren( {
			name = "button_unlock",
			immediate = true
		} )
		LUI.FlowManager.RequestAddMenu( f40_arg0, "optimal_notice", false, f40_arg1.controller, false )
		return 
	elseif f40_local0 == Category.SystemInfo then
		LUI.FlowManager.RequestAddMenu( f40_arg0, "SystemInfo", true, f40_arg1.controller )
		return 
	else
		LUI.GroupedOptionsBase.OnMainButtonSelect( f40_arg0, f40_arg1, f40_arg2 )
		f40_arg0:dispatchEventToChildren( {
			name = "sp_voice_disable",
			immediate = true
		} )
	end
end

LUI.PCOptionsMenu.UpdateSubMenu = function ( f41_arg0, f41_arg1 )
	local f41_local0 = f41_arg0.subMenu
	if f41_arg1.category == Category.Optimal or f41_arg1.category == Category.SystemInfo then
		f41_local0:processEvent( {
			name = "pre_menu_refresh",
			options_category = f41_arg1.category,
			categoryName = f41_arg1.label
		} )
		f41_local0:animateToState( "hidden" )
		return 
	else
		f41_local0:animateToState( "visible" )
		f41_local0:processEvent( {
			name = "pre_menu_refresh",
			options_category = f41_arg1.category,
			categoryName = f41_arg1.label
		} )
		f41_local0:processEvent( {
			name = "menu_refresh"
		} )
		OptionsWindowTitleUpdate( f41_local0 )
	end
end

function OptionsWindowPartialRefresh( f42_arg0, f42_arg1 )
	if not Engine.IsConsoleGame() and (f42_arg1.source_input == "button_action" or f42_arg1.source_input == "button_left" or f42_arg1.source_input == "button_right") then
		f42_arg0:processEvent( {
			name = "menu_refresh"
		} )
	end
end

function OptionsWindowTitleUpdate( f43_arg0 )
	local f43_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f43_arg0 )
	local f43_local1 = ""
	if f43_local0.currentCategoryName then
		f43_local1 = Engine.ToUpperCase( Engine.Localize( f43_local0.currentCategoryName ) )
	end
	f43_arg0:processEvent( {
		name = "update_title",
		title_text = f43_local1
	} )
end

function OptionsWindowTriggerPartialRefresh( f44_arg0, f44_arg1 )
	f44_arg0:dispatchEventToRoot( {
		name = "options_window_partial_refresh",
		source_input = f44_arg1.name,
		options_category = f44_arg0.properties.options_category,
		immediate = true
	} )
end

function PrepareMenuRefresh( f45_arg0, f45_arg1 )
	f45_arg0:closeChildren()
	local f45_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f45_arg0 )
	if f45_arg1.options_category then
		f45_local0.currentOptionsCategory = f45_arg1.options_category
		f45_local0.currentCategoryName = f45_arg1.categoryName
	end
end

function VideoOptionsFeeder()
	local f46_local0 = {
		[#f46_local0 + 1] = OptionFactory( "ui_r_displayMode", "@LUA_MENU_DISPLAY_MODE", nil, {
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
		}, nil, true ),
		[#f46_local0 + 1] = SliderOptionFactory( "profileMenuOption_blacklevel", "@MENU_BRIGHTNESS", "@MENU_BRIGHTNESS_DESC1", SliderBounds.PCBrightness.Min, SliderBounds.PCBrightness.Max, SliderBounds.PCBrightness.Step, function ()
			f0_local0:processEvent( {
				name = "brightness_over",
				immediate = true
			} )
		end
		, function ()
			f0_local0:processEvent( {
				name = "brightness_up",
				immediate = true
			} )
		end
		, true, nil, "brightness_updated" ),
		[#f46_local0 + 1] = OptionFactoryProfileData( "renderColorBlind", "profile_toggleRenderColorBlind", "@LUA_MENU_COLORBLIND_FILTER", "@LUA_MENU_COLOR_BLIND_DESC", {
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			}
		}, nil, false )
	}
	if Engine.IsMultiplayer() and not Engine.IsZombiesMode() then
		f46_local0[#f46_local0 + 1] = OptionFactory( "cg_paintballFx", "@LUA_MENU_PAINTBALL", "@LUA_MENU_PAINTBALL_DESC", {
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			}
		}, nil, false, false )
	end
	f46_local0[#f46_local0 + 1] = {
		type = "UIGenericButton",
		id = "option_advanced_video",
		properties = {
			style = GenericButtonSettings.Styles.GlassButton,
			button_text = Engine.Localize( "@LUA_MENU_ADVANCED_VIDEO" ),
			desc_text = "",
			button_action_func = ButtonMenuAction,
			text_align_without_content = LUI.Alignment.Left,
			menu = "advanced_video"
		}
	}
	return f46_local0
end

function AudioOptionsFeeder()
	local f49_local0 = {
		[#f49_local0 + 1] = SliderOptionFactory( "profileMenuOption_volume", "@MENU_MASTER_VOLUME", nil, SliderBounds.Volume.Min, SliderBounds.Volume.Max, SliderBounds.Volume.PCStep ),
		[#f49_local0 + 1] = AdvOptionFactory( "snd_speakerConfig", "@LUA_MENU_SPEAKER_CONFIG", nil, {
			{
				text = "@LUA_MENU_AUTODETECT_SPEAKERS",
				value = 0,
				default = true,
				enabled = true
			},
			{
				text = "@LUA_MENU_MONO",
				value = 1,
				default = false,
				enabled = 0 < Engine.GetDvarInt( "snd_detectedSpeakerConfig" )
			},
			{
				text = "@LUA_MENU_STEREO",
				value = 2,
				default = false,
				enabled = 1 < Engine.GetDvarInt( "snd_detectedSpeakerConfig" )
			},
			{
				text = "@LUA_MENU_HEADPHONE",
				value = 50,
				default = false,
				enabled = 1 < Engine.GetDvarInt( "snd_detectedSpeakerConfig" )
			},
			{
				text = "@LUA_MENU_FOUR_SPEAKERS",
				value = 4,
				default = false,
				enabled = Engine.GetDvarInt( "snd_detectedSpeakerConfig" ) > 2
			},
			{
				text = "@LUA_MENU_FIVE_ONE_SPEAKERS",
				value = 6,
				default = false,
				enabled = Engine.GetDvarInt( "snd_detectedSpeakerConfig" ) > 4
			},
			{
				text = "@LUA_MENU_SEVEN_ONE_SPEAKERS",
				value = 8,
				default = false,
				enabled = Engine.GetDvarInt( "snd_detectedSpeakerConfig" ) > 6
			}
		}, nil, false )
	}
	if Engine.IsMultiplayer() then
		f49_local0[#f49_local0 + 1] = OptionFactory( "snd_musicDisabled", "@LUA_MENU_MUSIC", "@LUA_MENU_MUSIC_DESC", {
			{
				text = "@LUA_MENU_ENABLED",
				value = false
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = true
			}
		} )
		if not Engine.IsZombiesMode() then
			f49_local0[#f49_local0 + 1] = OptionFactory( "snd_announcerDisabled", "@LUA_MENU_ANNOUNCER", "@LUA_MENU_ANNOUNCER_DESC", {
				{
					text = "@LUA_MENU_ENABLED",
					value = false
				},
				{
					text = "@LUA_MENU_DISABLED",
					value = true
				}
			} )
			f49_local0[#f49_local0 + 1] = OptionFactory( "snd_battleChatterDisabled", "@LUA_MENU_BATTLECHATTER", "@LUA_MENU_BATTLECHATTER_DESC", {
				{
					text = "@LUA_MENU_ENABLED",
					value = false
				},
				{
					text = "@LUA_MENU_DISABLED",
					value = true
				}
			} )
		end
	elseif Engine.ShouldShowSubtitlesOption() then
		f49_local0[#f49_local0 + 1] = OptionFactoryProfileData( "subtitles", "profile_toggleSubtitles", "@LUA_MENU_SUBTITLES", "@PLATFORM_UI_OPTIONS_SUBTITLES_DESC", {
			{
				text = "@LUA_MENU_ENABLED",
				value = true
			},
			{
				text = "@LUA_MENU_DISABLED",
				value = false
			}
		} )
	end
	f49_local0[#f49_local0 + 1] = OptionFactory( "snd_hitsoundDisabled", "@LUA_MENU_HITSOUND", "@LUA_MENU_HITSOUND_DESC", {
		{
			text = "@LUA_MENU_ENABLED",
			value = false
		},
		{
			text = "@LUA_MENU_DISABLED",
			value = true
		}
	} )
	return f49_local0
end

function ControlOptionsFeeder()
	local f50_local0 = {
		[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_movement_controls",
			disabledFunc = GamepadDisabledFunc,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				button_text = Engine.Localize( "@LUA_MENU_MOVEMENT" ),
				desc_text = "",
				button_action_func = ButtonMenuAction,
				menu = "movement_controls"
			}
		},
		[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_actions_controls",
			disabledFunc = GamepadDisabledFunc,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				button_text = Engine.Localize( "@LUA_MENU_ACTIONS" ),
				desc_text = "",
				button_action_func = ButtonMenuAction,
				text_align_without_content = LUI.Alignment.Left,
				menu = "actions_controls"
			}
		},
		[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_look_controls",
			disabledFunc = GamepadDisabledFunc,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				button_text = Engine.Localize( "@LUA_MENU_LOOK" ),
				desc_text = "",
				button_action_func = ButtonMenuAction,
				menu = "look_controls"
			}
		},
		[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_chat_controls",
			disabledFunc = ChatDisableFunc,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				button_text = Engine.Localize( "@LUA_MENU_CHAT" ),
				desc_text = "",
				button_action_func = ButtonMenuAction,
				menu = "chat_controls"
			}
		},
		[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_gamepad_controls",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				button_text = Engine.Localize( "@LUA_MENU_GAMEPAD" ),
				desc_text = "",
				button_action_func = ButtonMenuAction,
				menu = "gamepad_controls"
			}
		},
		[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_restore_controls",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.SubMenu,
				button_text = Engine.Localize( "@LUA_MENU_RESTORE_DEFAULT_CONTROLS" ),
				desc_text = "",
				button_action_func = MBh.PopupMenu( "reset_controls", false, false )
			}
		}
	}
	return f50_local0
end

function SinglePlayerDisabled( f51_arg0, f51_arg1 )
	return not Engine.IsMultiplayer()
end

function SinglePlayerVoiceDisable( f52_arg0, f52_arg1 )
	if SinglePlayerDisabled( f52_arg0, f52_arg1 ) then
		f52_arg0:processEvent( {
			name = "disable"
		} )
	end
end

function MicThreshDisable()
	return Engine.GetDvarBool( "cl_pushToTalk" )
end

function VoiceOptionsFeeder()
	local f54_local0 = {
		[#f54_local0 + 1] = SliderOptionFactory( "winvoice_mic_reclevel", "@LUA_MENU_VOICECHAT_RECORD_LEVEL", nil, SliderBounds.VoiceRecord.Min, SliderBounds.VoiceRecord.Max, SliderBounds.VoiceRecord.Step ),
		[#f54_local0 + 1] = {
			type = "UIGenericButton",
			id = "option_voice_indicator_button",
			disabled = true,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				variant = GenericButtonSettings.Variants.Info,
				button_text = Engine.Localize( "@LUA_MENU_VOICECHAT_LEVEL_INDICATOR" ),
				desc_text = "",
				text_padding_with_content = 10,
				text_align_with_content = LUI.Alignment.Left,
				button_display_func = function ()
					return ""
				end,
				disable_padlock = true
			},
			children = {
				{
					type = "UIOwnerdraw",
					id = "indicator_owner_draw",
					properties = {
						ownerDraw = CoD.Ownerdraw.UIRecordLevel
					},
					states = {
						default = {
							leftAnchor = false,
							rightAnchor = true,
							topAnchor = true,
							bottomAnchor = true,
							left = -212,
							right = -64,
							top = 8,
							bottom = -5,
							alpha = 1
						}
					}
				}
			}
		},
		[#f54_local0 + 1] = SliderOptionFactory( "winvoice_mic_threshold", "@LUA_MENU_PICKUP_THRESHOLD", nil, SliderBounds.VoiceThreshold.Min, SliderBounds.VoiceThreshold.Max, SliderBounds.VoiceThreshold.Step, nil, nil, nil, MicThreshDisable ),
		[#f54_local0 + 1] = OptionFactory( "cl_pushToTalk", "@LUA_MENU_PUSH_TO_TALK", nil, {
			{
				text = "@LUA_MENU_NO",
				value = false
			},
			{
				text = "@LUA_MENU_YES",
				value = true
			}
		} ),
		[#f54_local0 + 1] = OptionFactory( "cl_voice", "@LUA_MENU_MUTE_ALL", nil, {
			{
				text = "@LUA_MENU_NO",
				value = true
			},
			{
				text = "@LUA_MENU_YES",
				value = false
			}
		} ),
		[#f54_local0 + 1] = OptionFactory( "cl_textChatEnabled", "@LUA_MENU_TEXTCHATENABLED", nil, {
			{
				text = "@LUA_MENU_YES",
				value = true
			},
			{
				text = "@LUA_MENU_NO",
				value = false
			}
		} )
	}
	return f54_local0
end

function ResetControlsYesAction( f56_arg0, f56_arg1 )
	if Engine.IsGamepadEnabled() then
		Engine.ExecNow( "profile_setSticksConfig thumbstick_default", f56_arg1.controller )
		Engine.ExecNow( "profile_setButtonsConfig buttons_default", f56_arg1.controller )
		Engine.ExecNow( "profile_toggleInvertedPitch 0", f56_arg1.controller )
		Engine.ExecNow( "profile_toggleInvertedFlightPitch 0", f56_arg1.controller )
		Engine.ExecNow( "profile_toggleRumble 1", f56_arg1.controller )
		Engine.ExecNow( "profileMenuOption_sensitivity 3", f56_arg1.controller )
		Engine.ExecNow( "profile_toggleLean 1", f56_arg1.controller )
		Engine.ExecNow( "profile_toggleAutoAim 1", f56_arg1.controller )
		Engine.ExecNow( "profile_toggleAutoWeaponSwitch 1", f56_arg1.controller )
	else
		Engine.Exec( "exec default_smp_controls.cfg" )
	end
end

function reset_controls()
	return {
		type = "generic_yesno_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_SET_DEFAULT_CONTROLS" ),
			message_text = Engine.Localize( "@LUA_MENU_RESTORE_EACH_SETTING" ),
			yes_action = ResetControlsYesAction,
			no_action = function ( f58_arg0, f58_arg1 )
				DebugPrint( "Running generic_confirmation_popup no action" )
			end
			,
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" )
		}
	}
end

function AddBlurChild( f59_arg0, f59_arg1, f59_arg2 )
	table.insert( f59_arg0, 1, {
		type = "UIWorldBlur",
		id = f59_arg1 .. "_blur",
		states = {
			default = {
				worldBlur = f59_arg2 or 5
			}
		}
	} )
end

function AddDarkenChild( f60_arg0, f60_arg1 )
	table.insert( f60_arg0, 2, {
		type = "UIImage",
		id = f60_arg1 .. "_darken",
		postBuildHandler = function ( f61_arg0 )
			f61_arg0:setupFullWindowElement()
		end,
		states = {
			default = {
				material = RegisterMaterial( "black" ),
				alpha = 0.5,
				color = Colors.white
			}
		}
	} )
end

function AddBkgChildren( f62_arg0, f62_arg1 )
	if not Engine.InFrontend() then
		if Engine.IsMultiplayer() then
			AddBlurChild( f62_arg1, f62_arg0 )
			if Engine.IsCurrentGen() then
				AddDarkenChild( f62_arg1, f62_arg0 )
			end
		else
			AddBlurChild( f62_arg1, f62_arg0, 9 )
			AddDarkenChild( f62_arg1, f62_arg0 )
		end
	end
	return f62_arg1
end

function InitScrollingList( f63_arg0, f63_arg1 )
	local self = nil
	local f63_local1 = 10
	local f63_local2 = 15
	self = LUI.UIVerticalScrollbar.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		width = f63_local1,
		top = GenericMenuDims.menu_top,
		height = f63_local2 * LUI.MenuTemplate.ButtonStyle.height,
		left = GenericMenuDims.menu_right_wide + 10
	}, f63_arg0, f63_local1 )
	local f63_local3 = f63_arg0:getParent()
	f63_local3:addElement( self )
	ListPaging.InitList( f63_arg0, f63_local2, 10, false, false, {
		containerWidth = GenericMenuDims.menu_right_wide - GenericMenuDims.menu_left,
		containerHeight = 32
	}, self )
end

SubmenuWidth = 480
function pc_controls_window()
	return {
		type = "UIElement",
		id = "pc_controls_window_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = LUI.GroupedOptionsBase.SubMenuTop,
				height = 120,
				left = LUI.GroupedOptionsBase.SubMenuLeft,
				width = SubmenuWidth
			}
		},
		handlers = {
			options_window_title_update = OptionsWindowTitleUpdate,
			options_window_partial_refresh = OptionsWindowPartialRefresh
		},
		children = {
			{
				type = "generic_menu_titlebar",
				id = "pc_controls_window_title_id",
				properties = {
					title_bar_text = "",
					fill_alpha = 1,
					border_alpha = 1
				},
				handlers = {
					menu_create = MBh.EmitEventToParent( "options_window_title_update" )
				}
			},
			{
				type = "UIVerticalList",
				id = "pc_controls_window_content",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = GenericTitleBarDims.TitleBarHeight,
						bottom = 600,
						left = 0,
						right = 0
					}
				},
				handlers = {
					pre_menu_refresh = PrepareMenuRefresh
				},
				childrenFeeder = OptionsFeeder
			}
		}
	}
end

LUI.PCOptionsMenu.AddCategory = function ( f65_arg0, f65_arg1, f65_arg2, f65_arg3, f65_arg4, f65_arg5 )
	local f65_local0 = #f65_arg4 + 1
	local f65_local1 = f65_arg0:AddButton( f65_arg2, nil, f65_arg3, nil, false, {
		desc_text = ""
	} )
	f65_arg4[f65_local0] = f65_local1
	f65_arg5[f65_local0] = {
		category = f65_arg1,
		label = f65_arg2
	}
	return f65_local1
end

LUI.PCOptionsMenu.new = function ( f66_arg0, f66_arg1 )
	TransferSettingsToUI()
	collectgarbage( "collect" )
	local f66_local0 = LUI.GroupedOptionsBase.new( f66_arg0, {
		menu_title = "@LUA_MENU_OPTIONS_UPPER_CASE"
	} )
	f66_local0:setClass( LUI.PCOptionsMenu )
	local f66_local1 = {}
	local f66_local2 = {}
	f66_local0:AddCategory( Category.Video, "@LUA_MENU_VIDEO_OPTIONS", nil, f66_local1, f66_local2 )
	f66_local0:AddCategory( Category.Audio, "@LUA_MENU_AUDIO_OPTIONS", nil, f66_local1, f66_local2 )
	f66_local0:AddCategory( Category.Control, "@LUA_MENU_CONTROL_OPTIONS", nil, f66_local1, f66_local2 )
	if Engine.IsMultiplayer() then
		local f66_local3 = f66_local0:AddCategory( Category.Voice, "@LUA_MENU_VOICE_OPTIONS", SinglePlayerDisabled, f66_local1, f66_local2 )
		f66_local3:registerEventHandler( "sp_voice_disable", SinglePlayerVoiceDisable )
	end
	f66_local0:AddCategory( Category.Optimal, "@LUA_MENU_OPTIMAL_VIDEO_AUDIO", nil, f66_local1, f66_local2 )
	f66_local0:AddCategory( Category.SystemInfo, "@LUA_MENU_SYSTEM_INFO", nil, f66_local1, f66_local2 )
	local f66_local4 = LUI.MenuBuilder.buildItemsForceNew( pc_controls_window(), {}, f66_local0, 0, false )
	f66_local4:close()
	local f66_local5 = LUI.MenuBuilder.buildItemsForceNew( LUI.MenuTemplate.GetMenuDescriptionType( nil, 7 ), {}, f66_local0, 0, false )
	f66_local5:close()
	f66_local0:addElement( f66_local5 )
	f66_local0:InitOptionsMenu( f66_local1, f66_local2, f66_local4, nil, LeavePCOptionsMenu )
	f66_local4:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f66_local4:registerAnimationState( "visible", {
		alpha = 1
	} )
	f0_local0 = LUI.MenuBuilder.BuildAddChild( f66_local0, {
		type = "brightness_guide",
		id = "brightness_guide_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				top = LUI.GroupedOptionsBase.SubMenuTop,
				left = LUI.GroupedOptionsBase.SubMenuLeft + SubmenuWidth + LUI.GroupedOptionsBase.BetweenMenuSpace,
				width = 255,
				height = 255,
				alpha = 0
			},
			visible = {
				alpha = 1
			}
		},
		properties = {
			band_height = 85
		}
	}, true )
	f66_local0:registerEventHandler( "onVideoChange", OnVideoChange )
	f66_local0:registerEventHandler( "menu_close", PCOptionsMainClose )
	PCOptionsMainCreate( f66_local0 )
	return f66_local0
end

LUI.MenuBuilder.registerDef( "optimal_notice", optimal_notice )
LUI.MenuBuilder.registerDef( "reset_controls", reset_controls )
LUI.MenuBuilder.registerType( "pc_controls", LUI.PCOptionsMenu.new )
LUI.MenuBuilder.registerDef( "pc_controls_window", pc_controls_window )
if Engine.InFrontend() and Engine.IsMultiplayer() then
	VLobby.InitMenuMode( "pc_controls", VirtualLobbyModes.LUI_MODE_OBSCURED )
end
LockTable( _M )
