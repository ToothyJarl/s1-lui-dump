ClanBackgroundTable = {
	File = "mp/clanbackgrounds.csv",
	Cols = {
		Index = 0,
		Image = 1,
		Entitlement = 2
	}
}
ClanWarsNodeMappingTable = {
	File = "mp/clanwarsnodemappings.csv",
	Cols = {
		Index = 0,
		Name = 1,
		DisplayName = 2,
		IsHardcore = 3
	}
}
ClanLevelInfo = {
	File = "mp/clanlevelinfo.csv",
	Cols = {
		Level = 0,
		Icon = 1,
		LastUnlockText = 2,
		GroupText = 3
	}
}
ClanMemberStatus = {
	Member = 0,
	CoLeader = 1,
	Leader = 2
}
ClanDivision = {
	Unranked = 0,
	Diamond = 1,
	Platinum = 2,
	Gold = 3,
	Silver = 4,
	Bronze = 5
}
function GetClanBackgroundMaterialName( f1_arg0 )
	local f1_local0 = Engine.TableLookup( ClanBackgroundTable.File, ClanBackgroundTable.Cols.Index, f1_arg0, ClanBackgroundTable.Cols.Image )
	if not f1_local0 or f1_local0 == "" then
		f1_local0 = "clan_page_bkground_001"
	end
	return f1_local0
end

function GetClanWarsActiveTargetName( f2_arg0 )
	if f2_arg0 < 1 then
		return Engine.Localize( "MENU_NONE" )
	end
	local f2_local0 = Engine.TableLookup( ClanWarsNodeMappingTable.File, ClanWarsNodeMappingTable.Cols.Index, f2_arg0 - 1, ClanWarsNodeMappingTable.Cols.DisplayName )
	if f2_local0 and f2_local0 ~= "" then
		f2_local0 = Engine.Localize( f2_local0 )
	end
	return f2_local0
end

function GetClanLevelIcon( f3_arg0 )
	local f3_local0 = Engine.TableLookup( ClanLevelInfo.File, ClanLevelInfo.Cols.Level, f3_arg0, ClanLevelInfo.Cols.Icon )
	if not f3_local0 or f3_local0 == "" then
		f3_local0 = "clan_rank_icon_level_1"
	end
	return f3_local0
end

function GetClanGroupName( f4_arg0 )
	local f4_local0 = Engine.TableLookup( ClanLevelInfo.File, ClanLevelInfo.Cols.Level, f4_arg0, ClanLevelInfo.Cols.GroupText )
	if not f4_local0 or f4_local0 == "" then
		f4_local0 = "CLANS_GROUP_REGIMENT"
	end
	return f4_local0
end

function GetClanMemberStatusString( f5_arg0 )
	if f5_arg0 == ClanMemberStatus.Leader then
		return "CLANS_LEADER"
	elseif f5_arg0 == ClanMemberStatus.CoLeader then
		return "CLANS_STATUS_COLEADER"
	else
		return "CLANS_STATUS_MEMBER"
	end
end

function GetClanDivisionName( f6_arg0 )
	if f6_arg0 == ClanDivision.Diamond then
		return "CLANS_DIAMOND_DIVISION"
	elseif f6_arg0 == ClanDivision.Platinum then
		return "CLANS_PLATINUM_DIVISION"
	elseif f6_arg0 == ClanDivision.Gold then
		return "CLANS_GOLD_DIVISION"
	elseif f6_arg0 == ClanDivision.Silver then
		return "CLANS_SILVER_DIVISION"
	elseif f6_arg0 == ClanDivision.Bronze then
		return "CLANS_BRONZE_DIVISION"
	else
		return "CLANS_UNRANKED"
	end
end

function GetClanCTALabel()
	local f7_local0 = CoD.TextSettings.TitleFontSmall
	local self = LUI.UIText.new( {
		leftAnchor = true,
		rightAnchor = false,
		topAnchor = false,
		bottomAnchor = true,
		left = 0,
		width = 400,
		bottom = -GenericFooterDims.Height,
		height = f7_local0.Height,
		font = f7_local0.Font,
		alignment = LUI.Alignment.Left
	} )
	self.id = "ctaHelpLabel"
	self:setText( Engine.Localize( "@CLANS_CLAN_CALL_TO_ACTION" ) )
	return self
end

