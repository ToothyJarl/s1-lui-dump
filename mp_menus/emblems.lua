local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
EmblemMenuConstants = {
	MaxEmblems = 10,
	EmblemSize = 100,
	NumVisibleEmblems = 7
}
function GetActiveEmblemDataFieldName()
	if Engine.IsXbox360() or Engine.IsPS3() then
		return "activeEmblemSlotCG"
	else
		return "activeEmblemSlot"
	end
end

function GetActiveEmblemIndex( f2_arg0 )
	return Engine.GetPlayerDataEx( f2_arg0, CoD.StatsGroup.Common, GetActiveEmblemDataFieldName() ) or 0
end

function EmblemListItemSetData( f3_arg0, f3_arg1 )
	local f3_local0 = ""
	local f3_local1 = 0
	if f3_arg1 then
		f3_local0 = f3_arg1.name
		f3_local1 = f3_arg1.emblemIndex
	end
	f3_arg0.emblemIndex = f3_local1
	f3_arg0.emblem.poolSlot = f3_local1
	f3_arg0.title:setText( f3_local0 )
	f3_arg0:processEvent( {
		name = "update_emblem_option_list"
	} )
	f3_arg0:processEvent( {
		name = "update_active_text"
	} )
end

function GetEmblemData()
	local f4_local0 = {}
	for f4_local1 = 1, EmblemMenuConstants.MaxEmblems, 1 do
		f4_local0[f4_local1] = {
			id = "emblem_" .. f4_local1,
			name = Engine.Localize( "LUA_MP_FRONTEND_EMBLEM_WITH_ID", f4_local1 ),
			emblemIndex = f4_local1 - 1
		}
	end
	return f4_local0
end

