local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
TextFieldTypes = {
	ClanName = 0,
	ClanTag = 1,
	ClanMotto = 2
}
function SetFocusToMainButtonList( f1_arg0 )
	local f1_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f1_arg0 )
	f1_local0.detailPane.m_inputDisabled = false
	f1_local0.bgSelect.m_inputDisabled = true
	f1_local0.inSubMenu = false
	f1_local0.detailPane:processEvent( {
		name = "lose_focus"
	} )
	f1_local0.buttonList:processEvent( {
		name = "gain_focus"
	} )
	f1_arg0:dispatchEventToRoot( {
		name = "show_details_pane"
	} )
end

function SelectBackground( f2_arg0, f2_arg1 )
	SetFocusToMainButtonList( f2_arg0 )
	local f2_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f2_arg0 )
	if f2_arg1 ~= f2_local0.editFields.BackgroundID.value then
		f2_local0.editFields.BackgroundID.value = f2_arg1
		f2_local0.editFields.BackgroundID.changed = true
		f2_local0.clanCard:processEvent( {
			name = "update_clan_card",
			clan_background = GetClanBackgroundMaterialName( f2_arg1 )
		} )
	end
end

function EditTextField( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5 )
	local f3_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f3_arg0 )
	f3_local0.textEditType = f3_arg4
	Engine.OpenScreenKeyboard( f3_arg1, f3_arg2, f3_arg3, f3_arg5, true, true )
end

function OnCreate( f4_arg0, f4_arg1 )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f4_arg0 )
	local f4_local1 = f4_arg1.controller or f4_local0.exclusiveController
	local f4_local2 = nil
	local f4_local3 = 0
	f4_local2 = Clan.GetClanInfo( f4_local1 )
	f4_local2.localEmblemStore = f4_local1
	f4_local3 = Clan.GetBackground( f4_local1 )
	f4_local2.name = "update_clan_card"
	f4_local2.clan_background = GetClanBackgroundMaterialName( f4_local3 )
	if f4_local2.tag == "" or f4_local2.tag == nil then
		f4_local2.tag = Engine.Localize( "CLANS_NO_CLAN_TAG" )
	end
	if f4_local2.motto == "" or f4_local2.motto == nil then
		f4_local2.motto = Engine.Localize( "CLANS_NO_CLAN_MOTTO" )
	end
	f4_arg0:processEvent( f4_local2 )
	f4_local2.name = "update_clan_details"
	f4_arg0:processEvent( f4_local2 )
end

function OnBackAction( f5_arg0, f5_arg1 )
	local f5_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f5_arg0 )
	if f5_local0.inSubMenu then
		SetFocusToMainButtonList( f5_arg0 )
	else
		local f5_local1 = f5_local0.editFields.Name.changed and f5_local0.editFields.Name.value or nil
		local f5_local2 = f5_local0.editFields.Tag.changed and f5_local0.editFields.Tag.value or nil
		local f5_local3 = f5_local0.editFields.Motto.changed and f5_local0.editFields.Motto.value or nil
		local f5_local4 = f5_local0.editFields.BackgroundID.changed and f5_local0.editFields.BackgroundID.value or nil
		if f5_local1 or f5_local2 or f5_local3 or f5_local4 then
			LUI.FlowManager.RequestPopupMenu( f5_arg0, "popup_save_clan_changes", true, f5_arg1.controller, false, {
				callback_params = {
					newName = f5_local1,
					newTag = f5_local2,
					newMotto = f5_local3,
					newBackground = f5_local4
				}
			} )
		else
			LUI.FlowManager.RequestLeaveMenu( f5_arg0 )
		end
	end
end

