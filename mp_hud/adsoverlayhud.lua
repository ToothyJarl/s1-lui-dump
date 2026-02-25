local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0 )
	local f1_local0 = 0
	while Engine.TableLookupByRow( WeaponOverlaysTable.File, f1_local0, WeaponOverlaysTable.Cols.SimpleName ) ~= "" do
		if string.find( f1_arg0, Engine.TableLookupByRow( WeaponOverlaysTable.File, f1_local0, WeaponOverlaysTable.Cols.SimpleName ) ) ~= nil then
			return true
		end
		f1_local0 = f1_local0 + 1
	end
	return false
end

f0_local1 = function ()
	local f2_local0 = Game.GetPlayerWeaponName()
	local f2_local1 = ""
	local f2_local2 = 0
	while Engine.TableLookupByRow( WeaponOverlaysTable.File, f2_local2, WeaponOverlaysTable.Cols.SimpleName ) ~= "" do
		local f2_local3 = Engine.TableLookupByRow( WeaponOverlaysTable.File, f2_local2, WeaponOverlaysTable.Cols.SimpleName )
		if string.find( f2_local0, f2_local3 ) ~= nil then
			f2_local1 = f2_local3
			break
		end
		f2_local2 = f2_local2 + 1
	end
	return f2_local1
end

f0_local2 = function ( f3_arg0 )
	local f3_local0 = Engine.TableLookup( WeaponOverlaysTable.File, WeaponOverlaysTable.Cols.SimpleName, f3_arg0, WeaponOverlaysTable.Cols.BackgroundOverlay )
	local f3_local1 = f3_local0
	local f3_local2
	if f3_local0 == "" or f3_local0 == "none" then
		f3_local2 = false
	else
		f3_local2 = f3_local1 and true
	end
	return f3_local2
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = Engine.TableLookup( WeaponOverlaysTable.File, WeaponOverlaysTable.Cols.SimpleName, f4_arg0, f4_arg1 )
	if f4_local0 == nil or f4_local0 == "" or f4_local0 == "none" then
		f4_local0 = "ui_transparent"
	end
	return f4_local0
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	local f5_local0 = f5_arg1.enemyTarget
	local f5_local1 = f5_arg1.friendlyTarget
	local f5_local2 = "normal"
	if f5_local0 then
		f5_local2 = "enemies"
	elseif f5_local1 then
		f5_local2 = "allies"
	end
	f5_arg0:animateToState( f5_local2, 0 )
end

local f0_local5 = function ( f6_arg0, f6_arg1 )
	local f6_local0 = assert
	local f6_local1 = f6_arg0
	local f6_local2 = f6_arg0.material_column
	if f6_local2 then
		f6_local2 = f6_local1 and f6_arg1
	end
	f6_local0( f6_local2 )
	f6_local0 = math.min( f6_arg1, 4 )
	f6_local2 = 95
	local f6_local3 = {
		{
			left = -f6_local2
		},
		{
			right = f6_local2
		},
		{
			bottom = f6_local2
		},
		{
			top = -f6_local2
		}
	}
	local f6_local4 = f0_local3( f0_local1(), f6_arg0.material_column )
	for f6_local5 = 1, f6_local0, 1 do
		local f6_local8 = f6_local3[f6_local5]
		for f6_local12, f6_local13 in pairs( {
			width = 16,
			height = 16,
			material = RegisterMaterial( f6_local4 )
		} ) do
			f6_local8[f6_local12] = f6_local13
		end
		self = LUI.UIImage.new( f6_local8 )
		self:registerAnimationState( "normal", {
			color = Swatches.HUD.Normal
		} )
		self:registerAnimationState( "allies", {
			color = Swatches.HUD.Party
		} )
		self:registerAnimationState( "enemies", {
			color = Swatches.HUD.Caution
		} )
		self:registerEventHandler( "update_crosshair_entity", f0_local4 )
		f6_arg0:addElement( self )
	end
end

