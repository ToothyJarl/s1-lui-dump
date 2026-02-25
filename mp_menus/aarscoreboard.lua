local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = {
	HeavyLineAlpha = 0.35,
	BorderSize = 1.01,
	HeaderSpacing = 28,
	GamemodeColumns = {
		default = {
			"score",
			"kd",
			"ratio"
		},
		dm = {
			"score_ffa",
			"kd",
			"ratio"
		},
		war = {
			"score",
			"kda",
			"ratio"
		},
		conf = {
			"score",
			"kd",
			"ratio",
			"confirms",
			"denies"
		},
		ctf = {
			"score",
			"kd",
			"ratio",
			"captures",
			"defends",
			"returns"
		},
		dom = {
			"score",
			"kd",
			"ratio",
			"captures",
			"defends"
		},
		hp = {
			"score",
			"kd",
			"ratio",
			"captures",
			"defends"
		},
		sd = {
			"score",
			"kd",
			"ratio",
			"plants",
			"defuses"
		},
		sr = {
			"score",
			"kd",
			"ratio",
			"plants",
			"defuses",
			"rescues"
		},
		infect = {
			"score",
			"kd",
			"ratio",
			"time"
		},
		gun = {
			"gunScore",
			"kd",
			"ratio",
			"stabs",
			"setbacks"
		},
		ball = {
			"score",
			"kd",
			"ratio",
			"ballScore"
		},
		twar = {
			"score",
			"kd",
			"ratio",
			"captures"
		},
		horde = {
			"horde_score",
			"horde_kills",
			"horde_support_drops",
			"horde_revives"
		},
		zombies = {
			"zm_kills",
			"zm_revives",
			"zm_score"
		}
	},
	Columns = {
		kda = {
			Label = "LUA_MENU_KDA",
			Key = "kda",
			Width = 75
		},
		kd = {
			Label = "LUA_MENU_KD",
			Key = "kd",
			Width = 60
		},
		ratio = {
			Label = "MPUI_RATIO",
			Key = "ratio"
		},
		score = {
			Label = "LUA_MENU_SCORE",
			Key = "score"
		},
		score_ffa = {
			Label = "LUA_MENU_SCORE",
			Key = "extrascore0"
		},
		gunScore = {
			Label = "LUA_MENU_SCORE",
			Key = "extrascore0"
		},
		ballScore = {
			Label = "LUA_MENU_UPLINKS",
			Key = "extrascore0"
		},
		kills = {
			Label = "LUA_MENU_KILLS",
			Key = "kills"
		},
		deaths = {
			Label = "LUA_MENU_DEATHS",
			Key = "deaths"
		},
		assists = {
			Label = "LUA_MENU_ASSISTS",
			Key = "assists"
		},
		rescues = {
			Label = "LUA_MENU_RESCUES",
			Key = "assists"
		},
		captures = {
			Label = "LUA_MENU_CAPTURES",
			Key = "extrascore0"
		},
		defends = {
			Label = "LUA_MENU_DEFENDS",
			Key = "extrascore1"
		},
		returns = {
			Label = "LUA_MENU_RETURNS",
			Key = "assists"
		},
		confirms = {
			Label = "LUA_MENU_CONFIRMS",
			Key = "extrascore0"
		},
		denies = {
			Label = "LUA_MENU_DENIES",
			Key = "extrascore1"
		},
		time = {
			Label = "LUA_MENU_TIME",
			Key = "extrascore0"
		},
		plants = {
			Label = "LUA_MENU_PLANTS",
			Key = "extrascore0"
		},
		defuses = {
			Label = "LUA_MENU_DEFUSES",
			Key = "extrascore1"
		},
		stabs = {
			Label = "LUA_MENU_STABS",
			Key = "assists"
		},
		setbacks = {
			Label = "LUA_MENU_SETBACKS",
			Key = "extrascore1"
		},
		horde_score = {
			Label = "LUA_MENU_SCORE",
			Key = "horde_score",
			Width = 70
		},
		horde_kills = {
			Label = "LUA_MENU_KILLS",
			Key = "horde_kills",
			Width = 70
		},
		horde_support_drops = {
			Label = "LUA_MENU_DROPS",
			Key = "horde_support_drops",
			Width = 70
		},
		horde_revives = {
			Label = "LUA_MENU_REVIVES",
			Key = "horde_revives",
			Width = 70
		},
		zm_kills = {
			Label = "LUA_MENU_KILLS",
			Key = "kills"
		},
		zm_revives = {
			Label = "LUA_MENU_REVIVES",
			Key = "assists"
		},
		zm_score = {
			Label = "LUA_MENU_SCORE",
			Key = "zm_score"
		}
	},
	DotChar = string.char( 194, 183 )
}
if CoD.UseZombiesStyle then
	f0_local0.HeaderSpacing = 55
	f0_local0.HeavyLineAlpha = 0
	f0_local0.DotChar = "-"
