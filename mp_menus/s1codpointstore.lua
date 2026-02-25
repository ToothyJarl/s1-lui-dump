local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.CoDPointStore = InheritFrom( LUI.MenuTemplate )
CoDPointStoreGlobals = {
	DefaultProperties = {
		maxCategoryButtons = 14,
		maxProductButtons = 3,
		category_list_width = CoD.DesignGridHelper( 5, 1 ),
		product_list_bottom = -42,
		product_list_width = 900,
		product_list_height = 125,
		product_width = 280,
		product_height = 125,
		product_panel_width = 300,
		product_panel_height = 417,
		product_title_height = 50,
		product_description_width = 560,
		product_description_height = 367,
		product_description_font = CoD.TextSettings.BodyFont24,
		product_cost_font = CoD.TextSettings.BodyFont,
		product_title_font = CoD.TextSettings.TitleFontSmall,
		product_visibility_font = CoD.TextSettings.BodyFontBold24,
		product_soldout_textcolor = Colors.s1.overload_red,
		product_soldout_glowcolor = Colors.s1.overload_red,
		product_comingsoon_textcolor = Colors.s1.stat_gain,
		product_comingsoon_glowcolor = Colors.s1.stat_gain
	}
}
LUI.CoDPointStore.build = function ( f1_arg0, f1_arg1 )
	local f1_local0 = f1_arg1.maxCategoryButtons
	if not f1_local0 then
		f1_local0 = CoDPointStoreGlobals.DefaultProperties.maxCategoryButtons
	end
	local f1_local1 = LUI.MenuTemplate.new( f1_arg0, {
		menu_title = Engine.ToUpperCase( Engine.Localize( "@LUA_MENU_CODPOINT_STORE" ) ),
		menu_height = 548,
		fixedRendererDataProvider = LUI.CoDPointStore.CategoryDataProvider,
		fixedRendererChildBuilder = LUI.CoDPointStore.CategoryChildBuilder,
		fixedRendererChildCount = f1_local0,
		exclusiveController = f1_arg1.exclusiveController,
		allowPagedScrolling = false,
		menu_top_indent = LUI.MenuTemplate.ButtonStyle.height * 1.12
	} )
	f1_local1:setClass( LUI.CoDPointStore )
	f1_local1:PopulateMissingProps( f1_arg1 )
	f1_local1:ValidateProps( f1_arg1 )
	f1_local1.categoryList = f1_local1.list
	f1_local1:AddBalance()
	f1_local1:AddProductPanel()
	f1_local1:AddProductSlider()
	ListPaging.InitVirtualizedList( f1_local1.categoryList, f1_local0, 8, nil, nil, {
		left_offset = DesignGridDims.horz_gutter
	} )
	f1_local1:registerEventHandler( "codpoint_store_config_fetch_complete", LUI.CoDPointStore.OnConfigFetched )
	f1_local1:registerEventHandler( "inventory", LUI.CoDPointStore.Inventory_EventHandler )
	f1_local1:registerEventHandler( "refresh_menu", LUI.CoDPointStore.Refresh )
	f1_local1:clearSavedState()
	f1_local1:Refresh()
	return f1_local1
end

LUI.CoDPointStore.PopulateMissingProps = function ( f2_arg0, f2_arg1 )
	if not f2_arg1 then
		f2_arg1 = {}
	end
	if not f2_arg0.properties then
		f2_arg0.properties = f2_arg1
	end
	for f2_local3, f2_local4 in pairs( CoDPointStoreGlobals.DefaultProperties ) do
		if f2_arg1[f2_local3] == nil then
			f2_arg1[f2_local3] = f2_local4
		end
	end
	if not f2_arg1.exclusiveController then
		f2_arg1.exclusiveController = Engine.GetFirstActiveController()
	end
end

LUI.CoDPointStore.ValidateProps = function ( f3_arg0, f3_arg1 )
	if f3_arg1 then
		assert( f3_arg1.exclusiveController, "CoDPointStore, Must provide a exclusiveController through itemProps" )
	end
end

LUI.CoDPointStore.CategoryDataProvider = function ( f4_arg0, f4_arg1 )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
	local f4_local1 = f4_local0.categoryDefaultFocus
	local f4_local2 = {}
	local f4_local3 = CoDPoints.GetCategoryKeys()
	for f4_local4 = 1, #f4_local3, 1 do
		f4_local0.productDefaultFocus = f4_local0.productDefaultFocus or {}
		local f4_local7 = f4_local3[f4_local4]
		table.insert( f4_local2, {
			categoryKey = f4_local7,
			listDefaultFocus = f4_local1 and f4_local1 == f4_local7
		} )
	end
	return f4_local2
end

LUI.CoDPointStore.CategoryChildBuilder = function ( f5_arg0, f5_arg1, f5_arg2 )
	if not f5_arg2 then
		f5_arg2 = {}
	end
	return {
		type = "UIGenericButton",
		id = "cp_category_button" .. f5_arg1 .. "_" .. f5_arg0.exclusiveController,
		states = {
			default = {
				alpha = 0
			}
		},
		properties = {
			style = GenericButtonSettings.Styles.FlatButton,
			text_align_without_content = LUI.Alignment.Left,
			button_over_func = LUI.CoDPointStore.OnCategoryButtonOver,
			button_over_disable_func = LUI.CoDPointStore.OnCategoryButtonOver,
			use_locking = false
		},
		handlers = {
			hide_renderer = function ( f6_arg0, f6_arg1 )
				f6_arg0:registerAnimationState( "default", {
					alpha = 0
				} )
				f6_arg0:animateToState( "default" )
			end
			,
			unhide_renderer = function ( f7_arg0, f7_arg1 )
				f7_arg0:registerAnimationState( "default", {
					alpha = 1
				} )
				f7_arg0:animateToState( "default" )
			end
			,
			refresh_list_data = LUI.CoDPointStore.OnCategoryButtonRefresh
		}
	}
end

