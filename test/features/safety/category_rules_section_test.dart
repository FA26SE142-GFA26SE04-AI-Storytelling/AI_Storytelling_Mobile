import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/safety/presentation/category_rules_section.dart';
import 'package:ai_storytelling_mobile/models/content_category_dto.dart';
import 'package:ai_storytelling_mobile/models/safety_policy_dto.dart';

SafetyCategoryRuleDto _r(int id, String rule) =>
    SafetyCategoryRuleDto(contentCategoryId: id, rule: rule);

const _cats = [
  ContentCategoryDto(
    id: 1,
    code: 'fantasy',
    displayName: 'Phiêu lưu',
    isActive: true,
    group: 'Genre',
  ),
  ContentCategoryDto(
    id: 2,
    code: 'animals',
    displayName: 'Động vật',
    isActive: true,
    group: 'Genre',
  ),
];

void main() {
  test('toggleCategoryRule: bấm lại quy tắc đang chọn thì xoá rule', () {
    var rules = toggleCategoryRule(const [], 1, 'Allowed');
    expect(ruleOf(rules, 1), 'Allowed');
    rules = toggleCategoryRule(rules, 1, 'Blocked');
    expect(ruleOf(rules, 1), 'Blocked');
    rules = toggleCategoryRule(rules, 1, 'Blocked');
    expect(rules, isEmpty);
    expect(ruleOf(rules, 1), isNull);
  });

  test('setGroupRule: đặt cả nhóm, đủ rồi thì bấm lại bỏ cả nhóm', () {
    var rules = setGroupRule([_r(1, 'Blocked'), _r(9, 'Allowed')], [1, 2], 'Allowed');
    expect(ruleOf(rules, 1), 'Allowed');
    expect(ruleOf(rules, 2), 'Allowed');
    expect(ruleOf(rules, 9), 'Allowed');
    rules = setGroupRule(rules, [1, 2], 'Allowed');
    expect(ruleOf(rules, 1), isNull);
    expect(ruleOf(rules, 9), 'Allowed');
  });

  test('ruleOf: mức cũ Restricted coi là Chặn', () {
    expect(ruleOf([_r(1, 'Restricted')], 1), 'Blocked');
  });

  testWidgets('Chủ đề chưa có rule không hiện đang chọn "Cho phép"; bấm lại để bỏ chọn', (
    tester,
  ) async {
    var rules = <SafetyCategoryRuleDto>[];
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => SingleChildScrollView(
              child: CategoryRulesSection(
                categories: _cats,
                rules: rules,
                onChanged: (r) => setState(() => rules = r),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Chưa giới hạn: mọi chủ đề không bị chặn đều được phép.'), findsOneWidget);
    final seg = tester.widget<SegmentedButton<String>>(
      find.byType(SegmentedButton<String>).first,
    );
    expect(seg.selected, isEmpty);

    await tester.tap(find.text('Cho phép').first);
    await tester.pumpAndSettle();
    expect(ruleOf(rules, 1), 'Allowed');
    expect(find.text('Cho phép 1'), findsOneWidget);

    await tester.tap(find.text('Cho phép').first);
    await tester.pumpAndSettle();
    expect(rules, isEmpty);
    expect(find.text('Cho phép 1'), findsNothing);
  });
}
