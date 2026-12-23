# addons/igrolab_core/graph/kid_graph_data.gd
class_name KidGraphData
extends Resource

@export var nodes: Array[KidNodeData] = []
@export var connections: Array[Dictionary] = []
@export var start_node_id: StringName = &""

func get_node_by_id(node_id: StringName) -> KidNodeData:
	for node in nodes:
		if node.id == node_id:
			return node
	return null

func get_connected_nodes(from_node_id: StringName, from_port: int = 0) -> Array[StringName]:
	var result: Array[StringName] = []
	for conn in connections:
		if conn.get("from_node") == from_node_id and conn.get("from_port", 0) == from_port:
			result.append(conn.get("to_node"))
	return result

func add_node(node_data: KidNodeData) -> void:
	nodes.append(node_data)

func remove_node(node_id: StringName) -> void:
	for i in range(nodes.size() - 1, -1, -1):
		if nodes[i].id == node_id:
			nodes.remove_at(i)
			break
	for i in range(connections.size() - 1, -1, -1):
		var conn = connections[i]
		if conn.get("from_node") == node_id or conn.get("to_node") == node_id:
			connections.remove_at(i)

func connect_nodes(from_id: StringName, from_port: int, to_id: StringName, to_port: int) -> void:
	# Проверяем, нет ли уже такого соединения
	for conn in connections:
		if (conn.get("from_node") == from_id and 
			conn.get("from_port") == from_port and 
			conn.get("to_node") == to_id and 
			conn.get("to_port") == to_port):
			return  # Уже существует
	
	connections.append({
		"from_node": from_id,
		"from_port": from_port,
		"to_node": to_id,
		"to_port": to_port
	})

func disconnect_nodes(from_id: StringName, from_port: int, to_id: StringName, to_port: int) -> void:
	for i in range(connections.size() - 1, -1, -1):
		var conn = connections[i]
		if (conn.get("from_node") == from_id and 
			conn.get("from_port") == from_port and 
			conn.get("to_node") == to_id and 
			conn.get("to_port") == to_port):
			connections.remove_at(i)
			break
