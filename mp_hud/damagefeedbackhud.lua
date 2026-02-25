local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = function ( f1_arg0, f1_arg1 )
	Engine.NotifyServer( "gambler_anim_complete", 1 )
end

f0_local1 = function ( f2_arg0 )
	if Game.GetOmnvar( f2_arg0 ) >= 0 then
		return true
	else
		return false
	end
end

f0_local2 = function ( f3_arg0, f3_arg1 )
	local f3_local0 = f3_arg1.value
	if f3_local0 ~= nil then
		if Game.IsCinematicCameraActive() then
			return 
		end
		local f3_local1 = 1000
		local f3_local2 = f3_arg0:getChildById( "damageFeedbackImageId" )
		if f3_local0 == "hitblastshield" then
			f3_local2:animateToState( "blastshield", 0 )
		elseif f3_local0 == "thermobaric_debuff" then
			f3_local2:animateToState( "thermoDebuff", 0 )
			f3_local1 = 1000
		elseif f3_local0 == "hitlightarmor" then
			f3_local2:animateToState( "light_armor", 0 )
		elseif f3_local0 == "hitmorehealth" then
			f3_local2:animateToState( "more_health", 0 )
		elseif f3_local0 == "hitmotionsensor" then
			f3_local2:animateToState( "motion_sensor", 0 )
			f3_local1 = 2500
		elseif f3_local0 == "hitspecialarmor" then
			f3_local2:animateToState( "armored", 0 )
		elseif f3_local0 == "hitjuggernaut" then
			f3_local2:animateToState( "juggernaut", 0 )
		elseif f3_local0 == "scavenger" then
			f3_local2:animateToState( "scavenger", 0 )
			f3_local1 = 2500
		elseif f3_local0 == "boxofguns" then
			f3_local2:animateToState( "boxofguns", 0 )
			f3_local1 = 2500
		elseif f3_local0 == "throwingknife" then
			f3_local2:animateToState( "throwingknife", 0 )
			f3_local1 = 2500
		elseif f3_local0 == "headshot" then
			f3_local2:animateToState( "headshot", 0 )
		elseif f3_local0 == "killshot" then
			f3_local2:animateToState( "killshot", 0 )
		elseif f3_local0 == "killshot_headshot" then
			f3_local2:animateToState( "killshot_headshot", 0 )
		elseif f3_local0 == "standard" then
			f3_local2:animateToState( "standard", 0 )
		else
			f3_local2:animateToState( "default", 0 )
		end
		local f3_local3 = MBh.AnimateSequence( {
			{
				"active",
				0
			},
			{
				"default",
				f3_local1
			}
		} )
		f3_local3( f3_arg0 )
	end
end

local f0_local3 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg1.value
	if f4_local0 ~= nil then
		if Game.IsCinematicCameraActive() then
			return 
		end
		local f4_local1 = f4_arg0:getChildById( "deadeyeBaseContainer" )
		local f4_local2 = f4_arg0:getChildById( "deadeyePulseContainer" )
		if f4_local0 == "hitcritical" then
			local f4_local3 = MBh.AnimateSequence( {
				{
					"default",
					100
				},
				{
					"active",
					20
				},
				{
					"close",
					50
				}
			} )
			f4_local3( f4_local1 )
			f4_local3 = MBh.AnimateSequence( {
				{
					"default",
					0
				},
				{
					"active",
					50
				},
				{
					"close",
					90
				}
			} )
			f4_local3( f4_local2 )
		end
	end
end

local f0_local4 = function ( f5_arg0, f5_arg1 )
	if f5_arg1.value ~= -1 then
		local f5_local0 = f5_arg0:getChildById( "gamblerIconId" )
		local f5_local1 = f5_arg0:getChildById( "gamblerTextId" )
		local f5_local2 = Engine.TableLookupByRow( PerkTable.File, f5_arg1.value, PerkTable.Cols.Image )
		local f5_local3 = Engine.TableLookupByRow( PerkTable.File, f5_arg1.value, PerkTable.Cols.Name )
		local f5_local4 = RegisterMaterial( f5_local2 )
		f5_local1:setText( Engine.Localize( f5_local3 ) )
		CoD.SetMaterial( f5_local0, f5_local4 )
		local f5_local5 = MBh.AnimateSequence( {
			{
				"active",
				0
			},
			{
				"inactive",
				2500
			}
		} )
		f5_local5( f5_arg0 )
	end
