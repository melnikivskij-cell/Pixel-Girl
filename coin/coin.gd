extends Node2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.current_coin = self # Тепер цей рядок має правильний відступ

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.current_coin == self:
			body.current_coin = null 

func collect():
	print("Монета зібрана!")
	queue_free()
