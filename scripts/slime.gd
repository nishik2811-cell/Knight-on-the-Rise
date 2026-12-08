extends Node2D

@export var speed := 40.0

var direction := -1

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var rays: Node2D = $Rays
@onready var wall_ray: RayCast2D = $Rays/WallRay
@onready var floor_ray: RayCast2D = $Rays/FloorRay


func _physics_process(delta: float) -> void:
	# Turn around at walls and ledges. Rays point right; flip them with the slime.
	# Force fresh results so a turn is seen right away and never undone next frame.
	wall_ray.force_raycast_update()
	floor_ray.force_raycast_update()
	if wall_ray.is_colliding() or not floor_ray.is_colliding():
		direction = -direction
	rays.scale.x = direction
	sprite.flip_h = direction > 0  # sprite sheet faces left
	position.x += direction * speed * delta


func die() -> void:
	set_physics_process(false)
	$Killzone.set_deferred("monitoring", false)
	sprite.play("hurt")
	$StompSound.play()
	await $StompSound.finished
	queue_free()
