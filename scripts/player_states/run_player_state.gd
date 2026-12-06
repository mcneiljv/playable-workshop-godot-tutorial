class_name RunPlayerState
extends BasePlayerState


func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "run")
	
func pre_update(player: Player) -> void:
	var curr_speed := player.get_current_speed()
	
	if curr_speed == 0:
		player.change_state_to(PlayerStates.IDLE)
	elif curr_speed < player.run_threshold:
		player.change_state_to(PlayerStates.WALK)

func update(_delta: float, player: Player) -> void:
	var direction := player.get_move_input()
	var lean := direction.dot(player.global_basis.x)
	
	player.move_and_slide()
	player.turn_to(direction)
	player.update_velocity(direction)
	player.last_lean = lerpf(player.last_lean, lean, 0.3)
	player.animation_tree.set("parameters/run_lean/add_amount", player.last_lean)
