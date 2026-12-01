class_name HandBossState extends BaseState


var hand: HandBoss
func set_handled_node(_handled_node: Node):
	handled_node = _handled_node
	hand = _handled_node as HandBoss
	assert(hand != null, "Node not HAND BOSS")
	_on_owner_set()
