local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function popup_elite_sell()
	return {
		type = "generic_yesno_popup",
		id = "sell_elite_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MPUI_ELITE_SELL_TITLE" ),
			message_text = Engine.Localize( "@MPUI_ELITE_SELL_DESC" ),
			yes_action = eliteConfirmSaleHandler,
			yes_text = Engine.Localize( "@MPUI_ELITE_SELL_CONFIRM" ),
			no_text = Engine.Localize( "@MPUI_ELITE_SELL_NOTHANKS" )
		}
	}
end

f0_local0 = function ( f2_arg0, f2_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f2_arg0, nil )
end

partyEndedDialogHeight = 400
f0_local1 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = Engine.Localize( "@MENU_NOTICE" )
	local f3_local1 = Engine.Localize( Engine.GetDvarString( "partyend_reason" ) )
	f3_arg0:dispatchEventToChildren( {
		name = "update_title",
		title_text = f3_local0
	} )
	f3_arg0:dispatchEventToChildren( {
		name = "update_message",
		message_text = f3_local1
	} )
end

f0_local2 = function ( f4_arg0, f4_arg1 )
	Engine.ResolveError( f4_arg1.controller )
	Engine.ClearError( f4_arg1.controller )
end

function menu_xboxlive_partyended()
	return {
		type = "generic_confirmation_popup",
		id = "menu_xboxlive_partyended_id",
		properties = {
			confirmation_action = f0_local2,
			dialog_top = -partyEndedDialogHeight / 2,
			dialog_bottom = partyEndedDialogHeight / 2
		},
		handlers = {
			menu_create = f0_local1,
			menu_close = xlivePartyEndedClose,
			popup_back = function ( f6_arg0, f6_arg1 )
				if Engine.ClearCompletionResolve then
					Engine.ClearCompletionResolve()
				end
			end
			
		}
	}
end

function CancelButton( f7_arg0, f7_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f7_arg0 )
end

function ResetWaitingForOnlineDataFetch( f8_arg0, f8_arg1 )
	SetWaitingForNetworkType( WaitingForNetworkType.None )
	Engine.SetDvarInt( "lui_waitingforonlinedatafetch_controller", 0 )
end

function CancelGettingOnlineData( f9_arg0, f9_arg1 )
	ResetWaitingForOnlineDataFetch( f9_arg0, f9_arg1 )
	LUI.common_menus.CommonPopups.CancelAcceptingInvite( f9_arg0, f9_arg1 )
end

function popup_gettingdata()
	return {
		type = "live_dialog_text_box_with_cancel",
		id = "popup_gettingdata_id",
		properties = {
			message = Engine.Localize( "@MENU_POPUP_ONLINEDATA" ),
			cancel_func = CancelGettingOnlineData
		},
		handlers = {
			menu_close = MBh.EmitEventToRoot( {
				name = "online_data_finished"
			} )
		}
	}
end

function popup_gettinglb()
	return {
		type = "live_dialog_text_box",
		id = "popup_gettinglb_id",
		properties = {
			message = Engine.Localize( "@MENU_DOWNLOADING" ),
			cancel_func = CancelButton
		}
	}
end

function popup_getting_socialconfig()
	return {
		type = "live_dialog_text_box",
		id = "popup_getting_socialconfig_id",
		properties = {
			message = Engine.Localize( "@MENU_PLEASE_WAIT" )
		}
	}
end

function ResetStatsConfirm( f13_arg0, f13_arg1 )
	Engine.ResetStatsConfirm( f13_arg1.controller )
end

function ResetStatsCancel( f14_arg0, f14_arg1 )
	Engine.ExecNow( "forcenosplitscreencontrol resetStats_Cancel", f14_arg1.controller )
	Engine.ResetStatsCancel( f14_arg1.controller )
end

function menu_resetstats_warning()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.GetDvarString( "com_errorMessage" ),
			popup_title = Engine.GetDvarString( "com_errorTitle" ),
			yes_text = Engine.Localize( "@MENU_STATS_RESET_YES" ),
			no_text = Engine.Localize( "@MENU_STATS_RESET_NO" ),
			yes_action = ResetStatsConfirm,
			no_action = ResetStatsCancel
		},
		handlers = {
			menu_create = ResetWaitingForOnlineDataFetch
		}
	}
end

local f0_local3 = function ( f16_arg0, f16_arg1 )
	Engine.Exec( "downloadplaylist", f16_arg1.controller )
	if Engine.GetDvarBool( "virtualLobbyInFiringRange" ) then
		local f16_local0 = Engine.GetLuiRoot()
		f16_local0:dispatchEventToRoot( {
			name = "toggle_pause"
		} )
	end
end

function downloadingplaylist()
	return {
		type = "generic_confirmation_popup",
		id = "menu_xboxlive_downloading_id",
		properties = {
			cancel_will_close = false,
			confirmation_action = f0_local3,
			dialog_top = -100,
			dialog_bottom = 100,
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MPUI_DOWNLOADPLAYLIST" ),
			button_text = Engine.Localize( "@MENU_OK" )
		}
	}
end

local f0_local4 = function ( f18_arg0, f18_arg1 )
	local f18_local0 = Engine.GetDvarString( "com_errorTitle" )
	local f18_local1 = Engine.GetDvarString( "com_errorMessage" )
	f18_arg0:dispatchEventToChildren( {
		name = "update_title",
		title_text = f18_local0
	} )
	f18_arg0:dispatchEventToChildren( {
		name = "update_message",
		message_text = f18_local1
	} )
end

local f0_local5 = function ( f19_arg0, f19_arg1 )
	Engine.ClearError( f19_arg1.controller )
end

function error_popmenu_lobby()
	return {
		type = "generic_confirmation_popup",
		id = "error_popmenu_lobby_id",
		properties = {
			confirmation_action = f0_local5
		},
		handlers = {
			menu_create = f0_local4
		}
	}
end

local f0_local6 = function ( f21_arg0, f21_arg1 )
	local f21_local0 = Engine.Localize( "@MENU_NOTICE" )
	local f21_local1 = Engine.Localize( "@MPUI_YOUAREHOST" )
	f21_arg0:dispatchEventToChildren( {
		name = "update_title",
		title_text = f21_local0
	} )
	f21_arg0:dispatchEventToChildren( {
		name = "update_message",
		message_text = f21_local1
	} )
end

local f0_local7 = function ( f22_arg0, f22_arg1 )
	
end

function youarehost()
	return {
		type = "generic_confirmation_popup",
		id = "youarehost",
		properties = {
			confirmation_action = f0_local7
		},
		handlers = {
			menu_create = f0_local6
		}
	}
end

local f0_local8 = function ( f24_arg0, f24_arg1 )
	
end

function makehostfailed()
	return {
		type = "generic_confirmation_popup",
		id = "makehostfailed",
		properties = {
			title_text = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( Engine.GetDvarString( "party_makehosterrormsg" ) ),
			confirmation_action = f0_local8
		}
	}
