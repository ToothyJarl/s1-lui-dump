local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = RegisterMaterial( "voice_on" )
f0_local1 = function ( f1_arg0, f1_arg1 )
	if Game.PlayerHasPerk( "specialty_moreminimap" ) or Engine.GetDvarString( "ui_gametype" ) == "horde" then
		f1_arg0:processEvent( {
			name = "extend"
		} )
	elseif Engine.IsZombiesMode() then
		f1_arg0:processEvent( {
			name = "zombies"
		} )
	else
		f1_arg0:processEvent( {
			name = "contract"
		} )
	end
end

f0_local2 = function ( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg1.newValue
	if f2_local0 ~= -1 then
		local f2_local1 = f2_arg0:getFirstChild()
		f2_local1:setText( Game.GetPlayerName( f2_local0 ) )
		if f2_arg0.current_state ~= "active" then
			f2_arg0:animateToState( "active", 0 )
			f2_arg0.current_state = "active"
		end
	elseif f2_arg0.current_state ~= "default" then
		f2_arg0:animateToState( "default", 250 )
		f2_arg0.current_state = "default"
	end
end

local f0_local3 = function ( f3_arg0, f3_arg1 )
	if f3_arg1.newValue ~= 0 and f3_arg0.current_state ~= "talking" then
		f3_arg0:animateToState( "talking", 0 )
		f3_arg0.current_state = "talking"
	elseif f3_arg1.newValue == 0 and f3_arg0.current_state ~= "default" then
		f3_arg0:animateToState( "default", 150 )
		f3_arg0.current_state = "default"
	end
end

local f0_local4 = function ( f4_arg0, f4_arg1 )
	local f4_local0 = f4_arg1 or f4_arg0
	local self = LUI.UIVerticalList.new( {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false,
		left = 0,
		top = 32,
		width = 256,
		height = 256,
		alignment = LUI.Alignment.Left,
		spacing = 0
	} )
	self.id = "talkersVLId"
	for f4_local2 = 1, 4, 1 do
		local f4_local5 = LUI.UIElement.new()
		f4_local5.id = "talkersChildrenContainerId" .. f4_local2
		f4_local5:registerAnimationState( "default", {
			leftAnchor = true,
			topAnchor = true,
			left = 0,
			top = 0,
			width = 256,
			height = CoD.TextSettings.TitleFontTiny.Height,
			alpha = 0
		} )
		f4_local5:registerAnimationState( "active", {
			alpha = 1
		} )
		self:addElement( f4_local5 )
		local f4_local6 = LUI.UIText.new
		local f4_local7 = {
			leftAnchor = true,
			topAnchor = true,
			rightAnchor = false,
			bottomAnchor = false
		}
		local f4_local8
		if not Engine.IsAliensMode() then
			f4_local8 = CoD.TextSettings.TitleFontTiny.Height
			if not f4_local8 then
			
			else
				f4_local7.left = f4_local8
				f4_local7.top = 0
				f4_local7.right = Engine.IsAliensMode() and -5 or nil
				f4_local7.width = 800
				f4_local7.height = CoD.TextSettings.TitleFontTiny.Height
				f4_local7.font = CoD.TextSettings.TitleFontTiny.Font
				f4_local7.alignment = Engine.IsAliensMode() and LUI.Alignment.Right or LUI.Alignment.Left
				f4_local6 = f4_local6( f4_local7 )
				f4_local6.id = "talkersNameTextId" .. f4_local2
				f4_local6:setTextStyle( CoD.TextStyle.Shadowed )
				f4_local5:addElement( f4_local6 )
				f4_local7 = LUI.UIImage.new
				f4_local8 = {
					leftAnchor = true,
					topAnchor = true,
					rightAnchor = false,
					bottomAnchor = false
				}
				local f4_local9
				if not Engine.IsAliensMode() then
					f4_local9 = 0
					if not f4_local9 then
					
					else
						f4_local8.left = f4_local9
						f4_local8.top = 0
						f4_local8.right = Engine.IsAliensMode() and 0 or nil
						f4_local8.width = CoD.TextSettings.TitleFontTiny.Height * (Engine.IsAliensMode() and -1 or 1)
						f4_local8.height = CoD.TextSettings.TitleFontTiny.Height
						f4_local8.material = f0_local0
						f4_local7 = f4_local7( f4_local8 )
						f4_local7.id = "talkersIconImageId" .. f4_local2
						f4_local5:addElement( f4_local7 )
						f4_local8 = LUI.UIElement.new()
						f4_local8:setupUIIntWatch( "Talker", f4_local2 - 1 )
						f4_local8:registerEventHandler( "int_watch_alert", function ( element, event )
							f0_local2( element:getParent(), event )
						end )
						f4_local5:addElement( f4_local8 )
					end
				end
				f4_local9 = nil
			end
		end
		f4_local8 = nil
	end
	f4_local0.talkersList = self
	f4_arg0:addElement( self )
end

LUI.MenuBuilder.registerType( "talkerHudDef", function ()
	local self = LUI.UIElement.new()
	self.id = "talkerHudId"
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 32,
		left = 240,
		height = 256,
		width = 256
	} )
	self:registerAnimationState( "extended", {
		leftAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 32,
		left = 370,
		height = 256,
		width = 256
	} )
	self:registerAnimationState( "zombies", {
		leftAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 64,
		left = 24,
		height = 256,
		width = 256
	} )
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:registerAnimationState( "inactive", {
		alpha = 0
	} )
	self:animateToState( "default" )
	self:registerEventHandler( "hud_off", MBh.AnimateToState( "inactive", 0 ) )
	self:registerEventHandler( "hud_on", MBh.AnimateToState( "visible", 0 ) )
	self:registerEventHandler( "extend", MBh.AnimateToState( "extended", 0 ) )
	self:registerEventHandler( "contract", MBh.AnimateToState( "default", 0 ) )
	self:registerEventHandler( "zombies", MBh.AnimateToState( "zombies", 0 ) )
	local f6_local1 = LUI.UIElement.new()
	f6_local1:setupUIIntWatch( "PlayerPerkChanged", Game.GetPerkIndexForName( "specialty_moreminimap" ) )
	f6_local1:registerEventHandler( "int_watch_alert", function ( element, event )
		f0_local1( element:getParent(), event )
	end )
	self:addElement( f6_local1 )
	local f6_local2 = LUI.UIImage.new()
	f6_local2.id = "talkerPlayerImageId"
	local f6_local3 = f6_local2
	local f6_local4 = f6_local2.registerAnimationState
	local f6_local5 = "default"
	local f6_local6 = {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = false,
		bottomAnchor = false
	}
	local f6_local7
	if not Engine.IsAliensMode() then
		f6_local7 = 0
		if not f6_local7 then
		
		else
			f6_local6.left = f6_local7
			f6_local6.top = 0
			f6_local6.right = Engine.IsAliensMode() and -11 or nil
			f6_local6.height = 32
			f6_local7 = Engine.IsAliensMode() and -1 or 1
			local f6_local8 = 32 * f6_local7
			f6_local6.width = f6_local7
			f6_local6.material = f0_local0
			f6_local6.alpha = 0
			f6_local4( f6_local3, f6_local5, f6_local6 )
			f6_local2:registerAnimationState( "talking", {
				alpha = 1
			} )
			f6_local2:animateToState( "default" )
			f6_local4 = LUI.UIElement.new()
			f6_local4:setupUIIntWatch( "Talking" )
			f6_local4:registerEventHandler( "int_watch_alert", function ( element, event )
				f0_local3( element:getParent(), event )
			end )
			f6_local2:addElement( f6_local4 )
			f0_local4( self )
			return self
		end
	end
	f6_local7 = nil
end )
LockTable( _M )
