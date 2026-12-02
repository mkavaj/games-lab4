extends Node3D

func _on_mallow_found(body: Node3D) -> void:
	if body != $Player:
		return

	$HUD/TitlePlate/Objective.text = "Mallow found!"
