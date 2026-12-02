extends Node3D

#var velocity: Vector3 = Vector3.ZERO
@onready var camera = $Camera3D
@export var speed: float = 0.0
@export var health: int = 3
var rotate: Vector3 = Vector3.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity: Vector3 = Vector3.ZERO
	
	if Input.is_action_pressed("move_forward"):
		velocity += Vector3.FORWARD * speed
	
	if Input.is_action_pressed("move_backwards"):
		velocity -= Vector3.FORWARD * speed
	
	if Input.is_action_just_pressed("look_left"):
		
		rotate.y += deg_to_rad(90)
	
	if Input.is_action_just_pressed("look_right"):
		rotate.y -= deg_to_rad(90)
		

	rotation = lerp(rotation, rotate, 0.3)
	position += velocity * delta
