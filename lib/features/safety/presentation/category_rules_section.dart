import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/theme/tt_radius.dart';
import '../../../models/content_category_dto.dart';
import '../../../models/safety_policy_dto.dart';

/// Nhóm danh mục nội dung (cột `group` backend trả về), theo thứ tự hiển thị như web CATEGORY_GROUPS.
const List<({String id, String label, IconData icon})> kCategoryGroups = [
  (id: 'Genre', label: 'Thể loại', icon: Icons.menu_book_rounded),
  (id: 'LifeValue', label: 'Giá trị và kỹ năng sống', icon: Icons.favorite_rounded),
  (id: 'Learning', label: 'Học tập', icon: Icons.school_rounded),
  (id: 'SafetyWarning', label: 'Cảnh báo an toàn', icon: Icons.shield_rounded),
];

/// Chia danh mục theo nhóm, giữ thứ tự trong nhóm. Danh mục thiếu hoặc lạ nhóm vào "Khác" ở cuối; nhóm rỗng bị bỏ.
List<({String id, String label, IconData icon, List<ContentCategoryDto> items})>
groupCategories(List<ContentCategoryDto> cats) {
  final known = kCategoryGroups.map((g) => g.id).toSet();
  final sections = [
    for (final g in kCategoryGroups)
      (
        id: g.id,
        label: g.label,
        icon: g.icon,
        items: cats.where((c) => c.group == g.id).toList(),
      ),
    (
      id: 'Other',
      label: 'Khác',
      icon: Icons.label_rounded,
      items: cats.where((c) => c.group == null || !known.contains(c.group)).toList(),
    ),
  ];
  return sections.where((s) => s.items.isNotEmpty).toList();
}

/// Quy tắc của một chủ đề: null = chưa chọn. Mức cũ (Restricted) coi là Chặn cho an toàn, như web.
String? ruleOf(List<SafetyCategoryRuleDto> rules, int id) {
  for (final r in rules) {
    if (r.contentCategoryId == id) {
      return r.rule == 'Allowed' ? 'Allowed' : 'Blocked';
    }
  }
  return null;
}

/// Bấm đúng quy tắc đang chọn thì bỏ chọn (xoá rule), khác thì đặt quy tắc đó.
List<SafetyCategoryRuleDto> toggleCategoryRule(
  List<SafetyCategoryRuleDto> rules,
  int id,
  String rule,
) {
  final rest = rules.where((r) => r.contentCategoryId != id).toList();
  if (ruleOf(rules, id) == rule) return rest;
  return [...rest, SafetyCategoryRuleDto(contentCategoryId: id, rule: rule)];
}

/// Đặt cả nhóm một quy tắc; nhóm đã đủ quy tắc đó thì bấm lại để bỏ chọn cả nhóm.
List<SafetyCategoryRuleDto> setGroupRule(
  List<SafetyCategoryRuleDto> rules,
  List<int> ids,
  String rule,
) {
  final clear = ids.every((id) => ruleOf(rules, id) == rule);
  final rest = rules.where((r) => !ids.contains(r.contentCategoryId)).toList();
  if (clear) return rest;
  return [
    ...rest,
    for (final id in ids) SafetyCategoryRuleDto(contentCategoryId: id, rule: rule),
  ];
}

/// Chủ đề nội dung: mỗi chủ đề 3 trạng thái (chưa chọn / Cho phép / Chặn), gom theo nhóm (theo web CategoryRules).
/// Không chọn "Cho phép" nào thì mọi chủ đề không bị chặn đều được phép; chọn ít nhất 1 thì truyện chỉ nằm trong các chủ đề đó.
class CategoryRulesSection extends StatefulWidget {
  const CategoryRulesSection({
    super.key,
    required this.categories,
    required this.rules,
    required this.onChanged,
    this.enabled = true,
  });

  final List<ContentCategoryDto> categories;
  final List<SafetyCategoryRuleDto> rules;
  final ValueChanged<List<SafetyCategoryRuleDto>> onChanged;
  final bool enabled;

  @override
  State<CategoryRulesSection> createState() => _CategoryRulesSectionState();
}

