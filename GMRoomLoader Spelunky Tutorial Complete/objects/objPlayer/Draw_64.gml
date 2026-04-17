/// @desc Draw coins

var _pad = 16;
var _x = _pad;
var _y = _pad;

// Coin icon in the top-left corner
var _sprite = sprCoinHUD;
var _spriteW = sprite_get_width(_sprite);
var _spriteH = sprite_get_height(_sprite);
draw_sprite(_sprite, 0, _x, _y);

// Text. Vertically center against the sprite's midpoint, then restore the default alignment
var _gap = 8;
var _text = string(coins);

draw_set_font(fntGeneral);
draw_set_valign(fa_middle);

var _textX = _x + _spriteW + _gap;
var _textY = _y + (_spriteH / 2);
draw_text(_textX, _textY, _text);

draw_set_valign(fa_top);
