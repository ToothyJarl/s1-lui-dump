function sns_category_window()
	return {
		type = "UIElement",
		id = "sns_category_window_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = GenericMenuDims.menu_top,
				height = 500,
				left = GenericMenuDims.menu_left,
				right = GenericMenuDims.menu_right_standard + (Engine.IsZombiesMode() and 15 or 0)
			}
		},
		properties = {
			feeder = nil,
			initialDlcName = ""
		},
		children = {
			{
				type = "UIElement",
				id = "padding",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						top = 1,
						bottom = 0,
						left = 1,
						right = -1
					}
				},
				children = {
					{
						type = "UIVerticalList",
						id = "category_list_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								top = 0,
								bottom = 0,
								spacing = 0
							}
						},
						childrenFeeder = MBh.Property( "feeder" )
					}
				}
			}
		}
	}
end

function sns_thumbnail()
	local f2_local0 = CoD.TextSettings.TitleFontTinyBold
	return {
		type = "UIButton",
		id = "sns_category_window_id",
		properties = {
			item_id = -1,
			file_id = "",
			item_index = -1,
			thumbName = "",
			seen_index = -1
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = 0,
				bottom = Sns.Dims.Thumbnail.height,
				left = 0,
				right = Sns.Dims.Thumbnail.width
			}
		},
		children = {
			{
				type = "UIBackgroundPanel",
				id = "tab_bkg",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = 0,
						height = Sns.Dims.Thumbnail.TabHeight,
						left = 0,
						width = Sns.Dims.Thumbnail.TabWidth,
						alpha = 0
					}
				},
				properties = {
					item_index = MBh.Property( "item_index" ),
					article_index = MBh.Property( "article_index" ),
					borderAlpha = 0.45
				},
				children = {
					{
						type = "UIText",
						id = "purchased_text_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = 5,
								height = f2_local0.Height,
								left = 10,
								right = 20,
								font = f2_local0.Font,
								color = Colors.s1.text_focused,
								alignment = LUI.Alignment.Left
							}
						},
						properties = {
							text = Engine.Localize( "@LUA_MENU_PURCHASED_CAPS" ),
							glowColor = Colors.generic_highlight_glow
						}
					}
				},
				handlers = {
					update_purchase_checkboxes = function ( f3_arg0, f3_arg1 )
						local f3_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f3_arg0 )
						local f3_local1 = Store.IsItemPurchasedByIndex( f3_local0.category, f3_arg0.properties.item_index )
						local f3_local2 = f3_local0.articleInfoList[f3_arg0.properties.article_index]
						local f3_local3
						if f3_local2.productGroup == nil or f3_local2.productGroup == "" then
							f3_local3 = false
						else
							f3_local3 = true
						end
						local f3_local4 = f3_arg0:getChildById( "purchased_text_id" )
						if f3_local3 then
							local f3_local5 = Store.GetProductGroupInfo( f3_local0.category, f3_local2.productGroup )
							f3_local4:setText( Engine.Localize( "@LUA_MENU_PURCHASED_COUNT_CAPS", f3_local5.num_of_items_purchased, f3_local5.total_items ) )
						else
							f3_local4:setText( Engine.Localize( "@LUA_MENU_PURCHASED_CAPS" ) )
						end
						if f3_local1 or f3_local3 then
							f3_arg0:show()
						else
							f3_arg0:hide()
						end
					end
					
				}
			},
			{
				type = "UIBackgroundPanel",
				id = "img_bkg",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = Sns.Dims.Thumbnail.TabHeight,
						bottom = 0,
						left = 0,
						right = 0
					}
				},
				properties = {
					file_id = MBh.Property( "file_id" ),
					thumbName = MBh.Property( "thumbName" ),
					item_id = MBh.Property( "item_id" ),
					seen_index = MBh.Property( "seen_index" ),
					item_index = MBh.Property( "item_index" ),
					borderAlpha = 0.45
				},
				children = {
					{
						type = "ContentServerImage",
						id = "sns_thumbnail_image",
						properties = {
							file_id = MBh.Property( "file_id" ),
							thumbName = MBh.Property( "thumbName" )
						},
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = false,
								rightAnchor = false,
								width = 186,
								height = 93,
								alpha = 0
							}
						},
						handlers = {
							download_complete = function ( f4_arg0, f4_arg1 )
								local f4_local0 = f4_arg0:getParent()
								f4_local0:processEvent( {
									name = "done_loading"
								} )
							end
							,
							material_lost = function ( f5_arg0, f5_arg1 )
								local f5_local0 = f5_arg0:getParent()
								f5_local0:processEvent( {
									name = "start_loading"
								} )
							end
							,
							start_loading = function ( f6_arg0, f6_arg1 )
								f6_arg0:hide()
							end
							,
							done_loading = function ( f7_arg0, f7_arg1 )
								f7_arg0:show()
							end
							
						}
					},
					{
						type = "UIElement",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								left = 1,
								right = -1,
								top = 1,
								bottom = -1,
								alpha = 1
							}
						},
						handlers = {
							start_loading = function ( f8_arg0, f8_arg1 )
								f8_arg0:show()
							end
							,
							done_loading = function ( f9_arg0, f9_arg1 )
								f9_arg0:hide()
							end
							
						},
						children = {
							{
								type = "UIImage",
								states = {
									default = {
										topAnchor = true,
										bottomAnchor = true,
										leftAnchor = true,
										rightAnchor = true,
										material = RegisterMaterial( "white" ),
										red = 0,
										green = 0,
										blue = 0,
										alpha = 0.25
									}
								}
							},
							{
								type = "live_dialog_processing_widget",
								id = "popup_diamond_id"
							}
						}
					},
					{
						type = "UIImage",
						id = "sns_thumbnail_sale_banner",
						properties = {
							item_id = MBh.Property( "item_id" )
						},
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = true,
								bottom = -1,
								width = 48,
								right = -2,
								height = 32,
								material = RegisterMaterial( "icon_sale" ),
								alpha = 1
							}
						},
						handlers = {
							update_sale_banners = function ( f10_arg0, f10_arg1 )
								local f10_local0 = Sns.GetScopedArticleInfo( f10_arg0, "sale" )
								if f10_local0 and f10_local0 > 0 then
									f10_arg0:show()
								else
									f10_arg0:hide()
								end
							end
							
						}
					},
					{
						type = "UIImage",
						id = "sns_thumbnail_new_banner",
						properties = {
							item_id = MBh.Property( "item_id" ),
							seen_index = MBh.Property( "seen_index" ),
							item_index = MBh.Property( "item_index" )
						},
						states = {
							default = {
								topAnchor = false,
								bottomAnchor = true,
								leftAnchor = false,
								rightAnchor = true,
								bottom = -1,
								width = 32,
								right = -2,
								height = 32,
								material = RegisterMaterial( CoD.Material.NewSticker ),
								alpha = 1
							}
						},
						handlers = {
							update_new_banners = function ( f11_arg0, f11_arg1 )
								local f11_local0 = Sns.GetScopedArticleInfo( f11_arg0 )
								local f11_local1 = LUI.FlowManager.GetMenuScopedDataFromElement( f11_arg0 )
								local f11_local2 = f11_arg0.properties.seen_index
								local f11_local3 = true
								if f11_local1.viewedNewItemIndex ~= nil and f11_local1.viewedNewItemIndex == f11_arg0.properties.item_index then
									f11_local3 = false
								elseif f11_local2 ~= nil and f11_local2 ~= -1 then
									f11_local3 = Store.GetNewStoreItemBreadcrumbState( f11_local2 )
								end
								local f11_local4 = f11_arg0
								local f11_local5 = f11_arg0.setAlpha
								local f11_local6
								if not f11_local3 then
									f11_local6 = 1
									if not f11_local6 then
									
									else
										f11_local5( f11_local4, f11_local6 )
									end
								end
								f11_local6 = 0
							end
							
						}
					},
					{
						type = "generic_border",
						id = "sns_thumbnail_border_id",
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
							gain_focus = function ( f12_arg0, f12_arg1 )
								f12_arg0:show()
							end
							,
							lose_focus = function ( f13_arg0, f13_arg1 )
								f13_arg0:hide()
							end
							
						}
					}
				}
			}
		}
	}