LUI.CoDPointStore.ProductDataProvider = function ( f8_arg0, f8_arg1 )
	local f8_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
	local f8_local1 = f8_local0.categoryKey
	local f8_local2 = f8_local0.productDefaultFocus
	if f8_local2 then
		f8_local2 = f8_local0.productDefaultFocus[f8_local1]
	end
	local f8_local3 = {}
	if f8_local1 and CoDPoints.CheckFetchCategoryProducts( f8_local1 ) then
		local f8_local4 = CoDPoints.GetCategoryProducts( f8_local1 )
		for f8_local5 = 1, #f8_local4, 1 do
			local f8_local8 = f8_local4[f8_local5]
			table.insert( f8_local3, {
				productKey = f8_local8,
				listDefaultFocus = f8_local2 and f8_local2 == f8_local8
			} )
		end
	end
	return f8_local3
end

LUI.CoDPointStore.ProductChildBuilder = function ( f9_arg0, f9_arg1, f9_arg2 )
	if not f9_arg2 then
		f9_arg2 = {}
	end
	local f9_local0 = f9_arg0.menuProps
	local f9_local1 = f9_local0.product_title_font
	return {
		type = "UIButton",
		id = "cp_product_button" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
		focusable = true,
		states = {
			default = {
				leftAnchor = true,
				topAnchor = true,
				rightAnchor = false,
				bottomAnchor = false,
				width = f9_local0.product_width,
				height = f9_local0.product_height,
				alpha = 0
			}
		},
		handlers = {
			hide_renderer = function ( f10_arg0, f10_arg1 )
				f10_arg0:registerAnimationState( "hideshow", {
					alpha = 0
				} )
				f10_arg0:animateToState( "hideshow" )
			end
			,
			unhide_renderer = function ( f11_arg0, f11_arg1 )
				f11_arg0:registerAnimationState( "hideshow", {
					alpha = 1
				} )
				f11_arg0:animateToState( "hideshow" )
			end
			,
			button_action = LUI.CoDPointStore.OnProductAction,
			gain_focus = LUI.CoDPointStore.OnProductGainFocus,
			lose_focus = LUI.CoDPointStore.OnProductLoseFocus,
			refresh_list_data = LUI.CoDPointStore.OnProductButtonRefresh
		},
		children = {
			{
				type = "InventoryCard",
				id = "cp_product_inventorycard" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
				states = {
					default = {
						alpha = 0
					}
				},
				properties = {
					cardStyle = LUI.InventoryCard.Style.CoDPointStoreCard,
					cardIndex = f9_arg1,
					cardWidth = f9_local0.product_width,
					cardHeight = f9_local0.product_height
				},
				handlers = {
					update_product = function ( f12_arg0, f12_arg1 )
						if f12_arg1.guid then
							f12_arg0:show()
							LUI.InventoryCard.SetData( f12_arg0, LUI.InventoryUtils.GetLootData( f12_arg1.guid ) )
						else
							f12_arg0:hide()
						end
					end
					
				}
			},
			{
				type = "UIBackgroundPanel",
				id = "cp_product_background" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
				states = {
					default = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
				},
				handlers = {
					update_product = function ( f13_arg0, f13_arg1 )
						f13_arg0:setAlpha( f13_arg1.image and 1 or 0 )
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "cp_product_image" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
						states = {
							default = {
								alpha = 0
							}
						},
						handlers = {
							update_product = function ( f14_arg0, f14_arg1 )
								if f14_arg1.image then
									local f14_local0 = f9_local0.product_height - f9_local1.Height
									local f14_local1, f14_local2 = GetMaterialDimensions( f14_arg1.image )
									f14_arg0:registerAnimationState( "changeMaterial", {
										leftAnchor = false,
										topAnchor = false,
										rightAnchor = false,
										bottomAnchor = false,
										width = f14_local0 * f14_local1 / f14_local2,
										height = f14_local0,
										material = f14_arg1.image,
										alpha = 1
									} )
									f14_arg0:animateToState( "changeMaterial" )
								end
							end
							
						}
					},
					{
						type = "generic_border",
						id = "cp_product_border" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
						properties = {
							border_red = Colors.s1.text_focused.r,
							border_green = Colors.s1.text_focused.g,
							border_blue = Colors.s1.text_focused.b,
							thickness = 3,
							inner = true
						},
						states = {
							default = {
								alpha = 0
							}
						},
						handlers = {
							gain_focus = function ( f15_arg0, f15_arg1 )
								f15_arg0:show()
							end
							,
							lose_focus = function ( f16_arg0, f16_arg1 )
								f16_arg0:hide()
							end
							
						}
					}
				}
			},
			{
				type = "UIImage",
				id = "cp_product_visibility" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
				states = {
					default = {
						leftAnchor = true,
						topAnchor = true,
						rightAnchor = true,
						bottomAnchor = true,
						material = RegisterMaterial( "black" ),
						alpha = 0
					},
					faded = {
						alpha = 0.65
					}
				},
				handlers = {
					update_product = function ( f17_arg0, f17_arg1 )
						local f17_local0 = CoDPoints.GetProductVisibility( f17_arg1.productKey ) ~= CoDPoints.Visibility.Visible
						local f17_local1 = f17_arg0
						local f17_local2 = f17_arg0.animateToState
						local f17_local3
						if f17_local0 then
							f17_local3 = "faded"
							if not f17_local3 then
							
							else
								f17_local2( f17_local1, f17_local3 )
							end
						end
						f17_local3 = "default"
					end
					
				},
				children = {
					{
						type = "UIText",
						id = "cp_product_visibility_text" .. f9_arg1 .. "_" .. f9_arg0.exclusiveController,
						states = {
							default = {
								alpha = 0
							}
						},
						handlers = {
							update_product = function ( f18_arg0, f18_arg1 )
								local f18_local0 = f9_local0.product_visibility_font
								local f18_local1 = ""
								local f18_local2 = Colors.white
								local f18_local3 = nil
								local f18_local4 = CoDPoints.GetProductVisibility( f18_arg1.productKey )
								if f18_local4 == CoDPoints.Visibility.SoldOut then
									f18_local1 = Engine.Localize( "LUA_MENU_CODPOINT_SOLD_OUT" )
									f18_local2 = f9_local0.product_soldout_textcolor
									f18_local3 = f9_local0.product_soldout_glowcolor
								elseif f18_local4 == CoDPoints.Visibility.ComingSoon then
									f18_local1 = Engine.Localize( "LUA_MENU_CODPOINT_COMING_SOON" )
									f18_local2 = f9_local0.product_comingsoon_textcolor
									f18_local3 = f9_local0.product_comingsoon_glowcolor
								end
								local f18_local5, f18_local6, f18_local7, f18_local8 = GetTextDimensions( f18_local1, f18_local0.Font, f18_local0.Height )
								f18_arg0:registerAnimationState( "default", {
									leftAnchor = false,
									topAnchor = false,
									rightAnchor = false,
									bottomAnchor = false,
									left = -(f18_local7 / 2),
									top = f18_local0.Height / 4,
									horizontalAlignment = LUI.HorizontalAlignment.None,
									font = f18_local0.Font,
									height = f18_local0.Height,
									zRot = 15,
									alpha = 1
								} )
								f18_arg0:animateToState( "default" )
								f18_arg0:setRGB( f18_local2.r, f18_local2.g, f18_local2.b )
								f18_arg0:setGlow( f18_local3, 0.25, 0.25 )
								f18_arg0:setText( f18_local1 )
							end
							
						}
					}
				}
			}
		}
	}