end

local f0_local9 = function ( f26_arg0, f26_arg1 )
	Engine.Exec( "party_acceptinvite" )
end

local f0_local10 = function ( f27_arg0, f27_arg1 )
	
end

function partyinviteconfirm()
	return {
		type = "generic_yesno_popup",
		id = "partyinviteconfirm",
		properties = {
			message_text = Engine.GetDvarString( "party_invitequestion" ),
			popup_title = Engine.Localize( "@MPUI_PARTY_INVITE_TITLE" ),
			yes_text = Engine.Localize( "@MPUI_PARTY_INVITE_ACCEPT" ),
			no_text = Engine.Localize( "@MPUI_PARTY_INVITE_DECLINE" ),
			yes_action = f0_local9,
			no_action = f0_local10
		}
	}
end

function ShowSigninWarning( f29_arg0 )
	if Engine.GetSplitScreen() and not Engine.AllSplitscreenProfilesSignedIn() then
		return true
	elseif not Engine.GetSplitScreen() and Engine.OfflineProfileCanSave( f29_arg0 ) then
		return true
	else
		return false
	end
end

function ShowSaveWarning( f30_arg0 )
	if Engine.GetSplitScreen() and not Engine.AllSplitscreenProfilesCanSave() then
		return true
	elseif not Engine.GetSplitScreen() and not Engine.OfflineProfileCanSave( f30_arg0 ) then
		return true
	else
		return false
	end
end

function GetSaveWarningText( f31_arg0 )
	if ShowSigninWarning( f31_arg0 ) then
		return Engine.Localize( "@MENU_NO_SAVE_DEVICE_WARNING_MP" )
	elseif Engine.GetDvarBool( "ui_multiplayer" ) then
		return Engine.Localize( "@MENU_NO_SAVE_DEVICE_WARNING_MP" )
	else
		return Engine.UserWithoutOfflineProfile()
	end
end

function GetGuestSaveWarningText( f32_arg0 )
	if ShowSigninWarning( f32_arg0 ) then
		return Engine.Localize( "@MENU_NO_SIGNIN_WARNING_MP" )
	elseif Engine.GetDvarBool( "ui_multiplayer" ) then
		return Engine.Localize( "@MENU_NO_SIGNIN_WARNING_MP" )
	else
		return Engine.UserWithoutOfflineProfile()
	end
end

local f0_local11 = function ( f33_arg0, f33_arg1 )
	assert( f33_arg0.properties.exclusiveController )
	local f33_local0 = f33_arg0.properties.exclusiveController
	local f33_local1 = ""
	if ShowSigninWarning( f33_local0 ) or ShowSaveWarning( f33_local0 ) then
		if Engine.IsUserAGuest( f33_local0 ) or not Engine.IsUserSignedIn( f33_local0 ) then
			f33_local1 = GetGuestSaveWarningText( f33_local0 )
		else
			f33_local1 = GetSaveWarningText( f33_local0 )
		end
	end
	f33_arg0:dispatchEventToChildren( {
		name = "update_message",
		message_text = f33_local1
	} )
end

function SaveErrorContinue( f34_arg0, f34_arg1 )
	DebugPrint( "Save Error Continue" )
	if Engine.GetSplitScreen() then
		Engine.Exec( "endsplitscreensignin" )
		if Engine.GetDvarBool( "ui_multiplayer" ) then
			LUI.FlowManager.RequestAddMenu( f34_arg0, "menu_gamesetup_splitscreen", false, f34_arg1.controller, false, {} )
		else
			LUI.FlowManager.RequestAddMenu( f34_arg0, "menu_splitscreen_setup", false, f34_arg1.controller, false, {} )
		end
	else
		assert( f34_arg0.properties.callback_params.continue_to_menu )
		LUI.FlowManager.RequestAddMenu( f34_arg0, f34_arg0.properties.callback_params.continue_to_menu, false, f34_arg1.controller, true, {} )
	end
end

function SaveErrorReturn( f35_arg0, f35_arg1 )
	DebugPrint( "Save Error Cancel" )
	if Engine.GetSplitScreen() then
		Engine.ExecNow( "startsplitscreensignin" )
	end
end

function saveGameErrorAbort( f36_arg0, f36_arg1 )
	SaveErrorReturn( f36_arg0, f36_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f36_arg0, true )
end

function savegame_error_mp()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@MENU_SAVE_ERROR_MP" ),
			popup_title = Engine.Localize( "@MENU_SAVE_ERROR_MP" ),
			yes_text = Engine.Localize( "@MENU_RESUMEGAME_NOSAVE_MP" ),
			no_text = Engine.Localize( "@MENU_RETURN_SIGNIN_MP" ),
			yes_action = SaveErrorContinue,
			no_action = SaveErrorReturn
		},
		handlers = {
			menu_create = f0_local11,
			popup_back = function ( f38_arg0, f38_arg1 )
				f38_arg0.properties:no_action( f38_arg1 )
			end
			,
			ss_controller_unplugged = saveGameErrorAbort
		}
	}
end

function savegame_error_systemlink()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@MENU_SAVE_ERROR_MP" ),
			popup_title = Engine.Localize( "@MENU_SAVE_ERROR_MP" ),
			yes_text = Engine.Localize( "@MENU_RESUMEGAME_NOSAVE_MP" ),
			no_text = Engine.Localize( "@PLATFORM_RESELECT_SAVE_DEVICE" ),
			yes_action = function ( f40_arg0, f40_arg1 )
				local f40_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "savegame_error_systemlink" )
				if f40_local0 and f40_local0.nextmenu then
					LUI.FlowManager.RequestAddMenu( f40_arg0, f40_local0.nextmenu, false, f40_arg1.controller, false, {} )
				end
			end
			,
			no_action = function ( f41_arg0, f41_arg1 )
				Engine.ForceSelectSaveDevice( f41_arg1.controller )
			end
			
		},
		handlers = {
			menu_create = f0_local11,
			popup_back = function ( f42_arg0, f42_arg1 )
				f42_arg0.properties:no_action( f42_arg1 )
			end
			,
			ss_controller_unplugged = saveGameErrorAbort
		}
	}
end

function no_profile_ps3_error_systemlink()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@PLATFORM_PLAYER_NOT_SIGNED_IN_OFFLINE" ),
			popup_title = Engine.Localize( "@MENU_SAVE_ERROR_MP" ),
			yes_text = Engine.Localize( "@MENU_RESUMEGAME_NOSAVE_MP" ),
			no_text = Engine.Localize( "@MENU_SELECT_PROFILE" ),
			yes_action = function ( f44_arg0, f44_arg1 )
				local f44_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "no_profile_ps3_error_systemlink" )
				if f44_local0 and f44_local0.nextmenu then
					LUI.FlowManager.RequestAddMenu( f44_arg0, f44_local0.nextmenu, false, f44_arg1.controller, false, {} )
				end
			end
			,
			no_action = function ( f45_arg0, f45_arg1 )
				LUI.FlowManager.RequestAddMenu( f45_arg0, "menu_ps3_profile", false, f45_arg1.controller, false, {} )
			end
			
		},
		handlers = {
			popup_back = function ( f46_arg0, f46_arg1 )
				f46_arg0.properties:no_action( f46_arg1 )
			end
			,
			ss_controller_unplugged = saveGameErrorAbort
		}
	}
