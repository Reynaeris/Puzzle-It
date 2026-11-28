extends Node

const puzzle_piece: PackedScene = preload("res://puzzle_piece.tscn")
@onready var emet_resource: Image = Image.load_from_file("res://MTG-Emet-Selch-Unsundered-FIN.png")
@onready var emet_texture: Texture2D = ImageTexture.create_from_image(emet_resource)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#var new_object = Polygon2D.new()
	#new_object.polygon = PackedVector2Array([Vector2(0, 0), Vector2(400, 0), Vector2(400, 400), Vector2(0, 400)])
	#new_object.texture = emet_texture
	#new_object.texture_offset = Vector2(500, 200)
	#new_object.position = Vector2(300, 300)
	#add_child(new_object)
	chop_picture(16, 8, emet_texture)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func chop_picture(x_segments: int, y_segments: int, image: Texture2D) -> void:
	var x_length = image.get_width() / x_segments
	var y_length = image.get_height() / y_segments
	for i in x_segments:
		for j in y_segments:
			var new_piece = puzzle_piece.instantiate() as PuzzlePiece
			var points = PackedVector2Array([Vector2(0, 0), Vector2(x_length, 0), Vector2(x_length, y_length), Vector2(0, y_length)])
			#points.append(Vector2(i * x_length, j * y_length))
			#points.append(Vector2(i * x_length + x_length, j * y_length))
			#points.append(Vector2(i * x_length + x_length, j * y_length + y_length))
			#points.append(Vector2(i * x_length, j * y_length + y_length))
			new_piece.initialize(i * x_length, j * y_length, image, points)
			add_child(new_piece)
			print(new_piece.polygon)
			
			
		
