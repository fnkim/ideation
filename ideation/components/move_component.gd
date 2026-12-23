extends Node2D
class_name MoveComponent

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func move(body: CharacterBody2D, direction: String, is_running: bool):
	var speed: float = 70 if is_running else 50
	match direction:
		"left":
			body.velocity = Vector2(-speed, 0)
		"right":
			body.velocity = Vector2(speed, 0)
		"up":
			body.velocity = Vector2(0, -speed)
		"down":
			body.velocity = Vector2(0, speed)

	body.move_and_slide()

func stop(body: CharacterBody2D):
	body.velocity = Vector2(0,0)
	body.move_and_slide()
