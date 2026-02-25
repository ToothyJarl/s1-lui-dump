local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 5
f0_local1 = 21
f0_local2 = 100
local f0_local3 = 480
local f0_local4 = {}
local f0_local5 = 0
local f0_local6 = nil
local f0_local7 = {}
local f0_local8, f0_local9 = nil
function resetUnlockedGroups()
	f0_local4 = {
		0,
		0,
		0,
		0,
		0
	}
end

local f0_local10 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = -1
	local f2_local1 = 0
	for f2_local2 = 1, #f2_arg1, 1 do
		f2_local0 = Survival.SumOfWavesForGroup( f2_arg0, f2_local2 )
		if #f2_arg1 >= f2_local2 + 1 then
			if f2_local0 < f2_arg1[f2_local2 + 1] then
				break
			end
			f2_local1 = f2_local2
		end
	end
	return f2_local1, f2_local0
end

local f0_local11 = function ()
	local f3_local0 = nil
	local f3_local1 = -1
	local f3_local2 = -1
	local f3_local3 = -1
	local f3_local4 = -1
	local f3_local5 = {}
	for f3_local6 = 1, Survival.HighestLevelGroup(), 1 do
		f3_local5[f3_local6] = Survival.GetWavesNeededToUnlock( f3_local6 )
	end
	local f3_local6 = 0
	local f3_local7 = Engine.GetMaxControllerCount()
	for f3_local8 = 0, f3_local7 - 1, 1 do
		if Engine.HasActiveLocalClient( f3_local8 ) then
			f3_local3, f3_local4 = f0_local10( f3_local8, f3_local5 )
			local f3_local11 = false
			if f3_local1 < f3_local3 then
				f3_local11 = true
			elseif f3_local3 == f3_local1 and f3_local2 < f3_local4 then
				f3_local11 = true
			end
			if f3_local11 then
				f3_local0 = f3_local8
				f3_local1 = f3_local3
				f3_local2 = f3_local4
			end
		end
	end
	if f3_local0 == nil then
		f3_local0 = System.GetFirstActiveController()
	end
	f0_local5 = f3_local0
end

local f0_local12 = function ()
	local f4_local0, f4_local1, f4_local2 = nil
	resetUnlockedGroups()
	f0_local11()
	for f4_local3 = 1, #f0_local4, 1 do
		f4_local0 = Survival.GetWavesNeededToUnlock( f4_local3 )
		f4_local1 = Survival.GetWaveForAll( f4_local3 )
		f4_local2 = f4_local3 - 1
		local f4_local6 = f0_local5
		if f4_local1 == 0 then
			if Survival.IsSumOfWavesCompletedForGroup( f4_local6, f4_local2, f4_local0 ) then
				f0_local4[f4_local3] = 1
			end
		elseif Survival.IsHighestWaveCompletedForGroup( f4_local6, f4_local2, f4_local0 ) then
			f0_local4[f4_local3] = 1
		end
		if Engine.IsDevelopmentBuild() then
			f0_local4[f4_local3] = 1
		end
	end
end

Survival.IsGroupUnlocked = function ( f5_arg0 )
	if #f0_local4 < 1 then
		f0_local12()
	end
	return f0_local4[f5_arg0] == 1
end

function AddBonusMapButton( f6_arg0, f6_arg1 )
	local f6_local0 = toggleMaps
	if Lobby.GetDLCMapCount() == 0 then
		f6_local0 = LUI.mp_menus.MPMapSetupMenu.GetMoreMaps
	end
	local f6_local1
	if f6_arg1 then
		f6_local1 = "@DLC_MAPS"
		if not f6_local1 then
		
		else
			f6_arg0:processEvent( {
				name = "add_button_helper_text",
				button_ref = "button_start",
				helper_text = Engine.Localize( f6_local1 ),
				side = "right",
				clickable = true,
				showMouseHelp = true,
				func = f6_local0
			} )
		end
	end
	f6_local1 = "@MP_ORIGINALMAPS"
end

function toggleMaps( f7_arg0 )
	local f7_local0 = f0_local7[f0_local6]
	local f7_local1 = f7_local0:getFirstInFocus()
	if f7_local1 ~= nil then
		f7_local1:processEvent( {
			name = "lose_focus"
		} )
	end
	f7_local0:animateToState( "hide", 250 )
	f7_local0.m_inputDisabled = true
	f0_local6 = f0_local6 % 2 + 1
	local f7_local2 = f0_local7[f0_local6]
	f7_local2.m_inputDisabled = false
	f7_local2:processEvent( {
		name = "gain_focus"
	} )
	f7_local2:animateToState( "show", 250 )
	AddBonusMapButton( f0_local8, f0_local6 == 1 )
	local f7_local3 = LUI.FlowManager.GetMenuScopedDataFromElement( f0_local8 )
	f7_local3.selectedMenuIndex = f0_local6
