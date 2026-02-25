PersistentBackground = {
	BgPriority = -1000,
	Bg2Priority = -1001
}
local f0_local0 = PersistentBackground
local f0_local1 = Engine.IsSurvivalMode()
if not f0_local1 then
	f0_local1 = Engine.IsZombiesMode()
end
f0_local0.UseCoopBkg = f0_local1
PersistentBackground.VideoList = nil
PersistentBackground.VideoListIndex = nil
PersistentBackground.VideoListTimer = nil
PersistentBackground.StackFunc = function ( f1_arg0, f1_arg1, f1_arg2 )
	return function ()
		if not PersistentBackground.UseCoopBkg then
			if f1_arg0 then
				PersistentBackground.Set( f1_arg0 )
				local f2_local0 = PersistentBackground.Show
				local f2_local1 = f1_arg1
				if not f2_local1 then
					f2_local1 = PersistentBackground.Duration
				end
				f2_local0( f2_local1 )
			else
				local f2_local0 = PersistentBackground.Hide
				local f2_local1 = f1_arg1
				if not f2_local1 then
					f2_local1 = PersistentBackground.Duration
				end
				f2_local0( f2_local1 )
			end
			if f1_arg2 and type( f1_arg2 ) == "function" then
				f1_arg2()
			end
		end
	end
	
end

PersistentBackground.Set = function ( f3_arg0 )
	if f3_arg0 == PersistentBackground.current then
		return 
	end
	local f3_local0 = Engine.GetLuiRoot()
	if not f3_local0.background then
		local self = LUI.UIElement.new()
		self.id = "persistent_bg_container"
		self:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0,
			alpha = 1
		} )
		self:registerAnimationState( "hidden", {
			alpha = 0
		} )
		self:animateToState( "default" )
		self:setupLetterboxElement()
		if Engine.IsMultiplayer() and not Engine.InFrontend() then
			self:registerEventHandler( "empty_menu_stack", PersistentBackground.StackFunc( nil ) )
		end
		f3_local0.background = self
		f3_local0.background:setPriority( PersistentBackground.BgPriority )
		f3_local0:addElement( self )
	end
	if f3_arg0 then
		local self, f3_local2 = f3_arg0()
		f3_local0.background:closeChildren()
		f3_local0.background:addElement( self )
		f3_local0.background:processEvent( {
			name = "menu_create",
			dispatchChildren = true
		} )
		if f3_local2 then
			if not f3_local0.background2 then
				local f3_local3 = LUI.UIElement.new()
				f3_local3.id = "persistent_bg2_container"
				f3_local3:registerAnimationState( "default", {
					topAnchor = true,
					bottomAnchor = true,
					leftAnchor = true,
					rightAnchor = true,
					top = 0,
					bottom = 0,
					left = 0,
					right = 0,
					alpha = 1
				} )
				f3_local3:registerAnimationState( "hidden", {
					alpha = 0
				} )
				f3_local3:animateToState( "hidden" )
				f3_local3:setupLetterboxElement()
				f3_local0.background2 = f3_local3
				f3_local0.background2:setPriority( PersistentBackground.Bg2Priority )
				f3_local0:addElement( f3_local3 )
			end
			f3_local0.background2:closeChildren()
			f3_local0.background2:addElement( f3_local2 )
			f3_local0.background2:processEvent( {
				name = "menu_create",
				dispatchChildren = true
			} )
		end
	end
	PersistentBackground.current = f3_arg0
end

PersistentBackground.IsCurrent = function ( f4_arg0 )
	return f4_arg0 == PersistentBackground.current
end

