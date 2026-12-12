extends Node3D

@onready var prepTimer = $PrepareAttack #Puesto como "oneshot" en su propiedad, para que no se dispare de nuevo
@onready var emergencyTimer = $EmergencyTimer #"oneshot" tambien
@onready var animated_sprite = $AnimatedSprite3D
@onready var laugh = $AudioStreamPlayer3D
@onready var pai = preload("res://scenes/Enemies/pai.tscn")

@export var prepTime: float = 3.0
@export var maxTimeAlive: float = 5.0
@export var projectileSpeed: float = 5.0

func _ready() -> void:
	animated_sprite.play("before_pai")
	laugh.play()
	prepTimer.start(prepTime)

func _DoAttack() -> void:
	animated_sprite.play("after_pai")
	
	var paidelimon = pai.instantiate()
	paidelimon.speed = projectileSpeed
	add_child(paidelimon)
	
func _on_prepare_attack_timeout() -> void:
	_DoAttack()
	emergencyTimer.start(maxTimeAlive)

# En caso de que nunca se resolvio el ataque por x motivo
func _on_emergency_timer_timeout() -> void:
	print("me mori")
	GlobalSignals.enemy_dead.emit()
	self.queue_free() #Killing myself