end

LUI.CoDPointStore.AddBalance = function ( f19_arg0 )
	local f19_local0 = f19_arg0.properties
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = 0,
		top = LUI.MenuTemplate.ListTop,
		width = f19_local0.category_list_width
	} )
	self:animateToState( "default" )
	f19_arg0:addElement( self )
	local f19_local2 = LUI.MenuBuilder.BuildAddChild( self, {
		type = "UIGenericButton",
		id = "cp_balance",
		disabled = false,
		disabledFunc = nil,
		properties = {
			style = LUI.MenuTemplate.ButtonStyle,
			button_text = Engine.Localize( "LUA_MENU_CODPOINT_BALANCE" ),
			text_align_without_content = LUI.Alignment.Left,
			canShowCODPoints = true
		}
	} )
	f19_local2.m_disableNavigation = true
	f19_local2.m_ignoreMouseFocus = true
	f19_arg0.balance = f19_local2
	return f19_local2
end

LUI.CoDPointStore.AddProductPanel = function ( f20_arg0 )
	local f20_local0 = f20_arg0.properties
	local f20_local1 = f20_local0.exclusiveController
	local f20_local2 = f20_local0.category_list_width + 40
	local f20_local3 = LUI.MenuTemplate.ListTop
	local f20_local4 = f20_local0.product_panel_width
	local f20_local5 = f20_local0.product_panel_height
	local f20_local6 = LUI.LootDetailsPanel.Style.CoDPointStorePanel
	local f20_local7 = f20_local3
	local f20_local8 = f20_local0.product_title_height
	local f20_local9 = 5
	local f20_local10 = 8
	local f20_local11 = f20_local2 + f20_local4 + f20_local9
	local f20_local12 = f20_local3 + f20_local8 + f20_local9
	local f20_local13 = f20_local0.product_description_width - f20_local9
	local f20_local14 = f20_local0.product_description_height - f20_local9
	local f20_local15 = f20_local0.product_description_font
	local f20_local16 = f20_local0.product_cost_font
	local f20_local17 = Engine.GetCurrentLanguage() == 16
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 0
	} )
	self:animateToState( "default" )
	local f20_local19 = LUI.LootDetailsPanel.new( f20_local3, f20_local2, f20_local5, f20_local4, f20_local6 )
	f20_local19:registerEventHandler( "product_cycle", LUI.CoDPointStore.CycleProductPanelItems )
	local f20_local20 = LUI.UITimer.new( 1000, {
		name = "product_cycle"
	}, nil, false, f20_local19, false, true )
	local f20_local21 = LUI.UIBackgroundPanel.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = f20_local11,
		top = f20_local7,
		width = f20_local13,
		height = f20_local8
	} )
	local f20_local22 = LUI.UIText.new()
	f20_local22:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		font = f20_local15.Font,
		height = f20_local15.Height
	} )
	f20_local22:animateToState( "default" )
	local f20_local23 = LUI.UIBackgroundPanel.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = f20_local11,
		top = f20_local12,
		width = f20_local13,
		height = f20_local14
	} )
	local f20_local24 = LUI.UIMarqueeText.new()
	f20_local24:SetTextHeight( f20_local15.Height )
	f20_local24:SetUseTextWrapping( true )
	f20_local24:SetSpeed( 50 )
	f20_local24:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		left = f20_local10,
		right = -f20_local10,
		font = f20_local15.Font,
		height = 12 * f20_local15.Height,
		alignment = Engine.GetCurrentLanguage() and LUI.Alignment.Right or LUI.Alignment.Left
	} )
	f20_local24:animateToState( "default" )
	local f20_local25 = LUI.UIText.new()
	f20_local25:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		left = f20_local10,
		right = -f20_local10,
		top = 12 * f20_local15.Height,
		font = f20_local15.Font,
		height = f20_local15.Height,
		alignment = Engine.GetCurrentLanguage() and LUI.Alignment.Right or LUI.Alignment.Left,
		color = Colors.s1.overload_red
	} )
	f20_local25:animateToState( "default" )
	local f20_local26 = LUI.UIElement.new( {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = true,
		height = 50
	} )
	local f20_local27 = LUI.UIImage.new()
	f20_local27:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		height = 2,
		material = RegisterMaterial( "white" ),
		alpha = 0.1
	} )
	f20_local27:animateToState( "default" )
	local f20_local28 = {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		width = 20,
		height = 20,
		material = RegisterMaterial( CoD.Material.CoDPoints )
	}
	if f20_local17 then
		f20_local28.left = 8
		f20_local28.leftAnchor = true
	else
		f20_local28.right = -8
		f20_local28.rightAnchor = true
	end
	local f20_local29 = LUI.UIImage.new()
	f20_local29:registerAnimationState( "default", f20_local28 )
	f20_local29:animateToState( "default" )
	local f20_local30 = LUI.UIText.new()
	local f20_local31 = f20_local30
	local f20_local32 = f20_local30.registerAnimationState
	local f20_local33 = "default"
	local f20_local34 = {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = false
	}
	local f20_local35
	if f20_local17 then
		f20_local35 = LUI.Alignment.Right
		if not f20_local35 then
		
		else
			f20_local34.alignment = f20_local35
			f20_local34.left = 30
			f20_local34.right = -30
			f20_local34.font = f20_local16.Font
			f20_local34.height = f20_local16.Height
			f20_local34.color = Colors.generic_button_text_focus_color
			f20_local32( f20_local31, f20_local33, f20_local34 )
			f20_local30:animateToState( "default" )
			f20_local30:setText( Engine.Localize( "LUA_MENU_COST" ) )
			f20_local32 = LUI.UIText.new()
			f20_local33 = f20_local32
			f20_local31 = f20_local32.registerAnimationState
			f20_local34 = "default"
			f20_local35 = {
				leftAnchor = true,
				topAnchor = false,
				rightAnchor = true,
				bottomAnchor = false
			}
			local f20_local36
			if f20_local17 then
				f20_local36 = LUI.Alignment.Left
				if not f20_local36 then
				
				else
					f20_local35.alignment = f20_local36
					f20_local35.left = 30
					f20_local35.right = -30
					f20_local35.font = f20_local16.Font
					f20_local35.height = f20_local16.Height
					f20_local35.color = Colors.generic_button_text_focus_color
					f20_local31( f20_local33, f20_local34, f20_local35 )
					f20_local32:animateToState( "default" )
					f20_arg0.productPanelRoot = self
					f20_arg0.productPanel = f20_local19
					f20_arg0.productPanel.updateTimer = f20_local20
					f20_arg0.productTitle = f20_local21
					f20_arg0.productTitleText = f20_local22
					f20_arg0.productDescription = f20_local23
					f20_arg0.productDescriptionText = f20_local24
					f20_arg0.currencyIcon = f20_local29
					f20_arg0.costLabel = f20_local30
					f20_arg0.costText = f20_local32
					f20_arg0.limitedQuantity = f20_local25
					f20_arg0:addElement( self )
					self:addElement( f20_local19 )
					self:addElement( f20_local20 )
					self:addElement( f20_local21 )
					f20_local21:addElement( f20_local22 )
					self:addElement( f20_local23 )
					f20_local23:addElement( f20_local26 )
					f20_local23:addElement( f20_local24 )
					f20_local23:addElement( f20_local25 )
					f20_local26:addElement( f20_local27 )
					f20_local26:addElement( f20_local29 )
					f20_local26:addElement( f20_local30 )
					f20_local26:addElement( f20_local32 )
				end
			end
			f20_local36 = LUI.Alignment.Right
		end
	end
	f20_local35 = LUI.Alignment.Left
