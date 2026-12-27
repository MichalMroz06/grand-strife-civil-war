extends CanvasLayer

@onready var time_lbl: Label = $time_section_container/time_placeholder/time_lbl

@onready var hp_bar: TextureProgressBar = $stats_bar_container/vertical_container/health_bar/horizontal_container/bar/health_bar
@onready var mana_bar: TextureProgressBar = $stats_bar_container/vertical_container/mana_bar/horizontal_container/bar/mana_bar
@onready var energy_bar: TextureProgressBar = $stats_bar_container/vertical_container/energy_bar/horizontal_container/bar/energy_bar
@onready var hunger_bar: TextureProgressBar = $stats_bar_container/vertical_container/hunger_bar/horizontal_container/bar/hunger_bar
@onready var thirst_bar: TextureProgressBar = $stats_bar_container/vertical_container/thirst_bar/horizontal_container/bar/thirst_bar

@onready var items_grid_container: GridContainer = $item_selection_container/grid_container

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
@onready var item_selected_info_container: Control = $item_selected_info_container
@onready var item_title_lbl: Label = $item_selected_info_container/item_title_lbl
@onready var item_description_lbl: Label = $item_selected_info_container/item_description_lbl
@onready var item_stats_lbl: Label = $item_selected_info_container/item_stats_lbl

@onready var effect_info_section: Control = $effects_container/effect_info_section
@onready var effect_name_lbl: Label = $effects_container/effect_info_section/effect_name_lbl
@onready var effect_description_lbl: Label = $effects_container/effect_info_section/effect_description_lbl
@onready var effect_duration_lbl: Label = $effects_container/effect_info_section/effect_duration_lbl
@onready var effects_grid_container: GridContainer = $effects_container/grid_container

@onready var selected_placeholder: TextureRect

@export var morning_texture: Texture2D = preload("uid://c4px0v8xbprty")
@export var noon_texture: Texture2D = preload("uid://ks03mik7ggxf")
@export var evening_texture: Texture2D = preload("uid://d1vkjom1b1jn8")
@export var midnight_texture: Texture2D = preload("uid://cgefrq6sne3am")

@export var fade_duration: float = 0.6

@onready var current_time_icon: TextureRect = $time_section_container/time_icon/current_time_icon
@onready var next_time_icon: TextureRect = $time_section_container/time_icon/next_time_icon

@export var player: Player

@export var current_slot: Control
@export var selected_index: int = 1
@export var wrap_slots: bool = true

const MIN_SLOT: int = 1
const MAX_SLOT: int = 10
const PLACEHOLDER_TEXTURE: Texture = preload("uid://dw14hy30wr2uo")

const BLEEDING = preload("uid://dya21byfi06ay")
const BOROKEN_ARMOR = preload("uid://o6r21rxvalbg")
const BROKEN_BONE = preload("uid://g252fa6lgw5w")
const BROKEN_WEAPON = preload("uid://n6gkl1ltvmhy")
const HUNGER = preload("uid://bpj7mnxf6o2d2")
const POISON = preload("uid://dvjl71q8sfpkh")
const STUNNED = preload("uid://bklpcx7aywop4")
const THIRST = preload("uid://qi1h2m43xcf5")
const WEAKNESS = preload("uid://4oohrmhpoiw1")

const MONEY = preload("uid://4nsmh0rook2p")
const TRAINING_SWORD = preload("uid://ddr1he7j02uab")
const LEATHER_ARMOR = preload("uid://ct1b7w3raxgen")
const APPLE = preload("uid://48tf0ebkcevl")
const WATERSKIN = preload("uid://hailbs12glyr")
const HEALTH_POTION = preload("uid://c6vgen8eyrjqi")

var item_slots: Array[Control]
var current_items_grid: Array[String] = ["item_01", "item_02", "item_03", "item_04", "item_05", "item_06"]
var items_texture: Dictionary = {
	"item_01": MONEY,
	"item_02": TRAINING_SWORD,
	"item_03": LEATHER_ARMOR,
	"item_04": APPLE,
	"item_05": WATERSKIN,
	"item_06": HEALTH_POTION
}
var item_data: Dictionary

var tween: Tween
var current_period: int = -1

var current_effects: Array[String] = ["effect_01", "effect_02", "effect_03", "effect_04", "effect_05", "effect_06", "effect_07", "effect_08", "effect_09"]
var effects_textures: Dictionary = {
	"effect_01": BLEEDING,
	"effect_02": BOROKEN_ARMOR,
	"effect_03": BROKEN_BONE,
	"effect_04": BROKEN_WEAPON,
	"effect_05": HUNGER,
	"effect_06": POISON,
	"effect_07": STUNNED,
	"effect_08": THIRST,
	"effect_09": WEAKNESS
}
var effect_data: Dictionary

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
	
	next_time_icon.modulate.a = 0.0
	next_time_icon.texture = null

	TimeManager.hour_changed.connect(on_hour_changed)
	sync_period_for_hour(TimeManager.current_hour_int, true)
	
	set_item_list()
	item_slots = [item_slot_01, item_slot_02, item_slot_03, item_slot_04, item_slot_05, item_slot_06, item_slot_07, item_slot_08, item_slot_09, item_slot_10]
	set_item_slots()
	
	select_slot(selected_index)
	
	set_effect_list()
	update_effects_grid(current_effects)

func _physics_process(delta: float) -> void:
	time_lbl.text = TimeManager.get_paused_time_formatted()

func update_bar(bar: TextureProgressBar, current: float, max_value: float) -> void:
	if bar == null:
		return
	bar.max_value = max_value
	bar.value = current

func on_health_changed(current: float, max_value: float) -> void:
	update_bar(hp_bar, current, max_value)

