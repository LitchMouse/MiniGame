extends CharacterBody2D
class_name Player


## 输入方向
var input_dir : Vector2
## 移动方向
var move_dir : Vector2
## 移动速度
@export var speed : float
## 跳跃高度
@export var jump_high : float

func _ready():
    pass



func _physics_process(delta: float) -> void:

    # 移动
    get_move_dir()
    set_move_velocity()

    # 获取输入
    get_input_dir()

    # 重力
    apply_gravity(delta)

    move_and_slide()

    pass


## 玩家移动
func set_move_velocity():
    velocity.x = move_dir.x * speed

    pass


## 获得移动方向
func get_move_dir():
    move_dir = input_dir

    pass


## 获得输入方向
func get_input_dir():
    input_dir.x = Input.get_axis("move_left", "move_right")
    input_dir.y = Input.get_axis("move_up", "move_down")
    #print(input_dir)
    pass


## 应用重力
func apply_gravity(delta: float):
    velocity.y += delta * 9800
    velocity.y = clamp(
        velocity.y,
        -1000,
        1000
    )
    pass