local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = {}
f0_local1 = {
	NONE = 0,
	LEFT = -1,
	RIGHT = 1
}
function pageDisabled( f1_arg0 )
	local f1_local0 = true
	if f0_local0[f1_arg0] then
		if f0_local0[f1_arg0].disabled == nil then
			f1_local0 = false
		else
			f1_local0 = f0_local0[f1_arg0].disabled
		end
	end
	return f1_local0
end

f0_local2 = function ( f2_arg0 )
	local f2_local0 = AAR.GetScopedData()
	local f2_local1 = f2_local0.screenIdx
	return "aar_" .. f2_arg0.screens[f2_local0.screenIdx].type .. "_id"
end

function showCaCBackground( f3_arg0 )
	if PersistentBackground.UseCoopBkg then
		PersistentBackground.PushStackedBackground( CoD.CoopBackground.AAR )
	else
		PersistentBackground.Set( PersistentBackground.Variants.AARBackground )
		PersistentBackground.Show( PersistentBackground.Duration )
	end
end

function CheckForSurvivalModeTierUnlock( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg0.properties.postMatch
	if Engine.IsSurvivalMode() and f4_local0 ~= nil and f4_local0 then
		local f4_local1 = Survival.UnlockedSurvivalTier( f4_arg1 )
		if f4_local1 > 1 then
			LUI.FlowManager.RequestPopupMenu( self, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@MENU_CONGRATULATIONS" ),
				message_text = Engine.Localize( "@HORDE_TIER_UNLOCKED", f4_local1 )
			} )
		end
	end
end

local f0_local3 = function ( f5_arg0, f5_arg1, f5_arg2 )
	if PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
		PersistentBackground.PopStackedBackground()
	else
		PersistentBackground.Show2()
		PersistentBackground.Hide()
		if Engine.GetDvarBool( "virtualLobbyPresentable" ) then
			PersistentBackground.Hide2( 1000, true )
		end
	end
	f5_arg0:dispatchEventToRoot( {
		name = "lobby_slide_enable",
		dispatchChildren = true
	} )
	if f5_arg2 then
		LUI.FlowManager.RequestLeaveMenuByName( "aar_summary_main" )
	else
		LUI.FlowManager.RequestLeaveMenu( f5_arg0 )
	end
end

function AARSummaryMainCreate( f6_arg0, f6_arg1 )
	showCaCBackground( f6_arg0 )
	local f6_local0 = AAR.GetScopedData()
	local f6_local1 = f6_local0.controller
	if not IsPublicMatch() and Engine.IsAliensMode() then
		
	else
		
	end
	f6_arg0:dispatchEventToRoot( {
		name = "lobby_slide_disable",
		dispatchChildren = true
	} )
	f6_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_secondary",
		helper_text = Engine.Localize( "@LUA_MENU_CLOSE" ),
		side = "right",
		clickable = true,
		priority = -1000
	} )
	CheckForSurvivalModeTierUnlock( f6_arg0, f6_local1 )
	f6_arg0:registerEventHandler( "supply_drop_open_canceled", function ( element, event )
		f0_local3( element, event, true )
	end )
	if Engine.IsZombiesMode() then
		ZombiesCheckUnlockMovie()
	end
end

function aarMainChildFeeder( f8_arg0 )
	local f8_local0 = AAR.GetScopedData()
	f8_arg0.screens = populatePages( f8_arg0 )
	f8_local0.screenIdx = findIntialScreenIndex()
	local f8_local1 = {}
	local f8_local2 = f8_local0.screenIdx
	local f8_local3 = f8_arg0.screens
	if f8_local2 > 0 then
		assert( f8_local3[f8_local2] )
		f8_local1[#f8_local1 + 1] = {
			type = f8_local3[f8_local2].type,
			id = f0_local2( f8_arg0 ),
			properties = {
				controller = f8_arg0.exclusiveController,
				aarType = f8_arg0.aarType
			}
		}
	end
	f8_local1[#f8_local1 + 1] = {
		type = "UIBindButton",
		id = "aar_summary_main_bind_btn_id",
		handlers = {
			button_secondary = f0_local3
		}
	}
	f8_local1[#f8_local1 + 1] = {
		type = "button_helper_text_main",
		id = "aar_button_helper_text_id"
	}
	return f8_local1
