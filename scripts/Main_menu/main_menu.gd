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

#------------Custom Level------------

func _on_atrasCustom_pressed() -> void:
	level_select.visible = true
	custom_level.visible = false
	pass # Replace with function body.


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
