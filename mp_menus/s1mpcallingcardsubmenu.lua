local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
f0_local0 = Engine.IsCurrentGen()
f0_local1 = nil
f0_local2 = 5
local f0_local3 = 8
GridRowMultiplier = 2
VisibleGridRows = 5
VisibleGridHeight = 500
GridTop = 70
GridLeft = 330
GridHeight = VisibleGridHeight * GridRowMultiplier
GridWidth = 800
GridRows = VisibleGridRows * GridRowMultiplier
GridCols = 4
GridHSpacing = 0
GridVSpacing = 0
GridItems = GridRows * GridCols
GridVSpacingSum = GridVSpacing * (GridRows - 1)
GridHSpacingSum = GridHSpacing * (GridCols - 1)
CardHeight = (GridHeight - GridVSpacingSum) / GridRows
CardWidth = (GridWidth - GridHSpacingSum) / GridCols
DetailsPanelWidth = 300
DetailsStatHeight = 24
TitleStyle = {
	BasicCard = 1,
	NewItemCard = 2,
	DetailsPanel = 3,
	OperatorCard = 4
}
InventoryCardStyle = {
	BasicCard = 1,
	NewItemCard = 2
}
local f0_local4 = "s1_icon_locked_full"
function CallingcardRefreshInventory( f1_arg0, f1_arg1, f1_arg2 )
	CallingcardRefreshPageItems( f1_arg0, f1_arg1, f1_arg2 )
end

function LabelTextUpdate( f2_arg0, f2_arg1 )
	if f2_arg0.pageId == f2_arg1.page then
		f2_arg0:animateToState( "highlighted" )
	else
		f2_arg0:animateToState( "default" )
	end
end

function CardImageUpdate( f3_arg0, f3_arg1 )
	local f3_local0 = "default"
	local f3_local1 = f3_arg0.image
	local f3_local2 = f3_arg0.lockImage
	if f3_arg1 then
		f3_local0 = f3_arg1.displayStatus
		if f0_local0 then
			local f3_local3 = f3_local1:getParent()
			f3_local3:animateToState( f3_local0 )
			f3_local3 = Engine.TableLookup( CallingCardTableCG.File, CallingCardTableCG.Cols.Image, f3_arg1.image, CallingCardTableCG.Cols.Category )
			if f3_local3 == "" then
				f3_local3 = "general"
				f3_arg1.image = "em_bg_calling_card_00"
			end
			local f3_local4 = Engine.TableLookup( CallingCardTableCG.File, CallingCardTableCG.Cols.Image, f3_arg1.image, CallingCardTableCG.Cols.Row )
			local f3_local5 = Engine.TableLookup( CallingCardTableCG.File, CallingCardTableCG.Cols.Image, f3_arg1.image, CallingCardTableCG.Cols.Col )
			local f3_local6 = f3_local1.size
			local f3_local7 = f3_local6 * 2 * f3_local5
			local f3_local8 = f3_local6 * f3_local4
			local f3_local9 = RegisterMaterial( "em_bg_" .. f3_local3 )
			local f3_local10, f3_local11 = GetMaterialDimensions( f3_local9 )
			f0_local3 = f3_local11 / 128
			f3_local1:registerAnimationState( "updatedCategoryAndPosition", {
				topAnchor = true,
				bottomAnchor = false,
				leftAnchor = true,
				rightAnchor = false,
				left = 0 - f3_local7,
				right = f3_local6 * 2 * f0_local2 - f3_local7,
				top = 0 - f3_local8,
				bottom = f3_local6 * f0_local3 - f3_local8,
				material = f3_local9
			} )
			f3_local1:animateToState( "updatedCategoryAndPosition" )
			f3_local2:animateToState( f3_local0 )
		else
			local f3_local3 = LUI.InventoryUtils.GetLootData( nil, nil, {
				Type = LUI.InventoryUtils.UnlockTypes.TITLE,
				ItemId = f3_arg1.image
			} )
			if f3_local3 and f3_local3.lockState ~= "Hidden" then
				LUI.InventoryCard.SetData( f3_arg0.lootCard, f3_local3 )
			end
		end
	end