end

ArticleLeft = 360
function sns_thumbnail_window()
	local f14_local0 = Sns.Dims.Thumbnail.width * Sns.MaxVisibleArticles + Sns.HListOffset * 2
	local f14_local1 = 5
	local f14_local2 = 10
	local f14_local3 = 70
	return {
		type = "UIElement",
		id = "store_thumbnail_window_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = 480,
				height = Sns.Dims.Thumbnail.height,
				left = ArticleLeft,
				width = f14_local0
			}
		},
		properties = {
			feeder = nil,
			initialDlcName = ""
		},
		children = {
			{
				type = "UIStencil",
				id = "thumbnail_window_stencil_id",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = true,
						top = 0,
						bottom = 0,
						left = Sns.HListOffset,
						right = -Sns.HListOffset
					}
				},
				children = {
					{
						type = "UIHorizontalList",
						id = "thumbnail_list_id",
						states = {
							default = {
								leftAnchor = true,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = true,
								left = 0,
								right = 0,
								top = 0,
								bottom = 0,
								spacing = Sns.HListSpacing
							}
						},
						childrenFeeder = MBh.Property( "feeder" ),
						handlers = {
							show_fetching_metadata = function ( f15_arg0, f15_arg1 )
								f15_arg0:processEvent( {
									name = "lose_focus",
									immediate = true
								} )
								f15_arg0:hide()
							end
							,
							hide_fetching_metadata = function ( f16_arg0, f16_arg1 )
								f16_arg0:show()
							end
							,
							refresh_thumbnails = RefreshThumbnails,
							refresh_purchases = RefreshPurchases
						}
					}
				}
			},
			{
				type = "UIButton",
				id = "thumbnail_list_left_arrow_id",
				properties = {
					visible = false
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = f14_local3,
						left = -f14_local1,
						width = 20,
						height = 40
					},
					shifted = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = f14_local3,
						left = -f14_local2,
						width = 20,
						height = 40
					}
				},
				handlers = {
					update_thumbnail_arrows = function ( f17_arg0, f17_arg1 )
						if f17_arg1.left_visible then
							if not f17_arg0.properties.visible then
								f17_arg0:show()
								local f17_local0 = MBh.AnimateLoop( {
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
								f17_local0( f17_arg0, f17_arg1 )
								f17_local0 = f17_arg0:getChildById( "thumbnail_list_left_arrow_glow_image_id" )
								if f17_local0 then
									local f17_local1 = MBh.AnimateLoop( {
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
									f17_local1( f17_local0, f17_arg1 )
								end
								f17_arg0.properties.visible = true
							end
						else
							f17_arg0:hide()
							f17_arg0.properties.visible = false
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "thumbnail_list_left_arrow_glow_image_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								material = RegisterMaterial( "widg_btn_arrow_lt_glow" ),
								alpha = 0
							},
							glow = {
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "thumbnail_list_left_arrow_image_id",
						states = {
							default = {
								material = RegisterMaterial( "widg_btn_arrow_lt" ),
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 0,
								left = 0,
								right = 0
							}
						}
					}
				}
			},
			{
				type = "UIButton",
				id = "thumbnail_list_right_arrow_id",
				properties = {
					visible = false
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						top = f14_local3,
						right = f14_local1,
						width = 20,
						height = 40
					},
					shifted = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						top = f14_local3,
						right = f14_local2,
						width = 20,
						height = 40
					}
				},
				handlers = {
					update_thumbnail_arrows = function ( f18_arg0, f18_arg1 )
						if f18_arg1.right_visible then
							if not f18_arg0.properties.visible then
								f18_arg0:show()
								local f18_local0 = MBh.AnimateLoop( {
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
								f18_local0( f18_arg0, f18_arg1 )
								f18_local0 = f18_arg0:getChildById( "thumbnail_list_right_arrow_glow_image_id" )
								if f18_local0 then
									local f18_local1 = MBh.AnimateLoop( {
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
									f18_local1( f18_local0, f18_arg1 )
								end
								f18_arg0.properties.visible = true
							end
						else
							f18_arg0:hide()
							f18_arg0.properties.visible = false
						end
					end
					
				},
				children = {
					{
						type = "UIImage",
						id = "thumbnail_list_right_arrow_glow_image_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								material = RegisterMaterial( "widg_btn_arrow_rt_glow" ),
								alpha = 0
							},
							glow = {
								alpha = 1
							}
						}
					},
					{
						type = "UIImage",
						id = "thumbnail_list_right_arrow_image_id",
						states = {
							default = {
								material = RegisterMaterial( "widg_btn_arrow_rt" ),
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 0,
								left = 0,
								right = 0
							}
						}
					}
				}
			}
		}
	}
