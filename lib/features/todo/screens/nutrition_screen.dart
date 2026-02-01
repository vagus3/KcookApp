import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/features/todo/controllers/nutrition_controller.dart';
import 'package:template/features/todo/models/nutrition_model.dart';

///커밋용 주석 추가

///영양 정보 표시 및 관련 상호작용을 처리하는 [NutritionScreen] 클래스.
class NutritionScreen extends ConsumerWidget {
  ///영양 정보 페이지를 생성
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nutritionData = ref.watch(nutritionProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 탭 바
            _buildTabBar(),
            
            // 점수 섹션
            _buildScoreSection(nutritionData),
            
            const SizedBox(height: 24),
            
            // 영양소 섹션
            _buildNutrientSection(nutritionData),
            
            const SizedBox(height: 24),
            
            // 지수 섹션
            _buildIndexSection(nutritionData),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _TabItem(text: '처음', isActive: true),
          SizedBox(width: 16),
          _TabItem(text: '이전느낌', isActive: false),
          SizedBox(width: 16),
          _TabItem(text: '그외마늘', isActive: false),
        ],
      ),
    );
  }

  Widget _buildScoreSection(NutritionInfo data) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 배터리 아이콘
              _BatteryIndicator(level: data.score / 10),
              const SizedBox(width: 16),
              // 점수
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${data.score}',
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00D9A3),
                      ),
                    ),
                    const TextSpan(
                      text: '/10',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Text(
                data.status,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            '평점',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientSection(NutritionInfo data) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '1일별 기준 영양성분',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  '모든 영양소',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...data.nutrients.map((nutrient) => _NutrientRow(nutrient: nutrient)),
          const SizedBox(height: 8),
          const Text(
            '*백분율은 기준치 약 2,000 칼로리를 기준으로 합니다',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndexSection(NutritionInfo data) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          _IndexRow(
            title: '최영 지수',
            value: data.inflammatoryIndex,
            emoji: '😊',
            color: const Color(0xFFFFD700),
          ),
          const SizedBox(height: 12),
          _IndexRow(
            title: '혈당 부하 지수',
            value: data.glycemicLoadIndex,
            emoji: '😊',
            color: const Color(0xFF00D9A3),
          ),
        ],
      ),
    );
  }
}

// 탭 아이템 위젯
class _TabItem extends StatelessWidget {
  const _TabItem({required this.text, required this.isActive});
  final String text;
  final bool isActive;


  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16,
        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        color: isActive ? Colors.black : Colors.grey,
      ),
    );
  }
}

// 배터리 표시 위젯
class _BatteryIndicator extends StatelessWidget {
  const _BatteryIndicator({required this.level});
  final double level;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 48,
      child: CustomPaint(
        painter: _BatteryPainter(level: level),
      ),
    );
  }
}

class _BatteryPainter extends CustomPainter {
  _BatteryPainter({required this.level});
  final double level;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D9A3)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = const Color(0xFF00D9A3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // 배터리 본체
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 4, size.width, size.height - 4),
      const Radius.circular(4),
    );
    canvas.drawRRect(bodyRect, borderPaint);

    // 배터리 충전량
    final fillHeight = (size.height - 8) * level;
    final fillRect = Rect.fromLTWH(
      2,
      size.height - fillHeight - 2,
      size.width - 4,
      fillHeight,
    );
    canvas.drawRect(fillRect, paint);

    // 배터리 상단 캡
    final capRect = Rect.fromLTWH(size.width * 0.3, 0, size.width * 0.4, 4);
    canvas.drawRect(capRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// 영양소 행 위젯
class _NutrientRow extends StatelessWidget {
  const _NutrientRow({required this.nutrient});
  final NutrientItem nutrient;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              nutrient.name,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              nutrient.value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 50,
            child: Text(
              '${nutrient.percentage}%',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 지수 행 위젯
class _IndexRow extends StatelessWidget {

  const _IndexRow({
    required this.title,
    required this.value,
    required this.emoji,
    required this.color,
  });

  final String title;
  final String value;
  final String emoji;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const Spacer(),
          const Text(
            '정보',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
