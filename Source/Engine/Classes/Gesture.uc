class Gesture extends Object
    native;

var array<Vector> Points;
var array<int> Segments;

// Export UGesture::execCompareGesture(FFrame&, void* const)
native(426) final function float CompareGesture(array<Vector> InMousePoints, float fAccuracy);

// Export UGesture::execCompareGesturePoint(FFrame&, void* const)
native(427) final function float CompareGesturePoint(Vector InMousePoint, float fAccuracy);