function OnDetailsAction( f6_arg0, f6_arg1 )
	local f6_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f6_arg0 )
	f6_local0.detailPane.m_inputDisabled = false
	f6_local0.bgSelect.m_inputDisabled = true
	f6_local0.inSubMenu = true
	local f6_local1 = f6_arg0:getParent()
	f6_local1:processEvent( {
		name = "lose_focus"
	} )
	f6_local0.detailPane:processEvent( {
		name = "gain_focus"
	} )
	f6_arg0:dispatchEventToRoot( {
		name = "show_details_pane"
	} )
end

function OnBackgroundsAction( f7_arg0, f7_arg1 )
	local f7_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f7_arg0 )
	f7_local0.detailPane.m_inputDisabled = true
	f7_local0.bgSelect.m_inputDisabled = false
	f7_local0.inSubMenu = true
	f7_arg0:processEvent( {
		name = "lose_focus"
	} )
	f7_local0.bgSelect:processEvent( {
		name = "gain_focus"
	} )
	f7_arg0:dispatchEventToRoot( {
		name = "show_bg_selector"
	} )
end

function OnRosterAction( f8_arg0, f8_arg1 )
	if Engine.IsNetworkConnected() and Engine.IsUserSignedInToLive( f8_arg1.controller ) then
		LUI.FlowManager.RequestAddMenu( f8_arg0, "FriendsMenu", true, f8_arg1.controller, false, {
			isClanRoster = true
		} )
	end
end

function OnInvitesAction( f9_arg0, f9_arg1 )
	if Clan.CanAcceptInvites( f9_arg1.controller ) == false then
		LUI.FlowManager.RequestPopupMenu( f9_arg0, "user_generated_content_restriction_popup", true, f9_arg1.controller )
	else
		LUI.FlowManager.RequestAddMenu( f9_arg0, "ClanInvitesMenu", true, f9_arg1.controller )
	end
end

function OnInputComplete( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f10_arg0 )
	local f10_local1 = false
	if f10_arg1.text then
		if Engine.PopupErrorOnBlockedClanTag( f10_arg1.controller, f10_arg1.text ) then
			f10_local0.textEditType = nil
			return 
		end
		local f10_local2 = {
			name = "update_detail_text_fields"
		}
		local f10_local3 = {
			name = "update_clan_card"
		}
		if f10_local0.textEditType == TextFieldTypes.ClanName and f10_arg1.text ~= f10_local0.editFields.Name.value then
			f10_local2.newName = f10_arg1.text
			f10_local3.clanName = f10_arg1.text
			f10_local0.editFields.Name.value = f10_arg1.text
			f10_local0.editFields.Name.changed = true
			f10_local1 = true
		elseif f10_local0.textEditType == TextFieldTypes.ClanTag and f10_arg1.text ~= f10_local0.editFields.Tag.value then
			f10_local2.newTag = f10_arg1.text
			f10_local3.tag = f10_arg1.text
			f10_local0.editFields.Tag.value = f10_arg1.text
			f10_local0.editFields.Tag.changed = true
			f10_local1 = true
		elseif f10_local0.textEditType == TextFieldTypes.ClanMotto and f10_arg1.text ~= f10_local0.editFields.Motto.value then
			f10_local2.newMotto = f10_arg1.text
			f10_local3.motto = f10_arg1.text
			f10_local0.editFields.Motto.value = f10_arg1.text
			f10_local0.editFields.Motto.changed = true
			f10_local1 = true
		end
		if f10_local1 then
			f10_local0.detailPane:processEvent( f10_local2 )
			f10_local0.clanCard:processEvent( f10_local3 )
		end
	end
	f10_local0.textEditType = nil
end

