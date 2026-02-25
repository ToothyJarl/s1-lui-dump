local f0_local0 = module
local f0_local1, f0_local2 = ...
f0_local0( f0_local1, package.seeall )
function Property( f1_arg0, f1_arg1 )
	local f1_local0 = {}
	assert( f1_arg0, "No property name given" )
	f1_local0.propName = f1_arg0
	f1_local0.propAlias = f1_arg1
	f1_local0.isProperty = true
	f1_local0.func = function ( f2_arg0 )
		local f2_local0 = assert
		local f2_local1
		if f2_arg0[f1_local0.propName] == nil and (f1_local0.propAlias == nil or f2_arg0[f1_local0.propAlias] == nil) then
			f2_local1 = false
		else
			f2_local1 = true
		end
		f2_local0( f2_local1, "Could not find property named " .. f1_local0.propName )
		if f2_arg0[f1_local0.propName] ~= nil then
			return f2_arg0[f1_local0.propName]
		else
			return f2_arg0[f1_local0.propAlias]
		end
	end
	
	return f1_local0
end

function PropertyOrDefault( f3_arg0, f3_arg1 )
	local f3_local0 = {}
	assert( f3_arg0, "No property name given" )
	f3_local0.propName = f3_arg0
	f3_local0.propAlias = propAlias
	f3_local0.isProperty = true
	f3_local0.func = function ( f4_arg0 )
		local f4_local0 = assert
		local f4_local1
		if f4_arg0[f3_local0.propName] == nil and f3_arg1 == nil then
			f4_local1 = false
		else
			f4_local1 = true
		end
		f4_local0( f4_local1, "Could not find property named " .. f3_local0.propName .. " and no default value is given." )
		if f4_arg0[f3_local0.propName] ~= nil then
			return f4_arg0[f3_local0.propName]
		else
			return f3_arg1
		end
	end
	
	return f3_local0
end

function OppositeProperty( f5_arg0 )
	local f5_local0 = {}
	assert( f5_arg0, "No property name given" )
	f5_local0.propName = f5_arg0
	f5_local0.isProperty = true
	f5_local0.func = function ( f6_arg0 )
		assert( f6_arg0[f5_local0.propName] ~= nil, "Could not find property named " .. f5_local0.propName )
		if type( f6_arg0[f5_local0.propName] ) == "number" then
			return -f6_arg0[f5_local0.propName]
		elseif type( f6_arg0[f5_local0.propName] ) == "boolean" then
			return not f6_arg0[f5_local0.propName]
		else
			assert( false, "Property " .. f5_local0.propName .. " should be a number or a boolean for use with the OppositeProperty helper" )
		end
	end
	
	return f5_local0
end

function HalfProperty( f7_arg0 )
	local f7_local0 = {}
	assert( f7_arg0, "No property name given" )
	f7_local0.propName = f7_arg0
	f7_local0.isProperty = true
	f7_local0.func = function ( f8_arg0 )
		assert( f8_arg0[f7_local0.propName] ~= nil, "Could not find property named " .. f7_local0.propName )
		if type( f8_arg0[f7_local0.propName] ) == "number" then
			return 0.5 * f8_arg0[f7_local0.propName]
		else
			assert( false, "Property " .. f7_local0.propName .. " should be a number for use with the HalfProperty helper" )
		end
	end
	
	return f7_local0
end

function HalfOppositeProperty( f9_arg0 )
	local f9_local0 = {}
	assert( f9_arg0, "No property name given" )
	f9_local0.propName = f9_arg0
	f9_local0.isProperty = true
	f9_local0.func = function ( f10_arg0 )
		assert( f10_arg0[f9_local0.propName] ~= nil, "Could not find property named " .. f9_local0.propName )
		if type( f10_arg0[f9_local0.propName] ) == "number" then
			return -0.5 * f10_arg0[f9_local0.propName]
		else
			assert( false, "Property " .. f9_local0.propName .. " should be a number for use with the HalfOppositeProperty helper" )
		end
	end
	
	return f9_local0
end

