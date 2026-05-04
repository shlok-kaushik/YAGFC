class_name Key extends Area2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

signal pickeup()
func _ready() -> void:
	animation_player.play("float")
	pass # Replace with function body.
func _process(delta: float) -> void:
	
	pass
