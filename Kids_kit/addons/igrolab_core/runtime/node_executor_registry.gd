# addons/igrolab_core/runtime/node_executor_registry.gd
class_name NodeExecutorRegistry
extends Node  # ← Меняем на Node для автолоада

var _executors: Dictionary = {}

func register(node_type: StringName, executor) -> void:
	_executors[node_type] = executor

func get_executor(node_type: StringName):
	return _executors.get(node_type)

func has_executor(node_type: StringName) -> bool:
	return _executors.has(node_type)

# Статический доступ для удобства
static var instance: NodeExecutorRegistry:
	get:
		return Engine.get_singleton(&"NodeExecutorRegistry") if Engine.has_singleton(&"NodeExecutorRegistry") else null
