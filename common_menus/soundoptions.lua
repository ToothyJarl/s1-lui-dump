local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.SoundOptions = InheritFrom( LUI.MenuTemplate )
function ProfileMenuOption( f1_arg0, f1_arg1, f1_arg2, f1_arg3, f1_arg4 )
	Engine.SetDvarFloat( f1_arg4, math.min( f1_arg2, math.max( f1_arg1, Engine.GetDvarFloat( f1_arg4 ) + f1_arg3 ) ) )
end

function MusicToggle( f2_arg0 )
	if Engine.GetDvarBool( "snd_musicDisabled" ) then
		Engine.SetDvarBool( "snd_musicDisabled", false )
	else
		Engine.SetDvarBool( "snd_musicDisabled", true )
	end
end

function GetMusicText( f3_arg0 )
	if Engine.GetDvarBool( "snd_musicDisabled" ) then
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	else
		return Engine.Localize( "@LUA_MENU_ENABLED" )
	end
end

function AnnouncerToggle( f4_arg0 )
	if Engine.GetDvarBool( "snd_announcerDisabled" ) then
		Engine.SetDvarBool( "snd_announcerDisabled", false )
	else
		Engine.SetDvarBool( "snd_announcerDisabled", true )
	end
end

function GetAnnouncerText( f5_arg0 )
	if Engine.GetDvarBool( "snd_announcerDisabled" ) then
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	else
		return Engine.Localize( "@LUA_MENU_ENABLED" )
	end
end

function BattleChatterToggle( f6_arg0 )
	if Engine.GetDvarBool( "snd_battleChatterDisabled" ) then
		Engine.SetDvarBool( "snd_battleChatterDisabled", false )
	else
		Engine.SetDvarBool( "snd_battleChatterDisabled", true )
	end
end

function GetBattleChatterText( f7_arg0 )
	if Engine.GetDvarBool( "snd_battleChatterDisabled" ) then
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	else
		return Engine.Localize( "@LUA_MENU_ENABLED" )
	end
end

function HitSoundToggle( f8_arg0 )
	if Engine.GetDvarBool( "snd_hitsoundDisabled" ) then
		Engine.SetDvarBool( "snd_hitsoundDisabled", false )
	else
		Engine.SetDvarBool( "snd_hitsoundDisabled", true )
	end
end

function GetHitSoundText( f9_arg0 )
	if Engine.GetDvarBool( "snd_hitSoundDisabled" ) then
		return Engine.Localize( "@LUA_MENU_DISABLED" )
	else
		return Engine.Localize( "@LUA_MENU_ENABLED" )
	end
end

function HelpAction( f10_arg0, f10_arg1 )
	Engine.Help()
end

function GetVolume()
	return (Engine.GetDvarFloat( "profileMenuOption_volume" ) - SliderBounds.Volume.Min) / (SliderBounds.Volume.Max - SliderBounds.Volume.Min)
end

function VolumeLess( f12_arg0 )
	ProfileMenuOption( f12_arg0, SliderBounds.Volume.Min, SliderBounds.Volume.Max, -SliderBounds.Volume.Step, "profileMenuOption_volume" )
end

function VolumeMore( f13_arg0 )
	ProfileMenuOption( f13_arg0, SliderBounds.Volume.Min, SliderBounds.Volume.Max, SliderBounds.Volume.Step, "profileMenuOption_volume" )
end

LUI.SoundOptions.WrapFuncWithController = function ( f14_arg0, f14_arg1 )
	if f14_arg1 ~= nil and type( f14_arg1 ) == "function" then
		return function ()
			return f14_arg1( f14_arg0.controller, f14_arg0 )
		end
		
	else
		return f14_arg1
	end
end

LUI.SoundOptions.AddButtonVariant = function ( f16_arg0, f16_arg1, f16_arg2, f16_arg3, f16_arg4, f16_arg5, f16_arg6, f16_arg7, f16_arg8, f16_arg9 )
	local f16_local0 = nil
	if type( f16_arg7 ) == "function" then
		f16_local0 = f16_arg7
	elseif type( f16_arg7 ) == "string" then
		f16_local0 = function ( f17_arg0, f17_arg1 )
			LUI.FlowManager.RequestAddMenu( f17_arg0, f16_arg7, true, f17_arg1.controller, false )
		end
		
	end
	local f16_local1 = {
		variant = f16_arg1,
		button_text = Engine.Localize( f16_arg2 ),
		desc_text = Engine.Localize( f16_arg3 ),
		button_display_func = f16_arg0:WrapFuncWithController( f16_arg4 ),
		button_left_func = f16_arg0:WrapFuncWithController( f16_arg5 ),
		button_right_func = f16_arg0:WrapFuncWithController( f16_arg6 ),
		button_action_func = f16_local0,
		button_over_func = f16_arg8,
		button_up_func = f16_arg9
	}
	if Engine.IsCurrentGen() and Engine.IsMultiplayer() then
		f16_local1.height = 32
	end
	local f16_local2 = LUI.MenuBuilder.BuildAddChild( f16_arg0.list, {
		type = "UIGenericButton",
		id = f16_arg0.type .. "_button_" .. f16_arg0.list.buttonCount,
		properties = f16_local1
	} )
	f16_arg0.list.buttonCount = f16_arg0.list.buttonCount + 1
	return f16_local2