class _CategoryRulesSectionState extends State<CategoryRulesSection> {
  // Nhóm Thể loại mở sẵn như web; các nhóm còn lại gập lại cho gọn.
  final Set<String> _open = {'Genre'};

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final cats = widget.categories;
    final rules = widget.rules;
    final allowed = cats.where((c) => ruleOf(rules, c.id) == 'Allowed').length;
    final blocked = cats.where((c) => ruleOf(rules, c.id) == 'Blocked').length;
    // Có ít nhất 1 "Cho phép" thì Backend chỉ cho đọc các chủ đề đã cho phép: chủ đề chưa chọn cũng bị chặn.
    final limited = allowed > 0;
    final implied = limited ? cats.length - allowed - blocked : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: limited
              ? BoxDecoration(
                  color: tt.gold.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(TtRadius.md),
                  border: Border.all(color: tt.goldDeep),
                )
              : null,
          child: Text(
            !limited
                ? 'Bé được đọc mọi chủ đề, trừ chủ đề bạn bấm Chặn.'
                : 'Bé chỉ được đọc $allowed chủ đề đã Cho phép. $implied chủ đề chưa chọn (chữ mờ) cũng bị chặn. Muốn chỉ chặn vài chủ đề, hãy bỏ hết Cho phép.',
            style: limited
                ? textTheme.bodyMedium?.copyWith(color: tt.text, fontWeight: FontWeight.w600)
                : textTheme.bodySmall?.copyWith(color: tt.muted),
          ),
        ),
        if (allowed > 0 || blocked > 0) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (allowed > 0)
                  _TallyPill(
                    icon: Icons.check_rounded,
                    text: 'Cho phép $allowed',
                    color: tt.primaryStrong,
                  ),
                if (blocked > 0)
                  _TallyPill(
                    icon: Icons.block_rounded,
                    text: 'Chặn $blocked',
                    color: tt.danger,
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 8),
        for (final g in groupCategories(cats))
          _buildGroup(context, g),
      ],
    );
  }

  Widget _buildGroup(
    BuildContext context,
    ({String id, String label, IconData icon, List<ContentCategoryDto> items}) g,
  ) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final rules = widget.rules;
    final open = _open.contains(g.id);
    final ids = [for (final c in g.items) c.id];
    final allowed = ids.where((id) => ruleOf(rules, id) == 'Allowed').length;
    final blocked = ids.where((id) => ruleOf(rules, id) == 'Blocked').length;
    // Cho phép cả nhóm "Cảnh báo an toàn" bằng một cú bấm dễ bật nhầm nội dung nhạy cảm: nhóm này chỉ cho phép từng chủ đề.
    final canAllowAll = g.id != 'SafetyWarning';
    final limited = widget.categories.any((c) => ruleOf(rules, c.id) == 'Allowed');
    final implied = limited ? ids.length - allowed - blocked : 0;
    final summary = [
      '${g.items.length} chủ đề',
      if (allowed > 0) 'cho phép $allowed',
      if (blocked > 0) 'chặn $blocked',
      if (implied > 0) 'chưa chọn $implied (bị chặn)',
    ].join(' · ');

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: tt.panel.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(TtRadius.md),
        border: Border.all(color: tt.line2, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(TtRadius.md),
            onTap: () => setState(() {
              open ? _open.remove(g.id) : _open.add(g.id);
            }),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  Icon(g.icon, size: 22, color: tt.goldDeep),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          g.label,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: tt.text,
                          ),
                        ),
                        Text(
                          summary,
                          style: textTheme.bodySmall?.copyWith(color: tt.muted),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    open
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: tt.muted,
                  ),
                ],
              ),
            ),
          ),
          if (open) ...[
            if (widget.enabled)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    if (canAllowAll)
                      _BulkButton(
                        label: 'Cho phép cả nhóm',
                        color: tt.primaryStrong,
                        pressed: ids.every((id) => ruleOf(rules, id) == 'Allowed'),
                        onPressed: () => widget.onChanged(
                          setGroupRule(rules, ids, 'Allowed'),
                        ),
                      ),
                    _BulkButton(
                      label: 'Chặn cả nhóm',
                      color: tt.danger,
                      pressed: ids.every((id) => ruleOf(rules, id) == 'Blocked'),
                      onPressed: () => widget.onChanged(
                        setGroupRule(rules, ids, 'Blocked'),
                      ),
                    ),
                  ],
                ),
              ),
            for (final c in g.items) _buildRow(context, c),
            const SizedBox(height: 4),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, ContentCategoryDto category) {
    final tt = context.tt;
    final rule = ruleOf(widget.rules, category.id);
    final isBlocked = rule == 'Blocked';
    // Chưa chọn mà đang "chỉ cho phép" thì cũng bị chặn: chữ mờ, gạch ngang.
    final implied = rule == null &&
        widget.categories.any((c) => ruleOf(widget.rules, c.id) == 'Allowed');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      // Tên chủ đề và nút chọn cùng một hàng cho danh sách gọn.
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              category.displayName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: implied ? tt.muted : tt.text,
                decoration: implied ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Flexible: màn hẹp thì nút tự thu nhỏ, không tràn.
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment<String>(value: 'Allowed', label: Text('Cho phép')),
                  ButtonSegment<String>(value: 'Blocked', label: Text('Chặn')),
                ],
                // Cho phép rỗng: bấm lại mục đang chọn là bỏ chọn (xoá rule).
                emptySelectionAllowed: true,
                selected: rule == null ? <String>{} : {rule},
                showSelectedIcon: false,
                onSelectionChanged: widget.enabled
                    ? (sel) => widget.onChanged(
                        toggleCategoryRule(
                          widget.rules,
                          category.id,
                          sel.isEmpty ? rule! : sel.first,
                        ),
                      )
                    : null,
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return isBlocked
                          ? tt.danger.withValues(alpha: 0.15)
                          : tt.primaryStrong;
                    }
                    return null;
                  }),
                  foregroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return isBlocked ? tt.danger : Colors.white;
                    }
                    return tt.text;
                  }),
                  side: WidgetStateProperty.all(
                    BorderSide(color: tt.line2),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TallyPill extends StatelessWidget {
  const _TallyPill({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(TtRadius.full),
        border: Border.all(color: color, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _BulkButton extends StatelessWidget {
  const _BulkButton({
    required this.label,
    required this.color,
    required this.pressed,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final bool pressed;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        visualDensity: VisualDensity.compact,
        foregroundColor: color,
        backgroundColor: pressed ? color.withValues(alpha: 0.15) : null,
        side: BorderSide(color: color, width: pressed ? 2 : 1.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(TtRadius.full),
        ),
      ),
      child: Text(label, maxLines: 1),
    );
  }
}
