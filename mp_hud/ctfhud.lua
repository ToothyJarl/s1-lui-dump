local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function OnFriendlyStatusChanged( f1_arg0, f1_arg1 )
	local f1_local0 = Game.GetOmnvar( "ui_ctf_friendly_status" )
	local f1_local1 = -1
	local f1_local2 = ""
	if f1_local0 == 0 then
		f1_arg0:setText( Engine.Localize( "@OBJECTIVES_FLAG_HOME" ) )
		f1_arg0:setGlow( nil, 0 )
	elseif f1_local0 == 1 then
		f1_arg0:setText( Engine.Localize( "@OBJECTIVES_FLAG_AWAY" ) )
		f1_arg0:setGlow( nil, 0 )
	else
		f1_arg0:setText( Game.GetPlayerName( Game.GetOmnvar( "ui_ctf_friendly_carrier_clientnum" ) ) )
		f1_arg0:setGlow( Swatches.HUD.Party, 0.25, 0.25 )
	end
end

function OnEnemyStatusChanged( f2_arg0, f2_arg1 )
	local f2_local0 = Game.GetOmnvar( "ui_ctf_enemy_status" )
	local f2_local1 = -1
	local f2_local2 = ""
	if f2_local0 == 0 then
		f2_arg0:setText( Engine.Localize( "@OBJECTIVES_FLAG_HOME" ) )
		f2_arg0:setGlow( nil, 0 )
	elseif f2_local0 == 1 then
		f2_arg0:setText( Engine.Localize( "@OBJECTIVES_FLAG_AWAY" ) )
		f2_arg0:setGlow( nil, 0 )
	else
		f2_arg0:setText( Game.GetPlayerName( Game.GetOmnvar( "ui_ctf_enemy_carrier_clientnum" ) ) )
		f2_arg0:setGlow( Swatches.HUD.Enemies, 0.25, 0.25 )
	end
end

function UpdateWidgetPos( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg0:getChildById( "friendly_text" )
	local f3_local1 = f3_arg0:getChildById( "enemy_text" )
	OnFriendlyStatusChanged( f3_local0, 1 )
	OnEnemyStatusChanged( f3_local1, 1 )
end

function ctfHudSummary()
	local f4_local0 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f4_local0.xRot = 15
	local self = LUI.UIElement.new( f4_local0 )
	self:registerEventHandler( "playerstate_client_changed", UpdateWidgetPos )
	local f4_local2 = 170
	local f4_local3 = -10
	local f4_local4 = 48
	local f4_local5 = 209
	local f4_local6 = -10
	local f4_local7 = 36
	local f4_local8 = CoD.CreateState( f4_local3, f4_local2, f4_local3 + f4_local4, f4_local2 + f4_local4, CoD.AnchorTypes.TopLeft )
	f4_local8.material = RegisterMaterial( "waypoint_flag_friendly" )
	self:addElement( LUI.UIImage.new( f4_local8 ) )
	local f4_local9 = CoD.CreateState( f4_local6, f4_local5, f4_local6 + f4_local7, f4_local5 + f4_local7, CoD.AnchorTypes.TopLeft )
	f4_local9.material = RegisterMaterial( "waypoint_flag_enemy" )
	self:addElement( LUI.UIImage.new( f4_local9 ) )
	local f4_local10 = CoD.TextSettings.TitleFontMediumLargeBold
	local f4_local11 = 22
	local f4_local12 = f4_local2 + f4_local4 * 0.5 - f4_local10.Height * 0.5
	local f4_local13 = f4_local3 + f4_local4 + 8
	local f4_local14 = f4_local5 + f4_local7 * 0.5 - f4_local10.Height * 0.5
	local f4_local15 = f4_local6 + f4_local7 + 8
	local f4_local16 = CoD.CreateState( f4_local13, f4_local12, 0, f4_local12 + f4_local11, CoD.AnchorTypes.TopLeftRight )
	f4_local16.font = f4_local10.Font
	f4_local16.alignment = LUI.Alignment.Left
	local f4_local17 = LUI.UIText.new( f4_local16 )
	f4_local17.id = "friendly_text"
	f4_local17:setText( Engine.Localize( "@OBJECTIVES_FLAG_HOME" ) )
	f4_local17:setTextStyle( CoD.TextStyle.Shadowed )
	f4_local17:setAlpha( 0.85 )
	self:addElement( f4_local17 )
	local f4_local18 = CoD.CreateState( f4_local15, f4_local14, 0, f4_local14 + f4_local11, CoD.AnchorTypes.TopLeftRight )
	f4_local18.font = f4_local10.Font
	f4_local18.alignment = LUI.Alignment.Left
	local f4_local19 = LUI.UIText.new( f4_local18 )
	f4_local19.id = "enemy_text"
	f4_local19:setText( Engine.Localize( "@OBJECTIVES_FLAG_HOME" ) )
	f4_local19:setTextStyle( CoD.TextStyle.Shadowed )
	f4_local19:setAlpha( 0.85 )
	self:addElement( f4_local19 )
	f4_local17:registerOmnvarHandler( "ui_ctf_status_changed", OnFriendlyStatusChanged )
	f4_local19:registerOmnvarHandler( "ui_ctf_status_changed", OnEnemyStatusChanged )
	UpdateWidgetPos( self )
	return self
end

function ctfHudDef()
	local self = LUI.UIElement.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = true,
		rightAnchor = true
	} )
	self.id = "ctf_hud"
	self:setUseMotion( true )
	self:addElement( ctfHudSummary() )
	return self
end

LUI.MenuBuilder.registerType( "ctfHudDef", ctfHudDef )
LockTable( _M )
