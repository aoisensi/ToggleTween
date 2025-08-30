class_name ToggleTween extends Node

@export var switch: bool:
	set(value):
		if switch != value:
			switch = value
			_on_changed_switch()
	get:
		return switch

@export var tweeners: Array[ToggleTweener]

var _tween: Tween


func turn_on() -> void:
	switch = true

func turn_off() -> void:
	switch = false

func toggle() -> void:
	switch = not switch

func _on_changed_switch() -> void:
	var _old_tween := _tween
	_tween = create_tween()

	for tweener in tweeners:
		if not tweener:
			continue
		tweener._apply(self, _tween, _old_tween)
	if _old_tween:
		_old_tween.kill()
	_tween.play()
