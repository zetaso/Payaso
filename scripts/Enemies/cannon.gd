extends Node3D

@onready var timer = $Timer
@onready var cannon = $AnimatedSprite3D
@onready var audio = $AudioStreamPlayer3D

const CANNON_BULLET = preload("uid://c35yfwbajct7b")
var bullet: Node3D = null

@export var times: Array[Vector2i] = []

enum CannonState {slept, first, second, head, blink, spark, explode}
var current_state: CannonState = CannonState.slept
var RNG = GlobalSignals.RNG

func _ready() -> void:
	_set_state(CannonState.slept)

func _set_state(state: CannonState):
	current_state = state
	
	match current_state:
		CannonState.slept:
			timer.start(RNG.randf_range(times[0].x, times[0].y))
			cannon.play("slept")
			
		CannonState.first:
			timer.start(RNG.randf_range(times[1].x, times[1].y))
			cannon.play("first")
			
		CannonState.second:
			timer.start(RNG.randf_range(times[2].x, times[2].y))
			cannon.play("second")
			
		CannonState.head:
			timer.start(RNG.randf_range(times[3].x, times[3].y))
			cannon.play("head")
			
		CannonState.blink:
			audio.play()
			timer.start(1.0 / 12.0)
			cannon.play("blink")
			
		CannonState.explode:
			cannon.play("explode")
			bullet = CANNON_BULLET.instantiate()
			add_child(bullet)
			bullet.global_position = global_position
			
		_:
			print("something unexpected happen with cannon's state machine")

func _on_timer_timeout() -> void:
	match current_state:
		CannonState.head:
			_set_state(CannonState.blink)
			
		CannonState.blink:
			_set_state(CannonState.explode)
			
		CannonState.explode:
			_set_state(CannonState.slept)
		
		_:
			pass
			
func on_sample_trigger():
	match current_state:
		CannonState.slept:
			_set_state(CannonState.first)
			
		CannonState.first:
			_set_state(CannonState.second)
			
		CannonState.second:
			_set_state(CannonState.head)
		
		_:
			pass
	pass
