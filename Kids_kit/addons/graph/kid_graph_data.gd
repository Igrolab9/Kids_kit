# addons/igrolab_core/graph/kid_graph_data.gd
class_name KidGraphData
extends Resource

@export var nodes: Array[KidNodeData] = []
@export var connections: Array[Dictionary] = []
## ID стартовой ноды (должен совпадать с KidNodeData.id)
@export var start_node_id: StringName = &""

## Находит ноду по ID. Возвращает null, если не найдена.
func get_node_by_id(node_id: StringName) -> KidNodeData:
	for node in nodes:
		if node.id == node_id:
			return node
	return null

## Возвращает список ID нод, соединённых выходом данной ноды.
func get_connected_nodes(from_node_id: StringName, from_port: int = 0) -> Array[StringName]:
	var result: Array[StringName] = []
	for conn in connections:
		if conn.get("from_node") == from_node_id and conn.get("from_port", 0) == from_port:
			result.append(conn.get("to_node"))
	return result
