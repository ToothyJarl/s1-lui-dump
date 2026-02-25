Dlc = {
	CanPurchase = function ( f1_arg0, f1_arg1, f1_arg2 )
		local f1_local0 = false
		for f1_local4 in string.gmatch( f1_arg1, "([^;]+)" ) do
			if Engine.DLC_CanPurchase( f1_local4, f1_arg2 ) then
				f1_local0 = true
				break
			end
		end
		return f1_local0
	end,
	TryOpenStore = function ( f2_arg0, f2_arg1, f2_arg2 )
		if Engine.IsPC() then
			LUI.ComScore.LogStoreEntry( f2_arg0 )
			Engine.Exec( "xshowmarketplace" )
			return true
		elseif not Dlc.CanPurchase( f2_arg0, f2_arg1, f2_arg2 ) then
			return false
		end
		local f2_local0 = {}
		for f2_local4 in string.gmatch( f2_arg1, "([^;]+)" ) do
			f2_local0[#f2_local0 + 1] = Engine.DLC_GetPackName( f2_local4 )
		end
		return Dlc.TryOpenStoreForPackNames( f2_arg0, f2_local0, f2_arg2 )
	end,
	TryOpenStoreForPackNames = function ( f3_arg0, f3_arg1, f3_arg2 )
		if Engine.IsPC() then
			LUI.ComScore.LogStoreEntry( f3_arg0 )
			Engine.Exec( "xshowmarketplace" )
			return true
		end
		local f3_local0 = {}
		if f3_arg2 and Engine.DLC_CanPurchasePackName( "seasonpass" ) then
			f3_local0[#f3_local0 + 1] = "seasonpass"
		end
		for f3_local1 = #f3_arg1, 1, -1 do
			if f3_arg1[f3_local1] and f3_arg1[f3_local1] ~= "" then
				local f3_local4 = f3_arg1[f3_local1]
				local f3_local5 = false
				for f3_local6 = 1, #f3_local0, 1 do
					if f3_local0[f3_local6] == f3_local4 then
						f3_local5 = true
					end
				end
				if not f3_local5 and Engine.DLC_CanPurchasePackName( f3_arg1[f3_local1] ) then
					f3_local0[#f3_local0 + 1] = f3_local4
				end
			end
		end
		if #f3_local0 == 1 or not Store.IsOneClickPurchaseEnabled() then
			Sns.OpenStoreLinkConfirmPopup( f3_arg0, f3_local0[1], true )
		elseif #f3_local0 > 1 then
			local f3_local1 = Engine.GetLuiRoot()
			f3_local1:registerEventHandler( "igs_showProductPicker", function ( element, event )
				LUI.FlowManager.RequestAddMenu( nil, "store_multiple_options_popup", false, f3_arg0, false, {
					productData = event.productData,
					callback = function ( f5_arg0 )
						Sns.OpenStoreLinkConfirmPopup( f3_arg0, f5_arg0, true )
					end
				} )
				local f4_local0 = Engine.GetLuiRoot()
				f4_local0:registerEventHandler( "igs_showProductPicker", function ( element, event )
					
				end )
			end )
			Store.OneClickPurchase_ShowProductPicker( f3_arg0, f3_local0 )
		end
		return #f3_local0 > 0
	end
}
function ChoseDlcOptions( f7_arg0 )
	local f7_local0 = {}
	if f7_arg0.productData and f7_arg0.callback then
		for f7_local1 = 1, #f7_arg0.productData, 1 do
			local f7_local4 = f7_local1
			f7_local0[#f7_local0 + 1] = {
				type = "UIGenericButton",
				id = "dlc_button_" .. #f7_local0,
				properties = {
					style = GenericButtonSettings.Styles.GlassButton,
					substyle = GenericButtonSettings.Styles.GlassButton.SubStyles.Popup,
					button_text = f7_arg0.productData[f7_local4].productName,
					dlcName = f7_arg0.productData[f7_local4].dlcName,
					button_action_func = function ( f8_arg0, f8_arg1 )
						f7_arg0.callback( f7_arg0.productData[f7_local4].dlcName )
						LUI.FlowManager.RequestLeaveMenu( f8_arg0 )
					end
				}
			}
		end
	end
	return f7_local0
end

function store_multiple_options_popup()
	return {
		type = "generic_selectionList_popup",
		id = "store_multiple_options_popup_id",
		properties = {
			popup_title = Engine.Localize( "@LUA_MENU_CHOOSE_DLC" ),
			popup_width = 600,
			popup_childfeeder = ChoseDlcOptions,
			popup_showCancel = true
		}
	}
end

LUI.MenuBuilder.registerPopupDef( "store_multiple_options_popup", store_multiple_options_popup )
