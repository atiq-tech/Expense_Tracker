import 'package:expense_tracker/widgets/common_mycard.dart';
import 'package:flutter/material.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
            CommonMyCard(
              title: "📊 Transaction",
              subTitle: "Screen 3",
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 const SizedBox(height: 20),
              const Text(
                "Filter by Period",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            
              const SizedBox(height: 12),
            
              Row(
                children: [
                  _filterButton("Week", 0),
                  _filterButton("Month", 1),
                  _filterButton("Year", 2),
                ],
              ),
            
              const SizedBox(height: 20),
              Container(
                height: 220,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _bar("Food", 160, const Color(0xFFE53935)),
                    _bar("Trans", 120, const Color(0xFF3F6ED5)),
                    _bar("Shop", 100, const Color(0xFF7E57C2)),
                    _bar("Bills", 140, const Color(0xFFF39C12)),
                    _bar("Other", 90, const Color(0xFF2ECC71)),
                  ],
                ),
              ),
            
              const SizedBox(height: 24),
              const Text(
                "Top Categories",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
          
              _categoryTile(
                title: "Food & Dining",
                amount: "৳3,450",
                bgColor: const Color(0xFFFFF3C4),
                textColor: const Color(0xFFB26A00),
              ),
            
              _categoryTile(
                title: "Transportation",
                amount: "৳2,100",
                bgColor: const Color(0xFFE3EEFF),
                textColor: const Color(0xFF2F5FD0),
              ),
            
              _categoryTile(
                title: "Shopping",
                amount: "৳1,800",
                bgColor: const Color(0xFFFFE8F0),
                textColor: const Color(0xFFC2185B),
              ),
            ])),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Filter Button
  Widget _filterButton(String text, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selectedIndex == index
              ? const Color(0xFF6C63FF)
              : const Color(0xFFF1F3F6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selectedIndex == index ? Colors.white : Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// 🔹 Bar Widget
  Widget _bar(String label, double height, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 30,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  /// 🔹 Category Tile
  Widget _categoryTile({
    required String title,
    required String amount,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
