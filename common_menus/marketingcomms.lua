local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MarketingLocation = {
	MOTD = 1,
	CaC = 2,
	Lobby = 3,
	CaO = 4,
	PlayOnline = 7
}
LUI.MOTD = {}
PopupActionType = {
	BUY = "buy",
	REGISTRATION = "registration",
	STORE = "store"
}
ViewedChannels = {}
function GetDefaultPanelData()
	local f1_local0 = {}
	local f1_local1 = {
		msg_id = "low_profile",
		content_short = "<h3>LOW PROFILE PERK PROTECTION</h3><h4>Beware, enemies with the <span class=\"warning\">Low Profile</span> perk are immune to the effects of your UAV.</h4>"
	}
	local f1_local2 = {
		msg_id = "bombing_run",
		content_short = "<h3><span class=\"warning\">SURVIVING</span> YOUR OWN <i>BOMBING RUN</i></h3><h4>The <i>Bombing Run</i> is very powerful. Here's how to not to kill <b>yourself</b> with it too.</h4>",
		action = ActionType.POPUP,
		content_long = "<h1><span class=\"alert\">YOUR</spawn> <i>KILL CONFIRMED</i> STATS LAST WEEK</h1><h2>Heading 2 TEST</h2><p><ul><li>Win/loss:  <b>1.23</b></li><li>Wins:  <b>38</b></li><li>K/D:  <b>.97</b></li><li>Kills confirmed:  <b>162</b></li><li>Kills denied:  <b>112</b></li></ul></p>"
	}
	local f1_local3 = {
		msg_id = "overcharged",
		content_short = "<h3><span class=\"alert\">OVERCHARGED</span>: EXTEND POWER</h3><h4>Learn about this perk?s features, which include extending your <i>Exo Ability</i> battery life.</h4>",
		image = "scorestreak_fe_carepackage"
	}
	local f1_local4 = {
		msg_id = "overcharged",
		content_short = "<h3><span class=\"alert\">OVERCHARGED</span>: EXTEND POWER</h3><h4>Learn about this perk?s features, which include extending your <i>Exo Ability</i> battery life.</h4>",
		image = "scorestreak_fe_carepackage",
		action = ActionType.POPUP,
		content_long = "<h1>SAVE WITH THE <span class=\"alert\">SEASON PASS</span></h1><p>Get ready for a full season of amazing content with the Call of Duty: Ghosts Season Pass. With the Season Pass you'll get 4 epic downloadable content packs: Onslaught, Devastation, Invasion and Nemesis ? providing brand new Multiplayer maps, bonus weapons and a unique 4-part episodic Extinction experience for one great low price.*</p><p><i>*Savings based on suggested retail price of Season Pass and four DLC map packs.</i></p>",
		popup_image = "scorestreak_fe_carepackage",
		popup_action = PopupActionType.BUY
	}
	local f1_local5 = {
		msg_id = "overcharged",
		title = "EXTEND POWER WITH <span class=\"color-green\">OVERCHARGED</span>",
		body = "Learn about this perk?s features, which include extending your <i>Exo Ability</i> battery life.",
		image = "scorestreak_fe_carepackage",
		action = ActionType.STORE,
		item_category = "seasonpass",
		item_name = "seasonpass"
	}
	local f1_local6 = Engine.GetDvarInt( "ui_marketing" )
	if f1_local6 ~= nil and f1_local6 ~= 0 then
		if f1_local6 == 1 then
			f1_local0 = f1_local1
		elseif f1_local6 == 2 then
			f1_local0 = f1_local2
		elseif f1_local6 == 3 then
			f1_local0 = f1_local3
		else
			f1_local0 = f1_local4
		end
	end
	return f1_local0
end

function GetDefaultMotdData( f2_arg0 )
	local f2_local0 = {}
	local f2_local1 = Engine.GetDvarString( "motd" )
	if f2_local1 ~= "" and f2_local1 ~= "blank" then
		f2_local0 = {
			title = Engine.Localize( "@MPUI_MOTD" ),
			content_long = f2_local1,
			popup_image = "iotd_image",
			noHtml = true,
			popup_action = PopupActionType.STORE
		}
	end
	return f2_local0
end

function GetComScoreScreenForChannel( f3_arg0 )
	local f3_local0 = LUI.ComScore.MarketingScreen.Menu
	if f3_arg0 == LUI.MarketingLocation.MOTD then
		f3_local0 = LUI.ComScore.MarketingScreen.MOTD
	elseif f3_arg0 == LUI.MarketingLocation.Lobby then
		f3_local0 = LUI.ComScore.MarketingScreen.Lobby
	elseif f3_arg0 == LUI.MarketingLocation.CaC then
		f3_local0 = LUI.ComScore.MarketingScreen.CaC
	elseif f3_arg0 == LUI.MarketingLocation.CaO then
		f3_local0 = LUI.ComScore.MarketingScreen.CaO
	end
	return f3_local0
end