function RunPropertyFunc( f11_arg0 )
	return function ( f12_arg0, f12_arg1 )
		if f12_arg0.properties[f11_arg0] and type( f12_arg0.properties[f11_arg0] ) == "function" then
			f12_arg0.properties[f11_arg0]( f12_arg0, f12_arg1 )
		end
	end
	
end

function ParentProperty( f13_arg0 )
	local f13_local0 = f13_arg0
	return function ( f14_arg0, f14_arg1 )
		assert( f14_arg1, "ParentProperty can only be included inside the property section" )
		return f14_arg1[f13_local0]
	end
	
end

function TryProperty( f15_arg0 )
	local f15_local0 = f15_arg0
	return function ( f16_arg0 )
		return f16_arg0[f15_local0]
	end
	
end

function NegateProperty( f17_arg0 )
	local f17_local0 = {}
	assert( f17_arg0, "No input given" )
	f17_local0.isProperty = true
	f17_local0.func = function ( f18_arg0 )
		return -f17_arg0.func( f18_arg0 )
	end
	
	return f17_local0
end

function IndexProperty( f19_arg0, f19_arg1 )
	local f19_local0 = {}
	assert( f19_arg0, "No input given" )
	assert( f19_arg1, "No index given" )
	f19_local0.index = f19_arg1
	f19_local0.isProperty = true
	f19_local0.func = function ( f20_arg0 )
		local f20_local0 = f19_arg0.func( f20_arg0 )
		return f20_local0[f19_local0.index]
	end
	
	return f19_local0
end

function SumProperties( f21_arg0, f21_arg1 )
	local f21_local0 = {}
	assert( f21_arg0, "No input given" )
	assert( f21_arg1, "No input given" )
	f21_local0.isProperty = true
	f21_local0.func = function ( f22_arg0 )
		return f21_arg0.func( f22_arg0 ) + f21_arg1.func( f22_arg0 )
	end
	
	return f21_local0
end

function Function( f23_arg0 )
	local f23_local0 = f23_arg0
	return function ( f24_arg0 )
		return f23_local0( f24_arg0 )
	end
	
end

function BaseState( f25_arg0, f25_arg1 )
	local f25_local0 = f25_arg0
	local f25_local1 = f25_arg1
	if not f25_local1 then
		f25_local1 = {}
	end
	return function ( f26_arg0 )
		assert( f26_arg0 )
		assert( f26_arg0.states )
		assert( f26_arg0.states[f25_local0], "Could not find base state " .. f25_local0 )
		assert( type( f26_arg0.states[f25_local0] ) == "table", "Must only use BaseState on non-derived states! state = " .. f25_local0 )
		local f26_local0 = {}
		for f26_local4, f26_local5 in pairs( f26_arg0.states[f25_local0] ) do
			f26_local0[f26_local4] = f26_local5
		end
		for f26_local4, f26_local5 in pairs( f25_local1 ) do
			f26_local0[f26_local4] = f26_local5
		end
		return f26_local0
	end
	
end

function OpenMenu( f27_arg0, f27_arg1, f27_arg2, f27_arg3 )
	local f27_local0 = f27_arg0
	local f27_local1 = f27_arg1
	local f27_local2 = f27_arg2
	local f27_local3 = f27_arg3
	return function ( f28_arg0, f28_arg1 )
		LUI.FlowManager.RequestAddMenu( f28_arg0, f27_local0, f27_local1, f28_arg1.controller, f27_local2, f27_local3 )
	end
	
end

function PopupMenu( f29_arg0, f29_arg1, f29_arg2, f29_arg3 )
	local f29_local0 = f29_arg0
	local f29_local1 = f29_arg1
	local f29_local2 = f29_arg2
	local f29_local3 = f29_arg3
	return function ( f30_arg0, f30_arg1 )
		LUI.FlowManager.RequestPopupMenu( f30_arg0, f29_local0, f29_local1, f30_arg1.controller, f29_local2, f29_local3 )
	end
	
end

function LeaveMenu()
	return function ( f32_arg0, f32_arg1 )
		LUI.FlowManager.RequestLeaveMenu( f32_arg0 )
	end
	