function BackgroundButton( f11_arg0, f11_arg1, f11_arg2, f11_arg3, f11_arg4 )
	local self = LUI.UIButton.new( CoD.CreateState( 0, 0, f11_arg2, f11_arg3, CoD.AnchorTypes.TopLeft ) )
	self.id = f11_arg0
	self:makeFocusable()
	local f11_local1 = CoD.CreateState( 1, 1, -1, 1, CoD.AnchorTypes.All )
	f11_local1.material = RegisterMaterial( f11_arg1 )
	local f11_local2 = LUI.UIImage.new( f11_local1 )
	f11_local2.id = "challenge_image"
	f11_local2:registerAnimationState( "locked", {
		alpha = 0.25
	} )
	if f11_arg4 then
		f11_local2:animateToState( "locked" )
	end
	self:addElement( f11_local2 )
	local f11_local3 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		left = -f11_arg3 / 4,
		width = f11_arg3 / 2,
		top = -f11_arg3 / 4,
		height = f11_arg3 / 2,
		material = RegisterMaterial( "s1_icon_locked_full" ),
		alpha = 0
	} )
	f11_local3:registerAnimationState( "locked", {
		alpha = 1
	} )
	if f11_arg4 then
		f11_local3:animateToState( "locked" )
	end
	self:addElement( f11_local3 )
	f11_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f11_local1.borderThickness = 1
	f11_local1.color = Colors.white
	f11_local1.depth = CoD.Depths.Default
	f11_local1.alpha = 0.6
	local f11_local4 = LUI.UIBorder.new( f11_local1 )
	f11_local4.id = "challenge_border"
	f11_local4:registerAnimationState( "focused", {
		alpha = 0.9,
		borderThickness = 3,
		color = Colors.s1.text_focused
	} )
	f11_local4:registerEventHandler( "button_over", function ( element, event )
		element:animateToState( "focused", 0 )
	end )
	f11_local4:registerEventHandler( "button_up", function ( element, event )
		element:animateToState( "default", 0 )
	end )
	self:addElement( f11_local4 )
	return self
end

function CreateBackgroundSelector( f14_arg0 )
	local f14_local0 = CoD.TextSettings.TitleFontSmall
	local f14_local1 = 400
	local f14_local2 = 72
	local f14_local3 = 5
	local f14_local4 = CoD.CreateState( 300, 60, 1100, 460, CoD.AnchorTypes.TopLeft )
	f14_local4.alpha = 0
	local self = LUI.UIElement.new( f14_local4 )
	self.id = id
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:registerEventHandler( "show_bg_selector", MBh.AnimateToState( "visible", 0 ) )
	self:registerEventHandler( "show_details_pane", MBh.AnimateToState( "default", 0 ) )
	local f14_local6 = 5
	local f14_local7 = LUI.UIGrid.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ), {
		id = "Callingcard_grid",
		elementsPerRow = 2,
		hSpacing = 5,
		vSpacing = f14_local6,
		rowHeight = f14_local2,
		hAlign = LUI.Alignment.Left,
		vAlign = LUI.Alignment.Top
	} )
	f14_local7.id = "clan_background_selector_id"
	f14_local7:makeFocusable()
	self:addElement( f14_local7 )
	local f14_local8 = 0
	while Engine.TableLookupByRow( ClanBackgroundTable.File, f14_local8, ClanBackgroundTable.Cols.Index ) ~= "" do
		local f14_local9 = not Clan.IsEntitlementUnlocked( f14_arg0, Engine.TableLookupByRow( ClanBackgroundTable.File, f14_local8, ClanBackgroundTable.Cols.Entitlement ) )
		local f14_local10 = BackgroundButton( "button_" .. f14_local8, Engine.TableLookupByRow( ClanBackgroundTable.File, f14_local8, ClanBackgroundTable.Cols.Image ), f14_local1, f14_local2, f14_local9 )
		f14_local10.bgIndex = f14_local8
		f14_local10:registerEventHandler( "button_action", function ( element, event )
			if f14_local9 then
				Engine.PlaySound( CoD.SFX.Error )
			else
				SelectBackground( element, element.bgIndex )
			end
		end )
		f14_local10:registerEventHandler( "button_over", function ( element, event )
			element:dispatchEventToRoot( {
				name = "show_unlock_description",
				show = f14_local9
			} )
		end )
		f14_local7:addElement( f14_local10 )
		f14_local8 = f14_local8 + 1
	end
	local f14_local11 = 4
	local f14_local9 = nil
	if not Engine.IsConsoleGame() then
		local f14_local12 = 10
		f14_local9 = LUI.UIVerticalScrollbar.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = true,
			left = 13,
			width = f14_local12,
			height = f14_local11 * f14_local2 + f14_local6 * (f14_local11 - 1)
		}, f14_local7.vlist, f14_local12 )
		self:addElement( f14_local9 )
	end
	ListPaging.InitGrid( f14_local7, f14_local11, 40, false, false, false, f14_local9 )
	f14_local4 = CoD.CreateState( 0, -f14_local3 - f14_local0.Height, 0, -f14_local3, CoD.AnchorTypes.BottomLeftRight )
	f14_local4.font = f14_local0.Font
	f14_local4.color = Colors.white
	f14_local4.alignment = LUI.Alignment.Center
	f14_local4.alpha = 0
	local f14_local12 = LUI.UIText.new( f14_local4 )
	f14_local12.id = "descText"
	f14_local12:registerAnimationState( "shown", {
		alpha = 1
	} )
	f14_local12:setText( Engine.Localize( "CLANS_UNLOCKED_VIA_CLAN_PROGRESSION" ) )
	f14_local12:registerEventHandler( "show_unlock_description", function ( element, event )
		if event.show then
			element:animateToState( "shown" )
		else
			element:animateToState( "default" )
		end
	end )
	self:addElement( f14_local12 )
	return self