end

LUI.CoDPointStore.AddProductSlider = function ( f21_arg0 )
	local f21_local0 = f21_arg0.properties
	local f21_local1 = f21_local0.exclusiveController
	local f21_local2 = f21_local0.maxProductButtons
	local f21_local3 = f21_local0.product_list_width
	local f21_local4 = f21_local0.product_list_height
	local f21_local5 = f21_local0.category_list_width + 20
	local f21_local6 = f21_local0.product_list_bottom
	local f21_local7 = f21_local0.product_width
	local f21_local8 = f21_local0.product_height
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = true,
		left = f21_local5,
		bottom = f21_local6,
		width = f21_local3,
		height = f21_local4
	} )
	self:animateToState( "default" )
	f21_arg0:addElement( self )
	local f21_local10 = LUI.MenuBuilder.BuildAddChild( self, {
		type = "UIHorizontalNetworkedFixedRendererList",
		id = "cp_product_list",
		states = {
			default = {
				leftAnchor = false,
				topAnchor = false,
				rightAnchor = false,
				bottomAnchor = false,
				width = f21_local7 * f21_local2,
				height = f21_local8
			}
		},
		properties = {
			exclusiveController = f21_local1,
			listChildrenCount = f21_local2,
			dataProvider = LUI.CoDPointStore.ProductDataProvider,
			childBuilder = LUI.CoDPointStore.ProductChildBuilder,
			allowPagedScrolling = false,
			autoScroll = LUI.AutoScroll.AnchoredEdges,
			autoScrollTime = 50,
			menuProps = f21_arg0.properties
		}
	} )
	f21_arg0.productList = f21_local10
	local f21_local11 = LUI.UIButton.new()
	f21_local11.id = "product_list_left_arrow_id"
	f21_local11:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		left = 10,
		width = 20,
		height = 40
	} )
	f21_local11:registerAnimationState( "shifted", {
		leftAnchor = true,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = false,
		left = 0,
		width = 20,
		height = 40
	} )
	f21_local11:animateToState( "default" )
	f21_arg0.navLeftArrow = f21_local11
	f21_local11:registerEventHandler( "update_thumbnail_arrows", LUI.CoDPointStore.OnUpdateHorizontalArrows )
	self:addElement( f21_local11 )
	local f21_local12 = LUI.UIImage.new()
	f21_local12:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "widg_btn_arrow_lt_glow" ),
		alpha = 0
	} )
	f21_local12:registerAnimationState( "glow", {
		alpha = 1
	} )
	f21_local12:animateToState( "default" )
	f21_local11.glow = f21_local12
	f21_local11:addElement( f21_local12 )
	local f21_local13 = LUI.UIImage.new()
	f21_local13:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "widg_btn_arrow_lt" ),
		alpha = 1
	} )
	f21_local13:animateToState( "default" )
	f21_local11.image = f21_local13
	f21_local11:addElement( f21_local13 )
	local f21_local14 = LUI.UIButton.new()
	f21_local14.id = "product_list_right_arrow_id"
	f21_local14:registerAnimationState( "default", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = false,
		right = -10,
		width = 20,
		height = 40
	} )
	f21_local14:registerAnimationState( "shifted", {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = true,
		bottomAnchor = false,
		right = 0,
		width = 20,
		height = 40
	} )
	f21_local14:animateToState( "default" )
	f21_arg0.navRightArrow = f21_local14
	f21_local14:registerEventHandler( "update_thumbnail_arrows", LUI.CoDPointStore.OnUpdateHorizontalArrows )
	self:addElement( f21_local14 )
	local f21_local15 = LUI.UIImage.new()
	f21_local15:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "widg_btn_arrow_rt_glow" ),
		alpha = 0
	} )
	f21_local15:registerAnimationState( "glow", {
		alpha = 1
	} )
	f21_local15:animateToState( "default" )
	f21_local14.glow = f21_local15
	f21_local14:addElement( f21_local15 )
	local f21_local16 = LUI.UIImage.new()
	f21_local16:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		material = RegisterMaterial( "widg_btn_arrow_rt" ),
		alpha = 1
	} )
	f21_local16:animateToState( "default" )
	f21_local14.image = f21_local16
	f21_local14:addElement( f21_local16 )
	return f21_local10
