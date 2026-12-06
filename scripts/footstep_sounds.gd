extends AudioStreamPlayer3D

@onready var player: CharacterBody3D = get_parent()

func play_footsteps() -> void:
	if not player.is_on_floor():
		return
	for i in player.get_slide_collision_count():
		var collision := player.get_slide_collision(i)
		if collision.get_normal() == player.get_floor_normal():
			var collider := collision.get_collider()
			if collider is WorldMaterial:
				# Even though we have the check above, due to GDScript weirdness,
				# we still need to cast here so it's sure it's the thing
				var info := collider as WorldMaterial
				stream = info.footstep_sounds
				break
	play()
