local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MenuTemplate = InheritFrom( LUI.UIElement )
LUI.MenuTemplate.ListTop = 60
LUI.MenuTemplate.ButtonStyle = GenericButtonSettings.Styles.FlatButton
LUI.MenuTemplate.AddBuildNumber = function ( f1_arg0 )
	local self = LUI.UIText.new( {
		leftAnchor = false,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		width = GenericMenuDims.menu_right_wide - GenericMenuDims.menu_left
	} )
	self:setText( Engine.GetBuildNumber() )
	f1_arg0:addElement( self )
end

LUI.MenuTemplate.AddButton = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5, f2_arg6 )
	assert( f2_arg0.list ~= nil )
	local f2_local0, f2_local1 = nil
	if type( f2_arg3 ) == "function" then
		f2_local0 = f2_arg3
		f2_local1 = nil
	else
		f2_local1 = f2_arg3
		f2_local0 = nil
	end
	local f2_local2 = nil
	if type( f2_arg2 ) == "function" then
		f2_local2 = f2_arg2
	elseif type( f2_arg2 ) == "string" then
		f2_local2 = function ( f3_arg0, f3_arg1 )
			LUI.FlowManager.RequestAddMenu( f3_arg0, f2_arg2, true, f3_arg1.controller, false )
		end
		
	end
	local f2_local3 = Engine.Localize( f2_arg1 )
	if f2_arg4 == true then
		f2_local3 = Engine.ToUpperCase( f2_local3 )
	end
	local f2_local4 = {
		style = LUI.MenuTemplate.ButtonStyle,
		button_text = f2_local3,
		text_align_without_content = LUI.Alignment.Left,
		button_action_func = f2_local2,
		use_locking = f2_arg5
	}
	if f2_arg6 ~= nil then
		LUI.InheritCopy( f2_local4, f2_arg6 )
	end
	local f2_local5 = LUI.MenuBuilder.BuildAddChild( f2_arg0.list, {
		type = "UIGenericButton",
		id = f2_arg0.type .. "_button_" .. f2_arg0.list.buttonCount,
		disabled = f2_local1,
		disabledFunc = f2_local0,
		properties = f2_local4
	} )
	f2_local5.menu = f2_arg0
	f2_arg0.list.buttonCount = f2_arg0.list.buttonCount + 1
	return f2_local5
end

LUI.MenuTemplate.AddButtonWithSubText = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5 )
	local f4_local0 = f4_arg0:AddButton( f4_arg1, f4_arg2, f4_arg3 )
	local f4_local1 = LUI.MenuGenericButtons.ButtonLabelFont
	local f4_local2, f4_local3, f4_local4, f4_local5 = GetTextDimensions( Engine.Localize( f4_arg1 ), f4_local1.Font, f4_local1.Height )
	local f4_local6 = CoD.TextSettings.TitleFontTiny
	local f4_local7 = LUI.MenuTemplate.ButtonStyle.text_padding_without_content + f4_local4 - f4_local2 + (f4_arg5 or 5)
	local self = LUI.UIText.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		left = f4_local7,
		right = 0,
		top = 10,
		height = f4_local6.Height,
		alignment = LUI.Alignment.Left,
		font = f4_local6.Font,
		color = Colors.s1.text_focused,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:animateToState( "default" )
	self:setText( f4_arg4 )
	f4_local0.subTextField = self
	f4_local0:addElement( self )
	return f4_local0
end

LUI.MenuTemplate.AddSpacing = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		height = controller
	} )
	self:animateToState( "default" )
	menu.list:addElement( self )
end

LUI.MenuTemplate.AddHeader = function ( f6_arg0, f6_arg1 )
	assert( f6_arg0.list ~= nil )
	local f6_local0 = GenericButtonSettings.Styles.FlatButton
	local self = LUI.UIBackgroundPanel.new( nil, {
		borderAlpha = 0.45
	} )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		height = f6_local0.height
	} )
	self:animateToState( "default" )
	local f6_local2 = CoD.TextSettings.TitleFontSmall
	local f6_local3 = LUI.UIText.new()
	f6_local3:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 6,
		left = 10,
		height = f6_local2.Height,
		font = f6_local2.Font,
		alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left ),
		color = {
			r = 0.39,
			g = 0.39,
			b = 0.39
		}
	} )
	f6_local3:animateToState( "default" )
	f6_local3:setText( Engine.Localize( f6_arg1 ) )
	self:addElement( f6_local3 )
	f6_arg0.list:addElement( self )