end
local f0_local1, f0_local2, f0_local3 = nil
local f0_local4 = function ( f1_arg0, f1_arg1 )
	if f1_arg1 == "ratio" then
		return string.format( "%.2f", AAR.GetPlayerStat( f1_arg0, "kills" ) / math.max( 1, AAR.GetPlayerStat( f1_arg0, "deaths" ) ) )
	elseif f1_arg1 == "kda" then
		return Engine.Localize( "@LUA_MENU_KDA_FORMAT", AAR.GetPlayerStat( f1_arg0, "kills" ), AAR.GetPlayerStat( f1_arg0, "deaths" ), AAR.GetPlayerStat( f1_arg0, "assists" ) )
	elseif f1_arg1 == "kd" then
		return Engine.Localize( "@LUA_MENU_KD_FORMAT", AAR.GetPlayerStat( f1_arg0, "kills" ), AAR.GetPlayerStat( f1_arg0, "deaths" ) )
	elseif f1_arg1 == "horde_score" then
		return tostring( AAR.GetPlayerStat( f1_arg0, "score" ) * 512 + 511 - AAR.GetPlayerStat( f1_arg0, "deaths" ) )
	elseif f1_arg1 == "horde_kills" then
		local f1_local0 = AAR.GetPlayerStat( f1_arg0, "kills" )
		if f1_local0 < 0 then
			f1_local0 = 65536 + f1_local0
		end
		return tostring( f1_local0 )
	elseif f1_arg1 == "horde_support_drops" then
		local f1_local0 = AAR.GetPlayerStat( f1_arg0, "extrascore0" )
		if f1_local0 < 0 then
			f1_local0 = 65536 + f1_local0
		end
		return tostring( f1_local0 )
	elseif f1_arg1 == "horde_revives" then
		return tostring( AAR.GetPlayerStat( f1_arg0, "assists" ) * 128 + AAR.GetPlayerStat( f1_arg0, "extrascore1" ) )
	elseif f1_arg1 == "zm_score" then
		local f1_local0 = AAR.GetPlayerStat( f1_arg0, "deaths" )
		if f1_local0 < 0 then
			f1_local0 = f1_local0 + 65536
		end
		local f1_local1 = AAR.GetPlayerStat( f1_arg0, "extrascore0" )
		if f1_local1 < 0 then
			f1_local1 = f1_local1 + 65536
		end
		return tostring( f1_local0 * 65536 + f1_local1 )
	else
		return AAR.GetPlayerStat( f1_arg0, f1_arg1 )
	end
end

local f0_local5 = function ( f2_arg0 )
	local f2_local0 = f0_local0.GamemodeColumns[f2_arg0]
	if not f2_local0 then
		f2_local0 = f0_local0.GamemodeColumns.default
	end
	local f2_local1 = {}
	for f2_local5, f2_local6 in ipairs( f2_local0 ) do
		local f2_local7 = f0_local0.Columns[f2_local6]
		f2_local7.Label = Engine.Localize( f2_local7.Label )
		f2_local1[f2_local5] = f2_local7
	end
	return f2_local1
end

