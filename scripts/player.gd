class_name Player 
extends Node3D

#var velocity: Vector3 = Vector3.ZERO
@onready var camera = $Camera3D
@export var max_speed: float = 0.0
@export var accel: float = 0.0
@export var health: int = 3

var facing_rotation: Vector3 = Vector3.ZERO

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
@onready var ui: Control = $"../Control"

const GRAB_PIE_UI = preload("uid://3o5h221nxsa0")

func _ready() -> void:
	GlobalSignals.resolved_failed.connect(_on_resolved_failed)
	GlobalSignals.resolved_pai.connect(_on_resolved_pai)
	GlobalSignals.obstacle_appeared.connect(_on_obstacle_appear)
	GlobalSignals.resolved_obstacle.connect(_on_resolved_obstacle)
	

func _process(delta: float) -> void:
	# variable that holds the rotation but ignores full spins (360 deg)... so it is always in range ]-180, 180]
	var clamped_euler_rot = Vector3i(int(round(rad_to_deg(rotation.x))) % 360, int(round(rad_to_deg(rotation.y))) % 360, 0.0)
	clamped_euler_rot.x = clamped_euler_rot.x + 360 if clamped_euler_rot.x <= -180 else clamped_euler_rot.x
	clamped_euler_rot.y = clamped_euler_rot.y + 360 if clamped_euler_rot.y <= -180 else clamped_euler_rot.y
	
	var looking_forward: bool = abs(clamped_euler_rot.y) % 360 == 0 and abs(clamped_euler_rot.x) < 45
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
	
	if Input.is_action_just_pressed("look_left"):
		interrupt()
		facing_rotation.x = 0
		facing_rotation.y += 90
	
	if Input.is_action_just_pressed("look_right"):
		interrupt()
		facing_rotation.x = 0
		facing_rotation.y -= 90
	
	if clamped_euler_rot.y == 90 or clamped_euler_rot.y == -90:
		handles.down_handle.modulate.a = 0.1
		#handles.up_handle.modulate.a = 0.1
		pass
	else:
		handles.down_handle.modulate.a = 0.25
		#handles.up_handle.modulate.a = 0.25
		
		if Input.is_action_just_pressed("look_up") and clamped_euler_rot.x <= 45:
			interrupt()
			facing_rotation.x += 89
		
		if Input.is_action_just_pressed("look_down") and clamped_euler_rot.x >= -45:
			interrupt()
			facing_rotation.x -= 89
	
	rotation = lerp(rotation, Vector3(deg_to_rad(facing_rotation.x), deg_to_rad(facing_rotation.y), 0.0), 0.3)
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
	var anim = GRAB_PIE_UI.instantiate()
	ui.add_child(anim)
	anim.reset()
	pass

func _on_obstacle_appear():
	obstacle = true
	pass

func _on_resolved_obstacle():
	obstacle = false
	pass
