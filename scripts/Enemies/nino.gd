extends Node3D

@onready var timer = $Timer
@onready var animated_sprite = $AnimatedSprite3D
@onready var laugh = $AudioStreamPlayer3D

@export var idle_to_smile: int 
@export var smile_to_scissor: int 
@export var scissor_to_funi: int 
@export var funi_to_kill: int 

enum states {idle, smile, smile_scissor, doing_funi, did_funi}
var current_state: states = states.idle
var RNG = GlobalSignals.RNG

var can_scold: bool = false
var isMouseInside: bool = false

func _ready() -> void:
	idle_to_smile = RNG.randi_range(5,10)
	smile_to_scissor = RNG.randi_range(3,10)
	scissor_to_funi = RNG.randi_range(3,4)
	funi_to_kill = 2
	current_state = states.idle
	timer.start(idle_to_smile)
	animated_sprite.play("Idle")
	laugh.play()
	
func _process(_delta: float) -> void:

	
	if Input.is_action_just_pressed("dispel_attack") && can_scold && isMouseInside:
		#Scold nino
		timer.stop()
		can_scold = false
		animated_sprite.play("Nevermind")
		await animated_sprite.animation_finished
		
		#Nino gets reset to idle state
		current_state = states.idle
		animated_sprite.play("Idle")
		timer.start(idle_to_smile)

func _on_timer_timeout() -> void:
	match current_state:
		states.doing_funi: #si nino llega a este punto, ya es game over
			current_state = states.did_funi
			animated_sprite.play("did_the_funi")
			timer.start(0.1)
			
		states.did_funi:
			print("Nino: JUGADOR TROLIADO, GAME OVER")
			timer.stop()
			GlobalSignals.game_over.emit()
			
		_:
			print("something unexpected happen with nino's state machine")
			
func on_sample_trigger():
	match current_state:
		states.idle:
			current_state = states.smile
			animated_sprite.play("Smile")
			timer.start(smile_to_scissor)
		states.smile:
			current_state = states.smile_scissor
			animated_sprite.play("Smile_scissor")
			timer.start(scissor_to_funi)
			can_scold = true #On this point onwards, you can scold nino
			
		states.smile_scissor:
			current_state = states.doing_funi
			animated_sprite.play("about_to_do_a_funi")
			timer.start(funi_to_kill)
			
		_:
			print("something unexpected happen with nino's state machine")

#replace with area3d signal
#func ninoscolded():
	#await animation_player.animation_finished

func _on_area_3d_mouse_entered() -> void:
	isMouseInside = true
	pass # Replace with function body.

func _on_area_3d_mouse_exited() -> void:
	isMouseInside = false
	pass # Replace with function body.