function EmblemListItem( f5_arg0 )
	f5_arg0 = f5_arg0 - 1
	local f5_local0 = EmblemMenuConstants.EmblemSize
	local f5_local1 = f5_local0 / 2
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.TopLeft ) )
	self.id = "emblem_" .. f5_arg0
	local f5_local3 = LUI.UIButton.new( CoD.CreateState( -f5_local1, -f5_local1, f5_local1, f5_local1, CoD.AnchorTypes.None ) )
	f5_local3:makeFocusable()
	f5_local3.m_ignoreMouseFocus = true
	self.button = f5_local3
	self:addElement( f5_local3 )
	local f5_local4 = 1
	local f5_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f5_local5.scale = 0
	local f5_local6 = LUI.UIElement.new( f5_local5 )
	f5_local6:registerAnimationState( "focused", {
		scale = f5_local4
	} )
	f5_local6:registerEventHandler( "list_select", MBh.AnimateToState( "focused", LUI.UIHorizontalSlideList.AnimTime ) )
	f5_local6:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
	end )
	f5_local3:addElement( f5_local6 )
	local f5_local7 = LUI.UIElement.new( CoD.CreateState( 1, 1, -1, -1, CoD.AnchorTypes.All ) )
	local f5_local8 = LUI.FlowManager.GetMenuScopedDataFromElement( self )
	f5_local7.id = "emblem_element"
	f5_local7:setupEmblem( EmblemDataSource.Pool, f5_arg0, f5_local8.exclusiveControllerIndex )
	self.emblem = f5_local7
	f5_local6:addElement( f5_local7 )
	local f5_local9 = f5_local0 / (f5_local4 + 1)
	local f5_local10 = CoD.TextSettings.TitleFontSmallBold
	local f5_local11 = -13
	local f5_local12 = 220
	local f5_local13 = LUI.UIText.new()
	f5_local13:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		bottom = f5_local11,
		height = f5_local10.Height,
		width = f5_local12,
		font = f5_local10.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_focused
	} )
	f5_local13:registerAnimationState( "focused", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		bottom = f5_local11 - f5_local9,
		height = f5_local10.Height,
		width = f5_local12
	} )
	f5_local13:animateToState( "default" )
	f5_local13:registerEventHandler( "list_select", function ( element, event )
		element:animateToState( "focused", LUI.UIHorizontalSlideList.AnimTime )
	end )
	f5_local13:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
	end )
	f5_local13:registerEventHandler( "update_active_text", function ( element, event )
		local f9_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( element )
		if GetActiveEmblemIndex( f9_local0.exclusiveControllerIndex ) == self.emblemIndex then
			element:show()
		else
			element:hide()
		end
	end )
	f5_local13:setText( Engine.Localize( "LUA_MP_FRONTEND_ACTIVE" ) )
	self.activeText = f5_local13
	f5_local3:addElement( f5_local13 )
	local f5_local14 = f5_local0 / (f5_local4 + 1)
	local f5_local15 = CoD.TextSettings.TitleFontSmallBold
	local f5_local16 = 13
	local f5_local17 = 220
	local f5_local18 = LUI.UIText.new()
	f5_local18:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f5_local16,
		height = f5_local15.Height,
		width = f5_local17,
		font = f5_local15.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.s1.text_unfocused,
		alpha = 1
	} )
	f5_local18:registerAnimationState( "focused", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = false,
		rightAnchor = false,
		top = f5_local16 + f5_local14,
		height = f5_local15.Height,
		width = f5_local17,
		color = Colors.s1.text_focused,
		alpha = 0
	} )
	f5_local18:animateToState( "default" )
	f5_local18:registerEventHandler( "list_select", MBh.AnimateToState( "focused", LUI.UIHorizontalSlideList.AnimTime ) )
	f5_local18:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
	end )
	self.title = f5_local18
	f5_local3:addElement( f5_local18 )
	local f5_local19 = (f5_local4 + 1) * f5_local1
	f5_local5 = CoD.CreateState( -f5_local19, 100, f5_local19, 100, CoD.AnchorTypes.BottomLeftRight )
	f5_local5.alpha = 0
	local f5_local20 = LUI.UIElement.new( f5_local5 )
	f5_local20:setUseStencil( true )
	f5_local20.id = "emblem_options_stencil_id"
	f5_local20:registerAnimationState( "focused", {
		top = 100,
		bottom = 300,
		alpha = 1
	} )
	f5_local20:registerEventHandler( "list_select", function ( element, event )
		element:animateToState( "focused", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
		element:dispatchEventToChildren( event )
	end )
	f5_local20:registerEventHandler( "list_unselect", function ( element, event )
		element:animateToState( "default", LUI.UIHorizontalSlideList.AnimTime, nil, nil, true )
		element:dispatchEventToChildren( event )
	end )
	self:addElement( f5_local20 )
	local f5_local21 = LUI.UIVerticalList.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f5_local21.id = "emblem_options_list_id"
	f5_local21:disableTreeFocus()
	f5_local21:registerEventHandler( "list_select", function ( element, event )
		LUI.UIVerticalList.gainFocus( element, {
			name = "gain_focus"
		} )
	end )
	f5_local21:registerEventHandler( "list_unselect", function ( element, event )
		element:processEvent( {
			name = "lose_focus",
			dispatchChildren = true
		} )
	end )
	self.optionsList = f5_local21
	f5_local20:addElement( f5_local21 )
	f5_local21:registerEventHandler( "update_emblem_option_list", function ( element, event )
		f5_local21:closeChildren()
		local f15_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( element )
		local f15_local1 = {}
		local f15_local2 = GetActiveEmblemIndex( f15_local0.exclusiveControllerIndex ) == self.emblemIndex
		local f15_local3 = f15_local0.copySourceIndex
		if f15_local3 then
			if f15_local0.copySourceIndex ~= self.emblemIndex then
				f15_local3 = not f15_local2
			else
				f15_local3 = false
			end
		end
		if not Engine.IsEmblemSlotUsed( f15_local0.exclusiveControllerIndex, self.emblemIndex ) then
			table.insert( f15_local1, {
				id = "btn_edit",
				text = "LUA_MP_FRONTEND_NEW_EMBLEM",
				handlerFunc = OnNewEmblem
			} )
			if f15_local3 then
				table.insert( f15_local1, {
					id = "btn_paste",
					text = "LUA_MP_FRONTEND_PASTE_EMBLEM",
					handlerFunc = OnPasteEmblem
				} )
			end
		else
			table.insert( f15_local1, {
				id = "btn_edit",
				text = "LUA_MP_FRONTEND_EDIT_EMBLEM",
				handlerFunc = OnEditEmblem
			} )
			if not f15_local2 then
				table.insert( f15_local1, {
					id = "btn_apply",
					text = "LUA_MP_FRONTEND_APPLY_TO_PLAYERCARD",
					handlerFunc = OnApplyToPlayercard
				} )
			end
			if Clan.IsEnabled() and Clan.CanIUploadEmblemToClan( f15_local0.exclusiveControllerIndex ) then
				table.insert( f15_local1, {
					id = "btn_clan",
					text = "CLANS_SET_AS_CLAN_EMBLEM",
					handlerFunc = OnApplyToClan
				} )
			end
			table.insert( f15_local1, {
				id = "btn_copy",
				text = "LUA_MENU_COPY",
				handlerFunc = OnCopyEmblem
			} )
			if f15_local3 then
				table.insert( f15_local1, {
					id = "btn_paste",
					text = "LUA_MP_FRONTEND_PASTE_EMBLEM",
					handlerFunc = OnPasteEmblem
				} )
			end
			if not f15_local2 then
				table.insert( f15_local1, {
					id = "btn_delete",
					text = "MENU_DELETE",
					handlerFunc = OnDeleteEmblem
				} )
			end
		end
		for f15_local4 = 1, #f15_local1, 1 do
			local f15_local7 = f15_local4
			local f15_local8 = LUI.MenuBuilder.BuildAddChild( f5_local21, {
				type = "UIGenericButton",
				id = f15_local1[f15_local7].id,
				properties = {
					style = LUI.MenuTemplate.ButtonStyle,
					button_text = Engine.Localize( f15_local1[f15_local7].text ),
					text_align_without_content = LUI.Alignment.Left,
					button_action_func = function ( f16_arg0, f16_arg1 )
						local f16_local0 = f15_local1[f15_local7].handlerFunc
						if f16_local0 then
							f16_arg1.emblemIndex = self.emblemIndex
							f16_local0( f16_arg0, f16_arg1 )
						end
					end
				}
			} )
			f15_local8:makeFocusable()
		end
	end )
	return self
end

function CreateEmblemList( f17_arg0 )
	local self = LUI.UIHorizontalSlideList.new( CoD.CreateState( 190, 265, 960, 265, CoD.AnchorTypes.TopLeft ), EmblemMenuConstants.NumVisibleEmblems, EmblemListItem )
	self.id = "emblemList_id"
	HorizSlideListSetData( self, GetEmblemData(), EmblemListItemSetData, false )
	return self
end

function OnBackPressed( f18_arg0, f18_arg1 )
	local f18_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f18_arg0 )
	if f18_local0.copySourceIndex then
		return OnCancelCopy( f18_arg0, f18_arg1 )
	else
		LUI.FlowManager.RequestLeaveMenu( f18_arg0 )
	end
