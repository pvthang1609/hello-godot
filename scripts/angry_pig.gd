extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var anim_player = $AnimationPlayer


const JUMP_VELOCITY = -400.0
const range_movement = 200

var original_postion = 0
var r_point = 0
var l_point = 0
var direction = 1
var status = 'normal'
var speed = 30.0
var is_invincible = false

func _ready() -> void:
	self.original_postion = self.position.x
	self.r_point = self.original_postion + self.range_movement
	self.l_point = self.original_postion - self.range_movement
	self.add_to_group('enemy')
	
func set_status(status):
	self.speed = 120.0 if status == 'angry' else 30.0
	self.status = status

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if self.position.x > self.r_point:
		if self.status == 'normal': 
			self.direction = 0
			anim_player.play('idle')
			await get_tree().create_timer(2.0).timeout
		self.direction = -1
	elif self.position.x < self.l_point:
		if self.status == 'normal': 
			self.direction = 0
			anim_player.play('idle')
			await get_tree().create_timer(2.0).timeout
		self.direction = 1
	
	if direction:
		velocity.x = direction * self.speed
		anim.flip_h = direction > 0
		anim_player.play('walk' if self.status == 'normal' else 'run')
	else:
		velocity.x = move_toward(velocity.x, 0, self.speed)
	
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
				collider.set_collision_mask_value(2, false)
				set_collision_mask_value(1, false)
				
				print("Collision off")
				await get_tree().create_timer(2.0).timeout
				collider.set_collision_mask_value(2, true)
				set_collision_mask_value(1, true)
				self.is_invincible = false
				print("Collision on again")