end

function sns_article_detail_widget()
	return {
		type = "UIElement",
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
		properties = {
			label_text = "Placeholder Label",
			value_text = "Placeholder Value",
			width = 160
		},
		children = {
			{
				type = "UIMarqueeText",
				id = "sns_article_detail_widget_label_id",
				properties = {
					text = MBh.Property( "label_text" ),
					width = MBh.Property( "width" )
				},
				states = {
					default = CoD.ColorizeState( Colors.secondary_text_color, {
						left = 0,
						top = 0,
						width = MBh.Property( "width" ),
						height = CoD.TextSettings.BodyFontBold.Height,
						font = CoD.TextSettings.BodyFontBold.Font,
						alignment = LUI.Alignment.Center
					} )
				}
			},
			{
				type = "UIElement",
				id = "sns_article_detail_widget_value_bg_id",
				states = {
					default = {
						top = CoD.TextSettings.BodyFontBold.Height + 2,
						left = 0,
						width = MBh.Property( "width" ),
						height = 24
					}
				},
				children = {
					{
						type = "generic_border",
						properties = {
							border_red = Swatches.GenericMenu.Border.r,
							border_green = Swatches.GenericMenu.Border.g,
							border_blue = Swatches.GenericMenu.Border.b
						}
					},
					{
						type = "UIImage",
						states = {
							default = CoD.ColorizeState( Swatches.GenericMenu.Background, {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true,
								top = 0,
								bottom = 0,
								left = 0,
								right = 0,
								alpha = 1
							} )
						}
					},
					{
						type = "UIMarqueeText",
						id = "sns_article_detail_widget_value_id",
						properties = {
							text = MBh.Property( "value_text" ),
							width = MBh.Property( "width" )
						},
						states = {
							default = CoD.ColorizeState( Colors.white, {
								topAnchor = false,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								left = 0,
								right = 0,
								height = CoD.TextSettings.BodyFontBold.Height,
								font = CoD.TextSettings.BodyFontBold.Font,
								alignment = LUI.Alignment.Center
							} )
						}
					}
				}
			}
		}
	}
