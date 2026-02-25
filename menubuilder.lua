local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
f0_local0 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setUseStencil( true )
	return self
end

f0_local1 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupPopulationMap()
	return self
end

f0_local2 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupLeakyWatermark()
	return self
end

local f0_local3 = function ( menu, controller )
	local self = LUI.UIElement.new()
	local f4_local1 = nil
	if controller then
		f4_local1 = controller.compassType
	end
	self:setupMinimap( f4_local1 )
	return self
end

local f0_local4 = function ( menu, controller )
	local self = LUI.UIElement.new()
	local f5_local1 = nil
	if controller then
		f5_local1 = controller.compassType
	end
	self:setupMinimapIcons( f5_local1 )
	return self
end

local f0_local5 = function ( f6_arg0, f6_arg1 )
	if not LUI.UIElement.setupCompass then
		return LUI.UIImage.new( f6_arg0, f6_arg1 )
	else
		local self = LUI.UIElement.new()
		self:setupCompass()
		return self
	end
end

local f0_local6 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupUIBindText( controller.dataSource, controller.textFormat, controller.param1 or 0 )
	self:setClass( LUI.UIText )
	return self
end

local f0_local7 = function ( menu, controller )
	local self = LUI.UIImage.new()
	self:setupUIBindImage( controller.dataSource, controller.param1 or 0 )
	return self
end

local f0_local8 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupUIIntWatch( controller.dataSource, controller.param1 or 0 )
	return self
end

local f0_local9 = function ( f10_arg0, f10_arg1, f10_arg2 )
	if f10_arg2 and f10_arg2.textStyle then
		f10_arg0:setTextStyle( f10_arg2.textStyle )
	end
end

local f0_local10 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupUIScorebar( controller.dataSource )
	self.m_maxWidth = controller.maxWidth
	self.m_maxScore = controller.maxScore
	return self
end

local f0_local11 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupActionSlot( controller.slot )
	return self
end

local f0_local12 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupWorldBlur()
	return self
end

local f0_local13 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupScreenshotViewer()
	return self
end

local f0_local14 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupTiles( controller.squareSize )
	self:setTileVertically( controller.tileVertically )
	self:setTileHorizontally( controller.tileHorizontally )
	return self
end

local f0_local15 = function ( menu, controller )
	local self = LUI.UIElement.new()
	self:setupScreenshotViewer()
	return self
end

function buildOwnerDraw( menu, controller )
	local self = LUI.UIElement.new()
	self:setupOwnerdraw( controller.ownerDraw, controller.ownerDrawTextScale, controller.ownerDrawTextStyle )
	return self
end

function buildTextEdit( menu, controller )
	local self = LUI.UIElement.new()
	self:setupTextEdit( controller.max_length, controller.password_field )
	return self
end

function buildLoadingDots( menu, controller )
	local self = LUI.UIElement.new()
	if self.setLoadingDots then
		self:setLoadingDots()
	end
	return self
end

function buildContentServerImage( menu, controller )
	local self = LUI.UIElement.new()
	self:setupContentServerImage()
	self.setFileId = function ( f21_arg0, f21_arg1, f21_arg2 )
		f21_arg0.m_fileId = f21_arg1 or ""
		f21_arg0.m_waitingForDownload = true
		f21_arg0.m_thumbName = f21_arg2 or ""
	end
	
	self:setFileId( controller.file_id, controller.thumbName )
	return self
end

function buildEntityContainer( menu, controller )
	local self = LUI.UIElement.new()
	local f22_local1 = -1
	local f22_local2 = 0
	local f22_local3 = 0
	local f22_local4 = 0
	if controller.entityNum then
		f22_local1 = controller.entityNum
	end
	if controller.offsetX then
		f22_local2 = controller.offsetX
	end
	if controller.offsetY then
		f22_local3 = controller.offsetY
	end
	if controller.offsetZ then
		f22_local4 = controller.offsetZ
	end
	if controller.tag then
		self:setupEntityContainer( f22_local1, f22_local2, f22_local3, f22_local4, controller.tag )
	else
		self:setupEntityContainer( f22_local1, f22_local2, f22_local3, f22_local4 )
	end
	if controller.clampToEdge then
		self:setEntityContainerClamp( true )
	end
	if controller.scaleWithDistance then
		self:setEntityContainerScale( true )
	end
	if controller.transferRotation then
		local f22_local5 = 0
		local f22_local6 = 0
		local f22_local7 = 0
		if controller.pitchOffset then
			f22_local5 = controller.pitchOffset
		end
		if controller.yawOffset then
			f22_local6 = controller.yawOffset
		end
		if controller.rollOffset then
			f22_local7 = controller.rollOffset
		end
		self:setEntityContainerTransferRotation( true, f22_local5, f22_local6, f22_local7 )
	end
	return self
end

