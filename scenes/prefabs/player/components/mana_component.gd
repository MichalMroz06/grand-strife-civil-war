class_name ManaComponent
extends Node

signal mana_changed(current: float, max_value: float)

@export var max_mana: float = 100.0
@export var regen_rate: float = 20.0
@export var regen_delay: float = 0.7

var current_mana: float
var _delay_timer: float = 0.0

func _ready() -> void:
	current_mana = max_mana
	mana_changed.emit(current_mana, max_mana)

func _process(delta: float) -> void:
	if _delay_timer > 0.0:
		_delay_timer -= delta
		return
	if current_mana < max_mana:
		current_mana = min(current_mana + regen_rate * delta, max_mana)
		mana_changed.emit(current_mana, max_mana)

func try_consume(amount: float) -> bool:
	if current_mana < amount:
		return false
	current_mana -= amount
	_delay_timer = regen_delay
	mana_changed.emit(current_mana, max_mana)
	return true
