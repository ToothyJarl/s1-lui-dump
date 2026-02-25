local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 588
f0_local1 = 28
f0_local2 = 32
local f0_local3 = f0_local0 - 360 - 106
local f0_local4 = {
	{
		label = Engine.Localize( "@LUA_MENU_KILLS" ),
		stat = "kills"
	},
	{
		label = Engine.Localize( "@LUA_MENU_ASSISTS" ),
		stat = "assists"
	},
	{
		label = Engine.Localize( "@LUA_MENU_WEAPPERF_HEADSHOTS" ),
		stat = "headshots"
	},
	{
		label = Engine.Localize( "@LUA_MENU_HIGHEST_SCORE" ),
		stat = "totalGameScore"
	},
	{
		label = Engine.Localize( "@LUA_MENU_SCORE_PER_MINUTE" ),
		stat = "scorePerMinute"
	},
	{
		label = Engine.Localize( "@LUA_MENU_LONGEST_SCORESTREAK" ),
		stat = "mostScorePerLife"
	},
	{
		label = Engine.Localize( "@LUA_MENU_HIGHEST_KILLSTREAK" ),
		stat = "longestkillstreak"
	}
}
local f0_local5 = function ( f1_arg0 )
	local f1_local0 = ""
	local f1_local1 = 0
	local f1_local2 = -1
	local f1_local3 = nil
	for f1_local10, f1_local11 in ipairs( f0_local4 ) do
		if f1_local11.stat then
			local f1_local7 = AAR.GetRoundBest( f1_arg0, f1_local11.stat )
			local f1_local8 = AAR.GetPersonalBest( f1_arg0, f1_local11.stat )
			if f1_local7 > 0 and f1_local8 <= f1_local7 then
				f1_local1 = f1_local1 + 1
			end
			local f1_local9 = 0
			if f1_local8 > 0 then
				f1_local9 = f1_local7 / f1_local8
			end
			if f1_local2 < f1_local9 then
				f1_local2 = f1_local9
				f1_local3 = f1_local10
			end
		end
	end
	if f1_local1 > 1 then
		f1_local0 = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_NEW_RECORDS", f1_local1 )
	elseif f1_local1 > 0 then
		f1_local0 = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_NEW_RECORD" )
	elseif f1_local2 > 0.7 then
		f1_local0 = Engine.Localize( "@LUA_MENU_PRACTICE_ROUND_NO_NEW_RECORD", f0_local4[f1_local3].label, AAR.GetPersonalBest( f1_arg0, f0_local4[f1_local3].stat ) )
	end
	return f1_local0, 1
end

local f0_local6 = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3 )
	local f2_local0 = "?"
	local f2_local1 = "?"
	local f2_local2 = Colors.white
	local f2_local3 = Colors.s1.text_disabled
	if f2_arg3 then
		f2_local0 = AAR.GetRoundBest( f2_arg0, f2_arg3 )
		f2_local1 = AAR.GetPersonalBest( f2_arg0, f2_arg3 )
		if f2_local0 > 0 and f2_local1 <= f2_local0 then
			f2_local2 = Colors.s1.text_focused
		end
	end
	return {
		type = "aar_stats_list_item",
		id = "aar_practice_round_stat_item_" .. f2_arg1,
		properties = {
			col1Text = f2_arg2,
			col2Text = f2_local0,
			col3Text = f2_local1,
			col2Color = f2_local2,
			col3Color = f2_local3
		}
	}
end

local f0_local7 = function ()
	local f3_local0 = AAR.GetScopedData()
	local f3_local1 = f3_local0.controller
	local f3_local2 = {
		{
			type = "aar_stats_list_header",
			id = "aar_practice_round_stats_list_header_id",
			properties = {
				col1Text = Engine.Localize( "@LUA_MENU_MATCH_BREAKDOWN" ),
				col2Text = Engine.Localize( "@LUA_MENU_MATCH" ),
				col3Text = Engine.Localize( "@LUA_MENU_PERSONAL_BEST" )
			}
		}
	}
	for f3_local6, f3_local7 in ipairs( f0_local4 ) do
		f3_local2[#f3_local2 + 1] = f0_local6( f3_local1, f3_local6, f3_local7.label, f3_local7.stat )
	end
	return f3_local2
end

function aar_practice_round_main()
	local f4_local0 = 8
	local f4_local1 = AAR.GetScopedData()
	local f4_local2 = f4_local1.controller
	local f4_local3 = AAR.GetGameModeName( AAR.GetGameMode( f4_local2 ) )
	local f4_local4, f4_local5 = f0_local5( f4_local2 )
	local f4_local6 = f0_local2 * f4_local5
	return {
		type = "UIElement",
		id = "aar_practice_round_main_container",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true
			}
		},
		properties = {
			controller = 0,
			aarType = MBh.Property( "aarType" )
		},
		children = {
			{
				type = "aar_shared_elems",
				id = "aar_practice_round_title_bar_id",
				properties = {
					navTabID = "aar_navigation_tab_summary_id",
					aarType = MBh.Property( "aarType" )
				}
			},
			{
				type = "UIText",
				id = "aar_practice_round_new_record_text_id",
				properties = {
					text = f4_local4
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFontMedium.Font,
						color = Colors.s1.text_focused,
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = AAR.Layout.NavTabBot + 8,
						height = CoD.TextSettings.TitleFontMedium.Height
					}
				}
			},
			{
				type = "UIText",
				id = "aar_practice_round_game_mode_id",
				properties = {
					text = f4_local3
				},
				states = {
					default = {
						font = CoD.TextSettings.TitleFontMedium.Font,
						color = Colors.s1.text_unfocused,
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = true,
						rightAnchor = true,
						top = AAR.Layout.NavTabBot + f4_local6 + 12,
						height = CoD.TextSettings.TitleFontMedium.Height
					}
				}
			},
			{
				type = "UIBackgroundPanel",
				id = "aar_practice_round_stats_widget_id",
				states = {
					default = {
						topAnchor = true,
						bottomAnchor = false,
						leftAnchor = false,
						rightAnchor = false,
						top = AAR.Layout.NavTabBot + f4_local6 + TitleFontMedium.Height + 20,
						left = -f0_local0 * 0.5,
						right = f0_local0 * 0.5,
						height = f0_local1 * f4_local0
					}
				},
				children = {
					{
						type = "UIVerticalList",
						id = "aar_practice_round_stats_list_id",
						states = {
							default = {
								topAnchor = true,
								bottomAnchor = true,
								leftAnchor = true,
								rightAnchor = true
							}
						},
						childrenFeeder = f0_local7
					}
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "aar_practice_round_main", aar_practice_round_main )
LockTable( _M )