local f0_local6 = function ( f7_arg0, f7_arg1 )
	local f7_local0 = "distort_fe_bkgnd_ui_blur"
	local f7_local1 = 1
	local f7_local2 = f7_arg1 * 0.5
	local f7_local3 = 360
	local f7_local4 = 640
	local f7_local5 = f7_local3 - f7_local2
	local f7_local6 = f7_local4 - f7_local2
	local self = LUI.UIImage.new( {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = f7_local5,
		left = 0,
		right = 0,
		material = RegisterMaterial( f7_local0 ),
		depth = f7_local1
	} )
	local f7_local8 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = -f7_local5,
		bottom = 0,
		left = 0,
		right = 0,
		material = RegisterMaterial( f7_local0 ),
		depth = f7_local1
	} )
	local f7_local9 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		height = f7_arg1,
		left = -f7_arg1,
		width = f7_local2,
		material = RegisterMaterial( f7_local0 ),
		depth = f7_local1
	} )
	local f7_local10 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		height = f7_arg1,
		right = f7_arg1,
		width = f7_local2,
		material = RegisterMaterial( f7_local0 ),
		depth = f7_local1
	} )
	f7_arg0:addElement( self )
	f7_arg0:addElement( f7_local8 )
	f7_arg0:addElement( f7_local9 )
	f7_arg0:addElement( f7_local10 )
end

local f0_local7 = function ( f8_arg0, f8_arg1 )
	assert( f8_arg0, "Main Element Not Able To Reference Within UpdateADSOverlayVisibility..." )
	local f8_local0 = Game.SpectatingThirdPerson()
	local f8_local1 = Game.PlayerOnTurret()
	local f8_local2 = Game.PlayerReticleZoom()
	local f8_local3 = Game.GetPlayerWeaponName()
	local f8_local4 = f0_local0( f8_local3 )
	local f8_local5 = string.find( f8_local3, "scopevz" )
	if f8_arg0.weaponName ~= f8_local3 then
		f8_arg0.weaponName = f8_local3
		f8_arg0:processEvent( {
			name = "updateADSMaterials",
			dispatchChildren = true
		} )
	end
	if not f8_local0 and f8_local2 and f8_local4 and (string.find( f8_local3, "stingerm7" ) or string.find( f8_local3, "dlcgun11loot2" ) or string.find( f8_local3, "mahem" ) or string.find( f8_local3, "dlcgun11loot4" ) or f8_local5) and not f8_local1 then
		f8_arg0:processEvent( {
			name = "show"
		} )
	else
		f8_arg0:processEvent( {
			name = "hide"
		} )
	end
end

local f0_local8 = function ( f9_arg0, f9_arg1 )
	assert( f9_arg0.material_column, "Material Column Number Not Specified!" )
	local f9_local0 = f0_local1()
	local f9_local1 = f9_arg0.material_column
	local f9_local2 = f0_local2( f9_local0 )
	local f9_local3 = nil
	if f9_local1 == WeaponOverlaysTable.Cols.BackgroundOverlay then
		if f9_local2 then
			local f9_local4 = 1
		end
		f9_local3 = f9_local4 or 0
	else
		if f9_local2 then
			local f9_local5 = 0
		end
		f9_local3 = f9_local5 or 1
	end
	local f9_local6 = f0_local3( f9_local0, f9_local1 )
	if Engine.IsZombiesMode() == true and Engine.GetDvarString( "ui_mapname" ) == "mp_zombie_h2o" and true == Game.GetOmnvar( "ui_zm_hard_mode" ) and string.find( f9_local0, "mahem" ) ~= nil and material ~= "ui_transparent" then
		f9_local6 = f9_local6 .. "_zm"
	end
	CoD.SetMaterial( f9_arg0, RegisterMaterial( f9_local6 ), f9_local3 )
end

local f0_local9 = function ( f10_arg0, f10_arg1 )
	assert( f10_arg0.material_column, "Material Column Number Not Specified!" )
	local f10_local0 = f0_local2( f0_local1() )
	f10_arg0:closeChildren()
	if not f10_local0 then
		f0_local5( f10_arg0, 2 )
	end
end

