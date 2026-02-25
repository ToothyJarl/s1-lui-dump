local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( "Registering " .. _NAME )
function ShowStoreBackground()
	if Lobby.virtualLobbyStarted or Engine.GetDvarBool( "virtualLobbyActive" ) then
		PersistentBackground.Set( PersistentBackground.Variants.StoreBackground )
		PersistentBackground.Show()
	elseif PersistentBackground.UseCoopBkg then
		PersistentBackground.PushStackedBackground( CoD.CoopBackground.Store )
	else
		PersistentBackground.ChangeBackground( CoD.Background.DefaultOptionsStatic, CoD.Background.DefaultOptions )
	end
end

function HideStoreBackground()
	if PersistentBackground ~= nil then
		if PersistentBackground.IsCurrent( PersistentBackground.Variants.MPBackground ) then
			PersistentBackground.ChangeBackground( CoD.Background.DefaultStatic, CoD.Background.Default )
		elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
			PersistentBackground.PopStackedBackground()
		end
	end
end

function EndAnnouncerPreviewSound( f3_arg0 )
	local f3_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f3_arg0 )
	if f3_local0.announcerPreview then
		Engine.StopSound( f3_local0.announcerPreview )
		f3_local0.announcerPreview = nil
	end
end

function OnCreate( f4_arg0, f4_arg1 )
	f4_arg0:processEvent( LUI.ButtonHelperText.CommonEvents.addBackButton )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f4_arg0 )
	f4_local0.detailsVisible = false
	f4_local0.hList = f4_arg0:getFirstDescendentById( "thumbnail_list_id" )
	f4_arg0:processEvent( {
		name = "update_tags"
	} )
	f4_arg0:processEvent( {
		name = "update_thumbnail_arrows",
		left_visible = showLeft,
		right_visible = showRight
	} )
end

function ChangeCategory( f5_arg0, f5_arg1 )
	local f5_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f5_arg0 )
	f5_local0.category = f5_arg0.properties.article_category
	f5_local0.articleIndex = nil
	f5_local0.viewedNewItemIndex = nil
	EndAnnouncerPreviewSound( f5_arg0 )
	f5_arg0:dispatchEventToRoot( {
		name = "refresh_thumbnails",
		immediate = true
	} )
	f5_arg0:dispatchEventToRoot( {
		name = "update_store_helper_text",
		immediate = true
	} )
end

function FindArticle( f6_arg0, f6_arg1 )
	if f6_arg0 == nil then
		return nil
	else
		local f6_local0 = f6_arg0:getChildById( "store_thumbnail_window_id" )
		if f6_local0 == nil then
			return nil
		else
			local f6_local1 = f6_local0:getChildById( "thumbnail_window_stencil_id" )
			if f6_local1 == nil then
				return nil
			else
				local f6_local2 = f6_local1:getChildById( "thumbnail_list_id" )
				if f6_local2 == nil then
					return nil
				else
					return f6_local2:getChildById( "thumbnail_" .. f6_arg1 )
				end
			end
		end
	end
end

