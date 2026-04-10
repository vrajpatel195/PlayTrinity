class CellModel {
  final int index;       // 0–80, row-major order
  final bool isPreFilled;
  final int? value;      // null = empty, 1–9 = digit

  const CellModel({
    required this.index,
    required this.isPreFilled,
    this.value,
  });

  CellModel copyWith({
    int? index,
    bool? isPreFilled,
    int? value,
    bool clearValue = false,
  }) {
    return CellModel(
      index: index ?? this.index,
      isPreFilled: isPreFilled ?? this.isPreFilled,
      value: clearValue ? null : (value ?? this.value),
    );
  }
}