end

function DetailsPanelUpdate( f4_arg0, f4_arg1 )
	CardImageUpdate( f4_arg0, f4_arg1 )
	local f4_local0 = LUI.FlowManager.GetMenuScopedDataFromElement( f4_arg0 )
	local f4_local1 = nil
	if f4_local0 then
		f4_local1 = f4_local0.exclusiveControllerIndex
	end
	local f4_local2 = ""
	local f4_local3 = ""
	local f4_local4 = ""
	local f4_local5 = ""
	local f4_local6, f4_local7, f4_local8 = nil
	local f4_local9 = ""
	if f4_arg1.name then
		f4_local9 = Engine.Localize( f4_arg1.name )
	end
	f4_arg0.cardName:setText( f4_local9 )
	if f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.Unlocked then
		f4_local2 = "CHALLENGE_UNLOCKED"
		if f4_arg1.challengeData then
			if f4_arg1.challengeData.gameMode then
				f4_local3 = f4_arg1.challengeData.gameMode .. " " .. f4_arg1.challengeData.name or ""
			elseif f4_arg1.clanEntitlementData.lockedByClanEntitlement then
				f4_arg0.challengeName:setText( Engine.Localize( "CLANS_CLAN_REWARD" ) )
			else
				f4_local3 = f4_arg1.challengeData.name or ""
			end
			if f4_arg1.unlockData.unlockPrestigeLevel and f4_arg1.unlockData.unlockPrestigeLevel > 0 then
				if f4_arg1.unlockData.unlockPrestigeLevel <= Rank.GetMasterPrestigeLevel() then
					f4_local4 = Engine.Localize( "LUA_MENU_ITEM_PRESTIGE_UNLOCK_DESC", f4_arg1.unlockData.unlockPrestigeLevel )
				else
					f4_local4 = Engine.Localize( "LUA_MENU_ITEM_MASTER_PRESTIGE_UNLOCK_DESC", AAR.PrestigeToGrandMasterPrestigeLevel( f4_arg1.unlockData.unlockPrestigeLevel ) )
				end
			elseif f4_arg1.unlockData.unlockRank and f4_arg1.unlockData.unlockRank > 0 then
				f4_local4 = Engine.Localize( "LUA_MENU_ITEM_LEVEL_UNLOCK_DESC", f4_arg1.unlockData.unlockRank )
			else
				f4_local4 = f4_arg1.challengeData.desc or ""
			end
		end
	elseif f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.ChallengeNotCompleted then
		f4_local2 = "MENU_LOCKED"
		if f4_arg1.challengeData.gameMode then
			f4_local3 = f4_arg1.challengeData.gameMode .. " " .. f4_arg1.challengeData.name or ""
		elseif f4_arg1.clanEntitlementData.lockedByClanEntitlement then
			f4_arg0.challengeName:setText( Engine.Localize( "CLANS_CLAN_REWARD" ) )
		else
			f4_local3 = f4_arg1.challengeData.name or ""
		end
		f4_local4 = f4_arg1.challengeData.desc or ""
		f4_local6 = f4_arg1.challengeData.progress
		f4_local8 = f4_arg1.challengeData.progressString
		f4_local7 = f4_arg1.challengeData.target
	elseif f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.LevelNotReached then
		f4_local2 = "MENU_LOCKED"
		f4_local4 = f4_arg1.unlockData.unlockMessage
		f4_local6 = AAR.GetRankForXP( AAR.GetCareerExperience( f4_local1 ) )
		f4_local8 = f4_local6
		f4_local7 = f4_arg1.unlockData.unlockRank
	elseif f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.PrestigeNotReached then
		f4_local2 = "MENU_LOCKED"
		f4_local4 = f4_arg1.unlockData.unlockMessage
		f4_local6 = AAR.GetPrestigeLevel( f4_local1 )
		f4_local8 = f4_local6
		f4_local7 = f4_arg1.unlockData.unlockPrestigeLevel
	elseif f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.GrandMasterPrestigeNotReached then
		f4_local2 = "MENU_LOCKED"
		f4_local4 = f4_arg1.unlockData.unlockMessage
		f4_local6 = math.max( AAR.PrestigeToGrandMasterPrestigeLevel( AAR.GetPrestigeLevel( f4_local1 ) ), 0 )
		f4_local8 = f4_local6
		f4_local7 = AAR.PrestigeToGrandMasterPrestigeLevel( f4_arg1.unlockData.unlockPrestigeLevel )
	elseif f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.DlcRequired then
		f4_local2 = "MENU_LOCKED"
		f4_local4 = f4_arg1.unlockData.unlockMessage
	end
	if f4_arg1.clanEntitlementData.lockedByClanEntitlement then
		f4_local2 = "MENU_LOCKED"
		f4_local4 = Engine.Localize( "CLANS_UNLOCKED_VIA_CLAN_PROGRESSION" )
	end
	f4_arg0.status:setText( Engine.Localize( f4_local2 ) )
	f4_arg0.status:animateToState( f4_arg1.locked and ChallengeStatus.Locked.animState or ChallengeStatus.Complete.animState )
	if f4_arg1.unlockData.lockStatus == Cac.ItemLockStatus.Unlocked and f4_local3 ~= "" and f4_local4 ~= "" then
		f4_arg0.challengeCompleted:animateToState( "visible" )
	else
		f4_arg0.challengeCompleted:animateToState( "default" )
	end
	f4_arg0.challengeName:setText( f4_local3 )
	f4_arg0.challengeDesc:setText( f4_local4 )
	if f4_arg1.unlockData.lockStatus ~= Cac.ItemLockStatus.Unlocked and f4_local6 and f4_local7 then
		f4_arg0.progressBar:animateToState( "default" )
		f4_arg0.progressText:animateToState( "default" )
		f4_arg0.progressText:setText( Engine.Localize( "MENU_N_OF_N", f4_local8, f4_local7 ) )
		f4_arg0.progressFill:updateProgressFill( f4_local6, f4_local7 )
	else
		f4_arg0.progressBar:animateToState( "hidden" )
		f4_arg0.progressText:animateToState( "hidden" )
	end
