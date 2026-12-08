extends Area2D

@onready var game_manager = %GameManager
@onready var pickup_sound: AudioStreamPlayer2D = $PickupSound


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(_body: Node2D) -> void:
	set_deferred("monitoring", false)
	hide()
	game_manager.add_point()
	pickup_sound.play()
	await pickup_sound.finished
	queue_free()