end

function ToggleMapsButtonDirectionEvent( f8_arg0, f8_arg1 )
	local f8_local0 = f0_local7[f0_local6]
	f8_local0:animateToState( "hide", 250 )
	f8_local0.m_inputDisabled = true
	f0_local6 = f0_local6 % 2 + 1
	local f8_local1 = f0_local7[f0_local6]
	f8_local1.m_inputDisabled = false
	f8_local1:animateToState( "show", 250 )
	AddBonusMapButton( f0_local8, f0_local6 == 1 )
	local f8_local2 = LUI.FlowManager.GetMenuScopedDataFromElement( f0_local8 )
	f8_local2.selectedMenuIndex = f0_local6
	local f8_local3, f8_local4 = nil
	if f0_local6 == 1 then
		f8_local3 = f8_local2.currentBonusButtonNumber % f0_local0
		if f8_local2.currentButtonNumber then
			local f8_local5 = f8_local2.currentButtonNumber % f0_local0
		end
		f8_local4 = f8_local5 or 0
	else
		f8_local3 = f8_local2.currentButtonNumber % f0_local0
		if f8_local2.currentBonusButtonNumber then
			local f8_local6 = f8_local2.currentBonusButtonNumber % f0_local0
		end
		f8_local4 = f8_local6 or 0
	end
	local f8_local7 = f8_local3 - f8_local4
	local f8_local8 = f8_local1:getFirstInFocus()
	if f8_local7 == 0 then
		f8_local8:processEvent( {
			name = "gain_focus"
		} )
	else
		local f8_local9 = f8_local8.properties.button_number + f8_local7
		local f8_local10 = 0
		local f8_local11 = f8_local1:getFirstChild()
		while f8_local11 do
			if f8_local11.properties.button_number == f8_local9 then
				break
			end
			f8_local11 = f8_local11:getNextSibling()
		end
		if f8_local11 then
			f8_local8:processEvent( {
				name = "lose_focus"
			} )
			f8_local11:processEvent( {
				name = "gain_focus"
			} )
		end
		f8_local8:processEvent( {
			name = "lose_focus"
		} )
		local f8_local12 = f8_local1:getLastChild()
		f8_local12:processEvent( {
			name = "gain_focus"
		} )
	end
end

function SetupLevelMenus( f9_arg0 )
	f0_local6 = 1
	f0_local8 = f9_arg0
	local f9_local0 = f9_arg0:getChildById( "level_list" )
	local f9_local1 = f9_arg0:getChildById( "bonus_level_list" )
	f9_local1.m_inputDisabled = true
	f0_local7[1] = f9_local0
	f0_local7[2] = f9_local1
	local f9_local2 = LUI.FlowManager.GetMenuScopedDataFromElement( f9_arg0 )
	if f9_local2.selectedMenuIndex ~= nil then
		if f9_local2.selectedMenuIndex == 2 then
			toggleMaps( f9_arg0 )
		end
	elseif not Survival.IsStandardMap( Engine.GetDvarString( "ui_mapname" ) ) then
		toggleMaps( f9_arg0 )
	end
	if Lobby.GetDLCMapCount() > 0 then
		f9_local0.navigation.down = f9_local1
		f9_local1.navigation.up = f9_local0
		f9_local0:updateNavigation()
		f9_local1:updateNavigation()
	end
end

function OnOpenLevelSelectMenu( f10_arg0, f10_arg1 )
	PersistentBackground.Set( nil )
	f10_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	f10_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addSelectButton )
	AddBonusMapButton( f10_arg0, Survival.IsStandardMap( Engine.GetDvarString( "ui_mapname" ) ) )
	PersistentBackground.PushStackedBackground( CoD.CoopBackground.LevelSelect )
	f0_local9 = nil
	SetupLevelMenus( f10_arg0 )
end