end

function sns_article_countdown_widget()
	return {
		type = "UIElement",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = 0,
				right = 0,
				alpha = 0
			}
		},
		handlers = {
			show_article_countdown = function ( f21_arg0, f21_arg1 )
				f21_arg0:show()
			end
			,
			show_article_purchaseinfo = function ( f22_arg0, f22_arg1 )
				f22_arg0:hide()
			end
			,
			hide_article_overlays = function ( f23_arg0, f23_arg1 )
				f23_arg0:hide()
			end
			
		},
		children = {
			{
				type = "UIText",
				id = "sns_countdown_widget_label_id",
				properties = {
					text = "Time Left: "
				},
				states = {
					default = {
						left = -80,
						top = 45,
						width = 160,
						height = CoD.TextSettings.BodyFontBold.Height,
						font = CoD.TextSettings.BodyFontBold.Font,
						alignment = LUI.Alignment.Center,
						red = 0.7,
						green = 0.7,
						blue = 0.7
					}
				}
			},
			{
				type = "UILongCountdown",
				id = "sns_countdown_widget_time_id",
				properties = {
					end_time = 0
				},
				states = {
					default = {
						left = -80,
						top = 65,
						width = 160,
						height = CoD.TextSettings.BodyFontBold.Height,
						font = CoD.TextSettings.BodyFontBold.Font,
						alignment = LUI.Alignment.Center
					}
				},
				handlers = {
					update_article_details = function ( f24_arg0, f24_arg1 )
						if f24_arg1.end_time then
							f24_arg0:setEndTime( Sns.GetScopedArticleInfo( f24_arg0, "endTime" ) )
						end
					end
					
				}
			}
		}
	}
end

PurchaseInfoHeight = 54
function sns_article_purchaseinfo_widget()
	return {
		type = "UIBackgroundPanel",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = PurchaseInfoHeight,
				left = 0,
				right = 0,
				alpha = 0
			}
		},
		properties = {
			borderAlpha = 0.45
		},
		handlers = {
			show_article_countdown = function ( f26_arg0, f26_arg1 )
				f26_arg0:hide()
			end
			,
			show_article_purchaseinfo = function ( f27_arg0, f27_arg1 )
				f27_arg0:show()
			end
			,
			hide_article_overlays = function ( f28_arg0, f28_arg1 )
				f28_arg0:hide()
			end
			
		},
		children = {
			{
				type = "sns_value_bar",
				id = "sns_article_cost_bar",
				properties = {
					title_text = Engine.Localize( "@LUA_MENU_COST" ),
					top = 0
				}
			}
		}
	}
end