end

LUI.MenuTemplate.AddMenuDescription = function ( f7_arg0, f7_arg1, f7_arg2, f7_arg3 )
	local f7_local0 = f7_arg1 * LUI.ButtonDescText.Font.Height
	local f7_local1 = f7_arg3 or 13
	local self = LUI.UIBackgroundPanel.new( nil, {
		borderAlpha = 0.45
	} )
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		height = f7_local1 * 2 + f7_local0,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		height = f7_local1 * 2 + f7_local0,
		alpha = 0
	} )
	local f7_local3 = self
	local f7_local4 = self.animateToState
	local f7_local5
	if f7_arg2 then
		f7_local5 = "hidden"
		if not f7_local5 then
		
		else
			f7_local4( f7_local3, f7_local5 )
			self.visible = not f7_arg2
			f7_local4 = LUI.UIElement.new()
			f7_local4:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = f7_local1
			} )
			f7_local4:animateToState( "default" )
			self:addElement( f7_local4 )
			f7_local4:addElement( LUI.ButtonDescText.new( nil, {
				lines = f7_arg1
			} ) )
			f7_arg0.list:addElement( self )
			return self
		end
	end
	f7_local5 = "default"
end

LUI.MenuTemplate.AddBottomDescription = function ( f8_arg0, f8_arg1 )
	local f8_local0 = LUI.MenuTemplate.ListTop + math.min( f8_arg1, f8_arg0.list.buttonCount ) * LUI.MenuTemplate.ButtonStyle.height + 15
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = f8_local0,
		height = 32
	} )
	self:animateToState( "default" )
	self:addElement( LUI.ButtonDescText.new( nil, {
		lines = 1
	} ) )
	f8_arg0:addElement( self )
	return self
end

LUI.MenuTemplate.InitScrolling = function ( f9_arg0 )
	local f9_local0 = 15
	if GameX.IsSplitscreen() then
		f9_local0 = 7
	end
	ListPaging.InitList( f9_arg0.list, f9_local0 )
	f9_arg0.list.listPagerScrollIndicator:close()
	return f9_local0
end

LUI.MenuTemplate.GetMenuDescriptionType = function ( f10_arg0, f10_arg1, f10_arg2, f10_arg3, f10_arg4, f10_arg5 )
	return {
		type = "UIElement",
		id = "pc_controls_desc_id",
		states = {
			default = {
				top = f10_arg2 or 266,
				left = f10_arg3 or -582,
				width = f10_arg4 or 900,
				height = f10_arg5 or 100,
				alpha = 1
			},
			hidden = {
				alpha = 0
			}
		},
		children = {
			{
				type = "UIElement",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = f10_arg1 or 13
					}
				}
			},
			{
				type = "button_desc_text",
				handlers = {
					lose_focus = function ( f11_arg0, f11_arg1 )
						local f11_local0 = f11_arg0:getParent()
						f11_local0:animateToState( "hidden", 0 )
					end
					,
					set_button_info_text = function ( f12_arg0, f12_arg1 )
						local f12_local0 = "hidden"
						if f12_arg1.text then
							f12_arg0:dispatchEventToChildren( f12_arg1 )
							if f12_arg1.text ~= "" then
								f12_local0 = "default"
							end
						end
						local f12_local1 = f12_arg0:getParent()
						f12_local1:animateToState( f12_local0, 0 )
					end
					
				}
			}
		}
	}
end

LUI.MenuTemplate.AddHelp = function ( f13_arg0, f13_arg1, f13_arg2, f13_arg3 )
	assert( f13_arg0.help ~= nil )
	LUI.ButtonHelperText.AddHelperTextObject( f13_arg0.help, f13_arg1, f13_arg2, f13_arg3 )
end

LUI.MenuTemplate.OnOptions = function ( f14_arg0, f14_arg1 )
	if GameX.IsSplitscreen() then
		GameX.SetOptionState( true )
	end
	if not f14_arg0.disabled then
		if Engine.IsConsoleGame() then
			LUI.FlowManager.RequestAddMenu( f14_arg0, "controls", true, f14_arg1.controller, false )
		else
			LUI.FlowManager.RequestAddMenu( f14_arg0, "pc_controls", true, f14_arg1.controller, false )
		end
	end
end

