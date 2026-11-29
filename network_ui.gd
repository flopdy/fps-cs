extends Control

func _on_server_button_pressed() -> void:
	NetworkHandler.startServer(32)

func _on_client_button_pressed() -> void:
	NetworkHandler.startClient()