end

function TagColorElement( f18_arg0, f18_arg1, f18_arg2 )
	local self = LUI.UIElement.new( CoD.CreateState( f18_arg1, f18_arg0, -f18_arg2, f18_arg0 + 95, CoD.AnchorTypes.TopLeftRight ) )
	self.id = "clan_tag_color_info"
	local f18_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f18_local1.alpha = 0.15
	local f18_local2 = LUI.UIBackgroundPanel.new( f18_local1 )
	f18_local2.id = "clan_tag_color_bg"
	self:addElement( f18_local2 )
	f18_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f18_local1.spacing = 2
	local f18_local3 = LUI.UIVerticalList.new( f18_local1 )
	f18_local3.id = "color_info_list"
	self:addElement( f18_local3 )
	local f18_local4 = 40
	local f18_local5 = 120
	local f18_local6 = 30
	local f18_local7 = CoD.TextSettings.TitleFontSmall
	local f18_local8 = {
		{
			level = 1,
			unlockColor = Colors.white,
			desc = Engine.Localize( "MENU_CLAN_TAG" )
		},
		{
			level = 11,
			unlockColor = Colors.yellow,
			desc = Engine.Localize( "CLANS_GOLD_TAG" )
		},
		{
			level = Engine.ToUpperCase( Engine.Localize( "LUA_MENU_MAX" ) ),
			unlockColor = Colors.red,
			desc = Engine.Localize( "CLANS_RED_TAG" )
		}
	}
	for f18_local9 = 1, #f18_local8, 1 do
		local f18_local12 = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, f18_local6, CoD.AnchorTypes.TopLeftRight ) )
		f18_local12.id = "color_row_" .. f18_local9
		f18_local3:addElement( f18_local12 )
		f18_local1 = CoD.CreateState( 0, -f18_local7.Height / 2, f18_local4, f18_local7.Height / 2, CoD.AnchorTypes.Left )
		f18_local1.font = f18_local7.Font
		f18_local1.color = Colors.white
		f18_local1.alignment = LUI.Alignment.Center
		local f18_local13 = LUI.UIText.new( f18_local1 )
		f18_local13.id = "level_text_id"
		f18_local13:setText( f18_local8[f18_local9].level )
		f18_local12:addElement( f18_local13 )
		f18_local1 = CoD.CreateState( f18_local4, -f18_local7.Height / 2, f18_local5, f18_local7.Height / 2, CoD.AnchorTypes.Left )
		f18_local1.font = f18_local7.Font
		f18_local1.color = f18_local8[f18_local9].unlockColor
		f18_local1.alignment = LUI.Alignment.Center
		local f18_local14 = LUI.UIText.new( f18_local1 )
		f18_local14.id = "color_text_id"
		f18_local14:setText( "ABCD" )
		f18_local12:addElement( f18_local14 )
		f18_local1 = CoD.CreateState( f18_local5, -f18_local7.Height / 2, 0, f18_local7.Height / 2, CoD.AnchorTypes.LeftRight )
		f18_local1.font = f18_local7.Font
		f18_local1.color = Colors.white
		f18_local1.alignment = LUI.Alignment.Center
		local f18_local15 = LUI.UIText.new( f18_local1 )
		f18_local15.id = "desc_text_id"
		f18_local15:setText( f18_local8[f18_local9].desc )
		f18_local12:addElement( f18_local15 )
	end
	return self
