local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.ChallengeMenu = {}
GridDims = {
	Expanded = {},
	Contracted = {},
	Contracted = 2,
	Contracted = 4,
	Contracted = 500,
	Contracted = 60,
	Contracted = 300,
	Contracted = GridDims.Contracted.VisibleGridHeight * GridDims.Contracted.GridRowMultiplier,
	Contracted = 800,
	Contracted = GridDims.Contracted.VisibleGridRows * GridDims.Contracted.GridRowMultiplier,
	Contracted = 2,
	Contracted = 0,
	Contracted = 0,
	Contracted = GridDims.Contracted.GridRows * GridDims.Contracted.GridCols,
	Contracted = GridDims.Contracted.GridVSpacing * (GridDims.Contracted.GridRows - 1),
	Contracted = GridDims.Contracted.GridHSpacing * (GridDims.Contracted.GridCols - 1),
	Contracted = (GridDims.Contracted.GridHeight - GridDims.Contracted.GridVSpacingSum) / GridDims.Contracted.GridRows,
	Contracted = (GridDims.Contracted.GridWidth - GridDims.Contracted.GridHSpacingSum) / GridDims.Contracted.GridCols,
	Contracted = 150,
	Expanded = 2,
	Expanded = 4,
	Expanded = 500,
	Expanded = 60,
	Expanded = 60,
	Expanded = GridDims.Expanded.VisibleGridHeight * GridDims.Expanded.GridRowMultiplier,
	Expanded = 1020,
	Expanded = GridDims.Expanded.VisibleGridRows * GridDims.Expanded.GridRowMultiplier,
	Expanded = 2,
	Expanded = 0,
	Expanded = 0,
	Expanded = GridDims.Expanded.GridRows * GridDims.Expanded.GridCols,
	Expanded = GridDims.Expanded.GridVSpacing * (GridDims.Expanded.GridRows - 1),
	Expanded = GridDims.Expanded.GridHSpacing * (GridDims.Expanded.GridCols - 1),
	Expanded = (GridDims.Expanded.GridHeight - GridDims.Expanded.GridVSpacingSum) / GridDims.Expanded.GridRows,
	Expanded = (GridDims.Expanded.GridWidth - GridDims.Expanded.GridHSpacingSum) / GridDims.Expanded.GridCols,
	Expanded = 200
}
function IsChallengeLocked( f1_arg0 )
	return f1_arg0 == ChallengeStatus.Locked
end

