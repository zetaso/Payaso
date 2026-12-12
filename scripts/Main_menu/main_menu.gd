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
	GlobalSignals.current_level = 0
	GlobalSignals._play_level(0)
	

func _on_level_2_pressed() -> void:
	GlobalSignals.current_level = 1
	GlobalSignals._play_level(1)
	

func _on_level_3_pressed() -> void:
	GlobalSignals.current_level = 2
	GlobalSignals._play_level(2)
	
	
func _on_level_4_pressed() -> void:
	GlobalSignals.current_level = 3
	GlobalSignals._play_level(3)
	

func _on_level_5_pressed() -> void:
	GlobalSignals.current_level = 4
	GlobalSignals._play_level(4)

#------------Custom Level------------

func _on_atrasCustom_pressed() -> void:
	level_select.visible = true
	custom_level.visible = false

func _on_paiaso_down_pressed() -> void:
	paiaso_level = clampf(paiaso_level - 0.1,0,1)
	paiaso_label.text = str(int(round(paiaso_level*10)))
	
func _on_paiaso_up_pressed() -> void:
	paiaso_level = clampf(paiaso_level + 0.1,0,1)
	paiaso_label.text = str(int(round(paiaso_level*10)))

func _on_cannon_down_pressed() -> void:
	cannon_level = clampf(cannon_level - 0.1,0,1)
	cannon_label.text = str(int(round(cannon_level*10)))
	
func _on_cannon_up_pressed() -> void:
	cannon_level = clampf(cannon_level + 0.1,0,1)
	cannon_label.text = str(int(round(cannon_level*10)))

func _on_nino_down_pressed() -> void:
	nino_level = clampf(nino_level - 0.1,0,1)
	nino_label.text = str(int(round(nino_level*10)))

func _on_nino_up_pressed() -> void:
	nino_level = clampf(nino_level + 0.1,0,1)
	nino_label.text = str(int(round(nino_level*10)))

func _on_maus_down_pressed() -> void:
	maus_level = clampf(maus_level - 0.1,0,1)
	maus_label.text = str(int(round(maus_level*10)))

func _on_maus_up_pressed() -> void:
	maus_level = clampf(maus_level + 0.1,0,1)
	maus_label.text = str(int(round(maus_level*10)))

func _on_jugar_pressed() -> void:
	GlobalSignals._play_custom_level(paiaso_level,cannon_level,nino_level,maus_level)
