class_name Attack_state extends State
var attacking : bool = false
@onready var run: Run_State = $"../run"
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var idle: Idle_State = $"../idle"
@export var attack_sound :AudioStream
@onready var audio: AudioStreamPlayer2D = $"../../audio/AudioStreamPlayer2D"
@export_range(1.0,20.0,0.5) var decelerate_speed : float = 0.9
var combo : bool = false
@onready var hurtbox: Hurtbox = $"../../interactions/Hurtbox"

func Enter() -> void:
	animation_player.speed_scale = 2.0
	player.UpdateAnimation("attack")
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9 , 1.1 )
	audio.play()
	animation_player.animation_finished.connect(EndAttack)
	attacking = true
	await get_tree().create_timer(0.09).timeout
	hurtbox.monitoring = true
	pass
func Exit()-> void:
	animation_player.speed_scale =1.0
	animation_player.animation_finished.disconnect(EndAttack)
	attacking = false
	hurtbox.monitoring = false
	pass
func init() -> void:
	pass
func Process(_delta : float) -> State:
	player.velocity -= player.velocity * decelerate_speed * _delta 
	if attacking == false:
		if player.direction == Vector2.ZERO:
			return idle
		else:
			return run
	return null

func Physics(_delta : float) -> State:
	
	return null

func HandleInput(_event : InputEvent) ->State:
	return null

func EndAttack(_newAnimName: String) -> void:
	attacking = false	
	
	