function survival_level_select_container( f11_arg0 )
	return function ()
		return {
			type = "UIElement",
			id = "main_container_id",
			focusable = true,
			properties = {
				title_loc_string = Engine.Localize( f11_arg0 )
			},
			children = {
				{
					type = "UIImage",
					id = "black_bg_id",
					states = {
						default = {
							material = RegisterMaterial( "white" ),
							topAnchor = true,
							bottomAnchor = true,
							leftAnchor = true,
							rightAnchor = true,
							top = 0,
							bottom = 0,
							left = 0,
							right = 0,
							red = 0,
							blue = 0,
							green = 0
						}
					}
				},
				{
					type = "UIImage",
					id = "cinematic_image_id",
					states = {
						default = {
							material = RegisterMaterial( "cinematic" ),
							topAnchor = true,
							bottomAnchor = true,
							leftAnchor = true,
							rightAnchor = true,
							top = 0,
							bottom = 0,
							left = 0,
							right = 0
						}
					}
				},
				{
					type = "survival_location_info_window"
				},
				{
					type = "UIText",
					id = "level_select_title_text_id",
					properties = {
						text = MBh.Property( "title_loc_string" )
					},
					states = {
						default = {
							alignment = LUI.Alignment.Left,
							font = CoD.TextSettings.TitleFontLarge.Font,
							topAnchor = true,
							bottomAnchor = false,
							leftAnchor = true,
							rightAnchor = true,
							left = 111,
							right = 0,
							top = 133,
							height = CoD.TextSettings.TitleFontSmall.Height,
							alpha = 0.75
						}
					}
				},
				{
					type = "survival_level_list"
				},
				{
					type = "bonus_level_list"
				},
				{
					type = "survival_global_info_window"
				},
				{
					type = "button_helper_text_main",
					id = "sp_main_button_helper_text_id"
				},
				{
					type = "online_friends_widget"
				},
				{
					type = "generic_back_button"
				}
			},
			states = {
				default = {
					left = 0,
					top = 0,
					right = 0,
					bottom = 0,
					leftAnchor = true,
					topAnchor = true,
					rightAnchor = true,
					bottomAnchor = true
				}
			},
			handlers = {
				menu_create = OnOpenLevelSelectMenu
			}
		}
	end
	
end

function selectMap( f13_arg0, f13_arg1, f13_arg2 )
	if Survival.IsGroupUnlocked( Survival.GetLevelGroup( f13_arg0.properties.level_number + 1 ) ) or f13_arg0.properties.is_bonus then
		Engine.SetDvarString( "ui_mapname", f13_arg2 )
		PersistentBackground.PopStackedBackground()
		LUI.FlowManager.RequestLeaveMenu( f13_arg0 )
	end
end

function highlightButtonGroup( f14_arg0, f14_arg1 )
	for f14_local0 = 0, f0_local1 - 1, 1 do
		local f14_local3 = "btn_levels_id" .. f14_local0
		if f14_arg0 == f0_local7[2] then
			f14_local3 = "btn_bonus_levels_id" .. f14_local0
		end
		local f14_local4 = f14_arg0:getChildById( f14_local3 )
		local f14_local5 = math.floor( f14_local0 / f0_local0 )
		if f14_local4 then
			if f14_local5 == f14_arg1 then
				f14_local4:animateToState( "row_focused", 5000 )
			else
				f14_local4:animateToState( "default", 5000 )
			end
		end
	end
end

function GetHorizonalPosition( f15_arg0 )
	return f0_local2 - math.floor( f15_arg0 / f0_local0 ) * f0_local0 * 220
end

function UpdateHorizontalPosition( f16_arg0 )
	local f16_local0 = f16_arg0:getParent()
	local f16_local1 = f16_arg0.properties.button_number
	local f16_local2 = math.floor( f16_local1 / f0_local0 )
	if not f16_local0.properties.currentPanelNum then
		f16_local0.properties.currentPanelNum = f16_local2
		highlightButtonGroup( f16_local0, f16_local2 )
	elseif f16_local0.properties.currentPanelNum ~= f16_local2 then
		local f16_local3 = 500
		f16_local0:registerAnimationState( "newPos", {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = GetHorizonalPosition( f16_local1 ),
			top = f0_local3
		} )
		f16_local0:animateToState( "newPos", f16_local3, true, true )
		f16_local0.properties.currentPanelNum = f16_local2
		highlightButtonGroup( f16_local0, f16_local2 )
		f16_local0.properties.transitionActive = true
		f16_local0:delayCallFunc( math.max( f16_local3 - 50, 0 ), function ()
			f16_local0.properties.transitionActive = false
		end )
	end
end

function FocusEventIsValidForButton( f18_arg0, f18_arg1 )
	local f18_local0 = f18_arg0:getParent()
	local f18_local1
	if (f18_arg1.focusType == FocusType.MouseOver or f18_arg1.name == "mouseenter") and f18_local0.properties.transitionActive == true then
		f18_local1 = false
	else
		f18_local1 = true
	end
	return f18_local1
end

