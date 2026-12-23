class Points {
  final int value;

  const Points._(this.value);

  factory Points(int value) {
    if (value < 0) {
      throw ArgumentError('Points cannot be negative');
    }
    return Points._(value);
  }

  static const zero = Points._(0);

  Points operator +(Points other) {
    return Points(value + other.value);
  }

  Points operator -(Points other) {
    return Points(value - other.value);
  }

  bool canAfford(Points cost) {
    return cost.value <= value;
  }

  @override
  bool operator ==(Object other) {
    return other is Points && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => '$value pts';
}
