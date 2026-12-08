extends Area2D

# Only scans collision layer 2 (the player), so the tilemap never triggers it.

## If true, landing on this from above defeats the parent (it must have a die() method).
@export var stompable := false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_dead:
		return
	if stompable and body.fall_step_start_y < global_position.y:
		body.bounce()
		get_parent().die()
		return
	body.die()
	Engine.time_scale = 0.5
	await get_tree().create_timer(0.6).timeout
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