function LevelButtonOver( f19_arg0, f19_arg1 )
	local f19_local0 = f19_arg0:getParent()
	if f19_local0.m_inputDisabled then
		return 
	end
	f19_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f0_local8 )
	local f19_local1 = f19_local0.currentLevelNumber
	f19_local0.currentLocationTitle = f19_arg0.properties.button_text
	f19_local0.currentObjectiveText = f19_arg0.properties.objective_text
	f19_local0.currentLevelNumber = f19_arg0.properties.level_number
	if f19_arg0.properties.is_bonus then
		f19_local0.currentBonusButtonNumber = f19_arg0.properties.button_number
	else
		f19_local0.currentButtonNumber = f19_arg0.properties.button_number
	end
	local f19_local2 = f19_local0.currentLevelNumber == f19_local1
	LocationWindowUpdate( f19_arg0, f19_arg1 )
	if FocusEventIsValidForButton( f19_arg0, f19_arg1 ) then
		UpdateHorizontalPosition( f19_arg0 )
	end
	local f19_local3 = f19_arg0:getParent()
	f19_local3 = f19_local3:getParent()
	f19_local3 = f19_local3:getChildById( "cinematic_image_id" )
	local f19_local4 = "mission_select_coop_bg_"
	if not f19_arg0.properties.is_bonus then
		f19_local4 = f19_local4 .. string.lower( Survival.levelTitles[f19_local0.currentLevelNumber + 1] )
	else
		f19_local4 = f19_local4 .. f19_arg0.properties.map_base_name
	end
	if f0_local9 ~= f19_local4 then
		Engine.PlayMenuVideo( f19_local4, 1 )
		f19_local3:registerAnimationState( "newImg", {
			alpha = 0
		} )
		f19_local3:registerAnimationState( "newImgFullAlpha", {
			alpha = 1
		} )
		f19_local3:animateToState( "newImg", 0 )
		f19_local3:animateToState( "newImgFullAlpha", 2000 )
		f0_local9 = f19_local4
	end
end

function FindDefaultFocusButtonIndex( f20_arg0 )
	local f20_local0 = nil
	for f20_local4, f20_local5 in ipairs( f20_arg0 ) do
		if f20_local5.listDefaultFocus ~= nil then
			f20_local0 = f20_local4
		end
	end
	return f20_local0
end

function btn_child_empty( f21_arg0 )
	return {
		type = "UIButton",
		id = "btn_empty_id" .. f21_arg0,
		focusable = false,
		disabled = true,
		properties = {
			button_number = f21_arg0
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 220,
				top = 0,
				bottom = 120,
				alpha = 0
			}
		},
		handlers = {
			mouseenter = function ( f22_arg0, f22_arg1 )
				if FocusEventIsValidForButton( f22_arg0, f22_arg1 ) then
					UpdateHorizontalPosition( f22_arg0 )
				end
			end
			
		}
	}
end

