import 'package:bank_app/main_screen/home_widget.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StatisticWidget extends StatelessWidget {
  StatisticWidget({super.key});

  // Данные (пример): значения баланса по периодам.
  // Важно: double, потому что FlSpot принимает double.
  final List<double> balance = [1100, 2200, 2000, 1509, 2000, 800];

  @override
  Widget build(BuildContext context) {
    // 1) Превращаем список чисел в список точек (x,y).
    // x = индекс точки (0,1,2...)
    // y = значение balance[i]
    final spots = List.generate(
      balance.length,
      (i) => FlSpot(i.toDouble(), balance[i]),
    );

    // 2) Находим минимум/максимум, чтобы задать границы графика по Y.
    // reduce пробегает по списку и выбирает min/max.
    final minValue = balance.reduce((a, b) => a < b ? a : b);
    final maxValue = balance.reduce((a, b) => a > b ? a : b);

    // 3) minX/maxX — границы по X (индексы точек).
    // 0 .. length-1
    final minX = 0.0;
    final maxX = (balance.length - 1).toDouble();

    // 4) minY/maxY — границы по Y.
    // Делаем “воздух” (на 10% ниже/выше), чтобы линия не липла к краям.
    final minY = minValue * 0.9;
    final maxY = maxValue * 1.1;

    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListView(
        children: [
          // Карточка, внутри которой рисуется график
          Container(
            height:
                260, // фиксируем высоту, иначе LineChart может не отрисоваться
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF161622),
              borderRadius: BorderRadius.circular(16),
            ),

            // Сам график
            child: LineChart(
              LineChartData(
                // ====== Границы области графика ======
                minX: minX,
                maxX: maxX,
                minY: minY,
                maxY: maxY,

                // ====== Сетка и рамка ======
                gridData: FlGridData(
                  show: false, // сетку выключаем (чистый вид)
                ),
                borderData: FlBorderData(
                  show: false, // рамку вокруг графика выключаем
                ),

                // ====== Подписи осей ======
                titlesData: FlTitlesData(
                  // слева подписи выключаем
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  // справа подписи выключаем
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  // сверху подписи выключаем
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),

                  // снизу показываем подписи (месяцы)
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true, // включаем подписи снизу
                      reservedSize: 26, // место под текст, чтобы не обрезало
                      interval: 1, // подпись на каждом шаге (0,1,2,3...)
                      // getTitlesWidget отвечает за то, что рисовать для конкретного X
                      getTitlesWidget: (value, meta) {
                        const months = [
                          'Jan',
                          'Feb',
                          'Mar',
                          'Apr',
                          'May',
                          'Jun',
                          'Jul',
                          'Aug',
                          'Sep',
                          'Oct',
                          'Nov',
                          'Dec',
                        ];

                        // value — это значение X (например 0.0, 1.0, 2.0)
                        final i = value.toInt(); // превращаем X в индекс

                        // Защита: если индекс вылез за массив — ничего не рисуем
                        if (i < 0 || i >= balance.length) {
                          return const SizedBox.shrink();
                        }

                        // Возвращаем виджет подписи
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            months[i],
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.55),
                              fontSize: 12,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // ====== Touch (тап/перетаскивание) и Tooltip ======
                lineTouchData: LineTouchData(
                  enabled: true, // включаем обработку касаний
                  handleBuiltInTouches:
                      true, // fl_chart сам выбирает ближайшую точку

                  touchTooltipData: LineTouchTooltipData(
                    // скругление тултипа
                    tooltipBorderRadius: BorderRadius.circular(12),

                    // padding внутри тултипа
                    tooltipPadding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),

                    // Что показывать в тултипе для “задетых” точек
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((s) {
                        // s.y — значение точки по Y
                        return LineTooltipItem(
                          '\$${s.y.toStringAsFixed(0)}',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),

                // ====== Линии (можно несколько) ======
                lineBarsData: [
                  LineChartBarData(
                    spots: spots, // наши точки

                    isCurved: true, // делаем линию плавной (сглаженной)
                    barWidth: 4, // толщина линии
                    isStrokeCapRound: true, // округление концов линии
                    // ====== Точки на линии ======
                    dotData: FlDotData(
                      show: true, // показываем точки
                      getDotPainter: (spot, percent, barData, index) {
                        // Рисуем точку как кружок с обводкой
                        return FlDotCirclePainter(
                          radius: 3.5, // размер кружка
                          strokeWidth: 2, // толщина обводки
                          strokeColor: Colors.white.withOpacity(0.9),
                          color: const Color(0xFF0066FF), // цвет точки
                        );
                      },
                    ),

                    // ====== Заливка под линией ======
                    belowBarData: BarAreaData(
                      show: true, // включаем заливку
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF0066FF).withOpacity(0.35),
                          const Color(0xFF0066FF).withOpacity(0.00),
                        ],
                      ),
                    ),

                    // ====== Градиент самой линии ======
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6AA9FF), Color(0xFF0066FF)],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/apple.svg',
            title: 'Apple',
            subtitle: 'Entertainment',
            price: '- \$5.99',
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/spotify.svg',
            title: 'Spotify',
            subtitle: 'Music',
            price: '- \$12.50',
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/transfer.svg',
            title: 'Money Transfer',
            subtitle: 'Transaction',
            price: '\$300',
          ),
          SizedBox(height: 10),
          TransactionWidget(
            svgImage: 'images/icons/korzina.svg',
            title: 'Grocery',
            subtitle: 'Shopping',
            price: '- \$80',
          ),
        ],
      ),
    );
  }
}
