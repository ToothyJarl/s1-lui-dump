local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function InputTagComplete( f1_arg0, f1_arg1 )
	if f1_arg1.text then
		Engine.SetAndEnableCustomClanTag( f1_arg1.controller, f1_arg1.text )
		RefreshTag( f1_arg0, f1_arg1 )
	end
end

function RefreshTag( f2_arg0, f2_arg1 )
	f2_arg0:dispatchEventToRoot( {
		name = "update_playercard",
		clantag = Engine.GetFormattedTag( f2_arg1.controller ),
		immediate = true
	} )
end

function IsCustomTagDisabled( f3_arg0 )
	local f3_local0 = Engine.IsXbox360()
	if not f3_local0 then
		f3_local0 = Engine.IsXB3()
	end
	return f3_local0 and not Engine.IsUserSignedInToLive( f3_arg0 )
end

function OnCustomTag( f4_arg0, f4_arg1 )
	Engine.OpenScreenKeyboard( f4_arg1.controller, Engine.Localize( "@LUA_MENU_CUSTOM_CLAN_TAG" ), Engine.GetCustomClanTag( f4_arg1.controller ) or "", 4, true, true )
end

function OnUseEliteTag( f5_arg0, f5_arg1 )
	Engine.SetProfileDataUseEliteClanTag( f5_arg1.controller, true )
	RefreshTag( f5_arg0, f5_arg1 )
end

function OnClearTag( f6_arg0, f6_arg1 )
	Engine.ClearCustomClanTag( f6_arg1.controller )
	Engine.SetProfileDataUseEliteClanTag( f6_arg1.controller, false )
	RefreshTag( f6_arg0, f6_arg1 )
end

function AddPlayerCard( f7_arg0, f7_arg1 )
	local f7_local0 = {
		gamertag = Engine.GetUsernameByController( f7_arg1 ),
		clantag = Engine.GetFormattedTag( f7_arg1 ),
		background = Cao.GetCallingCard( f7_arg1 ),
		xuid = Engine.GetXUIDByController( f7_arg1 ),
		controller = f7_arg1
	}
	local f7_local1 = LUI.Playercard.Layouts.Normal.width
	local f7_local2 = LUI.Playercard.Layouts.Normal.height
	f7_arg0:addElement( LUI.Playercard.new( CoD.CreateState( -f7_local1 / 2, -f7_local2 / 2, f7_local1 / 2, f7_local2 / 2, CoD.AnchorTypes.None ), f7_local0 ) )
	f7_arg0:registerEventHandler( "text_input_complete", InputTagComplete )
end

function OnEquipCallingcard( f8_arg0, f8_arg1 )
	Cao.SetCallingCard( f8_arg0, f8_arg1 or 0 )
	Engine.Exec( "uploadstats" )
end

function OnEmblemsAction( f9_arg0, f9_arg1 )
	if Engine.IsAnyUserUGCRestricted() then
		LUI.FlowManager.RequestPopupMenu( f9_arg0, "user_generated_content_restriction_popup", true, f9_arg1.controller )
	else
		LUI.FlowManager.RequestAddMenu( f9_arg0, "EmblemsMenu", true, f9_arg1.controller )
	end
end

function TagEditMenu( f10_arg0, f10_arg1 )
	local f10_local0 = f10_arg1.exclusiveController
	Engine.ExecNow( "banCheck " .. CoD.AntiCheat.Ban.FEATURE_BAN_CLAN_TAGS, f10_local0 )
	local f10_local1 = LUI.MenuTemplate.new( f10_arg0, {
		menu_title = "@LUA_MENU_CHOOSE_CLAN_TAG"
	} )
	f10_local1:AddButton( "LUA_MENU_CUSTOM_CLAN_TAG", OnCustomTag, function ()
		return IsCustomTagDisabled( f10_local0 )
	end )
	if Clan.IsEnabled() then
		f10_local1:AddButton( Engine.Localize( "@LUA_MENU_USE_TAG_FROM_ELITE_CLAN" ), OnUseEliteTag, function ()
			return not Clan.AlreadyMember( f10_local0 )
		end )
	end
	f10_local1:AddButton( "LUA_MENU_CLEAR_YOUR_CLAN_TAG", OnClearTag, function ()
		return IsCustomTagDisabled( f10_local0 )
	end )
	AddPlayerCard( f10_local1, f10_local0 )
	f10_local1:AddBackButton( function ( f14_arg0, f14_arg1 )
		Engine.Exec( "uploadstats" )
		Engine.ExecNow( "upload_playercard", f14_arg1.controller )
		LUI.FlowManager.RequestLeaveMenu( f14_arg0 )
	end )
	return f10_local1
end

function PlayercardMenu( f15_arg0, f15_arg1 )
	if not f15_arg1 then
		f15_arg1 = {}
	end
	local f15_local0 = f15_arg1.exclusiveController
	local f15_local1 = LUI.MenuTemplate.new( f15_arg0, {
		menu_title = "@LUA_MENU_PLAYERCARD_CAPS"
	} )
	if f15_arg1.equipCardIndex then
		OnEquipCallingcard( f15_local0, f15_arg1.equipCardIndex )
		f15_arg1.equipCardIndex = nil
	end
	if Engine.EmblemsEnabled() and Engine.SplitscreenPlayerCount() < 2 then
		local f15_local2 = f15_local1:AddButton( "MENU_PLAYERCARD_ICONS", OnEmblemsAction, function ()
			local f16_local0
			if not Engine.IsAnyUserUGCRestricted() then
				f16_local0 = not Engine.IsDownloadOfAllEmblemsFinished( f15_local0 )
			else
				f16_local0 = false
			end
			return f16_local0
		end, nil, nil, {
			canShowLoadingIcon = true
		} )
		f15_local2:setDisabledRefreshRate( 500 )
	end
	f15_local1:AddButton( "MENU_CALLING_CARD", "CallingcardMenu" )
	if not Engine.IsAnyUserUGCRestricted() and Engine.IsConsoleGame() then
		f15_local1:AddButton( "LUA_MP_FRONTEND_TAG", "TagEditMenu" )
	end
	AddPlayerCard( f15_local1, f15_local0 )
	f15_local1:AddBackButton()
	return f15_local1
end

LUI.MenuBuilder.registerType( "TagEditMenu", TagEditMenu )
LUI.MenuBuilder.registerType( "PlayercardMenu", PlayercardMenu )
LockTable( _M )