end

local f0_local12 = function ( f47_arg0, f47_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f47_arg0 )
	LUI.FlowManager.RequestAddMenu( f47_arg0, "cod_anywhere_sign_in_popup", true, f47_arg1.controller )
end

local f0_local13 = function ( f48_arg0, f48_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f48_arg0 )
	LUI.FlowManager.RequestAddMenu( f48_arg0, "cod_anywhere_registration_menu", true, f48_arg1.controller, true )
end

local f0_local14 = function ( f49_arg0, f49_arg1 )
	Engine.SetPlayerDataEx( f49_arg1.controller, CoD.StatsGroup.Common, "cod_anywhere_signup_request", 1 )
	LUI.FlowManager.RequestLeaveMenu( f49_arg0 )
	CoDAnywhere.DoNotShowPopup( f49_arg1.controller )
	Engine.PlaySound( "ui_leave_menu" )
end

local f0_local15 = function ( f50_arg0 )
	local f50_local0 = {}
	local f50_local1 = {
		{
			text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_SIGN_IN" ),
			func = f0_local12
		},
		{
			text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_CREATE_ACCOUNT" ),
			func = f0_local13
		}
	}
	for f50_local2 = 1, #f50_local1, 1 do
		f50_local0[#f50_local0 + 1] = {
			type = "UIGenericButton",
			id = "cod_anywhere_button_" .. f50_local2,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = f50_local1[f50_local2].text,
				button_action_func = f50_local1[f50_local2].func
			}
		}
	end
	return f50_local0
end

function cod_anywhere_popup_menu()
	return {
		type = "UIElement",
		id = "cod_anywhere_popup",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_COD_ANYWHERE" ),
			popup_childfeeder = f0_local15,
			popup_title_alignment = LUI.Alignment.Center,
			func = nil
		},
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
		children = {
			{
				type = "UIImage",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						material = RegisterMaterial( "white" ),
						red = 0.1,
						green = 0.14,
						blue = 0.16,
						alpha = 0.85
					}
				}
			},
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						left = -400,
						right = 400,
						top = -240,
						bottom = 240
					}
				},
				handlers = {
					menu_create = updateSelectionListPopup
				},
				children = {
					{
						type = "generic_menu_titlebar",
						properties = {
							title_bar_text = MBh.Property( "popup_title" ),
							title_bar_alignment = MBh.Property( "popup_title_alignment" )
						}
					},
					{
						type = "generic_menu_background",
						properties = {
							top_offset = GenericTitleBarDims.TitleBarHeight,
							menu_frame_r = 0.4,
							menu_frame_g = 0.4,
							menu_frame_b = 0.4,
							background_alpha = 0.25,
							border_alpha = 0.25
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_text1",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 20,
								right = -20,
								top = 65,
								height = CoD.TextSettings.BodyFont.Height,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								alpha = 1,
								blue = 0
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_NO_LINKED_ACCOUNT" )
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_text2",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 20,
								right = -20,
								top = 105,
								height = CoD.TextSettings.BodyFont.Height * 0.7,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								alpha = 1
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_MARKETING1" ) .. "\n" .. Engine.Localize( "@LUA_MENU_COD_ANYWHERE_MARKETING2" ) .. "\n" .. Engine.Localize( "@LUA_MENU_COD_ANYWHERE_MARKETING3" )
						}
					},
					{
						type = "UIText",
						id = "cod_anywhere_text4",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								left = 20,
								right = -20,
								bottom = -105,
								height = CoD.TextSettings.BodyFont.Height * 0.6,
								font = CoD.TextSettings.BodyFont.Font,
								alignment = LUI.Alignment.Center,
								alpha = 0.7
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_MARKETING4" )
						}
					},
					{
						type = "UIVerticalList",
						id = "selection_list_popup_vert_list_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = GenericTitleBarDims.TitleBarHeight + 6 + 346,
								bottom = 0,
								left = 6,
								right = -6,
								alignment = LUI.Alignment.Top
							}
						},
						childrenFeeder = MBh.Property( "popup_childfeeder" )
					},
					{
						type = "UIBindButton",
						handlers = {
							button_secondary = f0_local14
						}
					}
				}
			}
		}
	}
end

local f0_local16 = function ( f52_arg0, f52_arg1 )
	local f52_local0 = Engine.Localize( "@LUA_MENU_COD_ANYWHERE" )
	local f52_local1 = Engine.GetDvarString( "cod_anywhere_errorMessage" )
	f52_arg0:dispatchEventToChildren( {
		name = "update_title",
		title_text = f52_local0
	} )
	f52_arg0:dispatchEventToChildren( {
		name = "update_message",
		message_text = f52_local1
	} )
end

local f0_local17 = function ( f53_arg0, f53_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f53_arg0 )
end

function cod_anywhere_error_popup_menu()
	return {
		type = "generic_confirmation_popup",
		id = "cod_anywhere_error_popup_menu_id",
		properties = {
			confirmation_action = f0_local17
		},
		handlers = {
			menu_create = f0_local16
		}
	}
end

function cod_anywhere_working_popup_menu()
	return {
		type = "live_dialog_text_box",
		id = "cod_anywhere_working_popup_menu_id",
		properties = {
			message = Engine.Localize( "@MENU_FACEBOOK_UPLOADING" )
		}
	}
end

local f0_local18 = function ( f56_arg0, f56_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f56_arg0 )
	f56_arg0:dispatchEventToRoot( {
		name = "leave_platform_screen"
	} )
end

function cod_anywhere_success_popup_menu()
	return {
		type = "generic_confirmation_popup",
		id = "cod_anywhere_success_popup_menu_id",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_COD_ANYWHERE" ),
			message_text = Engine.GetDvarString( "cod_anywhere_single_task_popup_text" ),
			confirmation_action = f0_local18
		},
		handlers = {}
	}
end

local f0_local19 = function ( f58_arg0, f58_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f58_arg0 )
	CoDAnywhere.DoNotShowPopup( f58_arg1.controller )
	CoDAnywhere.DownloadNonUCDPlatforms( f58_arg0.properties.exclusiveController )
end

