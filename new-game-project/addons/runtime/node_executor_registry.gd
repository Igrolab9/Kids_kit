# addons/igrolab_core/runtime/node_executor_registry.gd
class_name NodeExecutorRegistry
extends RefCounted

var _executors: Dictionary = {}  # { "NodeType": INodeExecutor }

## Регистрирует исполнитель для конкретного типа ноды.
func register(node_type: StringName, executor: INodeExecutor) -> void:
	_executors[node_type] = executor

## Получает исполнитель по типу ноды. Возвращает null, если не зарегистрирован.
func get_executor(node_type: StringName) -> INodeExecutor:
	return _executors.get(node_type)

## Проверяет, зарегистрирован ли исполнитель для данного типа.
func has_executor(node_type: StringName) -> bool:
	return _executors.has(node_type)
