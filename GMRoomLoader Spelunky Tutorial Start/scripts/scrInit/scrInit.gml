
// Randomize the seed so each run generates different dungeons
randomize();

// Enable smooth vector graphics
draw_enable_svg_aa(true);
draw_set_svg_aa_level(1);

// Enable the SDF outline effect for the fntGeneral font
font_enable_effects(fntGeneral, true, {
	outlineEnable: true,
	outlineDistance: 2,
	outlineColour: c_black,
});
