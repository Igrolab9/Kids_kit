# addons/kids_clicker/logic/clicker_manager.gd
class_name ClickerManager
extends RefCounted

signal score_changed(new_value: int)
signal upgrade_purchased(new_cost: int)

var _data: ClickerData

func _init(data: ClickerData) -> void:
	_data = data

## Обработка клика игрока
func process_click() -> void:
	_data.current_score += _data.click_power
	score_changed.emit(_data.current_score)

## Обработка авто-дохода (вызывается таймером)
func process_tick() -> void:
	if _data.auto_income > 0:
		_data.current_score += _data.auto_income
		score_changed.emit(_data.current_score)

## Покупка улучшения
func try_buy_upgrade() -> bool:
	if _data.current_score >= _data.upgrade_cost:
		_data.current_score -= _data.upgrade_cost
		
		# Простая логика улучшения: +1 к клику, цена растет x2
		_data.click_power += 1
		_data.upgrade_cost = int(_data.upgrade_cost * 1.5)
		
		score_changed.emit(_data.current_score)
		upgrade_purchased.emit(_data.upgrade_cost)
		return true
	return false
