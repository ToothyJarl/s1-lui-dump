LUI.CacWildcardElement = InheritFrom( LUI.CacElement )
LUI.CacWildcardElement.Refresh = function ( f1_arg0, f1_arg1, f1_arg2 )
	local f1_local0 = f1_arg0.dataProvider( f1_arg1 )
	local f1_local1 = f1_arg0.props or {}
	if f1_local0.label ~= f1_local1.label then
		if f1_arg0.text then
			f1_arg0.text:setText( f1_local0.label )
		elseif f1_arg0.linkedLabel then
			f1_arg0.linkedLabel:setText( f1_local0.label )
			if f1_local0.elementDisabled then
				f1_arg0.linkedLabel:setAlpha( 0.5 )
			else
				f1_arg0.linkedLabel:setAlpha( 1 )
			end
		end
	end
	if f1_local0.subtitle ~= f1_local1.subtitle and f1_arg0.subtitle then
		f1_arg0.subtitle:setText( f1_local0.subtitle )
	end
	LUI.CacElement.RefreshButtonMessagingIcon( f1_arg0, f1_arg1, f1_local0, f1_local1 )
	LUI.CacElement.RefreshInventoryCard( f1_arg0, f1_arg1, f1_local0, f1_local1 )
	f1_arg0.props = f1_local0
	f1_arg0.overloaded = f1_arg2
end

LUI.CacWildcardElement.new = function ( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5 )
	local f2_local0 = LUI.CacElement.new( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5 )
	f2_local0:setClass( LUI.CacWildcardElement )
	return f2_local0
end

