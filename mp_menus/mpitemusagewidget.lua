local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = 0
f0_local1 = {
	doubleXPExpiry = 0,
	doubleLPExpiry = 0,
	doubleXPScale = 1
}
function SetSecondaryControllerInfo( f1_arg0, f1_arg1, f1_arg2 )
	f0_local1.doubleXPExpiry = f1_arg0
	f0_local1.doubleLPExpiry = f1_arg1
	f0_local1.doubleXPScale = f1_arg2
end

function UpdateSecondaryControllerInfo( f2_arg0, f2_arg1 )
	local f2_local0 = FindSecondaryController()
	if f2_local0 ~= nil then
		local f2_local1 = Engine.Inventory_GetDoubleXPExpiryDuration( f2_local0 )
		local f2_local2 = Engine.Inventory_GetDoubleLPExpiryDuration( f2_local0 )
		local f2_local3 = Engine.GetDvarInt( "scr_xpscale" )
		local f2_local4 = f2_arg0:getChildById( "item_usage_widget_list_right" )
		if f2_local4 ~= nil and (f0_local1.doubleXPExpiry ~= f2_local1 or f0_local1.doubleLPExpiry ~= f2_local2 or f0_local1.doubleXPScale ~= f2_local3) then
			SetSecondaryControllerInfo( f2_local1, f2_local2, f2_local3 )
			clearList( f2_local4 )
			AddElement( f2_local1, Cac.GetXpImage( f2_local1, f2_local3 ), f2_local4, f2_local3 )
			AddElement( f2_local2, "item_usage_reward_double_lp", f2_local4 )
		end
	end
end

function AddElement( f3_arg0, f3_arg1, f3_arg2, f3_arg3 )
	local f3_local0, f3_local1 = nil
	local f3_local2 = tonumber( f3_arg0 )
	if f3_local2 and f3_local2 > 0 then
		f3_arg2:addElement( item_usage_widget_element( Engine.FormatTimeHoursMinutesSeconds( f3_local2 ), f3_arg1 ) )
	elseif f3_arg3 and f3_arg3 >= 2 then
		f3_arg2:addElement( item_usage_widget_element( f3_local0, f3_arg1 ) )
	end
end

function PopulatePrimaryItemUsageWidgetList( f4_arg0, f4_arg1, f4_arg2, f4_arg3 )
	local f4_local0 = Engine.Inventory_GetDoubleXPExpiryDuration( f4_arg3 )
	local f4_local1 = Engine.Inventory_GetDoubleLPExpiryDuration( f4_arg3 )
	local f4_local2 = Engine.GetDvarInt( "scr_xpscale" )
	AddElement( f4_local0, Cac.GetXpImage( f4_local0, f4_local2 ), f4_arg2, f4_local2 )
	AddElement( f4_local1, "item_usage_reward_double_lp", f4_arg2 )
end

function clearList( f5_arg0 )
	while f5_arg0:getFirstChild() do
		LUI.UIHorizontalList.RemoveElement( f5_arg0, f5_arg0:getFirstChild() )
	end
end

function GetActiveCountrollersCount()
	local f6_local0 = Engine.GetMaxControllerCount()
	local f6_local1 = 0
	for f6_local2 = 0, f6_local0 - 1, 1 do
		if Engine.HasActiveLocalClient( f6_local2 ) then
			f6_local1 = f6_local1 + 1
		end
	end
	return f6_local1
end

function UpdateItemUsageWidget( f7_arg0, f7_arg1 )
	if GetActiveCountrollersCount() ~= f0_local0 then
		ItemUsageWidgetCreate( f7_arg0, f7_arg1 )
	end
	UpdateSecondaryControllerInfo( f7_arg0, f7_arg1 )
end

function FindSecondaryController()
	local f8_local0 = nil
	local f8_local1 = Engine.GetFirstActiveController()
	local f8_local2 = Engine.GetMaxControllerCount()
	if GetActiveCountrollersCount() > 1 then
		for f8_local3 = 0, f8_local2 - 1, 1 do
			if Engine.HasActiveLocalClient( f8_local3 ) and f8_local1 ~= f8_local3 then
				f8_local0 = f8_local3
				break
			end
		end
	end
	return f8_local0
