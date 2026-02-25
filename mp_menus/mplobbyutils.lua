Lobby = Lobby or {}
if Engine.InFrontend() then
	Lobby.MemberListStates = {
		None = 0,
		Prelobby = 1,
		Lobby = 2,
		Teams = 3
	}
	Lobby.MaxMemberListSlots = 18
	Lobby.MemberListRefreshTime = 1000
	Lobby.TransitionTime = 750
	Lobby.MemberListMemberHeight = 26
	Lobby.MemberListSquadMemberHeight = 25
	Lobby.PasswordLength = 24
	Lobby.Teams = {
		Free = 0,
		Bad = 0,
		Axis = 1,
		Allies = 2
	}
	Lobby.BotTeams = {
		Friendly = 0,
		Enemy = 1,
		FFA = 2
	}
	Lobby.CurrGenBotLimit = 12
	Lobby.NextGenBotLimit = 18
	Lobby.BotDifficulties = {
		Recruit = 0,
		Regular = 1,
		Hardened = 2,
		Veteran = 3,
		Mixed = 4
	}
	Lobby.CustomizationTypes = {
		Head = 0,
		Body = 1,
		ViewHands = 2
	}
	local f0_local0 = Lobby
	local f0_local1 = {
		Min = 0,
		Max = 2
	}
	local f0_local2 = {
		[0] = "PATCH_MENU_OPEN"
	}
	local f0_local3 = "PATCH_MENU_FRIENDS_ONLY"
	local f0_local4 = "PATCH_MENU_CLOSED"
	f0_local2[1] = f0_local3
	f0_local2[2] = f0_local4
	f0_local1.Texts = f0_local2
	f0_local0.PrivacySettings = f0_local1
	Lobby.MemberStatTypes = {
		Score = 0,
		Divider = 1,
		Deaths = 2,
		BestWeapon = 3,
		Wins = 4,
		KDRatio = 5,
		CurrentWinStreak = 6,
		GamesPlayed = 7,
		WinLossRatio = 8,
		TimePlayed = 9
	}
	MapVoting = {
		MapA = {
			refNum = 0,
			voteIndex = 1,
			votesDvar = "party_nextMapVoteStatus"
		},
		MapB = {
			refNum = 1,
			voteIndex = 2,
			votesDvar = "party_alternateMapVoteStatus"
		},
		Random = {
			refNum = 2,
			voteIndex = 3,
			votesDvar = "party_randomMapVoteStatus"
		}
	}
	Lobby.Swatch = {
		axis = Colors.orange,
		allies = Colors.cyan,
		party_member = Colors.seafoam_blue
	}
	Lobby.PlayerStatsCategories = {
		{
			Title = "@LUA_MENU_KD_RATIO",
			Type = Lobby.MemberStatTypes.KDRatio
		},
		{
			Title = "@LUA_MENU_PREFERRED_WEAPON",
			Type = Lobby.MemberStatTypes.BestWeapon
		},
		{
			Title = "@LUA_MENU_CURRENT_STREAK",
			Type = Lobby.MemberStatTypes.CurrentWinStreak
		},
		{
			Title = "@LUA_MENU_WINS",
			Type = Lobby.MemberStatTypes.Wins
		},
		{
			Title = "@LUA_MENU_GAMES_PLAYED",
			Type = Lobby.MemberStatTypes.GamesPlayed
		},
		{
			Title = "@LUA_MENU_WL_RATIO",
			Type = Lobby.MemberStatTypes.WinLossRatio
		},
		{
			Title = "@LUA_MENU_TIME_PLAYED",
			Type = Lobby.MemberStatTypes.TimePlayed
		}
	}
	Lobby.AARTypes = {
		Normal = 0,
		Splitscreen = 1,
		PracticeRound = 2
	}
	Lobby.SquadsPlayerStatsCategories = {
		{
			Title = "@LUA_MENU_WINS",
			Type = Lobby.MemberStatTypes.Wins
		},
		{
			Title = "@LUA_MENU_CURRENT_STREAK",
			Type = Lobby.MemberStatTypes.CurrentWinStreak
		},
		{
			Title = "@LUA_MENU_WL_RATIO",
			Type = Lobby.MemberStatTypes.WinLossRatio
		}
	}
	Lobby.pendingPracticeRoundLockoutMessage = false
	Lobby.virtualLobbyStarted = false
	Lobby.ZombiesMapBkgVideo = CoD.Background.CoopLobby
	Lobby.GavelMessagesToShow = {}
	function GavelMessageConfirmation( f1_arg0, f1_arg1 )
		table.remove( Lobby.GavelMessagesToShow, #Lobby.GavelMessagesToShow )
		if #Lobby.GavelMessagesToShow == 0 then
			LUI.FlowManager.RequestLeaveMenu( f1_arg0, nil, nil, f1_arg1.controller )
			local f1_local0 = Engine.GetDvarBool( "useonlinestats" )
			Engine.SetDvarBool( "useonlinestats", true )
			Engine.SetGavelMessagesSeen( Engine.GetFirstActiveController() )
			Engine.SetDvarBool( "useonlinestats", f1_local0 )
			Engine.SetDvarBool( "lui_waitingforgavelmessagesconfirmed", true )
		else
			local f1_local0 = Lobby.GavelMessagesToShow[#Lobby.GavelMessagesToShow]
			local f1_local1 = f1_arg0:getParent()
			f1_local1:dispatchEventToChildren( {
				name = "update_message",
				message_text = Engine.Localize( "@LUA_MENU_GAVEL_MSG_" .. f1_local0 )
			} )
		end
	end
	
	function ShowGavelMessage( f2_arg0 )
		if #Lobby.GavelMessagesToShow > 0 then
			LUI.FlowManager.RequestPopupMenu( f2_arg0, "generic_confirmation_popup", false, false, false, {
				popup_title = Engine.Localize( "@MENU_NOTICE" ),
				message_text = Engine.Localize( "@LUA_MENU_GAVEL_MSG_" .. Lobby.GavelMessagesToShow[#Lobby.GavelMessagesToShow] ),
				confirmation_action = function ( f3_arg0, f3_arg1 )
					GavelMessageConfirmation( f3_arg0, f3_arg1 )
				end,
				confirm_will_close = false
			} )
			return true
		else
			
		end
	end
	
	function CheckGavelMessages( f4_arg0 )
		if #Lobby.GavelMessagesToShow == 0 then
			Lobby.GavelMessagesToShow = Engine.GetGavelMessages( f4_arg0 )
			if Lobby.GavelMessagesToShow == nil then
				Lobby.GavelMessagesToShow = {}
			end
		end
	end
	
	function clearMatchData()
		if Engine.ClearMatchData then
			Engine.ClearMatchData()
		end
	end
	
	function OpenRankedPlaySummary( f6_arg0, f6_arg1 )
		if Engine.UserIsGuest( f6_arg1.controller ) then
			LUI.FlowManager.RequestPopupMenu( nil, "mp_no_guest_popup", true, f6_arg1.controller )
		else
			LUI.FlowManager.RequestAddMenu( nil, "OpRankedPlaySummary", true, f6_arg1.controller, false )
		end
	end
	
	function ShowDailyChallenge( f7_arg0, f7_arg1 )
		local f7_local0 = ChallengeCategoryNavTable.File
		local f7_local1 = "category_daily"
		LUI.FlowManager.RequestAddMenu( f7_arg0, "ChallengeMenu", true, f7_arg1.controller, false, {
			parentCategory = f7_local1,
			filter = Engine.TableLookup( f7_local0, ChallengeCategoryNavTable.Cols.Ref, f7_local1, ChallengeCategoryNavTable.Cols.Filter ),
			title = Engine.TableLookup( f7_local0, ChallengeCategoryNavTable.Cols.Ref, f7_local1, ChallengeCategoryNavTable.Cols.Name ),
			subCategoryDepth = 0
		} )
	end
	
	function OpenCoDAnywhere( f8_arg0, f8_arg1 )
		if Engine.UserIsGuest( f8_arg1.controller ) then
			LUI.FlowManager.RequestPopupMenu( nil, "mp_no_guest_popup", true, f8_arg1.controller )
		else
			DebugPrint( "OpenCoDAnywhere called, intra network: " .. tostring( Engine.GetDvarInt( "ca_intra_only" ) ) )
			if Engine.GetDvarInt( "ca_intra_only" ) == 1 then
				if CoDAnywhere.ShouldShowLinkCreatePopup( f8_arg1.controller, true ) == true then
					LUI.FlowManager.RequestPopupMenu( nil, "cod_anywhere_popup_menu", true, f8_arg1.controller )
				else
					LUI.FlowManager.RequestPopupMenu( nil, "cod_anywhere_all_done_popup_menu", true, f8_arg1.controller )
				end
			elseif CoDAnywhere.ShouldShowLinkCreatePopup( f8_arg1.controller, true ) == true then
				LUI.FlowManager.RequestPopupMenu( nil, "cod_anywhere_popup_menu", true, f8_arg1.controller )
			elseif CoDAnywhere.ShouldShowLinkUCDPopup( f8_arg1.controller, true ) == true then
				LUI.FlowManager.RequestPopupMenu( nil, "cod_anywhere_link_ucd_popup_menu", true, f8_arg1.controller )
			else
				CoDAnywhere.DownloadNonUCDPlatforms( f8_arg1.controller )
			end
		end
	end
	
	function isNavMenuOnTop()
		local f9_local0 = false
		local f9_local1 = Engine.GetLuiRoot()
		local f9_local2 = ""
		if f9_local1 then
			local f9_local3 = LUI.FlowManager.GetTopMenuInfo( f9_local1.flowManager.menuInfoStack )
			if f9_local3 and f9_local3.name then
				f9_local2 = f9_local3.name
			end
		end
		local f9_local3
		if f9_local2 ~= "menu_xboxlive" and f9_local2 ~= "menu_xboxlive_privatelobby" and f9_local2 ~= "menu_xboxlive_lobby" then
			f9_local3 = false
		else
			f9_local3 = true
		end
		return f9_local3
	end
	
	function LoadMatchRules()
		if MLG.AreMLGRulesEnabled() then
			MatchRules.LoadMLGRecipe()
		else
			MatchRules.LoadMatchRulesDataDefault()
		end
	end
	
	function IsPrestigeModeAvailable( f11_arg0 )
		local f11_local0 = Engine.GetPlayerDataEx( f11_arg0, CoD.StatsGroup.Ranked, "prestige" )
		if f11_local0 >= Lobby.GetMaxPrestigeLevel() then
			return false
		else
			return Rank.GetRankMaxXP( Rank.GetMaxRank(), f11_local0 ) <= Engine.GetPlayerDataMPXP( f11_arg0, CoD.StatsGroup.Ranked, "experience" )
		end
	end
	
	function RefreshLargeMapImage( f12_arg0, f12_arg1 )
		local f12_local0 = Engine.GetLuiRoot()
		local f12_local1 = LUI.FlowManager.IsInStack( f12_local0.flowManager, "menu_xboxlive_privatelobby" )
		local f12_local2 = LUI.FlowManager.IsInStack( f12_local0.flowManager, "menu_xboxlive_lobby" )
		local f12_local3 = LUI.FlowManager.IsInStack( f12_local0.flowManager, "menu_gamesetup_systemlink" ) or f12_local1 or f12_local2 or LUI.FlowManager.IsInStack( f12_local0.flowManager, "menu_gamesetup_splitscreen" )
		local f12_local4 = Engine.IsAliensMode()
		if f12_local3 then
			local f12_local5 = f12_arg0.properties.map
			local f12_local6
			if f12_local4 then
				f12_local6 = GetLobbyBlurImage()
				if not f12_local6 then
				
				elseif f12_local2 then
					if IsVotingFinished() and f12_local6 ~= "" then
						if f12_local6 ~= f12_local5 then
							f12_arg0.properties.map = f12_local6
							f12_arg0:registerAnimationState( "default", {
								material = RegisterMaterial( f12_local6 ),
								alpha = 1
							} )
							f12_arg0:animateToState( "default", 1500 )
						end
					elseif f12_arg0.properties.map ~= "hidden" then
						f12_arg0.properties.map = "hidden"
						f12_arg0:animateToState( "hidden", 750 )
					end
				elseif f12_local6 ~= f12_local5 then
					f12_arg0.properties.map = f12_local6
					f12_arg0:registerAnimationState( "default", {
						material = RegisterMaterial( f12_local6 ),
						alpha = 1
					} )
					f12_arg0:animateToState( "default", 1500 )
				end
			end
			f12_local6 = GetLobbyTransitionMapImage()
		elseif f12_arg0.properties.map ~= "hidden" then
			f12_arg0.properties.map = "hidden"
			f12_arg0:animateToState( "hidden", 750 )
		end
	end
	
	function ShowAliensCleanLobbyBkg( f13_arg0, f13_arg1 )
		if Engine.IsAliensMode() then
			f13_arg0:setImage( RegisterMaterial( GetLobbyTransitionMapImage() ) )
			f13_arg0:animateToState( "visible", Lobby.TransitionTime * 0.7 )
		end
	end
	
	function InitLargeMapImage( f14_arg0, f14_arg1 )
		f14_arg0:animateToState( "hidden", 0 )
		f14_arg0.properties.map = "hidden"
	end
	
	function GetLobbyTransitionMapImage()
		local f15_local0 = Lobby.GetMapImage()
		local f15_local1
		if f15_local0 and f15_local0 ~= "" then
			f15_local1 = f15_local0 .. "_lobby"
			if not f15_local1 then
			
			else
				return f15_local1
			end
		end
		f15_local1 = ""
	end
	
	function GetLobbyBlurImage()
		return Lobby.GetMapImage() .. "_blur"
	end
	
	function HandleStartTransitionToGame( f17_arg0, f17_arg1 )
		f17_arg0:processEvent( {
			name = "lose_focus"
		} )
		LUI.UIRoot.BlockButtonInput( Engine.GetLuiRoot(), true, "MenuTransition" )
		f17_arg0:dispatchEventToRoot( {
			name = "lobby_transition_to_game",
			dispatchChildren = true,
			immediate = true
		} )
	end
	
	function IsGameHost()
		return Lobby.IsGameHost()
	end
	
	function IsNotGameHost()
		return not IsGameHost()
	end
	
	function AreWePrivatePartyHost()
		return Lobby.IsInPrivateParty() and Lobby.IsPrivatePartyHost()
	end
	
	function IsOurPrivatePartyHostInLobby()
		local f21_local0 = Lobby.IsInPrivateParty()
		local f21_local1 = Lobby.IsPrivatePartyHost()
		local f21_local2 = Lobby.IsPrivatePartyHostInLobby()
		local f21_local3 = f21_local0
		local f21_local4
		if not f21_local1 then
			f21_local4 = f21_local2
		else
			f21_local4 = false
		end
		return f21_local4
	end
	
	function IsPrivateMatch()
		if Engine.GetOnlineGame() == true and Engine.GetDvarBool( "xblive_privatematch" ) == true then
			return true
		else
			return false
		end
	end
	
	function IsPublicMatch()
		if Engine.GetOnlineGame() == true and Engine.GetDvarBool( "xblive_privatematch" ) == false then
			return true
		else
			return false
		end
	end
	
	function IsOfflineMatch()
		return Engine.GetOnlineGame() == false
	end
	
	function IsTeamsVisible()
		local f25_local0 = Engine.GetDvarBool( "party_teamsVisible" )
		if f25_local0 then
			f25_local0 = Engine.GetDvarBool( "party_teamBased" )
			if f25_local0 then
				f25_local0 = not Engine.GetDvarBool( "party_playersCoop" )
			end
		end
		return f25_local0
	end
	
	function IsVotingFinished()
		return IsTeamsVisible() or Lobby.HasVotePassed() or Engine.IsAliensMode()
	end
	
	function ExitLobby( f27_arg0, f27_arg1 )
		f27_arg0:dispatchEventToRoot( {
			name = "exit_private_lobby",
			dispatchChildren = true
		} )
		f27_arg0:dispatchEventToRoot( {
			name = "exit_public_lobby"
		} )
	end
	
	function OpenAfterActionReport( f28_arg0, f28_arg1 )
		local f28_local0 = Engine.GetFirstActiveController()
		if not f28_arg0 then
			f28_arg0 = Lobby.AARTypes.Normal
		end
		Engine.PlaySound( "ui_summary_screen" )
		LUI.FlowManager.RequestAddMenu( self, "aar_summary_main", false, f28_local0, false, {
			controller = f28_local0,
			aarType = f28_arg0,
			postMatch = f28_arg1
		} )
	end
	
	function ZombiesGetEggFlag( f29_arg0, f29_arg1 )
		local f29_local0 = Engine.GetPlayerDataReservedInt( f29_arg0, CoD.StatsGroup.Coop, "eggData" )
		if f29_local0 == nil then
			return nil
		else
			return math.floor( f29_local0 / f29_arg1 ) % 2 == 1
		end
	end
	
	function ZombiesCheckUnlockMovie()
		local f30_local0 = Engine.GetFirstActiveController()
		local f30_local1 = AAR.GetMapRefName( f30_local0 )
		local f30_local2, f30_local3, f30_local4 = false
		if f30_local1 == "mp_zombie_brg" then
			local f30_local5 = Engine.GetPlayerDataReservedInt( f30_local0, CoD.StatsGroup.Coop, "civiliansRescued" )
			if f30_local5 == nil then
				return 
			end
			f30_local2 = f30_local5 >= 25
			f30_local3 = Zombies.OutroDLC2
			f30_local4 = "ui_zm_story_dlc2_outro"
		elseif f30_local1 == "mp_zombie_ark" then
			if Engine.GetDvarInt( "zombies_show_dlc3_outro" ) == 1 then
				f30_local2 = true
			else
				f30_local2 = ZombiesGetEggFlag( f30_local0, 8 )
			end
			f30_local3 = Zombies.OutroDLC3
			f30_local4 = "ui_zm_story_dlc3_outro"
		elseif f30_local1 == "mp_zombie_h2o" then
			if Engine.GetDvarInt( "zombies_show_dlc4_outro" ) == 1 then
				f30_local2 = true
			else
				f30_local2 = ZombiesGetEggFlag( f30_local0, 256 )
			end
			f30_local3 = Zombies.OutroDLC4
			f30_local4 = "ui_zm_story_dlc4_outro"
		end
		if not f30_local2 then
			return 
		elseif Engine.GetIntroMovieViewed( f30_local0, f30_local3 ) then
			return 
		end
		Engine.SetIntroMovieViewed( f30_local0, f30_local3, true )
		LUI.MOTD.ShowZombiesUnlock( nil, f30_local3, f30_local4 )
	end
	
	function LobbyInitAAR( f31_arg0, f31_arg1 )
		local f31_local0 = false
		if Engine.GetDvarBool( "ui_opensummary" ) then
			Engine.SetDvarBool( "ui_opensummary", false )
			f31_local0 = true
			AAR.OnBackFromMatch()
			OpenAfterActionReport( f31_arg1, true )
			f31_arg0:setAlpha( 0 )
			f31_arg0:registerEventHandler( "rankedplay_post_match_update", function ()
				if RankedPlay.IsRankedPlay( Engine.GetFirstActiveController() ) then
					Engine.UpdateRankedPlayLeaderboard()
					Engine.RestartLobby()
				end
			end )
			f31_arg0:dispatchEventToRoot( {
				name = "rankedplay_post_match_update",
				target = f31_arg0
			} )
		end
		if AAR.HasMatchData and Engine.GetDvarInt( "playlist" ) == AAR.MatchDataPlayList and Engine.GetDvarBool( "xblive_privatematch" ) == AAR.IsPrivateMatchData then
			LUI.ButtonHelperText.AddHelperTextObject( f31_arg0.help, LUI.ButtonHelperText.CommonEvents.addGameSummaryButton, function ( f33_arg0, f33_arg1 )
				OpenAfterActionReport( f31_arg1 )
			end )
		end
	end
	
	function AnyActiveControllers()
		for f34_local0 = 1, Engine.GetMaxControllerCount(), 1 do
			if Engine.HasActiveLocalClient( f34_local0 - 1 ) then
				return true
			end
		end
		return false
	end
	
	function StartVirtualLobby()
		if Engine.GetDvarBool( "virtualLobbyEnabled" ) and not Engine.GetDvarBool( "virtuallobbyactive" ) then
			local f35_local0 = Engine.GetLuiRoot()
			f35_local0:dispatchEventToRoot( {
				name = "vl_starting"
			} )
			if AnyActiveControllers() and Cac.GetSelectedControllerIndex() == nil then
				Cac.SetSelectedControllerIndex( Engine.GetFirstActiveController() )
			end
			Engine.Exec( "virtuallobby" )
			Lobby.virtualLobbyStarted = true
		end
	end
	
	function StartVirtualLobbyEvent( f36_arg0, f36_arg1 )
		StartVirtualLobby()
	end
	
	function ZombiesGetNewDefaultMap()
		local f37_local0 = {
			{
				content = "dlc2",
				map = "mp_zombie_lab"
			},
			{
				content = "dlc3",
				map = "mp_zombie_brg"
			},
			{
				content = "dlc4",
				map = "mp_zombie_ark"
			},
			{
				content = "dlc5",
				map = "mp_zombie_h2o"
			}
		}
		local f37_local1 = Engine.GetDvarString( "ui_mapname" )
		local f37_local2 = nil
		for f37_local3 = 1, #f37_local0, 1 do
			local f37_local6 = f37_local0[f37_local3]
			if Engine.AnyoneHasSpecificDLCPack( f37_local6.content ) and f37_local6.map == f37_local1 then
				return nil
			end
		end
		return f37_local2
	end
	
	function ZombiesSetDefaultMap()
		local f38_local0 = ZombiesGetNewDefaultMap()
		if f38_local0 ~= nil then
			Engine.SetDvarString( "ui_mapname", f38_local0 )
			Engine.ExecNow( "xupdatepartystate" )
		end
	end
	
	function ZombiesUpdateMapBkg()
		local f39_local0 = Engine.GetDvarString( "ui_mapname" )
		if f39_local0 == nil or f39_local0 == "" then
			return false
		end
		local f39_local1 = CoD.Background.CoopLobby
		local f39_local2 = CoD.Background.CoopLobbyByMap[f39_local0]
		if f39_local2 ~= nil then
			f39_local1 = f39_local2
		end
		if f39_local1 == Lobby.ZombiesMapBkgVideo then
			return false
		end
		Lobby.ZombiesMapBkgVideo = f39_local1
		return true
	end
	
	function ZombiesApplyNewMapBkg()
		if ZombiesUpdateMapBkg() then
			SetupTheLobby( nil, true )
			return true
		else
			return false
		end
	end
	
	function SetupTheLobby( f41_arg0, f41_arg1 )
		if PersistentBackground.UseCoopBkg then
			PersistentBackground.Set( PersistentBackground.Variants.CoopBackground )
			local f41_local0 = CoD.CoopBackground.Lobby
			if Engine.IsZombiesMode() then
				if f41_arg1 then
					f41_local0 = {
						image = f41_local0.image,
						video = Lobby.ZombiesMapBkgVideo
					}
				else
					f41_local0 = CoD.CoopBackground.Coop
				end
			end
			PersistentBackground.SetupStackedBackground( {
				CoD.CoopBackground.MainMenu,
				f41_local0
			} )
			PersistentBackground.Show()
		else
			if not Engine.GetDvarBool( "virtualLobbyActive" ) then
				if not Engine.GetDvarBool( "ui_opensummary" ) then
					PersistentBackground.Set( PersistentBackground.Variants.MPBackground )
					PersistentBackground.Show( PersistentBackground.Duration )
				else
					PersistentBackground.Hide()
				end
			else
				PersistentBackground.Hide()
				if Engine.GetDvarBool( "virtualLobbyPresentable" ) then
					PersistentBackground.Hide2( 1000, true )
				end
			end
			f41_arg0:registerEventHandler( "refresh_vl_loadout", function ( element, event )
				event.counter = event.counter + 1
				if Cac.SetVirtualLobbyLoadout( -1 ) or event.counter > 10 then
					LUI.UITimer.Stop( event.timer )
				end
			end )
			f41_arg0:registerEventHandler( "startvirtuallobby", StartVirtualLobbyEvent )
			f41_arg0:dispatchEventToRoot( {
				name = "startvirtuallobby",
				immediate = false
			} )
			local self = LUI.UITimer.new( 500, {
				name = "refresh_vl_loadout",
				counter = 0
			}, nil, false, f41_arg0, true )
			self.id = "refresh_vl_loadout_timer"
			f41_arg0:addElement( self )
			if not dontHideBG2 then
				Cac.NotifyVirtualLobby( "vlpresentable", 0 )
			end
			Cac.NotifyVirtualLobby( "lootscreen_weapon_highlighted", "none" )
		end
	end
	
	function getUnlockReqsForItemOfType( f43_arg0, f43_arg1 )
		local f43_local0 = {}
		local f43_local1, f43_local2 = nil
		local f43_local3 = 0
		repeat
			f43_local1 = Engine.TableLookupByRow( UnlockTable.File, f43_local3, UnlockTable.Cols.ItemId )
			if f43_arg0 == f43_local1 and f43_arg1 == Engine.TableLookupByRow( UnlockTable.File, f43_local3, UnlockTable.Cols.Type ) then
				f43_local0 = getUnlockReqsForRow( f43_local3 )
				break
			else
				f43_local3 = f43_local3 + 1
			end
		until f43_local1 == ""
		return f43_local0
	end
	
	function getUnlockReqsForRow( f44_arg0 )
		return {
			rank = Engine.TableLookupByRow( UnlockTable.File, f44_arg0, UnlockTable.Cols.Rank ),
			chalAndTier = Engine.TableLookupByRow( UnlockTable.File, f44_arg0, UnlockTable.Cols.Challenge )
		}
	end
	
	function getPerksUnlockedAtRankRange( f45_arg0, f45_arg1 )
		if f45_arg1 < f45_arg0 then
			return 
		end
		local f45_local0 = {}
		local f45_local1 = getProperUnlockTable( item )
		for f45_local2 = 0, 2500, 1 do
			local f45_local5 = Engine.TableLookupByRow( f45_local1, f45_local2, 0 )
			local f45_local6 = Engine.TableLookupByRow( f45_local1, f45_local2, 1 )
			if f45_local5 == "" and f45_local6 == "" then
				break
			elseif f45_local6 == "perk" then
				local f45_local7 = Engine.TableLookupByRow( f45_local1, f45_local2, 2 )
				local f45_local8 = Engine.TableLookupByRow( f45_local1, f45_local2, 3 )
				if f45_local7 ~= "" and f45_arg0 <= tonumber( f45_local7 ) and tonumber( f45_local7 ) <= f45_arg1 then
					table.insert( f45_local0, {
						item = f45_local5,
						type = f45_local6,
						rankReq = f45_local7,
						purchaseReq = f45_local8
					} )
				end
			end
		end
		return f45_local0
	end
	
	function getRankIncreaseForRound( f46_arg0 )
		local f46_local0 = AAR.GetCareerExperience( f46_arg0 )
		return tonumber( Rank.GetRankDisplay( Lobby.GetRankForXP( f46_local0 - AAR.GetRoundTotalXP( f46_arg0 ) ) ) ), tonumber( Rank.GetRankDisplay( Lobby.GetRankForXP( f46_local0 ) ) )
	end
	
	function OpenUnlockScreens( f47_arg0, f47_arg1 )
		
	end
	
	function SplitScreenSignInExit( f48_arg0 )
		if PersistentBackground.UseCoopBkg and PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
			PersistentBackground.PopStackedBackground()
		end
		Engine.Exec( "splitscreen 0" )
		Engine.Exec( "forcesplitscreencontrol menu_splitscreensignin_EXIT" )
		Engine.Exec( "endsplitscreensignin" )
		Engine.Exec( "clearcontrollermap" )
		clearMatchData()
	end
	
	function GetMemberListSpacing()
		return Engine.IsAliensMode() and LUI.mp_menus.Aliens.AliensMemberListSpacing or 2
	end
	
	function LobbyMemberListGetState( f50_arg0 )
		local f50_local0 = IsTeamsVisible()
		if f50_arg0 == Lobby.MemberListStates.Lobby and f50_local0 then
			return Lobby.MemberListStates.Teams
		elseif f50_arg0 == Lobby.MemberListStates.Teams and not f50_local0 then
			return Lobby.MemberListStates.Lobby
		else
			return f50_arg0
		end
	end
	
	function LobbyMemberIsBot( f51_arg0, f51_arg1, f51_arg2 )
		return Lobby.IsMemberABot( f51_arg0, f51_arg1, f51_arg2 )
	end
	
	function GetUpperGradient()
		return {
			type = "UIImage",
			id = "upper_gradient_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = true,
					bottomAnchor = false,
					left = 0,
					right = 0,
					top = -360,
					bottom = 360,
					material = RegisterMaterial( "gradient_top" ),
					alpha = 0
				},
				visible = {
					alpha = 1
				}
			},
			handlers = {
				lobby_transition_to_game = MBh.AnimateToState( "visible", Lobby.TransitionTime ),
				lobby_rollback_transition_to_game = MBh.AnimateToState( "default", Lobby.TransitionTime )
			}
		}
	end
	
	function GetLowerGradient()
		return {
			type = "UIImage",
			id = "lower_gradient_id",
			states = {
				default = {
					leftAnchor = true,
					rightAnchor = true,
					topAnchor = false,
					bottomAnchor = true,
					left = 0,
					right = 0,
					top = -320,
					bottom = 0,
					material = RegisterMaterial( "gradient_bottom" ),
					alpha = 0
				},
				visible = {
					alpha = 1
				}
			},
			handlers = {
				lobby_transition_to_game = MBh.AnimateToState( "visible", Lobby.TransitionTime ),
				lobby_rollback_transition_to_game = MBh.AnimateToState( "default", Lobby.TransitionTime )
			}
		}
	end
	
	function GetMaxBotLimit()
		local f54_local0 = Lobby.CurrGenBotLimit
		if Engine.IsPS4() or Engine.IsXB3() or not Engine.IsConsoleGame() then
			f54_local0 = Lobby.NextGenBotLimit
		end
		f54_local0 = math.min( f54_local0, GetPartyMaxPlayers() )
		if Engine.GetOnlineGame() == false and Engine.GetSplitScreen() == true then
			f54_local0 = f54_local0 - Engine.SplitscreenPlayerCount()
		elseif Engine.GetDvarBool( "xblive_privatematch" ) == true then
			f54_local0 = math.max( f54_local0 - Lobby.GetCurrentMemberCount( Lobby.MemberListStates.Lobby ), 0 )
		elseif Engine.GetSystemLink() == true then
			f54_local0 = f54_local0 - 1
		end
		return f54_local0
	end
	
	function BotButtonDisplayText( f55_arg0 )
		local f55_local0 = 0
		if Lobby.GetBotsTeamLimit then
			f55_local0 = Lobby.GetBotsTeamLimit( f55_arg0 )
		end
		return tostring( f55_local0 )
	end
	
	function FriendlyBotButtonDisplayText( f56_arg0, f56_arg1 )
		return BotButtonDisplayText( Lobby.BotTeams.Friendly )
	end
	
	function EnemyBotButtonDisplayText( f57_arg0, f57_arg1 )
		return BotButtonDisplayText( Lobby.BotTeams.Enemy )
	end
	
	function FFABotButtonDisplayText( f58_arg0, f58_arg1 )
		return BotButtonDisplayText( Lobby.BotTeams.FFA )
	end
	
	function BotButtonLeft( f59_arg0 )
		if Lobby.GetBotsTeamLimit then
			local f59_local0 = Lobby.GetBotsTeamLimit( f59_arg0 ) - 1
			if Lobby.SetBotsTeamLimit then
				if f59_local0 < 0 then
					Lobby.SetBotsTeamLimit( f59_arg0, 0 )
				else
					Lobby.SetBotsTeamLimit( f59_arg0, f59_local0 )
				end
			end
		end
	end
	
	function FriendlyBotButtonLeft( f60_arg0, f60_arg1 )
		BotButtonLeft( Lobby.BotTeams.Friendly )
	end
	
	function EnemyBotButtonLeft( f61_arg0, f61_arg1 )
		BotButtonLeft( Lobby.BotTeams.Enemy )
	end
	
	function FFABotButtonLeft( f62_arg0, f62_arg1 )
		BotButtonLeft( Lobby.BotTeams.FFA )
	end
	
	function BotButtonRight( f63_arg0, f63_arg1 )
		if Lobby.GetBotsTeamLimit and Lobby.SetBotsTeamLimit then
			local f63_local0 = Lobby.GetBotsTeamLimit( f63_arg0 ) + 1
			if f63_arg1 < f63_local0 then
				f63_local0 = f63_arg1
			end
			Lobby.SetBotsTeamLimit( f63_arg0, f63_local0 )
		end
	end
	
	function FriendlyBotButtonRight( f64_arg0, f64_arg1 )
		BotButtonRight( Lobby.BotTeams.Friendly, GetMaxBotLimit() )
		f64_arg0:dispatchEventToParent( {
			name = "bot_button_refresh",
			removeTeam = Lobby.BotTeams.Enemy
		} )
	end
	
	function EnemyBotButtonRight( f65_arg0, f65_arg1 )
		BotButtonRight( Lobby.BotTeams.Enemy, GetMaxBotLimit() )
		f65_arg0:dispatchEventToParent( {
			name = "bot_button_refresh",
			removeTeam = Lobby.BotTeams.Friendly
		} )
	end
	
	function FFABotButtonRight( f66_arg0, f66_arg1 )
		BotButtonRight( Lobby.BotTeams.FFA, GetMaxBotLimit() )
		f66_arg0:dispatchEventToParent( {
			name = "bot_button_refresh"
		} )
	end
	
	function BotButtonRefresh( f67_arg0, f67_arg1 )
		local f67_local0 = MatchRules.GetData( "gametype" )
		if f67_local0 ~= nil then
			local f67_local1 = GetMaxBotLimit()
			local f67_local2 = tonumber( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f67_local0, GameTypesTable.Cols.TeamChoice ) )
			if f67_local2 and f67_local2 == 1 then
				local f67_local3 = f67_arg1.removeTeam == Lobby.BotTeams.Friendly
				local f67_local4 = f67_arg1.removeTeam == Lobby.BotTeams.Enemy
				local f67_local5 = Lobby.GetBotsTeamLimit( Lobby.BotTeams.Friendly )
				local f67_local6 = Lobby.GetBotsTeamLimit( Lobby.BotTeams.Enemy )
				local f67_local7 = GetTeamLimitForMaxPlayers( GetPrivateMatchPlayerLimits( f67_local0 ) )
				if f67_local7 < f67_local5 then
					f67_local5 = f67_local7
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Friendly, f67_local7 )
				end
				if f67_local7 < f67_local6 then
					f67_local6 = f67_local7
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Enemy, f67_local7 )
					while f67_local1 < f67_local5 + f67_local6 do
						if not f67_local3 and (f67_local4 or f67_local5 < f67_local6) then
							Lobby.SetBotsTeamLimit( Lobby.BotTeams.Enemy, f67_local6 - 1 )
						else
							Lobby.SetBotsTeamLimit( Lobby.BotTeams.Friendly, f67_local5 - 1 )
						end
					end
				end
			elseif f67_local1 < Lobby.GetBotsTeamLimit( Lobby.BotTeams.FFA ) then
				Lobby.SetBotsTeamLimit( Lobby.BotTeams.FFA, f67_local1 )
			end
		end
		f67_arg0:processEvent( {
			name = "content_refresh"
		} )
	end
	
	function BotsDifficultyButtonDisplayText( f68_arg0 )
		local f68_local0 = Lobby.BotDifficulties.Regular
		if Lobby.GetBotsDifficulty then
			f68_local0 = Lobby.GetBotsDifficulty( f68_arg0 )
		end
		if f68_local0 == Lobby.BotDifficulties.Recruit then
			return Engine.Localize( "@LUA_MENU_BOTS_RECRUIT" )
		elseif f68_local0 == Lobby.BotDifficulties.Regular then
			return Engine.Localize( "@LUA_MENU_BOTS_REGULAR" )
		elseif f68_local0 == Lobby.BotDifficulties.Hardened then
			return Engine.Localize( "@LUA_MENU_BOTS_HARDENED" )
		elseif f68_local0 == Lobby.BotDifficulties.Veteran then
			return Engine.Localize( "@LUA_MENU_BOTS_VETERAN" )
		elseif f68_local0 == Lobby.BotDifficulties.Mixed then
			return Engine.Localize( "@LUA_MENU_BOTS_MIXED" )
		else
			return "FIXME Missing option"
		end
	end
	
	function FriendlyBotsDifficultyButtonDisplayText( f69_arg0, f69_arg1 )
		return BotsDifficultyButtonDisplayText( Lobby.BotTeams.Friendly )
	end
	
	function EnemyBotsDifficultyButtonDisplayText( f70_arg0, f70_arg1 )
		return BotsDifficultyButtonDisplayText( Lobby.BotTeams.Enemy )
	end
	
	function FFABotsDifficultyButtonDisplayText( f71_arg0, f71_arg1 )
		return BotsDifficultyButtonDisplayText( Lobby.BotTeams.FFA )
	end
	
	function BotsDifficultyButtonLeft( f72_arg0 )
		if Lobby.GetBotsDifficulty then
			local f72_local0 = Lobby.GetBotsDifficulty( f72_arg0 ) - 1
			if Lobby.GetBotsDifficultyCount then
				if f72_local0 < 0 then
					f72_local0 = Lobby.GetBotsDifficultyCount() - 1
				end
			else
				f72_local0 = 0
			end
			if Lobby.SetBotsDifficulty then
				Lobby.SetBotsDifficulty( f72_arg0, f72_local0 )
			end
		end
	end
	
	function FriendlyBotsDifficultyButtonLeft( f73_arg0, f73_arg1 )
		BotsDifficultyButtonLeft( Lobby.BotTeams.Friendly )
	end
	
	function EnemyBotsDifficultyButtonLeft( f74_arg0, f74_arg1 )
		BotsDifficultyButtonLeft( Lobby.BotTeams.Enemy )
	end
	
	function FFABotsDifficultyButtonLeft( f75_arg0, f75_arg1 )
		BotsDifficultyButtonLeft( Lobby.BotTeams.FFA )
	end
	
	function BotsDifficultyButtonRight( f76_arg0 )
		if Lobby.GetBotsDifficulty then
			local f76_local0 = Lobby.GetBotsDifficulty( f76_arg0 ) + 1
			if Lobby.GetBotsDifficultyCount then
				if Lobby.GetBotsDifficultyCount() <= f76_local0 then
					f76_local0 = 0
				end
			else
				f76_local0 = 0
			end
			if Lobby.SetBotsDifficulty then
				Lobby.SetBotsDifficulty( f76_arg0, f76_local0 )
			end
		end
	end
	
	function FriendlyBotsDifficultyButtonRight( f77_arg0, f77_arg1 )
		BotsDifficultyButtonRight( Lobby.BotTeams.Friendly )
	end
	
	function EnemyBotsDifficultyButtonRight( f78_arg0, f78_arg1 )
		BotsDifficultyButtonRight( Lobby.BotTeams.Enemy )
	end
	
	function FFABotsDifficultyButtonRight( f79_arg0, f79_arg1 )
		BotsDifficultyButtonRight( Lobby.BotTeams.FFA )
	end
	
	function FixTeamLimitsAndDifficultiesIfNecessary( f80_arg0, f80_arg1 )
		local f80_local0 = tonumber( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f80_arg0, GameTypesTable.Cols.TeamChoice ) )
		local f80_local1 = tonumber( Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f80_arg1, GameTypesTable.Cols.TeamChoice ) )
		if f80_local0 == 1 and f80_local1 == 0 then
			if Lobby.SetBotsTeamLimit and Lobby.GetBotsTeamLimit then
				local f80_local2 = Lobby.GetBotsTeamLimit( Lobby.BotTeams.Friendly )
				local f80_local3 = Lobby.GetBotsTeamLimit( Lobby.BotTeams.Enemy )
				if f80_local2 + f80_local3 > GetMaxBotLimit() then
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Friendly, 0 )
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Enemy, 0 )
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.FFA, GetMaxBotLimit() )
				else
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Friendly, 0 )
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Enemy, 0 )
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.FFA, f80_local2 + f80_local3 )
				end
			end
			if Lobby.SetBotsDifficulty and Lobby.GetBotsDifficulty then
				Lobby.SetBotsDifficulty( Lobby.BotTeams.FFA, Lobby.GetBotsDifficulty( Lobby.BotTeams.Enemy ) )
			end
		elseif f80_local0 == 0 and f80_local1 == 1 then
			if Lobby.SetBotsTeamLimit and Lobby.GetBotsTeamLimit then
				local f80_local2 = GetMaxBotLimit()
				local f80_local3 = Lobby.GetBotsTeamLimit( Lobby.BotTeams.FFA )
				if f80_local2 < f80_local3 then
					f80_local3 = f80_local2
				end
				Lobby.SetBotsTeamLimit( Lobby.BotTeams.FFA, 0 )
				local f80_local4 = math.floor( f80_local3 / 2 )
				Lobby.SetBotsTeamLimit( Lobby.BotTeams.Friendly, f80_local4 )
				if f80_local3 % 2 == 1 then
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Enemy, f80_local4 + 1 )
				else
					Lobby.SetBotsTeamLimit( Lobby.BotTeams.Enemy, f80_local4 )
				end
			end
			if Lobby.SetBotsDifficulty and Lobby.GetBotsDifficulty then
				local f80_local2 = Lobby.GetBotsDifficulty( Lobby.BotTeams.FFA )
				Lobby.SetBotsDifficulty( Lobby.BotTeams.Friendly, f80_local2 )
				Lobby.SetBotsDifficulty( Lobby.BotTeams.Enemy, f80_local2 )
			end
		end
	end
	
	function SetIsAliensSolo( f81_arg0 )
		if f81_arg0 then
			Engine.SetDvarBool( "xblive_privatematch_solo", true )
		else
			Engine.SetDvarBool( "xblive_privatematch_solo", false )
		end
	end
	
	function GetGameTypeIcon( f82_arg0 )
		return Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f82_arg0, GameTypesTable.Cols.Image )
	end
	
	function GetCurrentGameType()
		local f83_local0 = Engine.GetDvarString( "ui_gametype" )
		if MatchRules.IsUsingMatchRulesData() then
			f83_local0 = MatchRules.GetData( "gametype" )
		end
		return f83_local0
	end
	
	function IsCurrentGameTypeteamBased()
		local f84_local0 = GetCurrentGameType()
		local f84_local1
		if f84_local0 == "dm" or f84_local0 == "mugger" or f84_local0 == "sotf_ffa" or f84_local0 == "gun" then
			f84_local1 = false
		else
			f84_local1 = true
		end
		return f84_local1
	end
	
