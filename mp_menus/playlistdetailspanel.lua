local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.PlaylistDetailsPanel = InheritFrom( LUI.UIBackgroundPanel )
function BuildTextfield( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4 )
	local f1_local0 = 10
	local f1_local1 = CoD.CreateState( f1_local0, f1_arg1, -f1_local0, f1_arg1 + f1_arg3.Height, CoD.AnchorTypes.TopLeftRight )
	f1_local1.font = f1_arg3.Font
	f1_local1.color = f1_arg4
	f1_local1.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
	local self = LUI.UIText.new( f1_local1 )
	f1_arg0:addElement( self )
	f1_arg0[f1_arg2] = self
end

function GetPlaylistData( f2_arg0, f2_arg1 )
	local f2_local0 = {}
	f2_local0.isMissingPack, f2_local0.missingPackName, f2_local0.playerNameWithoutPack = Playlist.GetPartyMissingMapPacks( f2_arg0, f2_arg1 )
	f2_local0.image = Playlist.GetItemImage( f2_arg0, f2_arg1 )
	f2_local0.desc = Playlist.GetItemDesc( f2_arg0, f2_arg1 )
	if f2_arg0 == 0 then
		f2_local0.playersCount = Playlist.GetActivePlayersCountForCategory( f2_arg1 + 1 )
	else
		f2_local0.playersCount = Playlist.GetActivePlayersCount( f2_arg0, f2_arg1 )
	end
	f2_local0.minPlayers, f2_local0.maxPlayers = Playlist.GetPlayerLimits( f2_arg0, f2_arg1 )
	f2_local0.minPartySize, f2_local0.maxPartySize = Playlist.GetPartyLimits( f2_arg0, f2_arg1 )
	return f2_local0
end

LUI.PlaylistDetailsPanel.new = function ( f3_arg0, f3_arg1 )
	local f3_local0 = CoD.DesignGridHelper( 9, 1 )
	local f3_local1 = LUI.MenuTemplate.ListTop
	local f3_local2 = CoD.DesignGridHelper( 8 )
	local f3_local3 = 460
	local self = LUI.UIBackgroundPanel.new( CoD.CreateState( f3_local0, f3_local1, f3_local0 + f3_local2, f3_local1 + f3_local3, CoD.AnchorTypes.TopLeft ) )
	self:setClass( LUI.PlaylistDetailsPanel )
	self:registerEventHandler( "update_playlist_panel", function ( element, event )
		if event.category and event.index then
			LUI.PlaylistDetailsPanel.Update( element, GetPlaylistData( event.category, event.index ) )
		elseif event.panelData then
			LUI.PlaylistDetailsPanel.Update( element, event.panelData )
		end
	end )
	local f3_local5 = 200
	local f3_local6 = f3_local5 / 2
	
	local image = LUI.UIImage.new( CoD.CreateState( -f3_local6, 20, f3_local6, 20 + f3_local5, CoD.AnchorTypes.Top ) )
	self:addElement( image )
	self.image = image
	
	image:hide()
	BuildTextfield( self, 220, "playlistDesc", CoD.TextSettings.BodyFont18 )
	local f3_local8 = CoD.TextSettings.BodyFont18
	local f3_local9 = f3_local8.Height
	local f3_local10 = nil
	if Engine.IsZombiesMode() then
		f3_local10 = CoD.TextSettings.TitleFontTiny
	end
	local f3_local11 = {
		{
			name = "dlcMissing",
			lines = 3,
			color = Colors.s1.overload_red,
			font = f3_local10
		},
		{
			name = "players",
			lines = 1
		},
		{
			name = "party",
			lines = 1
		}
	}
	if Engine.GetDvarInt( "showPlaylistTotalPlayers" ) > 0 then
		table.insert( f3_local11, {
			name = "playersInPlaylist",
			lines = 1
		} )
		table.insert( f3_local11, {
			name = "playersOnline",
			lines = 1
		} )
	end
	if Engine.GetCurrentLanguage() == 16 then
		f3_local9 = f3_local8.Height * 3 / 4
	end
	local f3_local12 = 0
	for f3_local16, f3_local17 in pairs( f3_local11 ) do
		f3_local12 = f3_local12 + (f3_local17.lines or 1)
	end
	f3_local13 = 1
	for f3_local14 = 1, #f3_local11, 1 do
		if f3_local11[f3_local14].name and f3_local11[f3_local14].name ~= "" then
			local f3_local18 = f3_local8
			if f3_local11[f3_local14].font ~= nil then
				f3_local18 = f3_local11[f3_local14].font
			end
			BuildTextfield( self, f3_local3 - 10 - (f3_local12 - f3_local13 + 1) * f3_local9, f3_local11[f3_local14].name, f3_local18, f3_local11[f3_local14].color )
			f3_local13 = f3_local13 + (f3_local11[f3_local14].lines or 1)
		end
	end
	return self
end

LUI.PlaylistDetailsPanel.Update = function ( f5_arg0, f5_arg1 )
	if f5_arg1.image then
		f5_arg0.image:setImage( RegisterMaterial( f5_arg1.image ) )
		f5_arg0.image:show()
	else
		f5_arg0.image:hide()
	end
	f5_arg0.playlistDesc:setText( f5_arg1.desc or "" )
	if f5_arg1.isMissingPack then
		f5_arg0.dlcMissing:setText( Engine.Localize( "@DLC_PLAYER_DOESNT_HAVE_MAP_PACK", f5_arg1.playerNameWithoutPack, f5_arg1.missingPackName ) )
	else
		f5_arg0.dlcMissing:setText( "" )
	end
	if Engine.GetDvarInt( "showPlaylistTotalPlayers" ) > 0 then
		local f5_local0 = ""
		if f5_arg1.playersCount then
			f5_local0 = Engine.Localize( "@LUA_MENU_PLAYERS_IN_PLAYLIST", f5_arg1.playersCount )
		end
		f5_arg0.playersInPlaylist:setText( f5_local0 )
		f5_arg0.playersOnline:setText( Engine.Localize( "@LUA_MENU_PLAYERS_ONLINE", Playlist.GetTotalActivePlayersCount() ) )
	end
	local f5_local0 = nil
	if f5_arg1.minPlayers and f5_arg1.minPlayers > 0 and f5_arg1.maxPlayers and f5_arg1.maxPlayers > 0 then
		f5_local0 = Engine.Localize( "@LUA_MENU_PLAYERS_LIMITS_PLAYLIST", f5_arg1.minPlayers, f5_arg1.maxPlayers )
	else
		f5_local0 = ""
	end
	f5_arg0.players:setText( f5_local0 )
	if f5_arg1.minPartySize and f5_arg1.minPartySize > 0 and f5_arg1.maxPartySize and f5_arg1.maxPartySize > 0 then
		f5_local0 = Engine.Localize( "@LUA_MENU_PARTY_LIMITS_PLAYLIST", f5_arg1.minPartySize, f5_arg1.maxPartySize )
	else
		f5_local0 = ""
	end
	f5_arg0.party:setText( f5_local0 )
end

LUI.MenuBuilder.registerType( "PlaylistDetailsPanel", LUI.PlaylistDetailsPanel.new )
LockTable( _M )