end

LUI.CoDPointStore.CoDPointStoreBusySpinner = function ( menu, controller )
	local self = LUI.UIElement.new()
	local f22_local1 = LUI.MenuBuilder.BuildAddChild( self, {
		type = "live_dialog_text_box",
		id = "live_dialog_text_box_id",
		properties = {
			message = controller.message,
			overlay_alpha = 0,
			top = -DialogPopupDims.Height / 2,
			left = -15
		}
	} )
	return self
end

LUI.CoDPointStore.ShowBusy = function ( f23_arg0, f23_arg1 )
	LUI.FlowManager.RequestAddMenu( nil, "CoDPointStoreBusySpinner", true, f23_arg0, false, {
		message = Engine.Localize( f23_arg1 )
	} )
	DebugPrint( "(CoDPointStore) ShowBusy controller: " .. f23_arg0 .. ", reason: " .. f23_arg1 )
end

LUI.CoDPointStore.HideBusy = function ( f24_arg0, f24_arg1 )
	LUI.FlowManager.RequestLeaveMenuByName( "CoDPointStoreBusySpinner", nil, true )
	DebugPrint( "(CoDPointStore) HideBusy controller: " .. f24_arg0 .. ", reason: " .. f24_arg1 )
end

LUI.CoDPointStore.SetProductPanelItems = function ( f25_arg0, f25_arg1 )
	if f25_arg0.productPanel then
		if f25_arg1 ~= nil and #f25_arg1 ~= 0 then
			f25_arg0.productPanel.items = f25_arg1
			f25_arg0.productPanel.currentItemIndex = 1
			LUI.CoDPointStore.CycleProductPanelItems( f25_arg0.productPanel )
			if #f25_arg1 > 1 then
				LUI.UITimer.Reset( f25_arg0.productPanel.updateTimer )
			else
				LUI.UITimer.Stop( f25_arg0.productPanel.updateTimer )
			end
		else
			LUI.UITimer.Stop( f25_arg0.productPanel.updateTimer )
		end
	end
end

LUI.CoDPointStore.CycleProductPanelItems = function ( f26_arg0, f26_arg1 )
	local f26_local0 = f26_arg0.items
	if f26_local0 and #f26_local0 > 0 then
		local f26_local1 = f26_arg0.currentItemIndex
		local f26_local2 = nil
		repeat
			local f26_local3 = f26_arg0.items[f26_arg0.currentItemIndex]
			if f26_local3 then
				f26_local2 = LUI.InventoryUtils.GetLootData( f26_local3.guid )
				f26_local2.quantity = f26_local3.quantity
			end
			f26_arg0.currentItemIndex = f26_arg0.currentItemIndex % #f26_local0 + 1
		until f26_local2 or f26_arg0.currentItemIndex == f26_local1
		LUI.LootDetailsPanel.Update( f26_arg0, f26_local2 )
	end
end

LUI.CoDPointStore.OnUpdateHorizontalArrows = function ( f27_arg0, f27_arg1 )
	if f27_arg1.visible then
		if not f27_arg0.visible then
			local f27_local0 = MBh.AnimateLoop( {
				{
					"shifted",
					500,
					true,
					true
				},
				{
					"default",
					500,
					true,
					true
				}
			} )
			f27_local0( f27_arg0 )
			f27_local0 = MBh.AnimateLoop( {
				{
					"glow",
					500,
					true,
					true
				},
				{
					"default",
					500,
					true,
					true
				}
			} )
			f27_local0( f27_arg0.glow )
			f27_arg0:show()
			f27_arg0.visible = true
		end
	else
		f27_arg0:hide()
		f27_arg0.visible = false
	end
end

LUI.CoDPointStore.OnCategoryButtonRefresh = function ( f28_arg0, f28_arg1 )
	f28_arg0:setText( CoDPoints.GetCategoryName( f28_arg0.currentListData.categoryKey ) )
end

LUI.CoDPointStore.OnCategoryButtonOver = function ( f29_arg0, f29_arg1 )
	local f29_local0 = f29_arg1.controller
	if f29_arg0.currentListData then
		local f29_local1 = f29_arg0.currentListData.categoryKey
		local f29_local2 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
		if f29_local2.categoryKey ~= f29_local1 then
			f29_local2.categoryDefaultFocus = f29_local1
			f29_local2.categoryKey = f29_local1
			f29_local2.productKey = f29_local2.productDefaultFocus[f29_local1]
			f29_arg0:dispatchEventToParent( {
				name = "refresh_menu",
				immediate = true
			} )
		end
	end
end