local f0_local6 = function ( f3_arg0, f3_arg1, f3_arg2, f3_arg3 )
	local f3_local0 = {}
	local f3_local1 = AAR.GetPlayerName( f3_arg1 )
	if Engine.IsZombiesMode() and not Engine.IsConsoleGame() then
		f3_local1 = ScoreboardTruncate( f3_local1, 240, 14 )
	end
	local f3_local2 = f3_arg1 == f3_arg2
	local f3_local3 = 0
	f3_local0[#f3_local0 + 1] = CreateScoreBoardEntryCell( "player_name_" .. f3_arg1, f3_local1, f0_local3[1], LUI.Alignment.Left, f3_local2 )
	for f3_local8, f3_local9 in pairs( f0_local1 ) do
		local f3_local10 = f3_local9.Key
		local f3_local11 = f3_local10 .. "_" .. f3_arg1
		local f3_local7 = f0_local4( f3_arg1, f3_local10 )
		if f3_local10 == "extrascore0" and f3_arg3 == "infect" then
			f3_local7 = CoD.FormatInfectedTime( f3_local7, true )
		end
		f3_local0[#f3_local0 + 1] = CreateScoreBoardEntryCell( f3_local11, f3_local7, f0_local3[f3_local8 + 1] )
	end
	return f3_local0
end

local f0_local7 = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	local f4_local0 = {}
	if f4_arg0 == f4_arg1 and not Engine.IsZombiesMode() then
		f4_local0[#f4_local0 + 1] = {
			type = "UIImage",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = 0,
					left = f0_local0.BorderSize,
					right = -f0_local0.BorderSize,
					material = RegisterMaterial( "white" ),
					color = Colors.white,
					alpha = 0.35
				}
			}
		}
	end
	local f4_local1 = Engine.IsZombiesMode() and 1 or 0
	f4_local0[#f4_local0 + 1] = {
		type = "UIImage",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = f4_local1,
				bottom = -f4_local1,
				left = f0_local0.BorderSize,
				right = -f0_local0.BorderSize,
				color = AAR.Swatch.table_fill,
				alpha = AAR.Swatch.table_fill.a
			}
		}
	}
	f4_local0[#f4_local0 + 1] = {
		type = "UIImage",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = false,
				top = 0,
				bottom = 0,
				left = 0,
				right = f0_local0.BorderSize,
				material = RegisterMaterial( "white" ),
				color = Colors.white,
				alpha = f0_local0.HeavyLineAlpha
			}
		}
	}
	f4_local0[#f4_local0 + 1] = {
		type = "UIImage",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = true,
				top = 0,
				bottom = 0,
				left = -f0_local0.BorderSize,
				right = 0,
				material = RegisterMaterial( "white" ),
				color = Colors.white,
				alpha = f0_local0.HeavyLineAlpha
			}
		}
	}
	f4_local0[#f4_local0 + 1] = {
		type = "UIImage",
		states = {
			default = {
				topAnchor = false,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true,
				top = -1,
				bottom = 0,
				left = f0_local0.BorderSize,
				right = -f0_local0.BorderSize,
				color = AAR.Swatch.table_div,
				alpha = AAR.Swatch.table_div.a
			}
		}
	}
	if Engine.IsZombiesMode() and f4_arg3 ~= nil then
		f4_local0[#f4_local0 + 1] = {
			type = "UIImage",
			states = {
				default = {
					topAnchor = false,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = false,
					width = 40,
					height = 40,
					left = 10,
					material = RegisterMaterial( f4_arg3 )
				}
			}
		}
	end
	f4_local0[#f4_local0 + 1] = {
		type = "UIHorizontalList",
		id = "scoreboard_row_list_" .. f4_arg0,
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
		childrenFeeder = function ( f5_arg0 )
			return f0_local6( f5_arg0, f4_arg0, f4_arg1, f4_arg2 )
		end
	}
	return {
		type = "UIElement",
		id = "scoreboard_line_" .. f4_arg0,
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = Engine.IsZombiesMode() and 47 or 24,
				left = 0,
				right = 0
			}
		},
		children = f4_local0
	}
