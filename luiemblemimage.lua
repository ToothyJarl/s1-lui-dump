LUI.UIEmblemImage = InheritFrom( LUI.UIElement )
LUI.UIEmblemImage.build = function ( f1_arg0, f1_arg1 )
	return LUI.UIEmblemImage.new()
end

LUI.UIEmblemImage.new = function ( f2_arg0 )
	local self = LUI.UIElement.new( f2_arg0 )
	self:setClass( LUI.UIEmblemImage )
	if self.setupUIEmblemImage then
		self:setupUIEmblemImage()
	end
	return self
end

LUI.UIEmblemImage.setImage = function ( f3_arg0, f3_arg1 )
	local f3_local0 = tonumber( Engine.TableLookup( EmblemIconTable.File, EmblemIconTable.Cols.Image, f3_arg1, EmblemIconTable.Cols.ID ) )
	if f3_local0 and f3_arg0.setEmblemId then
		f3_arg0:setEmblemId( f3_local0 )
	end
end

LUI.UIEmblemImage.id = "LUIEmblemImage"
