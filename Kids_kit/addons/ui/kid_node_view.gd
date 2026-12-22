# addons/igrolab_core/ui/kid_node_view.gd
class_name KidNodeView
extends GraphNode

signal data_changed(new_data: KidNodeData)

var _data: KidNodeData

func setup(data: KidNodeData) -> void:
	_data = data
	title = data.title
	
	# ✅ ИСПРАВЛЕНО: иконка через Theme Override (единственный корректный способ в Godot 4.7)
	if data.icon:
		add_theme_icon_override("icon", data.icon)
	else:
		remove_theme_icon_override("icon")
	
	# Очистка старых слотов и создание новых на основе parameters
	clear_all_slots()
	var slot_index := 0
	for key in data.parameters.keys():
		set_slot_enabled_left(slot_index, true)
		set_slot_enabled_right(slot_index, true)
		set_slot_type_left(slot_index, 0)
		set_slot_type_right(slot_index, 0)
		slot_index += 1
	
	# Если параметров нет — делаем один универсальный слот
	if slot_index == 0:
		set_slot_enabled_left(0, true)
		set_slot_enabled_right(0, true)

func get_data() -> KidNodeData:
	return _data

func _on_title_changed(new_title: String) -> void:
	if _data:
		_data.title = new_title
		data_changed.emit(_data)