end

local f0_local8 = function ( f6_arg0, f6_arg1, f6_arg2, f6_arg3 )
	local f6_local0 = nil
	if Engine.IsZombiesMode() then
		f6_local0 = {}
		local f6_local1 = AAR.GetScopedData()
		local f6_local2 = GetZombiesCharIcons( AAR.GetMapRefName( f6_local1.controller ) )
		for f6_local3 = 1, #f6_arg1, 1 do
			local f6_local6 = f6_arg1[f6_local3]
			for f6_local7 = 1, #AAR.ZombiesCharacters, 1 do
				if AAR.ZombiesCharacters[f6_local7] == f6_local6 then
					f6_local0[f6_local3] = f6_local2[f6_local7]
					break
				end
			end
			if f6_local0[f6_local3] == nil then
				f6_local0 = nil
			end
		end
	end
	for f6_local1 = 1, #f6_arg1, 1 do
		local f6_local3 = nil
		if f6_local0 ~= nil then
			f6_local3 = f6_local0[f6_local1]
		end
		f6_arg0[#f6_arg0 + 1] = f0_local7( f6_arg1[f6_local1], f6_arg2, f6_arg3, f6_local3 )
	end
end

local f0_local9 = function ( f7_arg0 )
	return {
		type = "UIImage",
		id = f7_arg0,
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = f0_local0.BorderSize,
				left = 0,
				right = 0,
				color = Colors.white,
				alpha = f0_local0.HeavyLineAlpha
			}
		}
	}
end

