import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/children/presentation/child_age_presets.dart';

void main() {
  test('ageBandOfAge: 6–8 → Age_6_8, 9–10 → Age_9_10', () {
    expect(ageBandOfAge(6), 'Age_6_8');
    expect(ageBandOfAge(8), 'Age_6_8');
    expect(ageBandOfAge(9), 'Age_9_10');
    expect(ageBandOfAge(10), 'Age_9_10');
  });

  group('birthMatchesAge', () {
    final now = DateTime(2026, 6, 15);

    test('không nhập năm sinh thì luôn khớp', () {
      expect(birthMatchesAge(7, null, null, now), isTrue);
    });

    test('chênh tối đa 1 tuổi vẫn khớp', () {
      // Sinh 5/2019: 7 tuổi; chọn 8 tuổi vẫn trong ngưỡng.
      expect(birthMatchesAge(7, 2019, 5, now), isTrue);
      expect(birthMatchesAge(8, 2019, 5, now), isTrue);
    });

    test('chênh từ 2 tuổi trở lên thì không khớp', () {
      expect(birthMatchesAge(10, 2019, 5, now), isFalse);
      expect(birthMatchesAge(6, 2012, 1, now), isFalse);
    });

    test('thiếu tháng thì coi như đã qua sinh nhật', () {
      expect(ageFromBirth(2019, null, now), 7);
      expect(ageFromBirth(2019, 12, now), 6);
    });
  });

  test('birthYearOptions: năm nay − 5 lùi về năm nay − 11', () {
    final years = birthYearOptions(DateTime(2026, 1, 1));
    expect(years.first, 2021);
    expect(years.last, 2015);
    expect(years.length, 7);
  });

  test('childAgeLabel: có tuổi thì "X tuổi", không thì nhãn nhóm tuổi', () {
    expect(childAgeLabel(9, 'Age_9_10'), '9 tuổi');
    expect(childAgeLabel(null, 'Age_6_8'), '6–8 tuổi');
  });
}
