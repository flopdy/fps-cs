extends Node
class_name weaponInventory

var weapons: Array[weaponInstance] = []
var equippedWpn: weaponInstance

func equipWpn(wpnInst:weaponInstance) -> void:
	if wpnInst in weapons:
		equippedWpn = wpnInst

func equipWpnByPos(pos:int) -> void:
	if pos < 1 or pos > weapons.size(): return
	equippedWpn = weapons[pos-1]
	print("equipped ", equippedWpn.data.wpnName)

func addWpn(wpnInst:weaponInstance) -> void:
	weapons.append(wpnInst)

func dropCurrentWpn() -> void:
	if equippedWpn:
		weapons.erase(equippedWpn)
		
		# add drop wpn into world
		
		equippedWpn = null

func _ready() -> void:
	var ak47 = load("res://assets/weapons/data/ak47.tres")
	var newAk = weaponInstance.new(ak47)
	weapons.append(newAk)
	equipWpn(newAk)
	
	var deagle = load("res://assets/weapons/data/deagle.tres")
	var newDeagle = weaponInstance.new(deagle)
	weapons.append(newDeagle)