function sns_article()
	local f29_local0 = CoD.TextSettings.BodyFont24
	local f29_local1 = 369
	local f29_local2 = 850
	local f29_local3 = 450
	local f29_local4 = f29_local2 - f29_local3
	local f29_local5 = 23
	local f29_local6 = 10
	return {
		type = "UIElement",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = GenericMenuDims.menu_top,
				height = f29_local1,
				left = ArticleLeft,
				width = f29_local2,
				alpha = 0
			}
		},
		handlers = {
			show_fetching_metadata = function ( f30_arg0, f30_arg1 )
				f30_arg0:hide()
			end
			,
			hide_fetching_metadata = function ( f31_arg0, f31_arg1 )
				f31_arg0:show()
			end
			
		},
		children = {
			{
				type = "generic_menu_titlebar",
				id = "article_details_window_title_id",
				properties = {
					title_bar_alignment = LUI.Alignment.Center
				},
				handlers = {
					update_article_details = function ( f32_arg0, f32_arg1 )
						f32_arg0:processEvent( {
							name = "update_title",
							title_text = Sns.GetScopedArticleInfo( f32_arg0, "title" )
						} )
					end
					
				}
			},
			{
				type = "UIBackgroundPanel",
				id = "article_details_window_backdrpo_id",
				properties = {
					borderAlpha = 0.45
				},
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						left = 0,
						width = f29_local3,
						top = GenericTitleBarDims.TitleBarHeight,
						height = f29_local1 - GenericTitleBarDims.TitleBarHeight - PurchaseInfoHeight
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
								left = f29_local6,
								right = -f29_local6,
								top = f29_local5,
								height = (f29_local3 - 2 * f29_local6) / 2
							}
						},
						children = {
							{
								type = "ContentServerImage",
								id = "article_details_window_image_id",
								states = {
									default = {
										topAnchor = true,
										bottomAnchor = true,
										leftAnchor = true,
										rightAnchor = true,
										alpha = 0
									}
								},
								handlers = {
									update_article_details = function ( f33_arg0, f33_arg1 )
										local f33_local0 = Sns.GetScopedArticleInfo( f33_arg0, "image" )
										local f33_local1 = f33_arg0:getParent()
										f33_local1:processEvent( {
											name = "start_loading"
										} )
										f33_arg0:setFileId( f33_local0 )
									end
									,
									download_complete = function ( f34_arg0, f34_arg1 )
										local f34_local0 = f34_arg0:getParent()
										f34_local0:processEvent( {
											name = "done_loading"
										} )
									end
									,
									material_lost = function ( f35_arg0, f35_arg1 )
										local f35_local0 = f35_arg0:getParent()
										f35_local0:processEvent( {
											name = "start_loading"
										} )
									end
									,
									start_loading = function ( f36_arg0, f36_arg1 )
										f36_arg0:hide()
									end
									,
									done_loading = function ( f37_arg0, f37_arg1 )
										f37_arg0:show()
									end
									
								}
							},
							{
								type = "UIElement",
								states = {
									default = {
										alpha = 1
									}
								},
								handlers = {
									start_loading = function ( f38_arg0, f38_arg1 )
										f38_arg0:show()
									end
									,
									done_loading = function ( f39_arg0, f39_arg1 )
										f39_arg0:hide()
									end
									
								},
								children = {
									{
										type = "live_dialog_processing_widget",
										id = "popup_diamond_id"
									}
								}
							}
						}
					},
					{
						type = "sns_article_purchaseinfo_widget"
					},
					{
						type = "sns_article_countdown_widget"
					}
				}
			},
			{
				type = "UIBackgroundPanel",
				id = "article_details_desc_bkg_id",
				properties = {
					borderAlpha = 0.45
				},
				states = {
					default = {
						topAnchor = true,
						leftAnchor = true,
						left = f29_local3,
						top = GenericTitleBarDims.TitleBarHeight,
						width = f29_local4,
						height = f29_local1 - GenericTitleBarDims.TitleBarHeight
					}
				},
				children = {
					{
						type = "UIMarqueeText",
						id = "article_details_window_desc_id",
						properties = {
							textHeight = f29_local0.Height,
							scrollSpeed = 50,
							useTextWrapping = true
						},
						states = {
							default = CoD.ColorizeState( Colors.md_grey, {
								topAnchor = true,
								leftAnchor = true,
								left = f29_local5,
								top = f29_local5,
								width = f29_local4 - f29_local5 * 2,
								height = 11 * f29_local0.Height,
								font = f29_local0.Font,
								alignment = LUI.Alignment.Left,
								alpha = 1
							} )
						},
						handlers = {
							update_article_details = function ( f40_arg0, f40_arg1 )
								f40_arg0:setText( Sns.GetScopedArticleInfo( f40_arg0, "details" ) )
								f40_arg0.text:setForceLineBreaks( true )
							end
							
						}
					}
				}
			}
		}
	}
end

