extends Node3D

var cam:Camera3D
var aimSpeed:float = 15.0

func _ready() -> void:
	cam = get_viewport().get_camera_3d()

func _process(delta: float) -> void:
	var ads:bool = Input.is_action_pressed("weaponAim")
	
	var _muzzle:Marker3D = $distanceOffset/muzzle
	var sight:Marker3D = $distanceOffset/sight
	var hip:Marker3D = $distanceOffset/hip
	
	var align
	if ads:
		align = sight.transform.affine_inverse()
	else:
		align = hip.transform.affine_inverse()
	
	var target = cam.global_transform * align
	self.global_transform = self.global_transform.interpolate_with(target, 1.0 - exp(-aimSpeed * delta))
	
	#var offset:Vector3 = cam.global_position - sight.global_position
	#self.global_position += offset