m_types_build = {
	UIElement = LUI.UIElement.build,
	UIText = LUI.UIText.build,
	UISimpleTextInternals = LUI.UISimpleTextInternals.build,
	UIBindText = f0_local6,
	UIBindImage = f0_local7,
	UIIntWatch = f0_local8,
	UIImage = LUI.UIImage.build,
	UILitImage = LUI.UILitImage.build,
	UIButton = LUI.UIButton.build,
	UISimpleButtonInternals = LUI.UISimpleButtonInternals.build,
	UITimer = LUI.UITimer.build,
	UIStencil = f0_local0,
	UIVerticalList = LUI.UIVerticalList.build,
	UIVerticalScrollbar = LUI.UIVerticalScrollbar.build,
	UIHorizontalList = LUI.UIHorizontalList.build,
	UIHorizontalSlideList = LUI.UIHorizontalSlideList.build,
	UIBarrelList = LUI.UIBarrelList.build,
	UIGrid = LUI.UIGrid.build,
	UIVerticalNavigator = LUI.UIVerticalNavigator.build,
	UIHorizontalNavigator = LUI.UIHorizontalNavigator.build,
	UIVerticalNetworkedList = LUI.UIVerticalNetworkedList.build,
	UIHorizontalNetworkedList = LUI.UIHorizontalNetworkedList.build,
	UIHorizontalAlignGroup = LUI.UIHorizontalAlignGroup.build,
	UIVerticalNetworkedPane = LUI.UIVerticalNetworkedPane.build,
	UIHorizontalNetworkedPane = LUI.UIHorizontalNetworkedPane.build,
	UIVerticalNetworkedDestructiveList = LUI.UIVerticalNetworkedDestructiveList.build,
	UIHorizontalNetworkedDestructiveList = LUI.UIHorizontalNetworkedDestructiveList.build,
	UIVerticalNetworkedFixedRendererList = LUI.UIVerticalNetworkedFixedRendererList.build,
	UIHorizontalNetworkedFixedRendererList = LUI.UIHorizontalNetworkedFixedRendererList.build,
	UICountdown = LUI.UICountdown.build,
	UILongCountdown = LUI.UILongCountdown.build,
	UITechyDigits = LUI.UITechyDigits.build,
	UIBindButton = LUI.UIBindButton.build,
	UILoadingDots = buildLoadingDots,
	UIBackgroundPanel = LUI.UIBackgroundPanel.build,
	UIScrollIndicator = LUI.UIScrollIndicator.build,
	UIBorder = LUI.UIBorder.build,
	UILine = LUI.UILine.build,
	UIProgressBar = LUI.UIProgressBar.build,
	UIPopulationMap = f0_local1,
	UILeakyWatermark = f0_local2,
	UIMinimap = f0_local3,
	UIMinimapIcons = f0_local4,
	UICompass = f0_local5,
	UIScorebar = f0_local10,
	UIWorldBlur = f0_local12,
	UISafeAreaOverlay = LUI.UISafeAreaOverlay.new,
	UIActionSlot = f0_local11,
	UIScreenshotViewer = f0_local13,
	UICharacterWindow = LUI.UICharacterWindow.build,
	UIOwnerdraw = buildOwnerDraw,
	UITextEdit = buildTextEdit,
	UITiledImage = f0_local14,
	UIEntityContainer = buildEntityContainer,
	ContentServerImage = buildContentServerImage
}
m_types_rebuild = {
	UISimpleButtonInternals = LUI.UISimpleButtonInternals.rebuild
}
m_types_build_properties = {
	UISimpleButtonInternals = LUI.UISimpleButtonInternals.buildProperties,
	UISimpleTextInternals = LUI.UISimpleTextInternals.buildProperties
}
m_types_postbuild = {
	UIText = LUI.UIText.postbuild,
	UICountdown = LUI.UICountdown.postbuild,
	UISimpleTextInternals = LUI.UIText.postbuild,
	UIBindText = f0_local9,
	UIButton = LUI.UIButton.postbuild,
	UIGenericButton = LUI.UIButton.postbuild,
	UISimpleButtonInternals = LUI.UISimpleButtonInternals.postbuild,
	UIVerticalNetworkedList = LUI.UINetworkedPane.postbuild,
	UIHorizontalNetworkedList = LUI.UINetworkedPane.postbuild,
	UIHorizontalAlignGroup = LUI.UINetworkedPane.postbuild,
	UIVerticalNetworkedPane = LUI.UINetworkedPane.postbuild,
	UIHorizontalNetworkedPane = LUI.UINetworkedPane.postbuild,
	UIVerticalNetworkedDestructiveList = LUI.UINetworkedDestructiveList.postbuild,
	UIHorizontalNetworkedDestructiveList = LUI.UINetworkedDestructiveList.postbuild,
	UIVerticalNetworkedFixedRendererList = LUI.UINetworkedFixedRendererList.postbuild,
	UIHorizontalNetworkedFixedRendererList = LUI.UINetworkedFixedRendererList.postbuild,
	UIGenericButton = LUI.UIButton.postbuild
}
m_useNewBuild = {
	UIVerticalNetworkedFixedRendererList = true,
	UIHorizontalNetworkedFixedRendererList = true,
	UIHorizontalNetworkedDestructiveList = true
}
m_popups = {}
m_definitions = {}
m_debugData = {
	lastRequestedMenu = {},
	currentDef = {},
	definitionStack = {}
}
baseAssert = assert
local f0_local16 = function ( f23_arg0, f23_arg1 )
	m_debugData.currentDef = f23_arg0
	m_debugData.definitionStack[#m_debugData.definitionStack + 1] = {
		type = f23_arg0.type,
		id = f23_arg0.id,
		childNum = f23_arg1
	}
