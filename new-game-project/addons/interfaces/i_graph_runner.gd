# addons/igrolab_core/interfaces/i_graph_runner.gd
class_name IGraphRunner
extends RefCounted

signal node_changed(current_node: Resource)
signal graph_completed()

## Запускает исполнение графа с начальной ноды.
func start(graph_data: Resource) -> void:
	push_error("IGraphRunner.start() не переопределен!")

## Останавливает текущее исполнение.
func stop() -> void:
	pass

## Возвращает текущую исполняемую ноду или null.
func get_current_node() -> Resource:
	return null
