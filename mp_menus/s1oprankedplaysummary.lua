local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.OpRankedPlaySummary = InheritFrom( LUI.MenuTemplate )
OpRankedPlaySummaryGlobals = {
	DefaultProperties = {
		season_title_font = CoD.TextSettings.BodyFont,
		season_end_font = CoD.TextSettings.BodyFont24,
		season_title_color = Colors.white,
		season_end_color = Colors.white
	}
}
LUI.OpRankedPlaySummary.build = function ( f1_arg0, f1_arg1 )
	local f1_local0 = LUI.MenuTemplate.new( f1_arg0, {
		menu_title = "@LUA_MENU_RANKED_PLAY_SUMMARY_CAPS"
	} )
	f1_local0:setClass( LUI.OpRankedPlaySummary )
	f1_local0:PopulateMissingProps( f1_arg1 )
	f1_local0:ValidateProps( f1_arg1 )
	local f1_local1 = f1_local0.properties
	local self = LUI.UIText.new()
	self:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 100,
		alignment = LUI.Alignment.Center,
		font = f1_local1.season_title_font.Font,
		height = f1_local1.season_title_font.Height
	} )
	self:animateToState( "default" )
	local f1_local3 = LUI.UIText.new()
	f1_local3:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		rightAnchor = true,
		bottomAnchor = false,
		top = 100 + f1_local1.season_title_font.Height,
		alignment = LUI.Alignment.Center,
		font = f1_local1.season_end_font.Font,
		height = f1_local1.season_end_font.Height
	} )
	f1_local3:animateToState( "default" )
	local f1_local4 = LUI.RankedPlayWidget.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.None ), {
		ignore_match_data = true,
		controller = f1_local1.exclusiveController
	} )
	f1_local0.seasonTitle = self
	f1_local0.seasonEnd = f1_local3
	f1_local0.rankedPlayWidget = f1_local4
	f1_local0:addElement( f1_local0.seasonTitle )
	f1_local0:addElement( f1_local0.seasonEnd )
	f1_local0:addElement( f1_local0.rankedPlayWidget )
	f1_local0:Refresh()
	return f1_local0
end

LUI.OpRankedPlaySummary.PopulateMissingProps = function ( f2_arg0, f2_arg1 )
	if not f2_arg1 then
		f2_arg1 = {}
	end
	if not f2_arg0.properties then
		f2_arg0.properties = f2_arg1
	end
	for f2_local3, f2_local4 in pairs( OpRankedPlaySummaryGlobals.DefaultProperties ) do
		if f2_arg1[f2_local3] == nil then
			f2_arg1[f2_local3] = f2_local4
		end
	end
	f2_local0 = Engine.GetLuiRoot()
	if f2_local0:IsMenuInStack( "aar_summary_main" ) then
		f2_local1 = AAR.GetScopedData()
		f2_local2 = f2_arg1.exclusiveController
		if not f2_local2 then
			f2_local2 = f2_local1.exclusiveController
		end
		f2_arg1.exclusiveController = f2_local2
	elseif not f2_arg1.exclusiveController then
		f2_arg1.exclusiveController = Engine.GetFirstActiveController()
	end
end

LUI.OpRankedPlaySummary.ValidateProps = function ( f3_arg0, f3_arg1 )
	if f3_arg1 then
		assert( f3_arg1.exclusiveController, "OpRankedPlaySummary, Must provide a exclusiveController through itemProps" )
	end
end

LUI.OpRankedPlaySummary.RefreshButtonHelper = function ( f4_arg0 )
	LUI.ButtonHelperText.ClearHelperTextObjects( f4_arg0.help, {
		sides = "all"
	} )
	f4_arg0:AddBackButton()
end

LUI.OpRankedPlaySummary.Refresh = function ( f5_arg0 )
	local f5_local0 = f5_arg0.properties or {}
	local f5_local1 = f5_local0.exclusiveController
	f5_arg0.seasonTitle:setText( RankedPlay.GetCurrentSeason( f5_local1 ) )
	f5_arg0.seasonEnd:setText( RankedPlay.GetSeasonEndDate( f5_local1 ) )
	f5_arg0:RefreshButtonHelper()
end

LUI.MenuBuilder.registerType( "OpRankedPlaySummary", LUI.OpRankedPlaySummary.build )
LUI.FlowManager.RegisterStackPushBehaviour( "OpRankedPlaySummary", PersistentBackground.StackFunc( PersistentBackground.Variants.RankedPlayBackground ) )
LUI.FlowManager.RegisterStackResumeBehaviour( "OpRankedPlaySummary", PersistentBackground.StackFunc( PersistentBackground.Variants.RankedPlayBackground ) )
LockTable( _M )
