local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
ShowPreview = not Engine.IsCurrentGen()
PreviewItemLimit = 8
function CategoryDetailPane( f1_arg0 )
	local f1_local0 = 180
	local f1_local1 = 180
	local f1_local2 = 10
	local f1_local3 = CoD.TextSettings.BodyFont
	local f1_local4 = CoD.TextSettings.BodyFontSmall
	local f1_local5 = 364
	local f1_local6 = f1_local5 + f1_local3.Height + 10
	local self = LUI.UIElement.new( CoD.CreateState( 360, 80, 1000, 540, CoD.AnchorTypes.TopLeft ) )
	self.id = "category_detail_pane"
	self:addElement( LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) ) )
	local f1_local8 = CoD.CreateState( 0, f1_local2, 0, f1_local5 - f1_local2, CoD.AnchorTypes.TopLeftRight )
	f1_local8.spacing = f1_local2
	f1_local8.alignment = LUI.Alignment.Center
	f1_local8.verticalAlignment = LUI.Alignment.Center
	local f1_local9 = LUI.UIVerticalList.new( f1_local8 )
	self:addElement( f1_local9 )
	local f1_local10 = LUI.UIImage.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.Top ) )
	f1_local10.id = "challenge_category_top_image_id"
	f1_local10:registerEventHandler( "update_detail_pane", function ( element, event )
		local f2_local0 = event.image1Width or f1_local0
		local f2_local1 = CoD.CreateState( -f2_local0 / 2, 0, f2_local0 / 2, event.image1Height or f1_local1, CoD.AnchorTypes.Top )
		f2_local1.material = RegisterMaterial( event.image1 or "white" )
		element:registerAnimationState( "default", f2_local1 )
		element:animateToState( "default" )
	end )
	f1_local9:addElement( f1_local10 )
	local f1_local11 = LUI.UIImage.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.Top ) )
	f1_local11.id = "challenge_category_bottom_image_id"
	f1_local11:registerEventHandler( "update_detail_pane", function ( element, event )
		if event.image2 then
			local f3_local0 = event.image2Width or f1_local0
			local f3_local1 = CoD.CreateState( -f3_local0 / 2, 0, f3_local0 / 2, event.image2Height or f1_local1, CoD.AnchorTypes.Top )
			f3_local1.material = RegisterMaterial( event.image2 )
			element:registerAnimationState( "default", f3_local1 )
			element:animateToState( "default" )
		else
			element:registerAnimationState( "default", CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.Top ) )
			element:animateToState( "default" )
		end
	end )
	f1_local9:addElement( f1_local11 )
	f1_local8 = CoD.CreateState( 0, f1_local5, 0, f1_local5 + f1_local3.Height, CoD.AnchorTypes.TopLeftRight )
	f1_local8.font = f1_local3.Font
	f1_local8.alignment = LUI.Alignment.Center
	local f1_local12 = LUI.UIText.new( f1_local8 )
	f1_local12.id = "challenge_category_header_id"
	f1_local12:registerEventHandler( "update_detail_pane", function ( element, event )
		element:setText( Engine.Localize( event.header ) )
	end )
	self:addElement( f1_local12 )
	f1_local8 = CoD.CreateState( 0, f1_local6, 0, f1_local6 + f1_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f1_local8.font = f1_local4.Font
	f1_local8.alignment = LUI.Alignment.Center
	local f1_local13 = LUI.UIText.new( f1_local8 )
	f1_local13.id = "challenge_category_subheader_id"
	f1_local13:registerEventHandler( "update_detail_pane", function ( element, event )
		local f5_local0 = "CHALLENGE_CATEGORY_SUBHEADER"
		if f1_arg0.overrideContext and f1_arg0.overrideContext.subheader then
			f5_local0 = f1_arg0.overrideContext.subheader
		end
		element:setText( Engine.Localize( f5_local0, Engine.Localize( event.header ) ) )
	end )
	self:addElement( f1_local13 )
	return self
end

function ChallengeCategoryMenu( f6_arg0, f6_arg1, f6_arg2 )
	local f6_local0 = f6_arg1.parentCategory
	local f6_local1 = (f6_arg1.subCategoryDepth or 0) + 1
	local f6_local2 = f6_arg1.title or "LUA_MENU_CHALLENGES"
	if f6_arg1.overrideContext and f6_arg1.overrideContext.menuTitle then
		f6_local2 = f6_arg1.overrideContext.menuTitle
	end
	local f6_local3 = ShowPreview
	if f6_arg1.overrideContext and f6_arg1.overrideContext.ShowPreview ~= nil then
		f6_local3 = f6_arg1.overrideContext.ShowPreview
	end
	local f6_local4 = LUI.MenuTemplate.new( f6_arg0, {
		menu_title = f6_local2,
		uppercase_title = true
	} )
	f6_local4.id = "ChallengeCategorySelect_root"
	local f6_local5 = 0
	local f6_local6 = ChallengeCategoryNavTable.File
	if f6_arg1.overrideContext and f6_arg1.overrideContext.File then
		f6_local6 = f6_arg1.overrideContext.File
		while Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Ref ) ~= "" do
			local detailPane = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Parent )
			if not (f6_local0 or detailPane ~= "") or detailPane == f6_local0 then
				local f6_local8 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Ref )
				local f6_local9 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Name )
				local f6_local10 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Filter )
				local f6_local11 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Image1 )
				local f6_local12 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Image1Width )
				local f6_local13 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Image1Height )
				local f6_local14 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Image2 )
				local f6_local15 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Image2Width )
				local f6_local16 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.Image2Height )
				local f6_local17 = Engine.TableLookupByRow( f6_local6, f6_local5, ChallengeCategoryNavTable.Cols.HideWhenEmpty )
				local f6_local18 = true
				local f6_local19 = false
				if f6_local17 == "1" and f6_arg1.overrideContext and f6_arg1.overrideContext.GetChallengeItems and #f6_arg1.overrideContext.GetChallengeItems( f6_arg1.exclusiveController, f6_local10 ) == 0 then
					f6_local19 = true
				end
				if f6_local10 == "daily_challenges" then
					f6_local18 = GetActiveDailyChallenge( f6_arg1.exclusiveController ) ~= nil
				end
				local f6_local20 = Engine.TableLookup( StatsTable.File, StatsTable.Cols.Name, f6_local9, StatsTable.Cols.Ref )
				if f6_local20 ~= nil and f6_local20 ~= "" then
					local f6_local21, f6_local22, f6_local23 = Cac.GetItemLockState( f6_arg1.exclusiveController, nil, f6_local20, true )
					if f6_local22 == Cac.ItemLockStatus.BaseWeaponKillswitched then
						f6_local18 = false
					end
				end
				if f6_local18 then
					if f6_local11 ~= "" then
						Engine.CacheMaterial( RegisterMaterial( f6_local11 ) )
					end
					if f6_local14 ~= "" then
						Engine.CacheMaterial( RegisterMaterial( f6_local14 ) )
					end
					local f6_local21 = f6_local4:AddButton( Engine.Localize( f6_local9 ), function ( f7_arg0, f7_arg1 )
						local f7_local0 = nil
						local f7_local1 = {
							parentCategory = f6_local8,
							subCategoryDepth = f6_local1,
							filter = f6_local10,
							title = f6_local9
						}
						if f6_local10 and f6_local10 ~= "" then
							f7_local0 = "ChallengeMenu"
						else
							f7_local0 = "ChallengeSubCategoryMenu" .. f6_local1
						end
						if f6_arg1.overrideContext and f6_arg1.overrideContext.RequestAddMenuTarget then
							f7_local0 = f6_arg1.overrideContext.RequestAddMenuTarget
						end
						LUI.FlowManager.RequestAddMenu( f7_arg0, f7_local0, true, f7_arg1.controller, false, f7_local1 )
					end, f6_local19 )
					local f6_local22 = function ( f8_arg0, f8_arg1 )
						local f8_local0 = {
							name = "update_detail_pane",
							header = f6_local9
						}
						if f6_local11 and f6_local11 ~= "" then
							f8_local0.image1 = f6_local11
						end
						if f6_local12 and f6_local12 ~= "" then
							f8_local0.image1Width = f6_local12
						end
						if f6_local13 and f6_local13 ~= "" then
							f8_local0.image1Height = f6_local13
						end
						if f6_local14 and f6_local14 ~= "" then
							f8_local0.image2 = f6_local14
						end
						if f6_local15 and f6_local15 ~= "" then
							f8_local0.image2Width = f6_local15
						end
						if f6_local16 and f6_local16 ~= "" then
							f8_local0.image2Height = f6_local16
						end
						f6_local4:processEvent( f8_local0 )
						if f6_local10 and f6_local10 ~= "" and f6_local3 then
							if f6_local4.challengeGrid then
								f6_local4.challengeGrid:close()
								f6_local4.challengeGrid = nil
								collectgarbage( "collect" )
							end
							f6_local4.detailPane:hide()
							
							local challengeGrid = LUI.ChallengeMenu.ChallengeGrid( f6_local4, f6_local10, f6_arg1.exclusiveController, false, PreviewItemLimit )
							f6_local4:addElement( challengeGrid )
							f6_local4.challengeGrid = challengeGrid
							
						else
							f6_local4.detailPane:show()
							if f6_local4.challengeGrid then
								f6_local4.challengeGrid:close()
								f6_local4.challengeGrid = nil
							end
						end
					end
					
					f6_local21:registerEventHandler( "button_over", f6_local22 )
					f6_local21:registerEventHandler( "button_over_disable", f6_local22 )
				end
			end
			f6_local5 = f6_local5 + 1
		end
		local detailPane = CategoryDetailPane( f6_arg1 )
		f6_local4:addElement( detailPane )
		f6_local4.detailPane = detailPane
		
		f6_local4:AddHelp( LUI.ButtonHelperText.CommonEvents.addBackButton, MBh.LeaveMenu() )
		return f6_local4
	end
end

LUI.MenuBuilder.registerType( "ChallengeCategoryMenu", ChallengeCategoryMenu )
LUI.MenuBuilder.registerType( "ChallengeSubCategoryMenu1", ChallengeCategoryMenu )
LUI.MenuBuilder.registerType( "ChallengeSubCategoryMenu2", ChallengeCategoryMenu )
LUI.MenuBuilder.registerType( "ChallengeSubCategoryMenu3", ChallengeCategoryMenu )
LockTable( _M )
