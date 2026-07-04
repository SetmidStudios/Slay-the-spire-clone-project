extends effects
class_name damage_effects

@export var damage_amount: int

func execute(source, target):
	target.take_damage(damage_amount)
