extends Node3D

@onready var stare_timer: Timer = $"Stare Timer"
@onready var timer: Timer = $Timer
@onready var ball: AnimatedSprite3D = $Ball
@onready var rat: AnimatedSprite3D = $Rat

const RAT_CUT = preload("uid://clq7lpgl8as7k")
var cutter: Node3D = null

@export var stare_time: float = 2.0
@export var minimum_stare_time: float = 8.0
@export var movement_speed: float = 0.0
@export var idle_time: Vector2 = Vector2.ZERO

enum RatState { idle, walk, stare, dummy, escape, disabled }
var current_state: RatState = RatState.idle
var target_pos: Vector3 = Vector3.ZERO
var minimum_stare_time_satisfied: bool = false
var last: float = -1.0
var RNG = GlobalSignals.RNG

func _ready() -> void:
	GlobalSignals.resolved_rat.connect(_on_resolved_cutter)
	
	stare_timer.start(minimum_stare_time)
	_set_state(RatState.idle)
	
func _process(delta: float) -> void:
	pass

func _on_twos() -> void:
	var now = Time.get_unix_time_from_system()
	var delta: float = now - last if last > 0 else 0.083
	last = now
	
	match current_state:
		RatState.walk:
			var player_pos = get_tree().current_scene.get_node("Player").global_position
			target_pos = Vector3(player_pos.x, 24.8, player_pos.z - 14)
			position = position.move_toward(target_pos, movement_speed * delta)
			
			if position.distance_to(target_pos) == 0:
				_set_state(RatState.stare)
			
		RatState.escape:
			target_pos = Vector3(0.0, 24.8, -31)
			position = position.move_toward(target_pos, movement_speed * delta)
			
			if position.distance_to(target_pos) == 0:
				_set_state(RatState.disabled)
			
		_:
			pass
	
	pass

func _set_state(state: RatState):
	current_state = state
	
	match current_state:
		RatState.idle:
			stare_timer.paused = true
			timer.start(RNG.randf_range(idle_time.x, idle_time.y))
			ball.pause()
			rat.play("idle")
			
		RatState.walk:
			stare_timer.paused = true
			ball.play()
			rat.play("walk")
			
		RatState.stare:
			stare_timer.paused = false
			timer.start(stare_time)
			ball.pause()
			rat.play("idle")
			
		RatState.dummy:
			ball.pause()
			rat.play("dummy")
			cutter = RAT_CUT.instantiate()
			add_child(cutter)
			var pos = get_tree().current_scene.get_node("Player").global_position
			cutter.global_position = Vector3(pos.x, 24.8, pos.z - 1)
			
		RatState.escape:
			ball.play()
			rat.play("walk") # walk back
		
		RatState.disabled:
			stare_timer.paused = true
			ball.pause()
			rat.play("idle")
			timer.start(999.0)
			
		_:
			pass
			
func _on_timer_timeout() -> void:
	match current_state:
		RatState.stare:
			_set_state(RatState.walk)
			
		_:
			pass
			
func on_sample_trigger() -> void:
	match current_state:
		RatState.idle:
			_set_state(RatState.walk)
			
		RatState.stare:
			if minimum_stare_time_satisfied:
				_set_state(RatState.dummy)
		
		RatState.walk:
			if minimum_stare_time_satisfied:
				_set_state(RatState.dummy)
			
		_:
			pass
	
func _on_stare_timer_timeout() -> void:
	minimum_stare_time_satisfied = true
	pass

func _on_resolved_cutter() -> void:
	_set_state(RatState.escape)
	pass
