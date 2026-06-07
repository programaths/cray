extends Node


func _process(delta: float) -> void:
	if get_tree().get_node_count_in_group("block")==0:
		get_tree().change_scene_to_file("res://invader/cryvader.tscn")