function GetMarketingData( f4_arg0, f4_arg1 )
	assert( f4_arg0 )
	local f4_local0 = Engine.MarketingGetMessage( f4_arg0, f4_arg1 )
	if f4_local0 ~= nil then
		Engine.MarketingReportMessageViewed( f4_arg0, f4_arg1 )
		if ViewedChannels[f4_arg1] == nil then
			ViewedChannels[f4_arg1] = {}
		end
		ViewedChannels[f4_arg1][f4_arg0] = true
		LUI.ComScore.LogMarketingView( f4_arg0, f4_local0.msg_id, GetComScoreScreenForChannel( f4_arg1 ) )
	end
	local f4_local1 = nil
	if f4_local0 ~= nil then
		f4_local1 = f4_local0
	elseif f4_arg1 == LUI.MarketingLocation.MOTD then
		f4_local1 = GetDefaultMotdData( f4_arg0 )
	else
		f4_local1 = GetDefaultPanelData()
	end
	f4_local1.isMOTD = f4_arg1 == LUI.MarketingLocation.MOTD
	return f4_local1
end

function LeavePopup( f5_arg0, f5_arg1 )
	f5_arg0:registerEventHandler( "button_action", nil )
	f5_arg0:registerEventHandler( "button_alt1", nil )
	f5_arg0:registerEventHandler( "button_secondary", nil )
	LUI.FlowManager.RequestLeaveMenu( f5_arg0, nil, f5_arg1 )
end

