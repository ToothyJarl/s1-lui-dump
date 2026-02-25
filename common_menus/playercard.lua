local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.Playercard = {}
LUI.Playercard.Layouts = {}
if Engine.IsZombiesMode() then
	LUI.Playercard.Layouts = {
		Normal = {
			width = 472,
			height = 256,
			Background = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0
			},
			Foreground = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				alpha = 0.7,
				material = "em_bg_calling_card_gradiant"
			},
			Gamertag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 152,
				right = 439,
				bottom = 152 + CoD.TextSettings.zmTitleFont.Height,
				font = CoD.TextSettings.zmTitleFont.Font,
				padding = 2,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Clantag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 152 + CoD.TextSettings.zmTitleFont.Height,
				right = -33,
				bottom = 152 + CoD.TextSettings.zmTitleFont.Height + CoD.TextSettings.zmTitleFont.Height,
				padding = 2,
				font = CoD.TextSettings.zmTitleFont.Font,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Emblem = {
				anchor = CoD.AnchorTypes.All,
				left = 45,
				top = 20,
				right = -317,
				bottom = -121,
				size = 110
			}
		},
		BusinessCard = {
			width = 472,
			height = 256,
			Background = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0
			},
			Foreground = {
				anchor = CoD.AnchorTypes.All,
				left = 13,
				top = 34,
				right = -13,
				bottom = -102,
				red = 0,
				green = 0,
				blue = 0,
				alpha = 0.7
			},
			Gamertag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 30,
				top = 34,
				right = 331,
				bottom = 34 + CoD.TextSettings.zmTitleFont.Height,
				font = CoD.TextSettings.zmTitleFont.Font,
				padding = 2,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Clantag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 30,
				top = 34 + CoD.TextSettings.zmTitleFont.Height,
				right = -141,
				bottom = 34 + CoD.TextSettings.zmTitleFont.Height + CoD.TextSettings.zmTitleFont.Height,
				padding = 2,
				font = CoD.TextSettings.zmTitleFont.Font,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Emblem = {
				anchor = CoD.AnchorTypes.All,
				left = 331,
				top = 34,
				right = -13,
				bottom = -102,
				size = 96
			}
		},
		Lobby = {
			width = 316,
			height = 172,
			Background = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0
			},
			Foreground = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				alpha = 0.7,
				material = "em_bg_calling_card_gradiant"
			},
			Gamertag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 102,
				right = 439,
				bottom = 102 + CoD.TextSettings.zmTitleFont.Height,
				font = CoD.TextSettings.zmTitleFont.Font,
				padding = 2,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Clantag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 102 + CoD.TextSettings.zmTitleFont.Height,
				right = -33,
				bottom = 102 + CoD.TextSettings.zmTitleFont.Height + CoD.TextSettings.zmTitleFont.Height,
				padding = 2,
				font = CoD.TextSettings.zmTitleFont.Font,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Emblem = {
				anchor = CoD.AnchorTypes.All,
				left = 27,
				top = 12,
				right = -223,
				bottom = -91,
				size = 66
			}
		}
	}