LUI.MenuTemplate.AddOptionsButton = function ( f15_arg0, f15_arg1 )
	if f15_arg1 then
		return f15_arg0:AddButton( "@MENU_OPTIONS", LUI.MenuTemplate.OnOptions )
	else
		f15_arg0:AddHelp( {
			name = "add_button_helper_text",
			button_ref = "button_start",
			helper_text = Engine.Localize( "@MENU_OPTIONS" ),
			side = "right",
			clickable = true
		}, LUI.MenuTemplate.OnOptions )
	end
end

LUI.MenuTemplate.OnStore = function ( f16_arg0, f16_arg1 )
	Sns.OpenStoreMenu( f16_arg1.controller )
end

LUI.MenuTemplate.StoreDisabled = function ( f17_arg0 )
	if Engine.IsPS3() or Engine.IsPS4() then
		local f17_local0 = Lobby.IsInPrivateParty()
		local f17_local1 = Lobby.IsPrivatePartyHost()
		local f17_local2 = Lobby.IsPartyHostWaitingOnMembers()
		local f17_local3
		if not f17_local0 or f17_local1 then
			f17_local3 = f17_local2
		else
			f17_local3 = true
		end
		return f17_local3
	else
		
	end
end

LUI.MenuTemplate.CanShowStore = function ()
	return Engine.GetDvarBool( "ui_show_store" )
end

LUI.MenuTemplate.AddStoreButton = function ( f19_arg0, f19_arg1, f19_arg2, f19_arg3 )
	if f19_arg1 == nil then
		f19_arg1 = f19_arg0.OnStore
	end
	if f19_arg2 == nil then
		f19_arg2 = f19_arg0.StoreDisabled
	end
	if f19_arg0:CanShowStore() then
		local f19_local0 = {}
		if f19_arg3 and Engine.IsConsoleGame() and Engine.InFrontend() then
			f19_local0.shouldShowNewStoreSticker = true
			f19_local0.newStickerUpdateFunction = StoreButtonNewStickerUpdate
		end
		return f19_arg0:AddButton( "@LUA_MENU_STORE", f19_arg1, f19_arg2, nil, false, f19_local0 )
	else
		return nil
	end
end

function RepeatStoreButtonNewStickerUpdate( f20_arg0 )
	local storeButtonNewStickerUpdateTimer = LUI.UITimer.new( 500, "TickStoreButtonNewStickerUpdate", nil, false )
	storeButtonNewStickerUpdateTimer.id = "StoreButtonNewStickerUpdateTimer"
	f20_arg0:registerEventHandler( "TickStoreButtonNewStickerUpdate", function ( element, event )
		StoreButtonNewStickerUpdate( element, event )
	end )
	f20_arg0:addElement( storeButtonNewStickerUpdateTimer )
	f20_arg0.storeButtonNewStickerUpdateTimer = storeButtonNewStickerUpdateTimer
	
end

function StoreButtonNewStickerUpdate( f22_arg0, f22_arg1 )
	if f22_arg0.storeButtonNewStickerUpdateTimer == nil then
		RepeatStoreButtonNewStickerUpdate( f22_arg0 )
	end
	local f22_local0 = "hidden"
	if Store.GetAnyNewStoreItemBreadcrumbState() then
		f22_local0 = "default"
	end
	f22_arg0:animateToState( f22_local0 )
end

LUI.MenuTemplate.AddMarketingPanel = function ( f23_arg0, f23_arg1, f23_arg2, f23_arg3, f23_arg4 )
	if not Engine.IsCoreMode() then
		return 
	elseif f23_arg4 == nil then
		f23_arg4 = CoD.DesignGridHelper( 6, 1 )
	end
	local f23_local0 = LUI.MarketingPanel.new( nil, {
		channel = f23_arg1,
		width = f23_arg4,
		exclusiveControllerIndex = f23_arg2
	} )
	local f23_local1 = 13
	if f23_arg3 ~= nil then
		f23_local1 = f23_arg3 - f23_local0.panelHeight
	end
	f23_arg0:AddSpacing( f23_local1 )
	f23_arg0.list:addElement( f23_local0 )
end

LUI.MenuTemplate.OnGainFocus = function ( f24_arg0, f24_arg1 )
	if f24_arg0.list ~= nil then
		f24_arg0.list:processEvent( f24_arg1 )
	end
end

LUI.MenuTemplate.AddWorldBlur = function ( f25_arg0, f25_arg1, f25_arg2 )
	local self = LUI.UIElement.new( {
		worldBlur = f25_arg2 or 5
	} )
	self.id = f25_arg1 .. "_blur"
	self:setupWorldBlur()
	f25_arg0:addElement( self )
