CoDPoints = {
	ConfigCache = nil,
	Visibility = {
		Visible = 0,
		Hidden = 1,
		ComingSoon = 2,
		SoldOut = 3
	},
	ErrorCode = {
		Success = 0,
		Unknown = 1,
		SoldOut = 2
	},
	BusyReason = {
		FetchingConfig = "LUA_MENU_RETRIEVING_INFO",
		FetchingSkus = "LUA_MENU_RETRIEVING_INFO",
		PurchasePending = "LUA_MENU_CODPOINT_PENDING_PURCHASE"
	}
}
local f0_local0 = function ()
	if not CoDPoints.ConfigCache then
		CoDPoints.ConfigCache = {}
		CoDPoints.ConfigCache.ConfigFetched = false
		CoDPoints.ConfigCache.ValidationToken = 1
		CoDPoints.ConfigCache.CategoryKeyMap = {}
		CoDPoints.ConfigCache.ProductKeyMap = {}
		CoDPoints.ConfigCache.ProductSkuMap = {}
		CoDPoints.ConfigCache.Categories = {}
		CoDPoints.ConfigCache.Products = {}
		CoDPoints.ConfigCache.IGSProducts = {}
	end
end

local f0_local1 = function ()
	CoDPoints.ConfigCache = nil
end

local f0_local2 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = CoDPoints.ConfigCache.ProductKeyMap[f3_arg0]
	local f3_local1 = CoDPoints.ConfigCache.ProductKeyMap[f3_arg1]
	local f3_local2
	if f3_local0 then
		f3_local2 = f3_local0.sortIndex
		if not f3_local2 then
		
		else
			local f3_local3
			if f3_local1 then
				f3_local3 = f3_local1.sortIndex
				if not f3_local3 then
				
				else
					return f3_local2 < f3_local3
				end
			end
			f3_local3 = 0
		end
	end
	f3_local2 = 0
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	if not f4_arg0 or not CoDPoints.ConfigCache then
		return nil
	end
	local f4_local0 = CoDPoints.ConfigCache.CategoryKeyMap[f4_arg0]
	if f4_local0 and f4_local0.validationToken ~= CoDPoints.ConfigCache.ValidationToken then
		f4_local0.demonwareFetched = false
	end
	if not f4_arg1 then
		if f4_local0 and f4_local0.demonwareFetched == false then
			local f4_local1 = {}
			local f4_local2 = Engine.Inventory_GetAllSKUIDs( f4_local0.category_id )
			for f4_local3 = 1, #f4_local2, 1 do
				local f4_local6 = CoDPoints.ConfigCache.ProductSkuMap[f4_local2[f4_local3]]
				if f4_local6 ~= nil then
					table.insert( f4_local1, f4_local6.key )
				end
			end
			table.sort( f4_local1, f0_local2 )
			f4_local0.products = f4_local1
			f4_local0.demonwareFetched = #f4_local0.products > 0
			if f4_local0.demonwareFetched then
				f4_local0.validationToken = CoDPoints.ConfigCache.ValidationToken
			end
		elseif f4_local0 == nil and Engine.IsDevelopmentBuild() then
			DebugPrint( "(CodPoints) WARNING: categoryKey ( '" .. f4_arg0 .. "' ) does not exist" )
		end
	end
	return f4_local0
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	if not f5_arg0 or not CoDPoints.ConfigCache then
		return nil
	end
	local f5_local0 = CoDPoints.ConfigCache.ProductKeyMap[f5_arg0]
	if f5_local0 and f5_local0.validationToken ~= CoDPoints.ConfigCache.ValidationToken then
		f5_local0.demonwareFetched = false
	end
	if not f5_arg1 then
		if f5_local0 and f5_local0.demonwareFetched == false then
			local f5_local1 = Engine.Inventory_GetSKUInfo( f5_local0.sku )
			if f5_local1 then
				local f5_local2 = {}
				if f5_local1.soldOut and f5_local0.visibility == CoDPoints.Visibility.Visible then
					f5_local0.visibility = CoDPoints.Visibility.SoldOut
				end
				for f5_local3 = 1, #f5_local1.prices, 1 do
					local f5_local6 = f5_local1.prices[f5_local3]
					f5_local2[f5_local6.currency] = f5_local6.value
				end
				f5_local0.items = f5_local1.items
				f5_local0.prices = f5_local2
				f5_local0.maxQuantity = f5_local1.maxQuantity
				f5_local0.demonwareFetched = true
				if f5_local0.demonwareFetched then
					f5_local0.validationToken = CoDPoints.ConfigCache.ValidationToken
				end
			end
		elseif f5_local0 == nil and Engine.IsDevelopmentBuild() then
			DebugPrint( "(CodPoints) WARNING: productKey ( '" .. f5_arg0 .. "' ) does not exist" )
		end
	end
	return f5_local0
