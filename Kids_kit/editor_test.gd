# editor_test.gd
extends Control

@onready var palette: NodePalette = $HSplitContainer/NodePalette
@onready var graph_edit: KidGraphEdit = $HSplitContainer/KidGraphEdit
# Добавь ссылку на новую кнопку в инспекторе или через @onready, если она в этой сцене
# Для простоты предположим, что ты добавил кнопку PlayButton в эту сцену
@onready var play_button: Button = $PlayButton 

var _graph_data: KidGraphData
var _node_counter: int = 0

func _ready() -> void:
	theme = preload("res://addons/igrolab_core/ui/themes/kids_theme.tres")
	_graph_data = KidGraphData.new()
	graph_edit.setup(_graph_data)
	
	palette.node_type_selected.connect(_on_node_type_selected)
	
	if play_button:
		play_button.pressed.connect(_on_play_pressed)

## ЗАПУСК ИГРЫ
func _on_play_pressed() -> void:
	print("Запуск Clicker Kit с данными графа...")
	
	var game_scene = load("res://addons/kids_clicker/ui/clicker_game.tscn")
	if game_scene:
		var instance = game_scene.instantiate()
		
		# Передаём данные графа в игру!
		instance.graph_data = _graph_data  # <-- НОВОЕ
		
		get_tree().root.add_child(instance)
		self.visible = false
		
		var back_btn = Button.new()
		back_btn.text = "❌ Выйти в редактор"
		back_btn.anchor_left = 1.0
		back_btn.anchor_right = 1.0
		back_btn.offset_left = -150
		back_btn.offset_top = 10
		back_btn.pressed.connect(func(): 
			instance.queue_free()
			self.visible = true
		)
		instance.add_child(back_btn)
	else:
		push_error("Сцена ClickerGame.tscn не найдена!")

func _on_node_type_selected(node_type: StringName) -> void:
	var new_node = KidNodeData.new()
	new_node.title = _get_localized_title(node_type)
	new_node.node_type = node_type
	new_node.id = StringName("node_%d" % _node_counter)
	
	match str(node_type):
		"StartNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/start.png")
		"TextNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/text.png")
		"ChoiceNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/choice.png")
		"AutoClickerNode": new_node.icon = preload("res://addons/igrolab_core/assets/icons/auto.png") # <-- НОВОЕ
	
	_node_counter += 1
	var viewport_size = graph_edit.get_viewport_rect().size
	var scroll_offset = graph_edit.scroll_offset
	var spawn_position = (viewport_size / 2) + scroll_offset + Vector2(randf_range(-50, 50), randf_range(-50, 50))
	new_node.set_meta("position", spawn_position)
	
	_graph_data.add_node(new_node)
	graph_edit.add_single_node(new_node)
	print("[Editor] Добавлена нода: %s (%s)" % [new_node.title, new_node.id])

func _get_localized_title(node_type: StringName) -> String:
	match str(node_type):
		"StartNode": return "Старт" if _is_russian() else "Start"
		"TextNode": return "Текст" if _is_russian() else "Text"
		"ChoiceNode": return "Выбор" if _is_russian() else "Choice"
		"AutoClickerNode": return "Авто-клик" if _is_russian() else "Auto Click" # <-- НОВОЕ
		_: return str(node_type)

func _is_russian() -> bool:
	return OS.get_locale().begins_with("ru")
