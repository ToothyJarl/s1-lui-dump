local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.MPLobbyMapVoteButton = InheritFrom( LUI.UIElement )
LUI.MPLobbyMapVoteButton.Font = TitleFontSmall
LUI.MPLobbyMapVoteButton.Refresh = function ( f1_arg0, f1_arg1, f1_arg2 )
	f1_arg0.leftText:setText( f1_arg1 )
	f1_arg0.rightText:setText( f1_arg2 )
end

LUI.MPLobbyMapVoteButton.SetColor = function ( f2_arg0, f2_arg1 )
	local f2_local0 = LUI.MPLobbyMapVoteButton.Font.Height / 2
	local f2_local1 = CoD.CreateState( 10, -f2_local0, 0, f2_local0, CoD.AnchorTypes.LeftRight )
	f2_local1.font = LUI.MPLobbyMapVoteButton.Font.Font
	f2_local1.color = f2_arg1
	f2_local1.alignment = LUI.HorizontalAlignment.Left
	f2_arg0.leftText:registerAnimationState( "default", f2_local1 )
	f2_arg0.leftText:animateToState( "default" )
	local f2_local2 = CoD.CreateState( 0, -f2_local0, -10, f2_local0, CoD.AnchorTypes.LeftRight )
	f2_local2.font = LUI.MPLobbyMapVoteButton.Font.Font
	f2_local2.color = f2_arg1
	f2_local2.alignment = LUI.HorizontalAlignment.Right
	f2_arg0.rightText:registerAnimationState( "default", f2_local2 )
	f2_arg0.rightText:animateToState( "default" )
end

LUI.MPLobbyMapVoteButton.new = function ()
	local self = LUI.UIButton.new( CoD.CreateState( 0, 0, 0, 33.33, CoD.AnchorTypes.TopLeftRight ) )
	self:setClass( LUI.MPLobbyMapVoteButton )
	self:makeFocusable()
	
	local fill = LUI.UIImage.new()
	fill.id = "fill"
	local f3_local2 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f3_local2.alpha = 0
	local f3_local3 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f3_local3.material = RegisterMaterial( "white" )
	f3_local3.alpha = 0.25
	fill:registerAnimationState( "up", f3_local2 )
	fill:registerAnimationState( "over", f3_local3 )
	fill:registerEventHandler( "button_over", MBh.AnimateToState( "over", 0 ) )
	fill:registerEventHandler( "button_up", MBh.AnimateToState( "up", 250, true ) )
	self:addElement( fill )
	self.fill = fill
	
	local leftText = LUI.UIText.new()
	leftText.id = "leftText"
	self:addElement( leftText )
	self.leftText = leftText
	
	local rightText = LUI.UIText.new()
	rightText.id = "rightText"
	self:addElement( rightText )
	self.rightText = rightText
	
	local f3_local6 = LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" )
	f3_local6.id = "border_highlight"
	self:addElement( f3_local6 )
	return self
end

LockTable( _M )
