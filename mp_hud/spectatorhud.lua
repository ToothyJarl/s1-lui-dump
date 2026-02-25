local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function UpdateSpectator( f1_arg0, f1_arg1 )
	f1_arg0:processEvent( {
		name = "refresh_playercard"
	} )
end

ZombiesTitleWidth = 220
ZombiesTitleBkgHeight = 30
function ZombiesPlayerName()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 70,
		width = ZombiesTitleWidth,
		height = ZombiesTitleBkgHeight,
		alpha = 0
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:addElement( LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		color = Colors.black,
		alpha = 0.4
	} ) )
	local f2_local1 = CoD.TextSettings.TitleFontTiny
	local f2_local2 = LUI.UIText.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 4,
		height = f2_local1.Height,
		font = f2_local1.Font,
		alignment = LUI.Alignment.Center,
		color = Colors.white,
		alpha = 1
	} )
	self:addElement( f2_local2 )
	self:registerEventHandler( "playerstate_client_changed", function ( element, event )
		local f3_local0 = "default"
		local f3_local1 = Game.GetPlayerstateClientnum()
		if f3_local1 ~= Game.GetPlayerClientnum() then
			f3_local0 = "visible"
		end
		self:animateToState( f3_local0 )
		local f3_local2 = Game.GetPlayerScoreInfo( f3_local1 )
		local f3_local3 = ""
		if f3_local2 then
			f3_local3 = f3_local2.name
		end
		f2_local2:setText( f3_local3 )
	end )
	self:processEvent( {
		name = "playerstate_client_changed"
	} )
	return self
end

f0_local0 = function ( f4_arg0, f4_arg1 )
	if f4_arg1.value > 0 then
		f4_arg0:animateToState( "active", 0 )
		local f4_local0 = f4_arg0:getChildById( "timeUntilSpawnTimer" )
		f4_local0:setEndTime( f4_arg1.value )
		f4_local0:animateToState( "default", 0 )
	else
		f4_arg0:animateToState( "default", 0 )
	end
end

f0_local1 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg0:getParent()
	f5_local0:animateToState( "default", 0 )
end

f0_local2 = function ()
	local self = LUI.UIElement.new()
	self.id = "timeUntilSpawn"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = 0,
		top = 0,
		right = 0,
		left = 0,
		alpha = 0
	} )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	local f6_local1 = LUI.UICountdown.new( {} )
	f6_local1:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -150 + CoD.TextSettings.TitleFontMedium.Height,
		height = CoD.TextSettings.TitleFontMedium.Height,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Center,
		alpha = 0.6
	} )
	f6_local1.id = "timeUntilSpawnTimer"
	local f6_local2 = LUI.UIText.new()
	f6_local2.id = "timeUntilSpawnText"
	f6_local2:registerAnimationState( "default", {
		topAnchor = false,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		bottom = -150,
		height = CoD.TextSettings.TitleFontMedium.Height,
		font = CoD.TextSettings.TitleFontMedium.Font,
		alignment = LUI.Alignment.Center,
		alpha = 0.6
	} )
	f6_local2:setText( Engine.Localize( "MP_WAITING_TO_SPAWN" ) )
	f6_local2:setTextStyle( CoD.TextStyle.Shadowed )
	f6_local1:setTextStyle( CoD.TextStyle.Shadowed )
	self:addElement( f6_local2 )
	self:addElement( f6_local1 )
	self:animateToState( "default", 0 )
	f6_local2:animateToState( "default", 0 )
	f6_local1:animateToState( "default", 0 )
	self:registerOmnvarHandler( "ui_killcam_time_until_spawn", f0_local0 )
	f6_local1:registerEventHandler( "timeout", f0_local1 )
	return self
end

LUI.MenuBuilder.registerType( "spectatorHudDef", function ()
	local self = LUI.UIElement.new()
	self.id = "spectatorHud"
	self:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		bottom = 0,
		right = 0
	} )
	self:animateToState( "default", 0 )
	self:registerEventHandler( "playerstate_client_changed", UpdateSpectator )
	local f7_local1 = LUI.UIText.new()
	f7_local1.id = "spectatorTextId"
	f7_local1:setText( Engine.Localize( "@LUA_MENU_SPECTATING_CAPS" ) )
	local f7_local2 = CoD.TextSettings.TitleFont
	local f7_local3 = 26
	if Engine.IsZombiesMode() then
		f7_local2 = CoD.TextSettings.zmHeaderFont
		f7_local3 = 40
		self:addElement( LUI.UIImage.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			righrAnchor = false,
			top = 38,
			width = ZombiesTitleWidth,
			height = ZombiesTitleBkgHeight,
			alpha = 0.75,
			color = Colors.black
		} ) )
	end
	f7_local1:registerAnimationState( "default", {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = true,
		top = f7_local3,
		height = f7_local2.Height,
		font = f7_local2.Font,
		alignment = LUI.Alignment.Center,
		alpha = 1
	} )
	if not Engine.IsZombiesMode() then
		f7_local1:registerAnimationState( "faded", {
			alpha = 0
		} )
		f7_local1:registerEventHandler( "toggle_cam_header", function ( element, event )
			if event.scoreboardExists then
				element:animateToState( "default", 100 )
			else
				element:animateToState( "faded", 100 )
			end
		end )
	end
	f7_local1:animateToState( "default", 0 )
	local f7_local4 = RegisterMaterial( "killcam_header_bg_bar" )
	self:addElement( f7_local1 )
	if Engine.IsZombiesMode() then
		self:addElement( ZombiesPlayerName() )
	elseif GameX.IsSplitscreen() then
		self:addElement( PlayerCard( 110, -160, 100 ) )
	else
		self:addElement( PlayerCard( 110, -160, 180 ) )
	end
	self:addElement( f0_local2() )
	self:addElement( LUI.mp_hud.Hints.spectatorControlsDef() )
	self:processEvent( {
		name = "playerstate_client_changed"
	} )
	return self
end )
LockTable( _M )