function btn_child( f23_arg0, f23_arg1, f23_arg2 )
	local f23_local0, f23_local1, f23_local2, f23_local3, f23_local4, f23_local5, f23_local6, f23_local7, f23_local8 = nil
	local f23_local9 = Survival.GetLevelGroup( f23_arg1 + 1 )
	local f23_local10 = nil
	if not f23_arg2 then
		f23_local0 = Survival.levelTitles[f23_arg1 + 1]
		f23_local2 = RegisterMaterial( "preview_mp_" .. string.lower( f23_local0 ) )
		f23_local3 = "@MPUI_" .. f23_local0
		f23_local4 = "@MPUI_TIER_1"
		f23_local5 = string.lower( f23_local0 )
		f23_local6 = "mp_" .. f23_local5
		f23_local7 = Engine.Localize( "@MPUI_DESC_MAP_" .. f23_local0 )
		if Survival.IsGroupUnlocked( f23_local9 ) then
			local f23_local11 = "@CHALLENGE_UNLOCKED"
		end
		f23_local10 = f23_local11 or "@MENU_LOCKED"
		if f23_arg1 > 11 then
			f23_local4 = "@MPUI_TIER_4"
		elseif f23_arg1 > 7 then
			f23_local4 = "@MPUI_TIER_3"
		elseif f23_arg1 > 3 then
			f23_local4 = "@MPUI_TIER_2"
		end
		f23_local8 = "btn_levels_id" .. f23_arg0
	else
		f23_local2 = RegisterMaterial( Lobby.GetMapImageByIndex( f23_arg1 ) )
		f23_local3 = Lobby.GetMapNameByIndex( f23_arg1 )
		f23_local4 = ""
		f23_local6 = Lobby.GetMapLoadNameByIndex( f23_arg1 )
		f23_local5 = string.sub( f23_local6, 4 )
		f23_local7 = Engine.Localize( Lobby.GetMapDescByIndex( f23_arg1 ) )
		f23_local10 = "@CHALLENGE_UNLOCKED"
		f23_local8 = "btn_bonus_levels_id" .. f23_arg0
	end
	local f23_local12 = true
	local f23_local13, f23_local14 = false
	local f23_local15 = 1
	if f23_local6 == Engine.GetDvarString( "ui_mapname" ) then
		f23_local14 = true
	end
	return {
		type = "UIButton",
		id = f23_local8,
		focusable = f23_local12,
		disabled = f23_local13,
		listDefaultFocus = f23_local14,
		properties = {
			map_base_name = f23_local5,
			button_text = Engine.Localize( f23_local3 ),
			objective_text = f23_local7,
			level_number = f23_arg1,
			button_number = f23_arg0,
			is_bonus = f23_arg2
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 220,
				top = 0,
				bottom = 120,
				alpha = 0.35 * f23_local15
			},
			row_focused = {
				alpha = 1 * f23_local15
			}
		},
		children = {
			{
				type = "UIImage",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						right = 210,
						top = 0,
						bottom = 120,
						red = 0,
						green = 0,
						blue = 0,
						alpha = 0.3
					}
				}
			},
			{
				type = "UIStencil",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						right = 210,
						top = 30,
						bottom = 95
					}
				},
				children = {
					{
						type = "UIImage",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = false,
								topAnchor = true,
								bottomAnchor = false,
								left = -5,
								top = -5,
								width = 220,
								height = 75,
								material = f23_local2
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "buttonBorder",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						left = 0,
						right = 210,
						top = 0,
						bottom = 120
					}
				},
				children = {
					{
						type = "UIImage",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								left = 0,
								right = 0,
								top = 0,
								bottom = 1,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							},
							buttonOver = {
								color = Colors.s1.text_focused
							}
						},
						handlers = {
							button_over = MBh.AnimateToState( "buttonOver", 500 ),
							button_up = MBh.AnimateToState( "default", 500 )
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = false,
								topAnchor = true,
								bottomAnchor = true,
								left = 0,
								right = 1,
								top = 0,
								bottom = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							},
							buttonOver = {
								color = Colors.s1.text_focused
							}
						},
						handlers = {
							button_over = MBh.AnimateToState( "buttonOver", 500 ),
							button_up = MBh.AnimateToState( "default", 500 )
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = false,
								bottomAnchor = true,
								left = 0,
								right = 0,
								top = -1,
								bottom = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							},
							buttonOver = {
								color = Colors.s1.text_focused
							}
						},
						handlers = {
							button_over = MBh.AnimateToState( "buttonOver", 500 ),
							button_up = MBh.AnimateToState( "default", 500 )
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = true,
								left = -1,
								right = 0,
								top = 0,
								bottom = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							},
							buttonOver = {
								color = Colors.s1.text_focused
							}
						},
						handlers = {
							button_over = MBh.AnimateToState( "buttonOver", 500 ),
							button_up = MBh.AnimateToState( "default", 500 )
						}
					}
				}
			},
			{
				type = "UIText",
				id = "labelLevelTitle",
				properties = {
					text = Engine.Localize( f23_local3 ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						left = 6,
						right = 0,
						topAnchor = true,
						bottomAnchor = false,
						top = 4,
						height = 28,
						font = CoD.TextSettings.TitleFont.Font,
						color = Colors.s1.text_unfocused,
						alpha = 0.7,
						horizontalAlignment = LUI.HorizontalAlignment.Left
					},
					buttonOver = {
						color = Colors.s1.text_focused,
						alpha = 1
					},
					buttonUp = {
						color = Colors.s1.text_unfocused,
						alpha = 0.7
					}
				},
				handlers = {
					button_over = MBh.AnimateToState( "buttonOver", 500 ),
					button_up = MBh.AnimateToState( "buttonUp", 500 )
				}
			},
			{
				type = "UIText",
				id = "labelLevelTier",
				properties = {
					text = Engine.Localize( f23_local4 ),
					textStyle = CoD.TextStyle.ForceUpperCase
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						left = 0,
						right = -15,
						topAnchor = true,
						bottomAnchor = false,
						top = 12,
						height = 18,
						font = CoD.TextSettings.TitleFont.Font,
						color = Colors.s1.text_unfocused,
						alpha = 0.7,
						horizontalAlignment = LUI.HorizontalAlignment.Right
					},
					buttonOver = {
						color = Colors.s1.text_focused,
						alpha = 1
					},
					buttonUp = {
						color = Colors.s1.text_unfocused,
						alpha = 0.7
					}
				},
				handlers = {
					button_over = MBh.AnimateToState( "buttonOver", 500 ),
					button_up = MBh.AnimateToState( "buttonUp", 500 )
				}
			},
			{
				type = "UIText",
				id = "labelCompletion",
				properties = {
					text = Engine.Localize( f23_local10 )
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						left = 6,
						right = 0,
						topAnchor = false,
						bottomAnchor = true,
						bottom = -3,
						height = 18,
						font = CoD.TextSettings.TitleFont.Font,
						color = Colors.s1.text_unfocused,
						alpha = 0.7,
						horizontalAlignment = LUI.HorizontalAlignment.Left
					},
					buttonOver = {
						color = Colors.s1.text_focused,
						alpha = 1
					},
					buttonUp = {
						color = Colors.s1.text_unfocused,
						alpha = 0.7
					}
				},
				handlers = {
					button_over = MBh.AnimateToState( "buttonOver", 500 ),
					button_up = MBh.AnimateToState( "buttonUp", 500 )
				}
			}
		},
		handlers = {
			button_over = LevelButtonOver,
			button_action = function ( f24_arg0, f24_arg1 )
				selectMap( f24_arg0, f24_arg1, f23_local6 )
			end
			
		}
	}