end

LUI.MenuTemplate.AddDarken = function ( menu, controller )
	local self = LUI.UIImage.new( {
		material = RegisterMaterial( "black" ),
		alpha = 0.5,
		color = Colors.white
	} )
	self.id = controller .. "_darken"
	self:setupFullWindowElement()
	menu:addElement( self )
end

LUI.MenuTemplate.InitInGameBkg = function ( f27_arg0, f27_arg1, f27_arg2 )
	if not Engine.InFrontend() then
		if Engine.IsMultiplayer() then
			LUI.MenuTemplate.AddWorldBlur( f27_arg0, f27_arg1 )
			if Engine.IsCurrentGen() then
				LUI.MenuTemplate.AddDarken( f27_arg0, f27_arg1 )
			end
		elseif not f27_arg2 then
			LUI.MenuTemplate.AddWorldBlur( f27_arg0, f27_arg1, 9 )
			LUI.MenuTemplate.AddDarken( f27_arg0, f27_arg1 )
		end
	end
end

LUI.MenuTemplate.AddBackButton = function ( f28_arg0, f28_arg1, f28_arg2 )
	if not f28_arg1 then
		f28_arg1 = MBh.LeaveMenu()
	end
	f28_arg0:AddHelp( LUI.ButtonHelperText.CommonEvents.addBackButton, f28_arg1, f28_arg2 )
end

LUI.MenuTemplate.AddHelpButton = function ( f29_arg0 )
	f29_arg0:AddHelp( LUI.ButtonHelperText.CommonEvents.addHelpButton, function ( f30_arg0, f30_arg1 )
		Engine.Help()
	end )
end

LUI.MenuTemplate.AddOptionalBackground = function ( menu, controller )
	local self = LUI.UIImage.new( controller )
	self.id = menu.type .. "_bg"
	menu:addElement( self )
end

LUI.MenuTemplate.AddTitle = function ( f32_arg0, f32_arg1, f32_arg2, f32_arg3 )
	if f32_arg2 then
		f32_arg1 = Engine.ToUpperCase( f32_arg1 )
	end
	local f32_local0 = LUI.MenuBuilder.BuildAddChild
	local f32_local1 = f32_arg0
	local f32_local2 = {
		type = "generic_menu_title",
		id = f32_arg0.type .. "_title"
	}
	local f32_local3 = {
		menu_title = f32_arg1,
		menu_title_width = f32_arg3,
		headerStartX = 0,
		headerStartY = 0
	}
	local f32_local4
	if Engine.GetCurrentLanguage() == 10 or Engine.GetCurrentLanguage() == 5 then
		f32_local4 = -5
		if not f32_local4 then
		
		else
			f32_local3.marqueePadding = f32_local4
			f32_local2.properties = f32_local3
			f32_local0 = f32_local0( f32_local1, f32_local2 )
			f32_arg0.title = f32_local0.textElem
		end
	end
	f32_local4 = 0
end

function OnPartyStatusRefresh( f33_arg0, f33_arg1 )
	f33_arg0:setText( Lobby.GetPartyStatus() )
end

function SetupUIBindTextDelayed( f34_arg0, f34_arg1 )
	f34_arg0:setupUIBindText( "PrivatePartyStatus" )
	f34_arg0:setClass( LUI.UIText )
	local f34_local0 = f34_arg0:getParent()
	if f34_local0 then
		local f34_local1 = f34_local0:getChildById( "partyStatusTimer" )
		if f34_local1 then
			LUI.UITimer.Stop( f34_local1 )
			f34_local1:close()
		end
	end
end

