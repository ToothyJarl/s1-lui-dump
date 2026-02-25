local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.inGameBase = InheritFrom( LUI.MenuTemplate )
function inGameModeDisplay()
	local f1_local0 = GameX.GetGameMode()
	local f1_local1 = Engine.Localize( "@" .. Engine.TableLookup( GameTypesTable.File, GameTypesTable.Cols.Ref, f1_local0, GameTypesTable.Cols.Name ) .. "_CAPS" )
	local f1_local2, f1_local3, f1_local4 = nil
	if MatchRules.IsUsingMatchRulesData() then
		f1_local4 = MatchRules.GetData( "commonOption", "scoreLimit" )
	else
		f1_local3 = Engine.GetDvarInt( "scr_" .. f1_local0 .. "_winlimit" )
		if f1_local3 <= 1 then
			f1_local4 = Engine.GetDvarInt( "scr_" .. f1_local0 .. "_scorelimit" )
		else
			f1_local4 = f1_local3
		end
	end
	if f1_local4 == 0 then
		f1_local2 = Engine.Localize( "@OBJECTIVES_" .. f1_local0 .. "" )
	elseif f1_local0 ~= "sd" then
		f1_local2 = Engine.Localize( "@OBJECTIVES_" .. f1_local0 .. "_SCORE", f1_local4 )
	else
		local f1_local5 = Game.GetPlayerTeam()
		if f1_local5 == Teams.spectator then
			f1_local2 = Engine.Localize( "@OBJECTIVES_SD_PRE_TEAM" )
		else
			local self = Game.GetOmnvar( "ui_attacking_team" )
			if self > 0 then
				if f1_local5 == self then
					f1_local2 = Engine.Localize( "@OBJECTIVES_" .. f1_local0 .. "_ATTACKER_SCORE", f1_local4 )
				else
					f1_local2 = Engine.Localize( "@OBJECTIVES_" .. f1_local0 .. "_DEFENDER_SCORE", f1_local4 )
				end
			else
				f1_local2 = ""
			end
		end
	end
	local f1_local5 = nil
	if Engine.UsingSplitscreenUpscaling() then
		f1_local5 = {
			topAnchor = true,
			leftAnchor = true,
			top = LUI.MenuTemplate.ListTop,
			left = S1MenuDims.menu_right - S1MenuDims.menu_left + 8,
			height = 65,
			width = 350
		}
	else
		f1_local5 = {
			leftAnchor = true,
			height = 65,
			width = 350
		}
	end
	local self = LUI.UIElement.new( f1_local5 )
	self.id = "gamemode_Id"
	local f1_local7 = LUI.UIText.new()
	f1_local7.id = "gamemode_title_Id"
	f1_local7:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		top = 0,
		left = 0,
		height = CoD.TextSettings.TitleFontMedium.Height,
		width = 256,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Left
	} )
	f1_local7:animateToState( "default", 0 )
	f1_local7:setText( f1_local1 )
	f1_local7:setTextStyle( CoD.TextStyle.Shadowed )
	local f1_local8 = LUI.UIText.new()
	f1_local8.id = "gamemode_desc_Id"
	f1_local8:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		top = CoD.TextSettings.TitleFontMedium.Height,
		left = 0,
		height = CoD.TextSettings.TitleFontSmall.Height,
		width = 350,
		font = CoD.TextSettings.TitleFontSmall.Font,
		alignment = LUI.Alignment.Left,
		red = Colors.primary_text_color.r,
		green = Colors.primary_text_color.g,
		blue = Colors.primary_text_color.b
	} )
	f1_local8:animateToState( "default", 0 )
	f1_local8:setText( f1_local2 )
	f1_local8:setTextStyle( CoD.TextStyle.Shadowed )
	self:addElement( f1_local7 )
	self:addElement( f1_local8 )
	return self
end

function inGameMinimap()
	local f2_local0 = Engine.ToUpperCase( Lobby.GetMapName() )
	local f2_local1 = RegisterMaterial( "hud_minimap_border" )
	local f2_local2 = GenericMenuDims.menu_bottom_tall - GenericMenuDims.menu_top - CoD.TextSettings.TitleFontMedium.Height
	if Engine.IsZombiesMode() and GameX.IsSplitscreen() then
		f2_local2 = f2_local2 + 30
	end
	local f2_local3 = f2_local2
	local f2_local4 = {}
	f2_local4 = GameX.GetSafeZoneSize()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		rightAnchor = true,
		right = f2_local4[3],
		height = f2_local2,
		width = f2_local3
	} )
	self.id = "map_Id"
	local f2_local6 = LUI.UIText.new()
	f2_local6.id = "map_title_Id"
	f2_local6:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		top = 0,
		left = 0,
		height = CoD.TextSettings.TitleFontMedium.Height,
		width = 256,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Left
	} )
	f2_local6:animateToState( "default", 0 )
	f2_local6:setText( f2_local0 )
	f2_local6:setTextStyle( CoD.TextStyle.Shadowed )
	LUI.MenuBuilder.BuildAddChild( self, {
		type = "UIMinimap",
		id = "map_mini_id",
		properties = {
			compassType = CoD.CompassType.Full
		},
		states = {
			default = {
				topAnchor = true,
				leftAnchor = true,
				top = CoD.TextSettings.TitleFontMedium.Height + 5,
				left = 0,
				height = f2_local2,
				width = f2_local3,
				alpha = Engine.IsZombiesMode() and 1 or 0.5
			},
			inactive = {
				alpha = 0
			}
		}
	} )
	if not Engine.IsZombiesMode() then
		LUI.MenuBuilder.BuildAddChild( self, {
			type = "UIMinimapIcons",
			id = "map_mini_icons_id",
			properties = {
				compassType = CoD.CompassType.Full
			},
			states = {
				default = {
					topAnchor = true,
					leftAnchor = true,
					top = CoD.TextSettings.TitleFontMedium.Height + 5,
					left = 0,
					height = f2_local2,
					width = f2_local3,
					alpha = 1
				},
				inactive = {
					alpha = 0
				}
			}
		} )
		local f2_local7 = LUI.MenuBuilder.BuildRegisteredType( "perspectiveBlur" )
		f2_local7:registerAnimationState( "default", {
			topAnchor = true,
			leftAnchor = true,
			top = CoD.TextSettings.TitleFontMedium.Height + 5,
			left = 0,
			height = f2_local2,
			width = f2_local3,
			alpha = 1
		} )
		f2_local7:registerAnimationState( "inactive", {
			alpha = 0
		} )
		f2_local7:animateToState( "default", 0 )
		self:addElement( f2_local7 )
	end
	self:addElement( f2_local6 )
	return self
end

LUI.inGameBase.new = function ( f3_arg0, f3_arg1 )
	local f3_local0 = LUI.MenuTemplate.new( f3_arg0, f3_arg1 )
	f3_local0:setClass( LUI.inGameBase )
	if not Engine.IsZombiesMode() then
		f3_local0:addElement( inGameModeDisplay() )
	end
	if not GameX.IsHardcoreMode() and not Game.IsEmpJammed() and Game.GetOmnvar( "ui_hud_static" ) == 0 and not Game.GetOmnvar( "ui_hud_emp_artifact" ) and not Game.InKillCam() then
		f3_local0:addElement( inGameMinimap() )
	end
	if not f3_arg1 or not f3_arg1.disableBack then
		f3_local0:AddBackButton()
	end
	return f3_local0
end

LockTable( _M )