function ChangeArticle( f7_arg0, f7_arg1 )
	local f7_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f7_arg0 )
	f7_local0.articleIndex = f7_arg1.articleIndex
	f7_local0.itemId = f7_arg1.itemId
	f7_local0.itemIndex = f7_arg1.itemIndex
	local f7_local1, f7_local2, f7_local3, f7_local4 = f7_local0.hList:GetAnchorData()
	if f7_local0.minVisibleArticle == nil or f7_local0.minVisibleArticle + Sns.MaxVisibleArticles - 1 < f7_local0.articleIndex then
		f7_local0.minVisibleArticle = math.max( f7_local0.articleIndex - Sns.MaxVisibleArticles - 1, 1 )
	elseif f7_local0.articleIndex < f7_local0.minVisibleArticle then
		f7_local0.minVisibleArticle = math.max( f7_local0.articleIndex, 1 )
	end
	local f7_local5 = (f7_local0.minVisibleArticle - 1) * -1 * (Sns.Dims.Thumbnail.width + Sns.HListSpacing)
	local f7_local6 = {
		leftAnchor = f7_local1,
		rightAnchor = f7_local3,
		topAnchor = f7_local2,
		bottomAnchor = f7_local4,
		left = f7_local5,
		right = 0,
		top = 0,
		bottom = 0
	}
	if not f7_local0.hList.curLeftPos or f7_local0.hList.curLeftPos ~= f7_local5 then
		f7_local0.hList:registerAnimationState( "default", f7_local6 )
		f7_local0.hList:animateToState( "default", 100 )
		f7_local0.hList.curLeftPos = f7_local5
	end
	f7_arg0:processEvent( {
		name = "refresh_article",
		itemId = f7_arg1.itemId
	} )
	LUI.ComScore.LogStoreItemView( f7_arg1.controller, f7_arg1.itemId )
	local f7_local7 = f7_local0.articleCount
	local f7_local8 = f7_local0.minVisibleArticle > 1
	local f7_local9
	if f7_local7 <= Sns.MaxVisibleArticles or f7_local0.minVisibleArticle + Sns.MaxVisibleArticles > f7_local7 then
		f7_local9 = false
	else
		f7_local9 = true
	end
	f7_arg0:processEvent( {
		name = "update_thumbnail_arrows",
		left_visible = f7_local8,
		right_visible = f7_local9
	} )
	local f7_local10 = f7_local0.viewedNewItemIndex
	f7_local0.viewedNewItemIndex = nil
	local f7_local11 = f7_local0.articleInfoList[f7_local0.articleIndex]
	if f7_local11 ~= nil then
		local f7_local12 = f7_local11.seen_index
		if f7_local12 ~= nil and Store.GetNewStoreItemBreadcrumbState( f7_local12 ) == false then
			Store.SetNewStoreItemBreadcrumbState( f7_local12, f7_local0.category, true )
			f7_local0.viewedNewItemIndex = f7_local0.itemIndex
			f7_arg0:dispatchEventToRoot( {
				name = "update_tags"
			} )
		end
		if f7_local10 ~= nil and f7_local10 ~= f7_local0.itemIndex then
			local f7_local13 = FindArticle( f7_arg0, f7_local10 )
			if f7_local13 ~= nil then
				f7_local13:processEvent( {
					name = "update_new_banners"
				} )
			end
		end
	end
	EndAnnouncerPreviewSound( f7_arg0 )
	if f7_local0.category == StoreCategory.AnnouncerVoices then
		local f7_local12 = Engine.TableLookup( "mp/cac/announcers.csv", 0, tostring( f7_local0.articleIndex + 1 ), 2 )
		if f7_local12 ~= "" then
			f7_local0.announcerPreview = Engine.PlaySound( f7_local12 )
		end
	end
end

function RefreshArticle( f8_arg0, f8_arg1 )
	local f8_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f8_arg0 )
	assert( f8_arg1.itemId == f8_local0.itemId )
	Sns.UpdateScopedArticleInfo( f8_arg0, f8_local0 )
	f8_local0.detailsVisible = false
	local f8_local1 = {}
	if f8_local0.articleCount > 0 then
		local f8_local2 = f8_local0.minVisibleArticle
		for f8_local3 = math.min( f8_local0.articleCount, f8_local2 + Sns.MaxPrefetchArticles - 1 ), f8_local2, -1 do
			local f8_local6 = f8_local0.articleInfoList[f8_local3]
			if f8_local6 ~= nil then
				f8_local1[#f8_local1 + 1] = {
					fileId = f8_local6.file_id,
					thumbName = f8_local6.thumbName
				}
			end
		end
	end
	Store.RequestContentServerImages( unpack( f8_local1 ) )
	f8_arg0:dispatchEventToChildren( {
		name = "hide_more_details"
	} )
	f8_arg0:dispatchEventToChildren( {
		name = "update_article_details",
		end_time = endTime
	} )
	f8_arg0:dispatchEventToChildren( {
		name = "show_article_purchaseinfo",
		itemID = itemId,
		dispatchChildren = true
	} )
	f8_arg0:dispatchEventToChildren( {
		name = "update_purchase_checkboxes"
	} )
	f8_arg0:dispatchEventToRoot( {
		name = "update_store_helper_text",
		immediate = true
	} )
end