function sns_fetching_category_spinner()
	return {
		type = "UIElement",
		states = {
			default = {
				alpha = 0
			}
		},
		handlers = {
			hide_fetching_metadata = function ( f42_arg0, f42_arg1 )
				f42_arg0:hide()
			end
			,
			show_fetching_metadata = function ( f43_arg0, f43_arg1 )
				f43_arg0:show()
			end
			
		},
		children = {
			{
				type = "live_dialog_text_box",
				id = "live_dialog_text_box_id",
				properties = {
					message = Engine.Localize( "LUA_MENU_RETRIEVING_INFO" ),
					overlay_alpha = 0,
					top = -DialogPopupDims.Height / 2,
					left = -15
				}
			}
		}
	}
end

function sns_value_bar_children_feeder( f44_arg0 )
	local f44_local0 = {}
	local f44_local1 = CoD.TextSettings.TitleFontMedium
	local f44_local2 = 10
	local f44_local3 = 14
	f44_local0[#f44_local0 + 1] = {
		type = "UIText",
		id = "sns_value_bar_title_text",
		states = {
			default = CoD.ColorizeState( Colors.white, {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = f44_local3,
				height = f44_local1.Height,
				left = f44_local2,
				right = 0,
				font = f44_local1.Font,
				alignment = LUI.Alignment.Left
			} )
		},
		properties = {
			text = f44_arg0.title_text
		}
	}
	f44_local0[#f44_local0 + 1] = {
		type = "UIText",
		id = "sns_value_bar_value_text",
		states = {
			default = CoD.ColorizeState( Colors.s1.text_focused, {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = true,
				top = f44_local3,
				height = f44_local1.Height,
				left = -180,
				right = -f44_local2,
				font = f44_local1.Font,
				alignment = LUI.Alignment.Right
			} ),
			purchased = CoD.ColorizeState( Colors.s1.text_focused, {} )
		},
		properties = {
			glowColor = Colors.generic_highlight_glow
		},
		handlers = {
			show_article_purchaseinfo = function ( f45_arg0, f45_arg1 )
				if Sns.GetScopedArticleInfo( f45_arg0, "purchased" ) then
					f45_arg0:setText( Engine.Localize( "@LUA_MENU_PURCHASED_CAPS" ) )
					f45_arg0:animateToState( "purchased" )
				else
					local f45_local0 = Sns.GetScopedArticleInfo( f45_arg0, "sale" )
					if f45_local0 == 0 then
						f45_arg0:setText( Sns.GetScopedArticleInfo( f45_arg0, "cost" ) )
					else
						f45_arg0:setText( f45_local0 )
					end
					f45_arg0:animateToState( "default" )
				end
			end
		}
	}
	f44_local0[#f44_local0 + 1] = {
		type = "UIText",
		id = "sns_value_bar_old_cost_text",
		states = {
			default = CoD.ColorizeState( Colors.secondary_text_color, {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = false,
				rightAnchor = true,
				top = f44_local3,
				height = f44_local1.Height,
				left = -180,
				right = -f44_local2,
				font = f44_local1.Font,
				alignment = LUI.Alignment.Right,
				alpha = 1
			} )
		},
		handlers = {
			show_article_purchaseinfo = function ( f46_arg0, f46_arg1 )
				if Sns.GetScopedArticleInfo( f46_arg0, "purchased" ) then
					f46_arg0:hide()
					return false
				end
				local f46_local0 = Sns.GetScopedArticleInfo( f46_arg0, "sale" )
				if f46_local0 == 0 then
					f46_arg0:hide()
				else
					local f46_local1 = Sns.GetScopedArticleInfo( f46_arg0, "cost" )
					local f46_local2, f46_local3, f46_local4, f46_local5 = GetTextDimensions( f46_local0, f44_local1.Font, f44_local1.Height )
					local f46_local6 = f46_local4 - f46_local2
					local f46_local7, f46_local8, f46_local9, f46_local10 = GetTextDimensions( f46_local1, f44_local1.Font, f44_local1.Height )
					f46_arg0:registerAnimationState( "default", {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = true,
						top = f44_local3,
						height = f44_local1.Height,
						left = -(f46_local9 - f46_local7) - f46_local6 - 25,
						right = -f46_local6 - 25,
						font = f44_local1.Font,
						alignment = LUI.Alignment.Right,
						color = Colors.s1.text_disabled,
						alpha = 1
					} )
					f46_arg0:show()
					f46_arg0:setText( f46_local1 )
				end
				return false
			end
		},
		children = {
			{
				type = "UIImage",
				id = "sns_value_bar_old_cost_strikethrough_id",
				states = {
					default = CoD.ColorizeState( Colors.white, {
						material = RegisterMaterial( "white" ),
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = 15,
						height = 2,
						left = -4,
						right = 4
					} )
				}
			}
		}
	}
	return f44_local0
end

