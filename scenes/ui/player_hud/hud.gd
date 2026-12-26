extends CanvasLayer

@onready var time_lbl: Label = $time_section_container/time_placeholder/time_lbl

@onready var hp_bar: TextureProgressBar = $stats_bar_container/vertical_container/health_bar/horizontal_container/bar/health_bar
@onready var mana_bar: TextureProgressBar = $stats_bar_container/vertical_container/mana_bar/horizontal_container/bar/mana_bar
@onready var energy_bar: TextureProgressBar = $stats_bar_container/vertical_container/energy_bar/horizontal_container/bar/energy_bar
@onready var hunger_bar: TextureProgressBar = $stats_bar_container/vertical_container/hunger_bar/horizontal_container/bar/hunger_bar
@onready var thirst_bar: TextureProgressBar = $stats_bar_container/vertical_container/thirst_bar/horizontal_container/bar/thirst_bar

@onready var grid_container: GridContainer = $item_selection_container/grid_container

@onready var item_slot_01: Control = $item_selection_container/grid_container/item_slot_01
@onready var item_slot_02: Control = $item_selection_container/grid_container/item_slot_02
@onready var item_slot_03: Control = $item_selection_container/grid_container/item_slot_03
@onready var item_slot_04: Control = $item_selection_container/grid_container/item_slot_04
@onready var item_slot_05: Control = $item_selection_container/grid_container/item_slot_05
@onready var item_slot_06: Control = $item_selection_container/grid_container/item_slot_06
@onready var item_slot_07: Control = $item_selection_container/grid_container/item_slot_07
@onready var item_slot_08: Control = $item_selection_container/grid_container/item_slot_08
@onready var item_slot_09: Control = $item_selection_container/grid_container/item_slot_09
@onready var item_slot_10: Control = $item_selection_container/grid_container/item_slot_10

@onready var selected_placeholder: TextureRect

@export var player: Player

@export var current_slot: Control
@export var selected_index: int = 1
@export var wrap_slots: bool = true

const MIN_SLOT: int = 1
const MAX_SLOT: int = 10
const PLACEHOLDER_TEXTURE: Texture = preload("uid://dw14hy30wr2uo")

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
	
	
	select_slot(selected_index)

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


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("selected_item_up"):
		var next_index: int = selected_index - 1
		if wrap_slots:
			next_index = wrapi(next_index, MIN_SLOT, MAX_SLOT + 1)
		select_slot(next_index)
		get_viewport().set_input_as_handled()
		return
	
	if event.is_action_pressed("selected_item_down"):
		var next_index: int = selected_index + 1
		if wrap_slots:
			next_index = wrapi(next_index, MIN_SLOT, MAX_SLOT + 1)
		select_slot(next_index)
		get_viewport().set_input_as_handled()
		return
	
	for i in range(MIN_SLOT, MAX_SLOT + 1):
		var action_name: String= "selected_item_%02d" % i
		if InputMap.has_action(action_name) and event.is_action_pressed(action_name):
			select_slot(i)
			get_viewport().set_input_as_handled()
			return

func select_slot(index: int) -> void:
	selected_index = clampi(index, MIN_SLOT, MAX_SLOT)
	
	var slot_name: String = "item_slot_%02d" % selected_index
	var target_slot: Control = (grid_container.get_node_or_null(slot_name) if grid_container else find_child(slot_name, true, false)) as Control
	if target_slot == null:
		return
	
	current_slot = target_slot
	
	if selected_placeholder == null:
		selected_placeholder = TextureRect.new()
		selected_placeholder.name = "selected_placeholder"
		selected_placeholder.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		selected_placeholder.custom_minimum_size = Vector2(36, 36)
		selected_placeholder.mouse_filter = Control.MOUSE_FILTER_IGNORE
		selected_placeholder.texture = PLACEHOLDER_TEXTURE
		current_slot.add_child(selected_placeholder)
	elif selected_placeholder.get_parent() != current_slot:
		selected_placeholder.reparent(current_slot)
	
	selected_placeholder.visible = true
	selected_placeholder.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	selected_placeholder.offset_left = -18.0
	selected_placeholder.offset_top = -18.0
	selected_placeholder.offset_right = 18.0
	selected_placeholder.offset_bottom = 18.0
