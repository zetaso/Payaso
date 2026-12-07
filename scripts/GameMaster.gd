extends Node3D
@onready var timer = $Timer
@onready var player = $Player
@onready var finishLine = $Finish
@onready var ui = $Control

@onready var thrower_enemy = preload("res://scenes/Enemies/thrower_enemy.tscn")
@onready var nino = preload("res://scenes/Enemies/nino.tscn")
@export var enemy_queue = []
@export var game_seed: int = -1
@export var spawn_interval: float = 3.0
@export var maxEnemyQuantity = 3
#Idealmente estos AI levels deberian estar en el propio script del enemigo, 
#pero como estos se intancian y destruyen constantemente preferí manejarlo por acá
#El limite es 20, mientras mas alto, mas probabilidad hay de que aparezcan.
#Para que un tipo de enemigo especifico no aparezca, ponele su AI value en un -1

@export var AI_Thrower: int = 5
@export var ninoIsActivated: bool = false

var currentEnemyQuantity = 0
var RNG = GlobalSignals.RNG


func _ready() -> void:
	GlobalSignals.enemy_dead.connect(_on_enemy_dead)
	GlobalSignals.finish_reached.connect(_on_finish_reached)
	ui.generate_hearts(player.health)
	if self.game_seed != -1:
		RNG.seed = self.game_seed
	print("Seed de la partida: " + str(RNG.seed))
	
	if ninoIsActivated:
		#spawn nino
		var ninoInstance = nino.instantiate()
		add_child(ninoInstance)
		ninoInstance.position = Vector3(0,24.8,30)
	timer.start(spawn_interval)

#Signal, se triggerea cada vez que el timer de la escena llega a su wait time.
func _on_timer_timeout() -> void:
	if currentEnemyQuantity < maxEnemyQuantity:
		if RNG.randi_range(0,20) <= AI_Thrower:
			var thrower = thrower_enemy.instantiate() #SPAWNEA UN MALARDO
			add_child(thrower)
			
			var offset_x = 30
			var offset_y = RNG.randi_range(-10,10)
			var offset_z = RNG.randi_range(-10,10)
			#ternario para ver si aparece a la izquierda o a la derecha
			thrower.position = Vector3(player.position.x + offset_x, player.position.y + offset_y,player.position.z + offset_z) if RNG.randi_range(0,1) else Vector3(player.position.x - offset_x, player.position.y + offset_y,player.position.z + offset_z)
			enemy_queue.append(thrower)
			currentEnemyQuantity += 1
			print("Lanzador spawneado")
		else: #<- Debug
			print("No spawnie nada")
		#timer.start(spawn_interval) #<- empieza el timer de nuevo

func _on_enemy_dead():
	currentEnemyQuantity -= 1

func _on_finish_reached():
	print("El jugador GANA")
