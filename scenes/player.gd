extends CharacterBody2D

signal died

const SPEED = 200.0
const GRAVITY = 1200.0
const FLAP_STRENGTH = -450.0

var started = false
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		$AudioStreamPlayer2D.play()
	if not started:
		return
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	move_and_slide()
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	if get_slide_collision_count() > 0:
		die()

func die() -> void:
	alive = false
	died.emit()