end
function GetPrivateMatchPlayerLimits( f85_arg0 )
	if f85_arg0 == nil then
		f85_arg0 = Engine.GetDvarString( "ui_gametype" )
	end
	if f85_arg0 == "war" or f85_arg0 == "dom" or f85_arg0 == "hp" or f85_arg0 == "conf" then
		return Engine.GetDvarInt( "party_maxPrivatePartyPlayers" )
	elseif f85_arg0 == "horde" or f85_arg0 == "zombies" then
		return CoD.MaxSafeguardPlayers
	else
		return CoD.LimitedModeMaxPlayers
	end
end

function GetTeamLimitForMaxPlayers( f86_arg0 )
	return math.floor( f86_arg0 / 2 + 0.5 )
end

function GetPartyMaxPlayers()
	local f87_local0 = Engine.GetDvarInt( "party_maxplayers" )
	if Engine.GetDvarBool( "xblive_privatematch" ) or Engine.GetOnlineGame() == false and Engine.GetSplitScreen() == true then
		local f87_local1 = GetPrivateMatchPlayerLimits()
		if f87_local0 ~= f87_local1 then
			Engine.SetDvarInt( "party_maxplayers", f87_local1 )
			f87_local0 = f87_local1
			Engine.Exec( "xtogprivateslots; xtogprivateslots; xsessionupdate;" )
		end
	end
	return f87_local0