end

function LeaveMenuByName( f33_arg0 )
	return function ( f34_arg0, f34_arg1 )
		LUI.FlowManager.RequestLeaveMenuByName( f33_arg0 )
	end
	
end

function RestoreMenu( f35_arg0, f35_arg1, f35_arg2 )
	return function ( f36_arg0, f36_arg1 )
		LUI.FlowManager.RequestRestoreMenu( f36_arg0, f35_arg0, f35_arg1, f36_arg1.controller, f35_arg2 )
	end
	
end

function CloseAllMenus()
	return function ( f38_arg0, f38_arg1 )
		LUI.FlowManager.RequestCloseAllMenus( f38_arg0, nil )
	end
	
end

function OpenOldMenu( f39_arg0 )
	local f39_local0 = f39_arg0
	return function ( f40_arg0, f40_arg1 )
		LUI.FlowManager.RequestOldMenu( f40_arg0, f39_local0 )
	end
	
end

function EmitEvent( f41_arg0 )
	local f41_local0 = f41_arg0
	if type( f41_local0 ) == "string" then
		f41_local0 = {
			name = f41_local0
		}
	end
	return function ( f42_arg0, f42_arg1 )
		f42_arg0:processEvent( f41_local0 )
	end
	
end

function EmitEventToParent( f43_arg0, f43_arg1 )
	local f43_local0
	if f43_arg1 then
		f43_local0 = f43_arg1.saveOriginal
		if not f43_local0 then
		
		else
			local f43_local1 = f43_arg0
			if not f43_local0 and type( f43_local1 ) == "string" then
				f43_local1 = {
					name = f43_local1
				}
			end
			return function ( f44_arg0, f44_arg1 )
				if f43_local0 then
					local f44_local0 = {}
					if type( f43_local1 ) == "string" then
						f44_local0.name = f43_local1
					else
						for f44_local4, f44_local5 in pairs( f43_local1 ) do
							f44_local0[f44_local4] = f44_local5
						end
					end
					f44_local0.original = f44_arg1
					return f44_arg0:dispatchEventToParent( f44_local0 )
				else
					return f44_arg0:dispatchEventToParent( f43_local1 )
				end
			end
			
		end
	end
	f43_local0 = false
end

function EmitEventToRoot( f45_arg0 )
	local f45_local0 = f45_arg0
	if type( f45_local0 ) == "string" then
		f45_local0 = {
			name = f45_local0
		}
	end
	return function ( f46_arg0, f46_arg1 )
		f46_arg0:dispatchEventToRoot( f45_local0 )
	end
	
end

function EmitOmnvarUpdateEventToRoot( f47_arg0 )
	return function ( f48_arg0 )
		f48_arg0:dispatchEventToRoot( {
			name = "omnvar_update",
			omnvar = f47_arg0,
			value = Game.GetOmnvar( f47_arg0 )
		} )
	end
	
end

f0_local0 = function ( f49_arg0, f49_arg1 )
	local f49_local0 = type( f49_arg0 )
	if f49_local0 == "function" then
		assert( f49_arg1.properties, "Item built that didn't get it's properties set!" )
		DebugPrint( "defaultDuration is " .. f49_arg0( f49_arg1.properties ) )
		return f49_arg0( f49_arg1.properties )
	elseif f49_local0 == "table" and f49_arg0.isProperty then
		assert( f49_arg1.properties, "Item built that didn't get it's properties set!" )
		DebugPrint( "defaultDuration is " .. f49_arg0.func( f49_arg1.properties ) )
		return f49_arg0.func( f49_arg1.properties )
	else
		return f49_arg0
	end
end

