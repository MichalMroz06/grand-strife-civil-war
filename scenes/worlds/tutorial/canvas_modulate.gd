extends CanvasModulate

@export var day_night_gradient: Gradient
@onready var canvas_modulate: CanvasModulate = $"."

func _ready() -> void:
	if day_night_gradient == null:
		day_night_gradient = _create_default_gradient()
	
	TimeManager.quarter_hour_changed.connect(_on_time_jumped)
	_update_lighting()

func _process(_delta: float) -> void:
	_update_lighting()

func _on_time_jumped(_hour: int, _minute: int, _total_minutes: int) -> void:
	_update_lighting()

func _update_lighting() -> void:
	if canvas_modulate != null and day_night_gradient != null:
		canvas_modulate.color = day_night_gradient.sample(TimeManager.get_time_of_day())

func _create_default_gradient() -> Gradient:
	var gradient: Gradient = Gradient.new()
	
	gradient.offsets = PackedFloat32Array([
		0.0,      # 00:00
		0.2083,   # 05:00
		0.25,     # 06:00
		0.3333,   # 08:00
		0.5,      # 12:00
		0.625,    # 15:00
		0.75,     # 18:00
		0.8125,   # 19:30
		0.8958,   # 21:30
		1.0       # 24:00
	])

	gradient.colors = PackedColorArray([
		Color("121a36"), # 00:00
		Color("1d2b53"), # 05:00
		Color("d9c2a3"), # 06:00
		Color("fff3dc"), # 08:00
		Color("ffffff"), # 12:00
		Color("fcf7eb"), # 15:00
		Color("e8b48a"), # 18:00
		Color("6f698f"), # 19:30
		Color("222b4d"), # 21:30
		Color("121a36")  # 24:00
	])

	return gradient
