# File: Player.gd
extends CharacterBody2D

# Eksport variabel untuk memudahkan penyesuaian di editor
@export var speed = 5 # Kecepatan jalan karakter (pixel/detik)

func _physics_process(delta):
	# 1. Mengambil input dari keyboard (atau gamepad)
	var direction = Input.get_axis("ui_left", "ui_right")
	
	# 2. Menghitung vektor kecepatan
	var velocity_x = direction * speed
	
	# 3. Menerapkan kecepatan baru
	velocity.x = velocity_x
	
	# (Opsional) Jika kamu mau karaktermu menghadap arah tertentu
	if direction != 0:
		# Ubah skala X Sprite untuk membalikkan karakter
		$Sprite2D.scale.x = sign(direction)

	# 4. Memindahkan karakter
	move_and_slide()

# Tambahkan input "ui_left" dan "ui_right" di Project Settings -> Input Map!
