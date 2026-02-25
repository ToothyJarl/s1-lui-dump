local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function CaoSlotOnSelect( f1_arg0, f1_arg1 )
	LUI.FlowManager.RequestAddMenu( f1_arg0, "CaoEdit", true, Cac.GetSelectedControllerIndex(), false, {
		menuIndex = f1_arg1,
		slot = f1_arg0.slot
	} )
end

function CaoSlot( f2_arg0, f2_arg1 )
	local f2_local0 = f2_arg1.slot
	local f2_local1 = LUI.MenuTemplate.new( f2_arg0, {
		menu_title = Engine.ToUpperCase( Engine.Localize( Cao.GetCollectionName( f2_local0 ) ) )
	} )
	f2_local1.slot = f2_local0
	for f2_local2 = CaoMenu.OutfitStartIndex, #CaoMenu.Data, 1 do
		local f2_local5 = f2_local2
		f2_local1:AddButton( CaoMenu.Data[f2_local5].Label, function ( f3_arg0, f3_arg1 )
			CaoSlotOnSelect( f2_local1, f2_local5 )
		end )
	end
	if Engine.GetOnlineGame() and not Engine.InLobby() then
		f2_local1:AddSpacing( 32 )
		local f2_local2 = f2_local1:AddStoreButton( nil, nil, true )
		if f2_local2 then
			f2_local2:setDisabledRefreshRate( 500 )
		end
	end
	f2_local1:AddBackButton()
	return f2_local1
end

LUI.MenuBuilder.registerType( "CaoSlot", CaoSlot )
LUI.FlowManager.RegisterStackPushBehaviour( "CaoSlot", PersistentBackground.StackFunc( nil ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "CaoSlot", PersistentBackground.StackFunc( nil ) )
LockTable( _M )
