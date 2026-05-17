/// @desc Initialize bob

// Each coin gets randomized bob parameters so they don't all bob in sync
bobOffset = random(2 * pi); // Phase offset (starting point in the sine wave)
bobSpeed = random_range(0.0025, 0.0035); // How fast this coin bobs
bobAmplitude = random_range(3, 5); // How far up/down this coin travels
