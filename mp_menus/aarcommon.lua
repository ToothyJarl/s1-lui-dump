local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function aar_survival_nav_items_list( f1_arg0 )
	local f1_local0 = {
		[#f1_local0 + 1] = {
			id = "aar_navigation_tab_summary_id",
			text = Engine.Localize( "@LUA_MENU_SUMMARY_CAPS" )
		},
		[#f1_local0 + 1] = {
			id = "aar_navigation_tab_scoreboard_id",
			text = Engine.Localize( "@LUA_MENU_SCOREBOARD_CAPS" )
		}
	}
	return f1_local0
end

function aar_nav_items_list( f2_arg0 )
	local f2_local0 = AAR.GetScopedData()
	local f2_local1 = f2_arg0
	local f2_local2 = f2_arg0.aarType
	if f2_local2 then
		f2_local2 = f2_local1 and f2_arg0.aarType == Lobby.AARTypes.PracticeRound
	end
	local f2_local3 = Engine.GetOnlineGame()
	if f2_local3 then
		f2_local3 = not Engine.GetDvarBool( "xblive_privatematch" )
	end
	local f2_local4 = AAR.IsLocalPlayerMLGSpectator( f2_local0.controller )
	local f2_local5 = RankedPlay.IsRankedPlay( f2_local0.controller )
	local f2_local6 = {}
	if not f2_local4 and not Engine.IsZombiesMode() then
		if f2_local5 then
			f2_local6[#f2_local6 + 1] = {
				id = "aar_navigation_tab_ranked_id",
				text = Engine.Localize( "@LUA_MENU_RANKED_CAPS" )
			}
		end
		f2_local6[#f2_local6 + 1] = {
			id = "aar_navigation_tab_summary_id",
			text = Engine.Localize( "@LUA_MENU_SUMMARY_CAPS" )
		}
		if f2_local3 and not f2_local2 then
			f2_local6[#f2_local6 + 1] = {
				id = "aar_navigation_tab_newItems_id",
				text = Engine.Localize( "@LUA_MENU_NEW_ITEMS_INVENTORY" )
			}
		end
		if f2_local3 then
			f2_local6[#f2_local6 + 1] = {
				id = "aar_navigation_tab_medals_id",
				text = Engine.Localize( "@LUA_MENU_MEDALS_CAPS" )
			}
		end
		if f2_local3 and not f2_local2 then
			f2_local6[#f2_local6 + 1] = {
				id = "aar_navigation_tab_challenges_id",
				text = Engine.Localize( "@LUA_MENU_CHALLENGES_CAPS" )
			}
		end
	end
	if not f2_local2 then
		f2_local6[#f2_local6 + 1] = {
			id = "aar_navigation_tab_scoreboard_id",
			text = Engine.Localize( "@LUA_MENU_SCOREBOARD_CAPS" )
		}
	end
	return f2_local6
end

function InitAarTabs( f3_arg0, f3_arg1, f3_arg2 )
	local f3_local0 = AAR.GetScopedData()
	f3_arg0.disableTabChangeFunc = function ()
		local f4_local0 = Engine.GetLuiRoot()
		if not f4_local0 or #f4_local0.eventQueue >= 6 then
			return true
		else
			return false
		end
	end
	
	for f3_local1 = 1, #f3_arg2, 1 do
		local f3_local4 = f3_local1
		local f3_local5 = f3_arg2[f3_local4]
		f3_arg0:addTab( nil, Engine.ToUpperCase( f3_local5.text ), function ()
			if f3_local0.screenIdx ~= f3_local4 then
				f3_local0.screenIdx = f3_local4
				f3_arg0.shutdown = true
				f3_arg0:dispatchEventToRoot( {
					name = "toggle_next_aar_screen",
					immediate = true
				} )
			end
		end, nil, nil, nil, AAR.Layout.NavTabHeight )
		if LUI.mp_menus.AARMain.pageDisabled( f3_local4 ) then
			CoD.MFTabManager.DisableTab( f3_arg0, f3_local4 )
		elseif f3_local5.id == f3_arg0.properties.navTabID then
			f3_arg0.tabSelected = f3_local4
		end
	end
	CoD.MFTabManager.SetCentered( f3_arg0, AAR.Layout.NavTabTop )
	f3_arg0:refreshTab( f3_local0.controller )
end

