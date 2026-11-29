extends CharacterBody3D

var groundAcceleration:float
var groundFriction:float
var airAcceleration:float
var airFriction:float
var maxGroundSpeed:float
var jumpVelocity:float
var mouseSensitivity:float

var head:Node3D
var fpsCam:Camera3D

func maxLatVectorSize(vec:Vector2, size:float) -> Vector2:
	return vec.limit_length(size)

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())
	$serverStateSynchronizer.set_multiplayer_authority(1)

func _ready() -> void:
	$head/userName.text = self.name
	
	if is_multiplayer_authority():
		$head/fpsCam.make_current()
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	groundAcceleration = self.get_meta("groundAcceleration")
	groundFriction = self.get_meta("groundFriction")
	airAcceleration = self.get_meta("airAcceleration")
	airFriction = self.get_meta("airFriction")
	maxGroundSpeed = self.get_meta("maxGroundSpeed")
	jumpVelocity = self.get_meta("jumpVelocity")
	mouseSensitivity = self.get_meta("mouseSensitivity")
	
	head = $head
	fpsCam = $head/fpsCam

func movement(delta:float, jumpVel:float, gAcceleration:float, gFriction:float, aAcceleration:float, aFriction:float, maxSpeed:float) -> void:
	var inputDir = Input.get_vector("movementLeftStrafe", "movementRightStrafe", "movementForwards", "movementBackwards")
	var horizontalAcceleration = Vector2(inputDir.x, inputDir.y).normalized()
	var jump = (Input.is_action_pressed("movementJump") and is_on_floor())
	var verticalAcceleration:float = int(jump) * jumpVel
	var finalAcceleration:Vector3 = Vector3.ZERO

	var acceleration:float
	var friction:float
	if is_on_floor():
		acceleration = gAcceleration
		friction = gFriction
		
		if jump:
			self.velocity.y = verticalAcceleration
		else:
			self.velocity.y = 0
	else:
		acceleration = aAcceleration
		friction = aFriction
		
		self.velocity.y += get_gravity().y * delta
	
	if inputDir == Vector2.ZERO:
			var frictionApplied = Vector2(self.velocity.x, self.velocity.z) * pow(friction, delta * 60.0)
			self.velocity.x = frictionApplied.x
			self.velocity.z = frictionApplied.y
	else:
		finalAcceleration = acceleration * (transform.basis * Vector3(horizontalAcceleration.x, verticalAcceleration, horizontalAcceleration.y)).normalized()
		
		self.velocity.x += finalAcceleration.x * delta
		self.velocity.z += finalAcceleration.z * delta
		
		var finalVel = maxLatVectorSize(Vector2(self.velocity.x, self.velocity.z), maxSpeed)
		self.velocity.x = finalVel.x
		self.velocity.z = finalVel.y
	
	move_and_slide()

func cameraRotation(mouseDelta:Vector2, mouseSens:float) -> void:
	self.rotate_y(-mouseDelta.x * mouseSens * 0.01)
	
	head.rotate_x(-mouseDelta.y * mouseSens * 0.01)
	head.rotation.x = clamp(
		head.rotation.x,
		deg_to_rad(-89.0),
		deg_to_rad(89.0)
	)

func _physics_process(delta: float) -> void:
	if !is_multiplayer_authority(): return
	movement(delta, jumpVelocity, groundAcceleration, groundFriction, airAcceleration, airFriction, maxGroundSpeed)

func _input(event: InputEvent) -> void:
	if !is_multiplayer_authority(): return
	if event is InputEventMouseMotion:
		cameraRotation(event.relative, mouseSensitivity)
