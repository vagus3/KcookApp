/// models/nutrition_info.dart
/// 커밋용 주석 추가
class NutritionInfo {
/// [NutritionInfo] 생성자
  NutritionInfo({
    required this.score,
    required this.status,
    required this.nutrients,
    required this.inflammatoryIndex,
    required this.glycemicLoadIndex,
  });

  /// 영양 점수
  final double score;
  /// 영양 상태
  final String status;
  /// 영양소 목록
  final List<NutrientItem> nutrients;
  /// 염증 지수
  final String inflammatoryIndex;
  /// 혈당 부하 지수
  final String glycemicLoadIndex;
}
/// models/nutrient_item.dart
class NutrientItem {
/// [NutrientItem] 생성자
  NutrientItem({
    required this.name,
    required this.value,
    required this.percentage,
  });

/// 영양소의 이름
  final String name;
///  영양소의 값
  final String value;
/// 영양소의 백분율 값
  final int percentage;
}
