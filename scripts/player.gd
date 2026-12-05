class_name Player 
extends Node3D

#var velocity: Vector3 = Vector3.ZERO
@onready var camera = $Camera3D
@export var speed: float = 0.0
@export var health: int = 3
var rotate: Vector3 = Vector3.ZERO
var canMove: bool = true

func _ready() -> void:
	GlobalSignals.resolved_failed.connect(_on_resolved_failed)
	GlobalSignals.resolved_pai.connect(_on_resolved_pai)

func _process(delta: float) -> void:
	var velocity: Vector3 = Vector3.ZERO
	
	canMove = true if int(rotation.y) == 0 else false
	
	if Input.is_action_pressed("move_forward") && canMove:
		velocity += Vector3.FORWARD * speed
	
	if Input.is_action_pressed("move_backwards") && canMove:
		velocity -= Vector3.FORWARD * speed
	
	if Input.is_action_just_pressed("look_left"):
		rotate.y += deg_to_rad(90)
	
	if Input.is_action_just_pressed("look_right"):
		rotate.y -= deg_to_rad(90)
	
	rotation = lerp(rotation, rotate, 0.3)
	position += velocity * delta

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
	
