extends Node3D
@onready var timer = $Timer
@onready var player = $Player
@onready var finishLine = $Finish
@onready var ui = $Control

@onready var thrower_enemy = preload("res://scenes/Enemies/thrower_enemy.tscn")
const nino_enemy = preload("uid://cmar8diaxxahf")
@onready var maus = preload("res://scenes/Enemies/rat.tscn")

@export var enemy_queue = []
@export var game_seed: int = -1
@export var spawn_interval: float = 3.0
@export var maxEnemyQuantity = 3
#Idealmente estos AI levels deberian estar en el propio script del enemigo, 
#pero como estos se intancian y destruyen constantemente preferí manejarlo por acá
#El limite es 20, mientras mas alto, mas probabilidad hay de que aparezcan.
#Para que un tipo de enemigo especifico no aparezca, ponele su AI value en un -1
@export var use_globals = false #<- Debug, se usaran los campos en globals en vez de los seteados aqui
@export var thrower_prob: float = 0.2
@export var kid_trigger_prob: float = 0.25
@export var kid_spawn_prob: float = 0.1
@export var spawn_maus = true
var nino = null

var currentEnemyQuantity = 0
var RNG = GlobalSignals.RNG

func _ready() -> void:
	GlobalSignals.enemy_dead.connect(_on_enemy_dead)
	GlobalSignals.finish_reached.connect(_on_finish_reached)
	ui.generate_hearts(player.health)
	
	if use_globals:
		#Valores controlados por las variables globales ahora
		thrower_prob = GlobalSignals.paiasoLVL
		kid_spawn_prob = GlobalSignals.ninoLVL
		spawn_maus = GlobalSignals.mausLVL
	
	if self.game_seed != -1:
		RNG.seed = self.game_seed
	print("Seed de la partida: " + str(RNG.seed))
	if spawn_maus:
		var maus_instance = maus.instantiate()
		add_child(maus_instance)
		maus_instance.position = Vector3(0,24.8,-31.0)
	timer.start(spawn_interval)

#Signal, se triggerea cada vez que el timer de la escena llega a su wait time.
func _on_timer_timeout() -> void:
	var value = RNG.randf()
	
	if currentEnemyQuantity < maxEnemyQuantity:
		
		if value <= kid_spawn_prob and nino == null:
			nino = nino_enemy.instantiate()
			nino.position = Vector3(0, 24.8, 30.0)
			add_child(nino)
			print("Niño spawneado")
			return
		value -= kid_spawn_prob
		
		if value <= thrower_prob:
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
			return
		value -= thrower_prob
		
		if value <= kid_trigger_prob:
			print("Niño triggered")
			return
		value -= kid_trigger_prob
		
		print("No spawnie nada")
		#timer.start(spawn_interval) #<- empieza el timer de nuevo

func _on_enemy_dead():
	currentEnemyQuantity -= 1

func _on_finish_reached():
	print("el jugador gana")