end

function ClanDetailWidget( f19_arg0, f19_arg1, f19_arg2, f19_arg3, f19_arg4, f19_arg5 )
	local f19_local0 = 50
	local f19_local1 = CoD.TextSettings.TitleFontMedium
	local f19_local2 = CoD.TextSettings.TitleFontSmall
	local f19_local3 = CoD.TextSettings.TitleFontSmall
	local self = LUI.UIElement.new( CoD.CreateState( f19_arg4, f19_arg3, -f19_arg4, f19_arg3 + f19_local0, CoD.AnchorTypes.TopLeftRight ) )
	self.id = f19_arg0
	local f19_local5 = CoD.CreateState( 0, 0, f19_arg5, f19_local1.Height, CoD.AnchorTypes.TopLeft )
	f19_local5.font = f19_local1.Font
	f19_local5.color = Colors.white
	local f19_local6 = LUI.UIText.new( f19_local5 )
	f19_local6.id = "detail_title_id"
	f19_local6:setText( f19_arg1 )
	self:addElement( f19_local6 )
	f19_local5 = CoD.CreateState( 0, -f19_local2.Height, f19_arg5, 0, CoD.AnchorTypes.BottomLeft )
	f19_local5.font = f19_local2.Font
	f19_local5.color = Colors.white
	local f19_local7 = LUI.UIText.new( f19_local5 )
	f19_local7.id = "detail_desc_id"
	f19_local7:setText( f19_arg2 )
	self:addElement( f19_local7 )
	local f19_local8 = LUI.UIButton.new( CoD.CreateState( f19_arg5, 0, 0, 0, CoD.AnchorTypes.All ) )
	f19_local8:makeFocusable()
	f19_local8.id = "detail_value_button_id"
	self:addElement( f19_local8 )
	f19_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f19_local5.borderThickness = 1
	f19_local5.color = Colors.white
	f19_local5.alpha = 0.15
	local f19_local9 = LUI.UIBorder.new( f19_local5 )
	f19_local9:registerAnimationState( "focused", {
		color = Colors.s1.text_focused,
		borderThickness = 2,
		alpha = 0.8
	} )
	f19_local9:registerEventHandler( "button_over", function ( element, event )
		element:animateToState( "focused" )
	end )
	f19_local9:registerEventHandler( "button_up", function ( element, event )
		element:animateToState( "default" )
	end )
	f19_local9.id = "detail_value_box_id"
	f19_local8:addElement( f19_local9 )
	f19_local5 = CoD.CreateState( 0, -f19_local3.Height / 2, 0, f19_local3.Height / 2, CoD.AnchorTypes.LeftRight )
	f19_local5.font = f19_local3.Font
	f19_local5.color = Colors.white
	f19_local5.alignment = LUI.Alignment.Center
	local f19_local10 = LUI.UIText.new( f19_local5 )
	f19_local10.id = "detail_value_text_id"
	f19_local8:addElement( f19_local10 )
	self.setText = function ( f22_arg0, f22_arg1 )
		f19_local10:setText( f22_arg1 )
	end
	
	return self, f19_local8
