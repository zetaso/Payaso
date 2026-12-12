extends Node3D

@export var speed: float = 0.0
var dmg: int = 1 

var destination: Vector3
var isMouseInside: bool = false

var last: float = -1.0

func _ready() -> void:
	destination = get_tree().current_scene.get_node("Player").global_position

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("dispel_attack") && isMouseInside:
		GlobalSignals.resolved_pai.emit()
		queue_free()

func _on_twos() -> void:
	var now = Time.get_unix_time_from_system()
	var delta: float = now - last if last > 0 else 0.083
	last = now
	global_position = global_position.move_toward(destination, speed * delta)
	if global_position.is_equal_approx(destination):
		GlobalSignals.resolved_failed.emit(dmg)
		queue_free()

func _on_area_3d_mouse_entered() -> void:
	isMouseInside = true

func _on_area_3d_mouse_exited() -> void:
	isMouseInside = false