function DoPopupAction( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = f6_arg2.msg_id
	if f6_arg2.isMOTD and f6_local0 ~= nil then
		LUI.ComScore.LogMarketingClick( f6_arg1.controller, f6_local0, LUI.ComScore.MarketingScreen.MOTD )
	end
	DebugPrint( "\nMOTD Popup Action [" .. tostring( f6_arg0.id ) .. "]" )
	for f6_local4, f6_local5 in pairs( f6_arg2 ) do
		DebugPrint( "\t[" .. f6_local4 .. "]: [" .. tostring( f6_local5 ) .. "]" )
	end
	DebugPrint( "\n" )
	LeavePopup( f6_arg0, true )
	if f6_arg2.action == PopupActionType.BUY then
		if f6_arg2.isZombiesPopup then
			if f6_arg2.zombiesMovie ~= nil then
				LUI.FlowManager.RequestAddMenu( f6_arg0, "zombies_intro", false, false, false, {
					movieIndex = f6_arg2.zombiesMovie,
					handleBackground = true
				} )
			else
				f6_arg0:dispatchEventToRoot( {
					name = "zombies_dlc_popup_action",
					controller = f6_arg1.controller
				} )
			end
		elseif f6_arg2.item_name == "seasonpass" then
			Sns.OpenStoreMenu( f6_arg1.controller, "comms" )
		end
	elseif f6_arg2.action == PopupActionType.REGISTRATION then
		Sns.OpenCoDAnywherePopup( f6_arg1.controller )
	elseif f6_arg2.action == PopupActionType.STORE then
		Sns.OpenStoreMenu( f6_arg1.controller, "comms" )
	end
end

function ZombiesUpdateDlcRelease()
	local f7_local0 = Engine.GetDvarInt( "latestDlcReleaseOverride" )
	if f7_local0 ~= nil and f7_local0 > CoD.ZombiesDlcRelease then
		CoD.ZombiesDlcRelease = f7_local0
		ZombiesDefineMainBackground()
		PersistentBackground.Set( PersistentBackground.Variants.CoopBackground )
		PersistentBackground.SetupStackedBackground( {
			{
				image = CoD.Background.CoopStatic,
				video = CoD.Background.Coop
			}
		} )
		PersistentBackground.Show()
		CoD.CoopBackground.MainMenu.video = CoD.Background.Coop
		CoD.CoopBackgroundGeneric.video = CoD.Background.CoopOptions
	end
end

function OnPopupCancel( f8_arg0, f8_arg1, f8_arg2 )
	DebugPrint( "\nLeaving MOTD popup [" .. tostring( f8_arg0.id ) .. "]" )
	if f8_arg2 then
		LeavePopup( f8_arg0, true )
		if #f8_arg2 > 0 then
			DebugPrint( "\nContinuing to next MOTD message." )
			LUI.FlowManager.RequestPopupMenu( f8_arg0, "motd_main", true, f8_arg1.controller, false, {
				popupDataQueue = f8_arg2
			} )
		else
			DebugPrint( "\nMOTD sequence complete." )
			f8_arg0:dispatchEventToRoot( {
				name = "menu_refresh"
			} )
			if Engine.IsZombiesMode() then
				ZombiesUpdateDlcRelease()
				return 
			elseif not HasSeenWelcomeScreen( f8_arg1.controller ) then
				SetHasSeenWelcomeScreen( f8_arg1.controller )
			else
				Engine.Exec( "checkforPreOrder " )
			end
		end
	else
		LeavePopup( f8_arg0 )
	end
end

LUI.MOTD.TryForceOpenMOTD = function ()
	if Engine.IsZombiesMode() then
		Engine.ExecNow( "saveLatestDlcRelease" )
	end
	if Engine.IsMultiplayer() and Lobby.IsInPrivateParty() and not Lobby.IsPrivatePartyHost() then
		return 
	end
	local f9_local0 = Engine.GetFirstActiveController()
	if not Engine.IsProfileSignedIn( f9_local0 ) then
		return false
	elseif not CanReadReserveData( f9_local0 ) then
		return false
	elseif Engine.HasSpeechFeature() and LUI.MenuAutoNav.IsRunning() then
		return false
	elseif HasSeenMOTDToday( f9_local0 ) and Engine.GetDvarString( "alwaysShowMOTD" ) ~= "1" then
		return false
	end
	local f9_local1 = {}
	local f9_local2 = false
	if not Engine.IsZombiesMode() then
		f9_local2 = not HasSeenWelcomeScreen( f9_local0 )
		if f9_local2 then
			f9_local1[#f9_local1 + 1] = {
				title = Engine.Localize( "@LUA_MENU_WELCOME_NOOB_TITLE" ),
				content_long = Engine.LocalizeLong( "@LUA_MENU_WELCOME_NOOB_MESSAGE" ),
				popup_image = "motd_welcome",
				noHtml = true,
				debug_id = "motd_welcome"
			}
		end
	end
	local f9_local3 = GetDefaultMotdData( f9_local0 )
	if f9_local3.content_long ~= nil and f9_local3.content_long ~= "" then
		f9_local3.debug_id = "motd_motd"
		f9_local1[#f9_local1 + 1] = f9_local3
	end
	if not f9_local2 and not Engine.IsZombiesMode() then
		if ShouldShowCodAnywherePrompt( f9_local0 ) then
			f9_local1[#f9_local1 + 1] = {
				title = Engine.Localize( "@LUA_MENU_MOTD_CODA_PLEASE_REGISTER_TITLE" ),
				content_long = Engine.LocalizeLong( "@LUA_MENU_MOTD_CODA_PLEASE_REGISTER_MESSAGE" ),
				popup_action = PopupActionType.REGISTRATION,
				noHtml = true,
				debug_id = "motd_cod_anywhere"
			}
		end
		if ShouldShowSeasonPassUpsell( f9_local0 ) then
			f9_local1[#f9_local1 + 1] = {
				title = Engine.Localize( "@LUA_MENU_SEASON_PASS_TITLE" ),
				content_long = Engine.LocalizeLong( "@PLATFORM_UI_SEASONPASS_MOTD" ),
				popup_image = "motd_season_pass",
				popup_action = PopupActionType.BUY,
				item_category = "seasonpass",
				item_name = "seasonpass",
				noHtml = true,
				debug_id = "motd_season_pass"
			}
		end
	end
	if #f9_local1 > 0 then
		SetHasSeenMOTDToday( f9_local0 )
		LUI.FlowManager.RequestPopupMenu( self, "motd_main", true, f9_local0, false, {
			popupDataQueue = f9_local1
		} )
		return true
	elseif not Engine.IsZombiesMode() then
		Engine.Exec( "checkforPreOrder " )
	end
	return false
end

LUI.MOTD.ShowZombiesPopup = function ( f10_arg0 )
	LUI.FlowManager.RequestPopupMenu( self, "motd_main", f10_arg0 ~= nil, f10_arg0, false, {
		title = Engine.Localize( "@ZOMBIES_DLC_POPUP_TITLE" ),
		content_long = Engine.LocalizeLong( "@ZOMBIES_DLC_POPUP_MESSAGE" ),
		popup_image = "icon_pl_cat_zombies",
		popup_action = PopupActionType.BUY,
		noHtml = true,
		debug_id = "zombies_popup",
		isZombiesPopup = true
	} )
end

LUI.MOTD.ShowZombiesUnlock = function ( f11_arg0, f11_arg1, f11_arg2 )
	LUI.FlowManager.RequestPopupMenu( self, "motd_main", f11_arg0 ~= nil, f11_arg0, false, {
		title = Engine.ToUpperCase( Engine.Localize( "ZOMBIES_MOVIE_UNLOCKED_TITLE" ) ),
		content_long = Engine.LocalizeLong( "ZOMBIES_MOVIE_UNLOCKED_MSG" ),
		popup_image = f11_arg2,
		popup_action = PopupActionType.BUY,
		noHtml = true,
		debug_id = "zombies_unlock_popup",
		isZombiesPopup = true,
		zombiesMovie = f11_arg1
	} )
end

function CanReadReserveData( f12_arg0 )
	return true
end

LUI.MOTD.ResetMOTDCounters = function ( f13_arg0 )
	Engine.SetPlayerDataEx( f13_arg0, CoD.StatsGroup.Common, "welcome_screen_count", 0 )
	Engine.SetPlayerDataEx( f13_arg0, CoD.StatsGroup.Common, "cod_anywhere_screen_count", 0 )
	Engine.SetPlayerDataEx( f13_arg0, CoD.StatsGroup.Common, "season_pass_upsell_count", 0 )
	Engine.SetPlayerDataEx( f13_arg0, CoD.StatsGroup.Common, "motd_today_day", 0 )
	Engine.SetPlayerDataEx( f13_arg0, CoD.StatsGroup.Common, "motd_today_month", 0 )
end

LUI.MOTD.GetMOTDPlayerData = function ( f14_arg0 )
	local f14_local0 = {
		"welcome_screen_count",
		"cod_anywhere_screen_count",
		"season_pass_upsell_count",
		"preorder_offer_count",
		"motd_today_day",
		"motd_today_month"
	}
	local f14_local1 = {}
	for f14_local5, f14_local6 in pairs( f14_local0 ) do
		f14_local1[f14_local6] = Engine.GetPlayerDataEx( f14_arg0, CoD.StatsGroup.Common, f14_local6 )
	end
	return f14_local1
end

LUI.MOTD.RestoreMOTDPlayerData = function ( f15_arg0, f15_arg1 )
	for f15_local3, f15_local4 in pairs( f15_arg1 ) do
		Engine.SetPlayerDataEx( f15_arg0, CoD.StatsGroup.Common, f15_local3, f15_local4 )
	end
end

function HasSeenWelcomeScreen( f16_arg0 )
	return Engine.GetPlayerDataEx( f16_arg0, CoD.StatsGroup.Common, "welcome_screen_count" ) >= 1
end

function SetHasSeenWelcomeScreen( f17_arg0 )
	Engine.SetPlayerDataEx( f17_arg0, CoD.StatsGroup.Common, "welcome_screen_count", 1 )
end

function HasSeenMOTDToday( f18_arg0 )
	local f18_local0, f18_local1, f18_local2 = Engine.GetCurrentDayMonthYear()
	local f18_local3, f18_local4 = nil
	if Engine.IsZombiesMode() then
		f18_local3 = Engine.GetPlayerDataReservedByte( f18_arg0, CoD.StatsGroup.Coop, "zmotd_today_day" )
		f18_local4 = Engine.GetPlayerDataReservedByte( f18_arg0, CoD.StatsGroup.Coop, "zmotd_today_month" )
	else
		f18_local3 = Engine.GetPlayerDataEx( f18_arg0, CoD.StatsGroup.Common, "motd_today_day" )
		f18_local4 = Engine.GetPlayerDataEx( f18_arg0, CoD.StatsGroup.Common, "motd_today_month" )
	end
	if f18_local0 ~= f18_local3 then
		return false
	elseif f18_local1 ~= f18_local4 then
		return false
	else
		return true
	end
end

function SetHasSeenMOTDToday( f19_arg0 )
	local f19_local0, f19_local1, f19_local2 = Engine.GetCurrentDayMonthYear()
	if Engine.IsZombiesMode() then
		Engine.SetPlayerDataReservedByte( f19_arg0, CoD.StatsGroup.Coop, "zmotd_today_day", f19_local0 )
		Engine.SetPlayerDataReservedByte( f19_arg0, CoD.StatsGroup.Coop, "zmotd_today_month", f19_local1 )
	else
		Engine.SetPlayerDataEx( f19_arg0, CoD.StatsGroup.Common, "motd_today_day", f19_local0 )
		Engine.SetPlayerDataEx( f19_arg0, CoD.StatsGroup.Common, "motd_today_month", f19_local1 )
	end
end

function GetNumTimesSeenSeasonPassUpsell( f20_arg0 )
	return Engine.GetPlayerDataEx( f20_arg0, CoD.StatsGroup.Common, "season_pass_upsell_count" )
end

function GetNumTimesPlayerShouldSeeSeasonPassUpsell()
	return 3
end

function IncNumTimesPlayerHasSeenSeasonPassUpsell( f22_arg0 )
	Engine.SetPlayerDataEx( f22_arg0, CoD.StatsGroup.Common, "season_pass_upsell_count", Engine.GetPlayerDataEx( f22_arg0, CoD.StatsGroup.Common, "season_pass_upsell_count" ) + 1 )
end

function ShouldShowSeasonPassUpsell( f23_arg0 )
	if not Engine.AnyoneHasSeasonPass() and Sns.IsSeasonPassAccessible() and GetNumTimesSeenSeasonPassUpsell( f23_arg0 ) < GetNumTimesPlayerShouldSeeSeasonPassUpsell() then
		IncNumTimesPlayerHasSeenSeasonPassUpsell( f23_arg0 )
		return true
	else
		return false
	end
end

function GetNumTimesSeenCodAnywherePrompt( f24_arg0 )
	return Engine.GetPlayerDataEx( f24_arg0, CoD.StatsGroup.Common, "cod_anywhere_screen_count" )
end

function GetNumTimesPlayerShouldSeeCodAnywherePrompt()
	return 3
end

function IncNumTimesPlayerHasSeenCodAnywherePrompt( f26_arg0 )
	Engine.SetPlayerDataEx( f26_arg0, CoD.StatsGroup.Common, "cod_anywhere_screen_count", Engine.GetPlayerDataEx( f26_arg0, CoD.StatsGroup.Common, "cod_anywhere_screen_count" ) + 1 )
end

function ShouldShowCodAnywherePrompt( f27_arg0 )
	local f27_local0 = true
	if CoDAnywhere.ShouldShowLinkCreatePopup( f27_arg0, true ) == true then
		f27_local0 = false
	end
	if not f27_local0 and GetNumTimesSeenCodAnywherePrompt( f27_arg0 ) < GetNumTimesPlayerShouldSeeCodAnywherePrompt() then
		IncNumTimesPlayerHasSeenCodAnywherePrompt( f27_arg0 )
		return true
	else
		return false
	end
end

function MakeHelpButton( f28_arg0, f28_arg1, f28_arg2, f28_arg3, f28_arg4, f28_arg5, f28_arg6 )
	local f28_local0 = LUI.ButtonHelperText.helper_text_item( nil, f28_arg2, ButtonMap[f28_arg3], nil, nil, false, false, false, false, true, f28_arg6 )
	f28_local0.id = f28_arg1
	f28_local0.triggers_event = f28_arg3
	f28_local0:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = true,
		height = f28_arg4,
		bottom = -3,
		width = f28_local0.helpButtonWidth,
		right = f28_arg5
	} )
	f28_local0:animateToState( "default" )
	f28_arg0:addElement( f28_local0 )
	return f28_local0