end

function CreateClanDetailsPane()
	local f23_local0 = 25
	local f23_local1 = 310
	local f23_local2 = CoD.CreateState( 375, 60, 1100, 400, CoD.AnchorTypes.TopLeft )
	f23_local2.alpha = 1
	local self = LUI.UIElement.new( f23_local2 )
	self.id = "clan_details_pane_id"
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:registerEventHandler( "show_bg_selector", MBh.AnimateToState( "hidden", 0 ) )
	self:registerEventHandler( "show_details_pane", MBh.AnimateToState( "default", 0 ) )
	f23_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f23_local2.alpha = 0.15
	local f23_local4 = LUI.UIBackgroundPanel.new( f23_local2 )
	f23_local4.id = "clan_details_pane_bg_id"
	self:addElement( f23_local4 )
	local f23_local5 = Engine.ToUpperCase( Engine.Localize( "CLANS_EDIT_CLAN_NAME" ) )
	local f23_local6 = Engine.ToUpperCase( Engine.Localize( "CLANS_EDIT_CLAN_TAG" ) )
	local f23_local7 = Engine.ToUpperCase( Engine.Localize( "CLANS_EDIT_CLAN_MOTTO" ) )
	local f23_local8, f23_local9 = ClanDetailWidget( "clan_name_widget", f23_local5, "", 30, f23_local0, f23_local1 )
	f23_local8:registerEventHandler( "update_clan_details", function ( element, event )
		element:setText( event.clanName )
	end )
	f23_local8:registerEventHandler( "update_detail_text_fields", function ( element, event )
		if event.newName then
			element:setText( event.newName )
		end
	end )
	f23_local9:registerEventHandler( "button_action", function ( element, event )
		local f26_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( element )
		EditTextField( element, event.controller, f23_local5, f26_local0.editFields.Name.value, TextFieldTypes.ClanName, 16 )
	end )
	self:addElement( f23_local8 )
	local f23_local10, f23_local11 = ClanDetailWidget( "clan_tag_widget", f23_local6, "", 100, f23_local0, f23_local1 )
	f23_local10:registerEventHandler( "update_clan_details", function ( element, event )
		element:setText( event.tag )
	end )
	f23_local10:registerEventHandler( "update_detail_text_fields", function ( element, event )
		if event.newTag then
			element:setText( event.newTag )
		end
	end )
	f23_local11:registerEventHandler( "button_action", function ( element, event )
		local f29_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( element )
		EditTextField( element, event.controller, f23_local6, f29_local0.editFields.Tag.value, TextFieldTypes.ClanTag, 4 )
	end )
	self:addElement( f23_local10 )
	self:addElement( TagColorElement( 160, f23_local1 + f23_local0, f23_local0 ) )
	local f23_local12, f23_local13 = ClanDetailWidget( "clan_motto_widget", f23_local7, "", 265, f23_local0, f23_local1 )
	f23_local12:registerEventHandler( "update_clan_details", function ( element, event )
		element:setText( event.motto )
	end )
	f23_local12:registerEventHandler( "update_detail_text_fields", function ( element, event )
		if event.newMotto then
			element:setText( event.newMotto )
		end
	end )
	f23_local13:registerEventHandler( "button_action", function ( element, event )
		local f32_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( element )
		EditTextField( element, event.controller, f23_local7, f32_local0.editFields.Motto.value, TextFieldTypes.ClanMotto, 24 )
	end )
	self:addElement( f23_local12 )
	f23_local9.navigation.up = f23_local13
	f23_local9.navigation.down = f23_local11
	f23_local11.navigation.up = f23_local9
	f23_local11.navigation.down = f23_local13
	f23_local13.navigation.up = f23_local11
	f23_local13.navigation.down = f23_local9
	self:registerEventHandler( "gain_focus", function ( element, event )
		f23_local8:processEvent( event )
	end )
	return self
