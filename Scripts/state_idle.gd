class_name Idle_State extends State
@onready var run: Run_State = $"../run"
@onready var attack: Attack_state = $"../attack"

func Enter() -> void:
	player.UpdateAnimation("idle")
	pass
func Exit()-> void:
	
	pass
func init() -> void:
	pass
func Process(_delta : float) -> State:
	if player.direction != Vector2.ZERO:
		return run
	player.velocity = Vector2.ZERO
	return null

func Physics(_delta : float) -> State:
	
	return null

func HandleInput(_event : InputEvent) ->State:
	if _event.is_action_pressed("attack"):
		return attack
	return null
