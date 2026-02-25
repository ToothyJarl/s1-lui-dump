CoD.MFTabManager = {}
CoD.MFTabManager.LeftShoulderActionSFX = CoD.SFX.TabLeft
CoD.MFTabManager.RightShoulderActionSFX = CoD.SFX.TabRight
CoD.MFTabManager.TabHeight = 28
CoD.MFTabManager.AnimationTime = 0
local f0_local0 = function ( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4, f1_arg5 )
	local f1_local0 = Engine.IsZombiesMode() and CoD.TextSettings.zmHeaderFont or CoD.TextSettings.TitleFontSmall
	local f1_local1
	if f1_arg3 then
		f1_local1 = f1_arg3.Font
		if not f1_local1 then
		
		else
			local f1_local2
			if f1_arg3 then
				f1_local2 = f1_arg3.Height
				if not f1_local2 then
				
				else
					local f1_local3 = f1_arg4 or 30
					local f1_local4 = {}
					f1_local4 = GetTextDimensions( Engine.ToUpperCase( Engine.Localize( f1_arg1 ) ), f1_local1, f1_local2 )
					local f1_local5 = f1_local4[3]
					local f1_local6 = f1_arg0.tabWidth
					if f1_local6 == nil then
						f1_local6 = f1_local5 + f1_local3
					end
					local self = LUI.UIElement.new( {
						leftAnchor = true,
						rightAnchor = false,
						left = 0,
						right = f1_local6,
						topAnchor = true,
						bottomAnchor = false,
						top = 0,
						bottom = f1_arg5 or CoD.MFTabManager.TabHeight
					} )
					f1_arg0.tabHeaderPane:addElement( self )
					local f1_local8 = CoD.CreateState( 1, 1, -1, -1, CoD.AnchorTypes.All )
					f1_local8.material = RegisterMaterial( "white" )
					f1_local8.color = Colors.black
					f1_local8.alpha = 0.3
					
					local colorFill = LUI.UIImage.new( f1_local8 )
					colorFill.id = "color_fill_id"
					colorFill:registerAnimationState( "selected", {
						color = Colors.white,
						alpha = 0.25
					} )
					colorFill:registerAnimationState( "mouseover", {
						color = Colors.white,
						alpha = 0.1
					} )
					self:addElement( colorFill )
					self.colorFill = colorFill
					
					local titleBox = LUI.UIText.new( {
						leftAnchor = false,
						rightAnchor = false,
						left = -1,
						right = 1,
						topAnchor = false,
						bottomAnchor = false,
						top = -f1_local2 / 2 + 2,
						bottom = f1_local2 / 2 + 2,
						font = f1_local1,
						color = Colors.s1.text_unfocused,
						alpha = 1
					} )
					titleBox:registerAnimationState( "selected", {
						alpha = 1,
						color = Colors.s1.text_focused
					} )
					titleBox:registerAnimationState( "mouseover", {
						alpha = 0.85,
						color = Colors.s1.text_focused
					} )
					titleBox:registerAnimationState( "disabled", {
						alpha = 0.35,
						color = Colors.white
					} )
					titleBox:setText( Engine.Localize( f1_arg1 ) )
					titleBox:setTextStyle( CoD.TextStyle.ForceUpperCase )
					titleBox.titleWidth = f1_local6
					self:addElement( titleBox )
					self.titleBox = titleBox
					
					f1_arg0.totalWidth = f1_arg0.totalWidth + f1_local6
					return self
				end
			end
			f1_local2 = f1_local0.Height
		end
	end
	f1_local1 = f1_local0.Font
end

CoD.MFTabManager.SetCentered = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg0.totalWidth / 2
	f2_arg0:registerAnimationState( "current", CoD.CreateState( -f2_local0, f2_arg1, f2_local0, nil, CoD.AnchorTypes.Top ) )
	f2_arg0:animateToState( "current" )
end

function AddTabIdx( f3_arg0, f3_arg1 )
	f3_arg0.tabSelected = (f3_arg0.tabSelected - 1 + f3_arg1) % #f3_arg0.tabsList + 1
end

function ChangeTab( f4_arg0, f4_arg1 )
	if #f4_arg0.tabsList < 2 then
		return false
	elseif f4_arg0.disableTabChangeFunc and f4_arg0.disableTabChangeFunc() then
		return 
	end
	local f4_local0 = f4_arg0.tabSelected
	AddTabIdx( f4_arg0, f4_arg1 )
	while not f4_arg0.tabsList[f4_arg0.tabSelected].tabHeader.tabDisabled do
		return f4_arg0.tabSelected ~= f4_local0
	end
	return f4_arg0.tabSelected ~= f4_local0
end

