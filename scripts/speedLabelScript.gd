extends Label
#
#var player:CharacterBody3D
#
#func _ready() -> void:
	#player = %player
#
#func _process(_delta: float) -> void:
	#var vel = Vector2(player.velocity.x, player.velocity.z)
	#var speed = vel.length()
	#
	#self.text = str(roundf(speed*100)/100)
