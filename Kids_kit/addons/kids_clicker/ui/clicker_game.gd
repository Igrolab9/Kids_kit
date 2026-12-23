# addons/kids_clicker/ui/clicker_game.gd
extends Control

@onready var score_label: Label = $VBoxContainer/ScoreLabel
@onready var click_btn: Button = $VBoxContainer/ClickButton
@onready var upgrade_btn: Button = $VBoxContainer/UpgradeButton

var _manager: ClickerManager
var _timer: Timer

# <-- НОВОЕ: данные из редактора
var graph_data: KidGraphData

func _ready() -> void:
	var data = ClickerData.new()
	_manager = ClickerManager.new(data)
	
	_manager.score_changed.connect(_on_score_changed)
	_manager.upgrade_purchased.connect(_on_upgrade_changed)
	
	click_btn.text = "КЛИК!"
	click_btn.pressed.connect(_manager.process_click)
	
	upgrade_btn.text = "Улучшить (10)"
	upgrade_btn.pressed.connect(_on_upgrade_pressed)
	
	_timer = Timer.new()
	_timer.wait_time = 1.0
	_timer.autostart = true
	_timer.timeout.connect(_manager.process_tick)
	add_child(_timer)
	
	# <-- НОВОЕ: запускаем интерпретатор графа
	if graph_data:
		var runner = ClickerGraphRunner.new(graph_data, _manager)
		runner.run()
	
	_on_score_changed(data.current_score)
	_on_upgrade_changed(data.upgrade_cost)

func _on_score_changed(val: int) -> void:
	score_label.text = "Монеты: %d" % val

func _on_upgrade_changed(cost: int) -> void:
	upgrade_btn.text = "Улучшить (%d)" % cost

func _on_upgrade_pressed() -> void:
	if not _manager.try_buy_upgrade():
		var old_color = upgrade_btn.modulate
		upgrade_btn.modulate = Color.RED
		await get_tree().create_timer(0.1).timeout
		upgrade_btn.modulate = old_color
