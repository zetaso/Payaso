extends Node3D

@onready var timer: Timer = $Timer
@onready var audio: AudioStreamPlayer3D = $AudioStreamPlayer3D

@export var cutting_time: float = 0.0

var is_mouse_inside: bool = false

func _ready() -> void:
	GlobalSignals.obstacle_appeared.emit()
	audio.play()
	timer.start(cutting_time)
	pass

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("dispel_attack") && is_mouse_inside:
		timer.stop()
		
		GlobalSignals.resolved_rat.emit()
		GlobalSignals.resolved_obstacle.emit()
		
		queue_free()

func _on_area_3d_mouse_entered() -> void:
	is_mouse_inside = true

func _on_area_3d_mouse_exited() -> void:
	is_mouse_inside = false

func _on_timer_timeout() -> void:
	GlobalSignals.game_over.emit()
	queue_free()