end

function UpdatePrimaryControllerInfo( f9_arg0, f9_arg1 )
	PopulatePrimaryItemUsageWidgetList( f9_arg0, f9_arg1, f9_arg0:getChildById( "item_usage_widget_list_left" ), Engine.GetFirstActiveController() )
end

function ItemUsageWidgetCreate( f10_arg0, f10_arg1 )
	local f10_local0 = f10_arg0:getChildById( "item_usage_widget_list_left" )
	local f10_local1 = f10_arg0:getChildById( "item_usage_widget_list_right" )
	if f10_local0 ~= nil and f10_local1 ~= nil then
		clearList( f10_local0 )
		clearList( f10_local1 )
		SetSecondaryControllerInfo( 0, 0, 1 )
		UpdatePrimaryControllerInfo( f10_arg0, f10_arg1 )
		UpdateSecondaryControllerInfo( f10_arg0, f10_arg1 )
		f0_local0 = GetActiveCountrollersCount()
	end
end

function item_usage_widget_element( f11_arg0, f11_arg1 )
	local f11_local0 = 40
	local self = LUI.UIElement.new( CoD.CreateState( 0, 0, 160, f11_local0, CoD.AnchorTypes.TopLeft ) )
	local f11_local2 = LUI.UIImage.new()
	f11_local2:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		height = f11_local0,
		width = f11_local0,
		left = 0,
		material = RegisterMaterial( f11_arg1 )
	} )
	f11_local2:animateToState( "default" )
	self:addElement( f11_local2 )
	if f11_arg0 ~= nil then
		local f11_local3 = CoD.TextSettings.TitleFontSmall
		local f11_local4, f11_local5, f11_local6, f11_local7 = GetTextDimensions( f11_arg0, f11_local3.Font, f11_local3.Height )
		local f11_local8 = (f11_local5 - f11_local7) / 2
		local f11_local9 = 4
		local f11_local10 = CoD.CreateState( 45, f11_local9 + -f11_local8, 0, f11_local9 + f11_local8, CoD.AnchorTypes.Left )
		f11_local10.font = f11_local3.Font
		f11_local10.color = Colors.generic_button_text_focus_color
		local f11_local11 = LUI.UIText.new( f11_local10 )
		f11_local11:setText( f11_arg0 )
		self:addElement( f11_local11 )
	end
	return self
end

function InitItemUsageWidget()
	f0_local0 = 0
	SetSecondaryControllerInfo( 0, 0, 1 )
end

function item_usage_widget()
	return {
		type = "UIElement",
		id = "item_usage_widget_id",
		states = {
			default = {
				leftAnchor = true,
				rightAnchor = true,
				topAnchor = true,
				bottomAnchor = false,
				left = 0,
				right = 0,
				top = 511,
				bottom = 0
			},
			offset = {
				top = 378
			}
		},
		handlers = {
			menu_create = InitItemUsageWidget,
			update_item_usage_widget = UpdateItemUsageWidget
		},
		children = {
			{
				type = "UIHorizontalList",
				id = "item_usage_widget_list_left",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 0,
						right = 0,
						top = 0,
						bottom = 0,
						alignment = LUI.Alignment.Left
					}
				}
			},
			{
				type = "UIHorizontalList",
				id = "item_usage_widget_list_right",
				states = {
					default = {
						leftAnchor = true,
						rightAnchor = true,
						topAnchor = true,
						bottomAnchor = true,
						left = 838,
						right = 0,
						top = 0,
						bottom = 0,
						alignment = LUI.Alignment.Left
					}
				}
			},
			{
				type = "UITimer",
				id = "item_usage_widget_list_timer_id",
				properties = {
					event = "update_item_usage_widget",
					interval = 500,
					disposable = false
				}
			}
		}
	}
end

LUI.MenuBuilder.registerDef( "item_usage_widget", item_usage_widget )
LUI.MenuBuilder.registerType( "item_usage_widget_element", item_usage_widget_element )
LockTable( _M )
