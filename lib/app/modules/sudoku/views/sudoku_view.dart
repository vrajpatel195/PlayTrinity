import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/sudoku_controller.dart';
import '../models/cell_model.dart';

// ─── SudokuView ──────────────────────────────────────────────────────────────

class SudokuView extends GetView<SudokuController> {
  const SudokuView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Obx(
                  ()=> BoardWidget(
                        cells: controller.cells.value,
                        selectedIndex: controller.selectedIndex.value,
                        onCellTap: controller.selectCell,
                      ),
                ),
              ),
            ),
             NumberPadWidget(
                  isDigitVisible: controller.isDigitVisible,
                  onDigitTap: controller.enterDigit,
                  onErase: controller.eraseDigit,
                ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─── BoardWidget ─────────────────────────────────────────────────────────────

class BoardWidget extends StatelessWidget {
  final List<CellModel> cells;
  final int? selectedIndex;
  final void Function(int) onCellTap;

  const BoardWidget({
    super.key,
    required this.cells,
    required this.selectedIndex,
    required this.onCellTap,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 9,
        ),
        itemCount: 81,
        itemBuilder: (context, index) {
          final row = index ~/ 9;
          final col = index % 9;

          final borderSide = BorderSide(color: Colors.black, width: 0.5);
          final thickSide = BorderSide(color: Colors.black, width: 2.0);

          final border = Border(
            top: row % 3 == 0 ? thickSide : borderSide,
            left: col % 3 == 0 ? thickSide : borderSide,
            bottom: row == 8 ? thickSide : borderSide,
            right: col == 8 ? thickSide : borderSide,
          );

          return GestureDetector(
            onTap: () => onCellTap(index),
            child: Container(
              decoration: BoxDecoration(border: border),
              child: CellWidget(
                cell: cells[index],
                isSelected: selectedIndex == index,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── CellWidget ──────────────────────────────────────────────────────────────

class CellWidget extends StatelessWidget {
  final CellModel cell;
  final bool isSelected;

  const CellWidget({
    super.key,
    required this.cell,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    Color? bgColor;
    if (isSelected) {
      bgColor = Colors.blue.shade100;
    } else if (cell.isPreFilled) {
      bgColor = Colors.grey.shade200;
    }

    TextStyle? textStyle;
    if (cell.isPreFilled) {
      textStyle = const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 18,
        color: Colors.black87,
      );
    } else {
      textStyle = TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 18,
        color: Colors.blue.shade800,
      );
    }

    return Container(
      color: bgColor,
      alignment: Alignment.center,
      child: cell.value != null
          ? Text('${cell.value}', style: textStyle)
          : const SizedBox.shrink(),
    );
  }
}

// ─── NumberPadWidget ─────────────────────────────────────────────────────────

class NumberPadWidget extends StatelessWidget {
  final bool Function(int) isDigitVisible;
  final void Function(int) onDigitTap;
  final VoidCallback onErase;

  const NumberPadWidget({
    super.key,
    required this.isDigitVisible,
    required this.onDigitTap,
    required this.onErase,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (int digit = 1; digit <= 9; digit++)
            Visibility(
              visible: isDigitVisible(digit),
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: _DigitButton(
                digit: digit,
                onTap: () => onDigitTap(digit),
              ),
            ),
          _EraseButton(onTap: onErase),
        ],
      ),
    );
  }
}

// ─── DigitButton ─────────────────────────────────────────────────────────────

class _DigitButton extends StatelessWidget {
  final int digit;
  final VoidCallback onTap;

  const _DigitButton({required this.digit, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.blue.shade300),
        ),
        child: Text(
          '$digit',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ─── EraseButton ─────────────────────────────────────────────────────────────

class _EraseButton extends StatelessWidget {
  final VoidCallback onTap;

  const _EraseButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.red.shade300),
        ),
      ),
    );
  }
 
}

