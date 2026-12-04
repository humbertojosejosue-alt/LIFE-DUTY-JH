extends Node

var relationships: Dictionary = {}

enum RelationType {
	STRANGER,
	ACQUAINTANCE,
	FRIEND,
	BEST_FRIEND,
	PARTNER,
	FAMILY
}

func set_relation(person_name: String, relation: int, affection: float):
	relationships[person_name] = {
		"type": relation,
		"affection": affection
	}

func interact(person_name: String, affection_gain: float):
	if not relationships.has(person_name):
		set_relation(person_name, RelationType.STRANGER, 0.0)
	
	relationships[person_name].affection = min(100, relationships[person_name].affection + affection_gain)
	
	var aff = relationships[person_name].affection
	if aff >= 85:
		relationships[person_name].type = RelationType.BEST_FRIEND
	elif aff >= 60:
		relationships[person_name].type = RelationType.FRIEND
	elif aff >= 30:
		relationships[person_name].type = RelationType.ACQUAINTANCE
	else:
		relationships[person_name].type = RelationType.STRANGER

func get_affection(person_name: String) -> float:
	if relationships.has(person_name):
		return relationships[person_name].affection
	return 0.0
