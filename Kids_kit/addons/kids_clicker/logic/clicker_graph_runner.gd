# addons/kids_clicker/logic/clicker_graph_runner.gd
class_name ClickerGraphRunner
extends RefCounted

var _graph_data: KidGraphData
var _manager: ClickerManager

func _init(graph_data: KidGraphData, manager: ClickerManager) -> void:
	_graph_data = graph_data
	_manager = manager

## Запускает интерпретацию графа
func run() -> void:
	# Проходим по всем нодам
	for node_data in _graph_data.nodes:
		if node_data.node_type == "AutoClickerNode":
			# Нашли авто-кликер! Увеличиваем авто-доход
			_manager._data.auto_income += 1
			print("🤖 Авто-кликер активирован! Доход: +1/сек")