function UpdateHelperText( f9_arg0, f9_arg1 )
	local f9_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f9_arg0 )
	local f9_local1 = f9_local0.category
	f9_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = "",
		side = "right"
	} )
	f9_arg0:processEvent( {
		name = "add_button_helper_text",
		button_ref = "button_alt1",
		helper_text = "",
		side = "right"
	} )
	if f9_local0.articleIndex then
		local f9_local2 = nil
		local f9_local3 = f9_local0.articleInfoList[f9_local0.articleIndex].productGroup
		local f9_local4
		if f9_local3 == nil or f9_local3 == "" then
			f9_local4 = false
		else
			f9_local4 = true
		end
		if f9_local0.articleInfo then
			if f9_local0.articleInfo.purchased and not f9_local4 then
				f9_local2 = Engine.Localize( "@LUA_MENU_DOWNLOAD" )
			else
				f9_local2 = Engine.Localize( "@LUA_MENU_PURCHASE" )
			end
		else
			f9_local2 = ""
		end
		f9_arg0:processEvent( {
			name = "add_button_helper_text",
			button_ref = "button_action",
			helper_text = f9_local2,
			side = "right",
			clickable = true
		} )
	end
	if not Sns.IsRedeemCodeDisabled() then
		if not f9_local0.articleIndex and Engine.IsPS3() then
			return 
		end
		f9_arg0:processEvent( {
			name = "add_button_helper_text",
			button_ref = "button_alt1",
			helper_text = Engine.Localize( "@LUA_MENU_REDEEM_CODE" ),
			side = "right",
			clickable = true
		} )
	end
end

function OnActionPressed( f10_arg0, f10_arg1 )
	local f10_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f10_arg0 )
	if not f10_local0.itemIndex then
		return 
	elseif not Store.HasContentForCategory( f10_local0.category ) then
		return 
	end
	local f10_local1 = f10_local0.articleInfoList[f10_local0.articleIndex]
	if not f10_local1 then
		return 
	elseif f10_local1.productGroup ~= nil and f10_local1.productGroup ~= "" then
		local f10_local2 = Store.GetProductGroupInfo( f10_local0.category, f10_local1.productGroup )
		if f10_local2.total_items == f10_local2.num_of_items_purchased then
			f10_local0.onPurchaseFocusArticleAtIndex = f10_local0.articleIndex
			LUI.FlowManager.RequestPopupMenu( nil, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@MENU_NOTICE" ),
				message_text = string.find( f10_local2.product_group, "supplydrop" ) and Engine.Localize( "@LUA_MENU_STORE_ERROR_SUPPLY_DROP_PURCHASED" ) or Engine.Localize( "@LUA_MENU_STORE_ERROR_PRODUCT_GROUP_PURCHASED" ),
				button_text = Engine.Localize( "@MENU_OK" )
			} )
			return 
		end
	end
	DebugPrint( "Action pressed. Category: " .. f10_local0.category .. " Index: " .. f10_local0.itemIndex )
	DebugPrint( "Attempting to purchase..." )
	LUI.ComScore.LogStorePurchase( f10_arg1.category, f10_local0.itemId )
	if Engine.IsXB3() then
		Engine.ExecNow( "purchaseSelectedOffer " .. f10_local0.itemIndex .. " " .. f10_local0.category )
	elseif Engine.IsXbox360() then
		Engine.ExecNow( "downloadSelectedOffer " .. f10_local0.itemId .. " " .. f10_local0.category )
	elseif Engine.IsPS3() or Engine.IsPS4() then
		if f10_local0.articleInfo.purchased then
			Engine.ExecNow( "downloadSelectedOffer " .. f10_local0.itemId )
		else
			Engine.ExecNow( "purchaseSelectedOffer " .. f10_local0.itemId )
		end
	end
end

function OnAltPressed( f11_arg0, f11_arg1 )
	if Sns.IsRedeemCodeDisabled() then
		return 
	else
		local f11_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f11_arg0 )
		if not f11_local0.articleIndex and Engine.IsPS3() then
			return 
		else
			Engine.Exec( "showTokenRedemptionUI" )
		end
	end
end

function CategoryFetchCompleted( f12_arg0, f12_arg1 )
	local f12_local0 = Store.GetCategories()
	local f12_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "store_main" )
	local f12_local2
	if f12_local1 then
		f12_local2 = f12_local1.category
		if not f12_local2 then
		
		else
			if f12_local2 == f12_arg1.category then
				f12_arg0:processEvent( {
					name = "refresh_thumbnails"
				} )
			elseif not Store.HasContentForCategory( f12_local2 ) then
				f12_arg0:processEvent( {
					name = "show_fetching_metadata"
				} )
				Store.FetchContentForCategory( f12_local2 )
			end
		end
	end
	f12_local2 = f12_local0[1].id