function cod_anywhere_link_ucd_popup_menu()
	return {
		type = "generic_confirmation_popup",
		id = "cod_anywhere_link_ucd_popup_menu_id",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_COD_ANYWHERE" ),
			message_text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_LINK_UCD_DESC" ),
			button_text = Engine.Localize( "@MENU_OK" ),
			confirmation_action = f0_local19
		},
		handlers = {}
	}
end

function cod_anywhere_all_done_popup_menu()
	return {
		type = "generic_confirmation_popup",
		id = "cod_anywhere_all_done_popup_menu_id",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_COD_ANYWHERE" ),
			message_text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_ALL_DONE" ),
			confirmation_action = MBh.LeaveMenu()
		},
		handlers = {}
	}
end

function MainChooseExeChildrenFeeder()
	local f61_local0 = {
		[#f61_local0 + 1] = {
			type = "UIText",
			id = "container_switch_to_sp_text",
			properties = {
				text = ""
			},
			states = {
				default = CoD.ColorizeState( Colors.white, {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 40,
					left = 0,
					right = 0,
					height = GenericTitleBarDims.TitleBarHeight
				} )
			},
			children = {
				{
					type = "UIText",
					id = "switch_to_sp_text",
					properties = {
						text = Engine.Localize( "@MENU_SWITCH_TO_SINGLE_PLAYER" )
					},
					states = {
						default = CoD.ColorizeState( Colors.white, {
							topAnchor = true,
							bottomAnchor = false,
							leftAnchor = true,
							rightAnchor = true,
							top = 16,
							left = 10,
							right = 0,
							height = CoD.TextSettings.TitleFontSmall.Height,
							font = CoD.TextSettings.TitleFontSmall.Font,
							alignment = LUI.Alignment.Left
						} )
					}
				}
			}
		},
		[#f61_local0 + 1] = {
			type = "UIGenericButton",
			id = "main_choose_sp_button",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( "@MENU_YES" ),
				button_action_func = function ( f62_arg0, f62_arg1 )
					Engine.StartSingleplayer( f62_arg1.controller )
				end
			}
		},
		[#f61_local0 + 1] = {
			type = "UIGenericButton",
			id = "main_choose_cancel_button",
			listDefaultFocus = true,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( "@LUA_MENU_CANCEL" ),
				button_action_func = MBh.LeaveMenu()
			}
		}
	}
	if not Engine.IsConsoleGame() then
		f61_local0[#f61_local0 + 1] = {
			type = "UIGenericButton",
			id = "main_choose_exit_button",
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( "@LUA_MENU_EXIT_GAME" ),
				button_action_func = MBh.PopupMenu( "quit_popmenu", false, false )
			}
		}
	end
	return f61_local0
end

function main_choose_exe_popup_menu()
	return {
		type = "generic_selectionList_popup",
		id = "main_choose_exe_popup_menu_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			popup_childfeeder = MainChooseExeChildrenFeeder
		},
		handlers = {
			menu_close = function ( f64_arg0, f64_arg1 )
				Engine.Exec( "forcesplitscreencontrol closeChooseExe" )
			end
			
		}
	}
end

function AcceptInviteWarningConfirm( f65_arg0, f65_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f65_arg0, nil )
	Engine.ExecNow( "confirmInvite" )
end

function AcceptInviteWarningCancel( f66_arg0, f66_arg1 )
	LUI.FlowManager.RequestLeaveMenu( f66_arg0, nil )
end

function acceptinvite_warning()
	return {
		type = "generic_yesno_popup",
		id = "acceptinvite_warning_id",
		properties = {
			message_text = Engine.Localize( "@MENU_LEAVEPARTYWARNING" ),
			popup_title = Engine.Localize( "@MENU_ACCEPTINVITETITLE" ),
			yes_text = Engine.Localize( "@MENU_CONFIRMINVITE" ),
			no_text = Engine.Localize( "@MENU_RESUMEGAME" ),
			yes_action = AcceptInviteWarningConfirm,
			no_action = AcceptInviteWarningCancel
		}
	}
end

function user_generated_content_restriction_popup()
	return {
		type = "generic_confirmation_popup",
		id = "clan_invite_restriction_popup_id",
		properties = {
			popup_title = Engine.Localize( "@GAME_WARNING" ),
			message_text = Engine.Localize( "@LUA_MENU_USER_CONTENT_RESTRICTIONS" ),
			confirmation_action = MBh.LeaveMenu()
		},
		handlers = {}
	}
end

function transferownership_warning()
	return {
		type = "generic_yesno_popup",
		id = "transferownership_warning_id",
		properties = {
			message_text = Engine.Localize( "CLANS_TRANSFER_LEADERSHIP_CONFIRM" ),
			popup_title = Engine.Localize( "GAME_WARNING" ),
			no_action = function ( f70_arg0, f70_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f70_arg0 )
			end
			,
			yes_action = function ( f71_arg0, f71_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f71_arg0 )
				Clan.TransferLeadership( f71_arg1.controller )
			end
			
		}
	}
end

function kickclanmember_warning()
	return {
		type = "generic_yesno_popup",
		id = "kickclanmember_warning_id",
		properties = {
			message_text = Engine.Localize( "LUA_MENU_CLAN_KICK_ARE_YOU_SURE" ),
			popup_title = Engine.Localize( "GAME_WARNING" ),
			no_action = function ( f73_arg0, f73_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f73_arg0 )
			end
			,
			yes_action = function ( f74_arg0, f74_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f74_arg0 )
				Clan.KickMemberFromClan( f74_arg1.controller )
			end
			
		}
	}
end

function cod_anywhere_unavailable_popup()
	return {
		type = "generic_confirmation_popup",
		id = "cod_anywhere_unavailable_popup_id",
		properties = {
			popup_title = Engine.Localize( "@GAME_WARNING" ),
			message_text = Engine.Localize( "@LUA_MENU_COD_ANYWHERE_UNAVAILABLE" ),
			confirmation_action = MBh.LeaveMenu()
		},
		handlers = {}
	}
end

function CancelJoinInProgressWithPassword( f76_arg0, f76_arg1 )
	Engine.SetOnlineGame( false )
	Engine.SetSystemLink( false )
	Engine.Exec( "stopListening" )
	Engine.Exec( "useonlinestats 0" )
	Engine.Exec( "statsdownloadcancel" )
	Engine.Exec( "xstopparty PASSWORD_POPUP_CANCELED_ACTION" )
	Engine.Exec( "xstopprivateparty" )
	Engine.Exec( "xcancelconnectingdialog" )
	Engine.Exec( "resetautoconnect" )
	LUI.FlowManager.RequestSetStack( f76_arg0, {
		{
			name = "mp_main_menu"
		}
	} )
	LUI.FlowManager.RequestLeaveMenu( f76_arg0 )
end

