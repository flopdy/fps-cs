extends Resource
class_name weaponData

enum fireType
{
	semi,
	burst,
	auto
}

@export var wpnName: String
@export var damage: float
@export var rpm: float
@export var magSize: int
@export var reserveAmmo: int
@export var reloadTime: float
@export var fireMode: fireType
@export var price: int