CoD.MFTabManager.buttonLeftShoulder = function ( f5_arg0, f5_arg1 )
	if f5_arg0.m_enabled == false then
		return 
	elseif LUI.FlowManager.IsTopMenuModal() then
		return 
	elseif f5_arg0 ~= nil and ChangeTab( f5_arg0, -1 ) then
		Engine.PlaySound( CoD.MFTabManager.LeftShoulderActionSFX )
		CoD.MFTabManager.LoadTab( f5_arg0, f5_arg1.controller, f5_arg0.tabSelected )
	end
end

CoD.MFTabManager.buttonRightShoulder = function ( f6_arg0, f6_arg1 )
	if f6_arg0.m_enabled == false then
		return 
	elseif LUI.FlowManager.IsTopMenuModal() then
		return 
	elseif f6_arg0 ~= nil and ChangeTab( f6_arg0, 1 ) then
		Engine.PlaySound( CoD.MFTabManager.RightShoulderActionSFX )
		CoD.MFTabManager.LoadTab( f6_arg0, f6_arg1.controller, f6_arg0.tabSelected )
	end
end

CoD.MFTabManager.TabClicked = function ( f7_arg0, f7_arg1 )
	if f7_arg0.m_enabled == false then
		return 
	else
		f7_arg0.tabSelected = f7_arg1.tabIndex
		CoD.MFTabManager.LoadTab( f7_arg0, f7_arg1.controller, f7_arg0.tabSelected )
	end
end

CoD.MFTabManager.Enable = function ( f8_arg0 )
	f8_arg0.m_enabled = true
end

CoD.MFTabManager.Disable = function ( f9_arg0 )
	f9_arg0.m_enabled = false
end

CoD.MFTabManager.new = function ( f10_arg0, f10_arg1, f10_arg2, f10_arg3, f10_arg4 )
	local self = LUI.UIElement.new( f10_arg1 )
	self.bumperButtonSize = f10_arg3 or 25
	self.hListPadding = f10_arg4 or 5
	self.tabContentPane = f10_arg0
	self.m_isHidden = f10_arg2
	self.m_enabled = true
	local f10_local1 = 0
	if Engine.IsCurrentGen() then
		f10_local1 = 20
	end
	local leftTopButtonBar = LUI.UIElement.new( CoD.CreateState( 0, 0, self.bumperButtonSize, self.bumperButtonSize, CoD.AnchorTypes.TopLeft ) )
	self:addElement( leftTopButtonBar )
	self.leftTopButtonBar = leftTopButtonBar
	
	local f10_local3 = CoD.CreateState( 0 - f10_local1, 0, 0, 0, CoD.AnchorTypes.All )
	f10_local3.font = CoD.TextSettings.BodyFont.Font
	f10_local3.alignment = LUI.Alignment.Center
	local f10_local4 = LUI.UIText.new( f10_local3 )
	f10_local4.id = "left_bumper_text_id"
	leftTopButtonBar:addElement( f10_local4 )
	f10_local4:setText( CoD.UsingController() and Engine.Localize( "LUA_MENU_PAD_LEFT_SHOULDER_BUTTON" ) or "" )
	leftTopButtonBar:addElement( MBh.NewButtonPrompt( "shoulderl", "", self, "aar_button_prompt_shoulderl", nil, nil, true ) )
	self:registerEventHandler( "aar_button_prompt_shoulderl", CoD.MFTabManager.buttonLeftShoulder )
	
	local rightTopButtonBar = LUI.UIElement.new( CoD.CreateState( -self.bumperButtonSize, 0, 0, self.bumperButtonSize, CoD.AnchorTypes.TopRight ) )
	self:addElement( rightTopButtonBar )
	self.rightTopButtonBar = rightTopButtonBar
	
	f10_local3 = CoD.CreateState( 0, 0, 0 + f10_local1, 0, CoD.AnchorTypes.All )
	f10_local3.font = CoD.TextSettings.BodyFont.Font
	f10_local3.alignment = LUI.Alignment.Center
	local f10_local6 = LUI.UIText.new( f10_local3 )
	f10_local6.id = "right_bumper_text_id"
	rightTopButtonBar:addElement( f10_local6 )
	f10_local6:setText( CoD.UsingController() and Engine.Localize( "LUA_MENU_PAD_RIGHT_SHOULDER_BUTTON" ) or "" )
	rightTopButtonBar:addElement( MBh.NewButtonPrompt( "shoulderr", "", self, "aar_button_prompt_shoulderr", nil, nil, true ) )
	self:registerEventHandler( "aar_button_prompt_shoulderr", CoD.MFTabManager.buttonRightShoulder )
	if CoD.isPC then
		self:registerEventHandler( "tab_clicked", CoD.MFTabManager.TabClicked )
	end
	if self.m_isHidden == true then
		rightTopButtonBar:setAlpha( 0 )
		leftTopButtonBar:setAlpha( 0 )
	end
	f10_local3 = CoD.CreateState( self.bumperButtonSize + self.hListPadding, 0, -self.bumperButtonSize - self.hListPadding, 0, CoD.AnchorTypes.All )
	local tabHeaderPane
	if f10_arg2 then
		tabHeaderPane = 0
		if not tabHeaderPane then
		
		else
			f10_local3.alpha = tabHeaderPane
			
			tabHeaderPane = LUI.UIHorizontalList.new( f10_local3 )
			self:addElement( tabHeaderPane )
			self.tabHeaderPane = tabHeaderPane
			
			self.addTab = CoD.MFTabManager.AddTab
			self.refreshTab = CoD.MFTabManager.Refresh
			self.loadTab = CoD.MFTabManager.LoadTab
			self.setTabSpacing = CoD.MFTabManager.SetTabSpacing
			self.setTabAlignment = CoD.MFTabManager.SetTabAlignment
			self.keepRightBumperAlignedToHeader = CoD.MFTabManager.KeepRightBumperAlignedToHeader
			self.enable = CoD.MFTabManager.Enable
			self.disable = CoD.MFTabManager.Disable
			self.tabSelected = 1
			self.totalWidth = self.bumperButtonSize * 2
			return self
		end
	end
	tabHeaderPane = 1
