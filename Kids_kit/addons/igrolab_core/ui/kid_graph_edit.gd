# addons/igrolab_core/ui/kid_graph_edit.gd
class_name KidGraphEdit
extends GraphEdit

signal node_created(node_data: KidNodeData)
signal nodes_connected(from_id: StringName, from_port: int, to_id: StringName, to_port: int)

var _graph_data: KidGraphData
var _node_views: Dictionary = {}

func _ready() -> void:
	theme = preload("res://addons/igrolab_core/ui/themes/kids_theme.tres")
	connection_request.connect(_on_connection_request)
	disconnection_request.connect(_on_disconnection_request)
	zoom_min = 0.5
	zoom_max = 2.0

## Полная инициализация графа (использовать только при загрузке сцены/файла)
func setup(graph_data: KidGraphData) -> void:
	_graph_data = graph_data
	
	# Сохраняем позиции существующих нод (если они были)
	var saved_positions = {}
	for node_id in _node_views.keys():
		if _node_views.has(node_id) and is_instance_valid(_node_views[node_id]):
			saved_positions[node_id] = _node_views[node_id].position_offset
	
	# Очищаем всё
	for child in get_children():
		if child is KidNodeView:
			child.queue_free()
	_node_views.clear()
	clear_connections()
	
	# Создаём ноды из данных
	for node_data in _graph_data.nodes:
		if saved_positions.has(node_data.id):
			node_data.set_meta("position", saved_positions[node_data.id])
		_create_node_view(node_data)
	
	# Восстанавливаем связи
	call_deferred("_restore_connections")

## ДОБАВЛЕННЫЙ МЕТОД: Добавление одной ноды без сброса графа
func add_single_node(node_data: KidNodeData) -> void:
	if not _graph_data:
		push_error("GraphData not initialized! Call setup() first.")
		return
		
	# Просто создаем визуальное представление и добавляем в словарь
	_create_node_view(node_data)

func _restore_connections() -> void:
	if not _graph_data:
		return
	
	for conn in _graph_data.connections:
		var from_str = str(conn.get("from_node", ""))
		var to_str = str(conn.get("to_node", ""))
		var from_port = conn.get("from_port", 0)
		var to_port = conn.get("to_port", 0)
		
		if from_str != "" and to_str != "":
			if has_node(str(from_str)) and has_node(str(to_str)):
				connect_node(from_str, from_port, to_str, to_port)

func _create_node_view(node_data: KidNodeData) -> KidNodeView:
	var view = KidNodeView.new()
	view.setup(node_data)
	view.name = str(node_data.id)
	
	if node_data.has_meta("position"):
		view.position_offset = node_data.get_meta("position")
	else:
		var center = get_viewport_rect().size / 2
		view.position_offset = center + Vector2(randf_range(-100, 100), randf_range(-100, 100))
	
	add_child(view)
	_node_views[node_data.id] = view
	
	view.dragged.connect(func(_from: Vector2, to: Vector2): 
		node_data.set_meta("position", to)
	)
	return view

func _on_connection_request(from: StringName, from_port: int, to: StringName, to_port: int) -> void:
	if from == to: return
	if _graph_data:
		_graph_data.connect_nodes(from, from_port, to, to_port)
	nodes_connected.emit(from, from_port, to, to_port)
	connect_node(str(from), from_port, str(to), to_port)

func _on_disconnection_request(from: StringName, from_port: int, to: StringName, to_port: int) -> void:
	if _graph_data:
		_graph_data.disconnect_nodes(from, from_port, to, to_port)
	disconnect_node(str(from), from_port, str(to), to_port)