end

CoDPoints.Enabled = function ( f6_arg0 )
	if Engine.GetDvarBool( "codPointStore_enabled" ) == false then
		return false
	end
	local f6_local0 = Engine.GetOnlineGame()
	if not f6_local0 then
		f6_local0 = Engine.GetDvarBool( "ui_onlineRequired" )
	end
	if not f6_local0 then
		return false
	elseif f6_arg0 ~= nil and Engine.IsConsoleGame() then
		if Engine.UserIsGuest( f6_arg0 ) then
			return false
		elseif Engine.IsPS3() and f6_arg0 ~= 0 then
			return false
		end
	end
	return true
end

CoDPoints.StartFetchConfig = function ()
	if not CoDPointStore.HasConfig() then
		CoDPointStore.RequestConfig()
	end
	return true
end

CoDPoints.CheckFetchConfig = function ()
	local f8_local0 = Engine.IsDevelopmentBuild()
	local f8_local1 = false
	if CoDPoints.ConfigCache and CoDPointStore.HasConfig() then
		if not CoDPoints.ConfigCache.ConfigFetched then
			local f8_local2 = CoDPointStore.GetCategoryList()
			for f8_local3 = 1, #f8_local2, 1 do
				local f8_local6 = f8_local2[f8_local3]
				if f8_local6.visibility ~= CoDPoints.Visibility.Hidden then
					local f8_local7 = {
						key = f8_local6.key,
						name = f8_local6.title,
						category_id = f8_local6.id,
						visibility = f8_local6.visibility,
						validationToken = CoDPoints.ConfigCache.ValidationToken,
						demonwareFetched = false,
						products = {}
					}
					if f8_local0 and CoDPoints.ConfigCache.CategoryKeyMap[f8_local7.key] then
						error( "(CoDPoints) CoDPoints.CheckFetchConfig Duplicate Category Key '" .. f8_local7.key .. "'" )
					end
					table.insert( CoDPoints.ConfigCache.Categories, f8_local7 )
					CoDPoints.ConfigCache.CategoryKeyMap[f8_local7.key] = f8_local7
				end
			end
			local f8_local3 = CoDPointStore.GetProductList()
			for f8_local4 = 1, #f8_local3, 1 do
				local f8_local7 = f8_local3[f8_local4]
				if f8_local7.visibility ~= CoDPoints.Visibility.Hidden then
					local f8_local9 = {
						key = f8_local7.key,
						sku = f8_local7.skuId,
						name = f8_local7.title,
						description = f8_local7.description,
						material = f8_local7.image,
						category_id = f8_local7.categoryId,
						visibility = f8_local7.visibility,
						displayAsFirstGuid = f8_local7.displayAsFirstGuid,
						sortIndex = #CoDPoints.ConfigCache.Products,
						validationToken = CoDPoints.ConfigCache.ValidationToken,
						demonwareFetched = false,
						items = {},
						prices = {}
					}
					if f8_local0 then
						if CoDPoints.ConfigCache.ProductKeyMap[f8_local9.key] then
							error( "(CoDPoints) CoDPoints.CheckFetchConfig Duplicate Product Key '" .. f8_local9.key .. "'" )
						elseif CoDPoints.ConfigCache.ProductSkuMap[f8_local9.sku] then
							error( "(CoDPoints) CoDPoints.CheckFetchConfig Duplicate Product SKU '" .. f8_local9.sku .. "'" )
						end
					end
					table.insert( CoDPoints.ConfigCache.Products, f8_local9 )
					CoDPoints.ConfigCache.ProductKeyMap[f8_local9.key] = f8_local9
					CoDPoints.ConfigCache.ProductSkuMap[f8_local9.sku] = f8_local9
				end
			end
			local f8_local4 = CoDPointStore.GetIGSProductList()
			for f8_local5 = 1, #f8_local4, 1 do
				table.insert( CoDPoints.ConfigCache.IGSProducts, f8_local4[f8_local5].productId )
			end
			CoDPoints.ConfigCache.ConfigFetched = true
		end
		f8_local1 = true
	end
	return f8_local1
