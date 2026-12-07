import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../library/presentation/library_shelf.dart';
import 'child_age_presets.dart';

/// Nhóm ô chọn tuổi (6–10), tháng/năm sinh tuỳ chọn và (tuỳ chọn) lớp 1–5, theo web
/// CreateChildWizard / ProfileTab. Dùng chung cho wizard tạo bé và popup sửa bé.
class ChildAgeFields extends StatelessWidget {
  const ChildAgeFields({
    super.key,
    required this.age,
    required this.birthMonth,
    required this.birthYear,
    required this.onAgeChanged,
    required this.onBirthChanged,
    this.grade,
    this.onGradeChanged,
  });

  final int? age;
  final int? birthMonth;
  final int? birthYear;
  final ValueChanged<int> onAgeChanged;
  final void Function(int? month, int? year) onBirthChanged;

  /// Lớp đang chọn; chỉ hiện ô chọn lớp khi [onGradeChanged] khác null.
  final int? grade;
  final ValueChanged<int?>? onGradeChanged;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final label = Theme.of(context).textTheme.titleSmall?.copyWith(
      fontFamily: 'Nunito',
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: tt.text,
    );
    final years = birthYearOptions();
    // Năm đã lưu có thể nằm ngoài danh sách (bé lớn lên): vẫn hiện để không mất dữ liệu.
    final yearItems = [
      if (birthYear != null && !years.contains(birthYear)) birthYear!,
      ...years,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Tuổi của bé', style: label),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final n in kChildAges)
              libraryChip(
                context,
                label: '$n tuổi',
                selected: age == n,
                onSelected: () => onAgeChanged(n),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Text('Tháng và năm sinh (không bắt buộc)', style: label),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _BirthDropdown(
                semantic: 'Tháng sinh',
                hint: 'Tháng',
                value: birthMonth,
                items: [for (var m = 1; m <= 12; m++) m],
                labelOf: (m) => 'Tháng $m',
                onChanged: (m) => onBirthChanged(m, birthYear),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _BirthDropdown(
                semantic: 'Năm sinh',
                hint: 'Năm',
                value: birthYear,
                items: yearItems,
                labelOf: (y) => '$y',
                // Bỏ năm thì bỏ luôn tháng, như web (tháng đơn lẻ không có nghĩa).
                onChanged: (y) => onBirthChanged(y == null ? null : birthMonth, y),
              ),
            ),
          ],
        ),
        if (onGradeChanged != null) ...[
          const SizedBox(height: 20),
          Text('Bé đang học lớp mấy? (không bắt buộc)', style: label),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final g in kSchoolGrades)
                libraryChip(
                  context,
                  label: 'Lớp $g',
                  selected: grade == g,
                  // Bấm lại lớp đang chọn để bỏ chọn.
                  onSelected: () => onGradeChanged!(grade == g ? null : g),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _BirthDropdown extends StatelessWidget {
  const _BirthDropdown({
    required this.semantic,
    required this.hint,
    required this.value,
    required this.items,
    required this.labelOf,
    required this.onChanged,
  });

  final String semantic;
  final String hint;
  final int? value;
  final List<int> items;
  final String Function(int) labelOf;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(TtRadius.md),
      borderSide: BorderSide(color: tt.line2, width: 1.5),
    );
    return Semantics(
      label: semantic,
      child: DropdownButtonFormField<int?>(
        initialValue: value,
        // Đổi giá trị từ ngoài (vd. bỏ năm) thì ô phải dựng lại theo.
        key: ValueKey('$semantic-$value'),
        isExpanded: true,
        dropdownColor: tt.panel,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: tt.text),
        decoration: InputDecoration(
          filled: true,
          fillColor: tt.panel,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: BorderSide(color: tt.primary, width: 2),
          ),
        ),
        hint: Text(hint, style: TextStyle(color: tt.muted)),
        items: [
          DropdownMenuItem<int?>(value: null, child: Text(hint)),
          for (final v in items)
            DropdownMenuItem<int?>(value: v, child: Text(labelOf(v))),
        ],
        onChanged: onChanged,
      ),
    );
  }
}
