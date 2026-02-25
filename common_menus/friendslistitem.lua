local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.FriendsListItem = InheritFrom( LUI.UIBackgroundPanel )
LUI.FriendsListItem.Width = CoD.DesignGridHelper( 10, 0.5 )
LUI.FriendsListItem.Height = 54
LUI.FriendsListItem.IconSize = LUI.FriendsListItem.Height
LUI.FriendsListItem.TextPadding = 4
LUI.FriendsListItem.SetHighlight = function ( f1_arg0, f1_arg1 )
	if f1_arg1 then
		f1_arg0.bg:animateToState( "focus" )
	else
		f1_arg0.bg:animateToState( "default" )
	end
end

LUI.FriendsListItem.Refresh = function ( f2_arg0, f2_arg1 )
	f2_arg0.data = f2_arg1
	local f2_local0 = CoD.CreateState( 0, 0, LUI.FriendsListItem.IconSize, LUI.FriendsListItem.IconSize, CoD.AnchorTypes.TopLeft )
	f2_local0.material = RegisterMaterial( Rank.GetRankIcon( f2_arg1.rank, f2_arg1.prestige, f2_arg1.rankIcons ) )
	f2_local0.alpha = 1
	f2_arg0.rankIcon:registerAnimationState( "default", f2_local0 )
	f2_arg0.rankIcon:animateToState( "default" )
	if Engine.IsCoopMPMode() then
		f2_arg0.name:setText( f2_arg1.gamertag )
	else
		f2_arg0.name:setText( f2_arg1.clantag .. " " .. f2_arg1.gamertag )
	end
	f2_arg0.presence:setText( f2_arg1.presence )
	if f2_arg0.emblem and Engine.EmblemsEnabled() and Engine.InFrontend() then
		f2_arg0.emblem:setupEmblem( EmblemDataSource.Profile, f2_arg1.xuid, f2_arg0.controller )
	end
end

LUI.FriendsListItem.new = function ( f3_arg0 )
	local f3_local0 = CoD.CreateState( 0, 0, LUI.FriendsListItem.Width, LUI.FriendsListItem.Height, CoD.AnchorTypes.TopLeft )
	f3_local0.alpha = 1
	local self = LUI.UIButton.new( f3_local0 )
	self:registerAnimationState( "default", f3_local0 )
	self:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:makeFocusable()
	self:setClass( LUI.FriendsListItem )
	self.controller = f3_arg0
	
	local bg = LUI.MenuGenericButtons.CommonButtonBackgroundFactory( {
		whiteMaterial = RegisterMaterial( "white" )
	} )
	self:addElement( bg )
	self.bg = bg
	
	bg:registerEventHandler( "button_up", nil )
	bg:registerEventHandler( "button_over", nil )
	self:addElement( LUI.MenuGenericButtons.FlatButtonBackgroundFactory( {} ) )
	self.rankIcon = LUI.UIImage.new()
	self:addElement( self.rankIcon )
	local f3_local3 = CoD.TextSettings.TitleFontSmall
	local f3_local4 = CoD.CreateState( LUI.FriendsListItem.IconSize, LUI.FriendsListItem.TextPadding, 0, f3_local3.Height + LUI.FriendsListItem.TextPadding, CoD.AnchorTypes.TopLeftRight )
	f3_local4.font = f3_local3.Font
	f3_local4.alignment = LUI.Alignment.Left
	f3_local4.color = Colors.white
	local f3_local5 = {}
	LUI.InheritCopy( f3_local5, f3_local4, true )
	f3_local5.color = Colors.generic_button_text_focus_color
	if Engine.IsPC() then
		local f3_local6 = LUI.UIStencilText.new( f3_local4, {
			fakeNoWrap = true
		} )
		self.name = f3_local6.text
		self.name:registerAnimationState( "over", {
			color = Colors.generic_button_text_focus_color
		} )
		self.name:registerEventHandler( "button_over", function ( element, event )
			self.name:animateToState( "over" )
		end )
		self.name:registerEventHandler( "button_up", function ( element, event )
			self.name:animateToState( "default" )
		end )
		self:addElement( f3_local6 )
	else
		self.name = LUI.UIText.new( f3_local4 )
		self.name:registerAnimationState( "up", f3_local4 )
		self.name:registerAnimationState( "over", f3_local5 )
		self.name:registerEventHandler( "button_over", function ( element, event )
			self.name:animateToState( "over" )
		end )
		self.name:registerEventHandler( "button_up", function ( element, event )
			self.name:animateToState( "up" )
		end )
		self:addElement( self.name )
	end
	local f3_local6 = CoD.TextSettings.TitleFontTiny
	local f3_local7 = CoD.CreateState( LUI.FriendsListItem.IconSize, -f3_local6.Height - LUI.FriendsListItem.TextPadding, 0, -LUI.FriendsListItem.TextPadding, CoD.AnchorTypes.BottomLeftRight )
	f3_local7.font = f3_local6.Font
	f3_local7.alignment = LUI.Alignment.Left
	f3_local7.color = Colors.grey_75
	local f3_local8 = {}
	LUI.InheritCopy( f3_local8, f3_local7, true )
	f3_local8.color = Colors.generic_button_text_focus_color
	self.presence = LUI.UIText.new( f3_local7 )
	self.presence:registerAnimationState( "up", f3_local7 )
	self.presence:registerAnimationState( "over", f3_local8 )
	self.presence:registerEventHandler( "button_over", function ( element, event )
		self.presence:animateToState( "over" )
	end )
	self.presence:registerEventHandler( "button_up", function ( element, event )
		self.presence:animateToState( "up" )
	end )
	self:addElement( self.presence )
	if Engine.EmblemsEnabled() and Engine.InFrontend() then
		self.emblem = LUI.UIElement.new( CoD.CreateState( -LUI.FriendsListItem.IconSize, 0, 0, LUI.FriendsListItem.IconSize, CoD.AnchorTypes.TopRight ) )
		self:addElement( self.emblem )
	end
	return self
end

LockTable( _M )
