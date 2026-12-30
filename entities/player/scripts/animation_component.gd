extends Node
class_name AnimationComponent

@onready var player: Player = $"../.."
@onready var model: PlayerModel = %Model

@onready var animation_tree: AnimationTree = %AnimationTree
@onready var state_machine : AnimationNodeStateMachinePlayback = animation_tree["parameters/playback"]
@onready var movement: MovementComponent = %MovementComponent

var anim : AnimationPlayer

var max_speed := 20.0
@export var blend_rate := 10.0

var _blend := 0.0

func _ready() -> void:
	if is_instance_valid(model.animation_player):
		anim = model.animation_player
	else:
		Log.err("Could not locate animation handler for player model!")
		return
	
	max_speed = movement.base_speed
	animation_tree.anim_player = anim.get_path()

func update_walking_anim(delta: float) -> void:
	var speed := Vector2(player.velocity.x, player.velocity.z).length()
	var target := clampf(speed / max_speed, 0.0, 1.0)
	_blend = lerpf(_blend, target, 1.0 - exp(-blend_rate * delta))
	animation_tree.set("parameters/moving/blend_position", _blend)
	
#region Helpers
func play(animation_name: String, reset: bool) -> void:
	if state_machine.get_current_node() == animation_name:
		return
	state_machine.travel(animation_name, reset)

func stop() -> void:
	animation_tree.active = false
#endregion