function jip_with_password()
	local self = LUI.UIElement.new()
	self.id = "jip_with_password_id"
	self:registerEventHandler( "menu_create", function ( element, event )
		Engine.SetDvarString( "privateMatch_joinPassword", "" )
		Engine.OpenScreenKeyboard( 0, Engine.Localize( "MENU_PASSWORD" ), "", Lobby.PasswordLength, false, false, CoD.KeyboardInputTypes.Password, true )
	end )
	self:registerEventHandler( "text_input_complete", function ( element, event )
		if not event.text or event.text == "" then
			CancelJoinInProgressWithPassword( element, event )
		else
			Engine.SetDvarString( "privateMatch_joinPassword", event.text )
			Engine.Exec( "xjoinpasswordparty" )
			LUI.FlowManager.RequestLeaveMenu( element )
		end
	end )
	return self
end

function squad_challenge_invalid_popup()
	return {
		type = "generic_confirmation_popup",
		id = "squad_challenge_invalid_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_SQUADS_CANT_FIGHT_PARTY_MEMBER" ),
			confirmation_action = MBh.LeaveMenu()
		}
	}
end

function popup_throttling()
	return {
		type = "UIElement",
		id = "popup_throttling_id",
		handlers = {
			move_to_lobby = function ( f82_arg0, f82_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f82_arg0, nil )
				f82_arg0:dispatchEventToRoot( {
					name = "find_match_after_throttle",
					controller = f82_arg0.properties.exclusiveController
				} )
			end
			
		},
		children = {
			{
				type = "live_dialog_text_box",
				id = "live_dialog_text_box_id",
				properties = {
					message = Engine.Localize( "@MENU_PLEASE_WAIT" )
				}
			},
			{
				type = "UITimer",
				id = "move_to_lobby_id",
				properties = {
					event = "move_to_lobby",
					interval = Engine.GetDvarInt( "lb_throttle_time" ) * 1000,
					disposable = false
				}
			}
		}
	}
end

function popup_throttling_leaving_practice_round()
	return {
		type = "UIElement",
		id = "popup_throttling_leaving_practice_round_id",
		handlers = {
			leave_xbox_live = function ( f84_arg0, f84_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f84_arg0, nil )
				LeaveXboxLive()
			end
			
		},
		children = {
			{
				type = "live_dialog_text_box",
				id = "live_dialog_text_box_id",
				properties = {
					message = Engine.Localize( "@MENU_PLEASE_WAIT" )
				}
			},
			{
				type = "UITimer",
				id = "leave_xbox_live_id",
				properties = {
					event = "leave_xbox_live",
					interval = Engine.GetDvarInt( "lb_throttle_time" ) * 1000,
					disposable = false
				}
			}
		}
	}
end

function mp_reputation_warning_popup()
	return {
		type = "generic_confirmation_popup",
		id = "mp_reputation_warning_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_WARNING" ),
			message_text = Engine.Localize( "@LUA_MP_FRONTEND_XB3_LOW_REP_WARNING" ),
			confirmation_action = MBh.LeaveMenu()
		}
	}
end

function mp_damaged_content_popup()
	return {
		type = "generic_confirmation_popup",
		id = "mp_damaged_content_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_XENON_DAMAGED_DLC" ),
			confirmation_action = MBh.LeaveMenu()
		}
	}
end

function popup_mp_cac_warning()
	return {
		type = "generic_confirmation_popup",
		id = "popup_mp_cac_warning_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			confirmation_action = MBh.LeaveMenu()
		}
	}
end

function mp_no_guest_popup()
	return {
		type = "generic_confirmation_popup",
		id = "mp_no_guest_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@MENU_NO_GUEST" )
		}
	}
end

if Engine.IsPS3() then
	function mp_wrong_controller_popup()
		return {
			type = "generic_confirmation_popup",
			id = "mp_wrong_controller_popup_id",
			properties = {
				popup_title = Engine.Localize( "@MENU_NOTICE" ),
				message_text = Engine.Localize( "@PLATFORM_USECONTROLLER1" )
			}
		}
	end
	
end
function popup_reset_game_options()
	return {
		type = "generic_yesno_popup",
		id = "popup_reset_game_options_id",
		properties = {
			message_text = Engine.Localize( "LUA_MENU_RESET_OPTIONS" ),
			popup_title = Engine.Localize( "LUA_MENU_SET_DEFAULT_CONTROLS" ),
			no_action = function ( f91_arg0, f91_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f91_arg0 )
			end
			,
			yes_action = function ( f92_arg0, f92_arg1 )
				LoadMatchRules()
				f92_arg0:dispatchEventToRoot( {
					name = "rules_reset",
					immediate = true
				} )
			end
			
		}
	}
end

function goto_store()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@LUA_MENU_GOTO_STORE" ),
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			yes_text = Engine.Localize( "@MENU_YES" ),
			no_text = Engine.Localize( "@MENU_NO" ),
			yes_action = function ( f94_arg0, f94_arg1 )
				if Engine.UserIsGuest( f94_arg1.controller ) then
					LUI.FlowManager.RequestPopupMenu( f94_arg0, "store_noguests_error", false, controller, false )
				elseif not Engine.GetOnlineGame() then
					LUI.FlowManager.RequestPopupMenu( f94_arg0, "store_live_error", false, controller, false )
				else
					Engine.ExecNow( "uploadstats", f94_arg1.controller )
					local f94_local0 = Engine.GetLuiRoot()
					local f94_local1 = LUI.FlowManager.IsInStack( f94_local0.flowManager, "menu_xboxlive_privatelobby" )
					local f94_local2 = LUI.FlowManager.IsInStack( f94_local0.flowManager, "menu_xboxlive_lobby" )
					Engine.ExecNow( "forcesplitscreencontrol goToStore" )
					if f94_local1 or f94_local2 then
						f94_arg1.execNow = true
						LUI.mp_menus.mpLobbyWidgets.leaveLobbyAndPartyYesActionWithExitLobby( f94_arg0, f94_arg1 )
					end
					LUI.FlowManager.RequestRestoreMenu( nil, "menu_xboxlive" )
					Sns.OpenStoreMenu( f94_arg1.controller, "cac", false, f94_arg0.properties.callback_params.dlcName )
				end
			end
			,
			no_action = function ( f95_arg0, f95_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f95_arg0 )
			end
			
		}
	}
end

