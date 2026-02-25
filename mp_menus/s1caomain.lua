local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function GenderButtonOnFocus( f1_arg0 )
	Cao.VLobbyPreviewCostume( Cac.GetSelectedControllerIndex(), Cao.GetActiveOutfitIndex(), nil, nil )
end

function OutfitButtonRefreshActive( f2_arg0, f2_arg1 )
	local f2_local0 = "hidden"
	local f2_local1 = false
	local f2_local2 = f2_arg0.outfitData
	if f2_local2.outfitIndex == f2_arg1 then
		f2_local0 = "default"
		f2_arg0.sideText:setText( "" )
		f2_local1 = true
	end
	f2_local2.isActive = f2_local1
	f2_arg0.subTextField:animateToState( f2_local0 )
end

function OutfitButtonOnFocus( f3_arg0 )
	local f3_local0 = f3_arg0.outfitData
	local f3_local1 = ""
	if f3_local0.isLocked then
		f3_local1 = Engine.Localize( "@PERKS_UNLOCKED_AT_LV" .. f3_local0.rankReq + 1 )
	elseif not f3_local0.isActive then
		local f3_local2 = Engine.IsConsoleGame()
		if not f3_local2 then
			f3_local2 = Engine.IsGamepadEnabled()
		end
		local f3_local3
		if f3_local2 then
			f3_local3 = Engine.Localize( ButtonMap.button_alt1.string )
			if not f3_local3 then
			
			else
				f3_local1 = Engine.Localize( "@LUA_MENU_MAKE_DEFAULT" ) .. " " .. f3_local3
			end
		end
		f3_local3 = Engine.Localize( ButtonMap.button_alt1.keyboard_string )
	end
	f3_arg0.sideText:setText( f3_local1 )
	f3_arg0:dispatchEventToRoot( {
		name = "preview_outfit",
		outfitData = f3_local0
	} )
end

function OutfitButtonOnUnfocus( f4_arg0 )
	f4_arg0.sideText:setText( "" )
end

function OutfitButtonOnMakeDefault( f5_arg0 )
	if not f5_arg0:isInFocus() then
		return 
	else
		f5_arg0:dispatchEventToRoot( {
			name = "change_default",
			outfitData = f5_arg0.outfitData
		} )
	end
end

function OutfitButtonSetData( f6_arg0, f6_arg1, f6_arg2 )
	f6_arg0.outfitData = {
		outfitIndex = f6_arg1,
		isActive = false,
		isLocked = false,
		rankReq = f6_arg2
	}
end

function CaoMenuOnGenderSelect( f7_arg0, f7_arg1 )
	LUI.FlowManager.RequestAddMenu( f7_arg0, "CaoEdit", true, Cac.GetSelectedControllerIndex(), false, {
		menuIndex = CaoMenu.MenuIndex.Head,
		isMale = f7_arg1
	} )
end

function CaoMenuOnOutfitSelect( f8_arg0, f8_arg1 )
	LUI.FlowManager.RequestAddMenu( f8_arg0, "CaoSlot", true, Cac.GetSelectedControllerIndex(), false, {
		slot = f8_arg1
	} )
end

function CaoMenuOnBack( f9_arg0, f9_arg1 )
	Cac.NotifyVirtualLobby( "cao", -1 )
	Engine.Exec( "uploadstats" )
	Engine.ExecNow( "upload_playercard", f9_arg1 )
	Engine.SetDvarBool( "virtualLobbyInCao", false )
	LUI.FlowManager.RequestLeaveMenu( f9_arg0 )
end

function CaoMenuChangeDefault( f10_arg0, f10_arg1 )
	local f10_local0 = f10_arg1.outfitIndex
	Cao.SetActiveOutfitIndex( f10_local0 )
	CaoMenuRefreshActive( f10_arg0, f10_local0 )
end

function CaoMenuRefreshActive( f11_arg0, f11_arg1 )
	f11_arg0:dispatchEventToChildren( {
		name = "refresh_active",
		activeIndex = f11_arg1
	} )
end

function CaoMenuPreviewOutfit( f12_arg0, f12_arg1 )
	Cao.VLobbyPreviewCostume( Cac.GetSelectedControllerIndex(), f12_arg1.outfitIndex, nil, nil )
end