end

f0_local0 = function ( f29_arg0, f29_arg1 )
	local f29_local0 = f29_arg1
	local f29_local1 = f29_arg1
	local f29_local2, f29_local3 = GetMaterialDimensions( f29_arg0 )
	if f29_local2 ~= f29_local3 then
		if f29_arg1 - f29_local2 < f29_arg1 - f29_local3 then
			f29_local0 = f29_arg1
			f29_local1 = f29_local0 * f29_local3 / f29_local2
		else
			f29_local0 = f29_local1 * f29_local2 / f29_local3
			f29_local1 = f29_arg1
		end
	end
	return f29_local0, f29_local1
end

function MarketingPopupBase( f30_arg0, f30_arg1, f30_arg2 )
	local self = LUI.UIElement.new()
	self.id = "popup_motd_root"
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
	if Engine.IsZombiesMode() then
		self:addElement( LUI.MenuGenerics.generic_popup_screen_overlay( {
			overlayAlpha = 0.8
		} ) )
	else
		Engine.SetUI3DWindows( 0, 0, 0, 1, 1, CoD.UI3DScaleMode.ScaleFullScreen )
		self:setBlur( true )
		self.alwaysSendMenuClose = true
		self:registerEventHandler( "menu_close", function ( element, event )
			element:setBlur( false )
		end )
	end
	local f30_local1
	if f30_arg1.title == nil or f30_arg1.title == "" then
		f30_local1 = false
	else
		f30_local1 = true
	end
	f30_arg1.hasTitle = f30_local1
	if f30_arg1.message == nil or f30_arg1.message == "" then
		f30_local1 = false
	else
		f30_local1 = true
	end
	f30_arg1.hasMessage = f30_local1
	if f30_arg1.image == nil or f30_arg1.image == "" then
		f30_local1 = false
	else
		f30_local1 = true
	end
	f30_arg1.hasImage = f30_local1
	if f30_arg2 == nil or #f30_arg2 <= 0 then
		f30_local1 = false
	else
		f30_local1 = true
	end
	f30_arg1.hasMoreScreens = f30_local1
	f30_local1 = 470
	local f30_local2 = 20
	local f30_local3 = f30_local1 + f30_local2 * 2
	local f30_local4 = 20
	local f30_local5 = f30_local4
	local f30_local6 = f30_local2
	local f30_local7 = 320
	local f30_local8 = 40
	local f30_local9 = f30_local2
	local f30_local10 = f30_local7 + 2 * f30_local4 + f30_local8
	local f30_local11 = CoD.TextSettings.TitleFontMediumLarge
	if f30_arg1.noHtml then
		f30_local11 = CoD.TextSettings.BodyFontSmall
	end
	if not f30_arg1.hasImage and f30_arg1.hasMessage then
		local f30_local12, f30_local13, f30_local14, f30_local15 = nil
		if f30_arg1.noHtml then
			f30_local12, f30_local13, f30_local14, f30_local15 = GetTextDimensions( f30_arg1.message, f30_local11.Font, f30_local11.Height, f30_local1 )
		else
			f30_local12, f30_local13, f30_local14, f30_local15 = GetHtmlDimensions( f30_arg1.message, f30_local11.Font, f30_local11.Height, f30_local1 )
		end
		f30_local10 = f30_local9 + f30_local13 + f30_local2 + f30_local8
	end
	local f30_local12 = CoD.TextSettings.TitleFontMedium
	local f30_local13 = 8
	local f30_local14 = f30_local12.Height + 2 * f30_local13
	if f30_arg1.hasTitle then
		f30_local10 = f30_local10 + f30_local14
		f30_local9 = f30_local9 + f30_local14
		f30_local5 = f30_local5 + f30_local14
	end
	if f30_arg1.hasImage then
		f30_local1 = f30_local7
		f30_local3 = f30_local4 + f30_local7 + f30_local4 + f30_local2 + f30_local1 + f30_local2
		f30_local6 = f30_local4 + f30_local7 + f30_local4 + f30_local2
	end
	local f30_local15 = LUI.UIBackgroundPanel.new()
	f30_local15.id = "popup_motd_window"
	f30_local15:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = false,
		bottomAnchor = false,
		rightAnchor = false,
		height = f30_local10,
		width = f30_local3
	} )
	f30_local15:animateToState( "default", 0 )
	self:addElement( f30_local15 )
	if f30_arg1.hasTitle then
		local f30_local16 = LUI.UIText.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = false,
			top = f30_local13,
			height = f30_local12.Height,
			font = f30_local12.Font,
			alignment = LUI.Alignment.Center,
			color = Colors.s1.text_focused
		} )
		f30_local16.id = "title_id"
		f30_local16:setText( f30_arg1.title )
		f30_local15:addElement( f30_local16 )
		f30_local15:addElement( LUI.UIImage.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = false,
			top = f30_local14 - 1,
			height = 1,
			red = 0.65,
			green = 0.65,
			blue = 0.65,
			alpha = 0.35
		} ) )
	end
	if f30_arg1.hasMessage then
		local f30_local16 = LUI.UIText.new()
		f30_local16.id = "body_id"
		f30_local16:registerAnimationState( "default", {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = f30_local6,
			width = f30_local1,
			top = f30_local9,
			height = f30_local11.Height,
			alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
			font = f30_local11.Font,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 1
		} )
		f30_local16:animateToState( "default" )
		if not f30_arg1.noHtml then
			f30_local16:setTextStyle( CoD.TextStyle.Html )
		end
		f30_local16:setText( f30_arg1.message )
		f30_local15:addElement( f30_local16 )
	end
	if f30_arg1.hasImage then
		local f30_local16 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			top = f30_local5,
			left = f30_local4,
			width = f30_local7,
			height = f30_local7
		} )
		f30_local16.id = "motd_image_holder"
		f30_local15:addElement( f30_local16 )
		if false then
			LUI.MenuBuilder.BuildAddChild( f30_local16, {
				type = "UIOwnerdraw",
				id = "motd_iotd",
				properties = {
					ownerDraw = CoD.Ownerdraw.UIIOTD
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = -17,
						right = -19,
						top = -17,
						bottom = -19
					}
				}
			} )
		else
			local f30_local17 = RegisterMaterial( f30_arg1.image )
			local f30_local18, f30_local19 = f0_local0( f30_local17, f30_local7 )
			local f30_local20 = LUI.UIImage.new( {
				topAnchor = false,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = false,
				width = f30_local18,
				height = f30_local19,
				material = f30_local17
			} )
			f30_local20.id = "motd_image"
			f30_local16:addElement( f30_local20 )
		end
		f30_local15:addElement( LUI.UIImage.new( {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			left = f30_local4 + f30_local7 + f30_local4,
			top = f30_local5,
			bottom = -f30_local8 - f30_local4,
			width = 1,
			red = 0.65,
			green = 0.65,
			blue = 0.65,
			alpha = 0.35
		} ) )
	end
	local f30_local16 = -(f30_local8 + 1)
	local f30_local21 = 1
	local f30_local17 = LUI.UIImage.new()
	f30_local17.id = "motd_bkg_div"
	f30_local17:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = f30_local16 - f30_local21,
		left = 1,
		height = f30_local21,
		right = -1,
		red = 0.65,
		green = 0.65,
		blue = 0.65,
		alpha = 0.35
	} )
	f30_local17:animateToState( "default" )
	f30_local15:addElement( f30_local17 )
	local f30_local18 = LUI.UIImage.new()
	f30_local18.id = "motd_btn_bkg"
	f30_local18:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = f30_local16,
		left = 1,
		height = f30_local8,
		right = -1,
		red = 0,
		green = 0,
		blue = 0,
		alpha = 0.35
	} )
	f30_local18:animateToState( "default" )
	f30_local15:addElement( f30_local18 )
	local f30_local19 = -f30_local2
	local f30_local20 = Engine.Localize( "@LUA_MENU_CONTINUE" )
	local f30_local22 = "button_action"
	if not CoD.UsingController() then
		f30_local22 = "button_secondary"
	end
	if f30_arg1.isZombiesPopup then
		f30_local20 = Engine.Localize( "@LUA_MENU_CLOSE" )
		f30_local22 = "button_secondary"
	end
	local f30_local23 = MakeHelpButton( f30_local15, "motd_no_button", f30_local20, f30_local22, f30_local8, f30_local19, false )
	local f30_local24 = nil
	local f30_local25 = "button_alt1"
	if f30_arg1.action == PopupActionType.BUY then
		f30_local24 = Engine.Localize( "@LUA_MENU_PURCHASE_NOW" )
	elseif f30_arg1.action == PopupActionType.REGISTRATION then
		f30_local24 = Engine.Localize( "@LUA_MENU_REGISTER_NOW" )
	elseif f30_arg1.action == PopupActionType.STORE then
		f30_local24 = Engine.Localize( "@LUA_MENU_STORE" )
	end
	if f30_arg1.isZombiesPopup then
		f30_local25 = "button_action"
		if f30_arg1.zombiesMovie ~= nil then
			local f30_local26 = Engine.Localize( "@ZOMBIES_WATCH_NOW" )
		end
		f30_local24 = f30_local26 or Engine.Localize( "@MENU_STORE_CAPS" )
	end
	if f30_local24 ~= nil then
		local f30_local27 = MakeHelpButton( f30_local15, "motd_yes_button", f30_local24, f30_local25, f30_local8, f30_local19 - f30_local23.helpButtonWidth - 8, true )
	end
	local f30_local27 = LUI.UIBindButton.new()
	f30_local27.id = f30_arg1.debug_id and f30_arg1.debug_id .. "_bind" or "crm_bind"
	local f30_local28 = function ( f32_arg0, f32_arg1 )
		Engine.PlaySound( CoD.SFX.SelectBack )
		OnPopupCancel( f32_arg0, f32_arg1, f30_arg2 )
	end
	
	f30_local27:registerEventHandler( "button_secondary", f30_local28 )
	f30_local27.handlePrimary = true
	if not f30_arg1.isZombiesPopup then
		f30_local27:registerEventHandler( "button_action", f30_local28 )
	end
	if f30_local24 ~= nil then
		f30_local27:registerEventHandler( f30_local25, function ( element, event )
			DoPopupAction( element, event, f30_arg1 )
		end )
	end
	self:addElement( f30_local27 )
	return self
