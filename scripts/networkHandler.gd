extends Node

const ipAddress:String = "192.168.0.199"
const port:int = 42069

var peer:ENetMultiplayerPeer

func startServer(maxPlayerCount:int) -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_server(port, maxPlayerCount)
	multiplayer.multiplayer_peer = peer

func startClient() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(ipAddress, port)
	multiplayer.multiplayer_peer = peer