end

local f0_local17 = function ()
	m_debugData.definitionStack[#m_debugData.definitionStack] = nil
end

local f0_local18 = function ()
	for f25_local4, f25_local5 in ipairs( m_debugData.definitionStack ) do
		local f25_local3 = f25_local4 .. ") type: " .. f25_local5.type
		if f25_local5.id then
			f25_local3 = f25_local3 .. " id: " .. f25_local5.id
		end
		if f25_local5.childNum then
			f25_local3 = f25_local3 .. " childNum: " .. f25_local5.childNum
		end
		DebugPrint( f25_local3 )
	end
	DebugPrint( "Current itemDef: " )
	defPrint( m_debugData.currentDef )
end

local f0_local19 = function ( f26_arg0, f26_arg1, ... )
	if not f26_arg0 then
		if type( f26_arg1 ) == "string" then
			DebugPrint( "Error: " .. string.format( f26_arg1, ... ) )
		end
		DebugPrint( "Error Making Menu: " .. tostring( m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu] ) )
		f0_local18()
		baseAssert( f26_arg0, ... )
	end
end

function defPrint( f27_arg0, f27_arg1 )
	if not f27_arg1 then
		f27_arg1 = 0
	end
	for f27_local4, f27_local5 in pairs( f27_arg0 ) do
		local f27_local6 = string.rep( "  ", f27_arg1 ) .. f27_local4 .. ": "
		if type( f27_local5 ) == "table" then
			DebugPrint( f27_local6 )
			defPrint( f27_local5, f27_arg1 + 1 )
		else
			DebugPrint( f27_local6 .. tostring( f27_local5 ) )
		end
		local f27_local3 = getmetatable( f27_arg0 )
		if f27_local3 and f27_local3.__index then
			DebugPrint( f27_local6 .. "__index" )
			defPrint( f27_local3.__index, f27_arg1 + 1 )
		end
	end
end

assert = f0_local19
function registerDef( f28_arg0, f28_arg1 )
	assert( m_definitions[f28_arg0] == nil, "This type has already been registered! " .. f28_arg0 )
	assert( m_types_build[f28_arg0] == nil, "This type is a basic element type that has been registered! " .. f28_arg0 )
	assert( type( f28_arg1 ) == "function", "Attempting to register old style type definition!  See wiki for info on how to update your def.  def = " .. f28_arg0 )
	m_definitions[f28_arg0] = f28_arg1
end

function registerNewDef( f29_arg0, f29_arg1 )
	m_useNewBuild[f29_arg0] = true
	registerDef( f29_arg0, f29_arg1 )
end

function registerPopupDef( f30_arg0, f30_arg1, f30_arg2, f30_arg3 )
	assert( m_popups[f30_arg0] == nil, "This popup has already been registered! " .. f30_arg0 )
	m_popups[f30_arg0] = {
		priority = f30_arg2 or LUI.UIRoot.childPriorities.modal,
		immediateProcessing = not f30_arg3
	}
	registerDef( f30_arg0, f30_arg1 )
end

function registerType( f31_arg0, f31_arg1 )
	assert( m_definitions[f31_arg0] == nil, "This type has already been registered! " .. f31_arg0 )
	assert( m_types_build[f31_arg0] == nil, "This type is a basic element type that has been registered! " .. f31_arg0 )
	assert( type( f31_arg1 ) == "function", "The buildFunction for this type is not a function!  typeName = " .. f31_arg0 )
	m_types_build[f31_arg0] = f31_arg1
end

function registerPopupType( f32_arg0, f32_arg1, f32_arg2, f32_arg3 )
	assert( m_popups[f32_arg0] == nil, "This popup has already been registered! " .. f32_arg0 )
	m_popups[f32_arg0] = {
		priority = f32_arg2 or LUI.UIRoot.childPriorities.modal,
		immediateProcessing = not f32_arg3
	}
	registerType( f32_arg0, f32_arg1 )
end

function isDefRegistered( f33_arg0 )
	return m_definitions[f33_arg0] ~= nil
end

function getPopupData( f34_arg0 )
	return m_popups[f34_arg0]
end