else
	LUI.Playercard.Layouts = {
		Normal = {
			width = 472,
			height = 256,
			Background = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0
			},
			Foreground = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				alpha = 0.7,
				material = "em_bg_calling_card_gradiant"
			},
			Gamertag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 152,
				right = 439,
				bottom = 152 + CoD.TextSettings.BodyFontBold.Height,
				font = CoD.TextSettings.BodyFontBold.Font,
				padding = 2,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Clantag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 152 + CoD.TextSettings.BodyFontBold.Height,
				right = -33,
				bottom = 152 + CoD.TextSettings.BodyFontBold.Height + CoD.TextSettings.BodyFont.Height,
				padding = 2,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Emblem = {
				anchor = CoD.AnchorTypes.All,
				left = 45,
				top = 20,
				right = -317,
				bottom = -121,
				size = 110
			}
		},
		BusinessCard = {
			width = 472,
			height = 256,
			Background = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0
			},
			Foreground = {
				anchor = CoD.AnchorTypes.All,
				left = 13,
				top = 34,
				right = -13,
				bottom = -102,
				red = 0,
				green = 0,
				blue = 0,
				alpha = 0.7
			},
			Gamertag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 30,
				top = 34,
				right = 331,
				bottom = 34 + CoD.TextSettings.TitleFont50.Height,
				font = CoD.TextSettings.TitleFont50.Font,
				padding = 2,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Clantag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 30,
				top = 34 + CoD.TextSettings.TitleFont50.Height,
				right = -141,
				bottom = 34 + CoD.TextSettings.TitleFont50.Height + CoD.TextSettings.TitleFontMediumLarge.Height,
				padding = 2,
				font = CoD.TextSettings.TitleFontMediumLarge.Font,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Emblem = {
				anchor = CoD.AnchorTypes.All,
				left = 331,
				top = 34,
				right = -13,
				bottom = -102,
				size = 96
			}
		},
		Lobby = {
			width = 316,
			height = 172,
			Background = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0
			},
			Foreground = {
				anchor = CoD.AnchorTypes.All,
				left = 0,
				top = 0,
				right = 0,
				bottom = 0,
				alpha = 0.7,
				material = "em_bg_calling_card_gradiant"
			},
			Gamertag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 102,
				right = 439,
				bottom = 102 + CoD.TextSettings.BodyFontBold.Height * 0.6,
				font = CoD.TextSettings.BodyFontBold.Font,
				padding = 2,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Clantag = {
				anchor = CoD.AnchorTypes.TopLeft,
				left = 33,
				top = 102 + CoD.TextSettings.BodyFontBold.Height * 0.6,
				right = -33,
				bottom = 102 + CoD.TextSettings.BodyFontBold.Height * 0.6 + CoD.TextSettings.BodyFont.Height * 0.6,
				padding = 2,
				font = CoD.TextSettings.BodyFont.Font,
				alignment = LUI.Alignment.Left,
				red = Colors.primary_text_color.r,
				green = Colors.primary_text_color.g,
				blue = Colors.primary_text_color.b,
				alpha = 1
			},
			Emblem = {
				anchor = CoD.AnchorTypes.All,
				left = 27,
				top = 12,
				right = -223,
				bottom = -91,
				size = 66
			}
		}
	}
end
if Engine.GetCurrentLanguage() == 16 then
	f0_local0 = LUI.Playercard.Layouts.Normal.Gamertag
	f0_local0.top = f0_local0.top - f0_local0.bottom - f0_local0.top
end
f0_local0 = Engine.IsCurrentGen()
LUI.Playercard.build = function ( f1_arg0, f1_arg1, f1_arg2 )
	return LUI.Playercard.new( nil )
end

function addCardBackgroundCG( f2_arg0, f2_arg1 )
	local f2_local0 = 5
	local f2_local1 = 8
	f2_arg0.backgroundCG = LUI.UIElement.new( CoD.CreateState( f2_arg1.Background.left, f2_arg1.Background.top, f2_arg1.Background.right, f2_arg1.Background.bottom, f2_arg1.Background.anchor ) )
	f2_arg0.backgroundCG:setUseStencil( true )
	f2_arg0.backgroundCG.id = "backgroundCG"
	local f2_local2 = CoD.CreateState( 0, 0, f2_arg1.width * f2_local0, f2_arg1.height * f2_local1, CoD.AnchorTypes.TopLeft )
	f2_local2.material = RegisterMaterial( "em_bg_general" )
	f2_arg0.backgroundImageCG = LUI.UIImage.new( f2_local2 )
	f2_arg0.backgroundImageCG.id = "backgroundImageCG"
	f2_arg0.backgroundImageCG:registerEventHandler( "update_cg_background_image", function ( element, event )
		local f3_local0 = event.material
		local f3_local1 = Engine.TableLookup( CallingCardTableCG.File, CallingCardTableCG.Cols.Image, f3_local0, CallingCardTableCG.Cols.Category )
		if f3_local1 == "" then
			f3_local1 = "general"
			f3_local0 = "em_bg_calling_card_00"
		end
		local f3_local2 = Engine.TableLookup( CallingCardTableCG.File, CallingCardTableCG.Cols.Image, f3_local0, CallingCardTableCG.Cols.Row )
		local f3_local3 = f2_arg1.width * Engine.TableLookup( CallingCardTableCG.File, CallingCardTableCG.Cols.Image, f3_local0, CallingCardTableCG.Cols.Col )
		local f3_local4 = f2_arg1.height * f3_local2
		local f3_local5 = RegisterMaterial( "em_bg_" .. f3_local1 )
		local f3_local6, f3_local7 = GetMaterialDimensions( f3_local5 )
		f2_local1 = f3_local7 / 128
		element:registerAnimationState( "updatedCategoryAndPosition", {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = true,
			rightAnchor = false,
			left = 0 - f3_local3,
			right = f2_arg1.width * f2_local0 - f3_local3,
			top = 0 - f3_local4,
			bottom = f2_arg1.height * f2_local1 - f3_local4,
			material = f3_local5
		} )
		element:animateToState( "updatedCategoryAndPosition", 0 )
	end )
	f2_arg0.backgroundCG:addElement( f2_arg0.backgroundImageCG )
	f2_arg0:addElement( f2_arg0.backgroundCG )
