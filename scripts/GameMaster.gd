extends Node3D

@onready var timer = $Timer
@onready var player = $Player
@onready var finishLine = $Finish
@onready var ui = $Control

const THROWER_ENEMY = preload("uid://d1hq8ta31soew")
#const CANNON_ENEMY = preload("uid://c2ilu88cujo0g")
const NINO_ENEMY = preload("uid://cmar8diaxxahf")
const RAT_ENEMY = preload("uid://cv6atlhwiah3m")

@onready var cannon: Node3D = $Cannon

@export var enemy_queue = []
@export var game_seed: int = -1
@export var spawn_interval: float = 3.0
@export var max_enemy_quantity = 3
#Idealmente estos AI levels deberian estar en el propio script del enemigo, 
#pero como estos se intancian y destruyen constantemente preferí manejarlo por acá
#El limite es 20, mientras mas alto, mas probabilidad hay de que aparezcan.
#Para que un tipo de enemigo especifico no aparezca, ponele su AI value en un -1
@export var use_globals = false #<- Debug, se usaran los campos en globals en vez de los seteados aqui
@export var thrower_prob: float = 0.2
@export var cannon_prob: float = 0.1
@export var kid_prob: float = 0.1
@export var maus_prob: float = 0.1
var nino: Node3D = null
var maus: Node3D = null

var current_enemy_quantity = 0
var RNG = GlobalSignals.RNG

func _ready() -> void:
	GlobalSignals.enemy_dead.connect(_on_enemy_dead)
	GlobalSignals.finish_reached.connect(_on_finish_reached)
	ui.generate_hearts(player.health)
	
	if use_globals:
		#Valores controlados por las variables globales ahora
		thrower_prob = GlobalSignals.paiasoLVL
		cannon_prob = GlobalSignals.cannonLVL
		kid_prob = GlobalSignals.ninoLVL
		maus_prob = GlobalSignals.mausLVL
	
	if self.game_seed != -1:
		RNG.seed = self.game_seed
	print("Seed de la partida: " + str(RNG.seed))

	timer.start(spawn_interval)

func _sample(value: float, probabilities) -> int:
	var cumulative_probabilities = []
	
	var acc = 0
	for i in range(len(probabilities)):
		acc += probabilities[i]
		cumulative_probabilities.append(acc)
	
	for i in range(len(cumulative_probabilities)):
		if value <= cumulative_probabilities[i]:
			return i
	
	return len(cumulative_probabilities)

#Signal, se triggerea cada vez que el timer de la escena llega a su wait time.
func _on_timer_timeout() -> void:
	var probabilities = [thrower_prob, cannon_prob, kid_prob, maus_prob]
	var sum = thrower_prob + cannon_prob + kid_prob + maus_prob
	probabilities.append(4.0 - sum)
	
	if current_enemy_quantity < max_enemy_quantity:
		
		var value = RNG.randf() * 4.0
		var sampled = _sample(value, probabilities)
		
		match sampled:
			
			0:
				var thrower = THROWER_ENEMY.instantiate() #SPAWNEA UN MALARDO
				add_child(thrower)
				
				var offset_x = 30
				var offset_y = RNG.randi_range(-10,10)
				var offset_z = RNG.randi_range(-10,10)
				#ternario para ver si aparece a la izquierda o a la derecha
				thrower.position = Vector3(player.position.x + offset_x, player.position.y + offset_y,player.position.z + offset_z) if RNG.randi_range(0,1) else Vector3(player.position.x - offset_x, player.position.y + offset_y,player.position.z + offset_z)
				enemy_queue.append(thrower)
				current_enemy_quantity += 1
				print("Lanzador spawneado")
			
			1:
				cannon.on_sample_trigger()
				print("Cannon step")
			
			2:
				if nino == null:
					nino = NINO_ENEMY.instantiate()
					add_child(nino)
					nino.position = Vector3(0, 24.8, 30.0)
					print("Niño spawneado")
				else:
					nino.on_sample_trigger()
					pass
				
			3:
				if maus == null:
					maus = RAT_ENEMY.instantiate()
					add_child(maus)
					maus.position = Vector3(0, 24.8, -30.0)
					print("Raton spawneado")
				else:
					maus.on_sample_trigger()
					pass
				
func _on_enemy_dead():
	current_enemy_quantity -= 1

func _on_finish_reached():
	print("El jugador gana")