end

function OnEmblemSelectionChanged( f19_arg0, f19_arg1 )
	local f19_local0 = f19_arg1.itemData
	local f19_local1 = ""
	local f19_local2 = EmblemMenuConstants.MaxEmblems
	if f19_local2 > 0 then
		f19_local1 = Engine.Localize( "@MPUI_X_SLASH_Y", f19_local0.listDataIndex, f19_local2 )
	end
	f19_arg0.itemCount:setText( f19_local1 )
end

function OnEmblemUploadComplete( f20_arg0, f20_arg1 )
	local f20_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f20_arg0 )
	if f20_arg0.applyToPlayercardEmblemIndex then
		if f20_arg1.success == true then
			Engine.ExecNow( "emblemApplyToPlayercard " .. f20_arg0.applyToPlayercardEmblemIndex, f20_arg1.controller )
		end
		f20_arg0.applyToPlayercardEmblemIndex = nil
	end
	f20_arg0:processEvent( {
		name = "update_emblem_option_list"
	} )
	f20_arg0:processEvent( {
		name = "update_active_text"
	} )
end

function OnPopupClose( f21_arg0, f21_arg1, f21_arg2 )
	f21_arg2:clearSavedState()
	f21_arg0:processEvent( {
		name = "update_emblem_option_list"
	} )
	f21_arg0:processEvent( {
		name = "update_active_text"
	} )
	f21_arg0:processEvent( {
		name = "gain_focus"
	} )
