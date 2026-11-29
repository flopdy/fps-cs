extends MultiplayerSpawner

@export var networkPlayer: PackedScene

func _ready() -> void:
	multiplayer.peer_connected.connect(spawnPlayer)
	multiplayer.peer_disconnected.connect(deletePlayer)

func spawnPlayer(id:int) -> void:
	if (!multiplayer.is_server()):
		return
	
	var player:Node = networkPlayer.instantiate()
	player.name = str(id)
	
	var usrNameLabel = player.get_node_or_null("head/userName")
	if usrNameLabel:
		usrNameLabel.text = str(id)
		print("SERVER SET NAME: ", usrNameLabel.text)
	else:
		print("COULDN'T FIND USERNAME LABEL")
	
	get_node(spawn_path).call_deferred("add_child", player)

func deletePlayer(id:int) -> void:
	if (!multiplayer.is_server()):
		return
	
	var player = get_node_or_null(spawn_path).get_node_or_null(str(id))

	if player:
		player.queue_free()
