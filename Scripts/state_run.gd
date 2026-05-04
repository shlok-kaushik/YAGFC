class_name Run_State extends State
@export var move_speed: float = 50
@onready var idle: Idle_State = $"../idle"
@onready var attack: Attack_state = $"../attack"
@export var run_sound : AudioStream
@onready var audio: AudioStreamPlayer2D = $"../../audio/AudioStreamPlayer2D"
var step_timer := 0.0
var step_interval := 0.4

func _ready() -> void:
	pass 
func init() -> void:
	pass
func Enter() -> void:
	player.UpdateAnimation("run")
	pass
func Exit()-> void:
	
	pass

func Process(_delta : float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	player.velocity = player.direction * move_speed
	if player.SetDirection():
		player.UpdateAnimation("run")
	if player.velocity.length() > 0:
		step_timer -= _delta
		if step_timer <= 0:
			play_step()
			step_timer = step_interval
	else:
		step_timer = 0
	return null

func Physics(_delta : float) -> State:
	
	return null

func HandleInput(_event : InputEvent) ->State:
	if _event.is_action_pressed("attack"):
		return attack
	return null
func play_step():
	audio.stream = run_sound
	audio.pitch_scale = randf_range(0.9, 1.1)
	audio.play()
