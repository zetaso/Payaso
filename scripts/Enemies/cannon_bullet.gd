extends Node3D

@onready var timer: Timer = $Timer
@onready var animated_sprite: AnimatedSprite3D = $AnimatedSprite3D

@export var speed: float = 0.0
var dmg: int = 1

enum states {explode, fly}
var current_state: states = states.explode
var destination: Vector3
var is_mouse_inside: bool = false

func _ready() -> void:
	destination = get_tree().current_scene.get_node("Player").global_position
	
	current_state = states.explode
	timer.start(1.0 / 12.0)
	print("explode")
	animated_sprite.play("explode")

func _on_timer_timeout() -> void:
	match current_state:
		states.explode:
			current_state = states.fly
			print("fly")
			animated_sprite.play("fly")
			timer.stop()
			
func _process(delta: float) -> void:
	global_position = global_position.move_toward(destination, speed * delta)
	
	if global_position.is_equal_approx(destination):
		GlobalSignals.resolved_failed.emit(dmg)
		queue_free()
		
	if Input.is_action_just_pressed("dispel_attack") && is_mouse_inside:
		GlobalSignals.resolved_bullet.emit()
		queue_free()

func _on_area_3d_mouse_entered() -> void:
	is_mouse_inside = true

func _on_area_3d_mouse_exited() -> void:
	is_mouse_inside = false
