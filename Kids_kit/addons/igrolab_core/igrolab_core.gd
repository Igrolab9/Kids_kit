# addons/igrolab_core/igrolab_core.gd
@tool
extends EditorPlugin

const AUTOLOAD_EVENT_BUS := "res://addons/igrolab_core/runtime/core_event_bus.gd"
const AUTOLOAD_REGISTRY := "res://addons/igrolab_core/runtime/node_executor_registry.gd"

func _enter_tree() -> void:
	add_autoload_singleton("CoreEventBus", AUTOLOAD_EVENT_BUS)
	add_autoload_singleton("NodeExecutorRegistry", AUTOLOAD_REGISTRY)
	
	add_custom_type(
		"KidNodeView",
		"GraphNode",
		preload("res://addons/igrolab_core/ui/kid_node_view.gd"),
		null
	)
	
	# Регистрируем тестовый executor в автолоад-реестре
	var registry = Engine.get_singleton(&"NodeExecutorRegistry")
	if registry:
		registry.register(&"KidNodeData", TestExecutor.new())
	
	print("[Igrolab Core] Плагин активирован | TestExecutor зарегистрирован")
	
	# Добавьте в _enter_tree() после существующего кода:

	add_custom_type(
		"KidGraphEdit",
		"GraphEdit",
		preload("res://addons/igrolab_core/ui/kid_graph_edit.gd"),
		null
	)

	add_custom_type(
		"NodePalette",
		"VBoxContainer",
		preload("res://addons/igrolab_core/ui/node_palette.gd"),
		null
	)

func _exit_tree() -> void:
	remove_autoload_singleton("CoreEventBus")
	remove_autoload_singleton("NodeExecutorRegistry")
	remove_custom_type("KidNodeView")
	print("[Igrolab Core] Плагин деактивирован")