g_keyWordList = hashset( {
	"properties",
	"children",
	"childrenFeeder",
	"states",
	"id",
	"type",
	"handlers"
} )
function validateName( f35_arg0 )
	if g_keyWordList[f35_arg0] then
		assert( false, "It appears that you are using the keyword '" .. f35_arg0 .. "' as a member name, are you sure this is set up correctly?" )
	end
end

function prepareStates( f36_arg0, f36_arg1, f36_arg2, f36_arg3, f36_arg4 )
	if f36_arg1.states then
		assert( f36_arg1.states.default, "No default state provided for element definition" )
		for f36_local3, f36_local4 in pairs( f36_arg1.states ) do
			validateName( f36_local3 )
			f36_local4 = LUI.UIElement.buildState( f36_local4, f36_arg1, f36_arg2 )
			if f36_arg1.debug or f36_arg2 and f36_arg2.debug then
				DebugPrint( "Printing out formatted state:" )
				defPrint( builtState )
			end
			f36_arg0:registerAnimationState( f36_local3, f36_local4 )
			if not (f36_local3 ~= "default" or f36_arg3 and f36_arg4) or f36_local4.animateOnRefresh then
				f36_arg0:animateToStateInC( f36_local3 )
			end
		end
	end
end

function prepareStatesNew( f37_arg0, f37_arg1, f37_arg2, f37_arg3, f37_arg4 )
	if f37_arg1.states then
		f37_arg0.states = {}
		assert( f37_arg1.states.default, "No default state provided for element definition" )
		for f37_local4, f37_local3 in pairs( f37_arg1.states ) do
			validateName( f37_local4 )
			if not (f37_local4 ~= "default" or f37_arg3 and f37_arg4) or f37_local3.animateOnRefresh then
				f37_local3 = LUI.UIElement.buildState( f37_local3, f37_arg1, f37_arg2 )
				if f37_arg1.debug or f37_arg2 and f37_arg2.debug then
					DebugPrint( "Printing out formatted state:" )
					defPrint( builtState )
				end
				f37_arg0:registerAnimationState( f37_local4, f37_local3 )
				f37_arg0:animateToStateInC( f37_local4 )
			end
			f37_arg0.states[f37_local4] = f37_local3
		end
	end
end

function buildChildren( f38_arg0, f38_arg1, f38_arg2, f38_arg3 )
	assert( not f38_arg2.type, "It appears that the children list is not a list but instead is a single element definition." )
	for f38_local3, f38_local4 in ipairs( f38_arg2 ) do
		local f38_local5 = buildItems( f38_local4, f38_arg1, f38_arg0, f38_local3, f38_arg3 )
		f38_local5:close()
		f38_arg0:addElement( f38_local5 )
	end
	f38_arg0:processEvent( {
		name = "update_navigation"
	} )
end

function buildChildrenForceNew( f39_arg0, f39_arg1, f39_arg2, f39_arg3 )
	assert( not f39_arg2.type, "It appears that the children list is not a list but instead is a single element definition." )
	for f39_local3, f39_local4 in ipairs( f39_arg2 ) do
		local f39_local5 = buildItemsForceNew( f39_local4, f39_arg1, f39_arg0, f39_local3, f39_arg3 )
		f39_local5:close()
		f39_arg0:addElement( f39_local5 )
	end
	f39_arg0:processEvent( {
		name = "update_navigation"
	} )
end

local f0_local20 = function ( f40_arg0, f40_arg1 )
	if type( f40_arg0 ) == "table" and f40_arg0.isProperty then
		return f40_arg0.func( f40_arg1 )
	else
		return f40_arg0
	end
end

function buildItemsForceNew( f41_arg0, f41_arg1, f41_arg2, f41_arg3, f41_arg4 )
	m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu + 1] = true
	local f41_local0 = buildItems( f41_arg0, f41_arg1, f41_arg2, f41_arg3, f41_arg4 )
	m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu] = nil
	return f41_local0
end

function buildItems( f42_arg0, f42_arg1, f42_arg2, f42_arg3, f42_arg4 )
	if m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu] == true or m_useNewBuild[m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu]] or m_useNewBuild[f42_arg0.type] then
		return buildItemsNew( f42_arg0, f42_arg0, f42_arg1, f42_arg2, f42_arg3, f42_arg4 )
	else
		return buildItemsOld( f42_arg0, f42_arg1, f42_arg2, f42_arg3, f42_arg4 )
	end
end