end

function OnEditEmblem( f22_arg0, f22_arg1 )
	local f22_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f22_arg0 )
	f22_local0.copySourceIndex = nil
	f22_local0.copyWidget:setVisible( false )
	Engine.ExecNow( "emblemLoadFromSlot " .. f22_arg1.emblemIndex )
	LUI.FlowManager.RequestAddMenu( f22_arg0, "emblem_editor", true, f22_arg1.controller, false, {
		emblemIndex = f22_arg1.emblemIndex
	} )
end

function OnNewEmblem( f23_arg0, f23_arg1 )
	LUI.ComScore.LogCreateEmblem( f23_arg1.controller )
	local f23_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f23_arg0 )
	f23_local0.copySourceIndex = nil
	f23_local0.copyWidget:setVisible( false )
	Engine.ExecNow( "emblemClearAll" )
	LUI.FlowManager.RequestAddMenu( f23_arg0, "emblem_editor", true, f23_arg1.controller, false, {
		emblemIndex = f23_arg1.emblemIndex
	} )
end

function OnApplyToPlayercard( f24_arg0, f24_arg1 )
	if Engine.DoesEmblemSlotHaveLegacyIcons( f24_arg1.controller, f24_arg1.emblemIndex ) then
		LUI.FlowManager.RequestPopupMenu( f24_arg0, "generic_confirmation_popup", true, f24_arg1.controller, false, {
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "LUA_MP_FRONTEND_CANT_APPLY_LEGACY_EMBLEM" ),
			additional_handlers = {
				popup_back = function ( f25_arg0, f25_arg1 )
					Engine.PlaySound( "ui_leave_menu" )
				end
			}
		} )
	else
		local f24_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f24_arg0 )
		f24_local0.emblemList.applyToPlayercardEmblemIndex = f24_arg1.emblemIndex
		Engine.ExecNow( "emblemCopy " .. f24_arg1.emblemIndex .. " 10", f24_arg1.controller )
		LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_menu_saving_popup", true, f24_arg1.controller, false )
	end
end

function OnApplyToClan( f26_arg0, f26_arg1 )
	Clan.SavePlayerEmblemToClan( f26_arg1.controller, f26_arg1.emblemIndex )
end

function OnCopyEmblem( f27_arg0, f27_arg1 )
	local f27_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f27_arg0 )
	f27_local0.copySourceIndex = f27_arg1.emblemIndex
	f27_local0.emblemList:processEvent( {
		name = "update_emblem_option_list"
	} )
	f27_local0.emblemList:processEvent( {
		name = "gain_focus"
	} )
	f27_local0.copyWidget.emblemElement.poolSlot = f27_arg1.emblemIndex
	f27_local0.copyWidget:setVisible( true )
end

function OnPasteEmblem( f28_arg0, f28_arg1 )
	if Engine.IsEmblemSlotUsed( f28_arg1.controller, f28_arg1.emblemIndex ) then
		LUI.FlowManager.RequestPopupMenu( f28_arg0, "generic_yesno_popup", true, f28_arg1.controller, false, {
			yes_action = function ( f29_arg0, f29_arg1 )
				local f29_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "EmblemsMenu" )
				local f29_local1 = f29_arg0.properties.callback_params
				if f29_local0.copySourceIndex and f29_local1.emblemIndex then
					if f29_local0.copySourceIndex ~= f29_local1.emblemIndex then
						Engine.ExecNow( "emblemCopy " .. f29_local0.copySourceIndex .. " " .. f29_local1.emblemIndex, f29_arg1.controller )
						LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_menu_saving_popup", true, f29_arg1.controller, false )
					end
					f29_local0.copySourceIndex = nil
					f29_local0.copyWidget:setVisible( false )
					f29_local0.emblemList:processEvent( {
						name = "update_emblem_option_list"
					} )
				end
			end,
			callback_params = {
				emblemIndex = f28_arg1.emblemIndex
			},
			popup_title = Engine.Localize( "MENU_NOTICE" ),
			message_text = Engine.Localize( "MENU_ARE_YOU_SURE" ),
			yes_text = Engine.Localize( "LUA_MENU_YES" ),
			no_text = Engine.Localize( "LUA_MENU_CANCEL" )
		} )
	else
		local f28_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f28_arg0 )
		if f28_local0.copySourceIndex and f28_arg1.emblemIndex then
			if f28_local0.copySourceIndex ~= f28_arg1.emblemIndex then
				Engine.ExecNow( "emblemCopy " .. f28_local0.copySourceIndex .. " " .. f28_arg1.emblemIndex, f28_arg1.controller )
				LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_menu_saving_popup", true, f28_arg1.controller, false )
			end
			f28_local0.copySourceIndex = nil
			f28_local0.copyWidget:setVisible( false )
		end
	end