LUI.MenuTemplate.AddPartyStatus = function ( f35_arg0, f35_arg1, f35_arg2, f35_arg3 )
	local f35_local0 = CoD.TextSettings.TitleFontMedium
	local f35_local1 = 0
	if f35_arg3 then
		f35_local1 = -GenericFooterDims.Height
	end
	local f35_local2 = f35_local1 - f35_local0.Height
	local f35_local3 = CoD.CreateState( 0, f35_local2, 0, f35_local1, CoD.AnchorTypes.BottomLeftRight )
	f35_local3.font = f35_local0.Font
	f35_local3.color = Colors.s1.text_focused
	f35_local3.alignment = LUI.Alignment.Left
	local self = LUI.UIText.new( f35_local3 )
	local f35_local5 = 0
	if not f35_arg1 then
		OnPartyStatusRefresh( self, nil )
		self:registerEventHandler( "refreshPartyStatus", OnPartyStatusRefresh )
		f35_arg0:addElement( self )
		f35_local5 = 200
	else
		local f35_local6 = LUI.UIElement.new( {
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = false,
			bottomAnchor = true,
			font = f35_local3.font,
			top = f35_local2,
			left = 0,
			right = 0,
			bottom = f35_local1,
			color = f35_local3.color,
			alpha = 1,
			alignment = f35_local3.alignment
		} )
		if not f35_arg2 then
			f35_local6:setupUIBindText( "PrivatePartyStatus" )
			f35_local6.setClass( f35_arg0, LUI.UIText )
			f35_local5 = 0
		else
			f35_local6:registerEventHandler( "refreshPartyStatus", SetupUIBindTextDelayed )
			f35_local5 = 1
		end
		f35_arg0:addElement( f35_local6 )
	end
	if f35_local5 > 0 then
		local f35_local6 = LUI.UITimer.new( f35_local5, "refreshPartyStatus" )
		f35_local6.id = "partyStatusTimer"
		f35_arg0:addElement( f35_local6 )
	end
end

LUI.MenuTemplate.RefreshFriendsWidget = function ( f36_arg0 )
	if f36_arg0.friendsWidget then
		f36_arg0.friendsWidget:processEvent( {
			name = "live_connection"
		} )
	end
end

LUI.MenuTemplate.AddMapDisplay = function ( f37_arg0, f37_arg1 )
	local f37_local0 = f37_arg1()
	f37_local0.parentList = f37_arg0.list
	f37_arg0:AddSpacing( 13 )
	f37_arg0.list:addElement( f37_local0 )
	f37_local0:Refresh()
	f37_arg0.mapDisplay = f37_local0
end

LUI.MenuTemplate.AddRotateHelp = function ( f38_arg0 )
	if Engine.IsConsoleGame() or Engine.IsGamepadEnabled() then
		f38_arg0:AddHelp( LUI.ButtonHelperText.CommonEvents.addRightStickButton )
	end
end

