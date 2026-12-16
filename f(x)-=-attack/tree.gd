extends Tree
@onready var root = get_node("../../")
@onready var documentation = {
	"Constants":root.get_node("Constants_doc"),
	"Linear functions": root.get_node("Linears_doc"),
	"Quadratic\n functions:\n Part1": root.get_node("Parabolas_doc1"),
	"Quadratic\n functions:\n Part2": root.get_node("Parabolas_doc2"),
	"Basics": root.get_node("Basics_doc"),
	"Rules": root.get_node("Rules_doc"),
	"Blue Dots": root.get_node("BDots_doc")}

# Called when the node enters the scene tree for the first time.
@onready var tree: Tree = self

func _ready():
	$'../../'.z_index = 99
	var root = tree.create_item()

	var functions = tree.create_item(root)
	functions.set_text(0, "Functions")

	var constants = tree.create_item(functions)
	constants.set_text(0, "Constants")

	var linears = tree.create_item(functions)
	linears.set_text(0, "Linear functions")

	var parabolas = tree.create_item(functions)
	parabolas.set_text(0, "Quadratic functions")
	
	var parabolas_1 = tree.create_item(parabolas)
	parabolas_1.set_text(0, "Quadratic\n functions:\n Part1")
	
	var parabolas_2 = tree.create_item(parabolas)
	parabolas_2.set_text(0, "Quadratic\n functions:\n Part2")

	var gameplay = tree.create_item(root)
	gameplay.set_text(0, "Gameplay")
	
	var basics = tree.create_item(gameplay)
	basics.set_text(0,"Basics")
	
	var rules = tree.create_item(gameplay)
	rules.set_text(0,"Rules")
	
	var blue_dots = tree.create_item(gameplay)
	blue_dots.set_text(0,"Blue Dots")
	
	functions.collapsed = true
	gameplay.collapsed = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in documentation:
		documentation[i].visible = false
	var selected_item = get_selected()
	if selected_item:
		if selected_item.get_text(0) in documentation:
			documentation[selected_item.get_text(0)].visible = true
