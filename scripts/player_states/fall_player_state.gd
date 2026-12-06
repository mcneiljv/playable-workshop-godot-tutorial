class_name FallPlayerState
extends BasePlayerState


func enter(player: Player) -> void:
	player.animation_tree.set("parameters/movement/transition_request", "fall")
	

func pre_update(player: Player) -> void:
	if player.is_on_floor():
		player.change_state_to(PlayerStates.IDLE)


func update(delta: float, player: Player) -> void:
	var direction := player.get_move_input()
	# Add the gravity.
	player.velocity += player.get_gravity() * delta
	player.update_velocity(	direction, player.base_speed * 0.25)
	player.move_and_slide()
	player.turn_to(direction)
