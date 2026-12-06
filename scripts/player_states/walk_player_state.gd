class_name WalkPlayerState
extends BasePlayerState


func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "walk")
	

func pre_update(player: Player) -> void:
	var curr_speed := player.get_current_speed()
	
	if curr_speed == 0:
		player.change_state_to(PlayerStates.IDLE)
	elif curr_speed > player.run_threshold:
		player.change_state_to(PlayerStates.RUN)


func update(_delta: float, player: Player) -> void:
	var direction := player.get_move_input()
	var walk_speed := lerpf(0.5, 1.75, player.get_current_speed() / player.run_threshold)
	
	player.move_and_slide()
	player.turn_to(direction)
	player.update_velocity(direction)
	player.animation_tree.set("parameters/walk_speed/scale", walk_speed)
