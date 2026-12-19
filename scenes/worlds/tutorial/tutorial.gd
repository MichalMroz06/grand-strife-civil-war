extends Node2D

func _ready() -> void:
	if not TimeManager.is_paused and TimeManager.get_process_mode() != PROCESS_MODE_DISABLED:
		return
	TimeManager.resume_time()
