class_name ThirstComponent
extends NeedComponent

signal thirst_changed(current: float, max_value: float)
signal dehydrated

@export var max_thirst: float = 100.0

var current_thirst: float

func _init() -> void:
	drains_per_day = 3.0

func drink(amount: float) -> void:
	restore(amount)

func _get_max_value() -> float:
	return max_thirst

func _get_current_value() -> float:
	return current_thirst

func _set_current_value(value: float) -> void:
	current_thirst = value

func _emit_changed() -> void:
	thirst_changed.emit(current_thirst, max_thirst)

func _emit_depleted() -> void:
	dehydrated.emit()
