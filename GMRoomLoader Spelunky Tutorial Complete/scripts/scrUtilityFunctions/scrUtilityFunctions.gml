
/// @desc Returns a random element from the given array.
/// @param {Array} array The array to pick from.
/// @returns {Any}
function ArrayGetRandom(_array) {
	return _array[irandom(array_length(_array) - 1)];
}
