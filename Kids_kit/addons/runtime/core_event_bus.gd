# addons/igrolab_core/runtime/core_event_bus.gd
class_name CoreEventBus
extends Node

signal node_selected(node_data: KidNodeData)
signal graph_started(graph_data: Resource)
signal graph_stopped()
signal executor_registered(type_name: StringName, executor: INodeExecutor)

static var instance: CoreEventBus:
	get:
		if not Engine.has_singleton(&"CoreEventBus"):
			push_warning("CoreEventBus не зарегистрирован как автолоад!")
		return Engine.get_singleton(&"CoreEventBus") if Engine.has_singleton(&"CoreEventBus") else null
