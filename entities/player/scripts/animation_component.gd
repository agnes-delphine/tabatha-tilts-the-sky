extends Node
class_name AnimationComponent

@onready var model: PlayerModel = %Model

var anim : AnimationPlayer

func _ready() -> void:
	if is_instance_valid(model.animation_player):
		anim = model.animation_player
	else:
		Log.err("Could not locate animation handler for player model!")

func play(animation_name: String) -> void:
	if !anim.has_animation(animation_name):
		Log.err("\"%s\" animation does not exist!" % animation_name)
		return
	
	anim.play(animation_name)

func stop() -> void:
	anim.stop()
