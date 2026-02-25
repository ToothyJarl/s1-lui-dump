local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyMap = InheritFrom( LUI.UIElement )
LUI.MPLobbyMap.TitleHeight = GenericButtonSettings.Styles.FlatButton.height
LUI.MPLobbyMap.Width = CoD.DesignGridHelper( 6, 1 )
LUI.MPLobbyMap.Height = LUI.MPLobbyMap.TitleHeight + 3 * GenericButtonSettings.Styles.FlatButton.height
LUI.MPLobbyMap.SetMapImage = function ( f1_arg0, f1_arg1 )
	if f1_arg0.image.materialName ~= f1_arg1 then
		local f1_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
		f1_local0.material = RegisterMaterial( f1_arg1 )
		f1_arg0.image:registerAnimationState( "default", f1_local0 )
		f1_arg0.image:animateToState( "default" )
		f1_arg0.image.materialName = f1_arg1
	end
end

LUI.MPLobbyMap.Refresh = function ( f2_arg0, f2_arg1 )
	if Engine.IsSurvivalMode() and IsPrivateMatch() and Lobby.IsGameHost() then
		Survival.UpdateMapName()
	end
	f2_arg0.title:setText( Engine.Localize( "@LUA_MENU_MAP_AND_GAME_MODE", Engine.MarkLocalized( Lobby.GetMapName() ), Engine.MarkLocalized( Lobby.GameTypeNameAbbreviated() ) ) )
	f2_arg0:SetMapImage( Lobby.GetMapImage() )
end

LUI.MPLobbyMap.new = function ( menu, controller )
	local self = LUI.UIElement.new( menu or CoD.CreateState( 0, 0, LUI.MPLobbyMap.Width, LUI.MPLobbyMap.Height, CoD.AnchorTypes.TopLeft ) )
	self:setClass( LUI.MPLobbyMap )
	self.id = "lobby_map_container"
	self.image = LUI.UIImage.new()
	self:addElement( self.image )
	local f3_local1 = controller
	if f3_local1 == nil then
		f3_local1 = CoD.CreateState( 0, 0, 0, LUI.MPLobbyMap.TitleHeight, CoD.AnchorTypes.TopLeftRight )
	end
	f3_local1.material = RegisterMaterial( "black" )
	f3_local1.alpha = 0.5
	self.darken = LUI.UIImage.new( f3_local1 )
	self:addElement( self.darken )
	local f3_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f3_local2.borderThickness = 1
	f3_local2.alpha = 0.35
	self.border = LUI.UIBorder.new( f3_local2 )
	self:addElement( self.border )
	local f3_local3 = CoD.TextSettings.TitleFontSmall
	local f3_local4 = (GenericButtonSettings.Styles.FlatButton.height - f3_local3.Height) / 2 + GenericButtonSettings.Styles.FlatButton.y_offset
	local f3_local5 = CoD.CreateState( 10, f3_local4, 0, f3_local3.Height + f3_local4, CoD.AnchorTypes.TopLeftRight )
	f3_local5.font = f3_local3.Font
	f3_local5.color = Colors.white
	f3_local5.alignment = LUI.HorizontalAlignment.Left
	self.title = LUI.UIText.new( f3_local5 )
	self:addElement( self.title )
	local f3_local6 = CoD.CreateState( 0, GenericButtonSettings.Styles.FlatButton.height, 0, GenericButtonSettings.Styles.FlatButton.height + 1, CoD.AnchorTypes.TopLeftRight )
	f3_local6.color = Colors.white
	f3_local6.alpha = 0.35
	self.divider = LUI.UIImage.new( f3_local6 )
	self:addElement( self.divider )
	local f3_local7 = LUI.UITimer.new( 200, "refresh" )
	f3_local7.id = "MPLobbyMap_refresh_timer"
	self:registerEventHandler( "refresh", LUI.MPLobbyMap.Refresh )
	self:addElement( f3_local7 )
	return self
end

LockTable( _M )