end

function InventoryCardSetData( f5_arg0, f5_arg1 )
	f5_arg0.cardData = f5_arg1
	local f5_local0 = nil
	if f5_arg1 then
		f5_local0 = f5_arg1.statsData
	end
	CardImageUpdate( f5_arg0, f5_arg1 )
	local f5_local1 = f5_arg0.properties
	local f5_local2
	if f5_arg1.locked then
		f5_local2 = true
	else
		f5_local2 = false
	end
	f5_local1.muteAction = f5_local2
end

function OnInventoryCardData( f6_arg0, f6_arg1 )
	InventoryCardSetData( f6_arg0, f6_arg1.pageItems[f6_arg0.gridIdx] )
end

function InventoryCardGainFocus( f7_arg0, f7_arg1 )
	f7_arg0:dispatchEventToRoot( {
		name = "item_focused",
		gridFocusedIdx = f7_arg0.gridIdx,
		immediate = true
	} )
end

function InventoryCardEquip( f8_arg0, f8_arg1 )
	if f8_arg0.cardData and not f8_arg0.cardData.locked then
		f8_arg0:dispatchEventToRoot( {
			name = "equip_item",
			controller = f8_arg1.controller,
			cardData = f8_arg0.cardData
		} )
	elseif f8_arg0.cardData.unlockData.lockStatus == Cac.ItemLockStatus.DlcRequired and f8_arg0.cardData.unlockData.dlcRequirement then
		if Dlc.TryOpenStore( f8_arg1.controller or f8_arg1.exclusiveController, f8_arg0.cardData.unlockData.dlcRequirement, f8_arg0.cardData.unlockData.dlcEarlyAccess ) then
			return 
		end
		Engine.PlaySound( CoD.SFX.Error )
	else
		Engine.PlaySound( CoD.SFX.Error )
	end
