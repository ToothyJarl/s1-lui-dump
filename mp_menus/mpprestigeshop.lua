local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function ShowUsePrestigePerformPermanentUnlockPopup()
	return {
		type = "generic_yesno_popup",
		properties = {
			message_text = Engine.Localize( "@LUA_MP_FRONTEND_PERMANENT_UNLOCK_TEXT" ),
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			yes_text = Engine.Localize( "@LUA_MENU_YES" ),
			no_text = Engine.Localize( "@LUA_MENU_NO" )
		}
	}
end

function ShowUsePrestigeTokenAlreadyUnlockedErrorPopup()
	return {
		type = "generic_confirmation_popup",
		properties = {
			popup_title = Engine.Localize( "@MENU_NOTICE" ),
			message_text = Engine.Localize( "MPUI_ALREADY_UNLOCKED" )
		}
	}
end

LUI.MenuBuilder.registerPopupDef( "show_use_prestige_perform_permanent_unlock_popup", ShowUsePrestigePerformPermanentUnlockPopup )
LUI.MenuBuilder.registerPopupDef( "show_use_prestige_token_already_unlocked_error_popup", ShowUsePrestigeTokenAlreadyUnlockedErrorPopup )
LockTable( _M )
