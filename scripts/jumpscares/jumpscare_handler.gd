extends Node

@onready var update_timer: Timer = $UpdateTimer
@onready var list: Node = $List

func _update() -> void:
	for i in list.get_children():
		var jumpscare = i
		if jumpscare.has_method("conditions") and jumpscare.conditions():
			jumpscare.jumpscare()
