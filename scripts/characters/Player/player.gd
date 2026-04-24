extends CharacterBody2D


const SPEED = 175.5
var current_direction = "none"


func _physics_process(delta: float) -> void:
	player_movment(	delta)
	
#Hier wird die Bewegung des Player geschrieben
func player_movment(delta: float) -> void:
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		current_direction = "right"
		player_animation(1)
		velocity.x = SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		current_direction = "left"
		player_animation(1)
		velocity.x = -SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		current_direction = "up"
		player_animation(1)
		velocity.x = 0
		velocity.y = -SPEED
	elif Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		current_direction = "down"
		player_animation(1)
		velocity.x = 0
		velocity.y = SPEED
	else:
		player_animation(0)
		velocity.y = 0
		velocity.x = 0
	
	move_and_slide()

func player_animation(movment):
	var dir = current_direction
	var anim = $AnimatedSprite2D
	
	if dir == "right":
		anim.flip_h = false
		if movment == 1:
			anim.play("side_walk")
		elif movment == 0:
			anim.stop()
	if dir == "left":
		anim.flip_h = true
		if movment == 1:
			anim.play("side_walk")
		elif movment == 0:
			anim.stop()
			
	if dir == "down":
		anim.flip_h = false
		if movment == 1:
			anim.play("front_walk")
		elif movment == 0:
			anim.stop()
	if dir == "up":
		anim.flip_h = true
		if movment == 1:
			anim.play("back_walk")
		elif movment == 0:
			anim.stop()
			
	
