extends Node3D

@onready var timer = $Timer
@onready var animatedsprite = $AnimatedSprite3D
@export var idle_to_smile: int 
@export var smile_to_scissor: int 
@export var scissor_to_funi: int 
@export var funi_to_kill: int 

enum states {Idle, Smile, Smile_scissor,doing_funi,did_funi}
var currentState: states = states.Idle
var RNG = GlobalSignals.RNG

var canScold: bool = false
var isMouseInside: bool = false

func _ready() -> void:
	idle_to_smile = RNG.randi_range(5,10)
	smile_to_scissor = RNG.randi_range(3,10)
	scissor_to_funi = RNG.randi_range(3,4)
	funi_to_kill = 2
	currentState = states.Idle
	timer.start(idle_to_smile)
	animatedsprite.play("Idle")
	
func _process(_delta: float) -> void:

	
	if Input.is_action_just_pressed("dispel_attack") && canScold && isMouseInside:
		#Scold nino
		timer.stop()
		canScold = false
		animatedsprite.play("Nevermind")
		await animatedsprite.animation_finished
		
		#Nino gets reset to idle state
		currentState = states.Idle
		animatedsprite.play("Idle")
		timer.start(idle_to_smile)

func _on_timer_timeout() -> void:	
	match currentState:
		states.Idle:
			currentState = states.Smile
			animatedsprite.play("Smile")
			timer.start(smile_to_scissor)
		states.Smile:
			currentState = states.Smile_scissor
			animatedsprite.play("Smile_scissor")
			timer.start(scissor_to_funi)
			canScold = true #On this point onwards, you can scold nino
			
		states.Smile_scissor:
			currentState = states.doing_funi
			animatedsprite.play("about_to_do_a_funi")
			timer.start(funi_to_kill)
			
		states.doing_funi: #si nino llega a este punto, ya es game over
			currentState = states.did_funi
			animatedsprite.play("did_the_funi")
			timer.start(0.1)
			
		states.did_funi:
			print("Nino: JUGADOR TROLIADO, GAME OVER")
			timer.stop()
			GlobalSignals.game_over.emit()
			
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