function sns_value_bar()
	return {
		type = "UIElement",
		properties = {
			value_text = "",
			top = 0
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = MBh.Property( "top" ),
				height = PurchaseInfoHeight,
				left = 0,
				right = 0
			}
		},
		childrenFeeder = sns_value_bar_children_feeder
	}
end

LUI.SocialFeedTicker = {}
LUI.SocialFeedTicker = InheritFrom( LUI.UIElement )
LUI.SocialFeedTicker.new = function ( f48_arg0, f48_arg1, f48_arg2 )
	if not Sns.SocialFeedEnabled() then
		return LUI.UIElement.new()
	end
	local f48_local0 = 0.75
	local f48_local1 = 95
	local self = LUI.UIElement.new( CoD.CreateState( 0, -124, 0, -54, CoD.AnchorTypes.BottomLeftRight ) )
	self.id = "social_feed_ticker_id"
	self:registerEventHandler( "change_ticker_story", Sns.ChangeTickerStory )
	local f48_local3 = CoD.CreateState( 0, 0, 20, 0, CoD.AnchorTypes.TopBottomLeft )
	f48_local3.material = RegisterMaterial( "box_feed_content_lt" )
	f48_local3.alpha = f48_local0
	local f48_local4 = LUI.UIImage.new( f48_local3 )
	f48_local4.id = "ticker_left_cap_id"
	self:addElement( f48_local4 )
	f48_local3 = CoD.CreateState( 20, 0, -20, 0, CoD.AnchorTypes.All )
	f48_local3.material = RegisterMaterial( "box_feed_content_mid" )
	f48_local3.alpha = f48_local0
	local f48_local5 = LUI.UIImage.new( f48_local3 )
	f48_local5.id = "ticker_mid_bg_id"
	self:addElement( f48_local5 )
	f48_local3 = CoD.CreateState( -20, 0, 0, 0, CoD.AnchorTypes.TopBottomRight )
	f48_local3.material = RegisterMaterial( "box_feed_content_rt" )
	f48_local3.alpha = f48_local0
	local f48_local6 = LUI.UIImage.new( f48_local3 )
	f48_local6.id = "ticker_right_cap_id"
	self:addElement( f48_local6 )
	local f48_local7 = LUI.UIButton.new( CoD.CreateState( 5, 26, -5, -21, CoD.AnchorTypes.All ) )
	f48_local7.id = "ticker_stencil_id"
	f48_local7:setUseStencil( true )
	f48_local7.requireFocusType = FocusType.MouseOver
	f48_local7:registerEventHandler( "button_action", function ( element, event )
		Sns.OpenSocialFeed( element, event.controller, f48_arg1 and f48_arg1.isLobbyTicker or false )
	end )
	self:addElement( f48_local7 )
	local f48_local8 = 30
	local f48_local9 = 20
	local f48_local10 = f48_local1
	if SocialFeed.HasUnreadArticles( Engine.GetControllerForLocalClient( 0 ) ) then
		f48_local3 = CoD.CreateState( f48_local1 - 30, -12, f48_local1 - 6, 12, CoD.AnchorTypes.Left )
		f48_local3.material = RegisterMaterial( "icon_new" )
		local f48_local11 = LUI.UIImage.new( f48_local3 )
		f48_local11.id = "ticker_new_icon_id"
		f48_local7:addElement( f48_local11 )
	end
	if CoD.UsingController() then
		f48_local10 = f48_local10 + f48_local8 + 7
		f48_local3 = CoD.CreateState( f48_local1, -f48_local8 / 2, f48_local1 + f48_local8, f48_local8 / 2, CoD.AnchorTypes.Left )
		f48_local3.font = CoD.TextSettings.NormalFont.Font
		f48_local3.alignment = LUI.Alignment.Left
		CoD.ColorizeState( Colors.white, f48_local3 )
		local f48_local11 = LUI.UIText.new( f48_local3 )
		f48_local11.id = "ticker_button_icon_id"
		f48_local11:setText( Engine.Localize( "@LUA_MENU_PAD_LEFT_SHOULDER_BUTTON" ) )
		f48_local7:addElement( f48_local11 )
	end
	local f48_local11 = CoD.TextSettings.NormalFont.Height / 2
	f48_local3 = CoD.CreateState( f48_local10, -f48_local11, f48_local10, f48_local11, CoD.AnchorTypes.LeftRight )
	f48_local3.font = CoD.TextSettings.NormalFont.Font
	f48_local3.alignment = LUI.Alignment.Left
	CoD.ColorizeState( Colors.white, f48_local3 )
	self.tickerText = LUI.UIText.new( f48_local3 )
	self.tickerText.id = "ticker_text_id"
	f48_local7:addElement( self.tickerText )
	local f48_local12 = Sns.GetTickerHeader( Sns.TickerCategory, Sns.TickerIndex )
	if f48_local12 == "" then
		f48_local12 = Engine.Localize( "@SOCIALFEED_TICKER_DEFAULT_TEXT" )
	end
	self.tickerText:setText( f48_local12 )
	f48_local3 = CoD.CreateState( f48_local10, -f48_local11 + f48_local9, f48_local10, f48_local11 + f48_local9, CoD.AnchorTypes.LeftRight )
	f48_local3.font = CoD.TextSettings.NormalFont.Font
	f48_local3.alignment = LUI.Alignment.Left
	CoD.ColorizeState( Colors.white, f48_local3 )
	self.nextText = LUI.UIText.new( f48_local3 )
	self.nextText.id = "ticker_next_text_id"
	f48_local7:addElement( self.nextText )
	f48_local3 = CoD.CreateState( f48_local10, -f48_local11 - f48_local9, f48_local10, f48_local11 - f48_local9, CoD.AnchorTypes.LeftRight )
	f48_local3.font = CoD.TextSettings.NormalFont.Font
	f48_local3.alignment = LUI.Alignment.Left
	CoD.ColorizeState( Colors.white, f48_local3 )
	self.tickerText:registerAnimationState( "transition_to_next", f48_local3 )
	f48_local3 = CoD.CreateState( f48_local10, -f48_local11, f48_local10, f48_local11, CoD.AnchorTypes.LeftRight )
	f48_local3.font = CoD.TextSettings.NormalFont.Font
	f48_local3.alignment = LUI.Alignment.Left
	CoD.ColorizeState( Colors.white, f48_local3 )
	self.nextText:registerAnimationState( "transition_to_next", f48_local3 )
	self.nextText:registerEventHandler( "transition_complete_transition_to_next", function ( element, event )
		local f50_local0 = element:getParent()
		Sns.TickerScrollEnded( f50_local0:getParent(), event )
	end )
	local f48_local13 = LUI.UITimer.new( Sns.TickerUpdateInterval, "change_ticker_story", "social_feed_ticker", false, self )
	f48_local13.id = "ticker_timer_id"
	self:addElement( f48_local13 )
	if CoD.UsingController() then
		local f48_local14 = LUI.UIBindButton.new()
		f48_local14.id = "ticker_bind_button_id"
		f48_local14:registerEventHandler( "button_shoulderl", function ( element, event )
			Sns.OpenSocialFeed( element, event.controller, f48_arg1 and f48_arg1.isLobbyTicker or false )
		end )
		self:addElement( f48_local14 )
	end
	return self
