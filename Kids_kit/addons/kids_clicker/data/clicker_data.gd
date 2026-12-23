# addons/kids_clicker/data/clicker_data.gd
class_name ClickerData
extends Resource

## Текущее количество монет/очков
@export var current_score: int = 0

## Сколько получаем за один клик
@export var click_power: int = 1

## Сколько получаем автоматически в секунду
@export var auto_income: int = 0

## Цена следующего улучшения (для магазина)
@export var upgrade_cost: int = 10

func reset() -> void:
	current_score = 0
	# Сбрасываем до базовых значений, если нужно