func on_mana_changed(current: float, max_value: float) -> void:
	update_bar(mana_bar, current, max_value)
	
func on_energy_changed(current: float, max_value: float) -> void:
	update_bar(energy_bar, current, max_value)

func on_hunger_changed(current: float, max_value: float) -> void:
	update_bar(hunger_bar, current, max_value)

func on_thirst_changed(current: float, max_value: float) -> void:
	update_bar(thirst_bar, current, max_value)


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
	var target_slot: Control = (items_grid_container.get_node_or_null(slot_name) if items_grid_container else find_child(slot_name, true, false)) as Control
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

func set_item_list() -> void:
	var json_file = Func.read_json_file("res://common/data/items/items.json", {})
	
	for i in json_file:
		item_data.merge({str(i): json_file[i]})

func set_item_slots() -> void:
	for j in range(current_items_grid.size()):
		var slot: Control = item_slots[j]
		slot.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		slot.mouse_entered.connect(on_item_slot_mouse_entered.bind(current_items_grid[j], TranslationServer.get_locale()))
		slot.mouse_exited.connect(on_item_slot_mouse_exited)
		
		var existing := slot.get_node_or_null("item_texture")
		if existing != null:
			existing.queue_free()
		
		if j >= current_items_grid.size():
			continue
		
		var item_id: String = current_items_grid[j]
		if not items_texture.has(item_id):
			continue
	
		var item_texture: TextureRect = TextureRect.new()
		item_texture.name = "item_texture"
		item_texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		item_texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		item_texture.anchor_left = 0.15
		item_texture.anchor_top = 0.15
		item_texture.anchor_right = 0.85
		item_texture.anchor_bottom = 0.85
		item_texture.texture = items_texture[item_id]
		slot.add_child(item_texture)

func on_item_slot_mouse_entered(item_slot: String, current_lang: String) -> void:
	var language = current_lang.split("_")[0]
	item_title_lbl.text = item_data[item_slot][str("name_" + language)].capitalize()
	item_description_lbl.text = item_data[item_slot][str("describtion_" + language)]
	item_stats_lbl.text = ""
	if item_slot != "item_01":
		for k in item_data[item_slot]["stats"]:
			var v = item_data[item_slot]["stats"][k]
			if k != "base_durability":
				item_stats_lbl.text += str(k).capitalize() + ": " + str(v) + "\n"
	
	item_selected_info_container.visible = true

func on_item_slot_mouse_exited() -> void:
	item_selected_info_container.visible = false


func on_hour_changed(new_hour: int) -> void:
	sync_period_for_hour(new_hour, false)

func sync_period_for_hour(hour: int, instant: bool) -> void:
	var period := hour_to_period(posmod(hour, 24))
	if period == current_period and current_time_icon.texture != null:
		return
	
	var target_texture := texture_for_period(period)
	current_period = period
	
	if instant or fade_duration <= 0.0 or current_time_icon.texture == null:
		kill_tween()
		current_time_icon.texture = target_texture
		current_time_icon.modulate.a = 1.0
		next_time_icon.texture = null
		next_time_icon.modulate.a = 0.0
		return
	
	fade_to_texture(target_texture)

func fade_to_texture(target_texture: Texture2D) -> void:
	kill_tween()
	
	next_time_icon.texture = target_texture
	next_time_icon.modulate.a = 0.0
	
	tween = create_tween()
	tween.set_parallel(true)
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	
	tween.tween_property(current_time_icon, "modulate:a", 0.0, fade_duration)
	tween.tween_property(next_time_icon, "modulate:a", 1.0, fade_duration)
	
	tween.chain().tween_callback(finish_fade)

func finish_fade() -> void:
	current_time_icon.texture = next_time_icon.texture
	current_time_icon.modulate.a = 1.0
	next_time_icon.texture = null
	next_time_icon.modulate.a = 0.0

func kill_tween() -> void:
	if tween != null and tween.is_valid():
		tween.kill()
		tween = null

func hour_to_period(hour: int) -> int:
	if hour >= 6 and hour < 12:
		return 0
	if hour >= 12 and hour < 18:
		return 1
	if hour >= 18 and hour < 24:
		return 2
	return 3

func texture_for_period(period: int) -> Texture2D:
	match period:
		0:
			return morning_texture
		1:
			return noon_texture
		2:
			return evening_texture
		_:
			return midnight_texture


func set_effect_list() -> void:
	var json_file = Func.read_json_file("res://common/data/effects/effects.json", {})
	
	for i in json_file:
		effect_data.merge({str(i): json_file[i]})

func update_effects_grid(effects_array: Array[String]) -> void:
	for i in len(effects_array):
		var effect_control: Control = Control.new()
		effect_control.name = "effect_%02d" % (i+1)
		effect_control.custom_minimum_size = Vector2(32.0, 32.0)
		effect_control.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		effect_control.mouse_entered.connect(hover_effect.bind(effects_array[i], TranslationServer.get_locale(), false))
		effect_control.mouse_exited.connect(hover_effect.bind(effects_array[i], TranslationServer.get_locale(), true))
		
		var effect_texture: TextureRect = TextureRect.new()
		effect_texture.name = "effect_icon"
		effect_texture.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		effect_texture.texture = effects_textures[effects_array[i]]
		
		effect_control.add_child(effect_texture)
		effects_grid_container.add_child(effect_control)

func hover_effect(effect_id: String, current_lang: String, current_state: bool) -> void:
	var language = current_lang.split("_")[0]
	effect_name_lbl.text = effect_data[effect_id][str("name_" + language)].capitalize()
	effect_description_lbl.text = effect_data[effect_id][str("describtion_" + language)]
	
	effect_info_section.visible = !current_state
	current_state = !current_state
