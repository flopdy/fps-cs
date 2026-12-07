extends Node

@export var magAmmo: int = 30
@export var reserveAmmo: int = 90

#func _process(_delta: float) -> void:
	#if !multiplayer.is_server():
		#print("CLIENT AMMO: ", magAmmo)
		#return
#
	#if Input.is_action_just_pressed("weaponShoot"):
		#magAmmo -= 1
		#print("SERVER AMMO: ", magAmmo)

@rpc("any_peer", "call_remote", "reliable")
func requestShoot() -> void:
	if !multiplayer.is_server(): return
	# server
	
	var senderId = multiplayer.get_remote_sender_id()
	print("shoot request id", senderId)
	
	magAmmo -= 1