end

function ThumbnailFeeder( f13_arg0 )
	local f13_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "store_main" )
	local f13_local1 = Store.GetCategories()
	if #f13_local1 == 0 then
		return {}
	else
		local f13_local2
		if f13_local0 then
			f13_local2 = f13_local0.category
			if not f13_local2 then
			
			else
				local f13_local3 = {}
				if not Store.HasContentForCategory( f13_local2 ) then
					local f13_local4 = Engine.GetLuiRoot()
					f13_local4:processEvent( {
						name = "show_fetching_metadata",
						immediate = true
					} )
					Store.FetchContentForCategory( f13_local2 )
					return f13_local3
				end
				local f13_local4 = Engine.GetLuiRoot()
				f13_local4:processEvent( {
					name = "hide_fetching_metadata",
					immediate = true
				} )
				f13_local4 = Store.GetNumItemsInCategory( f13_local2 )
				if f13_local0.storeDataChecked == nil then
					if f13_local4 == 0 then
						ShowStoreEmptyDialogAndLeave()
					else
						Engine.Exec( "checkforPreOrder " )
					end
					f13_local0.storeDataChecked = true
				end
				local f13_local5 = {}
				local f13_local6 = {}
				local f13_local7 = nil
				local f13_local8 = 0
				local f13_local9 = {}
				for f13_local10 = 0, f13_local4 - 1, 1 do
					local f13_local13 = Store.GetItemInfoByCategory( f13_local2, f13_local10 )
					local f13_local14 = true
					if f13_local13 == nil then
						f13_local14 = false
					elseif f13_local13.productGroup ~= nil and f13_local13.productGroup ~= "" then
						local f13_local15 = f13_local6[f13_local13.productGroup]
						if not f13_local15 then
							f13_local15 = Store.GetProductGroupInfo( f13_local2, f13_local13.productGroup )
						end
						f13_local6[f13_local13.productGroup] = f13_local15
						if f13_local5[f13_local13.productGroup] == true then
							f13_local14 = false
						end
						if f13_local15.total_items ~= f13_local15.num_of_items_purchased and Store.IsItemPurchasedByIndex( f13_local2, f13_local10 ) then
							f13_local14 = false
						end
						if not f13_local14 and f13_local13.dlcName == f13_arg0.initialDlcName then
							f13_local7 = f13_local13.productGroup
						end
					end
					if f13_local14 then
						f13_local8 = f13_local8 + 1
						local f13_local15 = {
							type = "sns_thumbnail",
							id = "thumbnail_" .. f13_local10
						}
						local f13_local16
						if f13_local13.dlcName ~= f13_arg0.initialDlcName and f13_local8 ~= f13_local0.onPurchaseFocusArticleAtIndex then
							local f13_local17 = f13_local7
							if f13_local7 ~= f13_local13.productGroup then
								f13_local16 = false
							end
						end
						f13_local16 = f13_local17 and true
					end
				end
				f13_local0.articleInfoList = f13_local9
				f13_local0.articleCount = f13_local8
				f13_arg0.initialDlcName = ""
				f13_local0.onPurchaseFocusArticleAtIndex = nil
				return f13_local3
			end
		end
	end
	f13_local2 = f13_local1[1].id
end

function CategoryButtonFactory( f14_arg0, f14_arg1, f14_arg2, f14_arg3 )
	if not Store.GetCategoryInfo( f14_arg2 ) then
		return nil
	else
		return {
			type = "store_category_button",
			id = f14_arg0,
			listDefaultFocus = f14_arg2 == f14_arg3,
			properties = {
				button_text = f14_arg1,
				button_over_func = ChangeCategory,
				button_action_func = OnActionPressed,
				article_category = f14_arg2
			}
		}
	end
end

function ShowStoreEmptyDialogAndLeave()
	local f15_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "store_main" )
	LUI.FlowManager.RequestLeaveMenuByName( "store_main" )
	if Engine.IsPS4() then
		Store.ShowEmptyStoreDialog( f15_local0.exclusiveControllerIndex )
	else
		LUI.FlowManager.RequestPopupMenu( nil, "generic_confirmation_popup", false, false, false, {
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = Engine.Localize( "@LUA_MENU_STORE_ERROR_GENERIC" )
		} )
	end
end

