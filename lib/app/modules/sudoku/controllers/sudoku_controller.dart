import 'package:get/get.dart';
import '../models/cell_model.dart';

class SudokuController extends GetxController {
  // A valid partial Sudoku puzzle (null = empty cell)
  static const List<int?> _puzzle = [
    5, 3, null, null, 7, null, null, null, null,
    6, null, null, 1, 9, 5, null, null, null,
    null, 9, 8, null, null, null, null, 6, null,
    8, null, null, null, 6, null, null, null, 3,
    4, null, null, 8, null, 3, null, null, 1,
    7, null, null, null, 2, null, null, null, 6,
    null, 6, null, null, null, null, 2, 8, null,
    null, null, null, 4, 1, 9, null, null, 5,
    null, null, null, null, 8, null, null, 7, 9,
  ];

  // Task 3.1: State
RxList<CellModel> cells = <CellModel>[].obs;
  final Rxn<int> selectedIndex = Rxn<int>();
  final RxMap<int, int> usageCounts = <int, int>{
    1: 0, 2: 0, 3: 0, 4: 0, 5: 0,
    6: 0, 7: 0, 8: 0, 9: 0,
  }.obs;

  SudokuController() {
    // Seed cells from puzzle
    cells = List.generate(81, (i) {
      final v = _puzzle[i];
      return CellModel(index: i, isPreFilled: v != null, value: v);
    }).obs;

    // Initialize usageCounts from pre-filled values
    for (final cell in cells) {
      if (cell.value != null) {
        usageCounts[cell.value!] = (usageCounts[cell.value!] ?? 0) + 1;
      }
    }
  }

  // Task 3.2: Select a cell
  void selectCell(int index) {
    if (cells[index].isPreFilled) return;
    selectedIndex.value = index;
  }

  // Task 3.3: Enter a digit into the selected cell
  void enterDigit(int digit) {
    if (selectedIndex.value == null) return;
    if ((usageCounts[digit] ?? 0) >= 9) return;

    final idx = selectedIndex.value!;
    final cell = cells[idx];

    // Decrement old digit's count if cell had a value
    if (cell.value != null) {
      usageCounts[cell.value!] = (usageCounts[cell.value!] ?? 1) - 1;
    }

    cells[idx] = cell.copyWith(value: digit);
    usageCounts[digit] = (usageCounts[digit] ?? 0) + 1;
  }

  // Task 3.4: Erase the digit from the selected cell
  void eraseDigit() {
    if (selectedIndex.value == null) return;

    final idx = selectedIndex.value!;
    final cell = cells[idx];

    if (cell.value == null) return;

    usageCounts[cell.value!] = (usageCounts[cell.value!] ?? 1) - 1;
    cells[idx] = cell.copyWith(clearValue: true);
  }

  // Task 3.5: Check if a digit button should be visible
  bool isDigitVisible(int digit) {
    return (usageCounts[digit] ?? 0) < 9;
  }
}