end

function popup_social_to_store_lobby_confirm()
	return {
		type = "generic_yesno_popup",
		id = "popup_social_leave_lobby_confirm",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "@SOCIALFEED_TO_STORE_WARNING" ),
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_CANCEL" ),
			yes_action = function ( f53_arg0, f53_arg1 )
				LUI.mp_menus.mpLobbyWidgets.leaveLobbyAndPartyYesActionWithExitLobby( f53_arg0, f53_arg1 )
				LUI.FlowManager.RequestRestoreMenu( f53_arg0, "menu_xboxlive" )
				Sns.OpenStoreMenu( f53_arg1.controller, "social_feed", false, f53_arg0.properties.callback_params.itemID )
			end
			
		}
	}
end

LUI.MenuBuilder.registerType( "SocialFeedTicker", LUI.SocialFeedTicker.new )
LUI.MenuBuilder.registerDef( "sns_category_window", sns_category_window )
LUI.MenuBuilder.registerDef( "sns_thumbnail", sns_thumbnail )
LUI.MenuBuilder.registerDef( "sns_thumbnail_window", sns_thumbnail_window )
LUI.MenuBuilder.registerDef( "sns_article", sns_article )
LUI.MenuBuilder.registerDef( "sns_article_purchaseinfo_widget", sns_article_purchaseinfo_widget )
LUI.MenuBuilder.registerDef( "sns_article_countdown_widget", sns_article_countdown_widget )
LUI.MenuBuilder.registerDef( "sns_article_detail_widget", sns_article_detail_widget )
LUI.MenuBuilder.registerDef( "sns_fetching_category_spinner", sns_fetching_category_spinner )
LUI.MenuBuilder.registerDef( "sns_value_bar", sns_value_bar )
LUI.MenuBuilder.registerDef( "popup_social_to_store_lobby_confirm", popup_social_to_store_lobby_confirm )
