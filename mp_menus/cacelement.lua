LUI.CacElement = InheritFrom( LUI.UIBackgroundPanel )
LUI.CacElement.Visibility = {
	Visible = 1,
	Disabled = 2,
	Hidden = 3
}
LUI.CacElement.SubTextFont = CoD.TextSettings.TitleFontTinyBold
LUI.CacElement.RefreshButtonMessagingIcon = function ( f1_arg0, f1_arg1, f1_arg2, f1_arg3 )
	local f1_local0
	if f1_arg3.buttonLocked == f1_arg2.buttonLocked and f1_arg3.wildcardLocked == f1_arg2.wildcardLocked and f1_arg3.hasNew == f1_arg2.hasNew and f1_arg3.wildcardEquipped == f1_arg2.wildcardEquipped and f1_arg3.restricted == f1_arg2.restricted then
		f1_local0 = false
	else
		f1_local0 = true
	end
	if f1_arg0.buttonMessagingIcon and f1_local0 then
		local f1_local1 = "default"
		if f1_arg0.allowLockIcon and (f1_arg2.buttonLocked or f1_arg2.wildcardLocked) then
			f1_local1 = "locked"
		elseif f1_arg0.allowRestrictIcon and f1_arg2.restricted then
			f1_local1 = "restricted"
		elseif f1_arg0.allowWildcardIcon and f1_arg2.wildcardNeeded and f1_arg2.wildcardNeeded ~= "" and not f1_arg2.wildcardEquipped then
			f1_local1 = "wildcard_needed"
		elseif f1_arg0.allowNewIcon and f1_arg2.hasNew then
			f1_local1 = "has_new"
		end
		f1_arg0.buttonMessagingIcon:animateToState( f1_local1 )
	end
end

LUI.CacElement.RefreshInventoryCard = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3 )
	if f2_arg0.inventoryCard and f2_arg2.unlockRef ~= f2_arg3.unlockRef then
		local f2_local0 = nil
		if f2_arg2.unlockRef then
			local f2_local1 = Engine.TableLookup( UnlockTable.File, UnlockTable.Cols.ItemId, f2_arg2.unlockRef, UnlockTable.Cols.Type )
			if f2_local1 and f2_local1 ~= "" and f2_arg2.unlockRef and f2_arg2.unlockRef ~= "" then
				f2_local0 = LUI.InventoryUtils.GetLootData( nil, nil, {
					Type = f2_local1,
					ItemId = f2_arg2.unlockRef
				} )
			end
			if f2_local0 and f2_arg2.material then
				f2_local0.image = f2_arg2.material
			end
		end
		LUI.InventoryCard.SetData( f2_arg0.inventoryCard, f2_local0 )
	end
end

LUI.CacElement.GetVisibility = function ( f3_arg0 )
	local f3_local0 = LUI.CacElement.Visibility.Visible
	if f3_arg0.elementHidden then
		f3_local0 = LUI.CacElement.Visibility.Hidden
	elseif f3_arg0.elementDisabled then
		f3_local0 = LUI.CacElement.Visibility.Disabled
	end
	return f3_local0
end

LUI.CacElement.HandleElementVisibility = function ( f4_arg0, f4_arg1, f4_arg2 )
	local f4_local0 = LUI.CacElement.GetVisibility( f4_arg1 )
	if f4_local0 ~= LUI.CacElement.GetVisibility( f4_arg2 ) then
		if f4_local0 == LUI.CacElement.Visibility.Visible then
			f4_arg0:dispatchEventToChildren( {
				name = "enable"
			} )
			f4_arg0:animateToState( "default" )
		elseif f4_local0 == LUI.CacElement.Visibility.Disabled then
			f4_arg0:dispatchEventToChildren( {
				name = "disable"
			} )
			f4_arg0:animateToState( "disabled" )
		else
			f4_arg0:dispatchEventToChildren( {
				name = "disable"
			} )
			f4_arg0:animateToState( "hidden" )
		end
		f4_arg0.m_ignoreMouseFocus = f4_local0 == LUI.CacElement.Visibility.Hidden
	end
end

