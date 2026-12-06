class_name BasePlayerState
extends RefCounted

## Called when we first enter the current state.
func enter(_player: Player) -> void:
	pass
	
## Called when we exit the current state.
func exit(_player: Player) -> void:
	pass

## Called prior to `update`, Allows for state changes.
func pre_update(_player: Player) -> void:
	pass

## Called every physics frame we are in the current state.
func update(_delta: float, _player: Player) -> void:
	pass
