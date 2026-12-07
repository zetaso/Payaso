extends Control

#Existe, DEFINITIVAMENTE, una mejor forma de hacer esto.
#Intente usar AnimatedTextures, pero encontre su implementacion de animaciones super mala
#Asi que lo hice con AnimatedSprite2D, el cual tristemente es ignorado por el orden de Hbox

@onready var heart = preload("res://scenes/UI/heart.tscn")
@onready var hbox = $HBoxContainer
@export var heartOffset = 73
@onready var gameover = $Panel

var heartArray = []

func _ready():
	GlobalSignals.health_change.connect(_on_health_changed)
	GlobalSignals.game_over.connect(_on_gameover)
	pass	

func generate_hearts(quantity: int):
	var off = 35
	for i in range(0,quantity):
		var instance = heart.instantiate()
		hbox.add_child(instance)
		#Cualquier nodo que no sea de control es ignorado por el Hbox, tristemente.
		instance.position = Vector2(off+heartOffset*i,31) 
		heartArray.append(instance)

func _on_health_changed(current:int):
	heartArray[current].play("empty")

func _on_gameover():
	gameover.visible = true
