class_name globalmanager extends Node

var current_tilemaps_bounds: Array[Vector2]
signal TilemapBoundsChanged(bounds)

func changeTilemapsBound(bounds: Array[Vector2]) -> void:
	current_tilemaps_bounds = bounds
	TilemapBoundsChanged.emit(bounds)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
