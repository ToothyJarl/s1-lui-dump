local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
f0_local0 = nil
function new()
	local f1_local0 = {}
	setmetatable( f1_local0, {
		__index = _M
	} )
	return f1_local0
end

function setupRoot( f2_arg0, f2_arg1 )
	f2_arg1:registerEventHandler( "init_hud", hudRootEventHandler( initHud ) )
	f2_arg1:registerEventHandler( "close_hud", closeHudHandler )
	f2_arg1:registerOmnvarHandler( "ui_use_mlg_hud", resetHud )
	if Engine.IsZombiesMode() == true and Engine.GetDvarString( "ui_mapname" ) == "mp_zombie_h2o" then
		f2_arg1:registerOmnvarHandler( "ui_zm_ee_bool", function ( f3_arg0, f3_arg1 )
			if f3_arg1.value == true then
				resetHud( f3_arg0, f3_arg1 )
			end
		end )
		f2_arg1:registerEventHandler( "update_film_grain_visibility", hudRootEventHandler( handleHardModeOverlay ) )
	end
	f2_arg1:registerOmnvarHandler( "ui_round_end", hudRootEventHandler( updateRoundEnd ) )
	f2_arg1:registerEventHandler( "intermission_began", hudRootEventHandler( beginIntermission ) )
	f2_arg1:registerEventHandler( "show_host_migration", showHostMigrationHandler )
	f2_arg1:registerEventHandler( "add_hudelement_gsc", addHudElementHandlerGsc )
	f2_arg1:registerEventHandler( "remove_hudelement_gsc", removeHudElementHandlerGsc )
end

function hudRootEventHandler( f4_arg0 )
	return function ( f5_arg0, f5_arg1 )
		f4_arg0( f5_arg0.hudManager, f5_arg1, f5_arg0 )
	end
	
end

function registerHud( f6_arg0 )
	f0_local0 = f6_arg0
end

function openRegisteredHud( f7_arg0 )
	profile.beginuserevent( "hud_create" )
	local f7_local0 = LUI.MenuBuilder.buildMenu( f0_local0 )
	profile.enduserevent( "hud_create" )
	run_gc()
	f7_arg0.hud = f7_local0
	f7_arg0.hudContainer.hud = f7_local0
	f7_arg0.hudContainer:addElement( f7_local0 )
	f7_local0:processEvent( {
		name = "menu_create",
		dispatchChildren = true
	} )
end

function closeRegisteredHud( f8_arg0 )
	if f8_arg0.hudContainer then
		f8_arg0.hudContainer:removeElement( f8_arg0.hudContainer.hud )
		f8_arg0.hudContainer.hud:close()
		f8_arg0.hudContainer.hud = nil
	elseif f8_arg0.hud then
		f8_arg0.hud:close()
	end
	f8_arg0.hud = nil
end

function initHud( f9_arg0, f9_arg1, f9_arg2 )
	if not f0_local0 then
		return 
	end
	local f9_local0 = Engine.GetDvarBool( "virtualLobbyActive" )
	if not f9_arg0.hudContainer then
		f9_arg0.hudContainer = LUI.UIElement.new( {
			left = 0,
			right = 0,
			top = 0,
			bottom = 0,
			leftAnchor = true,
			rightAnchor = true,
			topAnchor = true,
			bottomAnchor = true
		} )
		f9_arg0.hudContainer.id = "hudContainer"
		local f9_local1 = function ()
			
		end
		
		f9_arg0.hudContainer:registerEventHandler( "mousemove", f9_local1 )
		f9_arg0.hudContainer:registerEventHandler( "mousedown", f9_local1 )
		f9_arg0.hudContainer:registerEventHandler( "mouseup", f9_local1 )
		f9_arg0.hudContainer:registerEventHandler( "gamepad_sticks", f9_local1 )
		f9_arg0.hudContainer:setPriority( LUI.UIRoot.childPriorities.hudContainer )
		f9_arg2:addElement( f9_arg0.hudContainer )
		if not f9_arg2.m_hudElemLayer then
			local f9_local2 = LUI.UIElement.new( {
				left = 0,
				right = 0,
				top = 0,
				bottom = 0,
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = true
			} )
			f9_local2:setHudElemLayer()
			f9_local2:setPriority( LUI.UIRoot.childPriorities.hudElems )
			f9_arg2:addElement( f9_local2 )
			f9_arg2.m_hudElemLayer = f9_local2
		end
	end
	if not GameX.GetScreenWidth() then
		LUI.UIRoot.ProcessEvent( f9_arg2, {
			name = "init_hud"
		} )
		return 
	elseif not f9_arg0.hud then
		openRegisteredHud( f9_arg0 )
	end
	if f9_local0 then
		return 
	elseif not Engine.HasSnapshot() then
		LUI.UIRoot.ProcessEvent( f9_arg2, {
			name = "init_hud"
		} )
		return 
	end
	local f9_local2 = Engine.IsMultiplayer()
	if f9_local2 then
		f9_local2 = MLG.IsMLGSpectator()
	end
	if f9_local2 and not f9_arg0.MLGHud then
		f9_arg0.MLGHud = LUI.mp_hud.MLGHud.MLGHud( f9_arg0.hudContainer )
		f9_arg0.MLGHud:setPriority( LUI.UIRoot.childPriorities.MLGHud )
		f9_arg2:addElement( f9_arg0.MLGHud )
		f9_arg0.MLGHud:processEvent( {
			name = "menu_create",
			dispatchChildren = true
		} )
	end
end

function closeHudHandler( f11_arg0, f11_arg1 )
	local f11_local0 = f11_arg0.hudManager
	if f11_local0 then
		f11_local0:closeHud( f11_arg1, f11_arg0 )
		f11_local0:endIntermission( f11_arg1, f11_arg0 )
	end
