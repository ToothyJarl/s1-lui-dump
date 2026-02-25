local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1, f1_arg2, f1_arg3 )
	if f1_arg2 and f1_arg2.weaponDetails and f1_arg2.gearDisplay then
		f1_arg2.weaponDetails:animateToState( "hidden", 0 )
		f1_arg2.gearDisplay:animateToState( "default", 0 )
		f1_arg2.gearDisplay:processEvent( {
			name = "loadout_data_refresh",
			guid = f1_arg3.inventoryGuid,
			dispatchChildren = true
		} )
	end
end

f0_local1 = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3 )
	if f2_arg2 and f2_arg2.weaponDetails and f2_arg2.gearDisplay then
		f2_arg2.weaponDetails:animateToState( "default", 0 )
		f2_arg2.gearDisplay:animateToState( "hidden", 0 )
		f2_arg2.weaponDetails:processEvent( {
			name = "detailsPanelWeaponUpdate",
			guid = f2_arg3.inventoryGuid,
			dispatchChildren = true
		} )
	end
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0.currentListData.inventoryGuid
	if f3_local0 then
		local f3_local1 = LUI.InventoryUtils.GetLootData( f3_local0 )
		if f3_local1 and f3_local1.lockStatus == Cac.ItemLockStatus.DlcRequired and f3_local1.dlcRequirement and Dlc.TryOpenStore( f3_arg1.controller, f3_local1.dlcRequirement, f3_local1.dlcEarlyAccess ) then
			return 
		end
	end
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg0.currentListData
	local f4_local1 = f4_arg0:getParent()
	local f4_local2 = f4_local1.loadoutScreen
	if f4_local0.lootCardIsGear then
		f0_local0( f4_arg0, f4_arg1, f4_local2, f4_local0 )
	else
		f0_local1( f4_arg0, f4_arg1, f4_local2, f4_local0 )
	end
	f4_arg1.extraNavData = f4_local0
	LUI.UIButton.gainFocus( f4_arg0, f4_arg1 )
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	LUI.UIButton.loseFocus( f5_arg0, f5_arg1 )
end

local f0_local5 = function ( f6_arg0, f6_arg1 )
	f6_arg0:processEvent( {
		name = "loadout_data_refresh",
		guid = f6_arg0.currentListData.inventoryGuid
	} )
end

local f0_local6 = function ( f7_arg0, f7_arg1 )
	f7_arg0:show()
end

local f0_local7 = function ( f8_arg0, f8_arg1 )
	f8_arg0:hide()
end

local f0_local8 = function ( f9_arg0, f9_arg1, f9_arg2 )
	return {
		type = "InventoryCard",
		id = "loadout_item_renderer_" .. f9_arg1,
		handleMouseButton = false,
		properties = {
			cardStyle = LUI.InventoryCard.Style.LobbyLoadoutItemCard,
			cardIndex = f9_arg1,
			cardWidth = CoD.DesignGridHelper( 5, 2 ),
			cardHeight = 120
		},
		handlers = {
			button_action = f0_local2,
			gain_focus = f0_local3,
			lose_focus = f0_local4,
			refresh_list_data = f0_local5,
			unhide_renderer = f0_local6,
			hide_renderer = f0_local7
		}
	}
end

local f0_local9 = function ( f10_arg0, f10_arg1, f10_arg2 )
	local f10_local0 = {
		inventoryGuid = f10_arg2
	}
	if f10_arg1 == ItemTypes.Costume then
		f10_local0.lootCardIsGear = true
	elseif f10_arg1 == ItemTypes.Weapon then
		
	else
		if not f10_arg1 then
			f10_arg1 = "unknown"
		end
		assert( false, "loadout screen list: unexpected loot type: [" .. f10_arg1 .. "] guid: " .. f10_arg2 )
	end
	return f10_local0
end

