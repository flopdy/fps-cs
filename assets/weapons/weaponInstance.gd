extends RefCounted
class_name weaponInstance

var data: weaponData

var magAmmo: int
var reserveAmmo: int

func _init(inpData:weaponData) -> void:
	data = inpData
	magAmmo = data.magSize
	reserveAmmo = data.reserveAmmo
