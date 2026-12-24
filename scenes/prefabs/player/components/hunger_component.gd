class_name HungerComponent
extends NeedComponent

signal hunger_changed(current: float, max_value: float)
signal starved

@export var max_hunger: float = 100.0

var current_hunger: float

func _init() -> void:
	drains_per_day = 1.0

func eat(amount: float) -> void:
	restore(amount)

func _get_max_value() -> float:
	return max_hunger

func _get_current_value() -> float:
	return current_hunger

func _set_current_value(value: float) -> void:
	current_hunger = value

func _emit_changed() -> void:
	hunger_changed.emit(current_hunger, max_hunger)

func _emit_depleted() -> void:
	starved.emit()
