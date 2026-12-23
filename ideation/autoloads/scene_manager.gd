extends Node

var current_interactable: Interactable

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_cue(cue_name: String) -> void:
	if current_interactable:
		current_interactable.starting_cue = cue_name
