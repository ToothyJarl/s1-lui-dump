local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
function shouldAddPersonalObjectiveHud()
	local f1_local0 = GameX.GetGameMode()
	if f1_local0 == "ctf" or f1_local0 == "ball" or f1_local0 == "sd" or f1_local0 == "sr" then
		return true
	else
		
	end
end

function personalObjectiveHud()
	local self = LUI.UIImage.new()
	self:registerAnimationState( "visible", {
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	local f2_local1 = GameX.GetGameMode()
	if f2_local1 == "ctf" then
		self.width = 240
		self.offset = -80
		self:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			height = 120,
			bottom = 12,
			left = 215 + self.offset,
			width = self.width,
			alpha = 0
		} )
		self:registerAnimationState( "CTF_sentinel", {
			material = RegisterMaterial( "ctf_flag_carrier_sentinel_red" )
		} )
		self:registerAnimationState( "CTF_atlas", {
			material = RegisterMaterial( "ctf_flag_carrier_atlas_red" )
		} )
	elseif f2_local1 == "ball" then
		self.width = 80
		self.offset = 0
		self:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			height = 80,
			bottom = -8,
			left = 215 + self.offset,
			width = self.width,
			alpha = 0
		} )
		self:registerAnimationState( "BALL_carried", {
			material = RegisterMaterial( "hud_drone_sphere" )
		} )
	elseif f2_local1 == "sd" or f2_local1 == "sr" then
		self.width = 80
		self.offset = 0
		self:registerAnimationState( "default", {
			topAnchor = false,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = false,
			height = 80,
			bottom = -8,
			left = 215 + self.offset,
			width = self.width,
			alpha = 0
		} )
		self:registerAnimationState( "BOMB_carried", {
			material = RegisterMaterial( "hud_suitcase_bomb" )
		} )
	end
	self.id = "personalObjectiveHud"
	self:animateToState( "default" )
	local f2_local2 = function ()
		local f3_local0 = nil
		local f3_local1 = Game.GetPlayerstateClientnum()
		local f3_local2 = Game.GetPlayerTeam( f3_local1 )
		if MLG.IsMLGSpectator() and f3_local2 == Teams.axis then
			f3_local0 = Game.GetOmnvar( "ui_ctf_friendly_carrier_clientnum" )
		else
			f3_local0 = Game.GetOmnvar( "ui_ctf_enemy_carrier_clientnum" )
		end
		if f3_local1 ~= f3_local0 then
			self:animateToState( "hidden" )
		else
			self:animateToState( "visible" )
			if f3_local2 == Teams.allies then
				self:animateToState( "CTF_atlas" )
			else
				self:animateToState( "CTF_sentinel" )
			end
		end
	end
	
	local f2_local3 = function ()
		if Game.GetPlayerstateClientnum() ~= Game.GetOmnvar( "ui_uplink_ball_carrier1" ) then
			self:animateToState( "hidden" )
		else
			self:animateToState( "visible" )
			self:animateToState( "BALL_carried" )
		end
	end
	
	local f2_local4 = function ()
		if Game.GetOmnvar( "ui_carrying_bomb" ) and (not MLG.IsMLGSpectator() or MLG.IsFollowing()) then
			self:animateToState( "visible" )
			self:animateToState( "BOMB_carried" )
		else
			self:animateToState( "hidden" )
		end
	end
	
	local f2_local5 = function ()
		if MLG.IsMLGSpectator() then
			local f6_local0 = Game.GetPlayerScoreInfo( Game.GetPlayerstateClientnum() )
			local f6_local1, f6_local2, f6_local3, f6_local4 = GetTextDimensions( f6_local0.name, CoD.TextSettings.TitleFontMediumBold.Font, CoD.TextSettings.TitleFontMediumLargeBold.Height )
			self:registerAnimationState( "move", {
				leftAnchor = true,
				rightAnchor = false,
				left = f6_local3 + 140 + self.offset,
				width = self.width
			} )
			self:animateToState( "move" )
		end
		local f6_local5 = GameX.GetGameMode()
		if f6_local5 == "ctf" then
			f2_local2()
		elseif f6_local5 == "ball" then
			f2_local3()
		elseif f6_local5 == "sd" or f6_local5 == "sr" then
			f2_local4()
		else
			self:animateToState( "hidden" )
		end
	end
	
	self:registerOmnvarHandler( "ui_ctf_status_changed", f2_local2 )
	self:registerOmnvarHandler( "ui_uplink_ball_carrier1", f2_local3 )
	self:registerOmnvarHandler( "ui_carrying_bomb", f2_local4 )
	self:registerEventHandler( "playerstate_client_changed", f2_local5 )
	self:setUseMotion( true )
	return self
end

LUI.MenuBuilder.registerType( "personalObjectiveHud", personalObjectiveHud )
LockTable( _M )
