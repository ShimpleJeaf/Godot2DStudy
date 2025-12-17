# 继承Sprite2D类，如果不标明extends，则继承 RefCounted类，该类用于自动管理内存
extends Sprite2D

# 所有能访问的属性名称均为小写加下划线snake_case，对应右面检查器中的大写开头，
# 空格分隔的属性
# 鼠标移动到对应属性上可以看到其名称和含义

# F6运行

# 自定义信号
signal health_changed(old_value, new_value)

# 移动速度和旋转角度
var speed = 400
var angular_speed = PI

# 初始化函数
func _init():
	print("Hello World!")

# 更新，delta是间隔时间，单位s
func _process(delta: float):
	## 转向，Input为全局输入对象
	#var direction = 0
	#if Input.is_action_pressed("ui_left"):
		#direction = -1
	#if Input.is_action_pressed("ui_right"):
		#direction = 1
	#rotation += angular_speed * direction * delta
	#
	## 前进
	#var velocity = Vector2.ZERO
	#if Input.is_action_pressed("ui_up"):
		#position += Vector2.UP.rotated(rotation) * speed * delta
		
	rotation += angular_speed * delta
	var velocity = Vector2.UP.rotated(rotation) * speed
	position += velocity * delta

# 按钮按下信号的处理
# 该槽函数是在button的->节点->信号中连接并自动添加的
func _on_button_pressed() -> void:
	set_process(not is_processing())
	
func _on_timer_timeout():
	visible = not visible

# 实例化后会调用
func _ready() -> void:
	var timer = get_node("Timer")
	timer.timeout.connect(_on_timer_timeout) # 手动连接信号