local f0_local10 = function ( f8_arg0, f8_arg1, f8_arg2, f8_arg3 )
	local f8_local0 = {}
	for f8_local1 = 1, #f0_local2, 1 do
		f8_local0[#f8_local0 + 1] = CreateScoreBoardHeaderCell( f8_local1, f0_local3[f8_local1], f8_arg2 )
	end
	local f8_local1 = {
		{
			type = "UIHorizontalList",
			id = f8_arg1 .. "header",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true
				}
			},
			children = f8_local0
		}
	}
	if f8_arg3 then
		local f8_local2 = {
			Font = CoD.TextSettings.TitleFont.Font,
			Height = 40
		}
		local f8_local3, f8_local4 = nil
		if f8_arg2 then
			f8_local3 = AAR.GetAxisScore() or 0
			f8_local4 = Teams.axis
		else
			f8_local3 = AAR.GetAlliesScore() or 0
			f8_local4 = Teams.allies
		end
		local f8_local5 = Engine.GetDvarString( "ui_gametype" )
		local f8_local6 = nil
		if f8_local5 == "infect" then
			f8_local6 = {
				[Teams.allies] = {
					name = "MPUI_ROGUES"
				},
				[Teams.axis] = {
					name = "MPUI_MERCS"
				}
			}
		elseif f8_local5 == "horde" then
			f8_local6 = {
				[Teams.allies] = {
					name = "MPUI_ROGUES"
				},
				[Teams.axis] = {
					name = "MPUI_MERCS"
				}
			}
		elseif f8_local5 == "zombies" then
			f8_local6 = {
				[Teams.allies] = {
					name = "MENU_PLAYERS"
				},
				[Teams.axis] = {
					name = "MENU_PLAYERS"
				}
			}
		else
			f8_local6 = {
				[Teams.allies] = {
					name = "LUA_MENU_ALLIES"
				},
				[Teams.axis] = {
					name = "LUA_MENU_AXIS"
				}
			}
		end
		local f8_local7 = Engine.ToUpperCase( Engine.Localize( f8_local6[f8_local4].name ) )
		local f8_local8 = ""
		if Engine.IsCoopMPMode() then
			f8_local8 = f8_local7
		else
			f8_local8 = f8_local3 .. " " .. f0_local0.DotChar .. " " .. f8_local7
		end
		local f8_local9 = AAR.GameVictor
		local f8_local10 = "@LUA_MENU_REPORT_DRAW"
		if f8_local9 == Teams.allies or f8_local9 == Teams.axis then
			if f8_local9 == f8_local4 then
				f8_local10 = "@LUA_MENU_REPORT_VICTORY"
			else
				f8_local10 = "@LUA_MENU_REPORT_DEFEAT"
			end
		end
		if not Engine.IsZombiesMode() then
			f8_local8 = f8_local8 .. " " .. Engine.Localize( f8_local10 )
		end
		local f8_local11 = ScoreboardShared.TeamScoreFont
		local f8_local12 = 40
		local f8_local13 = 1
		if Engine.IsZombiesMode() then
			f8_local13 = 6
			f8_local12 = 9
		end
		f8_local1[#f8_local1 + 1] = {
			type = "UIText",
			id = f8_arg1 .. "result",
			properties = {
				text = f8_local8
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = f8_local13,
					height = f8_local11.Height,
					left = f8_local12,
					right = 0,
					alignment = LUI.Alignment.Left,
					font = f8_local11.Font,
					red = 1,
					green = 1,
					blue = 1,
					alpha = 1
				}
			}
		}
		if not Engine.IsZombiesMode() then
			f8_local1[#f8_local1 + 1] = {
				type = "UIImage",
				id = f8_arg1 .. "icon",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = false,
						top = 4,
						height = 26,
						left = 7,
						width = 26,
						material = AAR.GetFactionIcon( GameX.GetFactionName( f8_local4 ) )
					}
				}
			}
		end
	end
	f8_local2 = {
		type = "UIElement",
		id = f8_arg1 .. "root",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				bottom = 32,
				left = 0,
				right = 0
			}
		},
		children = f8_local1
	}
	f8_arg0[#f8_arg0 + 1] = f0_local9( f8_arg1 .. "top_line" )
	f8_arg0[#f8_arg0 + 1] = f8_local2
	f8_arg0[#f8_arg0 + 1] = f0_local9( f8_arg1 .. "header_bot_line" )
end

function ScoreboardListRowFeeder( f9_arg0 )
	local f9_local0 = {}
	local f9_local1 = AAR.GetScopedData()
	local f9_local2 = f9_local1.controller
	local f9_local3 = AAR.GetScoreboardType( f9_local2 )
	local f9_local4 = AAR.GetGameMode( f9_local2 )
	local f9_local5 = CoD.TextSettings.TitleFontSmall
	if Engine.IsZombiesMode() then
		f9_local5 = CoD.TextSettings.TitleFont
	end
	local f9_local6 = " " .. f0_local0.DotChar .. " "
	local f9_local7 = AAR.GetGameModeName( f9_local4 ) .. f9_local6 .. AAR.GetMapName( f9_local2 ) .. f9_local6
	local f9_local8 = 0
	if Engine.IsZombiesMode() then
		f9_local7 = f9_local7 .. Engine.Localize( "@LUA_MP_COMMON_ROUND_NUM", AAR.ZombiesRound ) .. f9_local6
		f9_local8 = 200
	end
	f9_local0[#f9_local0 + 1] = {
		type = "UIText",
		id = "scoreboard_game_info",
		properties = {
			text = f9_local7 .. AAR.GetGameDuration(),
			textStyle = CoD.TextStyle.ForceUpperCase
		},
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				top = 0,
				height = f9_local5.Height,
				left = -f9_local8,
				right = f9_local8,
				alignment = LUI.Alignment.Center,
				font = f9_local5.Font,
				color = ScoreboardShared.HeaderColor,
				alpha = ScoreboardShared.HeaderAlpha
			}
		}
	}
	f9_local0[#f9_local0 + 1] = {
		type = "UIElement",
		id = "scoreboard_top_spacer",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = true,
				height = Engine.IsZombiesMode() and 20 or 4
			}
		}
	}
	local f9_local9
	if f9_local3 == "allies" or f9_local3 == "axis" then
		f9_local9 = false
	else
		f9_local9 = true
	end
	local f9_local10 = not f9_local9
	f0_local10( f9_local0, "team1_", false, f9_local10 )
	local f9_local11 = AAR.GetLocalPlayer( f9_local2 )
	local f9_local12 = AAR.GetPlayerCount()
	local f9_local13 = {}
	local f9_local14 = {}
	if f9_local3 ~= "none" and f9_local12 ~= nil then
		for f9_local15 = 1, f9_local12, 1 do
			local f9_local18 = AAR.GetPlayerId( f9_local3, f9_local15 - 1 )
			if f9_local18 >= 0 then
				if AAR.GetPlayerTeam( f9_local18 ) == "axis" and not f9_local9 then
					f9_local14[#f9_local14 + 1] = f9_local18
				else
					f9_local13[#f9_local13 + 1] = f9_local18
				end
			end
		end
	end
	f0_local8( f9_local0, f9_local13, f9_local11, f9_local4 )
	if #f9_local14 > 0 then
		f0_local10( f9_local0, "team2_", true, f9_local10 )
		f0_local8( f9_local0, f9_local14, f9_local11, f9_local4 )
	end
	f9_local0[#f9_local0 + 1] = f0_local9( "end_line" )
	return f9_local0
end

local f0_local11 = function ( f10_arg0 )
	if f10_arg0 == LUI.Alignment.Left then
		if Engine.IsZombiesMode() then
			return 57
		else
			return 7
		end
	else
		return 0
	end
end

function CreateScoreBoardHeaderCell( f11_arg0, f11_arg1, f11_arg2 )
	local f11_local0 = LUI.Alignment.Center
	local f11_local1 = 0
	local f11_local2 = 0
	if f11_arg0 == 1 then
		f11_local0 = LUI.Alignment.Left
		f11_local1 = 1
	elseif f11_arg0 == #f0_local2 then
		f11_local2 = -1
	end
	local f11_local3 = f0_local2[f11_arg0]
	local f11_local4 = 12
	if Engine.IsZombiesMode() then
		f11_local4 = 6
	end
	local f11_local5 = ScoreboardShared.HeaderFont
	local f11_local6 = ScoreboardShared.HeaderColor
	local f11_local7 = ScoreboardShared.HeaderAlpha
	local f11_local8 = f0_local11( f11_local0 )
	local f11_local9 = Swatches.HUD.Allies
	local f11_local10 = Swatches.HUD.AlliesAlpha
	if f11_arg2 then
		f11_local9 = Swatches.HUD.Enemies
		f11_local10 = Swatches.HUD.EnemiesAlpha
	end
	local f11_local11 = {
		{
			type = "UIImage",
			id = "bkg_1",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = 0,
					left = f11_local1,
					right = f11_local2,
					material = RegisterMaterial( "white" ),
					red = f11_local9.r,
					green = f11_local9.g,
					blue = f11_local9.b,
					alpha = f11_local10
				}
			}
		},
		{
			type = "UIText",
			id = "label_text_id",
			properties = {
				text = f11_local3
			},
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = false,
					leftAnchor = true,
					rightAnchor = true,
					top = f11_local4,
					height = f11_local5.Height,
					left = f11_local8,
					right = 0,
					alignment = f11_local0,
					font = f11_local5.Font,
					color = f11_local6,
					alpha = f11_local7
				}
			}
		}
	}
	if f11_arg0 == 1 then
		f11_local11[#f11_local11 + 1] = {
			type = "UIImage",
			id = "left_line",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = false,
					colors = Colors.white,
					alpha = f0_local0.HeavyLineAlpha,
					left = 0,
					width = f0_local0.BorderSize
				}
			}
		}
	elseif f11_arg0 == #f0_local2 then
		f11_local11[#f11_local11 + 1] = {
			type = "UIImage",
			id = "right_line",
			states = {
				default = {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = false,
					rightAnchor = true,
					colors = Colors.white,
					alpha = f0_local0.HeavyLineAlpha,
					right = 0,
					width = f0_local0.BorderSize
				}
			}
		}
	end
	return {
		type = "UIElement",
		id = "scoreboard_header_" .. f11_arg0,
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = false,
				top = 0,
				bottom = 0,
				left = 0,
				right = f11_arg1
			}
		},
		children = f11_local11
	}
