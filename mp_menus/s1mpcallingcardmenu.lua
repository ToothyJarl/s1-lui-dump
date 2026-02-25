local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
ChallengeCategorySelectReference = require( "LUI.mp_menus.ChallengeCategorySelect" )
function CallingcardMenu( f1_arg0, f1_arg1 )
	f1_arg1.overrideContext = {}
	f1_arg1.overrideContext.File = "mp/callingCardNav.csv"
	f1_arg1.overrideContext.RequestAddMenuTarget = "CallingcardSubMenu"
	f1_arg1.overrideContext.subheader = "CHALLENGE_CALLINGCARD_SUBHEADER"
	f1_arg1.overrideContext.menuTitle = "MENU_CALLING_CARD_CAPS"
	f1_arg1.overrideContext.GetChallengeItems = GetCallingcards
	f1_arg1.overrideContext.ShowPreview = false
	return ChallengeCategorySelectReference.ChallengeCategoryMenu( f1_arg0, f1_arg1, childNum )
end

LUI.MenuBuilder.registerType( "CallingcardMenu", CallingcardMenu )
LockTable( _M )