LUI.CoDPointStore.OnProductButtonRefresh = function ( f30_arg0, f30_arg1 )
	local f30_local0 = f30_arg0.currentListData.productKey
	local f30_local1 = {
		name = "update_product",
		dispatchChildren = true,
		productKey = f30_local0
	}
	if CoDPoints.DisplayProductAsFirstGuid( f30_local0 ) then
		f30_local1.guid = CoDPoints.GetProductFirstGuid( f30_local0 )
	else
		f30_local1.title = CoDPoints.GetProductName( f30_local0 )
		f30_local1.description = CoDPoints.GetProductDescription( f30_local0 )
		f30_local1.image = CoDPoints.GetProductMaterial( f30_local0 )
	end
	f30_arg0:processEvent( f30_local1 )
end

LUI.CoDPointStore.OnProductGainFocus = function ( f31_arg0, f31_arg1 )
	local f31_local0 = f31_arg1.controller
	if f31_arg0.currentListData then
		local f31_local1 = f31_arg0.currentListData.productKey
		LUI.UIButton.gainFocus( f31_arg0, f31_arg1 )
		local f31_local2 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
		f31_local2.productDefaultFocus[f31_local2.categoryKey] = f31_local1
		if f31_local2.productKey ~= f31_local1 then
			f31_local2.productKey = f31_local1
			f31_arg0:dispatchEventToParent( {
				name = "refresh_menu",
				immediate = true
			} )
		end
	end
end

LUI.CoDPointStore.OnProductLoseFocus = function ( f32_arg0, f32_arg1 )
	LUI.UIButton.loseFocus( f32_arg0, f32_arg1 )
end

LUI.CoDPointStore.OnProductAction = function ( f33_arg0, f33_arg1 )
	local f33_local0 = f33_arg1.controller
	local f33_local1 = f33_arg0.currentListData.productKey
	local f33_local2 = CoDPoints.GetProductVisibility( f33_local1 )
	if f33_local2 == CoDPoints.Visibility.Visible then
		if CoDPoints.GetProductCost( f33_local1 ) <= CoDPoints.GetCoDPoints( f33_local0 ) then
			LUI.CoDPointStore.OnConfirmPurchase( f33_local0, f33_local1 )
		else
			LUI.CoDPointStore.OnInsufficientFunds( f33_local0 )
		end
	elseif f33_local2 == CoDPoints.Visibility.SoldOut then
		LUI.CoDPointStore.OnProductSoldOut( f33_local0 )
	else
		Engine.PlaySound( CoD.SFX.DenySelect )
	end
end

LUI.CoDPointStore.OnConfirmPurchase = function ( f34_arg0, f34_arg1 )
	LUI.FlowManager.RequestPopupMenu( nil, "generic_yesno_popup", true, f34_arg0, false, {
		popup_title = Engine.Localize( "@LUA_MENU_CODPOINT_CONFIRM_PURCHASE_TITLE" ),
		message_text = Engine.Localize( "@LUA_MENU_CODPOINT_CONFIRM_PURCHASE", CoDPoints.GetProductName( f34_arg1 ), CoDPoints.GetProductCost( f34_arg1 ) ),
		yes_text = Engine.Localize( "@MENU_YES" ),
		no_text = Engine.Localize( "@MENU_NO" ),
		yes_action = function ( f35_arg0, f35_arg1 )
			if CoDPoints.Purchase( f34_arg0, f34_arg1 ) then
				LUI.CoDPointStore.ShowBusy( f34_arg0, CoDPoints.BusyReason.PurchasePending )
			else
				LUI.CoDPointStore.OnGenericError( f34_arg0 )
			end
		end
	} )
end

LUI.CoDPointStore.OnGenericError = function ( f36_arg0, f36_arg1 )
	LUI.FlowManager.RequestPopupMenu( nil, "generic_confirmation_popup", true, f36_arg0, false, {
		cancel_will_close = false,
		popup_title = Engine.Localize( "@MENU_ERROR" ),
		message_text = Engine.Localize( "@LUA_MENU_STORE_ERROR_GENERIC" ),
		confirmation_action = function ( f37_arg0, f37_arg1 )
			if f36_arg1 then
				LUI.FlowManager.RequestLeaveMenuByName( "CoDPointStore" )
			end
		end
	} )
end

LUI.CoDPointStore.OnProductSoldOut = function ( f38_arg0, f38_arg1 )
	LUI.FlowManager.RequestPopupMenu( nil, "generic_confirmation_popup", true, f38_arg0, false, {
		cancel_will_close = false,
		popup_title = Engine.Localize( "@MENU_ERROR" ),
		message_text = Engine.Localize( "@LUA_MENU_CODPOINT_SOLD_OUT_MESSAGE" ),
		confirmation_action = f38_arg1
	} )
end

LUI.CoDPointStore.OnInsufficientFunds = function ( f39_arg0 )
	if Engine.IsPC() then
		LUI.FlowManager.RequestPopupMenu( nil, "generic_confirmation_popup", true, f39_arg0, false, {
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = Engine.Localize( "@PLATFORM_CODPOINT_INSUFFICIENT_FUNDS_MESSAGE" )
		} )
	else
		LUI.FlowManager.RequestPopupMenu( nil, "generic_yesno_popup", true, f39_arg0, false, {
			popup_title = Engine.Localize( "@MENU_ERROR" ),
			message_text = Engine.Localize( "@PLATFORM_CODPOINT_INSUFFICIENT_FUNDS_MESSAGE" ),
			yes_text = Engine.Localize( "@MENU_YES" ),
			no_text = Engine.Localize( "@MENU_NO" ),
			yes_action = function ( f40_arg0, f40_arg1 )
				LUI.CoDPointStore.RealMoneyStoreClickThrough( f40_arg1.controller )
			end
		} )
	end
end

LUI.CoDPointStore.RealMoneyStoreClickThrough = function ( f41_arg0 )
	local f41_local0 = false
	if CoDPoints.NumIGSProducts() > 0 then
		f41_local0 = Dlc.TryOpenStoreForPackNames( f41_arg0, CoDPoints.GetIGSProducts(), false )
	end
	if not f41_local0 then
		LUI.CoDPointStore.OnGenericError( f41_arg0 )
	end
end