end

CoDPoints.InitializeCache = function ()
	if CoDPoints.Enabled() then
		f0_local0()
		return true
	else
		return false
	end
end

CoDPoints.InvalidateCache = function ()
	if CoDPoints.Enabled() and CoDPoints.ConfigCache then
		CoDPoints.ConfigCache.ValidationToken = CoDPoints.ConfigCache.ValidationToken + 1
	end
end

CoDPoints.DisposeCache = function ()
	f0_local1()
end

CoDPoints.GetValidationToken = function ()
	return CoDPoints.ConfigCache and CoDPoints.ConfigCache.ValidationToken
end

CoDPoints.NumCategoryKeys = function ()
	return CoDPoints.ConfigCache and #CoDPoints.ConfigCache.Categories or 0
end

CoDPoints.GetCategoryKeys = function ()
	local f14_local0 = {}
	if CoDPoints.ConfigCache then
		for f14_local1 = 1, #CoDPoints.ConfigCache.Categories, 1 do
			table.insert( f14_local0, CoDPoints.ConfigCache.Categories[f14_local1].key )
		end
	end
	return f14_local0
end

CoDPoints.NumIGSProducts = function ()
	return CoDPoints.ConfigCache and #CoDPoints.ConfigCache.IGSProducts or 0
end

CoDPoints.GetIGSProducts = function ()
	local f16_local0 = {}
	if CoDPoints.ConfigCache then
		for f16_local1 = 1, #CoDPoints.ConfigCache.IGSProducts, 1 do
			table.insert( f16_local0, CoDPoints.ConfigCache.IGSProducts[f16_local1] )
		end
	end
	return f16_local0
end

CoDPoints.GetCategoryName = function ( f17_arg0 )
	local f17_local0 = f0_local3( f17_arg0, true )
	return f17_local0 and Engine.Localize( f17_local0.name )
end

CoDPoints.StartFetchCategoryProducts = function ( f18_arg0, f18_arg1 )
	local f18_local0 = f0_local3( f18_arg1, true )
	if f18_local0 then
		return Engine.Inventory_FetchAllSKUs( f18_arg0, f18_local0.category_id )
	else
		return false
	end
end

CoDPoints.CheckFetchCategoryProducts = function ( f19_arg0 )
	local f19_local0 = f0_local3( f19_arg0 )
	return f19_local0 and f19_local0.demonwareFetched
end

CoDPoints.GetCategoryProducts = function ( f20_arg0 )
	return f20_local0.demonwareFetched and f20_local1 and f20_local0.products
end

CoDPoints.GetCategoryVisibility = function ( f21_arg0 )
	local f21_local0 = f0_local3( f21_arg0, true )
	return f21_local0 and f21_local0.visibility
end

