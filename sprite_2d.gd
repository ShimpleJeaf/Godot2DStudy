# 继承Sprite2D类，如果不标明extends，则继承 RefCounted类，该类用于自动管理内存
extends Sprite2D

# 所有能访问的属性名称均为小写加下划线snake_case，对应右面检查器中的大写开头，
# 空格分隔的属性
# 鼠标移动到对应属性上可以看到其名称和含义

# F6运行

# 移动速度和旋转角度
var speed = 400
var angular_speed = PI

# 初始化函数
func _init():
	print("Hello World!")

# 更新，delta是间隔时间，单位s
func _process(delta: float):
	rotation += angular_speed * delta