end

CoD.MFTabManager.SetTabSpacing = function ( f11_arg0, f11_arg1 )
	f11_arg0.tabHeaderPane:registerAnimationState( "default", {
		spacing = f11_arg1
	} )
	f11_arg0.tabHeaderPane:animateToState( "default" )
end

CoD.MFTabManager.SetTabAlignment = function ( f12_arg0, f12_arg1 )
	f12_arg0.tabHeaderPane:registerAnimationState( "default", {
		alignment = f12_arg1
	} )
	f12_arg0.tabHeaderPane:animateToState( "default" )
end

CoD.MFTabManager.KeepRightBumperAlignedToHeader = function ( f13_arg0, f13_arg1 )
	f13_arg0.tabHeaderPane.rightBumperAlignedToHeader = f13_arg1
end

CoD.MFTabManager.RefeshRightBumperAlignment = function ( f14_arg0 )
	if f14_arg0.tabHeaderPane.rightBumperAlignedToHeader ~= nil and f14_arg0.tabHeaderPane.rightBumperAlignedToHeader == true then
		local f14_local0 = 0
		for f14_local1 = 1, #f14_arg0.tabsList, 1 do
			f14_local0 = f14_local0 + f14_arg0.tabsList[f14_local1].tabHeader.titleBox.titleWidth
		end
		local f14_local1 = f14_arg0.bumperButtonSize + f14_arg0.hListPadding + f14_local0 + f14_arg0.hListPadding
		f14_arg0.rightTopButtonBar:setLeftRight( true, false, f14_local1, f14_local1 + f14_arg0.bumperButtonSize )
	end
end

CoD.MFTabManager.popupActive = function ( f15_arg0, f15_arg1 )
	f15_arg0.m_ignoreMouseFocus = true
end

CoD.MFTabManager.popupInactive = function ( f16_arg0, f16_arg1 )
	f16_arg0.m_ignoreMouseFocus = nil
end

CoD.MFTabManager.AddTab = function ( f17_arg0, f17_arg1, f17_arg2, f17_arg3, f17_arg4, f17_arg5, f17_arg6, f17_arg7 )
	if f17_arg0.tabsList == nil then
		f17_arg0.tabsList = {}
	end
	if f17_arg4 == nil then
		f17_arg4 = false
	end
	local f17_local0 = {
		tabCreatorFn = f17_arg3,
		tabHeader = f0_local0( f17_arg0, f17_arg2, f17_arg4, f17_arg5, f17_arg6, f17_arg7 )
	}
	table.insert( f17_arg0.tabsList, f17_local0 )
	f17_local0.tabIndex = table.getn( f17_arg0.tabsList )
	if CoD.isPC then
		f17_local0.tabHeader:setHandleMouse( true )
		f17_local0.tabHeader:registerEventHandler( "mouseenter", CoD.MFTabManager.TabHeader_MouseEnter )
		f17_local0.tabHeader:registerEventHandler( "mouseleave", CoD.MFTabManager.TabHeader_MouseLeave )
		f17_local0.tabHeader:registerEventHandler( "leftmousedown", CoD.MFTabManager.TabHeader_LeftMouseDown )
		f17_local0.tabHeader:registerEventHandler( "popup_active", CoD.MFTabManager.popupActive )
		f17_local0.tabHeader:registerEventHandler( "popup_inactive", CoD.MFTabManager.popupInactive )
		f17_local0.tabHeader.id = "MFTabHeader"
		f17_local0.tabHeader.index = #f17_arg0.tabsList
	end
	CoD.MFTabManager.RefeshRightBumperAlignment( f17_arg0 )
	return f17_local0.tabIndex
