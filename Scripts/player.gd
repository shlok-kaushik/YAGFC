class_name Player extends CharacterBody2D
var camera_zoom_speed : Vector2 = Vector2(0.01,0.01)
var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO
var hp : int = 6
var max_hp : int = 6
var invulnurable :bool = false
signal player_death()
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine: PlayerStateMachine = $statemachine
@onready var camera_2d: PlayerCamera = $Camera2D
@onready var hitbox: Hitbox = $interactions/Hitbox
@onready var effect: AnimationPlayer = $effect
signal player_damaged(hurtbox: Hurtbox)
signal direction_changed(new_direction: Vector2)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerManager.player = self
	state_machine.Initialize(self)
	hitbox.Damaged.connect(_take_damage)
	update_hp(99)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	direction = Vector2(
		Input.get_axis("left" , "right"), Input.get_axis("up" , "down")
		)
	direction = direction.normalized()
	if Input.is_action_pressed("zoomin"):
		camera_2d.zoom += camera_zoom_speed
	elif Input.is_action_pressed("zoomout"):
		camera_2d.zoom -= camera_zoom_speed
	pass

func _physics_process(_delta: float) -> void:
	move_and_slide()

func SetDirection() -> bool:
	var new_direction : Vector2 = cardinal_direction
	if direction == Vector2.ZERO:
		return false
	if direction.y == 0:
		new_direction = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif direction.x == 0:
		new_direction = Vector2.UP if direction.y <0 else Vector2.DOWN
	if new_direction == cardinal_direction:
		return false
	cardinal_direction = new_direction
	direction_changed.emit(new_direction)
	return true
	
func UpdateAnimation(state: String) -> void:
	if state == "attack":
		animation_player.play(state + "_" + Direction()+"1")
	elif state == "attack2":
		animation_player.play(state + "_" + Direction()+"2")
	else:
		animation_player.play(state + "_" + Direction())
	pass
func Direction() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif  cardinal_direction == Vector2.LEFT:
		return "left"
	elif cardinal_direction == Vector2.RIGHT:
		return "right"
	else:
		return "up"
	
func _take_damage(hurtbox:Hurtbox)->void:
	if invulnurable == true:
		return
	print("hit")
	update_hp(-hurtbox.damage)
	if hp>0:
		player_damaged.emit(hurtbox)
	else:
		player_damaged.emit(hurtbox)
		player_death.emit()
	pass
func update_hp(delta:int)->void:
	hp = clampi(hp+delta,0,max_hp)
	PlayerHud.update_hp(hp,max_hp)
	pass
	
func make_invulurable(_duration):
	invulnurable = true
	hitbox.monitoring = false
	await get_tree().create_timer(_duration).timeout
	invulnurable = false
	hitbox.monitoring = true
	pass
