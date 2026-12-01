class_name ExplosionComponent extends Area2D

@export var radius_size : float
@export var explosion_damage : float
var body: Enemy
var can_explode : bool = true


func _enter_tree() -> void:
	body = get_parent() as Enemy
	var radius = get_child(0) as CollisionShape2D
	var player = get_tree().get_first_node_in_group("player")
	var stats = player.get_current_stats()
	radius.scale = Vector2(radius_size,radius_size) * stats.explosion_radius_mult
	print(stats.explosion_radius_mult)
	explosion_damage *= stats.explosion_damage_mult
	EventSystem.STA_change_stage.connect(disable_explode)
	EventSystem.player_died.connect(disable_explode)
	

# Could probably add better effects to this
func explode() -> void: 
	ObjectPool.spawn(ObjectPool.explosion_scene, global_position)
	var damage = DamageSource.new(explosion_damage, body.enemy_stats.enemy_damage_type, DamageSource.DamageSourceType.ENEMY, body.enemy_stats.shift_color,body)
	var found: Dictionary[Variant,bool] = {}
	for target : Area2D in get_overlapping_areas():
		
		if(found.has(target.get_parent()) || target.get_parent() == self.get_parent() || target is ExplosionComponent): 
			continue
			
		found.set(target.get_parent(), false) #Arbitrary false
		
		if(target.get_parent().is_in_group("enemies")):
			var enemy = target.get_parent() as Enemy 
			enemy.take_damage(damage)
		elif(target.is_in_group("Player")): 
			var player = target.get_parent() as Player
			EventSystem.player_hit.emit(damage)
				
				
func disable_explode() -> void: 
	can_explode = false

func _exit_tree() -> void:
	if(can_explode):
		explode()
	