end

function ClanManageMenu( f34_arg0, f34_arg1, f34_arg2 )
	local f34_local0 = f34_arg1.exclusiveController or 0
	local f34_local1 = Engine.Localize( "CLANS_MANAGE" )
	local f34_local2 = 696
	local f34_local3 = 1140
	local f34_local4 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	local f34_local5 = LUI.MenuTemplate.new( f34_arg0, {
		menu_title = f34_local1,
		do_not_add_friends_helper = true
	} )
	f34_local5.id = "clan_manage_root_id"
	f34_local5:registerEventHandler( "menu_create", OnCreate )
	f34_local5:registerEventHandler( "text_input_complete", OnInputComplete )
	f34_local5:AddButton( "CLANS_DETAILS", OnDetailsAction )
	f34_local5:AddButton( "LUA_MENU_BACKGROUND", OnBackgroundsAction )
	local f34_local6 = LUI.ClanCard.new( CoD.CreateState( 0, 500, 444, 600, CoD.AnchorTypes.TopLeft ), {} )
	f34_local6.id = "clan_card_id"
	f34_local5:addElement( f34_local6 )
	local f34_local7 = CreateClanDetailsPane()
	f34_local5:addElement( f34_local7 )
	local f34_local8 = CreateBackgroundSelector( f34_local0 )
	f34_local5:addElement( f34_local8 )
	f34_local5:addElement( GetClanCTALabel() )
	f34_local5:AddHelp( LUI.ButtonHelperText.CommonEvents.addBackButton, OnBackAction )
	local f34_local9 = LUI.FlowManager.GetMenuScopedDataFromElement( f34_local5 )
	f34_local9.detailPane = f34_local7
	f34_local9.buttonList = f34_local5.list
	f34_local9.bgSelect = f34_local8
	f34_local9.clanCard = f34_local6
	f34_local9.detailPane.m_inputDisabled = false
	f34_local9.bgSelect.m_inputDisabled = true
	f34_local9.editFields = {
		Name = {
			value = Clan.GetName( f34_local0 ),
			changed = false
		},
		Tag = {
			value = Clan.GetTag( f34_local0 ),
			changed = false
		},
		Motto = {
			value = Clan.GetMotto( f34_local0 ),
			changed = false
		},
		BackgroundID = {
			value = Clan.GetBackground( f34_local0 ),
			changed = false
		}
	}
	return f34_local5
end

function popup_save_clan_changes()
	return {
		type = "generic_yesno_popup",
		id = "popup_save_clan_changes_id",
		properties = {
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "CLANS_SAVE_CHANGES" ),
			yes_action = function ( f36_arg0, f36_arg1 )
				if LUI.FlowManager.IsMenuInStack( f36_arg0:getRootParent(), "ClansMenu" ) then
					LUI.FlowManager.RequestRestoreMenu( f36_arg0, "ClansMenu", true, f36_arg1.controller )
				end
				local f36_local0 = f36_arg0.properties.callback_params
				Clan.SavePublicProfile( f36_arg1.controller, f36_local0.newName, f36_local0.newTag, f36_local0.newMotto, f36_local0.newBackground )
			end
			,
			no_action = function ( f37_arg0, f37_arg1 )
				if LUI.FlowManager.IsMenuInStack( f37_arg0:getRootParent(), "ClansMenu" ) then
					LUI.FlowManager.RequestRestoreMenu( f37_arg0, "ClansMenu", true, f37_arg1.controller )
				end
			end
			
		}
	}
end

LUI.MenuBuilder.registerType( "ClanManageMenu", ClanManageMenu )
LUI.MenuBuilder.registerPopupDef( "popup_save_clan_changes", popup_save_clan_changes )
LockTable( _M )