function ChallengeElement( f2_arg0, f2_arg1, f2_arg2, f2_arg3, f2_arg4, f2_arg5, f2_arg6, f2_arg7, f2_arg8, f2_arg9, f2_arg10, f2_arg11 )
	local f2_local0 = CoD.TextSettings.TitleFontSmall
	local f2_local1 = 10
	local f2_local2 = 80
	local f2_local3 = 5
	local f2_local4 = -18
	local f2_local5 = f2_arg11.ProgressBarWidth
	local f2_local6 = 8
	local f2_local7, f2_local8, f2_local9, f2_local10 = GetTextDimensions( f2_arg1, f2_local0.Font, f2_local0.Height, f2_arg11.CardWidth - f2_local1 )
	local f2_local11 = f2_local8 - f2_local10
	local self = LUI.UIButton.new( CoD.CreateState( 0, 0, f2_arg11.CardWidth, f2_arg11.CardHeight, CoD.AnchorTypes.TopLeft ) )
	self.id = f2_arg0
	self:makeFocusable()
	self:addElement( LUI.UIBackgroundPanel.new( CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All ) ) )
	if not f2_arg3 and not f2_arg4 then
		f2_arg3 = RegisterMaterial( Cac.GetRewardImageUsingLanguage( "ui_reward_xp" ) )
	end
	local f2_local13 = 0
	local f2_local14 = 0
	if f2_arg3 then
		local f2_local15, f2_local16 = GetMaterialDimensions( f2_arg3 )
		local f2_local17 = CoD.CreateState( f2_local3, f2_local3, f2_local3 + f2_local2 * f2_local15 / f2_local16, f2_local3 + f2_local2, CoD.AnchorTypes.TopLeft )
		if f2_arg2 then
			f2_local15 = 0.25
			if not f2_local15 then
			
			else
				f2_local17.alpha = f2_local15
				f2_local15 = LUI.UIImage.new( f2_local17 )
				f2_local15:setImage( f2_arg3 )
				Engine.CacheMaterial( f2_arg3 )
				f2_local15.id = "challenge_image"
				self:addElement( f2_local15 )
			end
		end
		f2_local15 = 1
	end
	if Engine.InFrontend() and f2_arg4 then
		f2_local13 = f2_local2
		f2_local14 = f2_local2
		local f2_local17 = CoD.CreateState( f2_local3, f2_local3, f2_local3 + f2_local2, f2_local3 + f2_local2, CoD.AnchorTypes.TopLeft )
		local f2_local15
		if f2_arg2 then
			f2_local15 = 0.25
			if not f2_local15 then
			
			else
				f2_local17.alpha = f2_local15
				f2_local15 = LUI.UIEmblemImage.new( f2_local17 )
				f2_local15:setImage( f2_arg4 )
				Engine.CacheMaterial( f2_arg4 )
				f2_local15.id = "challenge_emblem"
				self:addElement( f2_local15 )
			end
		end
		f2_local15 = 1
	end
	f2_local8 = f2_local1 * 2
	local f2_local17 = CoD.CreateState( f2_local1 + f2_local13, f2_local1, -f2_local1, f2_local1 + f2_local0.Height, CoD.AnchorTypes.TopLeftRight )
	f2_local17.font = f2_local0.Font
	f2_local17.alignment = LUI.Alignment.Left
	f2_local17.color = Colors.white
	local f2_local15 = LUI.UIText.new( f2_local17 )
	f2_local15.id = "challenge_text"
	f2_local15:setText( f2_arg1 )
	f2_local15:registerAnimationState( "focused", {
		color = Colors.s1.text_focused
	} )
	f2_local15:registerEventHandler( "button_over", function ( element, event )
		element:animateToState( "focused", 0 )
	end )
	f2_local15:registerEventHandler( "button_up", function ( element, event )
		element:animateToState( "default", 0 )
	end )
	f2_local15:setGlow( Colors.generic_highlight_glow, 0, Colors.generic_highlight_glow_alpha )
	self:addElement( f2_local15 )
	f2_local17 = CoD.CreateState( f2_local13 + f2_local1, -CoD.TextSettings.TitleFontSmall.Height - 10, f2_local1, -10, CoD.AnchorTypes.BottomLeftRight )
	f2_local17.font = CoD.TextSettings.TitleFontSmall.Font
	f2_local17.alignment = LUI.Alignment.Left
	f2_local17.color = ChallengeStatus.Unlocked.color
	local f2_local16 = LUI.UIText.new( f2_local17 )
	f2_local16.id = "challenge_status_text_id"
	f2_local16:registerAnimationState( ChallengeStatus.Locked.animState, {
		color = ChallengeStatus.Locked.color
	} )
	f2_local16:registerAnimationState( ChallengeStatus.Complete.animState, {
		color = ChallengeStatus.Complete.color
	} )
	local f2_local18 = f2_arg6
	f2_local16:setText( Engine.Localize( f2_local18.text ) )
	f2_local16:animateToState( f2_local18.animState )
	if f2_local18.animState == ChallengeStatus.Complete.animState then
		f2_local16:setGlow( ChallengeStatus.Complete.color, Colors.generic_highlight_glow_alpha * 0.5, Colors.generic_highlight_glow_alpha * 0.5 )
	elseif f2_local18.animState == ChallengeStatus.Locked.animState then
		f2_local16:setGlow( ChallengeStatus.Locked.color, Colors.generic_highlight_glow_alpha * 0.5, Colors.generic_highlight_glow_alpha * 0.5 )
	end
	self:addElement( f2_local16 )
	local f2_local19 = LUI.UIImage.new()
	local f2_local20 = f2_local19
	local f2_local21 = f2_local19.registerAnimationState
	local f2_local22 = "default"
	local f2_local23 = {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = f2_local3 + f2_local14 / 2 - f2_local2 / 4,
		left = f2_local3 + f2_local13 / 2 - f2_local2 / 4,
		width = f2_local2 / 2,
		height = f2_local2 / 2
	}
	local f2_local24
	if f2_arg2 then
		f2_local24 = 1
		if not f2_local24 then
		
		else
			f2_local23.alpha = f2_local24
			f2_local21( f2_local20, f2_local22, f2_local23 )
			f2_local19:setImage( RegisterMaterial( "s1_icon_locked_full" ) )
			f2_local19:animateToState( "default" )
			self:addElement( f2_local19 )
			f2_local17 = CoD.CreateState( f2_local13 + f2_local1, f2_local0.Height + f2_local1, -f2_local1, f2_local0.Height + CoD.TextSettings.TitleFontTiny.Height + f2_local1, CoD.AnchorTypes.TopLeftRight )
			f2_local17.font = CoD.TextSettings.TitleFontTiny.Font
			f2_local17.alignment = LUI.Alignment.Left
			f2_local21 = LUI.UIText.new( f2_local17 )
			f2_local21.id = "challenge_desc_element_id"
			f2_local21:setText( Engine.Localize( f2_arg10, f2_arg8 ) )
			self:addElement( f2_local21 )
			f2_local17 = CoD.CreateState( f2_local1, -CoD.TextSettings.TitleFontSmall.Height - 10, f2_local2 + f2_local1, -10, CoD.AnchorTypes.BottomLeft )
			f2_local17.font = CoD.TextSettings.TitleFontSmall.Font
			f2_local17.alignment = LUI.Alignment.Center
			f2_local17.color = Colors.s1.text_focused
			f2_local20 = LUI.UIText.new( f2_local17 )
			f2_local20.id = "challenge_xp_text_id"
			f2_local20:setText( Engine.Localize( "MPUI_N_XP", f2_arg5 or 0 ) )
			f2_local20:setGlow( Colors.generic_highlight_glow, Colors.generic_highlight_glow_alpha * 0.5, Colors.generic_highlight_glow_alpha * 0.5 )
			self:addElement( f2_local20 )
			f2_local17 = CoD.CreateState( f2_local1 + f2_local2, f2_local4 - 10, f2_local1 + f2_local2 + f2_local5, f2_local4, CoD.AnchorTypes.BottomLeft )
			f2_local17.alpha = 1
			f2_local22 = LUI.UIBorder.new( f2_local17 )
			f2_local22.id = "challenge_progress_container"
			f2_local22:registerAnimationState( "hidden", {
				alpha = 0
			} )
			f2_local24 = f2_local22
			f2_local23 = f2_local22.animateToState
			local f2_local25
			if f2_arg6 == ChallengeStatus.Complete then
				f2_local25 = "hidden"
				if not f2_local25 then
				
				else
					f2_local23( f2_local24, f2_local25 )
					self:addElement( f2_local22 )
					f2_local17 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
					f2_local17.borderThickness = 1
					f2_local17.color = Colors.white
					f2_local17.alpha = 0.3
					f2_local23 = LUI.UIBorder.new( f2_local17 )
					f2_local23.id = "challenge_progress_bg"
					f2_local22:addElement( f2_local23 )
					f2_local17 = CoD.CreateState( 1, 1, 1, -1, CoD.AnchorTypes.TopBottomLeft )
					f2_local17.material = RegisterMaterial( "white" )
					f2_local17.color = Colors.grey_5
					f2_local24 = LUI.UIImage.new( f2_local17 )
					f2_local24.id = "challenge_progress_fill"
					f2_local25 = f2_arg7 or 0
					local f2_local26 = 0
					if f2_arg8 and f2_arg8 > 0 then
						f2_local26 = f2_local25 / f2_arg8
					end
					f2_local24:registerAnimationState( "default", CoD.CreateState( 1, 1, f2_local26 * f2_local5, -1, CoD.AnchorTypes.TopBottomLeft ) )
					f2_local24:animateToState( "default", 0 )
					f2_local22:addElement( f2_local24 )
					local f2_local27 = LUI.UIText.new( {
						leftAnchor = false,
						topAnchor = false,
						rightAnchor = true,
						bottomAnchor = true,
						right = -(f2_local6 * 2),
						width = f2_local5 - f2_local6 * 2,
						bottom = -f2_local6,
						height = CoD.TextSettings.TitleFontSmall.Height,
						font = CoD.TextSettings.TitleFontSmall.Font,
						alignment = LUI.Alignment.Right,
						alpha = 1
					} )
					f2_local27.id = "challenge_progress_text_id"
					f2_local27:registerAnimationState( "hidden", {
						alpha = 0
					} )
					local f2_local28 = f2_local27
					local f2_local29 = f2_local27.animateToState
					local f2_local30
					if f2_arg6 == ChallengeStatus.Complete then
						f2_local30 = "hidden"
						if not f2_local30 then
						
						else
							f2_local29( f2_local28, f2_local30 )
							f2_local27:setText( Engine.Localize( "MENU_N_OF_N", f2_arg9, f2_arg8 or 0 ) )
							self:addElement( f2_local27 )
							f2_local17 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
							f2_local17.borderThickness = 1
							f2_local17.color = Colors.white
							f2_local17.depth = CoD.Depths.Default
							f2_local17.alpha = 0.6
							f2_local29 = LUI.UIBorder.new( f2_local17 )
							f2_local29.id = "challenge_border"
							f2_local29:registerAnimationState( "focused", {
								alpha = 0.9,
								borderThickness = 3,
								color = Colors.s1.text_focused
							} )
							f2_local29:registerEventHandler( "button_over", function ( element, event )
								element:animateToState( "focused", 0 )
							end )
							f2_local29:registerEventHandler( "button_up", function ( element, event )
								element:animateToState( "default", 0 )
							end )
							self:addElement( f2_local29 )
							return self
						end
					end
					f2_local30 = "default"
				end
			end
			f2_local25 = "default"
		end
	end
	f2_local24 = 0
