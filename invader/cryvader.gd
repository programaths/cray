extends Node

var decent=false
var direction=1
const BULLET = preload("uid://cd7v234cxr4ou")

func _on_timer_timeout() -> void:
	var enemies := get_tree().get_nodes_in_group("enemy")
	var rightmost=enemies.get(0)
	var leftmost=enemies.get(0)
	var xmax=rightmost.position.x
	var xmin=leftmost.position.x
	for e in enemies:
		if e.position.x>xmax:
			xmax=e.position.x
			rightmost=e
		if e.position.x<xmin:
			xmin=e.position.x
			leftmost=e
	if direction==1:
		if rightmost.position.x+96>1088:
			decent=true
			direction=-1
	if direction==-1:
		if leftmost.position.x-96<0:
			decent=true
			direction=1
	if decent:
		for e in enemies:
			e.position.y+=96
		decent=false
	else:
		for e in enemies:
			e.position.x+=96*direction

func _process(_delta: float) -> void:
	if get_tree().get_node_count_in_group("enemy")==0:
		get_tree().change_scene_to_file("res://cry/cry.tscn")

func _on_vessel_shoot(from: Variant) -> void:
	var b=BULLET.instantiate()
	add_child(b)
	b.global_position=from
