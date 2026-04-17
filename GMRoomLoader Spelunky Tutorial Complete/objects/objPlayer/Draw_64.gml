/// @desc Draw coins

var _pad = 16;
var _x = _pad;
var _y = _pad;

// Coin icon in the top-left corner
var _sprite = sprCoinHUD;
var _spriteW = sprite_get_width(_sprite);
var _spriteH = sprite_get_height(_sprite);
draw_sprite(_sprite, 0, _x, _y);

// Coin count to the right of the icon, vertically aligned with the sprite's midpoint
var _textX = _x + _spriteW;
var _textY = _y + (_spriteH / 2);

draw_set_font(fntGeneral);
draw_set_valign(fa_middle);
draw_text(_textX, _textY, coins);
draw_set_valign(fa_top);