end

function CalcChallengeSortValue( f7_arg0 )
	local f7_local0 = f7_arg0.Status
	local f7_local1 = f7_arg0.Progress or 0
	local f7_local2 = f7_arg0.ToNext
	local f7_local3 = 0
	if f7_local2 and f7_local2 > 0 then
		f7_local3 = f7_local1 / f7_local2
	end
	if f7_local0.animState == ChallengeStatus.Complete.animState then
		return -100
	elseif f7_local0.animState == ChallengeStatus.Locked.animState then
		return -200
	else
		return f7_local3 * 100
	end
end

function SortChallenge( f8_arg0, f8_arg1 )
	return CalcChallengeSortValue( f8_arg1 ) < CalcChallengeSortValue( f8_arg0 )
end

LUI.ChallengeMenu.ChallengeGrid = function ( f9_arg0, f9_arg1, f9_arg2, f9_arg3, f9_arg4 )
	local f9_local0
	if f9_arg3 then
		f9_local0 = GridDims.Expanded
		if not f9_local0 then
		
		else
			local self = LUI.UIGrid.new( nil, {
				id = "challenge_grid",
				elementsPerRow = f9_local0.GridCols,
				hSpacing = f9_local0.GridHSpacing,
				vSpacing = f9_local0.GridVSpacing,
				rowHeight = f9_local0.CardHeight,
				hAlign = LUI.Alignment.Left,
				vAlign = LUI.Alignment.Top
			} )
			self:registerAnimationState( "default", {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				top = f9_local0.GridTop,
				left = f9_local0.GridLeft,
				height = f9_local0.GridTop,
				width = f9_local0.GridWidth
			} )
			self:animateToState( "default" )
			local f9_local2 = 1
			local f9_local3 = {}
			while Engine.TableLookupByRow( AllChallengesTable.File, f9_local2, AllChallengesTable.Cols.Ref ) ~= "" do
				local f9_local4 = Engine.TableLookupByRow( AllChallengesTable.File, f9_local2, AllChallengesTable.Cols.Filter )
				local f9_local5 = Engine.TableLookupByRow( AllChallengesTable.File, f9_local2, AllChallengesTable.Cols.Ref )
				local f9_local6 = false
				if f9_local4 == "daily_challenges" then
					f9_local6 = GetActiveDailyChallenge( f9_arg2 ) ~= f9_local5
				end
				if f9_arg1 == f9_local4 and not f9_local6 then
					local f9_local7 = GetChallengeData( f9_arg2, f9_local5 )
					local f9_local8 = f9_local7.ActiveTier
					local f9_local9 = f9_local7.Progress
					local f9_local10 = f9_local7.Progress
					local f9_local7.Progress, f9_local11, f9_local10 = GetChallengeDataOverrideTargetAndProgress( f9_local5, f9_local9, GetChallengeTargetByRow( f9_local2, f9_local8 ) )
					f9_local7.ProgressString = f9_local10
					f9_local7.ToNext = f9_local11
					table.insert( f9_local3, f9_local7 )
					if f9_arg4 and f9_arg4 <= #f9_local3 then
						break
					end
				end
				f9_local2 = f9_local2 + 1
			end
			table.sort( f9_local3, SortChallenge )
			for f9_local7, f9_local8 in ipairs( f9_local3 ) do
				local f9_local9 = f9_local8.Desc
				local f9_local10 = f9_local8.ActiveTier
				local f9_local11 = f9_local8.Progress
				local f9_local14 = f9_local8.ProgressString
				local f9_local15 = f9_local8.ToNext
				local f9_local16 = f9_local8.RewardXP
				local f9_local17 = f9_local8.Name
				local f9_local18 = f9_local8.Status
				local f9_local19 = f9_local8.RewardType
				local f9_local13, f9_local12 = nil
				if f9_local19 == "icon" then
					f9_local12 = f9_local8.RewardImage
				else
					f9_local13 = f9_local8.RewardImage
				end
				self:addElement( ChallengeElement( "button_" .. f9_local7, f9_local17, IsChallengeLocked( f9_local8.Status ), f9_local13, f9_local12, f9_local16, f9_local18, f9_local11, f9_local15, f9_local14, f9_local9, f9_local0 ) )
			end
			return self
		end
	end
	f9_local0 = GridDims.Contracted
