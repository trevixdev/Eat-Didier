extends CharacterBody2D

class_name Player

signal food_spawn_message(ennemy_position, ennemy_scale, space_food_factor)

@export var speed := 400
@export var scale_index := 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(get_viewport_rect().size[0] /2, get_viewport_rect().size[1] / 2)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$Image.texture = Global.skin
	
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	move_and_slide()
	
	var tween := create_tween()
	tween.tween_property($Camera2D, "zoom", Vector2(2, 2) / scale, 1.5)
	
	
func send_message_food_spawn(ennemy_position, ennemy_scale, space_food_factor):
	food_spawn_message.emit(ennemy_position, ennemy_scale, space_food_factor)