PersistentBackground.StackedBackground = {}
PersistentBackground.SetupStackedBackground = function ( f5_arg0 )
	local f5_local0 = PersistentBackground.StackedBackground
	local f5_local1 = f5_local0[#f5_local0]
	PersistentBackground.StackedBackground = f5_arg0
	local f5_local2 = #PersistentBackground.StackedBackground
	local f5_local3 = nil
	if f5_local2 > 0 then
		f5_local3 = PersistentBackground.StackedBackground[f5_local2]
		if not PersistentBackground.SameBackground( f5_local1, f5_local3 ) then
			PersistentBackground.ChangeBackground( f5_local3.image, f5_local3.video )
		end
	end
end

PersistentBackground.BackgroundExistsOnTopStack = function ( f6_arg0 )
	local f6_local0 = false
	local f6_local1 = PersistentBackground.StackedBackground
	local f6_local2 = nil
	if #f6_local1 > 0 and f6_local1[#f6_local1] == f6_arg0 then
		f6_local0 = true
	end
	return f6_local0
end

PersistentBackground.SameBackground = function ( f7_arg0, f7_arg1 )
	local f7_local0 = false
	if f7_arg0 ~= nil and f7_arg1 ~= nil and f7_arg0.image == f7_arg1.image and f7_arg0.video == f7_arg1.video then
		f7_local0 = true
	end
	return f7_local0
end

PersistentBackground.PushStackedBackground = function ( f8_arg0 )
	local f8_local0 = f8_arg0.image
	local f8_local1 = f8_arg0.video
	if PersistentBackground.BackgroundExistsOnTopStack( f8_arg0 ) then
		return 
	end
	local f8_local2 = PersistentBackground.StackedBackground
	local f8_local3 = f8_local2[#f8_local2]
	table.insert( PersistentBackground.StackedBackground, f8_arg0 )
	if not PersistentBackground.SameBackground( f8_local3, f8_arg0 ) then
		PersistentBackground.ChangeBackground( f8_local0, f8_local1 )
	end
end

PersistentBackground.PopStackedBackground = function ()
	local f9_local0 = PersistentBackground.StackedBackground
	local f9_local1 = nil
	if #f9_local0 > 0 then
		local f9_local2 = f9_local0[#f9_local0]
		table.remove( f9_local0, #f9_local0 )
		f9_local1 = f9_local0[#f9_local0]
		if not PersistentBackground.SameBackground( f9_local2, f9_local1 ) then
			PersistentBackground.ChangeBackground( f9_local1.image, f9_local1.video )
		end
	end
end

PersistentBackground.ChangeBackground = function ( f10_arg0, f10_arg1 )
	if not PersistentBackground then
		return 
	else
		PersistentBackground.ProcessEvent( {
			name = "update_sp_persistent_background",
			newImage = RegisterMaterial( f10_arg0 ),
			newVideo = f10_arg1
		} )
	end
end

PersistentBackground.ProcessEvent = function ( f11_arg0 )
	local f11_local0 = Engine.GetLuiRoot()
	if f11_local0.background then
		f11_local0.background:processEvent( f11_arg0 )
	end
end

PersistentBackground.Hide = function ( f12_arg0 )
	local f12_local0 = Engine.GetLuiRoot()
	if f12_local0.background then
		f12_local0.background:animateToState( "hidden", f12_arg0 or 0 )
		f12_local0.background:processEvent( {
			name = "hide",
			dispatchChildren = true
		} )
	end
end

PersistentBackground.Show = function ( f13_arg0 )
	local f13_local0 = Engine.GetLuiRoot()
	if f13_local0.background then
		f13_local0.background:animateToState( "default", f13_arg0 or 0 )
		f13_local0.background:processEvent( {
			name = "show",
			dispatchChildren = true
		} )
	else
		DebugPrint( "WARNING: Trying to show menu persistent background but none has been set" )
	end
end

PersistentBackground.Hide2 = function ( f14_arg0, f14_arg1 )
	local f14_local0 = Engine.GetLuiRoot()
	if f14_arg1 and PersistentBackground.Variants.MPBackground ~= PersistentBackground.current then
		PersistentBackground.Show2()
	end
	if f14_local0.background2 then
		f14_local0.background2:animateToState( "hidden", f14_arg0 or 0 )
	end
end

PersistentBackground.Show2 = function ( f15_arg0 )
	local f15_local0 = Engine.GetLuiRoot()
	PersistentBackground.Set( PersistentBackground.Variants.MPBackground )
	if f15_local0.background2 then
		f15_local0.background2:animateToState( "default", f15_arg0 or 0 )
	else
		DebugPrint( "WARNING: Trying to show menu persistent background2 but none has been set" )
	end
end

PersistentBackground.SetDefaultPriorities = function ( f16_arg0, f16_arg1 )
	assert( f16_arg0 and f16_arg1 )
	PersistentBackground.BgPriority = f16_arg0
	PersistentBackground.Bg2Priority = f16_arg1
end

function VideoListUpdate()
	if not Engine.IsVideoFinished() then
		return 
	else
		Engine.StopMenuVideo()
		PersistentBackground.VideoListIndex = PersistentBackground.VideoListIndex - 1
		PlayVideoOrList( PersistentBackground.VideoList )
	end
end

function InitVideoListTimer()
	if PersistentBackground.VideoListTimer == nil then
		local f18_local0 = "bkg_video_list_update"
		local self = LUI.UITimer.new( 300, {
			name = f18_local0
		}, nil, false, false, false, true )
		self.id = "bkg_video_list_timer"
		local f18_local2 = Engine.GetLuiRoot()
		f18_local2:registerEventHandler( f18_local0, VideoListUpdate )
		f18_local2:addElement( self )
		PersistentBackground.VideoListTimer = self
	end
	LUI.UITimer.Enable( PersistentBackground.VideoListTimer )
	LUI.UITimer.Reset( PersistentBackground.VideoListTimer )
end

function ZombiesHackSetListIndexForLobbyMap()
	local f19_local0 = Engine.GetLuiRoot()
	if not f19_local0 then
		return 
	end
	local f19_local1 = LUI.FlowManager.IsInStack( f19_local0.flowManager, "menu_xboxlive_privatelobby" )
	if not f19_local1 then
		f19_local1 = LUI.FlowManager.IsInStack( f19_local0.flowManager, "menu_xboxlive_lobby" )
	end
	if not f19_local1 then
		f19_local1 = LUI.FlowManager.IsInStack( f19_local0.flowManager, "menu_gamesetup_systemlink" )
	end
	if not f19_local1 then
		f19_local1 = LUI.FlowManager.IsInStack( f19_local0.flowManager, "menu_gamesetup_splitscreen" )
	end
	if f19_local1 then
		local f19_local2 = Engine.GetDvarString( "ui_mapname" )
		if f19_local2 ~= nil then
			for f19_local3 = 1, #CoD.CoopBkgMaps, 1 do
				if f19_local2 == CoD.CoopBkgMaps[f19_local3] then
					PersistentBackground.VideoListIndex = f19_local3
					break
				end
			end
		end
	end
end

function PlayVideoOrList( f20_arg0 )
	local f20_local0 = nil
	local f20_local1 = 1
	local f20_local2 = true
	if type( f20_arg0 ) == "table" then
		if Engine.IsZombiesMode() then
			ZombiesHackSetListIndexForLobbyMap()
		end
		if PersistentBackground.VideoListIndex == nil or 1 > PersistentBackground.VideoListIndex then
			PersistentBackground.VideoListIndex = #f20_arg0
		else
			PersistentBackground.VideoListIndex = math.min( PersistentBackground.VideoListIndex, #f20_arg0 )
		end
		f20_local0 = f20_arg0[PersistentBackground.VideoListIndex]
		f20_local1 = 0
		f20_local2 = false
		PersistentBackground.VideoList = f20_arg0
		InitVideoListTimer()
	else
		f20_local0 = f20_arg0
	end
	Engine.PlayMenuVideo( f20_local0, f20_local1, not f20_local2, false, false )
end

f0_local0 = function ( f21_arg0 )
	local self = LUI.UIImage.new()
	self.id = "blackFadeIn"
	self:registerAnimationState( "default", {
		material = RegisterMaterial( "white" ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		red = 0,
		green = 0,
		blue = 0,
		alpha = 0
	} )
	self:animateToState( "default" )
	self:registerAnimationState( "hide", {
		alpha = 0
	} )
	self:registerAnimationState( "show", {
		alpha = 1
	} )
	f21_arg0:registerEventHandler( "update_sp_persistent_background", function ( element, event )
		if PersistentBackground.VideoListTimer ~= nil then
			LUI.UITimer.Stop( PersistentBackground.VideoListTimer )
			LUI.UITimer.Disable( PersistentBackground.VideoListTimer )
		end
		if event.newVideo then
			element:setImage( RegisterMaterial( "cinematic" ) )
			PlayVideoOrList( event.newVideo )
			self:animateToState( "show", 0 )
			self:animateToState( "hide", 2000 )
		else
			element:setImage( event.newImage )
			self:animateToState( "hide", 0 )
		end
	end )
	f21_arg0:addElement( self )
end

f0_local1 = function ()
	local f23_local0 = "background_start"
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	self:animateToState( "default" )
	local f23_local2 = LUI.UIImage.new()
	f23_local2:registerAnimationState( "default", {
		material = RegisterMaterial( f23_local0 ),
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0
	} )
	f23_local2:animateToState( "default" )
	f0_local0( f23_local2 )
	self:addElement( f23_local2 )
	return self
end

function OnVirtualLobbyPresentable( f24_arg0, f24_arg1 )
	if f24_arg1.value == 1 then
		PersistentBackground.Hide2( 1000 )
	end
end

function OnVirtualLobbyStarting( f25_arg0, f25_arg1 )
	PersistentBackground.Show2()
	PersistentBackground.Hide( 250 )
	Engine.StopMenuVideo()
end

PersistentBackground.OnBackToMPMainMenu = function ()
	if not Engine.GetDvarBool( "virtualLobbyReady" ) then
		return 
	else
		PersistentBackground.Show2( 250 )
		PersistentBackground.Hide()
	end
end

local f0_local2 = function ()
	local f27_local0 = "cinematic"
	Engine.PlayMenuVideo( CoD.Background.Default, 1 )
	local f27_local1 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f27_local1.material = RegisterMaterial( f27_local0 )
	local self = LUI.UIImage.new( f27_local1 )
	f0_local0( self )
	local f27_local3 = nil
	local f27_local4 = CoD.Background.DefaultStatic
	local f27_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f27_local5.alpha = 1
	f27_local5.material = RegisterMaterial( f27_local4 )
	local f27_local6 = LUI.UIImage.new( f27_local5 )
	self:registerEventHandler( "vl_starting", OnVirtualLobbyStarting )
	f27_local6:registerDvarHandler( "virtualLobbyPresentable", OnVirtualLobbyPresentable )
	self:setupFullWindowElement()
	f27_local6:setupFullWindowElement()
	return self, f27_local6
end

function updateBackgroundVisibility( f28_arg0, f28_arg1 )
	if f28_arg1.value == "playing" and Engine.GetDvarBool( "virtualLobbyInFiringRange" ) then
		PersistentBackground.Hide()
		PersistentBackground.Hide2()
	elseif Engine.GetDvarBool( "virtualLobbyActive" ) and Engine.GetDvarInt( "virtualLobbyMode" ) == VirtualLobbyModes.LUI_MODE_CAC then
		PersistentBackground.Show()
		PersistentBackground.Hide2()
	end
end

local f0_local3 = function ( f29_arg0 )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:setupFullWindowElement()
	local f29_local1 = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		worldBlur = f29_arg0
	} )
	f29_local1:registerAnimationState( "hidden", {
		worldBlur = 0
	} )
	f29_local1:setupWorldBlur()
	f29_local1:registerOmnvarHandler( "ui_session_state", updateBackgroundVisibility )
	f29_local1:registerEventHandler( "hide", MBh.AnimateToState( "hidden", 0 ) )
	f29_local1:registerEventHandler( "show", MBh.AnimateToState( "default", 0 ) )
	self:addElement( f29_local1 )
	return self
end

local f0_local4 = function ( f30_arg0 )
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	self:setupFullWindowElement()
	
	local backgroundImage = LUI.UIImage.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) )
	backgroundImage:setImage( RegisterMaterial( f30_arg0 ) )
	self:addElement( backgroundImage )
	self.backgroundImage = backgroundImage
	
	return self
end

local f0_local5 = function ( f31_arg0, f31_arg1 )
	return function ()
		if f31_arg1 and not Engine.InFrontend() then
			return f0_local3( Engine.IsMultiplayer() and 4 or 9 )
		else
			return f0_local4( f31_arg0 )
		end
	end
	
end

PersistentBackground.Variants = {
	SPBackground = f0_local1,
	MPBackground = f0_local2,
	CaCBackground = function ()
		local f33_local0 = f0_local4( CoD.Background.CaC )
		f33_local0:registerOmnvarHandler( "ui_session_state", updateBackgroundVisibility )
		return f33_local0
	end,
	ArmoryBackground = f0_local5( CoD.Background.Armory ),
	AARBackground = f0_local5( CoD.Background.AAR ),
	OptionsBackground = function ()
		if Engine.IsMultiplayer() and Engine.InFrontend() then
			return f0_local4( CoD.Background.Options )
		else
			return f0_local3( Engine.IsMultiplayer() and 4 or 9 )
		end
	end,
	MPNewItemBackground = f0_local5( CoD.Background.NewItem ),
	CoopBackground = function ()
		local f35_local0 = "cinematic"
		PlayVideoOrList( CoD.Background.Coop )
		local f35_local1 = f0_local4( f35_local0 )
		local f35_local2 = f35_local1
		if Engine.IsZombiesMode() then
			f35_local2 = f35_local1.backgroundImage
		end
		f0_local0( f35_local2 )
		return f35_local1
	end,
	SPAARBackground = function ()
		local f36_local0 = f0_local4( "cinematic" )
		f0_local0( f36_local0 )
		return f36_local0
	end,
	OperatorBackground = f0_local5( CoD.Background.Operator ),
	AARMedalBackground = f0_local5( CoD.Background.AARMedal ),
	AARChallengeBackground = f0_local5( CoD.Background.AARChallenge ),
	ClansBackground = f0_local5( CoD.Background.Clans ),
	PrestigeBackground = f0_local5( CoD.Background.Prestige ),
	FindGameBackground = f0_local5( CoD.Background.FindGame ),
	FindGameSubBackground = f0_local5( CoD.Background.FindGameSub ),
	CombatRecordBackground = f0_local5( CoD.Background.CombatRecord ),
	LeaderboardBackground = f0_local5( CoD.Background.Leaderboard ),
	LeaderboardInfoBackground = f0_local5( CoD.Background.LeaderboardInfo ),
	FriendsBackground = f0_local5( CoD.Background.Friends, true ),
	RankedPlayBackground = f0_local5( CoD.Background.RankedPlay ),
	SystemInfoBackground = f0_local5( CoD.Background.SystemInfo ),
	StoreBackground = f0_local5( CoD.Background.Store )
}
PersistentBackground.Duration = 225
