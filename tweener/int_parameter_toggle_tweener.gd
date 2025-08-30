class_name IntParameterToggleTweener extends ParameterToggleTweener

@export var from: int
@export var to: int

func _apply(owner: ToggleTween, tween: Tween, old_tween: Tween) -> void:
	var _object := owner.get_node(object)
	var _val := to if owner.switch else from
	var _duration := duration
	if old_tween and old_tween.is_running():
		_duration = old_tween.get_total_elapsed_time()
	tween.tween_property(_object, property, _val, _duration)
