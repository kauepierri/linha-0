extends Sprite2D

## Faz a textura deslizar na horizontal (trilhos, paisagem) para dar sensação de movimento.
## A textura precisa ter "Repeat" ligado (feito pela própria cena).

@export var speed := 120.0


func _ready() -> void:
	region_enabled = true
	texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED


func _process(delta: float) -> void:
	region_rect.position.x = fmod(region_rect.position.x + speed * delta, float(texture.get_width()))
