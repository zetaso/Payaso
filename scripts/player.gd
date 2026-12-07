class_name Player 
extends Node3D

#var velocity: Vector3 = Vector3.ZERO
@onready var camera = $Camera3D
@export var speed: float = 0.0
@export var health: int = 3

var facing_direction: Vector3 = Vector3.FORWARD
var lerped_forward: Vector3 = Vector3.FORWARD

var initial_exhaustion: float = 3
var default_exhaustion: float = 1
var exhaustion_left: float = initial_exhaustion

@export var view_bobbing_scale: Vector2 = Vector2.ONE
@export var view_bobbing_speed: Vector2 = Vector2.ONE

@export var view_bobbing_rot_scale: Vector2 = Vector2.ONE
@export var view_bobbing_rot_speed: Vector2 = Vector2.ONE

var time_elapsed: float = 0

@onready var rope_below: Node3D = $"../Rope Below"
@onready var rope: Node3D = $"../Rope"

func _ready() -> void:
	GlobalSignals.resolved_failed.connect(_on_resolved_failed)
	GlobalSignals.resolved_pai.connect(_on_resolved_pai)

func _process(delta: float) -> void:
	var velocity: Vector3 = Vector3.ZERO
	
	var looking_forward: bool = abs(rad_to_deg(rotation.y)) < 1 and abs(rad_to_deg(rotation.x)) < 1
	
	if looking_forward:
		exhaustion_left -= delta
	
	# camera view bobbing
	time_elapsed += delta
	
	var camera_target_pos = Vector3.RIGHT * view_bobbing_scale.x * sin(view_bobbing_speed.x * time_elapsed)
	camera_target_pos += Vector3.UP * view_bobbing_scale.y * sin(view_bobbing_speed.y * time_elapsed)
	
	var camera_target_rot = Vector3.RIGHT * view_bobbing_rot_scale.x * sin(view_bobbing_rot_speed.x * time_elapsed)
	camera_target_rot += Vector3.UP * view_bobbing_rot_scale.y * sin(view_bobbing_rot_speed.y * time_elapsed)
	
	if looking_forward and exhaustion_left <= 0:
		velocity += Vector3.FORWARD * speed
		camera.position = lerp(camera.position, camera_target_pos, 0.01)
		camera.rotation = lerp(camera.rotation, camera_target_rot, 0.01)
	else:
		camera.position = lerp(camera.position, Vector3.ZERO, 0.1)
		camera.rotation = lerp(camera.rotation, Vector3.ZERO, 0.1)
	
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
	
	if rotation.y == deg_to_rad(90) or rotation.y == deg_to_rad(-90):
		# disable buttons
		pass
	else:
		var right_axis = Vector3.RIGHT if abs(rad_to_deg(rotation.y)) < 45 else Vector3.LEFT
		if Input.is_action_just_pressed("look_up") and rotation.x <= deg_to_rad(45):
			interrupt()
			facing_direction = facing_direction.rotated(right_axis, deg_to_rad(89))
		
		if Input.is_action_just_pressed("look_down") and rotation.x >= deg_to_rad(-45):
			interrupt()
			facing_direction = facing_direction.rotated(right_axis, deg_to_rad(-89))
	 
	lerped_forward = lerp(lerped_forward, facing_direction, 0.3)
	look_at(position + lerped_forward)
	position += velocity * delta
	
	if (rotation.x < deg_to_rad(-45)):
		rope_below.visible = true
		rope.visible = false
	else:
		rope_below.visible = false
		rope.visible = true

func interrupt() -> void:
	exhaustion_left = max(exhaustion_left, default_exhaustion)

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
	
