extends Control

@onready var main = $main
@onready var level_select = $level_select
@onready var custom_level = $custom_level

@onready var paiaso_label = $custom_level/paiaso_level
@onready var nino_label = $custom_level/nino_level


var paiaso_level = 0.0
var nino_level = 0.0
var maus = false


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
	GlobalSignals.ninoLVL = 0
	GlobalSignals.mausLVL = false
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _on_level_2_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.4
	GlobalSignals.ninoLVL = 0.1
	GlobalSignals.mausLVL = false
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _on_level_3_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.4
	GlobalSignals.ninoLVL = 0
	GlobalSignals.mausLVL = true
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")
	
func _on_level_4_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.4
	GlobalSignals.ninoLVL = 0.2
	GlobalSignals.mausLVL = true
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _on_level_5_pressed() -> void:
	GlobalSignals.paiasoLVL = 0.8
	GlobalSignals.ninoLVL = 0.5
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
	


func _on_nino_down_pressed() -> void:
	nino_level = clampf(nino_level - 0.1,-0.1,1)
	nino_label.text = str(int(round(nino_level*10)))


func _on_nino_up_pressed() -> void:
	nino_level = clampf(nino_level + 0.1,-0.1,1)
	nino_label.text = str(int(round(nino_level*10)))


func _on_check_button_toggled(toggled_on: bool) -> void:
	maus = toggled_on


func _on_jugar_pressed() -> void:
	GlobalSignals.paiasoLVL = paiaso_level 
	GlobalSignals.ninoLVL = nino_level 
	GlobalSignals.mausLVL = maus 
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")
