LUI.CacScorestreakElement = InheritFrom( LUI.CacElement )
LUI.CacScorestreakElement.Refresh = function ( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = f1_arg0.dataProvider( f1_arg1 )
	local f1_local1 = f1_arg0.props or {}
	if f1_arg0.text and f1_local0.label ~= f1_local1.label then
		f1_arg0.text:setText( f1_local0.label )
	end
	if f1_arg0.streakName and f1_local0.streakName ~= f1_local1.streakName then
		f1_arg0.streakName:setText( f1_local0.streakName )
	end
	if f1_arg0.streakCost and f1_local0.streakCost ~= f1_local1.streakCost then
		f1_arg0.streakCost:setText( f1_local0.streakCost )
	end
	if f1_local0.modules == nil then
		f1_local0.modules = {}
	end
	if f1_local1.modules == nil then
		f1_local1.modules = {}
	end
	local f1_local2 = Cac.NumScorestreakModuleUnlocked( Cac.GetSelectedControllerIndex() )
	local f1_local3 = f1_local0.id ~= Cac.NullWeaponNames[f1_local0.weaponCategory]
	for f1_local4 = 1, 3, 1 do
		local f1_local7 = f1_local0.modules[f1_local4]
		if f1_local7 ~= f1_local1.modules[f1_local4] or f1_local0.id ~= f1_local1.id then
			if f1_arg0.showModuleLock and f1_local3 and f1_local2 < f1_local4 then
				f1_arg0.moduleIcons[f1_local4]:setImage( RegisterMaterial( "s1_icon_locked_full" ) )
				f1_arg0.moduleIcons[f1_local4]:setAlpha( 1 )
			end
			if f1_local7 == nil or f1_local7 == Cac.NullWeaponName_StreakModules then
				f1_arg0.moduleIcons[f1_local4]:setAlpha( 0 )
			end
			local f1_local8 = nil
			if f1_local0.moduleRestricted[f1_local4] then
				f1_local8 = RegisterMaterial( CoD.Material.RestrictedIcon )
			else
				f1_local8 = Cac.GetWeaponImage( "StreakModules", f1_local7 )
			end
			f1_arg0.moduleIcons[f1_local4]:setImage( f1_local8 )
			f1_arg0.moduleIcons[f1_local4]:setAlpha( 1 )
		end
	end
	LUI.CacElement.RefreshButtonMessagingIcon( f1_arg0, f1_arg1, f1_local0, f1_local1 )
	LUI.CacElement.HandleElementVisibility( f1_arg0, f1_local0, f1_local1 )
	local f1_local4 = f1_arg0.height * 0.3
	if f1_arg0.text == nil then
		f1_local4 = f1_arg0.height * 0.1
	end
	f1_arg0.inventoryCard:processEvent( {
		name = "refresh_image_states",
		size = math.min( f1_arg0.width, f1_arg0.height ) * 0.6,
		topAnchor = true,
		top = f1_local4
	} )
	LUI.CacElement.RefreshInventoryCard( f1_arg0, f1_arg1, f1_local0, f1_local1 )
	f1_arg0.props = f1_local0
	f1_arg0.overloaded = f1_arg2
end

local f0_local0 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg0:getParent()
	if f2_local0 and f2_local0.props then
		local f2_local1 = f2_local0.props.id
		if f2_local1 then
			f2_local1 = f2_local0.props.weaponCategory
			if f2_local1 then
				f2_local1 = f2_local0.props.id ~= Cac.NullWeaponNames[f2_local0.props.weaponCategory]
			end
		end
		if f2_local1 and not f2_arg1.overloaded and Cac.NumScorestreakModuleUnlocked( Cac.GetSelectedControllerIndex() ) > 0 then
			f2_arg0:animateToState( "visible" )
		else
			f2_arg0:animateToState( "default" )
		end
	end
end

LUI.CacScorestreakElement.new = function ( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5 )
	local f3_local0 = LUI.CacElement.new( f3_arg0, f3_arg1, f3_arg2, f3_arg3, f3_arg4, f3_arg5 )
	f3_local0:setClass( LUI.CacScorestreakElement )
	local f3_local1 = 5
	local f3_local2 = 7
	local f3_local3 = LUI.CacElement.SubTextFont
	local f3_local4 = f3_local3.Height
	if f3_arg5 then
		f3_local0.showModuleLock = f3_arg5.showModuleLock
	end
	if not f3_arg5 or not f3_arg5.noText then
		local f3_local5 = CoD.CreateState( f3_local1, f3_local2 + f3_local4, 0, f3_local2 + f3_local4 * 2, CoD.AnchorTypes.TopLeftRight )
		f3_local5.font = f3_local3.Font
		f3_local5.alignment = LUI.Alignment.Left
		f3_local5.color = Colors.white
		local streakName = LUI.UIText.new( f3_local5 )
		f3_local0:addElement( streakName )
		f3_local0.streakName = streakName
		
		local f3_local7 = CoD.CreateState( f3_local1, f3_local2 + f3_local4 * 2, 0, f3_local2 + f3_local4 * 3, CoD.AnchorTypes.TopLeftRight )
		f3_local7.font = f3_local3.Font
		f3_local7.alignment = LUI.Alignment.Left
		f3_local7.color = Colors.white
		local f3_local8 = LUI.UIText.new( f3_local7 )
		f3_local0:addElement( f3_local8 )
		f3_local0.streakCost = f3_local8
	end
	local f3_local5 = f3_arg2 / 3
	local streakName = GenericButtonSettings.Styles.FlatButton.height * 0.75
	if f3_arg5 and f3_arg5.noText then
		streakName = streakName * 0.8
	end
	local f3_local7 = streakName
	local f3_local8 = streakName * 1.3
	f3_local0.moduleIcons = {}
	for f3_local9 = 1, 3, 1 do
		if f3_arg5.addModuleBorder then
			f3_local0:addElement( LUI.UIImage.new( {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = true,
				left = -f3_local5 * f3_local9,
				width = f3_local5,
				height = f3_local8,
				color = Colors.white,
				alpha = 0.05
			} ) )
		end
		local f3_local12 = LUI.UIImage.new( {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = false,
			rightAnchor = true,
			left = -f3_local5 * f3_local9 + (f3_local5 - f3_local7) * 0.5,
			bottom = -4,
			width = f3_local7,
			height = streakName,
			alpha = 0
		} )
		f3_local0:addElement( f3_local12 )
		f3_local0.moduleIcons[f3_local9] = f3_local12
	end
	if f3_arg5.addModuleBorder then
		local f3_local9 = 1
		f3_local0:addElement( LUI.UIImage.new( {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			height = f3_local9,
			top = -f3_local8,
			left = 1,
			right = -1,
			color = Colors.white,
			alpha = 0.35
		} ) )
		for f3_local11 = 1, 2, 1 do
			f3_local0:addElement( LUI.UIImage.new( {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = false,
				width = f3_local9,
				height = f3_local8 - f3_local9 * 2,
				top = -f3_local8 + f3_local9,
				left = f3_local5 * f3_local11,
				color = Colors.white,
				alpha = 0.35
			} ) )
		end
	end
	f3_local9 = CoD.TextSettings.TitleFontTiny
	local f3_local10 = f3_local9.Height
	local f3_local11 = nil
	if Engine.IsCurrentGen() then
		f3_local11 = CoD.CreateState( 0, f3_local1 + 2, -f3_local1 + 2, f3_local1 + f3_local10 - 8 + 2, CoD.AnchorTypes.TopLeftRight )
	else
		f3_local11 = CoD.CreateState( 0, f3_local1, -f3_local1, f3_local1 + f3_local10, CoD.AnchorTypes.TopLeftRight )
	end
	f3_local11.font = f3_local9.Font
	f3_local11.alignment = LUI.Alignment.Right
	f3_local11.alpha = 0
	local f3_local13 = LUI.UIText.new( f3_local11 )
	f3_local0:addElement( f3_local13 )
	if CoD.UsingController() then
		f3_local13:setText( Engine.Localize( ButtonMap.button_alt2.string ) )
	else
		f3_local13:setText( Engine.Localize( ButtonMap.button_alt2.keyboard_string ) )
	end
	f3_local13:registerAnimationState( "visible", {
		alpha = 1
	} )
	f3_local13:registerEventHandler( "cac_element_focused", f0_local0 )
	f3_local13:registerEventHandler( "cac_element_unfocused", MBh.AnimateToState( "default" ) )
	return f3_local0
end

