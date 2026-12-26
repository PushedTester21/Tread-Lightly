extends Node2D

@onready var Characternode = $Characters
@onready var Itemnode = $Items
var player_scene = preload("res://scenes/world/characters/player.tscn")
var lantern_scene = preload("res://scenes/world/items/lantern.tscn")
var player_default_spawn = Vector2(0, 0)
var lantern_default_spawn = Vector2(23, 25)
var player_spawnpoint = null
var lantern_spawnpoint = null

func _ready() -> void:
	_spawn_player()
	_spawn_lantern()

func _spawn_player():
	var player = player_scene.instantiate()
	if player_spawnpoint == null:
		player.position = player_default_spawn
	else:
		player.position = player_spawnpoint
	Characternode.add_child(player)

func _spawn_lantern():
	var lantern = lantern_scene.instantiate()
	if lantern_spawnpoint == null:
		lantern.position = lantern_default_spawn
	else:
		lantern.position = lantern_spawnpoint
	Itemnode.add_child(lantern)