end

function OnCancelCopy( f30_arg0, f30_arg1 )
	local f30_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f30_arg0 )
	f30_local0.copySourceIndex = nil
	f30_local0.copyWidget:setVisible( false )
	f30_local0.emblemList:processEvent( {
		name = "update_emblem_option_list"
	} )
	f30_local0.emblemList:processEvent( {
		name = "gain_focus"
	} )
end

function OnDeleteEmblem( f31_arg0, f31_arg1 )
	LUI.FlowManager.RequestPopupMenu( f31_arg0, "generic_yesno_popup", true, f31_arg1.controller, false, {
		yes_action = function ( f32_arg0, f32_arg1 )
			local f32_local0 = f32_arg0.properties.callback_params
			Engine.ExecNow( "emblemDelete " .. f32_local0.emblemIndex, f32_arg1.controller )
			local f32_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "EmblemsMenu" )
			if f32_local1.copySourceIndex and f32_local1.copySourceIndex == f32_local0.emblemIndex then
				f32_local1.copySourceIndex = nil
				f32_local1.copyWidget:setVisible( false )
			end
			f32_local1.emblemList:processEvent( {
				name = "update_emblem_option_list"
			} )
			f32_local1.emblemList:processEvent( {
				name = "gain_focus"
			} )
		end,
		callback_params = {
			emblemIndex = f31_arg1.emblemIndex
		},
		popup_title = Engine.Localize( "MENU_NOTICE" ),
		message_text = Engine.Localize( "LUA_MP_FRONTEND_DELETE_EMBLEM_CONFIRMATION" ),
		yes_text = Engine.Localize( "LUA_MENU_YES" ),
		no_text = Engine.Localize( "LUA_MENU_CANCEL" )
	} )
end

function EmblemCopyWidget()
	local f33_local0 = EmblemMenuConstants.EmblemSize
	local f33_local1 = 480
	local f33_local2 = CoD.TextSettings.TitleFontSmallBold
	local f33_local3 = 4
	local f33_local4 = CoD.CreateState( 0, f33_local1, f33_local0, f33_local1 + f33_local0 + f33_local2.Height + f33_local3, CoD.AnchorTypes.TopLeft )
	f33_local4.alpha = 0
	local self = LUI.UIElement.new( f33_local4 )
	self.id = "emblem_copy_widget_id"
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self.setVisible = function ( f34_arg0, f34_arg1 )
		local f34_local0 = f34_arg0
		local f34_local1 = f34_arg0.animateToState
		local f34_local2
		if f34_arg1 then
			f34_local2 = "visible"
			if not f34_local2 then
			
			else
				f34_local1( f34_local0, f34_local2 )
			end
		end
		f34_local2 = "default"
	end
	
	f33_local4 = CoD.CreateState( 0, 0, 0, f33_local2.Height, CoD.AnchorTypes.TopLeftRight )
	f33_local4.font = f33_local2.Font
	f33_local4.alignment = LUI.Alignment.Left
	local f33_local6 = LUI.UIText.new( f33_local4 )
	f33_local6.id = "copyingText"
	f33_local6:setText( Engine.Localize( "LUA_MP_FRONTEND_COPYING_DOTS" ) )
	self:addElement( f33_local6 )
	
	local emblemElement = LUI.UIElement.new( CoD.CreateState( 0, f33_local2.Height + f33_local3, 0, 0, CoD.AnchorTypes.All ) )
	local f33_local8 = LUI.FlowManager.GetMenuScopedDataFromElement( self )
	emblemElement.id = "emblem_element"
	emblemElement:setupEmblem( EmblemDataSource.Pool, 0, f33_local8.exclusiveControllerIndex )
	self:addElement( emblemElement )
	self.emblemElement = emblemElement
	
	return self