end

function motd_main( f34_arg0, f34_arg1 )
	local f34_local0 = f34_arg1
	local f34_local1 = f34_arg1.popupDataQueue
	if f34_local1 and #f34_local1 > 0 then
		f34_local0 = table.remove( f34_local1, 1 )
	end
	local f34_local2 = {
		title = f34_local0.title,
		message = f34_local0.content_long,
		image = f34_local0.popup_image,
		action = f34_local0.popup_action,
		item_category = f34_local0.item_category,
		item_name = f34_local0.item_name,
		noHtml = f34_local0.noHtml,
		debug_id = f34_local0.debug_id,
		isZombiesPopup = f34_local0.isZombiesPopup,
		zombiesMovie = f34_local0.zombiesMovie
	}
	DebugPrint( "\nOpening MOTD popup:" )
	for f34_local6, f34_local7 in pairs( f34_local2 ) do
		DebugPrint( "\t[" .. f34_local6 .. "] = [" .. tostring( f34_local7 ) .. "]" )
	end
	DebugPrint( "\n" )
	return MarketingPopupBase( f34_arg0, f34_local2, f34_local1 )
end

function MarketingPopup( f35_arg0, f35_arg1 )
	return MarketingPopupBase( f35_arg0, {
		message = f35_arg1.content_long,
		image = f35_arg1.popup_image,
		action = f35_arg1.popup_action,
		item_category = f35_arg1.item_category,
		item_name = f35_arg1.item_name
	} )