end

CoD.MFTabManager.DisableTab = function ( f18_arg0, f18_arg1 )
	local f18_local0 = f18_arg0.tabsList[f18_arg1].tabHeader
	f18_local0.titleBox:animateToState( "disabled", 0 )
	f18_local0.tabDisabled = true
end

CoD.MFTabManager.Refresh = function ( f19_arg0, f19_arg1 )
	CoD.MFTabManager.LoadTab( f19_arg0, f19_arg1, f19_arg0.tabSelected )
end

CoD.MFTabManager.LoadTab = function ( f20_arg0, f20_arg1, f20_arg2 )
	f20_arg0.tabSelected = f20_arg2
	if f20_arg0.tabCreated ~= nil then
		f20_arg0.tabCreated:processEvent( {
			name = "close_tab"
		} )
		f20_arg0.tabCreated:close()
	end
	collectgarbage( "collect" )
	collectgarbage( "collect" )
	f20_arg0.tabCreated = f20_arg0.tabsList[f20_arg2]:tabCreatorFn( f20_arg1 )
	if f20_arg0.shutdown then
		return 
	elseif f20_arg0.tabCreated ~= nil and (f20_arg0.m_isHidden == nil or f20_arg0.m_isHidden == false) then
		f20_arg0.tabContentPane:addElement( f20_arg0.tabCreated )
		f20_arg0.tabCreated:processEvent( {
			name = "tab_changed"
		} )
	end
	if f20_arg0.currentTabHeader ~= nil then
		f20_arg0.currentTabHeader.isCurrentlySelected = false
		f20_arg0.currentTabHeader.titleBox:animateToState( "default", CoD.MFTabManager.AnimationTime )
		f20_arg0.currentTabHeader.colorFill:animateToState( "default", CoD.MFTabManager.AnimationTime )
	end
	f20_arg0.currentTabHeader = f20_arg0.tabsList[f20_arg2].tabHeader
	f20_arg0.currentTabHeader.isCurrentlySelected = true
	f20_arg0.currentTabHeader.titleBox:animateToState( "selected", CoD.MFTabManager.AnimationTime )
	f20_arg0.currentTabHeader.colorFill:animateToState( "selected", CoD.MFTabManager.AnimationTime )
	f20_arg0:dispatchEventToParent( {
		name = "tab_changed",
		tabIndex = f20_arg0.tabSelected
	} )
end

CoD.MFTabManager.TabHeader_MouseEnter = function ( f21_arg0, f21_arg1 )
	if not f21_arg0.isCurrentlySelected and not f21_arg0.tabDisabled then
		f21_arg0.titleBox:animateToState( "mouseover", CoD.MFTabManager.AnimationTime )
		f21_arg0.colorFill:animateToState( "mouseover", CoD.MFTabManager.AnimationTime )
		CoD.StartEventSound()
		CoD.PlayEventSound( CoD.SFX.MouseOver, 10 )
		CoD.EndEventSound()
	end
end

CoD.MFTabManager.TabHeader_MouseLeave = function ( f22_arg0, f22_arg1 )
	if not f22_arg0.isCurrentlySelected and not f22_arg0.tabDisabled then
		f22_arg0.titleBox:animateToState( "default", CoD.MFTabManager.AnimationTime )
		f22_arg0.colorFill:animateToState( "default", CoD.MFTabManager.AnimationTime )
	end
end

CoD.MFTabManager.TabHeader_LeftMouseDown = function ( f23_arg0, f23_arg1 )
	if not f23_arg0.isCurrentlySelected and not f23_arg0.tabDisabled then
		Engine.PlaySound( CoD.SFX.MouseClick )
		f23_arg0:dispatchEventToParent( {
			name = "tab_clicked",
			controller = f23_arg1.controller,
			tabIndex = f23_arg0.index
		} )
	end
end

function MFTabManagerType( f24_arg0, f24_arg1 )
	local f24_local0 = CoD.MFTabManager.new( nil, f24_arg0.states.default, false )
	f24_local0:keepRightBumperAlignedToHeader( true )
	f24_local0.tabWidth = f24_arg1.tabWidth
	return f24_local0
end

LUI.MenuBuilder.registerType( "MFTabManager", MFTabManagerType )
