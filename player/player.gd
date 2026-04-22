extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var anim = $AnimatedSprite2D

# Змінна для відстеження монети поруч
var current_coin = null 

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim.play("jump")

	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction != 0:
		velocity.x = direction * SPEED
		if is_on_floor(): # Краще перевіряти через is_on_floor()
			anim.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if is_on_floor():
			anim.play("idle")
		
	if direction == -1:
		anim.flip_h = true
	elif direction == 1:
		anim.flip_h = false

	move_and_slide()
	
	# --- НОВИЙ БЛОК ДЛЯ ВЗАЄМОДІЇ ---
	if Input.is_action_just_pressed("interact") and current_coin != null:
		pick_up_coin()

func pick_up_coin():
	if current_coin.has_method("collect"):
		current_coin.collect()
		current_coin = null # Очищуємо посилання після збору
