
	
	
extends CharacterBody2D

signal died #a signal that we can send to other nodes, or to this node- this lets the main scene know santa has crashed

const SPEED = 250.0 #how fast santa flies forwards. change me!!

const GRAVITY = 1500.0 #how strongly santa gets pulled down

const FLAP_STRENGTH = -500.0 #negative because UP is negative y in godot (i know, it's weird)

var started = false #we're gonna wait for the very first jump before anything moves, so you have time to get ready

var alive = true

func _physics_process(delta: float) -> void: 
	if not alive: 
		return #if we're dead, don't do anything at all

	if Input.is_action_just_pressed("Jump"):
		velocity.y = FLAP_STRENGTH
		started = true
	
	if not started:
		return
	

	velocity.x = SPEED
	velocity.y += GRAVITY * delta

	move_and_slide()


	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)

	if get_slide_collision_count() > 0:
		die()
		
func die() -> void:
	var c = get_slide_collision(0)
	alive = false
	died.emit()
	
	
