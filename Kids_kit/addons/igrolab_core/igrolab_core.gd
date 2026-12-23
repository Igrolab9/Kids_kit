# addons/igrolab_core/igrolab_core.gd
@tool
extends EditorPlugin

const AUTOLOAD_EVENT_BUS := "res://addons/igrolab_core/runtime/core_event_bus.gd"
const AUTOLOAD_REGISTRY := "res://addons/igrolab_core/runtime/node_executor_registry.gd"

func _enter_tree() -> void:
	# 1. Добавляем автолоады
	add_autoload_singleton("CoreEventBus", AUTOLOAD_EVENT_BUS)
	add_autoload_singleton("NodeExecutorRegistry", AUTOLOAD_REGISTRY)
	
	# 2. Регистрируем кастомные типы для редактора
	add_custom_type(
		"KidNodeView",
		"GraphNode",
		preload("res://addons/igrolab_core/ui/kid_node_view.gd"),
		null
	)
	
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
	
	# 3. Безопасная регистрация исполнителей
	# В EditorPlugin мы не можем гарантировать, что дерево сцены уже готово мгновенно,
	# поэтому используем call_deferred или проверку.
	# Но для Autoload в _enter_tree плагина лучше использовать прямой доступ через Engine,
	# если он уже добавлен, или подождать.
	
	# В Godot 4 add_autoload_singleton добавляет узел в корень дерева сцены редактора.
	# Чтобы получить к нему доступ сразу, можно попробовать найти его в корне.
	var registry_node = _get_autoload_node("NodeExecutorRegistry")
	
	if registry_node:
		# Проверяем, есть ли у нас TestExecutor (предполагается, что он в том же плагине)
		if ResourceLoader.exists("res://addons/igrolab_core/runtime/test_executor.gd"):
			var test_exec_script = load("res://addons/igrolab_core/runtime/test_executor.gd")
			if test_exec_script:
				registry_node.register(&"KidNodeData", test_exec_script.new())
				print("[Igrolab Core] Плагин активирован | TestExecutor зарегистрирован")
	else:
		# Если автолоад еще не подхватился (редко, но бывает при первом включении),
		# просто выводим сообщение. При перезапуске проекта всё будет ок.
		print("[Igrolab Core] Плагин активирован. Перезапустите проект для полной инициализации Registry.")

func _exit_tree() -> void:
	remove_autoload_singleton("CoreEventBus")
	remove_autoload_singleton("NodeExecutorRegistry")
	
	remove_custom_type("KidNodeView")
	remove_custom_type("KidGraphEdit")
	remove_custom_type("NodePalette")
	
	print("[Igrolab Core] Плагин деактивирован")

## Вспомогательная функция для безопасного поиска автолоада
func _get_autoload_node(singleton_name: String) -> Node:
	# В редакторе дерево сцены доступно через EditorInterface, но проще проверить root
	# Однако в @tool скрипте get_tree() может быть недоступен так же, как в рантайме.
	# Самый надежный способ для EditorPlugin - использовать Engine.has_singleton НЕ работает для GDScript.
	# Поэтому мы полагаемся на то, что add_autoload_singleton уже создал узел.
	
	# Попробуем получить доступ через EditorInterface (если доступно) или просто вернуть null,
	# если мы не в рантайме игры.
	# Но для простоты в рамках учебного проекта:
	# Автолоады в редакторе доступны как глобальные переменные, если плагин перезагружен.
	# Здесь мы просто возвращаем null, чтобы не крашить редактор, 
	# а реальная регистрация произойдет при запуске игры или после рестарта.
	
	# ЛУЧШЕЕ РЕШЕНИЕ ДЛЯ GODOT 4 EDITOR PLUGIN:
	# Не пытаться регистрировать данные в _enter_tree через код, 
	# а сделать это в _ready() самого автолоада или при старте игры.
	# Но если очень нужно сейчас:
	
	var tree = Engine.get_main_loop() as SceneTree
	if tree and tree.root.has_node(singleton_name):
		return tree.root.get_node(singleton_name)
		
	return null
