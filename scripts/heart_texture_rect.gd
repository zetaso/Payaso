extends Control

@onready var heart_texture_rect: TextureRect = $HeartTextureRect
@onready var heart_texture_rect_2: TextureRect = $HeartTextureRect2

func highlight(value: bool) -> void:
	heart_texture_rect.visible = value
	heart_texture_rect_2.visible = not value
	pass