end

function CallingcardRefreshPageItems( f9_arg0, f9_arg1, f9_arg2 )
	f9_arg0.category = f9_arg1
	f9_arg0:processEvent( {
		name = "page_refresh",
		pageItems = f9_arg0.pageItems,
		page = f9_arg1
	} )
	if f9_arg2 then
		CallingcardRefreshDetailsPanel( f9_arg0 )
	end
end

function AddHelpButtonActionText( f10_arg0, f10_arg1 )
	f10_arg0:AddHelp( {
		name = "add_button_helper_text",
		button_ref = "button_action",
		helper_text = Engine.Localize( f10_arg1 ),
		side = "right",
		clickable = false,
		showMouseHelp = true,
		immediate = true
	} )
end

function CallingcardRefreshDetailsPanel( f11_arg0 )
	local f11_local0 = f11_arg0.pageItems[f11_arg0.gridFocusedIdx]
	DetailsPanelUpdate( f11_arg0.detailsPanel, f11_local0 )
	if f11_local0 and f11_local0.locked and f11_local0.unlockData.lockStatus == Cac.ItemLockStatus.DlcRequired and f11_local0.unlockData.dlcRequirement then
		AddHelpButtonActionText( f11_arg0, "@LUA_MENU_PURCHASE" )
	else
		AddHelpButtonActionText( f11_arg0, "@MENU_SELECT_CAPS" )
	end
end

function CallingcardOnItemFocus( f12_arg0, f12_arg1 )
	f12_arg0.gridFocusedIdx = f12_arg1.gridFocusedIdx
	CallingcardRefreshDetailsPanel( f12_arg0 )
end

function CallingcardOnGainFocus( f13_arg0, f13_arg1 )
	f13_arg0.CallingcardGrid:processEvent( f13_arg1 )
end

function CallingcardOnEquip( f14_arg0, f14_arg1 )
	Cao.SetCallingCard( f14_arg1.controller, f14_arg1.cardData.cardIndex or 0 )
	Engine.Exec( "uploadstats" )
	LUI.FlowManager.RequestRestoreMenu( self, "PlayercardMenu", true, f14_arg1.controller, true )
end

function CardImageCG( f15_arg0, f15_arg1, f15_arg2, f15_arg3 )
	local self = LUI.UIElement.new()
	self:setUseStencil( true )
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		alpha = 0
	} )
	self:registerAnimationState( "locked", {
		topAnchor = f15_arg1,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = f15_arg2,
		width = f15_arg0 * 2,
		height = f15_arg0,
		alpha = 0.25
	} )
	self:registerAnimationState( "visible", {
		topAnchor = f15_arg1,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = f15_arg2,
		width = f15_arg0 * 2,
		height = f15_arg0,
		alpha = 1
	} )
	self:animateToState( "default" )
	local f15_local1 = CoD.CreateState( 0, 0, f15_arg0 * 2 * f0_local2, f15_arg0 * f0_local3, CoD.AnchorTypes.TopLeft )
	f15_local1.material = f0_local1
	local f15_local2 = LUI.UIImage.new( f15_local1 )
	f15_local2.size = f15_arg0
	f15_arg3.image = f15_local2
	f15_arg3.imageStencil = self
	self:addElement( f15_local2 )
	f15_arg3:addElement( self )
	local f15_local3 = LUI.UIImage.new()
	f15_local3:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		alpha = 0
	} )
	f15_local3:registerAnimationState( "visible", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		alpha = 0
	} )
	local f15_local4 = f15_arg2
	if f15_arg1 then
		f15_local4 = f15_arg0 / 4
	end
	f15_local3:registerAnimationState( "locked", {
		topAnchor = f15_arg1,
		bottomAnchor = false,
		leftAnchor = false,
		rightAnchor = false,
		top = f15_local4,
		width = f15_arg0 / 2,
		height = f15_arg0 / 2,
		alpha = 1
	} )
	f15_local3:setImage( RegisterMaterial( f0_local4 ) )
	f15_local3:animateToState( "default" )
	f15_arg3.lockImage = f15_local3
	f15_arg3:addElement( f15_local3 )
	return self