function CategoryFeeder( f16_arg0 )
	local f16_local0 = {}
	local f16_local1 = true
	local f16_local2 = Store.GetCategories()
	if #f16_local2 > 0 then
		local f16_local3 = f16_local2[1].id
		if f16_arg0.initialDlcName ~= nil and f16_arg0.initialDlcName ~= "" then
			f16_local3 = Store.GetCategoryForDLCName( f16_arg0.initialDlcName )
		end
		for f16_local7, f16_local8 in ipairs( f16_local2 ) do
			f16_local0[#f16_local0 + 1] = CategoryButtonFactory( f16_local8.name, Engine.Localize( f16_local8.title ), f16_local8.id, f16_local3 )
			f16_local1 = false
		end
	end
	if f16_local1 then
		ShowStoreEmptyDialogAndLeave()
	end
	return f16_local0
end

function store_category_button()
	return {
		type = "UIGenericButton",
		id = "store_category_button_id",
		properties = {
			style = GenericButtonSettings.Styles.FlatButton,
			substyle = GenericButtonSettings.Styles.FlatButton.SubStyles.SubMenu,
			use_locking = false,
			article_category = StoreCategory.SeasonPass,
			zombiesDisableFocusGraphic = true
		},
		handlers = {
			update_tags = function ( f18_arg0, f18_arg1 )
				local f18_local0 = Store.GetCategoryInfo( f18_arg0.properties.article_category )
				assert( f18_local0 )
				f18_arg0.properties.hasNew = f18_local0.hasNew
				f18_arg0.properties.hasSale = f18_local0.hasSale
				f18_arg0:dispatchEventToChildren( f18_arg1 )
			end
			
		},
		children = {
			{
				type = "UIImage",
				id = "store_category_button_new_image_id",
				properties = {
					article_category = MBh.Property( "article_category" )
				},
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						left = -20,
						right = 0,
						top = -10,
						bottom = 10,
						red = 1,
						green = 1,
						blue = 1,
						material = RegisterMaterial( CoD.Material.NewSticker ),
						alpha = 1
					}
				},
				handlers = {
					update_tags = function ( f19_arg0, f19_arg1 )
						local f19_local0 = f19_arg0:getParent()
						if f19_local0.properties.hasNew then
							f19_arg0:show()
						else
							f19_arg0:hide()
						end
					end
					
				}
			},
			{
				type = "UIImage",
				id = "store_category_button_sale_image_id",
				properties = {
					article_category = MBh.Property( "article_category" )
				},
				states = {
					default = {
						topAnchor = false,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						left = -20,
						right = 20,
						top = -10,
						bottom = 10,
						red = 0.5,
						green = 0.5,
						blue = 0.5,
						material = RegisterMaterial( "icon_sale" ),
						alpha = 1
					}
				},
				handlers = {
					update_tags = function ( f20_arg0, f20_arg1 )
						local f20_local0 = f20_arg0:getParent()
						if f20_local0.properties.hasSale then
							f20_arg0:show()
						else
							f20_arg0:hide()
						end
					end
					
				}
			}
		}
	}
end

