extends Node

signal quarter_hour_changed(hour: int, minute: int, total_minutes: int)
signal hour_changed(new_hour: int)
signal pause_state_changed(is_paused: bool, paused_hour: float)

const SECONDS_PER_GAME_HOUR: float = 120.0
const MINUTES_PER_HOUR: int = 60
const MINUTES_PER_DAY: int = 24 * 60
const STEP_MINUTES: int = 15

@export_range(0.0, 23.99, 0.25) 
var start_hour: float = 6.0

@export var start_paused: bool = true

var current_hour: float = 6.0
var current_hour_int: int = 6
var current_minute_int: int = 0

var is_paused: bool = false
var paused_hour: float = -1.0
var paused_total_minutes: int = -1

var _last_quarter_index: int = -1

func _ready() -> void:
	set_hour(start_hour)
	set_paused(start_paused)

func _process(delta: float) -> void:
	if is_paused:
		return
	var hours_elapsed := delta / SECONDS_PER_GAME_HOUR
	set_hour(fposmod(current_hour + hours_elapsed, 24.0))

func start_from(hour: int, minute: int = 0, unpause: bool = true) -> void:
	var clamped_minute := clampi(minute, 0, 59)
	var wrapped_hour := posmod(hour, 24)
	var target_hour := float(wrapped_hour) + float(clamped_minute) / float(MINUTES_PER_HOUR)

	_last_quarter_index = -1
	set_hour(target_hour)

	if unpause:
		resume_time()
	else:
		paused_hour = current_hour
		paused_total_minutes = get_total_minutes()
		set_paused(true)

func pause_time() -> void:
	if is_paused:
		return
	paused_hour = current_hour
	paused_total_minutes = get_total_minutes()
	set_paused(true)

func resume_time() -> void:
	if not is_paused:
		return
	if paused_hour >= 0.0:
		set_hour(paused_hour)
	set_paused(false)

func toggle_pause() -> void:
	if is_paused:
		resume_time()
	else:
		pause_time()

func set_paused(paused: bool) -> void:
	is_paused = paused
	set_process(not is_paused)
	if not is_paused:
		paused_hour = -1.0
		paused_total_minutes = -1
	pause_state_changed.emit(is_paused, current_hour)

func get_paused_time_formatted() -> String:
	var source_hour := paused_hour if (is_paused and paused_hour >= 0.0) else current_hour
	var total := int(floor(source_hour * MINUTES_PER_HOUR)) % MINUTES_PER_DAY
	var h := total / MINUTES_PER_HOUR
	var m := total % MINUTES_PER_HOUR
	return "%02d:%02d" % [h, m]

func set_hour(new_hour: float) -> void:
	current_hour = fposmod(new_hour, 24.0)
	
	var total_minutes := int(floor(current_hour * MINUTES_PER_HOUR)) % MINUTES_PER_DAY
	var new_hour_int := total_minutes / MINUTES_PER_HOUR
	var new_minute_int := total_minutes % MINUTES_PER_HOUR
	var quarter_index := total_minutes / STEP_MINUTES # 0..95
	
	current_hour_int = new_hour_int
	current_minute_int = new_minute_int
	
	if quarter_index != _last_quarter_index:
		var prev_hour := (_last_quarter_index * STEP_MINUTES) / MINUTES_PER_HOUR if _last_quarter_index >= 0 else -1
		_last_quarter_index = quarter_index
		
		var snapped_minutes := quarter_index * STEP_MINUTES
		var snapped_h := snapped_minutes / MINUTES_PER_HOUR
		var snapped_m := snapped_minutes % MINUTES_PER_HOUR
		
		quarter_hour_changed.emit(snapped_h, snapped_m, snapped_minutes)
		if snapped_h != prev_hour:
			hour_changed.emit(snapped_h)

func get_time_of_day() -> float:
	return current_hour / 24.0

func get_total_minutes() -> int:
	return current_hour_int * MINUTES_PER_HOUR + current_minute_int

func is_between_minutes(start_min: int, end_min: int) -> bool:
	var current := get_total_minutes()
	var s := posmod(start_min, MINUTES_PER_DAY)
	var e := posmod(end_min, MINUTES_PER_DAY)
	if s == e:
		return true
	if s < e:
		return current >= s and current < e
	return current >= s or current < e

static func hm_to_minutes(hour: int, minute: int) -> int:
	return posmod(hour, 24) * MINUTES_PER_HOUR + clampi(minute, 0, 59)
