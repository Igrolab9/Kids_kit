# addons/igrolab_core/runtime/node_executor_registry.gd
extends Node

var _executors: Dictionary = {}

func _ready() -> void:
	# Этот скрипт будет доступен глобально как "NodeExecutorRegistry"
	# благодаря настройкам Project Settings -> Autoload
	pass

func register(node_type: StringName, executor) -> void:
	_executors[node_type] = executor
	# print("✅ Registered executor for: %s" % node_type)

func get_executor(node_type: StringName):
	return _executors.get(node_type)

func has_executor(node_type: StringName) -> bool:
	return _executors.has(node_type)
