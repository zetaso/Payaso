extends Node3D

@export var spacing: float = 0.5;
@export var target: Node3D = null
@onready var piece = preload("res://scenes/rope_piece.tscn")

func _ready() -> void:
	if (target == null):
		return
		
	var offset: Vector3 = target.global_position - global_position
	var direction: Vector3 = offset.normalized()
	var length: float = offset.length()
	var d: float = 0.0
	
	while (d <= length):
		var current: Node3D = piece.instantiate()
		add_child(current)
		current.global_position = global_position + d * direction
		d += spacing
		pass
	pass

func _process(delta: float) -> void:
	pass
