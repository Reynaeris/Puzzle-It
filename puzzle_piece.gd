class_name PuzzlePiece
extends Polygon2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var parent_size: Vector2 = get_viewport_rect().size
	self.global_position = Vector2(randf_range(0, parent_size.x - 200), randf_range(0, parent_size.y - 200))
	
	
func initialize(x: float, y: float, display_texture: Texture2D, points: PackedVector2Array) -> void:
	self.polygon = points
	self.texture = display_texture
	self.texture_offset = Vector2(x, y)
