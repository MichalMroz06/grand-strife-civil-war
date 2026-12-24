extends State

@export var energy_drain_per_sec: float = 18.0
@export var hunger_drain_bonus: float = 1.0
@export var thirst_drain_bonus: float = 1.5
@export var exertion_duration: float = 3.0

func enter(_prev: String, _data: Dictionary = {}) -> void:
	player.animations.play("run")

func handle_input(event: InputEvent) -> void:
	if event.is_action_pressed("move_dash"):
		transitioned.emit("../dash", {})
	if event.is_action_pressed("action_basic_attack"):
		transitioned.emit("../attack", {})

func physics_update(delta: float) -> void:
	player.update_aim_facing()
	
	var dir := player.get_input_vector()
	if dir == Vector2.ZERO:
		transitioned.emit("../idle", {})
		return
	
	if not Input.is_action_pressed("move_run") or not player.energy.try_consume(energy_drain_per_sec * delta):
		transitioned.emit("../move", {})
		return
	
	player.register_activity_exertion(&"sprint", hunger_drain_bonus, thirst_drain_bonus, exertion_duration)
	
	player.update_move_animation("move", dir)
	player.velocity = dir * player.run_speed
	player.move_and_slide()