function AddOutfitButtonElements( f13_arg0 )
	f13_arg0:registerEventHandler( "refresh_active", function ( element, event )
		OutfitButtonRefreshActive( element, event.activeIndex )
	end )
	f13_arg0:registerEventHandler( "button_over", OutfitButtonOnFocus )
	f13_arg0:registerEventHandler( "button_up", OutfitButtonOnUnfocus )
	local self = LUI.UIBindButton.new()
	self:registerEventHandler( "button_alt1", function ( element, event )
		OutfitButtonOnMakeDefault( f13_arg0 )
	end )
	f13_arg0:addElement( self )
	f13_arg0:registerEventHandler( "button_alt1", OutfitButtonOnMakeDefault )
	local f13_local1 = CoD.TextSettings.TitleFontSmall
	local f13_local2 = LUI.UIText.new()
	f13_local2:registerAnimationState( "default", {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = 6,
		right = 300,
		top = 7,
		height = f13_local1.Height,
		alignment = LUI.Alignment.Left,
		font = f13_local1.Font,
		color = Colors.s1.text_unfocused,
		alpha = 1
	} )
	f13_local2:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f13_local2:animateToState( "default" )
	f13_arg0.sideText = f13_local2
	f13_arg0:addElement( f13_local2 )
end

function AddGenderButton( f16_arg0, f16_arg1 )
	local f16_local0 = "@LUA_MENU_FEMALE"
	if f16_arg1 then
		f16_local0 = "@LUA_MENU_MALE"
	end
	local f16_local1 = f16_arg0:AddButton( f16_local0, function ( f17_arg0, f17_arg1 )
		CaoMenuOnGenderSelect( f16_arg0, f16_arg1 )
	end )
	f16_local1:registerEventHandler( "button_over", GenderButtonOnFocus )
end

function CaoMenuDef( f18_arg0, f18_arg1 )
	local f18_local0 = f18_arg1.exclusiveController
	if not f18_local0 then
		f18_local0 = Engine.GetFirstActiveController()
	end
	Cac.SetVirtualLobbyLoadout( f18_local0 )
	Cac.NotifyVirtualLobby( "cao", f18_local0 )
	Cao.SendCostumesToVLobby()
	local f18_local1 = LUI.MenuTemplate.new( f18_arg0, {
		menu_title = "@LUA_MENU_CUSTOMIZATION_CAPS"
	} )
	f18_local1:registerEventHandler( "change_default", function ( element, event )
		CaoMenuChangeDefault( element, event.outfitData )
	end )
	f18_local1:registerEventHandler( "preview_outfit", function ( element, event )
		CaoMenuPreviewOutfit( element, event.outfitData )
	end )
	f18_local1:AddHeader( "@LUA_MENU_CUSTOMIZATION_FIELD_GENDER_CAPS" )
	AddGenderButton( f18_local1, true )
	AddGenderButton( f18_local1, false )
	f18_local1:AddSpacing( 32 )
	f18_local1:AddHeader( "@LUA_MENU_OUTFITS_CAPS" )
	local f18_local2 = "(" .. Engine.Localize( "@LUA_MENU_DEFAULT" ) .. ")"
	for self = 0, CollectionTable.MaxCollections - 1, 1 do
		local f18_local6 = self
		local f18_local7 = Cao.GetCollectionName( f18_local6 )
		if f18_local7 == "" then
			break
		end
		local f18_local8 = f18_local1:AddButtonWithSubText( f18_local7, function ( f21_arg0, f21_arg1 )
			CaoMenuOnOutfitSelect( f18_local1, f18_local6 )
		end, nil, f18_local2 )
		AddOutfitButtonElements( f18_local8 )
		OutfitButtonSetData( f18_local8, f18_local6, 0 )
	end
	if not (not AAR or not AAR.HasPlayedAMatch) or Engine.GetDvarBool( "marketing_autorefresh" ) then
		f18_local1:AddMarketingPanel( LUI.MarketingLocation.CaO, f18_arg1.exclusiveController, nil, CoD.DesignGridHelper( 5, 1 ) )
	end
	if Engine.GetOnlineGame() and not Engine.InLobby() then
		f18_local1:AddSpacing( 32 )
		local self = f18_local1:AddStoreButton( nil, nil, true )
		if self then
			self:setDisabledRefreshRate( 500 )
		end
	end
	f18_local1:AddBackButton( function ( f22_arg0, f22_arg1 )
		CaoMenuOnBack( f18_local1, f22_arg1.controller )
	end )
	f18_local1:registerEventHandler( "menu_close", Cac.PlayerJoinedEvent )
	f18_local1:registerEventHandler( "refresh_background", PersistentBackground.StackFunc( nil, 500 ) )
	self = LUI.UITimer.new( 500, "refresh_background", nil, true )
	self.id = "RefreshTimer"
	f18_local1:addElement( self )
	CaoMenuRefreshActive( f18_local1, Cao.GetActiveOutfitIndex() )
	Engine.SetDvarBool( "virtualLobbyInCao", true )
	return f18_local1
end

LUI.MenuBuilder.registerType( "CaoMenu", CaoMenuDef )
VLobby.InitMenuMode( "CaoMenu", VirtualLobbyModes.LUI_MODE_CAO )
LUI.FlowManager.RegisterStackResumeBehaviour( "CaoMenu", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
