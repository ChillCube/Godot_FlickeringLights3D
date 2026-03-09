## A dynamic light script that uses 1D noise to simulate a flickering flame effect.
extends OmniLight3D
class_name FlickeringFireLight

## The median brightness level of the light.
@export var base_energy = 2.0
## The maximum amount the energy can deviate from the base (up or down).
@export var energy_variance = 0.5
## The median reach of the light in meters.
@export var base_range = 5.0
## The maximum amount the range can deviate from the base.
@export var range_variance = 1.0
## How fast the flicker fluctuates. Higher values create a frantic fire.
@export var speed = 5.0

var noise = FastNoiseLite.new()
var time = 0.0

func _ready():
	# Seed the noise so every fire in the scene flickers differently
	noise.seed = randi()
	# Lower frequency results in smoother transitions (slower "licks" of flame)
	noise.frequency = 0.5 

func _process(delta):
	time += delta * speed
	# Returns a value between -1.0 and 1.0
	var noise_val = noise.get_noise_1d(time) 
	
	# Apply the noise mapping to the OmniLight3D properties
	light_energy = base_energy + (noise_val * energy_variance)
	omni_range = base_range + (noise_val * range_variance)