function aar_shared_elems_def( f6_arg0 )
	local f6_local0 = CoD.TextSettings.TitleFontMediumLargeBold
	local f6_local1 = 0.35
	if Engine.IsZombiesMode() then
		f6_local0 = CoD.TextSettings.TitleFontLarge
		f6_local1 = 1
	end
	local f6_local2 = Engine.IsSurvivalMode() and aar_survival_nav_items_list( f6_arg0 ) or aar_nav_items_list( f6_arg0 )
	local f6_local3 = {
		{
			type = "UIText",
			id = "top_title_bar_id",
			properties = {
				text = Engine.Localize( "@LUA_MENU_AAR_CAPS" )
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = S1MenuDims.safe_area_vert - 6,
					height = f6_local0.Height,
					font = f6_local0.Font,
					alignment = LUI.Alignment.Center,
					color = Colors.s1.text_unfocused,
					alpha = f6_local1
				}
			}
		}
	}
	if (not f6_arg0 or not f6_arg0.aarType or f6_arg0.aarType ~= Lobby.AARTypes.Splitscreen or Engine.IsSurvivalMode()) and not Engine.IsZombiesMode() then
		f6_local3[#f6_local3 + 1] = {
			type = "MFTabManager",
			id = "aar_navigation_tabs_id",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = false,
					rightAnchor = false,
					top = AAR.Layout.NavTabTop
				}
			},
			handlers = {
				menu_create = function ( f7_arg0, f7_arg1 )
					InitAarTabs( f7_arg0, f7_arg1, f6_local2 )
				end,
				element_refresh = function ( f8_arg0, f8_arg1 )
					InitAarTabs( f8_arg0, f8_arg1, f6_local2 )
				end
			},
			properties = {
				tabWidth = AAR.Layout.NavTabWidth
			}
		}
	end
	if IsPublicMatch() then
		f6_local3[#f6_local3 + 1] = {
			type = "UIText",
			id = "match_timer",
			properties = {
				text = ""
			},
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					left = DesignGridDims.horz_gutter,
					bottom = -S1MenuDims.safe_area_vert,
					height = CoD.TextSettings.TitleFontMedium.Height,
					font = CoD.TextSettings.TitleFontMedium.Font,
					alignment = LUI.Alignment.Left,
					color = Colors.s1.text_focused
				}
			},
			handlers = {
				aar_lobby_status_text = function ( f9_arg0, f9_arg1 )
					f9_arg0:setText( Lobby.GetPartyStatus() )
				end
			}
		}
		f6_local3[#f6_local3 + 1] = {
			type = "UITimer",
			id = "aar_lobby_status_timer",
			properties = {
				event = "aar_lobby_status_text",
				interval = 200,
				disposable = false,
				broadcastToRoot = false
			}
		}
	else
		f6_local3[#f6_local3 + 1] = {
			type = "UIText",
			id = "match_timer",
			properties = {
				text = ""
			},
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					left = DesignGridDims.horz_gutter,
					bottom = -S1MenuDims.safe_area_vert,
					height = CoD.TextSettings.TitleFontMedium.Height,
					font = CoD.TextSettings.TitleFontMedium.Font,
					alignment = LUI.Alignment.Left,
					color = Colors.s1.text_focused
				}
			},
			handlers = {
				menu_create = SetupPrivatePartyBindText,
				element_refresh = SetupPrivatePartyBindText
			}
		}
	end
	return {
		type = "UIElement",
		id = "aar_title_bar_id",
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
		children = f6_local3
	}
end

function SetupPrivatePartyBindText( f10_arg0, f10_arg1 )
	if not IsPublicMatch() and Lobby.IsUsingIntermissionTimer() then
		LUI.MenuTemplate.AddPartyStatus( f10_arg0, true )
	end
end

function aar_shared_elems( menu, controller )
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true
	} )
	self.properties = controller
	LUI.MenuBuilder.BuildAddChild( self, aar_shared_elems_def( controller ), true )
	return self
end

function NewItemsPage( f12_arg0, f12_arg1, f12_arg2 )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:addElement( LUI.mp_menus.AARCommon.aar_shared_elems( nil, {
		navTabID = "aar_navigation_tab_newItems_id"
	} ) )
	self:addElement( LUI.MPNewItemsList.new() )
	return self
end

LUI.MenuBuilder.registerType( "aar_shared_elems", aar_shared_elems )
LUI.MenuBuilder.registerType( "NewItemsPage", NewItemsPage )
LockTable( _M )
