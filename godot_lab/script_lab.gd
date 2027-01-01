extends Node

func _ready() -> void:
	print("Hello from Godot Lab!")
	var lives := 3
	var speed := 250.5
	var player_name := "Wick"
	var has_key := false
	print(player_name, " has ", lives, " lives")
	lives -= 1
	print("Now ", lives)
	print(greet("Wick"))
	print(greet("Wick", 2))
	print("A score of %d gives %s" % [25, grade(25)])
	print("A score of %d gives %s" % [52, grade(52)])
	print("A score of %d gives %s" % [91, grade(91)])
	var bag: Array[String] = ["key", "map"]
	bag.append("lamp")
	print(bag, " holds ", bag.size(), " items")
	print("First: ", bag[0], ", last: ", bag[-1])
	if bag.has("map"):
		bag.erase("map")
	for item in bag:
		print("In the bag: ", item)
	var prices := {"potion": 10, "sword": 50}
	prices["shield"] = 30
	print(prices["sword"], " ", prices.get("bow", 0))
	for item_name in prices:
		print(item_name, " costs ", prices[item_name])

func greet(who: String, times: int = 1) -> String:
	return ("Hello, %s! " % who).repeat(times)

func grade(score: int) -> String:
	if score >= 90:
		return "gold"
	elif score >= 50:
		return "silver"
	else:
		return "bronze"