local f0_local10 = function ( f11_arg0, f11_arg1 )
	local f11_local0
	if f0_local2( f0_local1() ) then
		f11_local0 = 0
		if not f11_local0 then
		
		else
			f11_arg0:registerAnimationState( "updated", {
				alpha = f11_local0
			} )
			f11_arg0:animateToState( "updated", 0 )
		end
	end
	f11_local0 = 1
end

LUI.MenuBuilder.registerType( "adsOverlayHud", function ()
	local f12_local0 = 720
	local f12_local1 = 720
	local self = LUI.UIElement.new( {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		bottom = 0,
		left = 0,
		right = 0,
		alpha = 0
	} )
	self.id = "ADSOverlayId"
	self.weaponName = ""
	self:setupUIIntWatch( "IsReticleZoom" )
	self:registerAnimationState( "show", {
		alpha = 1
	} )
	self:registerAnimationState( "hide", {
		alpha = 0
	} )
	self:registerEventHandler( "show", MBh.AnimateToState( "show", 100 ) )
	self:registerEventHandler( "hide", MBh.AnimateToState( "hide", 0 ) )
	self:registerEventHandler( "int_watch_alert", f0_local7 )
	local f12_local3 = LUI.UIElement.new()
	f12_local3:setupUIIntWatch( "SpectatingThirdPerson" )
	f12_local3:registerEventHandler( "int_watch_alert", function ( element, event )
		f0_local7( element:getParent(), event )
	end )
	local f12_local4 = LUI.UIElement.new()
	f12_local4:setupUIIntWatch( "PlayerOnTurret" )
	f12_local4:registerEventHandler( "int_watch_alert", function ( element, event )
		f0_local7( element:getParent(), event )
	end )
	local f12_local5 = LUI.UIImage.new( {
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
	f12_local5.id = "sniperScopeOverlayBackgroundOverlay_id"
	f12_local5.material_column = WeaponOverlaysTable.Cols.BackgroundOverlay
	f12_local5:registerEventHandler( "updateADSMaterials", f0_local8 )
	local f12_local6 = LUI.UIElement.new( {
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
	f12_local6.id = "sniperScopeOverlayBackgroundBlur_id"
	f12_local6:registerEventHandler( "updateADSMaterials", f0_local10 )
	f0_local6( f12_local6, f12_local0 )
	local f12_local7 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f12_local0,
		height = f12_local1,
		color = Colors.white,
		alpha = 1
	} )
	f12_local7.id = "sniperScopeOverlayReticuleBlur_id"
	f12_local7.material_column = WeaponOverlaysTable.Cols.BackgroundBlur
	f12_local7:registerEventHandler( "updateADSMaterials", f0_local8 )
	local f12_local8 = LUI.UIImage.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f12_local0,
		height = f12_local1,
		alpha = 1
	} )
	f12_local8.id = "sniperScopeOverlayReticule_id"
	f12_local8.material_column = WeaponOverlaysTable.Cols.Reticule
	f12_local8:registerEventHandler( "updateADSMaterials", f0_local8 )
	local f12_local9 = LUI.UIImage.new( {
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
	f12_local9.id = "sniperScopeOverlayVignette_id"
	f12_local9.material_column = WeaponOverlaysTable.Cols.Vignette
	f12_local9:registerEventHandler( "updateADSMaterials", f0_local8 )
	local f12_local10 = LUI.UIElement.new( {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		width = f12_local0,
		height = f12_local1,
		alpha = 1
	} )
	f12_local10.id = "sniperScopeOverlayTargetMarkers_id"
	f12_local10.material_column = WeaponOverlaysTable.Cols.TargetMarker
	f12_local10:registerEventHandler( "updateADSMaterials", f0_local9 )
	self:addElement( f12_local3 )
	self:addElement( f12_local4 )
	self:addElement( f12_local5 )
	self:addElement( f12_local6 )
	self:addElement( f12_local7 )
	self:addElement( f12_local8 )
	self:addElement( f12_local9 )
	self:addElement( f12_local10 )
	f0_local7( self, {
		name = "init"
	} )
	return self
end )
LockTable( _M )
