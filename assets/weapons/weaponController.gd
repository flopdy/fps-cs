extends Node

enum fireType
{
	semi,
	burst,
	auto
}

var inventory:weaponInventory
var equippedWpn:weaponInstance

var lastFireTime:Variant = null
var lastReloadTime:Variant = null
var reloading:bool = false

func _ready() -> void:
	inventory = get_parent().get_node("weaponInventory")

func getTimeSecs() -> float:
	return Time.get_ticks_msec() / 1000.0

func getCurrentWpn() -> void:
	equippedWpn = inventory.equippedWpn

func fire() -> void:
	equippedWpn.magAmmo -= 1
	lastFireTime = getTimeSecs()
	
	print("pew, ", equippedWpn.magAmmo, " in mag, ", equippedWpn.reserveAmmo, " in reserve.")

func trigger() -> void:
	if equippedWpn.magAmmo == 0: return
	
	var cyclicRate:float = 60/equippedWpn.data.rpm
	if !lastFireTime or (getTimeSecs() - lastFireTime) >= cyclicRate:
		fire()

func beginReload() -> void:
	if reloading: return
	if equippedWpn.magAmmo == equippedWpn.data.magSize: return
	if equippedWpn.reserveAmmo == 0: return
	
	if lastReloadTime == null:
		reloading = true
		lastReloadTime = getTimeSecs()
		
		#print("beginReload")
		return
	
	if equippedWpn.magAmmo == equippedWpn.data.magSize: return
	
	#print("beginReload")
	reloading = true
	lastReloadTime = getTimeSecs()

func checkReloadStatus() -> void:
	if reloading and (getTimeSecs() - lastReloadTime) >= equippedWpn.data.reloadTime:
		var transferredRounds = min(equippedWpn.data.magSize - equippedWpn.magAmmo, equippedWpn.reserveAmmo)
		equippedWpn.reserveAmmo -= transferredRounds
		equippedWpn.magAmmo += transferredRounds
		
		reloading = false
		lastReloadTime = null
		
		print("reloaded, ", equippedWpn.magAmmo, " in mag, ", equippedWpn.reserveAmmo, " in reserve.")
		
		#print("finishReload")

func _process(_delta: float) -> void:
	if !is_multiplayer_authority(): return
	
	if Input.is_action_just_pressed("equip1"):
		inventory.equipWpnByPos(1)
	elif Input.is_action_just_pressed("equip2"):
		inventory.equipWpnByPos(2)
	elif Input.is_action_just_pressed("equip3"):
		inventory.equipWpnByPos(3)
	
	getCurrentWpn()
	if !equippedWpn: return
	checkReloadStatus()
	
	if Input.is_action_just_pressed("weaponReload"):
		beginReload()
	
	elif Input.is_action_pressed("weaponShoot") and !reloading:
		match equippedWpn.data.fireMode:
			fireType.auto:
				trigger()
			
			fireType.semi:
				if Input.is_action_just_pressed("weaponShoot"):
					trigger()
			
			#fireType.burst:
				## there should be handling for burst firing here.
				## it should fire x times
				#trigger()