end

function IsOnlineMatch()
	return Engine.GetOnlineGame() == true
end

function isAliensSolo()
	return Engine.GetDvarBool( "xblive_privatematch" ) and Engine.IsAliensMode() and Engine.GetDvarBool( "xblive_privatematch_solo" )
end

function LeaveLobby( f90_arg0 )
	if Engine.IsCoreMode() then
		MLG.SetMLGRulesEnabled( false )
	end
	if AreWePrivatePartyHost() then
		Engine.Exec( "xstoplobbybackout leavelobbywarning", f90_arg0 )
	else
		Engine.Exec( "xstopparty leavelobbywarning", f90_arg0 )
	end
	local f90_local0 = Engine.GetSystemLink()
	if f90_local0 then
		f90_local0 = Lobby.IsPrivatePartyHostInLobby()
	end
	if f90_local0 == false then
		Engine.Exec( "xblive_privatematch 0" )
	end
	SetIsAliensSolo( false )
	Engine.SetDvarBool( "squad_match", false )
	if Lobby.GetBotsConnectType() > 0 then
		Lobby.SetBotsConnectType( 0 )
		Lobby.SetBotsDifficulty( 0, 1 )
		Lobby.SetBotsDifficulty( 1, 1 )
	end
	if Engine.GetDvarBool( "virtualLobbyActive" ) then
		Cac.SetVirtualLobbyLoadout( f90_arg0 )
		Cac.NotifyVLClassChange( f90_arg0, -1 )
	end
	if Engine.IsSurvivalMode() then
		MatchRules.SetData( "hordeData", "supportDropsOff", false )
	end
