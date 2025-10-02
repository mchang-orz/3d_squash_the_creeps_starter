extends CharacterBody3D

@export var min_speed = 10
@export var max_speed = 18

signal squashed

func _physics_process(delta: float) -> void:
	move_and_slide()
	
#called from main to instantiate mob
func initialize(start_position, player_position):
	#mob is positioned with its start location, then rotated
	#to look at player
	look_at_from_position(start_position, player_position, Vector3.UP)
	
	#random rotation between 45 and -45 so not always pointed directly at player
	rotate_y(randf_range(-PI / 4, PI / 4))
	
	#random speed
	var random_speed = randi_range(min_speed, max_speed)
	
	#forward velocity
	velocity = Vector3.FORWARD * random_speed
	#rotate so mob movies in the direction it looks
	velocity = velocity.rotated(Vector3.UP, rotation.y)
	
	$AnimationPlayer.speed_scale = random_speed / min_speed
	
func squash():
	squashed.emit()
	queue_free()

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
