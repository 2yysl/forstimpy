extends Control
signal colour_chosen(colour: int)
# Coordinates on the original PNG canvas, ordered by on-screen side.
const ART_SIZE := Vector2(460, 496)
const CLOSED_BOUNDS := [Rect2(147, 0, 212, 340), Rect2(101, 0, 212, 340)]
const OPEN_BOUNDS := [Rect2(15, 0, 370, 467), Rect2(71, 0, 330, 449)]
const CLOSED_WRISTS := [Vector2(220, 0), Vector2(239, 0)]
const OPEN_WRISTS := [Vector2(229, 0), Vector2(238, 0)]
const PALM_CENTERS := [Vector2(237, 217), Vector2(191, 215)]
const QUEEN_SIZE := Vector2(82, 99)
@export var visual_theme: Resource = preload("res://features/chess/chess_visual_theme.tres")
var rng := RandomNumberGenerator.new()
var left_colour := 1
var selected_hand := -1

func _ready() -> void:
	rng.randomize()
	$Left.pressed.connect(choose.bind(0))
	$Right.pressed.connect(choose.bind(1))
	item_rect_changed.connect(_layout)
	for button in [$Left, $Right]:
		button.mouse_default_cursor_shape = Control.CURSOR_ARROW
		for state in ["normal", "hover", "pressed", "hover_pressed", "disabled", "focus"]:
			button.add_theme_stylebox_override(state, StyleBoxEmpty.new())
		var hand: TextureRect = button.get_node("Hand")
		button.focus_entered.connect(func(): hand.modulate = Color(1.1, 1.1, 1.1))
		button.focus_exited.connect(func(): hand.modulate = Color.WHITE)
	_layout()

func begin_choice() -> void:
	# One shuffle, committed before either hand can be selected.
	left_colour = 1 if rng.randi_range(0, 1) == 0 else -1
	selected_hand = -1
	for button in [$Left, $Right]:
		button.disabled = false
		button.get_node("Hand/Queen").hide()
	apply_artwork()
	show()

func choose(hand: int) -> void:
	if selected_hand >= 0 or not is_visible_in_tree() or hand < 0 or hand > 1:
		return
	selected_hand = hand
	var colour := left_colour if hand == 0 else -left_colour
	var button: Button = $Left if hand == 0 else $Right
	$Left.disabled = true
	$Right.disabled = true
	apply_artwork()
	button.get_node("Hand/Queen").texture = visual_theme.piece_texture(colour * 5)
	button.get_node("Hand/Queen").show()
	colour_chosen.emit(colour)

func apply_artwork() -> void:
	$Left/Hand.texture = visual_theme.left_fist_opened if selected_hand == 0 else visual_theme.left_fist_closed
	$Right/Hand.texture = visual_theme.right_fist_opened if selected_hand == 1 else visual_theme.right_fist_closed

	_layout()

func _layout() -> void:
	var gap := 16.0
	var column_width := (size.x - gap) * 0.5
	if column_width <= 0.0 or size.y <= 0.0:
		return
	var closed_size: Vector2 = CLOSED_BOUNDS[0].size
	var closed_scale := minf(column_width / closed_size.x, size.y / closed_size.y)
	var outer_margin := maxf(0.0, position.x - 16.0)
	for side in 2:
		var button: Button = $Left if side == 0 else $Right
		button.position = Vector2(side * (column_width + gap), 0)
		button.size = Vector2(column_width, size.y)
		var hand: TextureRect = button.get_node("Hand")
		if hand.texture == null:
			continue
		var pixels := hand.texture.get_size()
		# Normalize replacement textures to the reference canvas using uniform scaling.
		hand.size = pixels * minf(ART_SIZE.x / pixels.x, ART_SIZE.y / pixels.y)
		var wrist: Vector2 = CLOSED_WRISTS[side]
		var closed_bounds: Rect2 = CLOSED_BOUNDS[side]
		var attachment := Vector2(column_width * 0.5 - (closed_bounds.get_center().x - wrist.x) * closed_scale, 0.0)
		var factor := closed_scale
		if selected_hand == side:
			wrist = OPEN_WRISTS[side]
			var open_bounds: Rect2 = OPEN_BOUNDS[side]
			# The revealed paw can fan outward beyond its now-disabled button.
			var left_space := attachment.x + (outer_margin if side == 0 else gap * 0.5)
			var right_space := column_width - attachment.x + (outer_margin if side == 1 else gap * 0.5)
			factor = minf(factor, size.y / open_bounds.end.y)
			factor = minf(factor, left_space / (wrist.x - open_bounds.position.x))
			factor = minf(factor, right_space / (open_bounds.end.x - wrist.x))
		hand.scale = Vector2.ONE * factor
		var art_ratio := hand.size / ART_SIZE
		hand.position = attachment - wrist * art_ratio * factor
		var queen: TextureRect = hand.get_node("Queen")
		queen.size = QUEEN_SIZE * minf(art_ratio.x, art_ratio.y)
		queen.position = PALM_CENTERS[side] * art_ratio - queen.size * 0.5