end

function closeHud( f12_arg0, f12_arg1, f12_arg2 )
	if f12_arg0.hudContainer then
		f12_arg0.hudContainer:close()
		f12_arg0.hudContainer = nil
	end
	if f12_arg0.hud then
		closeRegisteredHud( f12_arg0 )
	end
	if f12_arg0.MLGHud then
		f12_arg0.MLGHud:close()
		f12_arg0.MLGHud = nil
	end
	if f12_arg0.zombiesFilmGrain then
		f12_arg0.zombiesFilmGrain:close()
		f12_arg0.zombiesFilmGrain = nil
	end
end

function resetHud( f13_arg0, f13_arg1 )
	f13_arg0:processEvent( {
		name = "close_hud",
		immediate = true
	} )
	f13_arg0:processEvent( {
		name = "init_hud",
		immediate = true
	} )
end

function getHud( f14_arg0 )
	return f14_arg0.hud
end

function updateRoundEnd( f15_arg0, f15_arg1, f15_arg2 )
	if f15_arg1.value > 0 then
		openRoundEndScreen( f15_arg0, f15_arg1, f15_arg2 )
	else
		closeRoundEndScreen( f15_arg0, f15_arg1, f15_arg2 )
	end
end

function openRoundEndScreen( f16_arg0, f16_arg1, f16_arg2 )
	if not f16_arg0.roundEndScreen then
		LUI.FlowManager.RequestCloseAllMenus()
		f16_arg0.roundEndScreen = LUI.MenuBuilder.BuildAddChild( f16_arg2, {
			type = Engine.IsZombiesMode() and "zombiesRoundEnd" or "roundEnd"
		} )
		f16_arg0.roundEndScreen:setPriority( LUI.UIRoot.childPriorities.roundEndHud )
	end
end

function closeRoundEndScreen( f17_arg0, f17_arg1, f17_arg2 )
	if f17_arg0.roundEndScreen then
		f17_arg0.roundEndScreen:processEvent( {
			name = "menu_close"
		} )
		f17_arg0.roundEndScreen:close()
		f17_arg0.roundEndScreen = nil
	end
end

function beginIntermission( f18_arg0, f18_arg1, f18_arg2 )
	f18_arg0:closeHud( f18_arg1, f18_arg2 )
	f18_arg0:closeRoundEndScreen( f18_arg1, f18_arg2 )
	if Engine.GetDvarBool( "squad_match" ) then
		Squad.PostMatch( Engine.GetClientMatchData( "alliesScore" ), Engine.GetClientMatchData( "axisScore" ), Engine.GetClientMatchData( "alliesKills" ), Engine.GetClientMatchData( "alliesDeaths" ), false )
	end
	if not f18_arg0.finalScoresScreen then
		f18_arg0.finalScoresScreen = LUI.MenuBuilder.BuildRegisteredType( "scoreboard", {
			final = true
		} )
		f18_arg2:addElement( f18_arg0.finalScoresScreen )
		if Engine.IsZombiesMode() then
			f18_arg0.zombiesHudStatic = LUI.MenuBuilder.BuildRegisteredType( "zombiesHudStaticOverlay", {} )
			f18_arg0.zombiesHudVignette = LUI.MenuBuilder.BuildRegisteredType( "zombiesHUDVignette", {} )
			f18_arg2:addElement( f18_arg0.zombiesHudStatic )
			f18_arg2:addElement( f18_arg0.zombiesHudVignette )
		end
	end
end

function endIntermission( f19_arg0, f19_arg1, f19_arg2 )
	if f19_arg0.finalScoresScreen then
		f19_arg0.finalScoresScreen:close()
		f19_arg0.finalScoresScreen = nil
	end
	if Engine.IsZombiesMode() then
		if f19_arg0.zombiesHudStatic then
			f19_arg0.zombiesHudStatic:close()
			f19_arg0.zombiesHudStatic = nil
		end
		if f19_arg0.zombiesHudVignette then
			f19_arg0.zombiesHudVignette:close()
			f19_arg0.zombiesHudVignette = nil
		end
	end
end

function showHostMigrationHandler( f20_arg0, f20_arg1 )
	LUI.FlowManager.RequestAddMenu( nil, "host_migration_main" )
	f20_arg0:processEvent( {
		name = "show_host_migration_triggered"
	} )
end

function handleHardModeOverlay( f21_arg0, f21_arg1, f21_arg2 )
	if Game.GetOmnvar( "ui_zm_hard_mode" ) == true then
		if f21_arg0.zombiesFilmGrain == nil then
			f21_arg0.zombiesFilmGrain = LUI.MenuBuilder.BuildRegisteredType( "zombiesFilmGrainOverlay", {} )
			f21_arg2:addElement( f21_arg0.zombiesFilmGrain )
		end
	elseif f21_arg0.zombiesFilmGrain then
		f21_arg0.zombiesFilmGrain:close()
		f21_arg0.zombiesFilmGrain = nil
	end
end

function registerHudElement( f22_arg0 )
	assert( "HudManager.registerHudElement has been deprecated. Remove this call and follow examples in OverlayHud.lua to add a new hud element" )
end

function addHudElementHandlerGsc( f23_arg0, f23_arg1 )
	assert( "add_hudelement_gsc has been deprecated.  Use SetOmnvar and follow examples in OverlayHud.lua to add new hud elements" )
end

function removeHudElementHandlerGsc( f24_arg0, f24_arg1 )
	assert( "remove_hudelement_gsc has been deprecated.  Use SetOmnvar and follow examples in OverlayHud.lua to add new hud elements" )
end

LockTable( _M )