end

function ShowOptionsBackground()
	if Engine.IsMultiplayer() and Engine.InFrontend() then
		if Lobby.virtualLobbyStarted or Engine.GetDvarBool( "virtualLobbyActive" ) then
			PersistentBackground.Set( PersistentBackground.Variants.OptionsBackground )
			PersistentBackground.Show( PersistentBackground.Duration )
		elseif PersistentBackground.UseCoopBkg then
			PersistentBackground.PushStackedBackground( CoD.CoopBackground.SoundOptions )
		else
			PersistentBackground.ChangeBackground( CoD.Background.DefaultOptionsStatic, CoD.Background.DefaultOptions )
		end
	end
end

function HideOptionsBackground()
	if Engine.InFrontend() then
		if PersistentBackground.IsCurrent( PersistentBackground.Variants.MPBackground ) then
			PersistentBackground.ChangeBackground( CoD.Background.DefaultStatic, CoD.Background.Default )
		elseif PersistentBackground.IsCurrent( PersistentBackground.Variants.CoopBackground ) then
			PersistentBackground.PopStackedBackground()
		end
	end
end

LUI.SoundOptions.new = function ( f20_arg0, f20_arg1 )
	local f20_local0 = LUI.MenuTemplate.new( f20_arg0, {
		menu_title = "@LUA_MENU_SOUND_OPTIONS_UPPER_CASE",
		menu_width = GenericMenuDims.menu_right_wide - GenericMenuDims.menu_left,
		menu_height = 548,
		menu_top_indent = Engine.InFrontend() and -19 or 0,
		scrollInSplitScreen = true
	} )
	f20_local0:setClass( LUI.SoundOptions )
	f20_local0.controller = f20_arg1.exclusiveControlController
	Engine.MenuDvarsSetup( f20_arg1.exclusiveController )
	f20_local0:AddButtonVariant( GenericButtonSettings.Variants.Slider, "@MENU_VOLUME", "@PLATFORM_OPTIONS_GAME_VOLUME_DESC", GetVolume, VolumeLess, VolumeMore )
	if Engine.IsMultiplayer() then
		f20_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_MUSIC", "@LUA_MENU_MUSIC_DESC", GetMusicText, MusicToggle, MusicToggle )
		if not Engine.IsZombiesMode() then
			f20_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_ANNOUNCER", "@LUA_MENU_ANNOUNCER_DESC", GetAnnouncerText, AnnouncerToggle, AnnouncerToggle )
			f20_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_BATTLECHATTER", "@LUA_MENU_BATTLECHATTER_DESC", GetBattleChatterText, BattleChatterToggle, BattleChatterToggle )
		end
	end
	f20_local0:AddButtonVariant( GenericButtonSettings.Variants.Select, "@LUA_MENU_HITSOUND", "@LUA_MENU_HITSOUND_DESC", GetHitSoundText, HitSoundToggle, HitSoundToggle )
	if Engine.IsXB3() then
		f20_local0:AddHelpButton()
	end
	f20_local0:AddMenuDescription( 1, nil, 7 )
	if Engine.InFrontend() and not Engine.IsMultiplayer() then
		PersistentBackground.ProcessEvent( {
			name = "update_sp_persistent_background",
			newImage = RegisterMaterial( CoD.Background.SPOptionsStatic ),
			newVideo = CoD.Background.SPOptions
		} )
	end
	if GameX.IsSplitscreen() then
		GameX.SetOptionState( true )
	end
	f20_local0:AddBackButton( function ( f21_arg0, f21_arg1 )
		Engine.ExecNow( "profile_menuDvarsFinish", f21_arg1.controller )
		if Engine.IsProfileSignedIn( f21_arg1.controller ) then
			Engine.Exec( "updategamerprofile" )
		end
		HideOptionsBackground()
		LUI.FlowManager.RequestLeaveMenu( f21_arg0 )
	end )
	ShowOptionsBackground()
	return f20_local0
end

function OnSoundOptionsPop()
	if GameX.IsSplitscreen() then
		GameX.SetOptionState( false )
	end
end

LUI.MenuBuilder.registerType( "sound_options", LUI.SoundOptions.new )
LUI.FlowManager.RegisterStackPopBehaviour( "sound_options", OnSoundOptionsPop )
if Engine.InFrontend() and Engine.IsMultiplayer() then
	VLobby.InitMenuMode( "sound_options", VirtualLobbyModes.LUI_MODE_OBSCURED )
end
LockTable( _M )
