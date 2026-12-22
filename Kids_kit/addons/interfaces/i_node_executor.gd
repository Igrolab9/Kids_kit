# addons/igrolab_core/interfaces/i_node_executor.gd
class_name INodeExecutor
extends RefCounted

## Выполняет логику конкретной ноды.
## Возвращает true, если выполнение успешно, иначе false.
func execute(node_data: Resource) -> bool:
	push_error("INodeExecutor.execute() не переопределен!")
	return false

## Вызывается при прерывании выполнения (например, остановка графа).
func interrupt() -> void:
	pass
