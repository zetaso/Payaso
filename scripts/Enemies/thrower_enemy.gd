extends Node3D

@onready var prepTimer = $PrepareAttack #Puesto como "oneshot" en su propiedad, para que no se dispare de nuevo
@onready var emergencyTimer = $EmergencyTimer #"oneshot" tambien
@onready var animations = $AnimatedSprite3D
@onready var laugh = $AudioStreamPlayer3D
@onready var pai = preload("res://scenes/Enemies/pai.tscn")
@export var prepTime:float = 3.0
@export var maxTimeAlive:float = 5.0
@export var projectileSpeed = 5.0
@export var never_kill_yourself = false #<- solo para debug


func _ready() -> void:
	animations.play("before_pai")
	laugh.play()
	if !never_kill_yourself:
		prepTimer.start(prepTime) 


func _DoAttack() -> void:
	print("Toma pastelaso jijijija")
	animations.play("after_pai")
	var paidelimon = pai.instantiate()
	paidelimon.speed = projectileSpeed
	add_child(paidelimon)
	#Hacer ataque
	#Esperar al on_resolve
	#Automatarse

#El player deberia tener una signal que haga resolución del ataque (si es que lo esquivó o lo achuntó)
#func on_resolve(res:boolean):
#	if res:
#		TROLIE AL JUGADOR, PAIASO FELIH :D
#	else:
#		ME TROLIO EL JUGADOR, PAIASO TRISTE :C
#   En cualquiera de los casos, me autodestruyo, ya cumpli mi función
#	


func _on_prepare_attack_timeout() -> void:
	_DoAttack()
	emergencyTimer.start(maxTimeAlive)

# En caso de que nunca se resolvio el ataque por x motivo
func _on_emergency_timer_timeout() -> void:
	print("me mori")
	GlobalSignals.enemy_dead.emit()
	self.queue_free() #Killing myself
