extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var anim_player = $AnimationPlayer
@onready var health_bar = $HealthBar
var is_hiting = false
var health = 100
var is_invincible = false

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func get_damage(value: int):
	self.health -= value
	self.is_hiting = true
	anim_player.play("hit")
	health_bar.visible = true

func _health_process(health: int):
	health_bar.value = health

func _physics_process(delta: float) -> void:
	self._health_process(self.health)
	
	if not is_on_floor():
		if Input.is_action_just_pressed("ui_up"):
			velocity.y = JUMP_VELOCITY
		velocity += get_gravity() * delta
	

	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		anim.flip_h = direction < 0
		anim_player.play('run')
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if not self.is_hiting:
			anim_player.play('idle')
	
	if not is_on_floor():
		if velocity.y > 0:
			anim_player.play('fall')
		else: 
			anim_player.play('jump')	
	move_and_slide()
	if get_slide_collision_count():
		self._process_collision()
	
	
func _process_collision():
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider and collider.is_in_group("enemy"):
			if not self.is_invincible:
				self.is_invincible = true
				collider.set_collision_mask_value(1, false)
				set_collision_mask_value(2, false)
				
				print("Collision off =====")
				await get_tree().create_timer(2.0).timeout
				collider.set_collision_mask_value(1, true)
				set_collision_mask_value(2, true)
				self.is_invincible = false
				print("Collision on again ==== ")


	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == 'hit':
		self.is_hiting = false
		await get_tree().create_timer(2.0).timeout
		health_bar.visible = false
