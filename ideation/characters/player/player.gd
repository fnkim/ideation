extends CharacterBody2D

@export var move_speed: float = 250.0
@export var mover: MoveComponent


@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

@onready var interactor: Area2D = $Interactor


var dir: String

var current_direction: String

var queue = [null] # Setting the first item to null helps get rid of errors.
var last_in_queue = "down"
var is_moving: bool
var awaiting_idle := false

func _ready() -> void:
	anim.frame_changed.connect(_on_frame_changed)

func _physics_process(delta: float) -> void:
	movement()
	move_and_slide()

func movement():
	if Input.is_action_just_pressed("interact"):
		var interactables: Array[Area2D] = interactor.get_overlapping_areas()
		if interactables.size() > 0:
			interact(interactables[0])

	var is_running: bool = Input.is_action_pressed("run")
	for input in ["left", "right", "up", "down"]:
		if Input.is_action_just_pressed(input): queue.push_back(input)
		
		if Input.is_action_just_released(input):
			last_in_queue = queue.back()
			queue.erase(input)

	is_moving = false if queue == [null] else true
	
	if is_moving:
		awaiting_idle = false
		walk(queue.back(), is_running)
		mover.move(self, queue.back(), is_running)
	
	else:
		mover.stop(self)
		awaiting_idle = true

func walk(direction: String, is_running: bool) -> void:
	anim.speed_scale = 1.3 if is_running else 1
	anim.play(str("walk_" + direction))
	current_direction = direction

func _on_frame_changed():
	if awaiting_idle:
		awaiting_idle = false
		anim.play(current_direction)

func interact(i: Interactable):
	if i.disabled:
		return
	#anim.interaction(i.interact_anim)/triggering interaction anim
	i.action(global_position.x)
	await get_tree().process_frame
