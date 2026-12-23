# addons/igrolab_core/ui/node_palette.gd
class_name NodePalette
extends VBoxContainer

signal node_type_selected(node_type: StringName)

func _ready() -> void:
	_add_palette_button("Старт", &"StartNode")
	_add_palette_button("Текст", &"TextNode")
	_add_palette_button("Выбор", &"ChoiceNode")

func _add_palette_button(label: String, node_type: StringName) -> void:
	var btn = Button.new()
	btn.text = label
	btn.custom_minimum_size = Vector2(120, 40)
	btn.pressed.connect(func(): node_type_selected.emit(node_type))
	add_child(btn)