function buildItemsOld( f43_arg0, f43_arg1, f43_arg2, f43_arg3, f43_arg4 )
	assert( f43_arg0.type, "No type in itemDef!" )
	f0_local16( f43_arg0, f43_arg3 )
	Memory.CheckLow()
	local f43_local0 = f43_arg4 or f43_arg0.disabled
	if m_definitions[f43_arg0.type] then
		local f43_local1 = nil
		if type( m_definitions[f43_arg0.type] ) == "function" then
			f43_local1 = m_definitions[f43_arg0.type]()
		else
			f43_local1 = m_definitions[f43_arg0.type]
		end
		f43_arg0.type = nil
		if not f43_local1.properties then
			f43_local1.properties = {}
		end
		if f43_arg0.properties and f43_local1.properties then
			for f43_local5, f43_local6 in pairs( f43_arg0.properties ) do
				validateName( f43_local5 )
				f43_local1.properties[f43_local5] = f43_local6
			end
			f43_arg0.properties = nil
		end
		for f43_local5, f43_local6 in pairs( f43_arg0 ) do
			f43_local1[f43_local5] = f43_local6
		end
		f43_local2 = buildItems( f43_local1, f43_arg1, f43_arg2, f43_local0 )
		if f43_local2 and f43_local2.properties then
			f43_local2.m_ownerController = f43_local2.properties.exclusiveController
		end
		f0_local17()
		return f43_local2
	else
		assert( m_types_build[f43_arg0.type], "Unknown type for element definition: " .. f43_arg0.type )
		local f43_local1 = f43_arg0.properties or f43_arg1
		if f43_local1 then
			for f43_local5, f43_local6 in pairs( f43_local1 ) do
				validateName( f43_local5 )
				if type( f43_local6 ) == "table" and f43_local6.isProperty then
					f43_local1[f43_local5] = f43_local6.func( f43_arg1 )
				end
			end
		end
		local f43_local2 = nil
		local f43_local3 = true
		if f43_arg2 and f43_arg0.id then
			f43_local2 = f43_arg2:getChildById( f43_arg0.id )
		end
		if not f43_local2 then
			f43_local3 = false
			f43_local2 = m_types_build[f43_arg0.type]( f43_arg0, f43_local1, f43_arg3 )
		end
		f43_local2._marked = true
		f43_local2._fromMenuBuilder = true
		f43_local2._isRefresh = f43_local3
		if f43_arg1 and f43_arg1.exclusiveController and not f43_local1.exclusiveController then
			f43_local1.exclusiveController = f43_arg1.exclusiveController
		end
		if f43_local1 then
			f43_local2.m_ownerController = f43_local1.exclusiveController
		end
		if not (not f43_local1 or not f43_local1.debug) or f43_arg0.debug then
			DebugPrint( "Printing out item Props:" )
			defPrint( f43_local1 )
			DebugPrint( "Printing out item Def:" )
			defPrint( f43_arg0 )
			f43_local1.debug = nil
			f43_arg0.debug = nil
		end
		if f43_arg0.focusable == true or f43_arg0.focusable == nil and f43_local2.focusable then
			f43_local2:makeFocusable()
		elseif f43_arg0.focusable == false then
			f43_local2:makeNotFocusable()
		end
		if f43_arg0.handleMouseMove == false then
			f43_local2:setHandleMouseMove( false )
		end
		if f43_arg0.handleMouseButton == false then
			f43_local2:setHandleMouseButton( false )
		end
		if f43_arg0.ignoreMouseFocus then
			f43_local2:makeFocusable()
			f43_local2.m_ignoreMouseFocus = true
		end
		if f43_arg0.useGameTime ~= nil then
			f43_local2:setUseGameTime( f43_arg0.useGameTime )
		end
		f43_local2.m_outsideParentList = f43_local2.m_outsideParentList or false
		f43_local2.m_requireFocusType = f43_arg0.requireFocusType
		if f43_arg0.childrenFeeder then
			local f43_local4 = f43_arg0.childrenFeeder
			if type( f43_local4 ) == "table" and f43_local4.isProperty then
				f43_local4 = f43_arg0.childrenFeeder.func( f43_local1 )
			end
			assert( type( f43_local4 ) == "function", "Feeders must be a function or referenced by the MBh.Property helper" )
			f43_arg0.children = f43_local4( f43_local1 )
			f43_local2.childrenFeeder = f43_local4
			f43_local2:registerEventHandler( "menu_refresh", HandleMenuRefresh )
		end
		if f43_arg0.children then
			for f43_local7, f43_local8 in ipairs( f43_arg0.children ) do
				if f43_local8.disabledFunc then
					f43_local2:registerEventHandler( "menu_refresh", HandleMenuRefresh )
					f43_local2.children = f43_arg0.children
					break
				end
			end
		end
		if f43_arg0.id then
			f43_local2.id = f43_arg0.id
		end
		if f43_arg0.listDefaultFocus then
			f43_local2.listDefaultFocus = true
		end
		assert( not f43_arg0.additionalHandlers, "The additional_handlers must be specified inside the 'properties' tables, not in the main definition" )
		prepareStates( f43_local2, f43_arg0, f43_local1, f43_local3, f43_local0 )
		if f43_arg0.handlers then
			for f43_local7, f43_local8 in pairs( f43_arg0.handlers ) do
				if f43_local7 == "omnvar_update" then
					assert( type( f43_local8 ) == "table", "omnvar_update should be a table of handlers for specific omnvars" )
					local f43_local9 = f43_local2:getRootParent()
					f43_local9 = f43_local9.eventCatcher
					for f43_local13, f43_local14 in pairs( f43_local8 ) do
						f43_local9:registerOmnvarHandler( f43_local2, f43_local13, f0_local20( f43_local14, f43_local1 ) )
					end
				end
				if f43_local7 == "dvar_update" then
					assert( type( f43_local8 ) == "table", "dvar_update should be a table of handlers for specific dvars" )
					local f43_local9 = f43_local2:getRootParent()
					f43_local9 = f43_local9.eventCatcher
					for f43_local13, f43_local14 in pairs( f43_local8 ) do
						f43_local9:registerDvarHandler( f43_local2, f43_local13, f0_local20( f43_local14, f43_local1 ) )
					end
				end
				f43_local2:registerEventHandler( f43_local7, f0_local20( f43_local8, f43_local1 ) )
			end
		else
			f43_arg0.handlers = {}
		end
		if f43_local1 and f43_local1.additional_handlers then
			assert( not f43_local1.additional_handlers.omnvar_update, "Omnvar_update events don't support being an 'additional_handler'" )
			assert( not f43_local1.additional_handlers.dvar_update, "Dvar_update events don't support being an 'additional_handler'" )
			for f43_local7, f43_local8 in pairs( f43_local1.additional_handlers ) do
				if not (not f43_local3 or not f43_arg0.handlers[f43_local7]) or not f43_local3 then
					f43_local2:addEventHandler( f43_local7, f43_local8 )
				end
			end
			f43_local1.additional_handlers = nil
		end
		f43_local2.properties = f43_local1
		if f43_arg0.children then
			buildChildren( f43_local2, f43_local1, f43_arg0.children, f43_local0 )
		end
		if f43_local2.disabledStateChange then
			if f43_local2.disabled then
				f43_local2:processEvent( {
					name = "disable"
				} )
			else
				f43_local2:processEvent( {
					name = "enable"
				} )
			end
		end
		if f43_local2.locked then
			f43_local2:processEvent( {
				name = "lock"
			} )
		end
		if f43_arg0.isSignInMenu then
			f43_local2.isSignInMenu = f43_arg0.isSignInMenu
		end
		if m_types_postbuild[f43_arg0.type] ~= nil then
			m_types_postbuild[f43_arg0.type]( f43_local2, f43_arg0, f43_local1 )
		end
		f0_local17()
		return f43_local2
	end
