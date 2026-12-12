extends Control

@onready var texture_rect: TextureRect = $TextureRect

func reset() -> void:
	(texture_rect.texture as AnimatedTexture).current_frame = 0
	pass

func destroy() -> void:
	self.queue_free()
