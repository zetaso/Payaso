extends Control

#Existe, DEFINITIVAMENTE, una mejor forma de hacer esto.
#Intente usar AnimatedTextures, pero encontre su implementacion de animaciones super mala
#Asi que lo hice con AnimatedSprite2D, el cual tristemente es ignorado por el orden de Hbox

@onready var heart = preload("res://scenes/UI/heart_texture_rect.tscn")
@onready var hbox = $HBoxContainer
@export var heartOffset = 73
@onready var gameover = $Panel

var heartArray: Array = []

func _ready():
	GlobalSignals.health_change.connect(_on_health_changed)
	GlobalSignals.game_over.connect(_on_gameover)
	pass	

func generate_hearts(quantity: int):
	for i in range(quantity):
		var instance = heart.instantiate()
		hbox.add_child(instance)
		heartArray.append(instance)

func _on_health_changed(current: int):
	for i in range(len(heartArray)):
		heartArray[i].highlight(i < current)

func _on_gameover():
	gameover.visible = true
