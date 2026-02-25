LUI.CacLauncherElement = InheritFrom( LUI.CacElement )
LUI.CacLauncherElement.Refresh = function ( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = f1_arg0.dataProvider( f1_arg1 )
	local f1_local1 = f1_arg0.props or {}
	if f1_local0.elementExpanded ~= f1_local1.elementExpanded then
		if f1_local0.elementExpanded then
			f1_arg0:animateToState( "expanded" )
			f1_arg0.width = f1_arg0.expandedWidth
			f1_arg0.height = f1_arg0.expandedHeight
		else
			f1_arg0:animateToState( "default" )
			f1_arg0.width = f1_arg0.defaultWidth
			f1_arg0.height = f1_arg0.defaultHeight
		end
		f1_arg0.inventoryCard:processEvent( {
			name = "refresh_image_states",
			size = math.min( f1_arg0.width, f1_arg0.height ) * 0.9
		} )
	end
	LUI.CacElement.Refresh( f1_arg0, f1_arg1, f1_arg2 )
end

LUI.CacLauncherElement.new = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5 )
	local f2_local0 = LUI.CacElement.new( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5 )
	f2_local0:setClass( LUI.CacLauncherElement )
	f2_local0:registerAnimationState( "expanded", CoD.CreateState( f2_arg0, f2_arg1, f2_arg0 + f2_arg2 * 2, f2_arg1 + f2_arg3, CoD.AnchorTypes.TopLeft ) )
	f2_local0.defaultWidth = f2_arg2
	f2_local0.defaultHeight = f2_arg3
	f2_local0.expandedWidth = f2_arg2 * 2
	f2_local0.expandedHeight = f2_arg3
	return f2_local0
end

