class_name EnergyComponent
extends Node

signal energy_changed(current: float, max_value: float)

@export var max_energy: float = 100.0
@export var regen_rate: float = 20.0
@export var regen_delay: float = 0.7

var current_energy: float
var _delay_timer: float = 0.0

func _ready() -> void:
	current_energy = max_energy
	energy_changed.emit(current_energy, max_energy)

func _process(delta: float) -> void:
	if _delay_timer > 0.0:
		_delay_timer -= delta
		return
	if current_energy < max_energy:
		current_energy = min(current_energy + regen_rate * delta, max_energy)
		energy_changed.emit(current_energy, max_energy)

func try_consume(amount: float) -> bool:
	if current_energy < amount:
		return false
	current_energy -= amount
	_delay_timer = regen_delay
	energy_changed.emit(current_energy, max_energy)
	return true