end

LUI.MarketingPanel = {}
LUI.MarketingPanel.ClearViewedMessages = function ( f36_arg0 )
	for f36_local0 = 1, #f36_arg0, 1 do
		local f36_local3 = f36_arg0[f36_local0]
		local f36_local4 = ViewedChannels[f36_local3]
		if f36_local4 ~= nil then
			for f36_local8, f36_local9 in pairs( f36_local4 ) do
				Engine.MarketingClearMessageLocation( f36_local8, f36_local3 )
			end
			ViewedChannels[f36_local3] = nil
		end
	end
end

ActionType = {
	POPUP = "popup",
	STORE = "store",
	REGISTRATION = "registration"
}
function DoPanelAction( f37_arg0, f37_arg1, f37_arg2 )
	if f37_arg1.controller ~= f37_arg2 then
		Engine.PlaySound( CoD.SFX.DenySelect )
		return 
	end
	local f37_local0 = f37_arg0.panelData
	LUI.ComScore.LogMarketingClick( f37_arg2, f37_local0.msg_id, GetComScoreScreenForChannel( f37_arg0.channel ) )
	if f37_local0.action == ActionType.STORE then
		local f37_local1 = f37_local0.item_category
		local f37_local2 = f37_local0.item_name
		Sns.OpenStoreMenu( f37_arg2, "comms" )
	elseif f37_local0.action == ActionType.REGISTRATION then
		Sns.OpenCoDAnywherePopup( f37_arg2 )
	elseif f37_local0.action == ActionType.POPUP then
		LUI.FlowManager.RequestPopupMenu( self, "MarketingPopup", true, f37_arg2, false, f37_local0 )
	end
