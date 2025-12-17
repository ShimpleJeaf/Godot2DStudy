extends Node

@export var mob_scene: PackedScene
var score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over() -> void:
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	
func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	
	# 调用mobs组所有mob的queue_free删除函数
	get_tree().call_group("mobs", "queue_free")


func _on_mob_timer_timeout() -> void:
	# 实例化小怪
	var mob = mob_scene.instantiate()
	
	# 在path2d上随机选一个起始点
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	mob.position = mob_spawn_location.position
	
	# 计算小怪前进向，路径是顺时针的，小怪前进方向就是路径方向旋转90度
	var direction = mob_spawn_location.rotation + PI / 2
	# 方向增加一个随机偏移
	direction += randf_range(-PI/4, PI/4)
	mob.rotation = direction
	
	# 随机一个速度
	var velocity = Vector2(randf_range(150, 250), 0)
	mob.linear_velocity = velocity.rotated(direction)
	
	add_child(mob)


func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()


func _on_hud_start_game() -> void:
	new_game()
