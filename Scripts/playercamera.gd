class_name PlayerCamera extends Camera2D



func _ready() -> void:
	Globalmanager.TilemapBoundsChanged.connect(updatelimits)
	updatelimits(Globalmanager.current_tilemaps_bounds)
	pass # Replace with function body.


func updatelimits(bounds:Array[Vector2])->void:
	if bounds == []:
		return
	limit_left = int(bounds[0].x)
	limit_right = int(bounds[1].x)
	limit_top= int(bounds[0].y)
	limit_bottom = int(bounds[1].y)
	pass
