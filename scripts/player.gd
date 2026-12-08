extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0

var is_dead := false
# Feet height before the last falling step. A floor hit can clear velocity before
# the slime receives its overlap signal.
var fall_step_start_y := INF

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound
@onready var hurt_sound: AudioStreamPlayer2D = $HurtSound


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_dead:
		move_and_slide()
		return

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()

	var direction := Input.get_axis("move_left", "move_right")

	# Face the way we're moving.
	if direction > 0:
		sprite.flip_h = false
	elif direction < 0:
		sprite.flip_h = true

	if not is_on_floor():
		sprite.play("jump")
	elif direction == 0:
		sprite.play("idle")
	else:
		sprite.play("run")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	fall_step_start_y = global_position.y if not is_on_floor() and velocity.y > 0 else INF
	move_and_slide()


func die() -> void:
	is_dead = true
	velocity = Vector2(0, JUMP_VELOCITY * 0.5)
	sprite.play("death")
	hurt_sound.play()
	# Called from a physics signal, so collision changes must be deferred.
	$CollisionShape2D.set_deferred("disabled", true)


func bounce() -> void:
	fall_step_start_y = INF
	velocity.y = JUMP_VELOCITY * 0.7
	jump_sound.play()
