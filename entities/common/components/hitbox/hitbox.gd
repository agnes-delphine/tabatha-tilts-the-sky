extends Area3D
class_name Hitbox

@onready var collider: CollisionShape3D = $CollisionShape3D

@export var attacker : AttackerComponent
@export var base_damage_instance : DamageInstance
var damage_instance : DamageInstance

@warning_ignore("unused_signal")
signal hitbox_triggered

func set_collider_state(state: bool) -> void:
	set_deferred("monitorable", state)
	set_deferred("monitoring", state)
	
func _ready() -> void:
	if not is_instance_valid(base_damage_instance):
		return
	
	damage_instance = DamageInstance.new(
		base_damage_instance.health_damage, 
		base_damage_instance.poise_damage,
		base_damage_instance.damage_type,
		base_damage_instance.avoidance_type)