LUI.MenuTemplate.new = function ( f39_arg0, f39_arg1 )
	assert( f39_arg0 ~= nil )
	if not f39_arg1 then
		f39_arg1 = {}
	end
	if GameX.IsPracticeRound() or GameX.IsSplitscreen() then
		f39_arg1.do_not_add_friends_helper = true
	end
	local f39_local0 = CoD.CreateState( DesignGridDims.horz_gutter, DesignGridDims.vert_gutter, -DesignGridDims.horz_gutter, -DesignGridDims.vert_gutter, CoD.AnchorTypes.All )
	f39_local0.alpha = f39_arg1.menu_alpha or 1
	local self = LUI.UIElement.new( f39_local0 )
	self:setClass( LUI.MenuTemplate )
	self:disableTreeFocus()
	self:registerEventHandler( "gain_focus", LUI.MenuTemplate.OnGainFocus )
	self.type = f39_arg0.type
	self.id = self.type .. "_container"
	self:InitInGameBkg( self.type, f39_arg1.no_distortion )
	if f39_arg1.menu_bg_state then
		self:AddOptionalBackground( f39_arg1.menu_bg_state )
	end
	self:AddTitle( Engine.Localize( f39_arg1.menu_title ), f39_arg1.uppercase_title, f39_arg1.menu_title_width )
	local f39_local2 = LUI.MenuTemplate.ListTop
	if f39_arg1.menu_top_indent then
		f39_local2 = f39_local2 + f39_arg1.menu_top_indent
	end
	local f39_local3 = (f39_arg1.menu_height or 200) + f39_local2
	local f39_local4 = 0
	local f39_local5 = f39_arg1.menu_width
	if not f39_local5 then
		f39_local5 = CoD.DesignGridHelper( 5, 1 )
	end
	local f39_local6 = CoD.CreateState( f39_local4, f39_local2, f39_local5 + f39_local4, f39_local3, CoD.AnchorTypes.TopLeft )
	if f39_arg1.spacing then
		f39_local6.spacing = f39_arg1.spacing
	end
	local f39_local7 = nil
	if f39_arg1.subContainer then
		local subContainer = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
		subContainer.id = self.type .. "_sub_container"
		self:addElement( subContainer )
		self.subContainer = subContainer
		
		f39_local7 = subContainer
	else
		f39_local7 = self
	end
	local f39_local9 = nil
	if f39_arg1.fixedRendererDataProvider and f39_arg1.fixedRendererChildBuilder then
		local subContainer = nil
		if f39_arg1.fixedRendererChildCount then
			subContainer = f39_arg1.fixedRendererChildCount
		else
			subContainer = 15
			if f39_arg1.scrollInSplitscreen and GameX.IsSplitscreen() then
				subContainer = 7
				f39_local6.bottom = f39_local2 + 265
			end
		end
		f39_local9 = LUI.MenuBuilder.BuildAddChild( f39_local7, {
			type = "UIVerticalNetworkedFixedRendererList",
			id = self.type .. "_list",
			states = {
				default = f39_local6
			},
			properties = {
				exclusiveController = f39_arg1.exclusiveController,
				listChildrenCount = subContainer,
				dataProvider = f39_arg1.fixedRendererDataProvider,
				childBuilder = f39_arg1.fixedRendererChildBuilder,
				allowPagedScrolling = f39_arg1.allowPagedScrolling,
				autoScroll = LUI.AutoScroll.AnchoredEdges,
				autoScrollTime = 50
			}
		} )
	elseif f39_arg1.scrollInSplitScreen and GameX.IsSplitscreen() then
		f39_local6.bottom = f39_local2 + 265
		f39_local9 = LUI.UIScrollingVerticalList.new( f39_local6, nil, {
			use_arrows = true,
			sendScrollEvents = true,
			autoScroll = LUI.AutoScroll.AnchoredEdges,
			autoScrollTime = 200
		} )
		f39_local9.id = self.type .. "_list"
		f39_local7:addElement( f39_local9 )
	else
		f39_local9 = LUI.UIVerticalList.new( f39_local6 )
		f39_local9.id = self.type .. "_list"
		f39_local7:addElement( f39_local9 )
	end
	f39_local9.buttonCount = 0
	self.list = f39_local9
	local subContainer = LUI.MenuBuilder.BuildAddChild( self, {
		type = "button_helper_text_main",
		id = self.type .. "_help"
	} )
	self.help = subContainer:getFirstDescendentById( "container" )
	if (Engine.IsMultiplayer() or Engine.InFrontend()) and (not f39_arg1.do_not_add_friends_helper or f39_arg1.do_not_add_friends_helper ~= true) then
		self.friendsWidget = LUI.MenuBuilder.BuildAddChild( self, {
			type = "online_friends_widget",
			id = "online_friends_widget_id"
		} )
	end
	local f39_local10 = Engine.GetDvarInt( "virtualLobbyMode" )
	if f39_local10 == VirtualLobbyModes.LUI_MODE_LOBBY or f39_local10 == VirtualLobbyModes.LUI_MODE_CAO or f39_local10 == VirtualLobbyModes.LUI_MODE_CLANPROFILE then
		if not Engine.IsConsoleGame() and Engine.InFrontend() then
			self:addElement( VLobbyCharRotArea( nil, {
				isCao = f39_local10 == VirtualLobbyModes.LUI_MODE_CAO
			} ) )
		end
		if Engine.GetDvarBool( "virtualLobbyActive" ) then
			self:AddRotateHelp()
		else
			self:registerDvarHandler( "virtualLobbyActive", function ( f40_arg0, f40_arg1 )
				if f40_arg1.value and f40_arg1.value > 0 then
					f40_arg0:AddRotateHelp()
				end
			end )
		end
	end
	local f39_local11 = f39_arg1.partyStatusAboveHelp
	local f39_local12 = LUI.FlowManager.IsInStack
	local f39_local13 = Engine.GetLuiRoot()
	if f39_local12( f39_local13.flowManager, "menu_xboxlive_lobby" ) then
		self:AddPartyStatus( nil, nil, f39_local11 )
	else
		f39_local12 = LUI.FlowManager.IsInStack
		f39_local13 = Engine.GetLuiRoot()
		if not f39_local12( f39_local13.flowManager, "menu_xboxlive_privatelobby" ) then
			f39_local12 = LUI.FlowManager.IsInStack
			f39_local13 = Engine.GetLuiRoot()
			if f39_local12( f39_local13.flowManager, "menu_systemlink" ) then
			
			else
				return self
			end
		end
		self:AddPartyStatus( true, true, f39_local11 )
	end
	return self
end

LockTable( _M )
