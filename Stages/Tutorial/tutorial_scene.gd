extends Node2D

enum tutState{ 
	Move,
	Shift, 
	Speed,
	Energy, 
	Gear,
	Fuel, 
	Waiting
}

@onready var player : Player = %Player
@onready var top_text: Label = $HUD/MarginContainer/TopText
@onready var bottom_text: Label = $HUD/MarginContainer/BottomText
@onready var spawner : EnemySpawner = %EnemySpawner
var state : tutState

#MOVE
var dist : float = 0
var rot : float = 0

#SHIFT
var shift : int = 0

#FUEL 
@onready var fuel_bar : VBoxContainer = $HUD/MarginContainer/VBoxContainer
var elapsed_time: float = 0

#ENERGY 
@onready var energy_contain: VBoxContainer = $HUD/MarginContainer/VBoxContainer3


#SPEED 
@onready var speed_bar: VBoxContainer = $HUD/MarginContainer/VBoxContainer2

#CURRENCY
@onready var gear_sprite : AnimatedSprite2D = $HUD/MarginContainer/AnimatedSprite2D


func _input(event: InputEvent) -> void:
	if(event.is_action_pressed("pause")): 
		EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.PauseMenu)
	if(event.is_action_pressed("shift") && state == tutState.Shift): 
		shift += 1
	

func _ready() -> void:
	player.can_die = false
	elapsed_time = 0
	gear_sprite.hide()
	spawner.auto_start = false
	spawner.initialize(player)
	TweenManager.camera = %Camera2D
	
	player.can_shoot = false
	player.can_reduce_health = false
	fuel_bar.hide()
	energy_contain.hide()
	speed_bar.hide()
	movement_section()
	
	
func _process(delta: float) -> void:
	match (state): 
		tutState.Move: 
			bottom_text.text = "Distance travelled " + str(round(dist))  + "/7500"
			if(dist >= 7500): 
				shift_section()
			if(player.velocity.normalized() != Vector2.ZERO): 
				dist += sqrt(pow(player.velocity.y ,2) + pow(player.velocity.x,2)) * delta 
				
		tutState.Shift: 
			bottom_text.text = "Shift Five Times (" + str(shift) + "/5)"
			if(shift >= 5): 
				speed_section()
		tutState.Gear:
			if(Input.is_key_pressed(KEY_ENTER)): 
				SaveManager.data.played_tutorial = true
				SaveManager.save_data()
				EventSystem.STA_change_stage.emit(StageConfig.Keys.MainMenu)
				
		tutState.Speed: 
			elapsed_time += delta
			if(elapsed_time >= 4.5): 
				spawner.attempt_spawn_enemy(EnemySources.get_enemy_data(&"testenemy"), player)
				state = tutState.Waiting
	
		tutState.Fuel: 
			elapsed_time += delta
			if(elapsed_time >= 3):
				for i in 5: 
					spawner.attempt_spawn_enemy(EnemySources.get_enemy_data(&"testenemy"), player)
				state = tutState.Waiting
				
				return
			
		_: 
			return
		
	
func movement_section() -> void:
	state = tutState.Move
	top_text.text = "USE WASD TO MOVE and MOUSE TO STEER \n Stay within arena bounds!"
	bottom_text.text = "Distance travelled dist/2000"
	

func shift_section() -> void: 
	state = tutState.Shift
	shift = 0
	top_text.text = "Press [SHIFT] to shift colours. \n !!! You can only damage enemies that are the same colour as you !!!" 
	bottom_text.text = "\nShift Twice (0/2)"


func speed_section() -> void: 
	state = tutState.Speed
	top_text.text = "The speed bar displays your current speed. "
	bottom_text.text = "Gather enough speed* and ram into your enemies \n *(marked by the line on the speed bar) "
	speed_bar.show()
	
	
	await EventSystem.enemy_died
	energy_section()


func energy_section() -> void: 
	state = tutState.Energy
	player.can_shoot = true
	energy_contain.show()
	player.energy_component.current_energy = 100
	EventSystem.energy_changed.emit(player.energy_component.current_energy, player.energy_component.max_energy)
	top_text.text = "[LEFT CLICK] to fire lasers"
	bottom_text.text = "Lasers use Energy as ammunition. \n Ram into enemies to restore energy!"
	for i in 2: 
		spawner.attempt_spawn_enemy(EnemySources.get_enemy_data(&"testenemy"), player)
	
	for i in 2: 
		await EventSystem.enemy_died
	fuel_section()
	

func gear_section() -> void: 
	state = tutState.Gear
	gear_sprite.show()
	gear_sprite.play("Gears")
	top_text.text = "Collect Gears    from defeated enemies to buy upgrades \n from the skill tree"
	bottom_text.text = "Upgrades persist between runs \n press [ENTER] to continue"
	
	
func fuel_section() -> void: 
	elapsed_time = 0
	state = tutState.Fuel 
	player.can_reduce_health = true
	top_text.text = "Your Journey ends when your fuel runs out \n !! Taking damage and moving reduces fuel !!"
	bottom_text.text = "Only enemies of the opposite colour can harm you \n\n Defeated Enemies have a chance to drop extra fuel" 
	fuel_bar.show()
	
	for i in 5: 
		await EventSystem.enemy_died
	gear_section()
	
	