end

function EmblemsMenu( f35_arg0, f35_arg1, f35_arg2 )
	local f35_local0 = LUI.MenuTemplate.new( f35_arg0, {
		menu_title = "MENU_PLAYERCARD_ICONS",
		uppercase_title = true
	} )
	f35_local0:registerEventHandler( "change_selected_emblem", OnEmblemSelectionChanged )
	f35_local0:registerEventHandler( "list_focus", OnEmblemSelectionChanged )
	f35_local0:registerEventHandler( "menu_create", function ( element, event )
		Engine.ExecNow( "banCheck " .. CoD.AntiCheat.Ban.FEATURE_BAN_EMBLEM_EDITOR, f35_arg1.exclusiveController )
	end )
	local f35_local1 = CoD.TextSettings.TitleFontSmall
	local self = LUI.UIText.new( {
		leftAnchor = false,
		rightAnchor = true,
		topAnchor = false,
		bottomAnchor = true,
		right = 0,
		width = 400,
		bottom = -GenericFooterDims.Height,
		height = f35_local1.Height,
		font = f35_local1.Font,
		alignment = LUI.Alignment.Right
	} )
	self.id = "ctaHelpLabel"
	self:setText( Engine.Localize( "@LUA_MENU_EMBLEM_EDITOR_CTA" ) )
	f35_local0:addElement( self )
	f35_local0:AddBackButton( OnBackPressed )
	local f35_local3 = CreateEmblemList( f35_local0 )
	f35_local0:addElement( f35_local3 )
	f35_local3:registerEventHandler( "fileshare_upload_complete", OnEmblemUploadComplete )
	f35_local3:registerEventHandler( "popup_inactive", function ( element, event )
		OnPopupClose( f35_local3, event, f35_local0 )
	end )
	local f35_local4 = CoD.TextSettings.TitleFont
	local f35_local5 = LUI.UIText.new()
	f35_local5:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottom = -36,
		height = f35_local4.Height,
		font = f35_local4.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.white
	} )
	f35_local5:animateToState( "default" )
	f35_local0.itemCount = f35_local5
	f35_local0:addElement( f35_local5 )
	local f35_local6 = EmblemCopyWidget()
	f35_local0:addElement( f35_local6 )
	f35_local3:processEvent( {
		name = "update_emblem_option_list"
	} )
	f35_local3:processEvent( {
		name = "update_active_text"
	} )
	f35_local3:processEvent( {
		name = "gain_focus"
	} )
	local f35_local7 = LUI.FlowManager.GetMenuScopedDataFromElement( f35_local0 )
	f35_local7.emblemList = f35_local3
	f35_local7.copyWidget = f35_local6
	return f35_local0
end

function popup_emblem_menu_saving_popup()
	return {
		type = "live_dialog_text_box",
		id = "popup_emblem_menu_saving_popup_id",
		properties = {
			message = Engine.Localize( "MENU_FACEBOOK_UPLOADING" )
		},
		handlers = {
			fileshare_upload_complete = function ( f39_arg0, f39_arg1 )
				LUI.FlowManager.RequestLeaveMenu( f39_arg0, true )
				if f39_arg1.success then
					LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_editor_saving_success", true, f39_arg1.controller, false )
				else
					LUI.FlowManager.RequestAddMenu( emblemEditor, "popup_emblem_editor_saving_failed", true, f39_arg1.controller, false )
				end
			end
			
		}
	}
end

LUI.MenuBuilder.registerType( "EmblemsMenu", EmblemsMenu )
LUI.MenuBuilder.registerPopupDef( "popup_emblem_menu_saving_popup", popup_emblem_menu_saving_popup )
LockTable( _M )
