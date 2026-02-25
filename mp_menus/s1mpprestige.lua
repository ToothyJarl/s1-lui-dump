local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
function PrestigeModePopup( f1_arg0, f1_arg1 )
	LUI.FlowManager.RequestPopupMenu( f1_arg0, "prestige_reset", false, f1_arg1.controller )
end

function PrestigeModeButtonRefresh( f2_arg0, f2_arg1 )
	if not IsPrestigeModeAvailable( f2_arg1.controller ) then
		f2_arg0:processEvent( {
			name = "disable",
			dispatchChildren = true
		} )
		local f2_local0 = f2_arg0:getParent()
		f2_local0:processEvent( {
			name = "gain_focus",
			immediate = true,
			dispatchChildren = true
		} )
	end
end

function PrestigeDetailPane( f3_arg0 )
	local f3_local0 = 180
	local f3_local1 = 180
	local f3_local2 = 10
	local f3_local3 = CoD.TextSettings.BodyFont
	local f3_local4 = CoD.TextSettings.BodyFontSmall
	local f3_local5 = 364
	local f3_local6 = f3_local5 + f3_local3.Height + 10
	local self = LUI.UIElement.new( CoD.CreateState( 300, 80, 1000, 540, CoD.AnchorTypes.TopLeft ) )
	self.id = "category_detail_pane"
	self:addElement( LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) ) )
	local f3_local8 = CoD.CreateState( 0, f3_local2, 0, f3_local5 - f3_local2, CoD.AnchorTypes.TopLeftRight )
	f3_local8.spacing = f3_local2
	f3_local8.alignment = LUI.Alignment.Center
	f3_local8.verticalAlignment = LUI.Alignment.Center
	local f3_local9 = LUI.UIVerticalList.new( f3_local8 )
	self:addElement( f3_local9 )
	local f3_local10 = LUI.UIImage.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.Top ) )
	f3_local10.id = "prestige_top_image_id"
	f3_local10:registerEventHandler( "update_detail_pane", function ( element, event )
		local f4_local0 = event.image1Width or f3_local0
		local f4_local1 = CoD.CreateState( -f4_local0 / 2, 0, f4_local0 / 2, event.image1Height or f3_local1, CoD.AnchorTypes.Top )
		f4_local1.material = RegisterMaterial( event.image1 or "white" )
		element:registerAnimationState( "default", f4_local1 )
		element:animateToState( "default" )
	end )
	f3_local9:addElement( f3_local10 )
	f3_local8 = CoD.CreateState( 0, f3_local5, 0, f3_local5 + f3_local3.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local8.font = f3_local3.Font
	f3_local8.alignment = LUI.Alignment.Center
	local f3_local11 = LUI.UIText.new( f3_local8 )
	f3_local11.id = "prestige_header_id"
	f3_local11:registerEventHandler( "update_detail_pane", function ( element, event )
		element:setText( Engine.Localize( event.header ) )
	end )
	self:addElement( f3_local11 )
	f3_local8 = CoD.CreateState( 0, f3_local6, 0, f3_local6 + f3_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f3_local8.font = f3_local4.Font
	f3_local8.alignment = LUI.Alignment.Center
	local f3_local12 = LUI.UIText.new( f3_local8 )
	f3_local12.id = "prestige_subheader_id"
	f3_local12:registerEventHandler( "update_detail_pane", function ( element, event )
		element:setText( Engine.Localize( event.subheader ) )
	end )
	self:addElement( f3_local12 )
	return self
end

function PrestigeMenu( f7_arg0, f7_arg1 )
	local f7_local0 = LUI.MenuTemplate.new( f7_arg0, {
		menu_title = "@LUA_MENU_PRESTIGE_CAPS"
	} )
	local f7_local1 = f7_arg1.exclusiveController
	if not f7_local1 then
		f7_local1 = Engine.GetFirstActiveController()
	end
	local f7_local2 = CombatRecord.GetRankInfo( f7_local1 )
	local f7_local3 = "@MPUI_PRESTIGE_MODE"
	local f7_local4 = f7_local2.prestige + 1
	if f7_local2.prestige >= Rank.GetMasterPrestigeLevel() then
		f7_local3 = "@MPUI_MASTER_PRESTIGE_MODE"
		f7_local4 = AAR.PrestigeToGrandMasterPrestigeLevel( f7_local4 )
	end
	local f7_local5 = f7_local0:AddButton( f7_local3, PrestigeModePopup, not IsPrestigeModeAvailable( f7_local1 ) )
	f7_local5:registerEventHandler( "prestige_mode_reset", PrestigeModeButtonRefresh )
	f7_local0:addElement( PrestigeDetailPane( f7_arg1 ) )
	local f7_local6 = nil
	local f7_local7 = Engine.Localize( f7_local3 )
	local f7_local8 = ""
	local f7_local9 = defaultImageWidth
	local f7_local10 = defaultImageHeight
	if not IsPrestigeModeAvailable( f7_local1 ) then
		f7_local6 = "s1_icon_locked_full"
		f7_local9 = 120
		f7_local10 = 120
		if f7_local2.prestige >= Lobby.GetMaxPrestigeLevel() then
			f7_local8 = Engine.Localize( "MENU_COMPLETED" )
		else
			f7_local8 = Engine.Localize( "LUA_MP_FRONTEND_PRESTIGE_SUBHEADER", Rank.GetMaxRank() + 1 )
		end
	else
		f7_local6 = Rank.GetRankIcon( 1, f7_local2.prestige + 1 )
		f7_local8 = Engine.Localize( f7_local2.prestige and "LUA_MP_FRONTEND_PRESTIGE_SUBHEADER_PROGRESS" or "LUA_MP_FRONTEND_MASTER_PRESTIGE_SUBHEADER_PROGRESS", f7_local4 )
	end
	local f7_local11 = {
		name = "update_detail_pane",
		image1 = f7_local6,
		header = f7_local7 or "",
		subheader = f7_local8 or ""
	}
	if f7_local6 and f7_local6 ~= "" then
		f7_local11.image1 = f7_local6
	end
	if f7_local9 and f7_local9 ~= "" then
		f7_local11.image1Width = f7_local9
	end
	if f7_local10 and f7_local10 ~= "" then
		f7_local11.image1Height = f7_local10
	end
	f7_local0:processEvent( f7_local11 )
	f7_local0:AddBackButton()
	return f7_local0
end

LUI.MenuBuilder.registerType( "PrestigeMenu", PrestigeMenu )
LUI.FlowManager.RegisterStackPushBehaviour( "PrestigeMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.PrestigeBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "PrestigeMenu", PersistentBackground.StackFunc( PersistentBackground.Variants.PrestigeBackground ) )
LockTable( _M )
