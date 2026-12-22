# addons/igrolab_core/runtime/graph_interpreter.gd
class_name GraphInterpreter
extends RefCounted

# ✅ ИСПРАВЛЕНО: убрано "implements IGraphRunner" (не поддерживается в GDScript)
# Контракт IGraphRunner соблюдается наличием сигналов и методов ниже

signal node_changed(current_node: KidNodeData)
signal graph_completed()

var _current_graph: KidGraphData
var _current_node: KidNodeData
var _registry: NodeExecutorRegistry
var _is_running: bool = false

func _init(registry: NodeExecutorRegistry) -> void:
	_registry = registry

func start(graph_data: Resource) -> void:
	if not graph_data is KidGraphData:
		push_error("GraphInterpreter: ожидается KidGraphData!")
		return
	
	_current_graph = graph_data as KidGraphData
	_current_node = _current_graph.get_node_by_id(_current_graph.start_node_id)
	
	if not _current_node:
		push_error("GraphInterpreter: стартовая нода не найдена!")
		return
	
	_is_running = true
	node_changed.emit(_current_node)
	_execute_current_node()

func stop() -> void:
	_is_running = false
	_current_node = null

func get_current_node() -> Resource:
	return _current_node

func _execute_current_node() -> void:
	if not _is_running or not _current_node:
		return
	
	var executor := _registry.get_executor(_current_node.get_script().resource_name)
	if not executor:
		push_warning("GraphInterpreter: нет executor для типа '%s'" % _current_node.get_script().resource_name)
		graph_completed.emit()
		return
	
	var success := executor.execute(_current_node)
	if not success:
		stop()
		return
	
	# Переход к следующей ноде (по первому выходному порту)
	var next_ids := _current_graph.get_connected_nodes(_current_node.id, 0)
	if next_ids.is_empty():
		_is_running = false
		graph_completed.emit()
	else:
		_current_node = _current_graph.get_node_by_id(next_ids[0])
		node_changed.emit(_current_node)
		_execute_current_node()