function store_main()
	return {
		type = "UIElement",
		id = "store_root",
		properties = {
			initialDlcName = ""
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0
			}
		},
		handlers = {
			menu_create = OnCreate,
			gain_focus = nil,
			update_store_helper_text = UpdateHelperText,
			change_article = ChangeArticle,
			store_got_metadata = CategoryFetchCompleted,
			menu_close = function ( f22_arg0, f22_arg1 )
				if Engine.GetDvarString( "ui_contextualMenuLocation" ) == "squad_menu" then
					LUI.FlowManager.RequestRestoreMenu( f22_arg0, "menu_xboxlive", false, f22_arg1.controller, false )
				end
				EndAnnouncerPreviewSound( f22_arg0 )
				if Engine.IsPS4() then
					Engine.HidePsStoreIcon()
				end
			end
			,
			purchase_complete = function ( f23_arg0, f23_arg1 )
				collectgarbage( "collect" )
				local f23_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "store_main" )
				f23_local0.onPurchaseFocusArticleAtIndex = f23_local0.articleIndex
				if Engine.IsPS4() or Engine.IsXB3() then
					local f23_local1 = Store.GetCategories()
					local f23_local2
					if f23_local0 then
						f23_local2 = f23_local0.category
						if not f23_local2 then
						
						elseif not Store.HasContentForCategory( f23_local2 ) then
							f23_arg0:processEvent( {
								name = "show_fetching_metadata"
							} )
							Store.FetchContentForCategory( f23_local2 )
						end
					end
					f23_local2 = f23_local1[1].id
				else
					Sns.UpdateScopedArticleInfo( f23_arg0 )
					f23_arg0:dispatchEventToRoot( {
						name = "refresh_purchases"
					} )
				end
			end
			
		},
		children = {
			{
				type = "generic_menu_title",
				properties = {
					menu_title = Engine.Localize( "@LUA_MENU_STORE_CAPS" )
				}
			},
			{
				type = "UIImage",
				id = "store_playstation_logo_id",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						top = 49,
						right = -80,
						width = 128,
						height = 32,
						material = RegisterMaterial( "logo_playstation_store" ),
						alpha = 0
					}
				},
				handlers = {
					menu_create = function ( f24_arg0, f24_arg1 )
						if Engine.IsPS3() then
							f24_arg0:show()
						end
					end
					
				}
			},
			{
				type = "sns_category_window",
				id = "store_category_window_id",
				properties = {
					feeder = CategoryFeeder,
					initialDlcName = MBh.Property( "initialDlcName" )
				}
			},
			{
				type = "sns_thumbnail_window",
				id = "store_thumbnail_window_id",
				properties = {
					feeder = ThumbnailFeeder,
					initialDlcName = MBh.Property( "initialDlcName" )
				}
			},
			{
				type = "sns_article",
				id = "sns_article_id",
				properties = {
					additional_handlers = {
						refresh_article = RefreshArticle
					}
				}
			},
			{
				type = "sns_fetching_category_spinner",
				id = "sns_fetching_category_spinner_id"
			},
			{
				type = "button_helper_text_main",
				id = "store_helper_text_id"
			},
			{
				type = "online_friends_widget",
				id = "online_friends_widget_id"
			},
			{
				type = "UIBindButton",
				id = "store_bind_button_id",
				handlers = {
					button_secondary = MBh.LeaveMenu(),
					button_alt1 = OnAltPressed
				}
			}
		}
	}
end

function store_noguests_error()
	return {
		type = "generic_confirmation_popup",
		id = "store_noguests_error_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_STORE_NOGUESTACCOUNTS" )
		}
	}
end

function store_disabled_error()
	return {
		type = "generic_confirmation_popup",
		id = "store_disabled_error_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_STORE_RESTRICTED" )
		}
	}
end

function store_live_error()
	return {
		type = "generic_confirmation_popup",
		id = "store_live_error_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@PLATFORM_UI_STORE_MUSTLOGIN" )
		}
	}
end

function store_oneclick_fetch_error()
	return {
		type = "generic_confirmation_popup",
		id = "store_oneclick_fetch_error_popup_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_STORE_ERROR_GENERIC" )
		}
	}
end

function store_isupdating_error()
	return {
		type = "generic_confirmation_popup",
		id = "store_isupdating_error_id",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@LUA_MENU_STORE_ERROR_ISUPDATING" )
		}
	}
end

LUI.MenuBuilder.registerDef( "store_main", store_main )
LUI.MenuBuilder.registerDef( "store_noguests_error", store_noguests_error )
LUI.MenuBuilder.registerDef( "store_disabled_error", store_disabled_error )
LUI.MenuBuilder.registerDef( "store_category_button", store_category_button )
LUI.MenuBuilder.registerDef( "store_live_error", store_live_error )
LUI.MenuBuilder.registerDef( "store_oneclick_fetch_error", store_oneclick_fetch_error )
LUI.MenuBuilder.registerDef( "store_isupdating_error", store_isupdating_error )
LUI.FlowManager.RegisterStackPushBehaviour( "store_main", function ()
	if Engine.IsPS4() then
		Engine.ShowPsStoreIcon( 1 )
	end
	ShowStoreBackground()
end )
LUI.FlowManager.RegisterStackResumeBehaviour( "store_main", function ()
	if Engine.IsPS4() then
		Engine.ShowPsStoreIcon( 1 )
	end
	ShowStoreBackground()
end )
LUI.FlowManager.RegisterStackPopBehaviour( "store_main", function ()
	Engine.CloseInGameStore()
	HideStoreBackground()
end )
LockTable( _M )
