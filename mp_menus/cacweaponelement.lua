LUI.CacWeaponElement = InheritFrom( LUI.CacElement )
LUI.CacWeaponElement.Refresh = function ( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = f1_arg0.dataProvider( f1_arg1 )
	local f1_local1 = f1_arg0.props or {}
	if f1_local0.weaponCategory ~= f1_local1.weaponCategory or f1_local0.id ~= f1_local1.id or f1_local0.camoImage ~= f1_local1.camoImage or f1_local0.reticleImage ~= f1_local1.reticleImage then
		local f1_local2 = nil
		local f1_local3 = Cac.GetWeaponGuid( f1_local0.weaponCategory, f1_local0.id )
		if f1_local3 then
			f1_local2 = LUI.InventoryUtils.GetLootData( f1_local3 )
			if f1_local2 then
				f1_local2.camoImage = f1_local0.camoImage
				f1_local2.reticleImage = f1_local0.reticleImage
			end
		end
		LUI.InventoryCard.SetData( f1_arg0.inventoryCard, f1_local2 )
	end
	LUI.CacElement.RefreshButtonMessagingIcon( f1_arg0, f1_arg1, f1_local0, f1_local1 )
	f1_arg0.props = f1_local0
	f1_arg0.overloaded = f1_arg2
end

LUI.CacWeaponElement.new = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5 )
	local f2_local0 = f2_arg5 or {
		noBackground = true,
		noImage = true,
		noText = true
	}
	local f2_local1 = LUI.CacElement.new( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_local0 )
	f2_local1:setClass( LUI.CacWeaponElement )
	if f2_arg5.disableMouseButton then
		f2_local1.inventoryCard:setHandleMouseButton( false )
	end
	if f2_local0.noText then
		LUI.InventoryCard.SetTitleVisibility( f2_local1.inventoryCard, false )
		LUI.InventoryCard.SetSubtitleVisibility( f2_local1.inventoryCard, false )
	end
	return f2_local1
end

LUI.CacWeaponElement.setWeaponSubtitleVisibility = function ( f3_arg0, f3_arg1 )
	LUI.InventoryCard.SetSubtitleVisibility( f3_arg0.inventoryCard, f3_arg1 )
end

