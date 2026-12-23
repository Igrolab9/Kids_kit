# editor_test.gd
extends Control

@onready var palette: NodePalette = $HSplitContainer/NodePalette
@onready var graph_edit: KidGraphEdit = $HSplitContainer/KidGraphEdit

var _graph_data: KidGraphData
var _node_counter: int = 0

func _ready() -> void:
	theme = preload("res://addons/igrolab_core/ui/themes/kids_theme.tres")
	_graph_data = KidGraphData.new()
	graph_edit.setup(_graph_data)
	palette.node_type_selected.connect(_on_node_type_selected)

func _on_node_type_selected(node_type: StringName) -> void:
	var new_node = KidNodeData.new()
	new_node.title = _get_localized_title(node_type)
	new_node.node_type = node_type
	new_node.id = StringName("node_%d" % _node_counter)
	
	match str(node_type):
		"StartNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/start.png")
		"TextNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/text.png")
		"ChoiceNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/choice.png")
	
	_node_counter += 1
	var viewport_size = graph_edit.get_viewport_rect().size
	var scroll_offset = graph_edit.scroll_offset
	var spawn_position = (viewport_size / 2) + scroll_offset + Vector2(randf_range(-50, 50), randf_range(-50, 50))
	new_node.set_meta("position", spawn_position)
	
	_graph_data.add_node(new_node)
	graph_edit.setup(_graph_data)
	print("[Editor] Добавлена нода: %s (%s)" % [new_node.title, new_node.id])

func _get_localized_title(node_type: StringName) -> String:
	match str(node_type):
		"StartNode": return "Старт" if _is_russian() else "Start"
		"TextNode": return "Текст" if _is_russian() else "Text"
		"ChoiceNode": return "Выбор" if _is_russian() else "Choice"
		_: return str(node_type)

func _is_russian() -> bool:
	return OS.get_locale().begins_with("ru")