end

function CreateScoreBoardEntryCell( f12_arg0, f12_arg1, f12_arg2, f12_arg3, f12_arg4 )
	local f12_local0 = ScoreboardShared.CellFont
	local f12_local1 = f0_local11( f12_arg3 )
	local f12_local2
	if f12_arg4 then
		f12_local2 = Colors.s1.text_focused
		if not f12_local2 then
		
		else
			return {
				type = "UIElement",
				id = f12_arg0,
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = true,
						leftAnchor = true,
						rightAnchor = false,
						top = 0,
						bottom = 0,
						left = 0,
						right = f12_arg2
					}
				},
				children = {
					{
						type = "UIText",
						properties = {
							text = f12_arg1
						},
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = false,
								leftAnchor = true,
								rightAnchor = true,
								top = Engine.IsZombiesMode() and 14 or 3,
								height = f12_local0.Height,
								left = f12_local1,
								right = 0,
								alignment = f12_arg3 or LUI.Alignment.Center,
								font = f12_local0.Font,
								color = f12_local2,
								alpha = ScoreboardShared.CellAlpha
							}
						}
					}
				}
			}
		end
	end
	f12_local2 = ScoreboardShared.CellColor
end

function ComputeWidth()
	local f13_local0 = AAR.GetScopedData()
	f0_local1 = f0_local5( AAR.GetGameMode( f13_local0.controller ) )
	f0_local2 = {
		""
	}
	for f13_local4, f13_local5 in pairs( f0_local1 ) do
		f0_local2[#f0_local2 + 1] = f13_local5.Label
	end
	f13_local1 = ScoreboardShared.HeaderFont
	f0_local3 = {}
	for f13_local2 = 1, #f0_local2, 1 do
		if f13_local2 == 1 then
			f0_local3[f13_local2] = Engine.IsZombiesMode() and 270 or 410
		end
		local f13_local6 = f0_local1[f13_local2 - 1].Width
		if f13_local6 == nil then
			local f13_local7, f13_local8, f13_local9, f13_local10 = GetTextDimensions( f0_local2[f13_local2], f13_local1.Font, f13_local1.Height )
			f13_local6 = f13_local9 - f13_local7
		end
		f0_local3[f13_local2] = f13_local6
	end
	for f13_local2 = 2, #f0_local2, 1 do
		f0_local3[f13_local2] = f0_local3[f13_local2] + f0_local0.HeaderSpacing
	end
	f13_local2 = 0
	for f13_local3 = 1, #f0_local2, 1 do
		f13_local2 = f13_local2 + f0_local3[f13_local3]
	end
	return f13_local2
end

function mp_scoreboard_page()
	return {
		type = "UIVerticalList",
		id = "mp_scoreboard_page_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = false,
				rightAnchor = false,
				top = 0,
				bottom = 0,
				width = ComputeWidth()
			}
		},
		childrenFeeder = ScoreboardListRowFeeder
	}
end

function mp_scoreboard_main()
	return {
		type = "UIElement",
		id = "mp_scoreboard_main_id",
		states = {
			default = {
				topAnchor = true,
				bottomAnchor = true,
				leftAnchor = true,
				rightAnchor = true
			}
		},
		properties = {
			aarType = MBh.Property( "aarType" )
		},
		children = {
			{
				type = "aar_shared_elems",
				id = "aar_scoreboard_title_bar_id",
				properties = {
					navTabID = "aar_navigation_tab_scoreboard_id",
					aarType = MBh.Property( "aarType" )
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
						top = AAR.Layout.NavTabBot + (Engine.IsZombiesMode() and 100 or 10),
						bottom = 0,
						left = 0,
						right = 0
					}
				},
				children = {
					{
						type = "mp_scoreboard_page",
						id = "scoreboard_id"
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "mp_scoreboard_main", mp_scoreboard_main )
LUI.MenuBuilder.registerDef( "mp_scoreboard_page", mp_scoreboard_page )
LockTable( _M )
