local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
LUI.MPNewItemsCard = InheritFrom( LUI.UIElement )
LUI.MPNewItemsCard.Refresh = function ( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = nil
	local f1_local1 = false
	if f1_arg1 then
		if f1_arg1.lootType == ItemTypes.SupplyDrop then
			f1_local0 = LUI.InventoryUtils.GetLootData( nil, f1_arg1.lootType, {
				spid = f1_arg1.spid,
				quantity = f1_arg1.quantity,
				origin = f1_arg1.origin
			} )
			if f1_arg1.spid == nil then
				f1_arg2 = true
				f1_local1 = true
				f1_local0.quantity = nil
			elseif not f1_arg0.opening and not Engine.Loot_IsSupplyPackageReadyToBeOpen( f1_arg0.list.controller, f1_arg1.spid, f1_arg1.origin ) then
				f1_arg2 = true
				f1_local1 = true
			end
		else
			f1_local0 = LUI.InventoryUtils.GetLootData( f1_arg1.guid, f1_arg1.lootType, {
				Type = f1_arg1.Type,
				ItemId = f1_arg1.ItemId
			} )
		end
		f1_local0.isOverflow = f1_local0.isOverflow or f1_arg1.isOverflow
		LUI.LootDetailsPanel.Update( f1_arg0.detailsPanel, f1_local0 )
	else
		LUI.LootDetailsPanel.Update( f1_arg0.detailsPanel, nil )
	end
	f1_arg0.lootData = f1_local0
	if f1_arg1 ~= nil then
		if f1_arg2 then
			f1_arg0:FadeInOut( true )
			local f1_local2 = f1_arg0.loadingAnimation
			local f1_local3 = f1_local2
			f1_local2 = f1_local2.animateToState
			local f1_local4
			if f1_local1 then
				f1_local4 = "default"
				if not f1_local4 then
				
				else
					f1_local2( f1_local3, f1_local4 )
				end
			end
			f1_local4 = "hidden"
		end
	elseif f1_arg2 then
		f1_arg0:FadeInOut( false )
		f1_arg0.loadingAnimation:animateToState( "hidden" )
	end
end

LUI.MPNewItemsCard.ShowBinkImage = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4 )
	local f2_local0 = CoD.CreateState( f2_arg1, f2_arg2, f2_arg1 + f2_arg3, f2_arg2 + f2_arg4, CoD.AnchorTypes.None )
	f2_local0.material = RegisterMaterial( "cinematic_add" )
	f2_local0.alpha = 1
	f2_arg0.lootReveal:registerAnimationState( "animate", f2_local0 )
	f2_arg0.lootReveal:animateToState( "animate" )
end

LUI.MPNewItemsCard.HideBinkImage = function ( f3_arg0 )
	f3_arg0.lootReveal:animateToState( "hidden" )
end

LUI.MPNewItemsCard.SetDoingReveal = function ( f4_arg0, f4_arg1 )
	f4_arg0.doingReveal = f4_arg1
end

LUI.MPNewItemsCard.FadeInOut = function ( f5_arg0, f5_arg1, f5_arg2, f5_arg3 )
	if f5_arg0.doingReveal and not f5_arg2 then
		return 
	end
	local f5_local0 = "hidden"
	if f5_arg1 then
		f5_local0 = "visible"
		if f5_arg0.lootData and f5_arg0.lootData.lootType == ItemTypes.SupplyDrop then
			if f5_arg0.lootData.spid == nil then
				f5_local0 = "loading"
			elseif not f5_arg0.opening and not Engine.Loot_IsSupplyPackageReadyToBeOpen( f5_arg0.list.controller, f5_arg0.lootData.spid, f5_arg0.lootData.origin ) then
				f5_local0 = "loading"
			end
		end
	end
	f5_arg0.contentContainer:animateToState( f5_local0, f5_arg3 )
end

LUI.MPNewItemsCard.new = function ( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = CoD.CreateState( f6_arg0, 0, f6_arg0, 0, CoD.AnchorTypes.TopLeft )
	f6_local0.alpha = 1
	local self = LUI.UIElement.new( f6_local0 )
	self:setClass( LUI.MPNewItemsCard )
	local f6_local2 = f6_arg1 / 2
	local f6_local3 = f6_arg2 / 2
	local f6_local4 = CoD.CreateState( -f6_local2, -f6_local3, f6_local2, f6_local3, CoD.AnchorTypes.All )
	f6_local4.alpha = 1
	
	local contentContainer = LUI.UIElement.new( f6_local4 )
	contentContainer:registerAnimationState( "visible", f6_local4 )
	contentContainer:registerAnimationState( "loading", {
		alpha = 0.5
	} )
	contentContainer:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:addElement( contentContainer )
	self.contentContainer = contentContainer
	
	self.detailsPanel = LUI.LootDetailsPanel.new( 0, 0, f6_arg2, f6_arg1, LUI.LootDetailsPanel.Style.NewItemPanel )
	contentContainer:addElement( self.detailsPanel )
	local f6_local6 = LUI.MenuBuilder.BuildAddChild( self.detailsPanel, {
		type = "loading_animation_widget"
	} )
	self.loadingAnimation = f6_local6
	f6_local6:registerAnimationState( "hidden", {
		alpha = 0
	} )
	f6_local6:animateToState( "hidden" )
	
	local lootReveal = LUI.UIImage.new()
	lootReveal:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:addElement( lootReveal )
	self.lootReveal = lootReveal
	
	return self
end

LockTable( _M )
