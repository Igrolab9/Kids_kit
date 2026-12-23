# addons/igrolab_core/runtime/undo_redo_manager.gd
class_name UndoRedoManager
extends RefCounted

var _undo_redo: UndoRedo = UndoRedo.new()

## Создаёт действие "добавить ноду"
func create_add_node_action(graph_data: KidGraphData, node_data: KidNodeData) -> void:
	_undo_redo.create_action("Добавить ноду")
	_undo_redo.add_do_method(graph_data.add_node.bind(node_data))
	_undo_redo.add_undo_method(graph_data.remove_node.bind(node_data.id))
	_undo_redo.commit_action()

## Создаёт действие "удалить ноду"
func create_remove_node_action(graph_data: KidGraphData, node_data: KidNodeData) -> void:
	_undo_redo.create_action("Удалить ноду")
	_undo_redo.add_do_method(graph_data.remove_node.bind(node_data.id))
	_undo_redo.add_undo_method(graph_data.add_node.bind(node_data))
	_undo_redo.commit_action()

## Создаёт действие "соединить ноды"
func create_connect_action(graph_data: KidGraphData, from_id: StringName, from_port: int, to_id: StringName, to_port: int) -> void:
	_undo_redo.create_action("Соединить ноды")
	_undo_redo.add_do_method(graph_data.connect_nodes.bind(from_id, from_port, to_id, to_port))
	_undo_redo.add_undo_method(graph_data.disconnect_nodes.bind(from_id, from_port, to_id, to_port))
	_undo_redo.commit_action()

func undo() -> bool:
	return _undo_redo.undo()

func redo() -> bool:
	return _undo_redo.redo()

func has_undo() -> bool:
	return _undo_redo.has_undo()

func has_redo() -> bool:
	return _undo_redo.has_redo()
