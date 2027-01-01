extends Node2D

var clicks := 0
var seconds := 0

@onready var counter: Label = $Counter
@onready var ticker: Timer = $Ticker
@onready var status: Label = %Status
@onready var freeze_all: Button = $FreezeAll

func _ready() -> void:
	ticker.timeout.connect(_on_ticker_timeout)
	for drifter in get_tree().get_nodes_in_group("drifters"):
		drifter.bounced.connect(_on_drifter_bounced)
		drifter.frozen.connect(_on_drifter_frozen)
		drifter.unfrozen.connect(_on_drifter_unfrozen)
	counter.text = "Get ready..."
	await get_tree().create_timer(2.0).timeout
	counter.text = "Go! Clicks: %d" % clicks

func _on_drifter_bounced(count: int) -> void:
	status.text = "A drifter has bounced %d times" % count

func _on_ticker_timeout() -> void:
	seconds += 1
	status.text = "Running for %d s" % seconds

func _on_click_me_pressed() -> void:
	clicks += 1
	counter.text = "Clicks: %d" % clicks


func _on_freeze_all_pressed() -> void:
	get_tree().call_group("drifters", "freeze")

func _on_drifter_frozen() -> void:
	if freeze_all.text == "Freeze all":
		freeze_all.text = "Unfreeze all"

func _on_drifter_unfrozen() -> void:
	if freeze_all.text == "Unfreeze all":
		freeze_all.text = "Freeze all"
		