LUI.CoDPointStore.RefreshButtonHelper = function ( f42_arg0 )
	LUI.ButtonHelperText.ClearHelperTextObjects( f42_arg0.help, {
		sides = "all"
	} )
	f42_arg0:AddBackButton( LUI.CoDPointStore.OnBackButton )
	f42_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( "@LUA_MENU_PURCHASE_CAPS" ),
		side = "right",
		clickable = true
	} )
end

LUI.CoDPointStore.OnConfigFetched = function ( f43_arg0, f43_arg1 )
	local f43_local0 = f43_arg0.properties.exclusiveController
	if CoDPoints.CheckFetchConfig() then
		LUI.CoDPointStore.HideBusy( f43_local0, CoDPoints.BusyReason.FetchingConfig )
		f43_arg0.categoryList:show()
		f43_arg0.categoryList:processEvent( {
			name = "lose_focus",
			controller = f43_local0,
			immediate = true
		} )
		f43_arg0.categoryList:processEvent( {
			name = "data_provider_refresh",
			controller = f43_local0
		} )
		if CoDPoints.NumCategoryKeys() > 0 then
			f43_arg0.categoryList:processEvent( {
				name = "gain_focus",
				controller = f43_local0,
				immediate = true
			} )
		else
			LUI.CoDPointStore.OnGenericError( f43_local0, true )
		end
	else
		LUI.CoDPointStore.OnGenericError( f43_local0, true )
	end
end

LUI.CoDPointStore.Inventory_EventHandler = function ( f44_arg0, f44_arg1 )
	local f44_local0 = f44_arg1.controller
	if not f44_local0 then
		f44_local0 = f44_arg0.properties.exclusiveController
	end
	if f44_arg1.inventoryEventType == LUI.InventoryEventType.TaskCompleted and f44_arg1.inventoryTaskType == LUI.InventoryTaskType.GetSkus then
		LUI.CoDPointStore.HideBusy( f44_local0, CoDPoints.BusyReason.FetchingSkus )
		if f44_arg1.success then
			local f44_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
			if CoDPoints.CheckFetchCategoryProducts( f44_local1.categoryKey ) then
				f44_arg0.productList:show()
				f44_arg0.productList:processEvent( {
					name = "lose_focus",
					controller = f44_local0,
					immediate = true
				} )
				f44_arg0.productList:processEvent( {
					name = "data_provider_refresh",
					controller = f44_local0
				} )
				f44_arg0.productList:processEvent( {
					name = "gain_focus",
					controller = f44_local0,
					immediate = true
				} )
			end
		else
			LUI.CoDPointStore.OnGenericError( f44_local0, true )
		end
	elseif f44_arg1.inventoryEventType == LUI.InventoryEventType.TaskCompleted and f44_arg1.inventoryTaskType == LUI.InventoryTaskType.PurchaseSkus then
		LUI.CoDPointStore.HideBusy( f44_local0, CoDPoints.BusyReason.PurchasePending )
		if f44_arg1.success then
			
		elseif f44_arg1.errorCode == CoDPoints.ErrorCode.SoldOut then
			LUI.CoDPointStore.OnProductSoldOut( f44_local0, LUI.CoDPointStore.RefetchProductCacheHandler )
		else
			LUI.CoDPointStore.OnGenericError( f44_local0 )
		end
		f44_arg0:Refresh()
	end
end

LUI.CoDPointStore.OnBackButton = function ( f45_arg0, f45_arg1 )
	if LUI.FlowManager.IsTopMenuModal() then
		return 
	else
		LUI.FlowManager.RequestLeaveMenu( f45_arg0 )
	end
end

LUI.CoDPointStore.handleGamepadButton = function ( f46_arg0, f46_arg1 )
	if LUI.FlowManager.IsTopMenuModal() then
		return 
	elseif f46_arg0.m_ownerController ~= nil and f46_arg0.m_ownerController ~= f46_arg1.controller then
		DebugPrint( "Item Exclusive to controller " .. f46_arg1.controller )
		return false
	elseif Engine.IsPC() then
		if not f46_arg0.categoryList:isChainInFocus() and (f46_arg1.button == "up" or f46_arg1.button == "down") then
			f46_arg0.categoryList:processEvent( {
				name = "gain_focus",
				immediate = true
			} )
			f46_arg0.categoryList:processEvent( f46_arg1 )
			return nil
		elseif not f46_arg0.productList:isChainInFocus() and (f46_arg1.button == "left" or f46_arg1.button == "right") then
			f46_arg0.productList:processEvent( {
				name = "gain_focus",
				immediate = true
			} )
			f46_arg0.productList:processEvent( f46_arg1 )
			return nil
		end
	end
	if f46_arg1.button ~= "up" and f46_arg1.button ~= "down" and f46_arg1.button ~= "left" and f46_arg1.button ~= "right" then
		f46_arg0.productList:dispatchEventToChildren( f46_arg1 )
		return nil
	end
end

LUI.CoDPointStore.RefetchProductCacheHandler = function ( f47_arg0, f47_arg1 )
	local f47_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
	local f47_local1 = f47_arg1.controller or f47_local0.exclusiveController
	local f47_local2 = f47_local0.categoryKey
	f47_local0.productKey = nil
	CoDPoints.InvalidateCache()
	if CoDPoints.StartFetchCategoryProducts( f47_local1, f47_local2 ) == false then
		LUI.CoDPointStore.OnGenericError( f47_local1, true )
	else
		f47_arg0:dispatchEventToRoot( {
			name = "refresh_menu",
			immediate = true
		} )
	end
end