end

function level_list_gain_focus( f25_arg0, f25_arg1 )
	LUI.UIHorizontalList.gainFocus( f25_arg0, f25_arg1 )
	if f25_arg1.button and (f25_arg1.button == "down" or f25_arg1.button == "up") then
		ToggleMapsButtonDirectionEvent( f25_arg0, f25_arg1 )
	end
end

function survival_level_list()
	f0_local12()
	local f26_local0 = {}
	local f26_local1 = btn_child( 0, 0 )
	local f26_local2 = btn_child( 1, 1 )
	local f26_local3 = btn_child( 2, 2 )
	local f26_local4 = btn_child( 3, 3 )
	local f26_local5 = btn_child_empty( 4 )
	local f26_local6 = btn_child( 5, 4 )
	local f26_local7 = btn_child( 6, 5 )
	local f26_local8 = btn_child( 7, 6 )
	local f26_local9 = btn_child( 8, 7 )
	local f26_local10 = btn_child_empty( 9 )
	local f26_local11 = btn_child( 10, 8 )
	local f26_local12 = btn_child( 11, 9 )
	local f26_local13 = btn_child( 12, 10 )
	local f26_local14 = btn_child( 13, 11 )
	local f26_local15 = btn_child_empty( 14 )
	local f26_local16 = btn_child( 15, 12 )
	f26_local0 = f26_local1
	f26_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "survival_level_select" )
	f26_local2 = f0_local2
	if f26_local1.currentButtonNumber ~= nil then
		f26_local2 = GetHorizonalPosition( f26_local1.currentButtonNumber )
	elseif FindDefaultFocusButtonIndex( f26_local0 ) ~= nil then
		f26_local2 = GetHorizonalPosition( FindDefaultFocusButtonIndex( f26_local0 ) )
	end
	return {
		type = "UIHorizontalList",
		id = "level_list",
		focusable = true,
		properties = {
			noWrap = true
		},
		children = f26_local0,
		states = {
			default = {
				alpha = 1,
				alignment = LUI.Alignment.Top,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = f26_local2,
				top = f0_local3,
				height = 120
			},
			show = {
				alpha = 1,
				topAnchor = true,
				bottomAnchor = false,
				top = f0_local3,
				height = 120
			},
			hide = {
				alpha = 0,
				topAnchor = true,
				bottomAnchor = false,
				top = f0_local3 - 120,
				height = 120
			}
		},
		handlers = {
			gain_focus = level_list_gain_focus
		}
	}
end