function goto_store_leave_lobby()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@LUA_MENU_GOTO_STORE_LEAVE_LOBBY" ),
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			yes_text = Engine.Localize( "@MENU_YES" ),
			no_text = Engine.Localize( "@MENU_NO" ),
			yes_action = function ( f97_arg0, f97_arg1 )
				if Engine.UserIsGuest( f97_arg1.controller ) then
					LUI.FlowManager.RequestPopupMenu( f97_arg0, "store_noguests_error", false, controller, false )
				elseif not Engine.GetOnlineGame() then
					LUI.FlowManager.RequestPopupMenu( f97_arg0, "store_live_error", false, controller, false )
				else
					Engine.ExecNow( "uploadstats", f97_arg1.controller )
					local f97_local0 = Engine.GetLuiRoot()
					local f97_local1 = LUI.FlowManager.IsInStack( f97_local0.flowManager, "menu_xboxlive_privatelobby" )
					local f97_local2 = LUI.FlowManager.IsInStack( f97_local0.flowManager, "menu_xboxlive_lobby" )
					Engine.ExecNow( "forcesplitscreencontrol goToStore" )
					if f97_local1 or f97_local2 then
						f97_arg1.execNow = true
						LUI.mp_menus.mpLobbyWidgets.leaveLobbyAndPartyYesActionWithExitLobby( f97_arg0, f97_arg1 )
					end
					LUI.FlowManager.RequestRestoreMenu( nil, "menu_xboxlive" )
					Sns.OpenStoreMenu( f97_arg1.controller, "cac", false, f97_arg0.properties.callback_params.dlcName )
				end
			end
			,
			no_action = function ( f98_arg0, f98_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f98_arg0 )
			end
			
		}
	}
end

function finding_player_purchases()
	return {
		type = "UIElement",
		id = "finding_player_purchases_id",
		handlers = {
			menu_create = function ( f100_arg0, f100_arg1 )
				Store.FindPlayerPurchases( f100_arg1.controller )
			end
			,
			move_to_store = function ( f101_arg0, f101_arg1 )
				if Store.FoundPlayerPurchases() == true then
					LUI.FlowManager.RequestLeaveMenu( f101_arg0, nil )
					LUI.FlowManager.RequestAddMenu( f101_arg0, "store_main", true, controller, replaceTop, f101_arg0.properties.storeData )
				end
			end
			
		},
		children = {
			{
				type = "live_dialog_text_box_with_cancel",
				id = "live_dialog_text_box_with_cancel_id",
				properties = {
					message = Engine.Localize( "@MENU_PLEASE_WAIT" ),
					cancel_func = MBh.LeaveMenu()
				}
			},
			{
				type = "UITimer",
				id = "move_to_store_id",
				properties = {
					event = "move_to_store",
					interval = 1000,
					disposable = false
				}
			}
		}
	}
end

function preorder_offer()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@LUA_MENU_PREORDER_OFFER" ),
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			yes_text = Engine.Localize( "@MENU_YES" ),
			no_text = Engine.Localize( "@MENU_NO" ),
			yes_action = function ( f103_arg0, f103_arg1 )
				Engine.Exec( "showPreOrder" )
			end
			,
			no_action = function ( f104_arg0, f104_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f104_arg0 )
			end
			
		}
	}
end

local f0_local20 = function ( f105_arg0 )
	return {
		type = "UIElement",
		id = f105_arg0,
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 0,
				bottom = 12
			}
		}
	}
end

local f0_local21 = function ( f106_arg0, f106_arg1, f106_arg2, f106_arg3 )
	local f106_local0 = {}
	local f106_local1 = math.min( f106_arg3, #f106_arg0 )
	for f106_local2 = 1, f106_local1, 1 do
		f106_local0[#f106_local0 + 1] = {
			type = "InventoryCard",
			id = "expired_loot_holder_" .. f106_local2,
			ignoreMouseFocus = true,
			properties = {
				cardStyle = LUI.InventoryCard.Style.NewItemCard,
				cardIndex = f106_local2,
				cardWidth = f106_arg1,
				cardHeight = f106_arg2,
				initData = {
					inventoryGuid = f106_arg0[f106_local2]
				}
			},
			handlers = {
				expired_loot_page_refresh = function ( f107_arg0, f107_arg1 )
					LUI.InventoryCard.SetData( f107_arg0, LUI.InventoryUtils.GetLootData( f107_arg1.newPageItems[f107_arg0.properties.cardIndex] ) )
				end
			}
		}
	end
	return f106_local0
end

local f0_local22 = function ( f108_arg0, f108_arg1 )
	local f108_local0 = {
		[#f108_local0 + 1] = {
			type = "UIElement",
			id = "loot_expired_tabs_holder",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					height = CoD.TextSettings.TitleFontMedium.Height
				}
			},
			handlers = {
				menu_create = function ( f109_arg0, f109_arg1 )
					local f109_local0 = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true
					}
					local f109_local1 = f109_arg0:getParent()
					f109_arg0:addElement( LUI.NavBumpers.new( f109_local0, function ( f110_arg0, f110_arg1 )
						OnExpiredLootListPageFlip( f109_local1 )
					end, function ( f111_arg0, f111_arg1 )
						OnExpiredLootListPageFlip( f109_local1, true )
					end ) )
				end
			}
		},
		[#f108_local0 + 1] = {
			type = "UIText",
			id = "loot_expired_tab_number",
			properties = {
				text = "1/" .. f108_arg1,
				numPages = f108_arg1
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					alignment = LUI.Alignment.Center,
					font = CoD.TextSettings.TitleFontMedium.Font,
					height = CoD.TextSettings.TitleFontMedium.Height
				}
			},
			handlers = {
				expired_loot_page_refresh = function ( f112_arg0, f112_arg1 )
					f112_arg0:setText( f112_arg1.newPageIndex .. "/" .. f112_arg0.properties.numPages )
				end
			}
		}
	}
	return f108_local0
end