end

function ChallengeMenu( f10_arg0, f10_arg1, f10_arg2 )
	local f10_local0 = f10_arg1.filter
	local f10_local1 = f10_arg1.exclusiveController
	local f10_local2 = LUI.MenuTemplate.new( f10_arg0, {
		menu_title = Engine.Localize( f10_arg1.title ),
		uppercase_title = true
	} )
	f10_local2:AddBackButton( OnBackPressed )
	local f10_local3 = LUI.ChallengeMenu.ChallengeGrid( f10_local2, f10_local0, f10_local1, true )
	f10_local2:addElement( f10_local3 )
	local self = nil
	if not Engine.IsConsoleGame() then
		local f10_local5 = 10
		self = LUI.UIVerticalScrollbar.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = true,
			top = GridDims.Expanded.GridTop,
			height = GridDims.Expanded.VisibleGridRows * GridDims.Expanded.CardHeight,
			width = f10_local5
		}, f10_local3.vlist, f10_local5 )
		f10_local2:addElement( self )
	end
	ListPaging.InitGrid( f10_local3, GridDims.Expanded.VisibleGridRows, 10, false, false, false, self )
	f10_local3:processEvent( {
		name = "gain_focus"
	} )
	return f10_local2
end

LUI.MenuBuilder.registerType( "ChallengeMenu", ChallengeMenu )
LockTable( _M )