function bonus_level_list()
	local f27_local0 = Survival.IsStandardMap( Engine.GetDvarString( "ui_mapname" ) )
	local f27_local1 = {}
	Engine.SetDvarBool( "ui_showDLCMaps", true )
	local f27_local2 = Lobby.GetMapFeederCount()
	local f27_local3 = 0
	for f27_local4 = 1, f27_local2 - 1, 1 do
		if f27_local4 % 5 == 0 then
			f27_local1[#f27_local1 + 1] = btn_child_empty( f27_local3 )
			f27_local3 = f27_local3 + 1
		end
		f27_local1[#f27_local1 + 1] = btn_child( f27_local3, f27_local4, true )
		f27_local3 = f27_local3 + 1
	end
	Engine.SetDvarBool( "ui_showDLCMaps", false )
	local f27_local4 = LUI.FlowManager.GetMenuScopedDataByMenuName( "survival_level_select" )
	local f27_local5 = f0_local2
	if f27_local4.currentBonusButtonNumber ~= nil then
		f27_local5 = GetHorizonalPosition( f27_local4.currentBonusButtonNumber )
	elseif FindDefaultFocusButtonIndex( f27_local1 ) ~= nil then
		f27_local5 = GetHorizonalPosition( FindDefaultFocusButtonIndex( f27_local1 ) )
	end
	return {
		type = "UIHorizontalList",
		id = "bonus_level_list",
		focusable = true,
		properties = {
			noWrap = true
		},
		children = f27_local1,
		states = {
			default = {
				alignment = LUI.Alignment.Top,
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = f27_local5,
				top = f0_local3 + 130,
				height = 120,
				alpha = 0.35
			},
			show = {
				alpha = 1,
				topAnchor = true,
				bottomAnchor = false,
				top = f0_local3,
				height = 120
			},
			hide = {
				topAnchor = true,
				bottomAnchor = false,
				top = f0_local3 + 130,
				height = 120,
				alpha = 0.35
			}
		},
		handlers = {
			gain_focus = level_list_gain_focus
		}
	}
end

function GetHighestWaveForLevel( f28_arg0 )
	return Survival.GetHighestWaveCompletedForLevel( f0_local5, f28_arg0 )
end

function GetWavesCompletedForLevel( f29_arg0 )
	return Survival.GetWavesCompletedForLevel( f0_local5, f29_arg0 )
end

function getUnlockingDetailsText( f30_arg0 )
	local f30_local0 = Survival.GetLevelGroup( f30_arg0 + 1 )
	local f30_local1 = f30_local0 - 1
	local f30_local2 = ""
	if Survival.IsGroupUnlocked( f30_local0 ) == false then
		local f30_local3 = Survival.GetWaveForAll( f30_local0 )
		local f30_local4 = Survival.GetWavesNeededToUnlock( f30_local0 )
		if f30_local3 == 0 then
			f30_local2 = Engine.Localize( "@HORDE_UNLOCK_NEED_ROUNDS_TOTAL", f30_local4 - Survival.SumOfWavesForGroup( f0_local5, f30_local1 ), f30_local1 )
		else
			f30_local2 = Engine.Localize( "@HORDE_UNLOCK_NEED_ROUNDS_EACH", f30_local4, f30_local1 )
		end
	end
	return f30_local2
end

function LocationWindowUpdate( f31_arg0, f31_arg1 )
	local f31_local0
	if f31_arg0.properties.is_bonus then
		f31_local0 = true
	else
		f31_local0 = false
	end
	local f31_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f0_local8 )
	local f31_local2 = GetWavesCompletedForLevel( f31_local1.currentLevelNumber )
	local f31_local3 = Survival.ConvertHighestWaveToRoundAndFlips( GetHighestWaveForLevel( f31_local1.currentLevelNumber ) )
	local f31_local4 = f31_local3.round
	local f31_local5 = f31_local3.flips
	local f31_local6 = ""
	local f31_local7 = ""
	local f31_local8 = ""
	if not f31_local0 then
		if f31_local5 > 1 then
			f31_local6 = Engine.Localize( "@HORDE_HIGHEST_ROUND", f31_local4, f31_local5 )
		else
			f31_local6 = Engine.Localize( "@HORDE_HIGHEST_ROUND_NOFLIP", f31_local4 )
		end
		f31_local7 = Engine.Localize( "@CHALLENGE_ROUNDS_COMPLETED", f31_local2 )
		f31_local8 = getUnlockingDetailsText( f31_local1.currentLevelNumber )
	end
	f31_arg0:processEvent( {
		name = "menu_refresh"
	} )
	f31_arg0:dispatchEventToRoot( {
		name = "update_title",
		title_text = f31_local1.currentLocationTitle,
		unlocking_details = f31_local8,
		immediate = true
	} )
	f31_arg0:dispatchEventToRoot( {
		name = "update_highest_wave_text",
		highest_wave_text = f31_local6,
		immediate = true
	} )
	f31_arg0:dispatchEventToRoot( {
		name = "update_total_waves_completed_text",
		total_waves_completed_text = f31_local7,
		immediate = true
	} )
	if f31_local1.currentObjectiveText then
		f31_arg0:dispatchEventToRoot( {
			name = "update_objective_text",
			objective_text = f31_local1.currentObjectiveText,
			immediate = true
		} )
	end
end

function GetGlobalHighestWaveText( f32_arg0 )
	local f32_local0 = f32_arg0.globalHighestWave
	local f32_local1 = Engine.Localize( "@MPUI_" .. Survival.levelTitles[f32_arg0.globalHighestWaveIdx] )
	local f32_local2 = Survival.ConvertHighestWaveToRoundAndFlips( f32_local0 )
	local f32_local3 = f32_local2.round
	local f32_local4 = f32_local2.flips
	local f32_local5 = nil
	if f32_local4 > 1 then
		f32_local5 = Engine.Localize( "@HORDE_HIGHEST_WAVE_ACHIEVED", f32_local3, f32_local4, f32_local1 )
	else
		f32_local5 = Engine.Localize( "@HORDE_HIGHEST_WAVE_ACHIEVED_NOFLIP", f32_local3, f32_local1 )
	end
	return f32_local5
end

function survival_global_info_window()
	local f33_local0 = Survival.GetHighestWaveDataFromGroups( Engine.GetFirstActiveController() )
	local f33_local1 = GetGlobalHighestWaveText( f33_local0 )
	local f33_local2 = f33_local0.globalHighestWave
	return {
		type = "UIElement",
		id = "survival_global_info_window_id",
		properties = {},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = true,
				top = 336,
				bottom = 390,
				left = -528,
				right = -100
			},
			hidden = {
				alpha = 0
			}
		},
		handlers = {
			menu_create = function ( f34_arg0, f34_arg1 )
				local f34_local0 = f34_arg0
				local f34_local1 = f34_arg0.animateToState
				local f34_local2
				if f33_local2 > 0 then
					f34_local2 = "default"
					if not f34_local2 then
					
					else
						f34_local1( f34_local0, f34_local2 )
					end
				end
				f34_local2 = "hidden"
			end
			
		},
		children = {
			{
				type = "UIElement",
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
								top = 1,
								bottom = -1,
								left = 1,
								right = -1,
								red = 0,
								green = 0,
								blue = 0,
								alpha = 0.3
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 1,
								left = 0,
								right = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = true,
								top = 0,
								bottom = 0,
								left = -1,
								right = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = -1,
								bottom = 0,
								left = 0,
								right = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = false,
								top = 0,
								bottom = 0,
								left = 0,
								right = 1,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					}
				}
			},
			{
				type = "UIText",
				id = "window_title_text",
				properties = {
					text = f33_local1
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFont.Font,
						alignment = LUI.Alignment.Left,
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						height = 20,
						left = 12,
						right = 1000
					}
				}
			}
		}
	}