function OnExpiredLootListPageFlip( f113_arg0, f113_arg1 )
	local f113_local0 = -1
	if f113_arg1 then
		f113_local0 = 1
	end
	local f113_local1 = f113_arg0.properties.currentItemIndex + f113_local0 * f113_arg0.properties.numItemsPerPage
	if f113_local1 >= 1 and f113_local1 <= #f113_arg0.properties.itemList then
		f113_arg0.properties.currentItemIndex = f113_local1
		local f113_local2 = math.min( #f113_arg0.properties.itemList, f113_local1 + f113_arg0.properties.numItemsPerPage )
		local f113_local3 = {}
		for f113_local4 = f113_local1, f113_local2, 1 do
			f113_local3[#f113_local3 + 1] = f113_arg0.properties.itemList[f113_local4]
		end
		Engine.PlaySound( CoD.SFX.MouseOver )
		local f113_local4 = f113_arg0:getParent()
		f113_local4:dispatchEventToChildren( {
			name = "expired_loot_page_refresh",
			immediate = true,
			dispatchChildren = true,
			newPageItems = f113_local3,
			newPageIndex = math.ceil( f113_local1 / f113_arg0.properties.numItemsPerPage )
		} )
	end
end

function LootExpiredPopup( f114_arg0, f114_arg1 )
	if not f114_arg1 then
		f114_arg1 = {}
	end
	if not f114_arg1.popup_title then
		f114_arg1.popup_title = Engine.Localize( "@LUA_MENU_LOOT_EXPIRED_TITLE" )
	end
	local f114_local0 = f114_arg1.lootItems or {}
	local f114_local1 = 267
	local f114_local2 = 125
	local f114_local3 = 3
	local f114_local4 = 8
	local f114_local5 = 4
	local f114_local6 = math.min( #f114_local0, f114_local3 ) * f114_local1 + (math.min( #f114_local0, f114_local3 ) - 1) * f114_local5
	local f114_local7 = math.ceil( #f114_local0 / f114_local3 )
	f114_arg1.popup_width = math.max( 480, f114_local6 + f114_local4 * 2 )
	f114_arg1.popup_childfeeder = function ()
		local f115_local0 = {}
		local f115_local1 = f0_local20( "spacer_top_id" )
		local f115_local2 = {
			type = "UIText",
			id = "loot_expired_text_id",
			properties = {
				text = Engine.Localize( "@LUA_MENU_LOOT_EXPIRED" )
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = CoD.TextSettings.TitleFontSmall.Height,
					left = 12,
					right = -12,
					alignment = LUI.Alignment.Center,
					font = CoD.TextSettings.TitleFontSmall.Font
				}
			}
		}
		local f115_local3 = f0_local20( "spacer_message_id" )
		f115_local0 = f115_local1
		if f114_local7 > 1 then
			f115_local0[#f115_local0 + 1] = {
				type = "UIElement",
				id = "expired_items_tabs_holder_id",
				properties = {
					currentItemIndex = 1,
					numItemsPerPage = f114_local3,
					itemList = f114_local0
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						width = f114_local6,
						height = 36
					}
				},
				children = f0_local22( f114_local6, f114_local7 )
			}
		end
		f115_local0[#f115_local0 + 1] = {
			type = "UIHorizontalList",
			id = "expired_items_list",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					width = f114_local6,
					height = f114_local2,
					alignment = LUI.Alignment.Center,
					spacing = f114_local5
				}
			},
			children = f0_local21( f114_local0, f114_local1, f114_local2, f114_local3 )
		}
		f115_local0[#f115_local0 + 1] = f0_local20( "spacer_loot_list_id" )
		f115_local0[#f115_local0 + 1] = {
			type = "UIText",
			id = "loot_expired_footer_text_id",
			properties = {
				text = Engine.Localize( "@LUA_MENU_LOOT_EXPIRED_WARNING" )
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = CoD.TextSettings.TitleFontSmall.Height,
					left = 12,
					right = -12,
					alignment = LUI.Alignment.Center,
					font = CoD.TextSettings.TitleFontSmall.Font
				}
			}
		}
		f115_local0[#f115_local0 + 1] = f0_local20( "spacer_footer_text_id" )
		f115_local0[#f115_local0 + 1] = {
			type = "UIGenericButton",
			id = "loot_expired_exit_button_id",
			audio = {
				button_over = CoD.SFX.SubMenuMouseOver
			},
			properties = {
				button_text = Engine.Localize( "@MENU_EXIT" ),
				button_action_func = function ( f116_arg0, f116_arg1 )
					LUI.FlowManager.RequestLeaveMenu( f116_arg0 )
				end,
				text_align_without_content = LUI.Alignment.Center
			}
		}
		return f115_local0
	end
	
	return LUI.MenuGenerics.generic_selectionList_popup( f114_arg0, f114_arg1 )
end

function popup_confirm_report()
	return {
		type = "generic_confirmation_popup",
		id = "popup_confirm_report",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = "",
			dialog_top = -100,
			dialog_bottom = 100
		}
	}
end

function ReportPopupFeeder( f118_arg0 )
	local f118_local0 = {
		{
			text = "@MENU_REPORT_OFFENSIVE",
			confirmationString = "@MENU_REPORT_OFFENSIVE_SUBMIT",
			offense = Friends.Constants.reportOffensiveLobbyPlayer
		},
		{
			text = "@MENU_REPORT_EXPLOITING",
			confirmationString = "@MENU_REPORT_EXPLOITING_SUBMIT",
			offense = Friends.Constants.reportExploitingLobbyPlayer
		},
		{
			text = "@MENU_REPORT_CHEATING",
			confirmationString = "@MENU_REPORT_CHEATING_SUBMIT",
			offense = Friends.Constants.reportCheatingLobbyPlayer
		},
		{
			text = "@MENU_REPORT_BOOSTING",
			confirmationString = "@MENU_REPORT_BOOSTING_SUBMIT",
			offense = Friends.Constants.reportBoostingLobbyPlayer
		},
		{
			text = "@MENU_REPORT_EMBLEM",
			confirmationString = "@MENU_REPORT_EMBLEM_SUBMIT",
			offense = Friends.Constants.reportEmblemLobbyPlayer
		}
	}
	local f118_local1 = {}
	for f118_local5, f118_local6 in ipairs( f118_local0 ) do
		f118_local1[#f118_local1 + 1] = {
			type = "UIGenericButton",
			id = "offense_" .. f118_local5,
			properties = {
				style = GenericButtonSettings.Styles.GlassButton,
				substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
				button_text = Engine.Localize( f118_local6.text ),
				button_action_func = function ( f119_arg0, f119_arg1 )
					LUI.FlowManager.RequestLeaveMenu( f119_arg0 )
					f118_arg0.reportFunction( f119_arg1.controller, f118_local6.offense )
					f118_arg0.confirmationAction( f119_arg0, f119_arg1, Engine.Localize( f118_local6.confirmationString ) )
				end
			}
		}
	end
	return f118_local1
end

function popup_friend_report()
	return {
		type = "generic_selectionList_popup",
		id = "popup_friend_report",
		properties = {
			popup_title = Engine.Localize( "@MENU_REPORT_PLAYER" ),
			popup_childfeeder = ReportPopupFeeder,
			friendIndex = 0,
			confirmationAction = function ( f121_arg0, f121_arg1, f121_arg2 )
				LUI.FlowManager.RequestPopupMenu( f121_arg0, "popup_confirm_report", true, controller, false, {
					message_text = f121_arg2
				} )
			end
			,
			additional_handlers = {
				kill_friends_list = MBh.LeaveMenu()
			}
		},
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
		}
	}
end

function popup_elite_clan_updating()
	return {
		type = "live_dialog_text_box",
		id = "popup_elite_clan_updating_id",
		properties = {
			message = Engine.Localize( "@MENU_FACEBOOK_UPLOADING" )
		}
	}
end

function popup_update_clan_finished()
	return {
		type = "generic_confirmation_popup",
		id = "popup_update_clan_finished",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.GetDvarString( "elite_clan_single_task_popup_text" ),
			confirmation_action = function ( f124_arg0, f124_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f124_arg0, true )
			end
			
		},
		handlers = {
			menu_close = function ( f125_arg0, f125_arg1 )
				f125_arg0:dispatchEventToRoot( {
					name = "refresh_clan_invites",
					immediate = true
				} )
				f125_arg0:dispatchEventToRoot( {
					name = "friends_refresh",
					forceRefresh = true
				} )
			end
			
		}
	}
