# addons/igrolab_core/ui/kid_node_view.gd
class_name KidNodeView
extends GraphNode

signal data_changed(new_data: KidNodeData)

var _data: KidNodeData

func setup(data: KidNodeData) -> void:
	_data = data
	title = data.title
	
	# Применяем детскую тему
	theme = preload("res://addons/igrolab_core/ui/themes/kids_theme.tres")
	
	# Очистка старых дочерних элементов (кроме слотов)
	for child in get_children():
		if child is Label or child is TextureRect:
			child.queue_free()
	
	# Добавляем иконку как TextureRect (п. 3.4: "перетаскивание картинок")
	if data.icon:
		var icon_rect = TextureRect.new()
		icon_rect.texture = data.icon
		icon_rect.custom_minimum_size = Vector2(48, 48)
		icon_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		add_child(icon_rect)
	
	# Крупный заголовок для детей 9-11 лет
	var label = Label.new()
	label.text = data.title
	label.add_theme_font_size_override("font_size", 28)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(label)
	
	# Порты: входной слева (кроме StartNode), выходной справа всегда
	clear_all_slots()
	if data.node_type != &"StartNode":
		set_slot_enabled_left(0, true)
		set_slot_type_left(0, 0)
		set_slot_color_left(0, Color.GOLD)
	set_slot_enabled_right(0, true)
	set_slot_type_right(0, 0)
	set_slot_color_right(0, Color.GOLD)

func get_data() -> KidNodeData:
	return _data
