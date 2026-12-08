extends Node

var score := 0

@onready var score_label: Label = %ScoreLabel
@onready var end_label: Label = %EndLabel
@onready var music: AudioStreamPlayer = $Music
@onready var total: int = get_tree().get_nodes_in_group("coins").size()


func _ready() -> void:
	music.finished.connect(music.play)  # loop the track
	_update_labels()


func add_point() -> void:
	score += 1
	_update_labels()


func _update_labels() -> void:
	if score >= total:
		score_label.text = "You got all %d coins! You win!" % total
	else:
		score_label.text = "Coins: %d / %d" % [score, total]
	end_label.text = "Great job!\nYou collected %d of %d coins." % [score, total]