end

function buildItemsNew( f44_arg0, f44_arg1, f44_arg2, f44_arg3, f44_arg4, f44_arg5 )
	assert( f44_arg1.type, "No type in evalDef!" )
	f0_local16( f44_arg1, f44_arg4 )
	local f44_local0 = f44_arg5 or f44_arg0.disabled
	if not f44_arg1.properties then
		f44_arg1.properties = {}
	end
	if m_definitions[f44_arg1.type] then
		local f44_local1 = nil
		if type( m_definitions[f44_arg1.type] ) == "function" then
			f44_local1 = m_definitions[f44_arg1.type]()
		else
			f44_local1 = m_definitions[f44_arg1.type]
		end
		if f44_local1.states_locked then
			assert( not f44_arg0.states, "You aren't allowed to specify states on a '" .. f44_arg1.type .. "' object." )
		end
		if not f44_local1.properties then
			f44_local1.properties = {}
		end
		LUI.InheritCopy( f44_arg0.properties, f44_local1.properties, true )
		if f44_local1.handlers then
			if not f44_arg0.handlers then
				f44_arg0.handlers = {}
			end
			LUI.InheritCopy( f44_arg0.handlers, f44_local1.handlers )
		end
		if f44_local1.states then
			if not f44_arg0.states then
				f44_arg0.states = {}
			end
			LUI.InheritCopy( f44_arg0.states, f44_local1.states )
		end
		LUI.InheritCopy( f44_arg0, f44_local1 )
		local f44_local2 = buildItemsNew( f44_arg0, f44_local1, f44_arg2, f44_arg3, f44_local0 )
		if f44_local2 and f44_local2.properties then
			f44_local2.m_ownerController = f44_local2.properties.exclusiveController
		end
		f0_local17()
		return f44_local2
	end
	assert( m_types_build[f44_arg1.type], "Unknown type for element definition: " .. f44_arg1.type )
	LUI.InheritCopy( f44_arg0.properties, f44_arg2 )
	local f44_local1 = nil
	local f44_local2 = true
	if f44_arg3 and f44_arg0.id then
		f44_local1 = f44_arg3:getChildById( f44_arg0.id )
	end
	if not f44_local1 then
		f44_local2 = false
		f44_local1 = m_types_build[f44_arg1.type]( f44_arg0, f44_arg0.properties, f44_arg4 )
	elseif m_types_rebuild[f44_arg1.type] then
		m_types_rebuild[f44_arg1.type]( f44_local1 )
	end
	if f44_arg0.id then
		f44_local1.id = f44_arg0.id
	end
	f44_local1.disabledFunc = f44_arg0.disabledFunc
	f44_local1._marked = true
	f44_local1._fromMenuBuilder = true
	f44_local1._isRefresh = f44_local2
	f44_local1.builtByNewBuilder = true
	f44_local1.properties = LUI.InheritProxy( f44_arg0.properties )
	if f44_arg0.propertiesPostFeeder then
		f44_arg0.propertiesPostFeeder( f44_local1.properties )
	end
	if m_types_build_properties[f44_arg1.type] ~= nil then
		m_types_build_properties[f44_arg1.type]( f44_local1 )
	end
	if f44_arg2 and f44_arg2.exclusiveController and f44_local1.properties and not f44_local1.properties.exclusiveController then
		f44_local1.properties.exclusiveController = f44_arg2.exclusiveController
	end
	if f44_local1.properties then
		f44_local1.m_ownerController = f44_local1.properties.exclusiveController
	end
	if not (not f44_local1.properties or not f44_local1.properties.debug) or f44_arg0.debug then
		DebugPrint( "Printing out item Props:" )
		defPrint( f44_local1.properties )
		DebugPrint( "Printing out item Def:" )
		defPrint( f44_arg0 )
		f44_local1.properties.debug = nil
		f44_arg0.debug = nil
	end
	if f44_arg0.focusable or f44_arg0.focusable == nil and f44_local1.focusable then
		f44_local1:makeFocusable()
	elseif f44_arg0.focusable == false then
		f44_local1:makeNotFocusable()
	end
	if f44_arg0.handleMouseMove == false then
		f44_local1:setHandleMouseMove( false )
	end
	if f44_arg0.handleMouseButton == false then
		f44_local1:setHandleMouseButton( false )
	end
	if f44_arg0.ignoreMouseFocus then
		f44_local1:makeFocusable()
		f44_local1.m_ignoreMouseFocus = true
	end
	if f44_arg0.useGameTime ~= nil then
		f44_local1:setUseGameTime( f44_arg0.useGameTime )
	end
	if f44_arg0.childrenFeeder then
		local f44_local3 = f44_arg0.childrenFeeder
		if type( f44_local3 ) == "table" and f44_local3.isProperty then
			f44_local3 = f44_arg0.childrenFeeder.func( f44_local1.properties )
		end
		assert( type( f44_local3 ) == "function", "Feeders must be a function or referenced by the MBh.Property helper" )
		f44_local1.childrenFeeder = f44_local3
	end
	if f44_local1.childrenFeeder then
		f44_arg0.children = f44_local1.childrenFeeder( f44_local1.properties, f44_local1.id )
		f44_local1:registerEventHandler( "menu_refresh", HandleMenuRefresh )
	end
	if f44_arg0.childrenPostFeeder then
		f44_arg0.children = f44_arg0.childrenPostFeeder( f44_local1.properties, f44_arg0.children )
	end
	if f44_arg0.children then
		for f44_local6, f44_local7 in ipairs( f44_arg0.children ) do
			if f44_local7.disabledFunc or f44_local7.properties and f44_local7.properties.disabledFunc then
				f44_local1:registerEventHandler( "menu_refresh", HandleMenuRefresh )
				f44_local1.children = f44_arg0.children
				break
			end
		end
	end
	if f44_local1.properties.refreshable then
		f44_local1:registerEventHandler( "menu_refresh", HandleMenuRefresh )
	end
	if f44_arg0.locked then
		f44_local1.locked = true
	end
	if f44_arg0.listDefaultFocus then
		f44_local1.listDefaultFocus = true
	end
	assert( not f44_arg0.additionalHandlers, "The additional_handlers must be specified inside the 'properties' tables, not in the main definition" )
	prepareStatesNew( f44_local1, f44_arg0, f44_local1.properties, f44_local2, f44_local0 )
	if f44_arg0.handlers then
		for f44_local6, f44_local7 in pairs( f44_arg0.handlers ) do
			if f44_local6 == "omnvar_update" then
				assert( type( f44_local7 ) == "table", "omnvar_update should be a table of handlers for specific omnvars" )
				local f44_local8 = f44_local1:getRootParent()
				f44_local8 = f44_local8.eventCatcher
				for f44_local12, f44_local13 in pairs( f44_local7 ) do
					f44_local8:registerOmnvarHandler( f44_local1, f44_local12, f0_local20( f44_local13, f44_local1.properties ) )
				end
			end
			if f44_local6 == "dvar_update" then
				assert( type( f44_local7 ) == "table", "dvar_update should be a table of handlers for specific dvars" )
				local f44_local8 = f44_local1:getRootParent()
				f44_local8 = f44_local8.eventCatcher
				for f44_local12, f44_local13 in pairs( f44_local7 ) do
					f44_local8:registerDvarHandler( f44_local1, f44_local12, f0_local20( f44_local13, f44_local1.properties ) )
				end
			end
			f44_local1:registerEventHandler( f44_local6, f0_local20( f44_local7, f44_local1.properties ) )
		end
	else
		f44_arg0.handlers = {}
	end
	if f44_local1.properties and f44_local1.properties.additional_handlers then
		assert( not f44_local1.properties.additional_handlers.omnvar_update, "Omnvar_update events don't support being an 'additional_handler'" )
		assert( not f44_local1.properties.additional_handlers.dvar_update, "Dvar_update events don't support being an 'additional_handler'" )
		for f44_local6, f44_local7 in pairs( f44_local1.properties.additional_handlers ) do
			if not (not f44_local2 or not f44_arg0.handlers[f44_local6]) or not f44_local2 then
				f44_local1:addEventHandler( f44_local6, f44_local7 )
			end
		end
		f44_local1.properties.additional_handlers = nil
	end
	if f44_arg0.children then
		buildChildren( f44_local1, f44_local1.properties, f44_arg0.children, f44_local0 )
	end
	if f44_arg0.postBuildHandler then
		f44_arg0.postBuildHandler( f44_local1 )
	end
	if m_types_postbuild[f44_arg1.type] ~= nil then
		m_types_postbuild[f44_arg1.type]( f44_local1, f44_arg0, f44_local1.properties )
	end
	f0_local17()
	return f44_local1
