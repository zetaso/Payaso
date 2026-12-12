extends Node

signal enemy_dead
signal health_change(current_life)
signal resolved_failed(damage)
signal resolved_pai
signal resolved_bullet
signal resolved_rat
signal resolved_obstacle
signal obstacle_appeared
signal finish_reached
signal game_over

var RNG = RandomNumberGenerator.new()
var current_level = 0
var fixed_ai = [
	[0.3,0,0,0],
	[0.4,0.4,0,0],
	[0.4,0.4,0.3,0],
	[0.4,0.4,0.4,0.4],
	[0.8,0.8,0.8,0.8]
]

var paiasoLVL: float = 0.0
var cannonLVL: float = 0.0
var ninoLVL: float = 0.0
var mausLVL: float = 0.0

func _play_level(index: int):
	paiasoLVL = fixed_ai[index][0]
	cannonLVL = fixed_ai[index][1]
	ninoLVL = fixed_ai[index][2]
	mausLVL = fixed_ai[index][3]
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")

func _play_custom_level(paiasolvl,cannonlvl,ninolvl,mauslvl):
	paiasoLVL = paiasolvl
	cannonLVL = cannonlvl
	ninoLVL = ninolvl
	mausLVL = mauslvl
	get_tree().change_scene_to_file("res://scenes/root_scene.tscn")
