extends Control

@onready var main = $main
@onready var level_select = $level_select
@onready var custom_level = $custom_level

@onready var paiaso_label: RichTextLabel = $custom_level/HBoxContainer/PanelContainer/VBoxContainer/HBoxContainer/paiaso_level
@onready var cannon_label: RichTextLabel = $custom_level/HBoxContainer/PanelContainer2/VBoxContainer/HBoxContainer/cannon_level
@onready var nino_label: RichTextLabel = $custom_level/HBoxContainer/PanelContainer3/VBoxContainer/HBoxContainer/nino_level
@onready var maus_label: RichTextLabel = $custom_level/HBoxContainer/PanelContainer4/VBoxContainer/HBoxContainer/maus_level

var cannon_level = 0.0
var paiaso_level = 0.0
var nino_level = 0.0
var maus_level = 0.0

func _ready() -> void:
	pass

#------------Main Menu------------

func _on_play_pressed() -> void:
	main.visible = false
	level_select.visible = true

func _on_exit_pressed() -> void:
	#cerrar el juego
	get_tree().quit()

#------------Level Select------------


func _on_atrasLevel_pressed() -> void:
	main.visible = true
	level_select.visible = false
	
func _on_custom_pressed() -> void:
	level_select.visible = false
	custom_level.visible = true


func _on_level_1_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.3
	GlobalSignals.cannonLVL = 0
	GlobalSignals.ninoLVL = 0
	GlobalSignals.mausLVL = false
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _on_level_2_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.4
	GlobalSignals.cannonLVL = 0
	GlobalSignals.ninoLVL = 0.1
	GlobalSignals.mausLVL = false
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _on_level_3_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.4
	GlobalSignals.cannonLVL = 0.1
	GlobalSignals.ninoLVL = 0
	GlobalSignals.mausLVL = true
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")
	
func _on_level_4_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.4
	GlobalSignals.cannonLVL = 0.2
	GlobalSignals.ninoLVL = 0.2
	GlobalSignals.mausLVL = true
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _on_level_5_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.8
	GlobalSignals.cannonLVL = 0.4
	GlobalSignals.ninoLVL = 0.3
	GlobalSignals.mausLVL = true
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

#------------Custom Level------------

func _on_atrasCustom_pressed() -> void:
	level_select.visible = true
	custom_level.visible = false

func _on_paiaso_down_pressed() -> void:
	paiaso_level = clampf(paiaso_level - 0.1,-0.1,1)
	paiaso_label.text = str(int(round(paiaso_level*10)))
	
func _on_paiaso_up_pressed() -> void:
	paiaso_level = clampf(paiaso_level + 0.1,-0.1,1)
	paiaso_label.text = str(int(round(paiaso_level*10)))

func _on_cannon_down_pressed() -> void:
	cannon_level = clampf(cannon_level - 0.1,-0.1,1)
	cannon_label.text = str(int(round(cannon_level*10)))
	
func _on_cannon_up_pressed() -> void:
	cannon_level = clampf(cannon_level + 0.1,-0.1,1)
	cannon_label.text = str(int(round(cannon_level*10)))

func _on_nino_down_pressed() -> void:
	nino_level = clampf(nino_level - 0.1,-0.1,1)
	nino_label.text = str(int(round(nino_level*10)))

func _on_nino_up_pressed() -> void:
	nino_level = clampf(nino_level + 0.1,-0.1,1)
	nino_label.text = str(int(round(nino_level*10)))

func _on_maus_down_pressed() -> void:
	maus_level = clampf(maus_level - 0.1,-0.1,1)
	maus_label.text = str(int(round(maus_level*10)))

func _on_maus_up_pressed() -> void:
	maus_level = clampf(maus_level + 0.1,-0.1,1)
	maus_label.text = str(int(round(maus_level*10)))

func _on_jugar_pressed() -> void:
	GlobalSignals.paiasoLVL = paiaso_level 
	GlobalSignals.cannonLVL = cannon_level 
	GlobalSignals.ninoLVL = nino_level 
	GlobalSignals.mausLVL = maus_level
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")
