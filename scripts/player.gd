class_name Player 
extends Node3D

#var velocity: Vector3 = Vector3.ZERO
@onready var camera = $Camera3D
@export var max_speed: float = 0.0
@export var accel: float = 0.0
@export var health: int = 3

var facing_direction: Vector3 = Vector3.FORWARD
var lerped_forward: Vector3 = Vector3.FORWARD

var initial_exhaustion: float = 3
var default_exhaustion: float = 1
var exhaustion_left: float = initial_exhaustion
var obstacle: bool = false

@export var view_bobbing_scale: Vector2 = Vector2.ONE
@export var view_bobbing_speed: Vector2 = Vector2.ONE

@export var view_bobbing_rot_scale: Vector2 = Vector2.ONE
@export var view_bobbing_rot_speed: Vector2 = Vector2.ONE

var time_elapsed: float = 0
var time_moving: float = 0
var time_quiet: float = 0
var velocity: Vector3 = Vector3.ZERO
var speed: float = 0.0

@onready var rope_below: Node3D = $"../Rope Below"
@onready var rope: Node3D = $"../Rope"

@onready var handles: Panel = $"../Control/Handles"

func _ready() -> void:
	GlobalSignals.resolved_failed.connect(_on_resolved_failed)
	GlobalSignals.resolved_pai.connect(_on_resolved_pai)
	GlobalSignals.obstacle_appeared.connect(_on_obstacle_appear)
	GlobalSignals.resolved_obstacle.connect(_on_resolved_obstacle)
	

func _process(delta: float) -> void:
	var looking_forward: bool = abs(rad_to_deg(rotation.y)) < 1 and abs(rad_to_deg(rotation.x)) < 45
	
	if looking_forward:
		exhaustion_left -= delta
	
	# camera view bobbing
	time_elapsed += delta
	
	var moving_camera_target_pos = Vector3.RIGHT * view_bobbing_scale.x * sin(view_bobbing_speed.x * time_elapsed) + Vector3.UP * view_bobbing_scale.y * sin(view_bobbing_speed.y * time_elapsed)
	var moving_camera_target_rot = Vector3.RIGHT * view_bobbing_rot_scale.x * sin(view_bobbing_rot_speed.x * time_elapsed) + Vector3.UP * view_bobbing_rot_scale.y * sin(view_bobbing_rot_speed.y * time_elapsed)
	
	var quiet_camera_target_pos = Vector3.UP * view_bobbing_scale.y * 0.5 * sin(view_bobbing_speed.y * time_elapsed)
	var quiet_camera_target_rot = Vector3.UP * view_bobbing_rot_scale.y * 0.5 * sin(view_bobbing_rot_speed.y * time_elapsed)

	
	if looking_forward and exhaustion_left <= 0 and not obstacle:
		speed = min(max_speed, speed + accel * delta)
		time_quiet = 0
		time_moving += delta
	else:
		speed = max(0.0, speed - 2.0 * accel * delta)
		time_quiet += delta
	
	var lerp_val = speed / max_speed
	var smoothed = -(cos(PI * lerp_val) - 1) / 2
	camera.position = lerp(quiet_camera_target_pos, moving_camera_target_pos, smoothed)
	camera.rotation = lerp(quiet_camera_target_rot, moving_camera_target_rot, smoothed)
	
	# if Input.is_action_pressed("move_backwards") && looking_forward:
	# 	velocity -= Vector3.FORWARD * speed
	
	if Input.is_action_just_pressed("look_left"):
		interrupt()
		facing_direction = facing_direction.rotated(Vector3.RIGHT, -rotation.x)
		facing_direction = facing_direction.rotated(Vector3.UP, deg_to_rad(90))
	
	if Input.is_action_just_pressed("look_right"):
		interrupt()
		facing_direction = facing_direction.rotated(Vector3.RIGHT, -rotation.x)
		facing_direction = facing_direction.rotated(Vector3.UP, deg_to_rad(-90))
	
	var right_axis = Vector3.RIGHT.rotated(Vector3.UP, rotation.y)
	
	if rotation.y == deg_to_rad(90) or rotation.y == deg_to_rad(-90):
		# disable buttons
		handles.down_handle.visible = false
		handles.up_handle.visible = false
		pass
	else:
		handles.down_handle.visible = true
		handles.up_handle.visible = true
		
		if Input.is_action_just_pressed("look_up") and rotation.x <= deg_to_rad(45):
			interrupt()
			facing_direction = facing_direction.rotated(right_axis, deg_to_rad(89))
		
		if Input.is_action_just_pressed("look_down") and rotation.x >= deg_to_rad(-45):
			interrupt()
			facing_direction = facing_direction.rotated(right_axis, deg_to_rad(-89))
	 
	lerped_forward = lerp(lerped_forward, facing_direction, 0.3)
	look_at(position + lerped_forward)
	position += Vector3.FORWARD * speed * delta
	
	if (rotation.x < deg_to_rad(-45)):
		rope_below.visible = true
		rope.visible = false
	else:
		rope_below.visible = false
		rope.visible = true

func interrupt() -> void:
	exhaustion_left = max(exhaustion_left, default_exhaustion)
	time_moving = 0

func take_damage(dmg: int) -> void:
	health -= dmg
	GlobalSignals.health_change.emit(health)
	if health <=0:
		print("skill issue")
		GlobalSignals.game_over.emit()

func _on_resolved_failed(dmg):
	take_damage(dmg)

func _on_resolved_pai():
	print("comision de pai")
	pass

func _on_obstacle_appear():
	obstacle = true
	pass

func _on_resolved_obstacle():
	obstacle = false
	pass
