/// @desc Initialize

// Movement config
moveSpeed = 5; // Horizontal movement speed
jumpSpeed = 15; // Initial upward speed when jumping
jumpCutoff = 0.6; // Multiplier applied to upward speed when jump is released early (for variable jump height)
grav = 0.7; // Added to speedY each frame
maxFallSpeed = 13; // Terminal velocity

// Movement state
speedX = 0; // Current horizontal speed
speedY = 0; // Current vertical speed
facing = 1; // 1 = right, -1 = left

// Collectibles
coins = 0; // The current amount of coins
