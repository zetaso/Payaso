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