function AnimateToStateWithEvent( f50_arg0, f50_arg1, f50_arg2, f50_arg3 )
	local f50_local0 = f50_arg0
	local f50_local1 = f50_arg1
	local f50_local2 = f50_arg2
	local f50_local3 = f50_arg3
	return function ( f51_arg0, f51_arg1 )
		local f51_local0
		if f51_arg1 then
			f51_local0 = f51_arg1.duration
			if not f51_local0 then
			
			else
				local f51_local1 = f0_local0( f50_local2, f51_arg0 )
				local f51_local2 = f0_local0( f50_local3, f51_arg0 )
				if f51_arg0:hasAnimationState( f50_local0 ) then
					if Engine.GetDvarBool( "lui_print_anim_states" ) then
						local f51_local3 = "None"
						if f51_arg0.id ~= nil then
							f51_local3 = f51_arg0.id
						end
						DebugPrint( "LUI: AnimateToStateWithEvent: id: " .. f51_local3 .. " state: " .. f50_local0 )
					end
					f51_arg0:animateToState( f50_local0, f51_local0, f51_local1, f51_local2 )
				end
			end
		end
		f51_local0 = f0_local0( f50_local1, f51_arg0 )
	end
	
end

function AnimateToState( f52_arg0, f52_arg1, f52_arg2, f52_arg3 )
	local f52_local0 = f52_arg0
	local f52_local1 = f52_arg1
	local f52_local2 = f52_arg2
	local f52_local3 = f52_arg3
	return function ( f53_arg0, f53_arg1 )
		local f53_local0 = LUI.FormatAnimStateFinishEvent( f52_local0 )
		if f53_arg0.m_eventHandlers[f53_local0] then
			DebugPrint( "LUI Warning: AnimateLoop is overwriting an event handler " .. f52_local0 )
		end
		f53_arg0:registerEventHandler( f53_local0, nil )
		local f53_local1
		if f53_arg1 then
			f53_local1 = f53_arg1.duration
			if not f53_local1 then
			
			else
				local f53_local2 = f0_local0( f52_local2, f53_arg0 )
				local f53_local3 = f0_local0( f52_local3, f53_arg0 )
				if f53_arg0:hasAnimationState( f52_local0 ) then
					if Engine.GetDvarBool( "lui_print_anim_states" ) then
						local f53_local4 = "None"
						if f53_arg0.id ~= nil then
							f53_local4 = f53_arg0.id
						end
						DebugPrint( "LUI: AnimateToState: id: " .. f53_local4 .. " state: " .. f52_local0 )
					end
					f53_arg0:animateToState( f52_local0, f53_local1, f53_local2, f53_local3 )
				end
			end
		end
		f53_local1 = f0_local0( f52_local1, f53_arg0 )
	end
	
end

function ChooseAnimateToState( f54_arg0, f54_arg1, f54_arg2 )
	local f54_local0 = f54_arg0
	local f54_local1 = f54_arg1
	local f54_local2 = f54_arg2
	return function ( f55_arg0, f55_arg1 )
		local f55_local0 = f54_local2[1]
		if not f55_arg1 or not f55_arg1.duration then
			local f55_local1 = f0_local0( f54_local2[2], f55_arg0 )
		end
		local f55_local2 = f0_local0( f54_local2[3], f55_arg0 )
		local f55_local3 = f0_local0( f54_local2[4], f55_arg0 )
		if f54_local0( f55_arg0, f55_arg1 ) then
			f55_local0 = f54_local1[1]
			if f55_arg1 then
				local f55_local4 = f55_arg1.duration
			end
			local f55_local1 = f55_local4 or f0_local0( f54_local1[2], f55_arg0 )
			f55_local2 = f0_local0( f54_local1[3], f55_arg0 )
			f55_local3 = f0_local0( f54_local1[4], f55_arg0 )
		end
		if f55_arg0:hasAnimationState( f55_local0 ) then
			if Engine.GetDvarBool( "lui_print_anim_states" ) then
				local f55_local5 = "None"
				if f55_arg0.id ~= nil then
					f55_local5 = f55_arg0.id
				end
				DebugPrint( "LUI: ChooseAnimateToState: id: " .. f55_local5 .. " state: " .. f55_local0 )
			end
			f55_arg0:animateToState( f55_local0, f55_local1, f55_local2, f55_local3 )
		end
	end
	
end

