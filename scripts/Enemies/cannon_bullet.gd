extends Node3D

@onready var timer: Timer = $Timer
@onready var bullet = $AnimatedSprite3D

@export var speed: float = 0.0

var dmg: int = 1
var last: float = -1.0

enum CannonBulletState {explode, fly}
var current_state: CannonBulletState = CannonBulletState.explode
var destination: Vector3
var is_mouse_inside: bool = false

func _ready() -> void:
	_set_state(CannonBulletState.explode)

func _set_state(state: CannonBulletState):
	current_state = state
	
	match current_state:
		CannonBulletState.explode:
			destination = get_tree().current_scene.get_node("Player").global_position
			timer.start(1.0 / 12.0)
			bullet.play("explode")
	
	match current_state:
		CannonBulletState.fly:
			timer.paused = true
			bullet.play("fly")

func _on_timer_timeout() -> void:
	match current_state:
		CannonBulletState.explode:
			_set_state(CannonBulletState.fly)
			
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("dispel_attack") && is_mouse_inside:
		GlobalSignals.resolved_bullet.emit()
		queue_free()

func _on_twos() -> void:
	var now = Time.get_unix_time_from_system()
	var delta: float = now - last if last > 0 else 0.083
	last = now
	
	global_position = global_position.move_toward(destination, speed * delta)
	print(global_position)
	if global_position.is_equal_approx(destination):
		GlobalSignals.resolved_failed.emit(dmg)
		queue_free()

func _on_area_3d_mouse_entered() -> void:
	is_mouse_inside = true

func _on_area_3d_mouse_exited() -> void:
	is_mouse_inside = false
