import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:playtrinity/app/modules/sudoku/controllers/sudoku_controller.dart';
import 'package:playtrinity/app/modules/sudoku/models/cell_model.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  group('SudokuController', () {
    test('board initializes with exactly 81 cells', () {
      final controller = SudokuController();
      expect(controller.cells.length, 81);
    });

    test('pre-filled cells are not selectable', () {
      final controller = SudokuController();
      // Find a pre-filled cell
      final preFilledIndex =
          controller.cells.indexWhere((c) => c.isPreFilled);
      expect(preFilledIndex, isNot(-1));
      controller.selectCell(preFilledIndex);
      expect(controller.selectedIndex.value, isNull);
    });

    test('usageCounts initialized correctly from hardcoded puzzle', () {
      final controller = SudokuController();
      // Count manually from cells
      final Map<int, int> expected = {};
      for (final cell in controller.cells) {
        if (cell.value != null) {
          expected[cell.value!] = (expected[cell.value!] ?? 0) + 1;
        }
      }
      for (int d = 1; d <= 9; d++) {
        expect(controller.usageCounts[d], expected[d] ?? 0,
            reason: 'usageCounts[$d] mismatch');
      }
    });

    test('enterDigit is a no-op when no cell is selected', () {
      final controller = SudokuController();
      final countsBefore = Map<int, int>.from(controller.usageCounts);
      controller.enterDigit(5);
      expect(controller.usageCounts, countsBefore);
    });

    test('eraseDigit is a no-op when no cell is selected', () {
      final controller = SudokuController();
      final cellsBefore = List<CellModel>.from(controller.cells);
      controller.eraseDigit();
      for (int i = 0; i < 81; i++) {
        expect(controller.cells[i].value, cellsBefore[i].value);
      }
    });

    test('eraseDigit is a no-op on an empty cell', () {
      final controller = SudokuController();
      // Find an editable empty cell
      final emptyIndex = controller.cells
          .indexWhere((c) => !c.isPreFilled && c.value == null);
      expect(emptyIndex, isNot(-1));
      controller.selectCell(emptyIndex);
      final countsBefore = Map<int, int>.from(controller.usageCounts);
      controller.eraseDigit();
      expect(controller.usageCounts, countsBefore);
      expect(controller.cells[emptyIndex].value, isNull);
    });

    test('isDigitVisible returns false when count == 9, true when count < 9',
        () {
      final controller = SudokuController();
      // All digits in the initial puzzle have count < 9, so all should be visible
      for (int d = 1; d <= 9; d++) {
        final count = controller.usageCounts[d] ?? 0;
        expect(controller.isDigitVisible(d), count < 9);
      }
    });
  });
}
