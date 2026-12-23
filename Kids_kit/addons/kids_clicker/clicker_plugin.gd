# addons/kids_clicker/clicker_plugin.gd
@tool
extends EditorPlugin

func _enter_tree() -> void:
	print("🍪 Kids Clicker Kit: Активирован!")
	# Здесь позже мы зарегистрируем ноды графа

func _exit_tree() -> void:
	print("🍪 Kids Clicker Kit: Деактивирован.")
