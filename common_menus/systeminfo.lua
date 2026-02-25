local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
CoD.PrintModuleLoad( _NAME )
LUI.SystemInfo = InheritFrom( LUI.MenuTemplate )
SystemInfoGlobals = {
	DefaultProperties = {}
}
f0_local0 = 10
LUI.SystemInfo.build = function ( f1_arg0, f1_arg1 )
	local f1_local0 = LUI.MenuTemplate.new( f1_arg0, {
		menu_title = "@PLATFORM_SYSTEM_INFO_CAPS"
	} )
	f1_local0:setClass( LUI.SystemInfo )
	f1_local0:PopulateMissingProps( f1_arg1 )
	f1_local0:ValidateProps( f1_arg1 )
	f1_local0.id = "systemInfo_id"
	local f1_local1 = f1_local0.properties
	local self = LUI.UIVerticalList.new( {
		leftAnchor = true,
		rightAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		left = 0,
		right = 0,
		top = LUI.MenuTemplate.ListTop,
		bottom = 0,
		spacing = f0_local0 * 2
	} )
	self.id = "systemInfoList_id"
	f1_local0.vlist = self
	f1_local0:addElement( self )
	f1_local0:AddInfo( Engine.Localize( "MENU_SYSINFO_VERSION" ), function ()
		return Engine.GetBuildNumber()
	end )
	if Engine.IsMultiplayer() then
		local f1_local3 = Lobby.GetIPAddress()
		if f1_local3 ~= nil then
			f1_local0:AddInfo( Engine.Localize( "MENU_IP_ADDRESS" ), function ()
				return f1_local3
			end )
		end
		f1_local0:AddInfo( Engine.Localize( "MENU_SYSINFO_REGION" ), function ()
			return Lobby.GetGeographicRegion()
		end )
		local f1_local4 = Lobby.GetNATType()
		if f1_local4 ~= nil then
			f1_local0:AddInfo( Engine.Localize( "MENU_SYSINFO_NATTYPE" ), function ()
				return Engine.Localize( f1_local4 )
			end )
		end
		f1_local0:AddInfo( Engine.Localize( "MENU_SYSINFO_BANDWIDTH" ), function ()
			return Lobby.GetBandwidth()
		end )
		f1_local0:AddInfo( Engine.Localize( "MENU_SYSINFO_CONNECTIONTYPE" ), function ()
			return Lobby.IsOnWifi() and Engine.Localize( "MENU_SYSINFO_WIRELESS" ) or Engine.Localize( "MENU_SYSINFO_WIRED" )
		end )
	end
	f1_local0:AddInfo( Engine.Localize( "MENU_SYSINFO_CUSTOMER_SUPPORT_LINK" ), function ()
		return Engine.Localize( "MENU_SYSINFO_CUSTOMER_SUPPORT_URL" )
	end )
	f1_local0:AddBackButton()
	return f1_local0
end

LUI.SystemInfo.PopulateMissingProps = function ( f9_arg0, f9_arg1 )
	if not f9_arg1 then
		f9_arg1 = {}
	end
	if not f9_arg0.properties then
		f9_arg0.properties = f9_arg1
	end
	for f9_local3, f9_local4 in pairs( SystemInfoGlobals.DefaultProperties ) do
		if f9_arg1[f9_local3] == nil then
			f9_arg1[f9_local3] = f9_local4
		end
	end
	if not f9_arg1.exclusiveController then
		f9_arg1.exclusiveController = Engine.GetFirstActiveController()
	end
end

LUI.SystemInfo.ValidateProps = function ( f10_arg0, f10_arg1 )
	
end

LUI.SystemInfo.AddInfo = function ( f11_arg0, f11_arg1, f11_arg2 )
	local f11_local0 = f11_arg0.vlist
	local self = LUI.UIHorizontalList.new( {
		leftAnchor = true,
		topAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		left = 0,
		top = 0,
		width = 800,
		height = LUI.MenuGenericButtons.ButtonLabelFont.Height * 2
	} )
	self.labelValue = f11_arg1
	self.dataFunc = f11_arg2
	self.id = f11_arg1 .. "_id"
	local f11_local2 = LUI.UIBackgroundPanel.new( {
		leftAnchor = true,
		topAnchor = true,
		bottomAnchor = true,
		rightAnchor = true,
		left = -f0_local0,
		top = -f0_local0,
		right = f0_local0,
		bottom = f0_local0
	} )
	self:addElement( f11_local2 )
	local f11_local3 = LUI.UIText.new()
	f11_local3:registerAnimationState( "default", {
		leftAnchor = true,
		topAnchor = true,
		left = f0_local0,
		top = f0_local0,
		width = 400,
		height = LUI.MenuGenericButtons.ButtonLabelFont.Height,
		font = LUI.MenuGenericButtons.ButtonLabelFont.Font,
		alignment = LUI.Alignment.Left
	} )
	f11_local3:animateToState( "default" )
	local f11_local4 = LUI.UIText.new()
	f11_local4:registerAnimationState( "default", {
		rightAnchor = true,
		topAnchor = true,
		right = -f0_local0,
		top = f0_local0,
		width = 400,
		height = LUI.MenuGenericButtons.ButtonLabelFont.Height,
		font = LUI.MenuGenericButtons.ButtonLabelFont.Font,
		alignment = LUI.Alignment.Right
	} )
	f11_local4:animateToState( "default" )
	self.labelText = f11_local3
	self.valueText = f11_local4
	f11_local2:addElement( f11_local3 )
	f11_local2:addElement( f11_local4 )
	LUI.SystemInfo.RefreshItem( self, {} )
	f11_local0:addElement( self )
end

LUI.SystemInfo.RefreshItem = function ( f12_arg0, f12_arg1 )
	local f12_local0 = f12_arg1.labelValue or f12_arg0.labelValue
	local f12_local1 = f12_arg1.dataFunc or f12_arg0.dataFunc
	local f12_local2 = f12_arg0.labelText
	local f12_local3 = f12_local2
	f12_local2 = f12_local2.setText
	local f12_local4
	if f12_local0 then
		f12_local4 = Engine.Localize( f12_local0 )
		if not f12_local4 then
		
		else
			f12_local2( f12_local3, f12_local4 )
			if f12_local1 then
				f12_arg0.valueText:setText( f12_local1() or "" )
			else
				f12_arg0.valueText:setText( "" )
			end
		end
	end
	f12_local4 = ""
end

LUI.MenuBuilder.registerType( "SystemInfo", LUI.SystemInfo.build )
if Engine.InFrontend() and Engine.IsMultiplayer() then
	VLobby.InitMenuMode( "SystemInfo", VirtualLobbyModes.LUI_MODE_OBSCURED, PersistentBackground.StackFunc( PersistentBackground.Variants.SystemInfoBackground ) )
	LUI.FlowManager.RegisterStackResumeBehaviour( "SystemInfo", PersistentBackground.StackFunc( PersistentBackground.Variants.SystemInfoBackground ) )
end
LockTable( _M )