end

LUI.Playercard.new = function ( f4_arg0, f4_arg1 )
	if not f4_arg1 then
		f4_arg1 = {}
	end
	local f4_local0 = f4_arg1.layoutName or "Normal"
	assert( LUI.Playercard.Layouts[f4_local0], "Player card: unsupported layout option: [" .. f4_local0 .. "]" )
	local f4_local1 = LUI.Playercard.Layouts[f4_local0]
	local f4_local2 = GameX.IsPracticeRound()
	if not f4_arg0 then
		f4_arg0 = CoD.CreateState( 0, 0, f4_local1.width, f4_local1.height, CoD.AnchorTypes.TopLeft )
	end
	local self = LUI.UIElement.new( f4_arg0 )
	self.controller = f4_arg1.controller
	self.card = LUI.UIElement.new( CoD.CreateState( -(f4_local1.width / 2), -(f4_local1.height / 2), f4_local1.width / 2, f4_local1.height / 2, CoD.AnchorTypes.None ) )
	local f4_local4 = self.card
	self:addElement( f4_local4 )
	f4_local4.id = "playercard" .. (f4_arg1.gamertag and "_" .. f4_arg1.gamertag or "")
	f4_local4.layoutName = f4_local0
	if f4_local1.Background then
		local f4_local5 = CoD.CreateState( f4_local1.Background.left, f4_local1.Background.top, f4_local1.Background.right, f4_local1.Background.bottom, f4_local1.Background.anchor )
		f4_local5.red = f4_local1.Background.red or 1
		f4_local5.green = f4_local1.Background.green or 1
		f4_local5.blue = f4_local1.Background.blue or 1
		f4_local5.alpha = f4_local1.Background.alpha or 1
		f4_local4.background = LUI.UIImage.new( f4_local5 )
		f4_local4.background.id = "background"
		if f0_local0 then
			addCardBackgroundCG( f4_local4, f4_local1 )
		else
			f4_local4:addElement( f4_local4.background )
		end
	end
	if f4_local1.Foreground then
		local f4_local5 = CoD.CreateState( f4_local1.Foreground.left, f4_local1.Foreground.top, f4_local1.Foreground.right, f4_local1.Foreground.bottom, f4_local1.Foreground.anchor )
		f4_local5.material = RegisterMaterial( f4_local1.Foreground.material or "white" )
		f4_local5.red = f4_local1.Foreground.red or 1
		f4_local5.green = f4_local1.Foreground.green or 1
		f4_local5.blue = f4_local1.Foreground.blue or 1
		f4_local5.alpha = f4_local1.Foreground.alpha or 1
		f4_local4.foreground = LUI.UIImage.new( f4_local5 )
		f4_local4.foreground.id = "foreground"
		f4_local4:addElement( f4_local4.foreground )
	end
	if f4_local1.Emblem and Engine.EmblemsEnabled() and not f4_local2 then
		local f4_local5 = CoD.CreateState( -(f4_local1.Emblem.size / 2), -(f4_local1.Emblem.size / 2), f4_local1.Emblem.size / 2, f4_local1.Emblem.size / 2, CoD.AnchorTypes.None )
		if Engine.InFrontend() then
			f4_local4.emblem = LUI.UIElement.new( f4_local5 )
			local f4_local6 = f4_local4.emblem
			local f4_local7 = f4_arg1.emblemDataSource
			if not f4_local7 then
				f4_local7 = EmblemDataSource.Cache
			end
			f4_local6.dataSource = f4_local7
			f4_local4.emblem:setupEmblem( f4_local4.emblem.dataSource, "0", f4_arg1.controller )
		elseif f4_arg1.emblemDataSource == nil then
			f4_local5.material = RegisterMaterial( "white" )
			f4_local5.red = f4_local1.Emblem.red or 1
			f4_local5.green = f4_local1.Emblem.green or 1
			f4_local5.blue = f4_local1.Emblem.blue or 1
			f4_local5.alpha = 0
			f4_local4.emblem = LUI.UIImage.new( f4_local5 )
			f4_local4.emblem.state = f4_local5
		end
		if f4_local4.emblem then
			f4_local4.emblem.id = "emblem"
			local f4_local6 = LUI.UIElement.new( CoD.CreateState( f4_local1.Emblem.left, f4_local1.Emblem.top, f4_local1.Emblem.right, f4_local1.Emblem.bottom, f4_local1.Emblem.anchor ) )
			f4_local6.id = "emblem_container"
			f4_local6:addElement( f4_local4.emblem )
			f4_local4:addElement( f4_local6 )
		end
	end
	if f4_local1.Gamertag then
		local f4_local5 = CoD.CreateState( f4_local1.Gamertag.padding, f4_local1.Gamertag.padding, -1 * f4_local1.Gamertag.padding, -1 * f4_local1.Gamertag.padding, CoD.AnchorTypes.All )
		f4_local5.font = f4_local1.Gamertag.font
		f4_local5.alignment = f4_local1.Gamertag.alignment
		f4_local5.red = f4_local1.Gamertag.red or 1
		f4_local5.green = f4_local1.Gamertag.green or 1
		f4_local5.blue = f4_local1.Gamertag.blue or 1
		f4_local5.alpha = f4_local1.Gamertag.alpha or 1
		if Engine.IsPC() then
			f4_local5.rightAnchor = false
			f4_local5.right = 1200
		end
		f4_local4.gamertag = LUI.UIText.new( f4_local5 )
		f4_local4.gamertag.id = "gamertag"
		f4_local4.gamertag:registerAnimationState( "friendly", {
			red = Colors.cyan.r,
			green = Colors.cyan.g,
			blue = Colors.cyan.b
		} )
		f4_local4.gamertag:registerAnimationState( "enemy", {
			red = Colors.orange.r,
			green = Colors.orange.g,
			blue = Colors.orange.b
		} )
		f4_local4.gamertag:registerEventHandler( "enemy", MBh.AnimateToState( "enemy" ) )
		f4_local4.gamertag:registerEventHandler( "friendly", MBh.AnimateToState( "friendly" ) )
		local f4_local6 = LUI.UIElement.new( CoD.CreateState( f4_local1.Gamertag.left, f4_local1.Gamertag.top, f4_local1.Gamertag.right, f4_local1.Gamertag.bottom, f4_local1.Gamertag.anchor ) )
		f4_local6.id = "gamertag_container"
		if Engine.IsPC() then
			f4_local6:setUseStencil( true )
		end
		f4_local6:addElement( f4_local4.gamertag )
		f4_local4:addElement( f4_local6 )
	end
	if f4_local1.Clantag and Engine.IsCoreMode() and not f4_local2 then
		local f4_local5 = CoD.CreateState( f4_local1.Clantag.padding, f4_local1.Clantag.padding, -1 * f4_local1.Clantag.padding, -1 * f4_local1.Clantag.padding, CoD.AnchorTypes.All )
		f4_local5.font = f4_local1.Clantag.font
		f4_local5.alignment = f4_local1.Clantag.alignment
		f4_local5.red = f4_local1.Clantag.red or 1
		f4_local5.green = f4_local1.Clantag.green or 1
		f4_local5.blue = f4_local1.Clantag.blue or 1
		f4_local5.alpha = f4_local1.Clantag.alpha or 1
		f4_local4.clantag = LUI.UIText.new( f4_local5 )
		f4_local4.clantag.id = "clantag"
		local f4_local6 = LUI.UIElement.new( CoD.CreateState( f4_local1.Clantag.left, f4_local1.Clantag.top, f4_local1.Clantag.right, f4_local1.Clantag.bottom, f4_local1.Clantag.anchor ) )
		f4_local6.id = "clantag_wrapper"
		f4_local6:addElement( f4_local4.clantag )
		f4_local4:addElement( f4_local6 )
	end
	self.feedContent = LUI.Playercard.FeedContent
	self:registerEventHandler( "update_playercard", function ( element, event )
		element:feedContent( event )
	end )
	if not Engine.InFrontend() then
		self:registerEventHandler( "update_playercard_for_clientnum", function ( element, event )
			assert( event.clientNum )
			local f6_local0 = event.clientNum
			if f6_local0 >= 0 then
				local f6_local1 = Game.GetPlayerCard( f6_local0 )
				local f6_local2 = Game.GetPlayerScoreInfo( f6_local0 )
				if f6_local1 and f6_local2 then
					local f6_local3 = {
						name = "update_playercard",
						rank = f6_local2.rank
					}
					f6_local3.clantag, f6_local3.gamertag = ExtractClanTag( f6_local2.name or "" )
					f6_local3.background = f6_local1.background
					f6_local3.patchEmblem = f6_local1.patch
					f6_local3.xuid = f6_local1.xuid
					element:feedContent( f6_local3 )
					local f6_local4 = Game.GetPlayerTeam( f6_local0 )
					local f6_local5 = Game.GetPlayerTeam()
					local f6_local6 = GameX.gameModeIsFFA()
					local f6_local7 = true
					if f6_local6 then
						local f6_local8 = Game.GetPlayerScoreInfoAtRank( f6_local5, Game.GetPlayerScoreRanking() )
						f6_local7 = f6_local8.name ~= splash_player_name
					else
						f6_local7 = f6_local5 ~= f6_local4
					end
					local f6_local8 = element
					local f6_local9 = element.processEvent
					local f6_local10 = {}
					local f6_local11
					if f6_local7 then
						f6_local11 = "enemy"
						if not f6_local11 then
						
						else
							f6_local10.name = f6_local11
							f6_local9( f6_local8, f6_local10 )
						end
					end
					f6_local11 = "friendly"
				end
			end
		end )
	end
	f4_local4.gamertagText = ""
	f4_local4.clantagText = ""
	self:feedContent( f4_arg1 )
	return self
