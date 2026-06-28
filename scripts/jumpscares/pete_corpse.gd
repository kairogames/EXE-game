extends Jumpscare

var pete: Node3D
var player: Player

func _ready() -> void:
	pete = GameManager.jumpscare_pete
	player = GameManager.player

func conditions() -> bool:
	if not pete == null and pete.visible:
		if player.main_camera.is_position_in_frustum(pete.global_position):
			return true
	return false


func jumpscare() -> void:
	AudioManager.play_audio_one_shot("jumpscare l", Vector3.ZERO, 15)
	await get_tree().create_timer(0.4).timeout
	pete.visible = false
	await get_tree().create_timer(1).timeout
	GameManager.request_objective_completed.emit("seek the underwater house")
