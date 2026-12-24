extends CanvasLayer

@onready var time_lbl: Label = $time_lbl

@onready var hp_bar: TextureProgressBar = $stats_bar_container/vertical_container/health_bar/horizontal_container/bar/health_bar
@onready var mana_bar: TextureProgressBar = $stats_bar_container/vertical_container/mana_bar/horizontal_container/bar/mana_bar
@onready var energy_bar: TextureProgressBar = $stats_bar_container/vertical_container/energy_bar/horizontal_container/bar/energy_bar
@onready var hunger_bar: TextureProgressBar = $stats_bar_container/vertical_container/hunger_bar/horizontal_container/bar/hunger_bar
@onready var thirst_bar: TextureProgressBar = $stats_bar_container/vertical_container/thirst_bar/horizontal_container/bar/thirst_bar

@export var player: Player

func _ready() -> void:
	if player == null:
		player = get_parent() as Player
	
	if player == null:
		push_warning("HUD: cannot find player!")
		return
	
	await player.ready
	
	time_lbl.text = TimeManager.get_paused_time_formatted()
	
	if player.health:
		player.health.health_changed.connect(on_health_changed)
		on_health_changed(player.health.current_health, player.health.max_health)
	
	if player.mana:
		player.mana.mana_changed.connect(on_mana_changed)
		on_mana_changed(player.mana.current_mana, player.mana.max_mana)
	
	if player.energy:
		player.energy.energy_changed.connect(on_energy_changed)
		on_energy_changed(player.energy.current_energy, player.energy.max_energy)
	
	if player.hunger:
		player.hunger.hunger_changed.connect(on_hunger_changed)
		on_hunger_changed(player.hunger.current_hunger, player.hunger.max_hunger)
	
	if player.thirst:
		player.thirst.thirst_changed.connect(on_thirst_changed)
		on_thirst_changed(player.thirst.current_thirst, player.thirst.max_thirst)

func _physics_process(delta: float) -> void:
	time_lbl.text = TimeManager.get_paused_time_formatted()

func _update_bar(bar: TextureProgressBar, current: float, max_value: float) -> void:
	if bar == null:
		return
	bar.max_value = max_value
	bar.value = current

func on_health_changed(current: float, max_value: float) -> void:
	_update_bar(hp_bar, current, max_value)

func on_mana_changed(current: float, max_value: float) -> void:
	_update_bar(mana_bar, current, max_value)
	
func on_energy_changed(current: float, max_value: float) -> void:
	_update_bar(energy_bar, current, max_value)

func on_hunger_changed(current: float, max_value: float) -> void:
	_update_bar(hunger_bar, current, max_value)

func on_thirst_changed(current: float, max_value: float) -> void:
	_update_bar(thirst_bar, current, max_value)