function AnimateLoop( f56_arg0, f56_arg1, f56_arg2 )
	local f56_local0 = f56_arg0
	local f56_local1 = f56_arg1
	local f56_local2 = f56_arg2
	return function ( f57_arg0, f57_arg1 )
		f57_arg0:animateInLoop( f56_local0, f56_local1, f56_local2 )
	end
	
end

function AnimateSequence( f58_arg0 )
	local f58_local0 = f58_arg0
	local f58_local1 = requireFocus
	return function ( f59_arg0, f59_arg1 )
		f59_arg0:animateInSequence( f58_local0, f58_local1 )
	end
	
end

function AnimateSequenceAndClose( f60_arg0 )
	local f60_local0 = f60_arg0
	local f60_local1 = requireFocus
	return function ( f61_arg0, f61_arg1 )
		if Engine.GetDvarBool( "lui_print_anim_states" ) then
			local f61_local0 = "None"
			if f61_arg0.id ~= nil then
				f61_local0 = f61_arg0.id
			end
			DebugPrint( "LUI: AnimateSequence: id: " .. f61_local0 )
		end
		for f61_local3, f61_local4 in ipairs( f60_local0 ) do
			local f61_local5 = LUI.FormatAnimStateFinishEvent( f61_local4[1] )
			if f61_arg0.m_eventHandlers[f61_local5] then
				DebugPrint( "LUI Warning: AnimateSequence is overwriting an event handler " .. f61_local4[1] )
			end
			if Engine.GetDvarBool( "lui_print_anim_states" ) then
				DebugPrint( "\t->" .. f61_local4[1] )
			end
			f61_arg0:registerEventHandler( f61_local5, nil )
		end
		f61_local0 = assert
		f61_local1 = f60_local0
		if f61_local1 then
			f61_local1 = #f60_local0
		end
		f61_local0( f61_local1, "AnimateSequence does not have animation states!" )
		f61_local0 = f60_local0[1]
		f61_local1 = f60_local0[#f60_local0]
		f61_local2 = LUI.FormatAnimStateFinishEvent( f61_local0[1] )
		if #f60_local0 == 1 then
			DebugPrint( "LUI Warning: AnimateSequence only has one animation state! " .. f60_local0[1][1] )
		else
			f61_arg0:registerEventHandler( f61_local2, LUI.UIElement.intAnimate( f60_local0, f60_local1, 0, true ) )
		end
		f61_arg0:animateToState( f61_local0[1], f61_local0[2], f61_local0[3], f61_local0[4] )
	end
	
end

function DoMultiple( f62_arg0 )
	local f62_local0 = f62_arg0
	return function ( f63_arg0, f63_arg1 )
		for f63_local3, f63_local4 in ipairs( f62_local0 ) do
			assert( type( f63_local4 ) == "function" )
			f63_local4( f63_arg0, f63_arg1 )
		end
	end
	
end

function HandleSilently( f64_arg0 )
	return function ( f65_arg0, f65_arg1 )
		if not f65_arg1.dispatchChildren then
			f65_arg0:dispatchEventToChildren( f65_arg1 )
		end
		return f64_arg0( f65_arg0, f65_arg1 )
	end
	
end

function DvarUpdateFilter( f66_arg0, f66_arg1 )
	local f66_local0 = f66_arg0
	return function ( f67_arg0, f67_arg1 )
		if f67_arg1.dvar ~= f66_local0 then
			return f67_arg0:dispatchEventToChildren( f67_arg1 )
		else
			return f66_arg1( f67_arg0, f67_arg1 )
		end
	end
	
end

function SplitDvarUpdateEvent( ... )
	local f68_local0 = {
		...
	}
	local f68_local1 = {}
	for f68_local2 = 1, #f68_local0, 1 do
		f68_local1[f68_local0[f68_local2]] = true
	end
	return function ( f69_arg0, f69_arg1 )
		if f68_local1[f69_arg1.dvar] then
			f69_arg0:processEvent( {
				name = f69_arg1.dvar,
				dvar = f69_arg1.dvar,
				value = f69_arg1.value
			} )
		else
			f69_arg0:dispatchEventToChildren( f69_arg1 )
		end
	end
	
end

function OmnvarUpdateFilter( f70_arg0, f70_arg1 )
	return {
		[f70_arg0] = f70_arg1
	}
end

function HandlePrint( f71_arg0 )
	local f71_local0 = f71_arg0
	return function ( f72_arg0, f72_arg1 )
		DebugPrint( f71_local0 )
	end
	
end

function UpdateTextWithCall( f73_arg0, ... )
	local f73_local0 = {
		...
	}
	return function ( f74_arg0, f74_arg1 )
		if f73_arg0 ~= nil then
			local f74_local0 = f73_arg0( unpack( f73_local0 ) )
			if f74_local0 ~= nil then
				f74_arg0:setText( f74_local0 )
			end
		end
	end
	
end

function NewButtonPrompt( f75_arg0, f75_arg1, f75_arg2, f75_arg3, f75_arg4, f75_arg5, f75_arg6 )
	local self = LUI.UIText.new( {
		topAnchor = true,
		leftAnchor = true,
		bottomAnchor = false,
		rightAnchor = false,
		top = 0,
		left = 0,
		bottom = 15,
		right = 200,
		alpha = 1
	} )
	if f75_arg1 ~= nil and f75_arg1 ~= "" then
		self:setText( f75_arg1 )
	end
	if f75_arg4 then
		f75_arg2.qualifier = f75_arg4
	end
	if f75_arg2 ~= nil and f75_arg3 ~= nil then
		self:registerEventHandler( "gamepad_button", function ( element, event )
			if not element.disabled and event.down == true then
				if event.button == f75_arg0 and (f75_arg4 == nil or event.qualifier == f75_arg4) then
					f75_arg2:processEvent( {
						name = f75_arg3,
						controller = event.controller
					} )
					if f75_arg6 and LUI.FlowManager.IsTopMenuModal() then
						return 
					else
						return true
					end
				elseif CoD.isPC and event.button == "key_shortcut" and (event.key == f75_arg5 or event.bind1 == bindPlayer) then
					f75_arg2:processEvent( {
						name = f75_arg3,
						controller = event.controller
					} )
					return true
				end
			end
		end )
	end
	return self
end

helpers = {
	Property = Property,
	PropertyOrDefault = PropertyOrDefault,
	OppositeProperty = OppositeProperty,
	HalfProperty = HalfProperty,
	HalfOppositeProperty = HalfOppositeProperty,
	RunPropertyFunc = RunPropertyFunc,
	NegateProperty = NegateProperty,
	IndexProperty = IndexProperty,
	SumProperties = SumProperties,
	Function = Function,
	BaseState = BaseState,
	AnimateToState = AnimateToState,
	AnimateToStateWithEvent = AnimateToStateWithEvent,
	DoMultiple = DoMultiple,
	HandleSilently = HandleSilently,
	DvarUpdateFilter = DvarUpdateFilter,
	OmnvarUpdateFilter = OmnvarUpdateFilter,
	SplitDvarUpdateEvent = SplitDvarUpdateEvent,
	AnimateLoop = AnimateLoop,
	AnimateSequence = AnimateSequence,
	TryProperty = TryProperty,
	ParentProperty = ParentProperty,
	OpenMenu = OpenMenu,
	PopupMenu = PopupMenu,
	LeaveMenu = LeaveMenu,
	LeaveMenuByName = LeaveMenuByName,
	RestoreMenu = RestoreMenu,
	CloseAllMenus = CloseAllMenus,
	OpenOldMenu = OpenOldMenu,
	HandlePrint = HandlePrint,
	UpdateTextWithCall = UpdateTextWithCall,
	EmitEvent = EmitEvent,
	EmitEventToParent = EmitEventToParent,
	EmitEventToRoot = EmitEventToRoot,
	EmitOmnvarUpdateEventToRoot = EmitOmnvarUpdateEventToRoot,
	ChooseAnimateToState = ChooseAnimateToState,
	AnimateSequenceAndClose = AnimateSequenceAndClose,
	NewButtonPrompt = NewButtonPrompt
}
LockTable( _M )