end

function CardImage( f16_arg0, f16_arg1, f16_arg2, f16_arg3, f16_arg4 )
	if f0_local0 then
		return CardImageCG( f16_arg1, f16_arg2, f16_arg3, f16_arg4 )
	else
		local f16_local0 = LUI.InventoryCard.new( LUI.InventoryCard.Style.TitlelessButtonContent, f16_arg0, f16_arg1 * 2, f16_arg1, nil, f16_arg3 )
		f16_arg4.lootCard = f16_local0
		f16_arg4:addElement( f16_local0 )
		return f16_local0
	end
end

function CardDetailsPanel( f17_arg0, f17_arg1, f17_arg2, f17_arg3, f17_arg4 )
	local self = LUI.UIBackgroundPanel.new()
	self.id = "card_details_panel"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = f17_arg1,
		left = f17_arg2,
		height = f17_arg3,
		width = f17_arg4
	} )
	self:animateToState( "default" )
	CardImage( "panel", DetailsPanelWidth / 2, true, nil, self )
	local f17_local1 = 420
	local f17_local2 = 8
	local f17_local3 = 200
	local f17_local4 = CoD.TextSettings.BodyFont24
	local f17_local5 = CoD.CreateState( f17_local2, 200, -f17_local2, 0, CoD.AnchorTypes.All )
	f17_local5.spacing = 3
	f17_local5.alignment = LUI.Alignment.Left
	local f17_local6 = LUI.UIVerticalList.new( f17_local5 )
	self:addElement( f17_local6 )
	f17_local5 = CoD.CreateState( 0, 0, 0, f17_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f17_local5.font = f17_local4.Font
	f17_local5.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
	
	local cardName = LUI.UIText.new( f17_local5 )
	cardName.id = "card_name_id"
	f17_local6:addElement( cardName )
	self.cardName = cardName
	
	f17_local5 = CoD.CreateState( 0, 0, 0, f17_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f17_local5.font = f17_local4.Font
	f17_local5.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
	f17_local5.color = ChallengeStatus.Unlocked.color
	
	local status = LUI.UIText.new( f17_local5 )
	status.id = "status_text_id"
	status:registerAnimationState( ChallengeStatus.Locked.animState, {
		color = ChallengeStatus.Locked.color
	} )
	status:registerAnimationState( ChallengeStatus.Complete.animState, {
		color = ChallengeStatus.Complete.color
	} )
	f17_local6:addElement( status )
	self.status = status
	
	f17_local5 = CoD.CreateState( 0, 0, 0, f17_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f17_local5.font = f17_local4.Font
	f17_local5.alpha = 0
	f17_local5.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
	
	local challengeCompleted = LUI.UIText.new( f17_local5 )
	challengeCompleted.id = "challengeCompleted_id"
	challengeCompleted:registerAnimationState( "visible", {
		alpha = 1
	} )
	challengeCompleted:setText( Engine.Localize( "@MENU_COMPLETED" ) )
	f17_local6:addElement( challengeCompleted )
	self.challengeCompleted = challengeCompleted
	
	f17_local5 = CoD.CreateState( 0, 0, 0, f17_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f17_local5.font = f17_local4.Font
	f17_local5.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
	
	local challengeName = LUI.UIText.new( f17_local5 )
	challengeName.id = "challenge_name_id"
	f17_local6:addElement( challengeName )
	self.challengeName = challengeName
	
	f17_local5 = CoD.CreateState( 0, 0, 0, f17_local4.Height, CoD.AnchorTypes.TopLeftRight )
	f17_local5.font = f17_local4.Font
	f17_local5.alignment = LUI.AdjustAlignmentForLanguage( LUI.Alignment.Left )
	
	local challengeDesc = LUI.UIText.new( f17_local5 )
	challengeDesc.id = "challenge_desc_id"
	f17_local6:addElement( challengeDesc )
	self.challengeDesc = challengeDesc
	
	f17_local5 = CoD.CreateState( -f17_local3 / 2, f17_local1, f17_local3 / 2, f17_local1 + 10, CoD.AnchorTypes.Top )
	f17_local5.alpha = 1
	
	local progressBar = LUI.UIBorder.new( f17_local5 )
	progressBar.id = "challenge_progress_container"
	progressBar:registerAnimationState( "hidden", {
		alpha = 0
	} )
	self:addElement( progressBar )
	self.progressBar = progressBar
	
	f17_local5 = CoD.CreateState( 0, 0, 0, 0, CoD.AnchorTypes.All )
	f17_local5.borderThickness = 1
	f17_local5.color = Colors.white
	f17_local5.alpha = 0.3
	local f17_local13 = LUI.UIBorder.new( f17_local5 )
	f17_local13.id = "challenge_progress_bg"
	progressBar:addElement( f17_local13 )
	f17_local5 = CoD.CreateState( 1, 1, 1, -1, CoD.AnchorTypes.TopBottomLeft )
	f17_local5.material = RegisterMaterial( "white" )
	f17_local5.color = Colors.grey_5
	
	local progressFill = LUI.UIImage.new( f17_local5 )
	progressFill.id = "challenge_progress_fill"
	progressFill.updateProgressFill = function ( f18_arg0, f18_arg1, f18_arg2 )
		local f18_local0 = 0
		if f18_arg2 and 0 < f18_arg2 then
			f18_local0 = f18_arg1 / f18_arg2
		end
		f18_arg0:registerAnimationState( "default", CoD.CreateState( 1, 1, f18_local0 * f17_local3, -1, CoD.AnchorTypes.TopBottomLeft ) )
		f18_arg0:animateToState( "default", 0 )
	end
	
	progressBar:addElement( progressFill )
	self.progressFill = progressFill
	
	local progressText = LUI.UIText.new( {
		leftAnchor = false,
		topAnchor = false,
		rightAnchor = false,
		bottomAnchor = true,
		top = f17_local2,
		width = f17_local3 - f17_local2 * 2,
		height = CoD.TextSettings.BodyFontSmall.Height,
		font = CoD.TextSettings.BodyFontSmall.Font,
		alignment = LUI.Alignment.Right,
		alpha = 1
	} )
	progressText.id = "challenge_xp_text_id"
	progressText:registerAnimationState( "hidden", {
		alpha = 0
	} )
	progressBar:addElement( progressText )
	self.progressText = progressText
	
	return self
end

function GridHeader()
	local self = LUI.UIElement.new()
	self.id = "Callingcard_grid_header"
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		left = GridLeft,
		height = GridTop,
		width = GridWidth
	} )
	self:animateToState( "default" )
	return self
end

function InventoryCard( f20_arg0, f20_arg1, f20_arg2, f20_arg3, f20_arg4 )
	local self = LUI.UIButton.new()
	self.gridIdx = f20_arg0
	self.id = "card_button_" .. f20_arg0
	self.properties = self.properties or {}
	if f20_arg4 ~= InventoryCardStyle.NewItemCard then
		self:makeFocusable()
	end
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		height = f20_arg3,
		left = 0,
		width = f20_arg2,
		alpha = 1
	} )
	self:registerAnimationState( "hidden", {
		topAnchor = true,
		bottomAnchor = false,
		leftAnchor = true,
		rightAnchor = false,
		top = 0,
		height = f20_arg3,
		left = 0,
		width = f20_arg2,
		alpha = 0
	} )
	self:animateToState( "default" )
	if f20_arg4 ~= InventoryCardStyle.NewItemCard then
		local f20_local1 = LUI.UIBackgroundPanel.new()
		f20_local1:registerAnimationState( "default", {
			topAnchor = true,
			bottomAnchor = true,
			leftAnchor = true,
			rightAnchor = true,
			top = 0,
			bottom = 0,
			left = 0,
			right = 0
		} )
		f20_local1:animateToState( "default" )
		self:addElement( f20_local1 )
	end
	CardImage( f20_arg0, f20_arg3, false, false, self )
	if f20_arg4 ~= InventoryCardStyle.NewItemCard then
		self:addElement( LUI.MenuBuilder.BuildRegisteredType( "generic_highlight" ) )
	end
	self.newItems = f20_arg1
	return self