end

LUI.MarketingPanel.new = function ( f38_arg0, f38_arg1 )
	local f38_local0 = f38_arg1.exclusiveControllerIndex
	if not f38_local0 then
		f38_local0 = Engine.GetFirstActiveController()
	end
	local f38_local1 = GetMarketingData( f38_local0, f38_arg1.channel )
	f38_local1.exclusiveControllerIndex = f38_local0
	local f38_local2
	if f38_local1.image == nil or f38_local1.image == "" then
		f38_local2 = false
	else
		f38_local2 = true
	end
	f38_local1.hasImage = f38_local2
	if f38_local1.content_short == nil or f38_local1.content_short == "" then
		f38_local2 = false
	else
		f38_local2 = true
	end
	f38_local1.hasMessage = f38_local2
	f38_local2 = f38_arg1.width
	local f38_local3 = 7
	local f38_local4 = 7
	local f38_local5 = f38_local4
	local f38_local6 = f38_local3
	local f38_local7 = f38_local4
	local f38_local8 = f38_local3
	local f38_local9 = 64
	local f38_local10 = f38_local7 + f38_local9
	if f38_local1.hasImage then
		f38_local6 = f38_local8 + f38_local9 + f38_local3
	end
	local f38_local11 = f38_local2 - f38_local6 - f38_local3
	local f38_local12 = CoD.TextSettings.TitleFontTiny
	local f38_local13 = f38_local12.Height * 4
	if f38_arg1.channel == LUI.MarketingLocation.CaC or f38_arg1.channel == LUI.MarketingLocation.CaO then
		f38_local13 = f38_local12.Height * 6
	end
	local f38_local14 = math.max( f38_local5 + f38_local13, f38_local10 ) + f38_local4
	local self = nil
	local f38_local16 = {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = 0,
		height = f38_local14,
		width = f38_local2
	}
	if f38_local1.action == nil then
		self = LUI.UIElement.new()
		self:registerAnimationState( "default", f38_local16 )
		self:animateToState( "default" )
	else
		self = LUI.UIButton.new()
		self:makeFocusable()
		self:registerAnimationState( "default", f38_local16 )
		self:animateToState( "default" )
		self:registerEventHandler( "button_action", function ( element, event )
			DoPanelAction( element, event, f38_local0 )
		end )
		local f38_local17 = LUI.UIBackgroundPanel.new( nil, {
			borderAlpha = 0.45
		} )
		f38_local17.id = "panel_bkg"
		f38_local17:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			left = 0,
			bottom = 0,
			right = 0
		} )
		f38_local17:animateToState( "default" )
		self:addElement( f38_local17 )
		local f38_local18 = LUI.UIImage.new()
		f38_local18.id = "panel_bkg_color"
		f38_local18:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			left = 0,
			bottom = 0,
			right = 0,
			red = 1,
			green = 1,
			blue = 1,
			alpha = 0
		} )
		f38_local18:registerAnimationState( "focused", {
			alpha = 0.15
		} )
		f38_local18:animateToState( "default" )
		f38_local18:registerEventHandler( "button_over", MBh.AnimateToState( "focused" ) )
		f38_local18:registerEventHandler( "button_up", MBh.AnimateToState( "default" ) )
		self:addElement( f38_local18 )
	end
	self.panelData = f38_local1
	self.id = "marketing_panel_id"
	self.panelHeight = f38_local14
	self.channel = f38_arg1.channel
	if f38_local1.hasImage then
		local f38_local17 = LUI.UIElement.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			top = f38_local7,
			left = f38_local8,
			width = f38_local9,
			height = f38_local9
		} )
		f38_local17.id = "panel_icon_holder"
		self:addElement( f38_local17 )
		local f38_local18 = RegisterMaterial( f38_local1.image )
		local f38_local19, f38_local20 = f0_local0( f38_local18, f38_local9 )
		local f38_local21 = LUI.UIImage.new( {
			topAnchor = false,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = false,
			width = f38_local19,
			height = f38_local20,
			material = f38_local18
		} )
		f38_local21.id = "panel_icon"
		f38_local17:addElement( f38_local21 )
	end
	if f38_local1.hasMessage then
		local f38_local17 = LUI.UIText.new()
		f38_local17.id = "body_id"
		f38_local17:registerAnimationState( "default", {
			leftAnchor = true,
			rightAnchor = false,
			topAnchor = true,
			bottomAnchor = false,
			left = f38_local6,
			top = f38_local5,
			width = f38_local11,
			height = f38_local12.Height,
			alignment = LUI.Alignment.Left,
			font = f38_local12.Font,
			color = Colors.s1.text_unfocused,
			alpha = 1
		} )
		f38_local17:animateToState( "default" )
		self:addElement( f38_local17 )
		f38_local17:setTextStyle( CoD.TextStyle.Html )
		f38_local17:setText( f38_local1.content_short )
	end
	if f38_local1.action ~= nil then
		local f38_local17 = LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" )
		f38_local17.id = "border_highlight"
		self:addElement( f38_local17 )
	end
	return self
end

LUI.MenuBuilder.registerPopupType( "motd_main", motd_main )
LUI.MenuBuilder.registerPopupType( "MarketingPopup", MarketingPopup )
LUI.MenuBuilder.registerType( "marketing_panel", LUI.MarketingPanel.new )
LockTable( _M )