end

function survival_location_info_window()
	return {
		type = "UIElement",
		id = "survival_location_info_window_id",
		properties = {},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = 130,
				bottom = 405,
				left = 100,
				right = 528
			}
		},
		children = {
			{
				type = "UIElement",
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
								top = 1,
								bottom = -1,
								left = 1,
								right = -1,
								red = 0,
								green = 0,
								blue = 0,
								alpha = 0.3
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 1,
								left = 0,
								right = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = true,
								top = 0,
								bottom = 0,
								left = -1,
								right = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = -1,
								bottom = 0,
								left = 0,
								right = 0,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = false,
								top = 0,
								bottom = 0,
								left = 0,
								right = 1,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = 115,
								bottom = 116,
								left = 10,
								right = -10,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					},
					{
						type = "UIImage",
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = -54,
								bottom = -53,
								left = 10,
								right = -10,
								red = 0.35,
								green = 0.35,
								blue = 0.35
							}
						}
					}
				}
			},
			{
				type = "UIText",
				id = "window_title_text",
				properties = {
					text = ""
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFont.Font,
						alignment = LUI.Alignment.Left,
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = 22,
						bottom = 22 + CoD.TextSettings.TitleFont.Height,
						left = 12,
						right = 1000
					}
				},
				handlers = {
					update_title = function ( f36_arg0, f36_arg1 )
						f36_arg0:setText( f36_arg1.title_text )
						f36_arg0:setTextStyle( CoD.TextStyle.ForceUpperCase )
					end
					
				}
			},
			{
				type = "UIText",
				id = "window_subtitle_text",
				properties = {
					text = "Unlocking Details"
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFont.Font,
						alignment = LUI.Alignment.Left,
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = 68,
						bottom = 98,
						left = 13,
						right = 0
					}
				},
				handlers = {
					update_title = function ( f37_arg0, f37_arg1 )
						f37_arg0:setText( f37_arg1.unlocking_details )
					end
					
				}
			},
			{
				type = "UIText",
				id = "location_info_text",
				properties = {
					text = "Prologue placeholder objective text"
				},
				handlers = {
					update_objective_text = function ( f38_arg0, f38_arg1 )
						f38_arg0:setText( f38_arg1.objective_text )
					end
					
				},
				states = {
					default = {
						font = CoD.TextSettings.BodyFontSmall.Font,
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = 125,
						left = 13,
						right = -13,
						height = CoD.TextSettings.BodyFontSmall.Height,
						alignment = LUI.Alignment.Left
					}
				}
			},
			{
				type = "UIText",
				id = "highest_wave_id",
				properties = {
					text = ""
				},
				handlers = {
					update_highest_wave_text = function ( f39_arg0, f39_arg1 )
						f39_arg0:setText( f39_arg1.highest_wave_text )
					end
					
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFont.Font,
						topAnchor = false,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						bottom = -27,
						right = 0,
						left = 13,
						right = 0,
						height = 20,
						alignment = LUI.Alignment.Left
					}
				}
			},
			{
				type = "UIText",
				id = "total_waves_completed_id",
				properties = {
					text = ""
				},
				handlers = {
					update_total_waves_completed_text = function ( f40_arg0, f40_arg1 )
						f40_arg0:setText( f40_arg1.total_waves_completed_text )
					end
					
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFont.Font,
						topAnchor = false,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						bottom = -7,
						right = 0,
						left = 13,
						right = 0,
						height = 20,
						alignment = LUI.Alignment.Left
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "survival_level_select", survival_level_select_container( "@LUA_MENU_MAP_SELECT_CAPS" ) )
LUI.MenuBuilder.registerDef( "survival_level_list", survival_level_list )
LUI.MenuBuilder.registerDef( "bonus_level_list", bonus_level_list )
LUI.MenuBuilder.registerDef( "survival_location_info_window", survival_location_info_window )
LUI.MenuBuilder.registerDef( "survival_global_info_window", survival_global_info_window )
LockTable( _M )