end

function buildMenu( f45_arg0, f45_arg1 )
	m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu + 1] = f45_arg0
	m_debugData.definitionStack = {}
	if not f45_arg1 then
		f45_arg1 = {}
	end
	local f45_local0 = buildItems( {
		type = f45_arg0,
		properties = f45_arg1
	}, {}, nil )
	LUI.ComScore.LogScreenView( f45_arg1.exclusiveController, f45_arg0 )
	m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu] = nil
	return f45_local0
end

function unmarkChildren( f46_arg0 )
	local f46_local0 = f46_arg0:getFirstChild()
	while f46_local0 ~= nil do
		local f46_local1 = f46_local0:getNextSibling()
		f46_local0._marked = false
		unmarkChildren( f46_local0 )
		f46_local0 = f46_local1
	end
end

function closeUnmarkedChildren( f47_arg0 )
	local f47_local0 = f47_arg0:getFirstChild()
	while f47_local0 ~= nil do
		local f47_local1 = f47_local0:getNextSibling()
		if f47_local0._fromMenuBuilder and not f47_local0._marked then
			f47_local0:close()
		else
			closeUnmarkedChildren( f47_local0 )
		end
		f47_local0 = f47_local1
	end
end

function HandleMenuRefresh( f48_arg0, f48_arg1 )
	m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu + 1] = f48_arg0.builtByNewBuilder
	unmarkChildren( f48_arg0 )
	local f48_local0 = f48_arg0.children
	if f48_arg0.childrenFeeder then
		f48_local0 = f48_arg0.childrenFeeder( f48_arg0.properties )
	end
	local f48_local1 = f48_arg0:getAllFocusedChildren()
	if #f48_local1 > 0 then
		f48_arg0:saveState()
	end
	m_debugData.definitionStack = {}
	buildChildren( f48_arg0, f48_arg0.properties, f48_local0 )
	closeUnmarkedChildren( f48_arg0 )
	if #f48_local1 > 0 then
		local f48_local2, f48_local3 = f48_arg0:restoreState( true )
		if f48_local3 == 0 then
			f48_arg0:clearSavedState()
			f48_arg0:processEvent( {
				name = "gain_focus"
			} )
		end
	end
	f48_arg0:processEvent( {
		name = "element_refresh",
		dispatchChildren = true
	} )
	m_debugData.lastRequestedMenu[#m_debugData.lastRequestedMenu] = nil
end

function BuildAddChild( f49_arg0, f49_arg1, f49_arg2 )
	local f49_local0 = nil
	if type( f49_arg1 ) == "table" then
		if f49_arg2 == true then
			f49_local0 = buildItemsForceNew( f49_arg1, f49_arg0.properties or {}, f49_arg0 )
		else
			f49_local0 = buildItems( f49_arg1, f49_arg0.properties or {}, f49_arg0 )
		end
	else
		f49_local0 = f49_arg1
	end
	f49_arg0:addElement( f49_local0 )
	return f49_local0
end

function BuildRegisteredType( f50_arg0, f50_arg1 )
	assert( type( f50_arg0 ) == "string" )
	assert( m_types_build[f50_arg0], "Could not find a constructor for " .. f50_arg0 .. "." .. (m_definitions[f50_arg0] and " Use 'LUI.MenuBuilder.BuildAddChild' to build elements registered using the deprecated MenuBuilder" or "") )
	return m_types_build[f50_arg0]( nil, f50_arg1 )
end

function AnimStateBasedOn( f51_arg0, f51_arg1 )
	return setmetatable( f51_arg1, {
		__index = f51_arg0
	} )
end

LockTable( _M )