end

local f0_local5 = function ()
	local self = LUI.UIElement.new()
	self:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -16,
		bottom = 16,
		left = -16,
		right = 16,
		alpha = 1
	} )
	self:animateToState( "default" )
	self:registerOmnvarHandler( "damage_feedback", f0_local3 )
	local f6_local1 = LUI.UIElement.new()
	f6_local1.id = "deadeyeBaseContainer"
	f6_local1:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -16,
		left = -16,
		right = 16,
		height = 64,
		alpha = 0
	} )
	f6_local1:registerAnimationState( "active", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -20,
		left = -20,
		right = 20,
		height = 70,
		alpha = 0.5
	} )
	f6_local1:registerAnimationState( "close", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -22,
		left = -22,
		right = 22,
		height = 72,
		alpha = 0
	} )
	f6_local1:animateToState( "default" )
	local f6_local2 = LUI.UIImage.new()
	f6_local2.id = "deadeyeBaseImage"
	f6_local2:registerAnimationState( "default", {
		material = RegisterMaterial( "damage_feedback_deadeye" ),
		topAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 1
	} )
	f6_local2:animateToState( "default" )
	f6_local1:addElement( f6_local2 )
	local f6_local3 = LUI.UIElement.new()
	f6_local3.id = "deadeyePulseContainer"
	f6_local3:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -16,
		left = -16,
		right = 16,
		height = 64,
		alpha = 0
	} )
	f6_local3:registerAnimationState( "active", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -32,
		left = -32,
		right = 32,
		height = 128,
		alpha = 1
	} )
	f6_local3:registerAnimationState( "close", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -64,
		left = -64,
		right = 64,
		height = 256,
		alpha = 0
	} )
	f6_local3:animateToState( "default" )
	local f6_local4 = LUI.UIImage.new()
	f6_local4.id = "deadeyePulseImage"
	f6_local4:registerAnimationState( "default", {
		material = RegisterMaterial( "damage_feedback_deadeye" ),
		topAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		bottomAnchor = true,
		alpha = 1
	} )
	f6_local4:animateToState( "default" )
	f6_local3:addElement( f6_local4 )
	self:addElement( f6_local1 )
	self:addElement( f6_local3 )
	return self
end

local f0_local6 = function ()
	local self = LUI.UIElement.new()
	self.id = "gamblerHudId"
	self:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -16,
		bottom = 16,
		left = -16,
		right = 16,
		alpha = 0
	} )
	self:registerAnimationState( "active", {
		alpha = 1
	} )
	self:registerAnimationState( "inactive", {
		alpha = 0
	} )
	self:animateToState( "default" )
	self:registerEventHandler( "transition_complete_inactive", f0_local0 )
	local f7_local1 = LUI.UIImage.new()
	f7_local1.id = "gamblerIconId"
	f7_local1:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = 95,
		left = -20,
		right = 20,
		height = 40
	} )
	f7_local1:animateToState( "default" )
	local f7_local2 = LUI.UIText.new()
	f7_local2.id = "gamblerTextId"
	f7_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		bottom = 160,
		left = -100,
		right = 100,
		height = CoD.TextSettings.BodyFont.Height,
		font = CoD.TextSettings.BodyFont.Font,
		alignment = LUI.Alignment.Center,
		red = Colors.white.r,
		green = Colors.white.g,
		blue = Colors.white.b,
		alpha = 1
	} )
	f7_local2:animateToState( "default" )
	f7_local2:setText( "Enter Ability Name Here" )
	f7_local2:setTextStyle( CoD.TextStyle.Shadowed )
	self:addElement( f7_local1 )
	self:addElement( f7_local2 )
	return self
end