LUI.CoDPointStore.Refresh = function ( f48_arg0 )
	local f48_local0 = f48_arg0.properties.exclusiveController
	local f48_local1 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
	local f48_local2 = false
	local f48_local3 = CoDPoints.GetValidationToken()
	if f48_local1.validationToken ~= f48_local3 then
		f48_local2 = true
		f48_local1.validationToken = f48_local3
	end
	if f48_arg0.categoryList and (f48_local2 or not f48_arg0.categoryList.initialized) then
		f48_arg0.categoryList.initialized = true
		local f48_local4 = false
		if CoDPoints.CheckFetchConfig() then
			if CoDPoints.NumCategoryKeys() > 0 then
				f48_local4 = true
			else
				LUI.CoDPointStore.OnGenericError( f48_local0, true )
			end
		else
			LUI.CoDPointStore.ShowBusy( f48_local0, CoDPoints.BusyReason.FetchingConfig )
			if CoDPoints.StartFetchConfig() == false then
				LUI.CoDPointStore.OnGenericError( f48_local0, true )
			end
		end
		if f48_local4 then
			f48_arg0.categoryList:show()
			f48_arg0.categoryList:processEvent( {
				name = "lose_focus",
				controller = f48_local0,
				immediate = true
			} )
			f48_arg0.categoryList:processEvent( {
				name = "data_provider_refresh",
				controller = f48_local0
			} )
		else
			f48_arg0.categoryList:hide()
			f48_arg0.categoryList:processEvent( {
				name = "lose_focus",
				controller = f48_local0,
				immediate = true
			} )
		end
	end
	if f48_arg0.balance then
		local f48_local4 = CoDPoints.GetCoDPoints( f48_local0 )
		if f48_local2 or f48_arg0.accountBalance ~= f48_local4 then
			f48_arg0.accountBalance = f48_local4
			f48_arg0.balance:processEvent( {
				name = "update_cod_points",
				codPoints = f48_local4
			} )
		end
	end
	if f48_arg0.productPanelRoot and f48_arg0.productPanel and f48_arg0.productDescription then
		local f48_local4 = f48_local1.productKey
		local f48_local5 = f48_local1.categoryKey
		if f48_local2 or f48_arg0.productPanel.productKey ~= f48_local4 then
			f48_arg0.productPanel.productKey = f48_local4
			local f48_local6 = false
			if f48_local4 and CoDPoints.CheckFetchCategoryProducts( f48_local5 ) and CoDPoints.CheckFetchProduct( f48_local4 ) then
				LUI.CoDPointStore.SetProductPanelItems( f48_arg0, CoDPoints.GetProductGuidItems( f48_local4 ) )
				if f48_arg0.productTitleText then
					f48_arg0.productTitleText:setText( CoDPoints.GetProductName( f48_local4 ) )
				end
				if f48_arg0.productDescriptionText then
					f48_arg0.productDescriptionText:setText( CoDPoints.GetProductDescription( f48_local4 ) )
					f48_arg0.productDescriptionText.text:setForceLineBreaks( true )
				end
				if f48_arg0.costText then
					f48_arg0.costText:setText( CoDPoints.GetProductCost( f48_local4 ) )
				end
				if f48_arg0.limitedQuantity then
					f48_arg0.limitedQuantity:setText( CoDPoints.GetProductLimitedQuantityMessage( f48_local4 ) )
				end
				f48_local6 = true
			end
			if f48_local6 then
				f48_arg0.productPanelRoot:show()
			else
				f48_arg0.productPanelRoot:hide()
			end
		end
	end
	if f48_arg0.productList then
		local f48_local4 = f48_local1.categoryKey
		if f48_local2 or f48_arg0.productList.categoryKey ~= f48_local4 then
			f48_arg0.productList.categoryKey = f48_local4
			local f48_local5 = false
			if f48_local4 then
				if not f48_local1.forceFetchCategoryProductsOnce and CoDPoints.CheckFetchCategoryProducts( f48_local4 ) then
					f48_local5 = true
				else
					f48_local1.forceFetchCategoryProductsOnce = nil
					LUI.CoDPointStore.ShowBusy( f48_local0, CoDPoints.BusyReason.FetchingSkus )
					if CoDPoints.StartFetchCategoryProducts( f48_local0, f48_local4 ) == false then
						LUI.CoDPointStore.OnGenericError( f48_local0, true )
					end
				end
			end
			if f48_local5 then
				f48_arg0.productList:show()
				f48_arg0.productList:processEvent( {
					name = "lose_focus",
					controller = f48_local0,
					immediate = true
				} )
				f48_arg0.productList:processEvent( {
					name = "data_provider_refresh",
					controller = f48_local0
				} )
				f48_arg0.productList:processEvent( {
					name = "gain_focus",
					controller = f48_local0,
					immediate = true
				} )
			else
				f48_arg0.productList:hide()
				f48_arg0.productList:processEvent( {
					name = "lose_focus",
					controller = f48_local0,
					immediate = true
				} )
			end
		end
		if f48_arg0.navLeftArrow then
			f48_arg0.navLeftArrow:processEvent( {
				name = "update_thumbnail_arrows",
				visible = LUI.UINetworkedFixedRendererList.canScrollBack( f48_arg0.productList )
			} )
		end
		if f48_arg0.navRightArrow then
			f48_arg0.navRightArrow:processEvent( {
				name = "update_thumbnail_arrows",
				visible = LUI.UINetworkedFixedRendererList.canScrollForward( f48_arg0.productList )
			} )
		end
	end
	f48_arg0:RefreshButtonHelper()
end

f0_local0 = function ()
	CoDPoints.InitializeCache()
	local f49_local0 = LUI.FlowManager.GetMenuScopedDataByMenuName( "CoDPointStore" )
	f49_local0.validationToken = CoDPoints.GetValidationToken()
	f49_local0.forceFetchCategoryProductsOnce = true
end

f0_local1 = function ()
	CoDPoints.DisposeCache()
	LUI.FlowManager.RequestLeaveMenuByName( "CoDPointStoreBusySpinner" )
end

LUI.MenuBuilder.registerType( "CoDPointStore", LUI.CoDPointStore.build )
LUI.MenuBuilder.registerPopupType( "CoDPointStoreBusySpinner", LUI.CoDPointStore.CoDPointStoreBusySpinner )
LUI.FlowManager.RegisterStackPushBehaviour( "CoDPointStore", PersistentBackground.StackFunc( PersistentBackground.Variants.StoreBackground, nil, f0_local0 ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "CoDPointStore", PersistentBackground.StackFunc( PersistentBackground.Variants.StoreBackground ) )
LUI.FlowManager.RegisterStackPopBehaviour( "CoDPointStore", f0_local1 )
LockTable( _M )
