LUI.UISimpleTextInternals = InheritFrom( LUI.UIText )
LUI.UISimpleTextInternals.build = function ( f1_arg0, f1_arg1 )
	return LUI.UISimpleTextInternals.new()
end

LUI.UISimpleTextInternals.buildProperties = function ( f2_arg0 )
	local f2_local0 = assert
	local f2_local1 = f2_arg0
	local f2_local2 = f2_arg0.properties
	if f2_local2 then
		f2_local2 = f2_local1 and f2_arg0.properties.text
	end
	f2_local0( f2_local2 )
	LUI.UISimpleTextInternals.updateProperties( f2_arg0, f2_arg0.properties, f2_arg0.properties.text )
end

LUI.UISimpleTextInternals.new = function ( f3_arg0 )
	local self = LUI.UIElement.new( f3_arg0 )
	self:setClass( LUI.UISimpleTextInternals )
	self:setupUIText()
	return self
end

LUI.UISimpleTextInternals.setText = function ( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5, f4_arg6 )
	assert( f4_arg1 )
	LUI.UIText.setText( f4_arg0, f4_arg1, f4_arg2, f4_arg3, f4_arg4, f4_arg5, f4_arg6 )
end

LUI.UISimpleTextInternals.updateProperties = function ( f5_arg0, f5_arg1, f5_arg2 )
	local f5_local0 = assert
	local f5_local1 = f5_arg1.font
	if f5_local1 then
		f5_local1 = f5_arg1.font.Height
	end
	f5_local0( f5_local1 )
	if f5_arg1.horizontalIndent == nil then
		f5_arg1.horizontalIndent = 0
	end
	if f5_arg1.verticalIndent == nil then
		f5_arg1.verticalIndent = 0
	end
	assert( f5_arg1.horizontalAlignment ~= LUI.HorizontalAlignment.Full )
	if f5_arg1.horizontalAlignment == LUI.HorizontalAlignment.Right then
		if f5_arg1.width == nil then
			f5_arg1.leftAnchor = true
			f5_arg1.rightAnchor = true
			f5_arg1.left = 0
			f5_arg1.right = -f5_arg1.horizontalIndent
		else
			f5_arg1.leftAnchor = false
			f5_arg1.rightAnchor = true
			f5_arg1.left = -f5_arg1.horizontalIndent - f5_arg1.width
			f5_arg1.right = -f5_arg1.horizontalIndent
		end
	elseif f5_arg1.horizontalAlignment == LUI.HorizontalAlignment.Center then
		if f5_arg1.width == nil then
			f5_arg1.leftAnchor = true
			f5_arg1.rightAnchor = true
			f5_arg1.left = 0
			f5_arg1.right = 0
		else
			f5_arg1.leftAnchor = false
			f5_arg1.rightAnchor = false
			f5_arg1.left = -f5_arg1.width / 2
			f5_arg1.right = f5_arg1.width / 2
		end
	elseif f5_arg1.width == nil then
		f5_arg1.leftAnchor = true
		f5_arg1.rightAnchor = true
		f5_arg1.left = f5_arg1.horizontalIndent
		f5_arg1.right = 0
	else
		f5_arg1.leftAnchor = true
		f5_arg1.rightAnchor = false
		f5_arg1.left = f5_arg1.horizontalIndent
		f5_arg1.right = f5_arg1.horizontalIndent + f5_arg1.width
	end
	assert( f5_arg1.verticalAlignment ~= LUI.VerticalAlignment.Full )
	if f5_arg1.verticalAlignment == LUI.VerticalAlignment.Bottom then
		f5_arg1.topAnchor = false
		f5_arg1.bottomAnchor = true
		f5_arg1.top = -f5_arg1.verticalIndent - f5_arg1.font.Height
		f5_arg1.bottom = -f5_arg1.verticalIndent
	elseif f5_arg1.verticalAlignment == LUI.VerticalAlignment.Middle then
		f5_arg1.topAnchor = false
		f5_arg1.bottomAnchor = false
		f5_arg1.top = -f5_arg1.font.Height / 2
		f5_arg1.bottom = f5_arg1.font.Height / 2
	else
		f5_arg1.topAnchor = true
		f5_arg1.bottomAnchor = false
		f5_arg1.top = f5_arg1.verticalIndent
		f5_arg1.bottom = f5_arg1.verticalIndent + f5_arg1.font.Height
	end
end

