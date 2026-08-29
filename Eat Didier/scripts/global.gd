extends Node


var score := 0
var best_score := 0

var money := 100_000_000
var money_before_game := 0
var kills_on_game: int

var skin := load("res://Player Skins/ClassicRoot.png")

var kill_multiplicator := 1
var kill_multiplicator_price := exp(kill_multiplicator)

var notated_number
const constitiuants = ["K", "M", "B", "T", "QA", "QI"]

var classicRoot := true
var goldenRoot := false
var diamondRoot := false
var spaceRoot := false
var pixelRoot := false
var fireRoot := false
var appleRoot := false
var fourdRoot := false

var ClassicRootKills := 0
var GoldenRootKills := 0
var DiamondRootKills := 0
var SpaceRootKills := 0
var PixelRootKills := 0
var FireRootKills := 0
var AppleRootKills := 0
var FourDRootKills := 0

func get_text_notation(number):
	var power_of_ten = log(number) / log(10) + 0.00001
	power_of_ten = int(floor(power_of_ten))
	notated_number = str(int(number))

	if power_of_ten >= 3:
		var constituant = constitiuants[int(power_of_ten / 3) - 1]
		
		if power_of_ten % 3 == 0: notated_number = str(int(number / 10 ** power_of_ten)) + constituant
		if power_of_ten % 3 == 1: notated_number = str(int(number / 10 ** (power_of_ten - 1))) + constituant
		if power_of_ten % 3 == 2: notated_number = str(int(number / 10 ** (power_of_ten - 2))) + constituant
