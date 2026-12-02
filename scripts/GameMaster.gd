extends Node3D
@onready var timer = $Timer
@onready var player = $Player

@onready var thrower_enemy = preload("res://scenes/Enemies/thrower_enemy.tscn")
@export var enemy_queue = []
@export var game_seed: int = -1
@export var spawn_interval: float = 3.0
@export var maxEnemyQuantity = 3
#Idealmente estos AI levels deberian estar en el propio script del enemigo, 
#pero como estos se intancian y destruyen constantemente preferí manejarlo por acá
#El limite es 20, mientras mas alto, mas probabilidad hay de que aparezcan

@export var AI_Thrower: int = 5

var currentEnemyQuantity = 0
var RNG = RandomNumberGenerator.new()

func _ready() -> void:
	if self.game_seed != -1:
		RNG.seed = self.game_seed
	print("Seed de la partida: " + str(RNG.seed))
	timer.start(spawn_interval)

#Signal, se triggerea cada vez que el timer de la escena llega a su wait time.
func _on_timer_timeout() -> void:
	if currentEnemyQuantity < maxEnemyQuantity:
		if RNG.randi_range(0,20) <= AI_Thrower:
			var thrower = thrower_enemy.instantiate() #SPAWNEA UN MALARDO
			add_child(thrower)
			
			#ternario para ver si aparece a la izquierda o a la derecha
			thrower.position = Vector3(player.position.x + 20, player.position.y,player.position.z) if RNG.randi_range(0,1) else Vector3(player.position.x - 20, player.position.y,player.position.z)
			enemy_queue.append(thrower)
			currentEnemyQuantity = currentEnemyQuantity + 1
			print("Lanzador spawneado")
		else: #<- Debug
			print("No spawnie nada")
		#timer.start(spawn_interval) #<- empieza el timer de nuevo
