# addons/igrolab_core/igrolab_core.gd
@tool
extends EditorPlugin

const AUTOLOAD_PATH := "res://addons/igrolab_core/runtime/core_event_bus.gd"

func _enter_tree() -> void:
	# Регистрация автолоада CoreEventBus
	add_autoload_singleton("CoreEventBus", AUTOLOAD_PATH)
	
	# Регистрация кастомных типов для инспектора и создания узлов
	add_custom_type(
		"KidNodeView",
		"GraphNode",
		preload("res://addons/ui/kid_node_view.gd"),
		null
	)
	
	print("[Igrolab Core] Плагин активирован")

func _exit_tree() -> void:
	remove_autoload_singleton("CoreEventBus")
	remove_custom_type("KidNodeView")
	print("[Igrolab Core] Плагин деактивирован")