CoDPoints.CheckFetchProduct = function ( f22_arg0 )
	local f22_local0 = f0_local4( f22_arg0 )
	return f22_local0 and f22_local0.demonwareFetched
end

CoDPoints.GetProductGuidItems = function ( f23_arg0 )
	local f23_local0 = f0_local4( f23_arg0 )
	local f23_local1 = nil
	if f23_local0 and f23_local0.demonwareFetched then
		f23_local1 = {}
		for f23_local2 = 1, #f23_local0.items, 1 do
			table.insert( f23_local1, f23_local0.items[f23_local2] )
		end
	end
	return f23_local1
end

CoDPoints.GetProductFirstGuid = function ( f24_arg0 )
	local f24_local0 = f0_local4( f24_arg0 )
	local f24_local1 = nil
	if f24_local0 and f24_local0.demonwareFetched and #f24_local0.items > 0 then
		f24_local1 = f24_local0.items[1].guid
	end
	return f24_local1
end

CoDPoints.GetProductName = function ( f25_arg0 )
	local f25_local0 = f0_local4( f25_arg0, true )
	return f25_local0 and Engine.Localize( f25_local0.name )
end

CoDPoints.GetProductMaterialName = function ( f26_arg0 )
	local f26_local0 = f0_local4( f26_arg0, true )
	return f26_local0 and f26_local0.material
end

CoDPoints.GetProductMaterial = function ( f27_arg0 )
	local f27_local0 = f0_local4( f27_arg0, true )
	local f27_local1 = CoDPoints.GetProductMaterialName( f27_arg0 )
	if f27_local1 and f27_local1 ~= "" then
		return RegisterMaterial( f27_local1 )
	else
		return nil
	end
end

CoDPoints.GetProductDescription = function ( f28_arg0 )
	local f28_local0 = f0_local4( f28_arg0, true )
	return f28_local0 and Engine.LocalizeLong( f28_local0.description )
end

CoDPoints.GetProductCost = function ( f29_arg0, f29_arg1 )
	if not f29_arg1 then
		f29_arg1 = LUI.InventoryCurrency.CoDPoints
	end
	local f29_local0 = f0_local4( f29_arg0 )
	local f29_local1 = f29_local0
	local f29_local2 = f29_local0.demonwareFetched
	if f29_local2 then
		f29_local2 = f29_local0.prices
		if f29_local2 then
			f29_local2 = f29_local1 and f29_local0.prices[f29_arg1]
		end
	end
	return f29_local2
end

CoDPoints.GetProductVisibility = function ( f30_arg0 )
	local f30_local0 = f0_local4( f30_arg0 )
	return f30_local0 and f30_local0.visibility
end

CoDPoints.GetProductLimitedQuantityMessage = function ( f31_arg0 )
	local f31_local0 = f0_local4( f31_arg0 )
	if f31_local0 and f31_local0.demonwareFetched and f31_local0.maxQuantity ~= "0xffffffff" then
		return Engine.Localize( "LUA_MENU_CODPOINT_LIMITED_QUANTITY" )
	else
		return ""
	end
end

CoDPoints.DisplayProductAsFirstGuid = function ( f32_arg0 )
	local f32_local0 = f0_local4( f32_arg0, true )
	return f32_local0 and f32_local0.displayAsFirstGuid
end

CoDPoints.GetCoDPoints = function ( f33_arg0 )
	return Engine.Inventory_GetCoDPointsBalance( f33_arg0 )
end

CoDPoints.Purchase = function ( f34_arg0, f34_arg1 )
	local f34_local0 = f0_local4( f34_arg1 )
	if f34_local0 and f34_local0.demonwareFetched then
		local f34_local1 = Engine.Inventory_PurchaseSKU( f34_arg0, f34_local0.sku, 1 )
		if f34_local1 ~= 0 then
			LUI.ComScore.LogSRPurchase( f34_arg0, f34_local0.key )
		end
		return f34_local1 ~= 0
	else
		return false
	end
end