LUI.CacElement.Refresh = function ( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = f5_arg0.dataProvider( f5_arg1 )
	local f5_local1 = f5_arg0.props or {}
	if f5_local0.label ~= f5_local1.label then
		if f5_arg0.text then
			f5_arg0.text:setText( f5_local0.label )
		elseif f5_arg0.linkedLabel then
			f5_arg0.linkedLabel:setText( f5_local0.label )
			if f5_local0.elementDisabled then
				f5_arg0.linkedLabel:setAlpha( 0.5 )
			else
				f5_arg0.linkedLabel:setAlpha( 1 )
			end
		end
	end
	if f5_local0.subtitle ~= f5_local1.subtitle and f5_arg0.subtitle then
		f5_arg0.subtitle:setText( f5_local0.subtitle )
	end
	LUI.CacElement.RefreshButtonMessagingIcon( f5_arg0, f5_arg1, f5_local0, f5_local1 )
	LUI.CacElement.HandleElementVisibility( f5_arg0, f5_local0, f5_local1 )
	LUI.CacElement.RefreshInventoryCard( f5_arg0, f5_arg1, f5_local0, f5_local1 )
	f5_arg0.props = f5_local0
	f5_arg0.overloaded = f5_arg2
end

LUI.CacElement.AddInventoryCard = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5, f6_arg6 )
	if f6_arg0.inventoryCard then
		f6_arg0.inventoryCard:close()
	end
	local f6_local0 = LUI.InventoryCard.new( f6_arg1, f6_arg2, f6_arg3, f6_arg4, f6_arg5, f6_arg6 )
	f6_local0:registerAnimationState( "default", CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	f6_local0:animateToState( "default" )
	f6_arg0.inventoryCard = f6_local0
	f6_arg0:addElement( f6_local0 )
end

LUI.CacElement.AddRemovalPromptOverlay = function ( f7_arg0 )
	local f7_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f7_local0.alpha = 0
	local self = LUI.UIElement.new( f7_local0 )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	f7_arg0:addElement( self )
	self:registerEventHandler( "cac_element_focused", function ( element, event )
		if event.overloaded then
			element:animateToState( "visible" )
		else
			element:animateToState( "default" )
		end
	end )
	self:registerEventHandler( "cac_element_unfocused", MBh.AnimateToState( "default" ) )
	local f7_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f7_local2.color = Colors.s1.overload_red
	f7_local2.alpha = 0.25
	self:addElement( LUI.UIImage.new( f7_local2 ) )
	local f7_local3 = CoD.TextSettings.TitleFontMedium.Font
	local f7_local4 = CoD.TextSettings.TitleFontMedium.Height
	local f7_local5 = CoD.CreateState( 0, -f7_local4 * 0.5, 0, f7_local4 * 0.5, CoD.AnchorTypes.LeftRight )
	f7_local5.color = Colors.black
	f7_local5.alpha = 0.6
	self:addElement( LUI.UIImage.new( f7_local5 ) )
	local f7_local6 = CoD.CreateState( 0, -f7_local4 * 0.5, 0, f7_local4 * 0.5, CoD.AnchorTypes.LeftRight )
	f7_local6.color = Colors.s1.overload_red
	f7_local6.font = f7_local3
	local f7_local7 = RegisterMaterial( "s1_icon_trash" )
	local f7_local8, f7_local9 = GetMaterialDimensions( f7_local7 )
	self:addElement( LUI.UIImage.new( {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = f7_local4 * 2,
		height = f7_local4 * 2,
		material = f7_local7,
		red = 1,
		green = 0,
		blue = 0,
		alpha = 0.5
	} ) )
	local f7_local10 = LUI.UIText.new( f7_local6 )
	self:addElement( f7_local10 )
	f7_local10:setText( Engine.Localize( CoD.UsingController() and ButtonMap.button_alt1.string or ButtonMap.button_alt1.keyboard_string ) )
end

LUI.CacElement.new = function ( f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4, f9_arg5 )
	if not f9_arg5 then
		f9_arg5 = {}
	end
	local f9_local0 = CoD.CreateState( f9_arg0, f9_arg1, f9_arg0 + f9_arg2, f9_arg1 + f9_arg3, CoD.AnchorTypes.TopLeft )
	if Engine.InFrontend() then
		f9_local0.depth = CoD.Depths.Default
	else
		f9_local0.depth = CoD.Depths.Default
	end
	f9_local0.alpha = 1
	local self = nil
	if f9_arg5.noBackground then
		self = LUI.UIElement.new( f9_local0 )
	else
		self = LUI.UIBackgroundPanel.new( f9_local0 )
	end
	if f9_arg5.addBorder then
		local f9_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f9_local2.material = RegisterMaterial( "white" )
		f9_local2.color = Colors.white
		f9_local2.alpha = 0.07
		f9_local2.depth = f9_local0.depth
		self:addElement( LUI.UIImage.new( f9_local2 ) )
		local f9_local3 = CoD.CreateState( 0, 1, 1, -1, CoD.AnchorTypes.TopBottomLeft )
		f9_local3.material = RegisterMaterial( "white" )
		f9_local3.color = Colors.white
		f9_local3.alpha = 0.35
		f9_local3.depth = f9_local0.depth
		self:addElement( LUI.UIImage.new( f9_local3 ) )
	end
	self:setClass( LUI.CacElement )
	self.width = f9_arg2
	self.height = f9_arg3
	self.dataProvider = f9_arg4
	self:registerAnimationState( "disabled", {
		alpha = 0.5
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	local f9_local2 = LUI.CacElement.AddInventoryCard
	local f9_local4 = self
	local f9_local3 = f9_arg5.inventoryCardStyle
	if not f9_local3 then
		f9_local3 = LUI.InventoryCard.Style.CacLayoutElement
	end
	f9_local2( f9_local4, f9_local3, "_" .. f9_arg0 .. "_" .. f9_arg1, f9_arg2, f9_arg3 )
	if not f9_arg5.noText then
		f9_local2 = CoD.TextSettings.TitleFontSmall
		f9_local4 = LUI.CacElement.SubTextFont
		f9_local3 = 4
		local f9_local5 = CoD.CreateState( f9_local3, f9_local3, 0, f9_local3 + f9_local2.Height, CoD.AnchorTypes.TopLeft )
		f9_local5.font = f9_local2.Font
		f9_local5.alignment = LUI.Alignment.Left
		f9_local5.alpha = 0.35
		self.text = LUI.UIText.new( f9_local5 )
		self:addElement( self.text )
		local f9_local6 = f9_local3 + f9_local2.Height - 2
		local f9_local7 = CoD.CreateState( f9_local3, f9_local6, 0, f9_local6 + f9_local4.Height, CoD.AnchorTypes.TopLeft )
		f9_local7.font = f9_local4.Font
		f9_local7.color = Colors.white
		f9_local7.alpha = 1
		f9_local7.alignment = LUI.Alignment.Left
		self.subtitle = LUI.UIText.new( f9_local7 )
		self:addElement( self.subtitle )
	end
	self.allowLockIcon = not f9_arg5.noLock
	self.allowRestrictIcon = not f9_arg5.noRestrict
	self.allowNewIcon = Engine.InFrontend()
	self.allowWildcardIcon = f9_arg5.addWildcardIcon
	if self.allowLockIcon or self.allowRestrictIcon or self.allowNewIcon or self.allowWildcardIcon then
		f9_local2 = 4
		f9_local4 = 20
		self.buttonMessagingIcon = LUI.UIImage.new()
		self.buttonMessagingIcon:registerAnimationState( "default", {
			alpha = 0
		} )
		if self.allowLockIcon then
			self.buttonMessagingIcon:registerAnimationState( "locked", {
				leftAnchor = false,
				topAnchor = false,
				rightAnchor = false,
				bottomAnchor = false,
				material = RegisterMaterial( "weapon_locked_pistol" ),
				width = 64,
				height = 64,
				alpha = 1
			} )
		end
		if self.allowRestrictIcon then
			self.buttonMessagingIcon:registerAnimationState( "restricted", {
				leftAnchor = false,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = false,
				left = -f9_local2 - f9_local4,
				top = f9_local2,
				right = -f9_local2,
				bottom = f9_local2 + f9_local4,
				material = RegisterMaterial( CoD.Material.RestrictedIcon ),
				alpha = 1
			} )
		end
		if self.allowNewIcon then
			self.buttonMessagingIcon:registerAnimationState( "has_new", {
				leftAnchor = false,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = false,
				left = -f9_local2 - f9_local4,
				top = f9_local2,
				right = -f9_local2,
				bottom = f9_local2 + f9_local4,
				material = RegisterMaterial( CoD.Material.NewSticker ),
				alpha = 1
			} )
		end
		if self.allowWildcardIcon then
			self.buttonMessagingIcon:registerAnimationState( "wildcard_needed", {
				leftAnchor = false,
				topAnchor = true,
				rightAnchor = true,
				bottomAnchor = false,
				left = -f9_local2 - f9_local4,
				top = f9_local2,
				right = -f9_local2,
				bottom = f9_local2 + f9_local4,
				material = RegisterMaterial( "s1_icon_wildcard" ),
				alpha = 1
			} )
		end
		self.buttonMessagingIcon:animateToState( "default" )
		self:addElement( self.buttonMessagingIcon )
	end
	return self
end