end

LUI.Playercard.FeedContent = function ( f7_arg0, f7_arg1 )
	local f7_local0 = f7_arg0.card
	local f7_local1 = LUI.Playercard.Layouts[f7_local0.layoutName]
	local f7_local2 = f7_arg1.clantag or f7_arg1.gamertag
	local f7_local3 = f7_arg1.background
	if f7_local0.gamertag and f7_arg1.gamertag then
		f7_local0.gamertag:setText( f7_arg1.gamertag )
	end
	if f7_local0.clantag and f7_arg1.clantag then
		local f7_local4 = f7_arg1.clantag
		if f7_local4 ~= "" then
			if not string.find( f7_local4, "[", nil, true ) then
				f7_local4 = "[" .. f7_local4
			end
			if not string.find( f7_local4, "]", nil, true ) then
				f7_local4 = f7_local4 .. "]"
			end
		end
		f7_local0.clantag:setText( f7_local4 )
	end
	if f7_local0.awardtag and f7_local3 then
		local f7_local4 = Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Ref, f7_local3, CallingCardTable.Cols.AwardTag )
		if f7_local4 then
			f7_local0.awardtag:setText( Engine.Localize( f7_local4 ) )
		end
	end
	if f7_local0.background and f7_local3 then
		local f7_local4 = Engine.TableLookup( CallingCardTable.File, CallingCardTable.Cols.Ref, f7_local3, CallingCardTable.Cols.Image )
		if f7_local4 then
			if f0_local0 then
				f7_local0:dispatchEventToChildren( {
					name = "update_cg_background_image",
					material = f7_local4
				} )
			else
				local f7_local5 = RegisterMaterial( f7_local4 )
				f7_local0.background:setImage( f7_local5 )
				f7_local0.material = f7_local5
				f7_local0.background:animateToState( "default" )
			end
		end
	end
	if f7_local0.emblem and f7_arg1.xuid and f7_local0.xuid ~= f7_arg1.xuid then
		if f7_local0.emblem.dataSource then
			f7_local0.emblem:setupEmblem( f7_local0.emblem.dataSource, f7_arg1.xuid, f7_local0.controller )
		else
			local f7_local4, f7_local5 = Engine.GetEmblemCompositeImageFromPCache( f7_arg1.xuid )
			if f7_local5 then
				f7_local0.emblem.state.alpha = f7_local1.Emblem.alpha or 1
			else
				f7_local0.emblem.state.alpha = 0
			end
			f7_local0.emblem.state.material = RegisterMaterial( f7_local4 )
			f7_local0.emblem:registerAnimationState( "update", f7_local0.emblem.state )
			f7_local0.emblem:animateToState( "update" )
		end
		f7_local0.xuid = f7_arg1.xuid
	end
end

LUI.MenuBuilder.registerType( "playercard", LUI.Playercard.build )
LockTable( _M )
