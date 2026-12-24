class_name NeedComponent
extends Node

const HOURS_PER_DAY: float = 24.0

@export var drains_per_day: float = 1.0
@export var max_drain_multiplier: float = 4.0

var _activity_boosts: Dictionary = {}
var _is_depleted: bool = false

func _ready() -> void:
	_set_current_value(_get_max_value())
	_is_depleted = _get_current_value() <= 0.0
	_emit_changed()

func _process(delta: float) -> void:
	_tick_activity_boosts(delta)
	var current: float = _get_current_value()
	if current <= 0.0:
		return

	var base_rate: float = get_base_drain_per_second()
	var total_multiplier: float = get_current_drain_multiplier()
	var next_value: float = maxf(current - base_rate * total_multiplier * delta, 0.0)
	if not is_equal_approx(next_value, current):
		_set_current_value(next_value)
		_emit_changed()
		if next_value <= 0.0 and not _is_depleted:
			_is_depleted = true
			_emit_depleted()

func get_base_drain_per_second() -> float:
	var seconds_per_day: float = HOURS_PER_DAY * TimeManager.SECONDS_PER_GAME_HOUR
	if seconds_per_day <= 0.0:
		return 0.0
	return (_get_max_value() * drains_per_day) / seconds_per_day

func get_current_drain_multiplier() -> float:
	var multiplier: float = 1.0
	for boost: Dictionary in _activity_boosts.values():
		multiplier += float(boost["bonus"])
	return minf(multiplier, max_drain_multiplier)

func apply_activity_boost(source: StringName, bonus_multiplier: float, duration: float) -> void:
	if bonus_multiplier <= 0.0 or duration <= 0.0:
		return
	_activity_boosts[source] = {
		"bonus": bonus_multiplier,
		"timer": duration,
	}

func restore(amount: float) -> void:
	if amount <= 0.0:
		return
	var max_val: float = _get_max_value()
	var current: float = _get_current_value()
	var next_value: float = minf(current + amount, max_val)
	if next_value > 0.0:
		_is_depleted = false
	if not is_equal_approx(next_value, current):
		_set_current_value(next_value)
		_emit_changed()

func consume(amount: float) -> void:
	if amount <= 0.0:
		return
	var current: float = _get_current_value()
	if current <= 0.0:
		return
	var next_value: float = maxf(current - amount, 0.0)
	if not is_equal_approx(next_value, current):
		_set_current_value(next_value)
		_emit_changed()
		if next_value <= 0.0 and not _is_depleted:
			_is_depleted = true
			_emit_depleted()

func _tick_activity_boosts(delta: float) -> void:
	if _activity_boosts.is_empty():
		return
	var expired_sources: Array[StringName] = []
	for source: StringName in _activity_boosts:
		var boost: Dictionary = _activity_boosts[source]
		var remaining: float = float(boost["timer"]) - delta
		if remaining <= 0.0:
			expired_sources.append(source)
		else:
			boost["timer"] = remaining
	for source: StringName in expired_sources:
		_activity_boosts.erase(source)

func _get_max_value() -> float:
	return 100.0

func _get_current_value() -> float:
	return 0.0

func _set_current_value(_value: float) -> void:
	pass

func _emit_changed() -> void:
	pass

func _emit_depleted() -> void:
	pass