local f0_local10 = function ( f11_arg0, f11_arg1, f11_arg2, f11_arg3 )
	if f11_arg1 and f11_arg2 then
		local f11_local0 = Cac.GetWeaponGuid( f11_arg1, f11_arg2 )
		if f11_local0 then
			f11_arg3[#f11_arg3 + 1] = f0_local9( f11_arg0, Cac.GetItemType( f11_local0 ), f11_local0 )
		end
	end
end

local f0_local11 = function ( f12_arg0, f12_arg1, f12_arg2, f12_arg3 )
	if f12_arg1 and 0 < f12_arg2 then
		local f12_local0 = Lobby.CreateCostumeGuid( Cao.TypeHexIDs[f12_arg1], f12_arg2 )
		if f12_local0 then
			f12_arg3[#f12_arg3 + 1] = f0_local9( f12_arg0, ItemTypes.Costume, f12_local0 )
		else
			DebugPrint( "[WARNING] Loadout Screen: unable to look up GUID for gear [" .. f12_arg1 .. "]/[" .. f12_arg2 .. "]." )
		end
	end
end

local f0_local12 = function ( f13_arg0, f13_arg1 )
	local f13_local0 = {}
	if f13_arg1.primaryWeaponRef ~= Cac.NullWeaponName_Primary then
		f0_local10( f13_arg0, "Primary", f13_arg1.primaryWeaponRef, f13_local0 )
	end
	if f13_arg1.secondaryWeaponRef ~= Cac.NullWeaponName_Secondary then
		f0_local10( f13_arg0, "Secondary", f13_arg1.secondaryWeaponRef, f13_local0 )
	end
	local f13_local1 = {}
	for f13_local5, f13_local6 in pairs( f13_arg1 ) do
		local f13_local7 = Cao.CategoryToIndex( f13_local5 )
		if f13_local7 > 0 then
			f13_local1[f13_local7] = {
				category = f13_local5,
				itemId = f13_local6
			}
		end
	end
	for f13_local5, f13_local6 in ipairs( f13_local1 ) do
		f0_local11( f13_arg0, f13_local6.category, f13_local6.itemId, f13_local0 )
	end
	return f13_local0
end

local f0_local13 = function ( f14_arg0, f14_arg1 )
	local f14_local0 = nil
	local f14_local1 = Cac.GetCustomClassLoc()
	if not f14_arg1 then
		local f14_local2 = f14_arg0.exclusiveController
		if not f14_local2 then
			f14_local2 = Engine.GetFirstActiveController()
		end
		Cac.SetSelectedControllerIndex( f14_local2 )
		local f14_local3 = Cao.GetActiveCostume()
		f14_local3.primaryWeaponRef = Cac.GetEquippedWeapon( "Primary", 0, f14_local1 )
		f14_local3.secondaryWeaponRef = Cac.GetEquippedWeapon( "Secondary", 0, f14_local1 )
		f14_local0 = f0_local12( f14_local2, f14_local3 )
	else
		local f14_local2 = f14_arg1.memberListState
		local f14_local3 = f14_arg1.memberSlot
		local f14_local4 = f14_arg1.memberTeam
		local f14_local5 = f14_arg1.controller
		if f14_local2 and f14_local3 and f14_local4 then
			if f14_local5 and f14_local5 == Lobby.GetMemberControllerIndex( f14_local2, f14_local3, f14_local4 ) then
				local f14_local6 = Cao.GetActiveCostume()
				f14_local6.primaryWeaponRef = Cac.GetEquippedWeapon( "Primary", 0, f14_local1 )
				f14_local6.secondaryWeaponRef = Cac.GetEquippedWeapon( "Secondary", 0, f14_local1 )
				f14_local0 = f0_local12( f14_local5, f14_local6 )
			else
				local f14_local6 = Lobby.GetMemberLoadout( f14_local2, f14_local3, f14_local4, f14_local5 )
				if f14_local6 then
					f14_local6.primary = f14_local6.primary or "???"
					f14_local6.primaryWeaponRef = Cac.LookupWeaponRefByID( f14_local6.primary )
					f14_local6.secondary = f14_local6.secondary or "???"
					f14_local6.secondaryWeaponRef = Cac.LookupWeaponRefByID( f14_local6.secondary )
					f14_local0 = f0_local12( f14_local5, f14_local6 )
				else
					DebugPrint( "[WARNING] loadoutList_dataProvider: new member loadout data not available, list not populated." )
				end
			end
		else
			DebugPrint( "[WARNING] loadoutList_dataProvider: missing new member data, list not populated." )
		end
	end
	local f14_local2 = Engine.GetLuiRoot()
	if f14_local2 then
		f14_local2:processEvent( {
			name = "loadout_focusable_update",
			immediate = true,
			focusable = f14_local0 ~= nil
		} )
	end
	return f14_local0
end

local f0_local14 = function ( f15_arg0, f15_arg1, f15_arg2, f15_arg3, f15_arg4 )
	local f15_local0 = {
		name = "update_playercard",
		xuid = Lobby.GetMemberXuid( f15_arg2, f15_arg4 ),
		gamertag = Lobby.GetMemberName( f15_arg1, f15_arg2, f15_arg3 ),
		prestige = Lobby.GetMemberPrestigeLevel( f15_arg1, f15_arg2, f15_arg3 ),
		rank = Lobby.GetMemberRank( f15_arg1, f15_arg2, f15_arg3 )
	}
	if f15_arg4 and f15_arg4 == Lobby.GetMemberControllerIndex( f15_arg1, f15_arg2, f15_arg3 ) then
		f15_local0.experience = AAR.GetCareerExperience( f15_arg4 )
	end
	f15_local0.clantag = ""
	if Lobby.HasMemberClanTag( f15_arg1, f15_arg2, f15_arg3 ) then
		f15_local0.clantag = Lobby.GetMemberClanTag( f15_arg1, f15_arg2, f15_arg3 )
	end
	f15_local0.patchEmblem = Lobby.GetMemberPatch and Lobby.GetMemberPatch( f15_arg1, f15_arg2, f15_arg3 ) or 0
	f15_local0.patchShape = Lobby.GetMemberPatchbacking and Lobby.GetMemberPatchbacking( f15_arg1, f15_arg2, f15_arg3 ) or 0
	f15_local0.background = Lobby.GetMemberBackground and Lobby.GetMemberBackground( f15_arg1, f15_arg2, f15_arg3 ) or 0
	f15_local0.memberSlot = f15_arg2
	f15_local0.memberTeam = f15_arg3
	if f15_arg0.playerCard then
		f15_arg0.playerCard:processEvent( f15_local0 )
	end
end

local f0_local15 = function ( f16_arg0, f16_arg1 )
	local f16_local0 = f16_arg0
	local f16_local1 = f16_arg1.memberSlot
	local f16_local2 = f16_arg1.memberListState
	local f16_local3 = f16_arg1.team
	local f16_local4 = f16_arg0.properties.exclusiveController
	if not f16_local4 then
		f16_local4 = Engine.GetSignedInAsController()
	end
	if f16_local2 and f16_local1 and f16_local3 then
		f0_local14( f16_local0, f16_local2, f16_local1, f16_local3, f16_local4 )
		if f16_local0.loadoutList then
			f16_local0.loadoutList:processEvent( {
				name = "data_provider_refresh",
				memberListState = f16_local2,
				memberSlot = f16_local1,
				memberTeam = f16_local3,
				controller = f16_local4
			} )
		end
	end
end

local f0_local16 = function ( f17_arg0, f17_arg1 )
	if f17_arg1.focusable then
		f17_arg0:makeFocusable()
	else
		f17_arg0:makeNotFocusable()
	end
end

local f0_local17 = function ( f18_arg0 )
	if f18_arg0 then
		local f18_local0 = f18_arg0:getChildById( "loadout_list_id" )
		ListPaging.InitVirtualizedList( f18_local0, 4, 8, nil, nil, {} )
		local f18_local1 = f18_arg0:getChildById( "focused_weapon_details_holder_id" )
		local f18_local2 = f18_arg0:getChildById( "focused_gear_display_holder_id" )
		local f18_local3 = f18_arg0:getChildById( "loadout_screen_playercard_wrapper_id" )
		f18_local3 = f18_local3:getChildById( "loadout_screen_playercard_id" )
		f18_local0.loadoutScreen = f18_arg0
		f18_local1.loadoutScreen = f18_arg0
		f18_local2.loadoutScreen = f18_arg0
		f18_local3.loadoutScreen = f18_arg0
		f18_arg0.loadoutList = f18_local0
		f18_arg0.weaponDetails = f18_local1
		f18_arg0.gearDisplay = f18_local2
		f18_arg0.playerCard = f18_local3
		f18_arg0.weaponDetails:animateToState( "hidden", 0 )
		f18_arg0.gearDisplay:animateToState( "hidden", 0 )
	end
end

function loadout_screen()
	local f19_local0 = 300
	local f19_local1 = 161
	local f19_local2 = 5
	return {
		type = "UIVerticalNetworkedPane",
		id = "loadout_screen_id",
		postBuildHandler = f0_local17,
		properties = {},
		handlers = {
			lobby_detail_update = f0_local15,
			loadout_focusable_update = f0_local16
		},
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = false,
				topAnchor = true,
				bottomAnchor = true,
				left = CoD.DesignGridHelper( 44 ),
				top = S1MenuDims.menu_top,
				width = CoD.DesignGridHelper( 28, 1 )
			}
		},
		children = {
			{
				type = "UIVerticalNetworkedFixedRendererList",
				id = "loadout_list_id",
				properties = {
					autoScrollTime = 200,
					autoScroll = LUI.AutoScroll.AnchoredEdges,
					listChildrenCount = 4,
					childBuilder = f0_local8,
					dataProvider = f0_local13
				},
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = false,
						topAnchor = true,
						bottomAnchor = false,
						top = 0,
						left = 0,
						width = 250,
						height = 490,
						spacing = 0,
						verticalAlignment = LUI.VerticalAlignment.Top
					}
				}
			},
			{
				type = "UIElement",
				id = "loadout_screen_playercard_wrapper_id",
				focusable = false,
				handleMouseMove = false,
				handleMouseButton = false,
				properties = {
					force_show_rank = true
				},
				states = {
					default = {
						leftAnchor = false,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = false,
						top = -121,
						scale = -0.33
					}
				},
				children = {
					{
						type = "playercard",
						id = "loadout_screen_playercard_id",
						focusable = false,
						handleMouseMove = false,
						handleMouseButton = false,
						states = {
							default = {
								leftAnchor = false,
								rightAnchor = true,
								topAnchor = true,
								bottomAnchor = false,
								width = LUI.Playercard.Layouts.Normal.width,
								height = LUI.Playercard.Layouts.Normal.height
							}
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "focused_gear_display_holder_id",
				focusable = false,
				handleMouseMove = false,
				handleMouseButton = false,
				states = {
					default = {
						rightAnchor = true,
						topAnchor = true,
						top = LUI.Playercard.Layouts.Normal.height / 4 + f19_local2,
						right = -8,
						width = f19_local0,
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				children = {
					{
						type = "InventoryCard",
						id = "focused_gear_display_card_id",
						focusable = false,
						handleMouseMove = false,
						handleMouseButton = false,
						properties = {
							cardStyle = LUI.InventoryCard.Style.LobbyLoadoutGearSetPanel,
							cardIndex = childIndex,
							cardWidth = f19_local0,
							cardHeight = f19_local1
						}
					}
				}
			},
			{
				type = "UIElement",
				id = "focused_weapon_details_holder_id",
				focusable = false,
				handleMouseMove = false,
				handleMouseButton = false,
				states = {
					default = {
						rightAnchor = true,
						topAnchor = true,
						top = LUI.Playercard.Layouts.Normal.height / 4 + f19_local2,
						right = -8,
						width = f19_local0,
						alpha = 1
					},
					hidden = {
						alpha = 0
					}
				},
				children = {
					{
						type = "LootDetailsPanel",
						id = "focused_weapon_details_id",
						focusable = false,
						handleMouseMove = false,
						handleMouseButton = false,
						properties = {
							panelX = 0,
							panelY = 0,
							panelWidth = f19_local0,
							panelHeight = f19_local1 + f19_local2 + 270
						}
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerNewDef( "MpLobbyLoadoutScreen", loadout_screen )
LockTable( _M )