end

function CallingcardSubMenu( f21_arg0, f21_arg1 )
	local f21_local0 = LUI.MenuTemplate.new( f21_arg0, {
		menu_title = Engine.Localize( f21_arg1.title )
	} )
	if f0_local0 then
		f0_local1 = RegisterMaterial( "em_bg_general" )
	end
	f21_local0.controller = f21_arg1.exclusiveController
	f21_local0:registerEventHandler( "gain_focus", CallingcardOnGainFocus )
	f21_local0:registerEventHandler( "item_focused", CallingcardOnItemFocus )
	f21_local0:registerEventHandler( "equip_item", CallingcardOnEquip )
	local f21_local1 = CardDetailsPanel( f21_local0.controller, GridTop, 0, VisibleGridHeight, DetailsPanelWidth )
	f21_local0.detailsPanel = f21_local1
	f21_local0:addElement( f21_local1 )
	f21_local0:addElement( GridHeader() )
	local self = LUI.UIGrid.new( nil, {
		id = "Callingcard_grid",
		elementsPerRow = GridCols,
		hSpacing = GridHSpacing,
		vSpacing = GridVSpacing,
		rowHeight = CardHeight,
		hAlign = LUI.Alignment.Left,
		vAlign = LUI.Alignment.Top
	} )
	f21_local0.CallingcardGrid = self
	self:makeFocusable()
	self:registerAnimationState( "default", {
		topAnchor = true,
		bottomAnchor = true,
		leftAnchor = true,
		rightAnchor = true,
		top = GridTop,
		bottom = 0,
		left = GridLeft,
		right = 0
	} )
	self:animateToState( "default" )
	f21_local0:addElement( self )
	f21_local0.pageItems = GetCallingcards( f21_local0.controller, f21_arg1.filter )
	for f21_local3 = 1, #f21_local0.pageItems, 1 do
		local f21_local6 = InventoryCard( f21_local3, newItems, CardWidth, CardHeight, InventoryCardStyle.BasicCard )
		f21_local6:registerEventHandler( "button_action", function ( element, event )
			InventoryCardEquip( element, event )
		end )
		f21_local6:registerEventHandler( "button_over", InventoryCardGainFocus )
		f21_local6:registerEventHandler( "page_refresh", OnInventoryCardData )
		self:addElement( f21_local6 )
	end
	local f21_local3 = nil
	if not Engine.IsConsoleGame() then
		local f21_local4 = 10
		f21_local3 = LUI.UIVerticalScrollbar.new( {
			topAnchor = true,
			bottomAnchor = false,
			leftAnchor = false,
			rightAnchor = true,
			top = GridTop,
			height = VisibleGridHeight,
			width = f21_local4
		}, self.vlist, f21_local4 )
		f21_local0:addElement( f21_local3 )
	end
	ListPaging.InitGrid( self, VisibleGridRows, 10, false, false, false, f21_local3 )
	f21_local0:AddBackButton()
	AddHelpButtonActionText( f21_local0, "@MENU_SELECT_CAPS" )
	CallingcardRefreshInventory( f21_local0, 1, false )
	return f21_local0
end

LUI.MenuBuilder.registerType( "CallingcardSubMenu", CallingcardSubMenu )
LockTable( _M )