end

function LeaveLobbyAndParty( f91_arg0 )
	local f91_local0 = Engine.Exec
	if f91_arg0 then
		f91_local0 = Engine.ExecNow
	end
	f91_local0( "xstopparty leavelobbyandpartywarning" )
	f91_local0( "xstopprivateparty" )
	f91_local0( "xstartprivateparty" )
	f91_local0( "xblive_privatematch 0" )
	SetIsAliensSolo( false )
	Engine.SetDvarBool( "squad_match", false )
	if Lobby.GetBotsConnectType() > 0 then
		Lobby.SetBotsConnectType( 0 )
		Lobby.SetBotsDifficulty( 0, 1 )
		Lobby.SetBotsDifficulty( 1, 1 )
	end
end

function LeaveXboxLive()
	local f92_local0 = Engine.GetFirstActiveController()
	Engine.ExecNow( "xstopprivateparty", f92_local0 )
	Cac.NotifyVirtualLobby( "leave_lobby", Engine.GetXUIDByController( f92_local0 ) )
	Engine.SetOnlineGame( false )
	Engine.SetSplitScreen( false )
	Engine.SetDvarBool( "practiceroundgame", false )
	Engine.ExecNow( "forcesplitscreencontrol menu_xboxlive_CLOSE", f92_local0 )
end

function PromptToLeaveLobby( f93_arg0, f93_arg1, f93_arg2, f93_arg3 )
	if IsOurPrivatePartyHostInLobby() then
		LUI.FlowManager.RequestPopupMenu( f93_arg0, "leavelobbyandpartywarning", true, f93_arg1.controller, false, {
			extraYesAction = f93_arg2,
			extraMessage = f93_arg3
		} )
	else
		LUI.FlowManager.RequestPopupMenu( f93_arg0, "leavelobbywarning", true, f93_arg1.controller, false, {
			extraYesAction = f93_arg2,
			extraMessage = f93_arg3
		} )
	end
end

function IsPracticeRoundLocked( f94_arg0 )
	local f94_local0 = Engine.GetPlayerDataEx( f94_arg0, CoD.StatsGroup.Common, "practiceRoundLockoutTime" )
	local f94_local1 = Engine.GetTimeUTC()
	return f94_local1 and f94_local0 and f94_local1 < f94_local0
end

