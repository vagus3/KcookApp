import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/features/todo/models/nutrition_model.dart';

/// 커밋용 주석 추가


/// 영양 정보([NutritionInfo])를 관리하는 [NutritionNotifier]의 프로바이더.
final nutritionProvider = NotifierProvider<NutritionNotifier, NutritionInfo>(
  NutritionNotifier.new,
);
/// 영양 정보([NutritionInfo])의 상태와 비즈니스 로직을 담당하는 [NutritionNotifier] 클래스.
class NutritionNotifier extends Notifier<NutritionInfo> {
  @override
  NutritionInfo build() => _initialData();

  static NutritionInfo _initialData() {
    return NutritionInfo(
      score: 8.5,
      status: '보통',
      inflammatoryIndex: '중간',
      glycemicLoadIndex: '낮음',
      nutrients: [
        NutrientItem(name: '탄수화물', value: '535.86', percentage: 27),
        NutrientItem(name: '지방', value: '16.07g', percentage: 26),
        NutrientItem(name: '탄수화물', value: '87.29g', percentage: 34),
        NutrientItem(name: '설탕', value: '4.95g', percentage: 6),
        NutrientItem(name: '단백질', value: '15.49g', percentage: 31),
        NutrientItem(name: '나트륨', value: '889.03mg', percentage: 44),
        NutrientItem(name: '섬유질', value: '16.99', percentage: 61),
      ],
    );
  }
}