end

function popup_emblem_editor_saving_success()
	return {
		type = "generic_confirmation_popup",
		id = "popup_emblem_editor_saving_success_id",
		properties = {
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "LUA_MP_FRONTEND_EMBLEM_UPLOAD_SUCCESS" ),
			button_text = Engine.Localize( "MENU_CONTINUE" ),
			confirmation_action = function ( f127_arg0, f127_arg1 )
				f127_arg0:dispatchEventToRoot( {
					name = "exit_emblem_editor",
					controller = f127_arg1.controller,
					immediate = true
				} )
			end
			
		}
	}
end

function popup_emblem_editor_saving_failed()
	return {
		type = "generic_confirmation_popup",
		id = "popup_emblem_editor_saving_failed_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "LUA_MP_FRONTEND_EMBLEM_UPLOAD_FAILED" ),
			button_text = Engine.Localize( "MENU_OK" )
		}
	}
end

function popup_loading_content()
	return {
		type = "UIElement",
		id = "popup_loading_content_id",
		handlers = {
			check_content = function ( f130_arg0, f130_arg1 )
				if f130_arg0.finished then
					return 
				elseif Engine.Content_IsEnumerationDone() then
					f130_arg0.finished = true
					LUI.FlowManager.RequestLeaveMenu( f130_arg0 )
					f130_arg0:dispatchEventToRoot( {
						name = "content_load_done"
					} )
				end
			end
			
		},
		children = {
			{
				type = "live_dialog_text_box",
				id = "live_dialog_text_box_id",
				properties = {
					message = Engine.Localize( "@MENU_LOADING_DOTS" )
				}
			},
			{
				type = "UITimer",
				id = "content_timer_id",
				properties = {
					event = "check_content",
					interval = 250,
					disposable = false
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "downloadingplaylist", downloadingplaylist )
LUI.MenuBuilder.registerDef( "menu_resetstats_warning", menu_resetstats_warning )
LUI.MenuBuilder.registerDef( "popup_gettingdata", popup_gettingdata )
LUI.MenuBuilder.registerDef( "popup_gettinglb", popup_gettinglb )
LUI.MenuBuilder.registerDef( "popup_getting_socialconfig", popup_getting_socialconfig )
LUI.MenuBuilder.registerDef( "popup_elite_sell", popup_elite_sell )
LUI.MenuBuilder.registerDef( "menu_xboxlive_partyended", menu_xboxlive_partyended )
LUI.MenuBuilder.registerDef( "error_popmenu_lobby", error_popmenu_lobby )
LUI.MenuBuilder.registerDef( "youarehost", youarehost )
LUI.MenuBuilder.registerDef( "partyinviteconfirm", partyinviteconfirm )
LUI.MenuBuilder.registerDef( "makehostfailed", makehostfailed )
LUI.MenuBuilder.registerDef( "savegame_error_mp", savegame_error_mp )
LUI.MenuBuilder.registerDef( "savegame_error_systemlink", savegame_error_systemlink )
LUI.MenuBuilder.registerDef( "no_profile_ps3_error_systemlink", no_profile_ps3_error_systemlink )
LUI.MenuBuilder.registerDef( "cod_anywhere_popup_menu", cod_anywhere_popup_menu )
LUI.MenuBuilder.registerDef( "cod_anywhere_error_popup_menu", cod_anywhere_error_popup_menu )
LUI.MenuBuilder.registerDef( "cod_anywhere_working_popup_menu", cod_anywhere_working_popup_menu )
LUI.MenuBuilder.registerDef( "cod_anywhere_success_popup_menu", cod_anywhere_success_popup_menu )
LUI.MenuBuilder.registerDef( "cod_anywhere_link_ucd_popup_menu", cod_anywhere_link_ucd_popup_menu )
LUI.MenuBuilder.registerDef( "main_choose_exe_popup_menu", main_choose_exe_popup_menu )
LUI.MenuBuilder.registerDef( "acceptinvite_warning", acceptinvite_warning )
LUI.MenuBuilder.registerDef( "user_generated_content_restriction_popup", user_generated_content_restriction_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_unavailable_popup", cod_anywhere_unavailable_popup )
LUI.MenuBuilder.registerDef( "cod_anywhere_all_done_popup_menu", cod_anywhere_all_done_popup_menu )
LUI.MenuBuilder.registerDef( "squad_challenge_invalid_popup", squad_challenge_invalid_popup )
LUI.MenuBuilder.registerDef( "mp_damaged_content_popup", mp_damaged_content_popup )
LUI.MenuBuilder.registerDef( "mp_no_guest_popup", mp_no_guest_popup )
if Engine.IsPS3() then
	LUI.MenuBuilder.registerDef( "mp_wrong_controller_popup", mp_wrong_controller_popup )
end
LUI.MenuBuilder.registerType( "jip_with_password", jip_with_password )
LUI.MenuBuilder.registerPopupDef( "popup_throttling", popup_throttling, nil, true )
LUI.MenuBuilder.registerPopupDef( "popup_throttling_leaving_practice_round", popup_throttling_leaving_practice_round )
LUI.MenuBuilder.registerPopupDef( "popup_mp_cac_warning", popup_mp_cac_warning )
LUI.MenuBuilder.registerDef( "goto_store", goto_store )
LUI.MenuBuilder.registerDef( "goto_store_leave_lobby", goto_store_leave_lobby )
LUI.MenuBuilder.registerDef( "popup_reset_game_options", popup_reset_game_options )
LUI.MenuBuilder.registerDef( "mp_reputation_warning_popup", mp_reputation_warning_popup, nil, true )
LUI.MenuBuilder.registerDef( "finding_player_purchases", finding_player_purchases )
LUI.MenuBuilder.registerDef( "preorder_offer", preorder_offer )
LUI.MenuBuilder.registerPopupType( "loot_expired_popup", LootExpiredPopup )
LUI.MenuBuilder.registerDef( "popup_friend_report", popup_friend_report )
LUI.MenuBuilder.registerDef( "popup_confirm_report", popup_confirm_report )
LUI.MenuBuilder.registerPopupDef( "popup_elite_clan_updating", popup_elite_clan_updating )
LUI.MenuBuilder.registerPopupDef( "popup_update_clan_finished", popup_update_clan_finished )
LUI.MenuBuilder.registerPopupDef( "popup_emblem_editor_saving_success", popup_emblem_editor_saving_success )
LUI.MenuBuilder.registerPopupDef( "popup_emblem_editor_saving_failed", popup_emblem_editor_saving_failed )
LUI.MenuBuilder.registerPopupDef( "transferownership_warning", transferownership_warning )
LUI.MenuBuilder.registerPopupDef( "kickclanmember_warning", kickclanmember_warning )
LUI.MenuBuilder.registerDef( "popup_loading_content", popup_loading_content )
LockTable( _M )
