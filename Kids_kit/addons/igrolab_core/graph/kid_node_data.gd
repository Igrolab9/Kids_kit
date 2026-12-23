# addons/igrolab_core/graph/kid_node_data.gd
class_name KidNodeData
extends Resource

@export var title: String = "Новая нода"
@export var description: String = ""
@export var icon: Texture2D
@export var parameters: Dictionary = {}
@export var node_type: StringName = &"KidNodeData"  # ← ЯВНЫЙ ТИП НОДЫ

var id: StringName = &""

func _init() -> void:
	if id == &"":
		id = StringName(str(randi()))
