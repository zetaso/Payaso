extends Node3D

@onready var timer = $Timer
@onready var animated_sprite = $AnimatedSprite3D
const CANNON_BULLET = preload("uid://c35yfwbajct7b")

@export var times: Array[Vector2i] = []

enum states {slept, first, second, head, blink, spark, explode}
var current_state: states = states.slept
var RNG = GlobalSignals.RNG

func _ready() -> void:
	current_state = states.slept
	timer.start(RNG.randf_range(times[0].x, times[0].y))
	print("slept")
	animated_sprite.play("slept")

func _on_timer_timeout() -> void:
	match current_state:
		states.slept:
			current_state = states.first
			print("first")
			animated_sprite.play("first")
			timer.start(RNG.randf_range(times[1].x, times[1].y))
			
		states.first:
			current_state = states.second
			print("second")
			animated_sprite.play("second")
			timer.start(RNG.randf_range(times[2].x, times[2].y))
			
		states.second:
			current_state = states.head
			print("head")
			animated_sprite.play("head")
			timer.start(RNG.randf_range(times[3].x, times[3].y))
			
		states.head:
			current_state = states.blink
			print("blink")
			animated_sprite.play("blink")
			timer.start(1.0 / 12.0)
			
		states.blink:
			current_state = states.spark
			print("spark")
			animated_sprite.play("spark")
			timer.start(RNG.randf_range(times[5].x, times[5].y))
			
		states.spark:
			current_state = states.explode
			print("explode")
			animated_sprite.play("explode")
			var bullet = CANNON_BULLET.instantiate()
			add_child(bullet)
			timer.start(2.0 / 12.0)
			
		states.explode:
			current_state = states.slept
			print("slept")
			animated_sprite.play("slept")
			timer.start(RNG.randf_range(times[0].x, times[0].y))
			
		_:
			print("something unexpected happen with cannon's state machine")
			