function damageFeedbackHudDef()
	local f8_local0 = RegisterMaterial( "damage_feedback" )
	local self = LUI.UIElement.new()
	self.id = "damageFeedbackHud"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = 0,
		left = 0,
		right = 0,
		bottom = 0
	} )
	self:animateToState( "default" )
	local f8_local2 = LUI.UIElement.new()
	f8_local2:registerAnimationState( "default", {
		topAnchor = false,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = -40,
		bottom = 40,
		left = -40,
		right = 40,
		alpha = 0
	} )
	f8_local2:registerAnimationState( "active", {
		alpha = 1
	} )
	f8_local2:animateToState( "default" )
	f8_local2:registerOmnvarHandler( "damage_feedback", f0_local2 )
	local f8_local3 = {
		{
			name = "default",
			material = f8_local0
		}
	}
	local f8_local4 = Engine.UsingSplitscreenUpscaling() and 137 or 100
	local f8_local5 = RegisterMaterial( "damage_feedback" )
	local f8_local6 = RegisterMaterial( "damage_feedback" )
	local f8_local7 = RegisterMaterial( "damage_feedback" )
	local f8_local8 = RegisterMaterial( "damage_feedback" )
	if not Engine.InFrontend() then
		f8_local5 = RegisterMaterial( "damage_feedback_blastshield" )
		f8_local6 = RegisterMaterial( "damage_feedback_thermodebuff" )
		f8_local7 = RegisterMaterial( "boxofguns_pickup" )
		f8_local8 = RegisterMaterial( "throwingknife_pickup" )
	end
	local f8_local9 = nil
	if Engine.IsZombiesMode() then
		f8_local9 = RegisterMaterial( "damage_feedback_armored" )
	end
	LUI.ConcatenateToTable( f8_local3, {
		{
			name = "blastshield",
			material = f8_local5
		},
		{
			name = "thermoDebuff",
			material = f8_local6
		},
		{
			name = "armored",
			material = f8_local9
		},
		{
			name = "juggernaut",
			material = RegisterMaterial( "damage_feedback_juggernaut" )
		},
		{
			name = "light_armor",
			material = RegisterMaterial( "damage_feedback_lightarmor" )
		},
		{
			name = "more_health",
			material = RegisterMaterial( "damage_feedback_morehealth" )
		},
		{
			name = "motion_sensor",
			material = RegisterMaterial( "damage_feedback_motionsensor" )
		},
		{
			name = "standard",
			material = RegisterMaterial( "damage_feedback" )
		},
		{
			name = "headshot",
			material = RegisterMaterial( "damage_feedback_headshot" )
		},
		{
			name = "killshot",
			material = RegisterMaterial( "damage_feedback_killshot" )
		},
		{
			name = "killshot_headshot",
			material = RegisterMaterial( "damage_feedback_killshot_headshot" )
		},
		{
			name = "scavenger",
			material = RegisterMaterial( "scavenger_pickup" ),
			leftAnchor = false,
			rightAnchor = false,
			top = f8_local4,
			left = -36,
			right = 36,
			height = 36
		},
		{
			name = "boxofguns",
			material = f8_local7,
			leftAnchor = false,
			rightAnchor = false,
			top = f8_local4,
			left = -36,
			right = 36,
			height = 36
		},
		{
			name = "throwingknife",
			material = f8_local8,
			leftAnchor = false,
			rightAnchor = false,
			top = f8_local4,
			left = -36,
			right = 36,
			height = 36
		}
	} )
	local f8_local10 = LUI.UIImage.new()
	f8_local10.id = "damageFeedbackImageId"
	for f8_local15, f8_local16 in ipairs( f8_local3 ) do
		local f8_local17 = f8_local10
		local f8_local18 = f8_local10.registerAnimationState
		local f8_local19 = f8_local16.name
		local f8_local20 = {
			material = f8_local16.material,
			topAnchor = true,
			bottomAnchor = false
		}
		local f8_local14
		if f8_local16.leftAnchor ~= nil then
			f8_local14 = f8_local16.leftAnchor
		else
			f8_local14 = true
		end
		f8_local20.leftAnchor = f8_local14
		if f8_local16.rightAnchor ~= nil then
			f8_local14 = f8_local16.rightAnchor
		else
			f8_local14 = true
		end
		f8_local20.rightAnchor = f8_local14
		f8_local20.top = f8_local16.top or 0
		f8_local20.height = f8_local16.height or 160
		f8_local20.left = f8_local16.left
		f8_local20.right = f8_local16.right
		f8_local18( f8_local17, f8_local19, f8_local20 )
	end
	f8_local10:animateToState( "default" )
	f8_local2:addElement( f8_local10 )
	self:addElement( f8_local2 )
	if not Engine.InFrontend() then
		self:addElement( f0_local5() )
	end
	self:addElement( f0_local6() )
	return self
end

LUI.MenuBuilder.registerType( "damageFeedbackHudDef", damageFeedbackHudDef )
LockTable( _M )