end

local f0_local4 = function ( f9_arg0, f9_arg1 )
	return {
		type = f9_arg0,
		disabled = f9_arg1
	}
end

function populatePages( f10_arg0 )
	f0_local0 = {}
	local f10_local0 = Engine.GetFirstActiveController()
	local f10_local1 = Engine.Inventory_GetNewItems( f10_local0 )
	local f10_local2 = Engine.Loot_GetUnopenedSupplyPackages( f10_local0 )
	local f10_local3 = Engine.GetOnlineGame()
	if f10_local3 then
		f10_local3 = not Engine.GetDvarBool( "xblive_privatematch" )
	end
	local f10_local4 = AAR.IsLocalPlayerMLGSpectator( f10_local0 )
	local f10_local5 = RankedPlay.IsRankedPlay( f10_local0 )
	if f10_local4 then
		f0_local0[#f0_local0 + 1] = f0_local4( "mp_scoreboard_main" )
	elseif Engine.IsSurvivalMode() then
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_match_summary_main" )
		f0_local0[#f0_local0 + 1] = f0_local4( "mp_scoreboard_main" )
	elseif Engine.IsZombiesMode() then
		f0_local0[#f0_local0 + 1] = f0_local4( "mp_scoreboard_main" )
	elseif f10_arg0 and f10_arg0.aarType and f10_arg0.aarType == Lobby.AARTypes.PracticeRound then
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_practice_round_main" )
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_medals_main" )
	elseif f10_arg0 and f10_arg0.aarType and f10_arg0.aarType == Lobby.AARTypes.Splitscreen then
		f0_local0[#f0_local0 + 1] = f0_local4( "mp_scoreboard_main" )
	elseif f10_local3 then
		if f10_local5 then
			f0_local0[#f0_local0 + 1] = f0_local4( "AARRankedPlaySummary" )
		end
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_match_summary_main" )
		f0_local0[#f0_local0 + 1] = f0_local4( "NewItemsPage", #f10_local1 + #f10_local2 == 0 )
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_medals_main" )
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_challenges_main" )
		f0_local0[#f0_local0 + 1] = f0_local4( "mp_scoreboard_main" )
	else
		f0_local0[#f0_local0 + 1] = f0_local4( "aar_match_summary_main" )
		f0_local0[#f0_local0 + 1] = f0_local4( "mp_scoreboard_main" )
	end
	return f0_local0
end

function findIntialScreenIndex()
	local f11_local0 = AAR.GetScopedData()
	if f11_local0.screenIdx ~= nil and not pageDisabled( f11_local0.screenIdx ) then
		return f11_local0.screenIdx
	end
	local f11_local1 = 1
	for f11_local2 = 1, #f0_local0, 1 do
		if not pageDisabled( f11_local2 ) then
			f11_local1 = f11_local2
			break
		end
	end
	return f11_local1
end

function aar_summary_main()
	return {
		type = "UIElement",
		id = "aar_main_container_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				width = 1280,
				top = 0,
				height = 720
			}
		},
		childrenFeeder = aarMainChildFeeder,
		handlers = {
			toggle_next_aar_screen = function ( f13_arg0, f13_arg1 )
				f13_arg0:dispatchEventToRoot( {
					name = "add_button_helper_text",
					button_ref = "button_action",
					helper_text = ""
				} )
				f13_arg0:processEvent( {
					name = "menu_refresh"
				} )
			end
			,
			menu_create = AARSummaryMainCreate
		}
	}
end

LUI.MenuBuilder.registerDef( "aar_summary_main", aar_summary_main )
VLobby.InitMenuMode( "aar_summary_main", VirtualLobbyModes.LUI_MODE_OBSCURED )
LockTable( _M )
