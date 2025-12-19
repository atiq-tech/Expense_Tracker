
import 'package:expense_tracker/widgets/common_mycard.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           CommonMyCard(
              title: "🏠 Dashboard",
              subTitle: "Screen 1",
            ),
            const SizedBox(height: 16),
            Container(
              height: 145,
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(255, 225, 243, 239)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Total Balance",style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 94, 167, 209))),
                  SizedBox(height: 18),
                  Text("৳45,250", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 105,
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                Expanded(
                  flex: 1,
                  child: Container(
                  height: 105,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 255, 223, 223)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Expense",style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 207, 69, 69))),
                      SizedBox(height: 10),
                      Text("৳12,500", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 94, 31, 28))),
                    ],
                  ),
                                ),
                ),
              SizedBox(width: 15),
              Expanded(
                flex: 1,
                child: Container(
                  height: 105,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 192, 255, 244)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Income",style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 59, 168, 135))),
                      SizedBox(height: 10),
                      Text("৳57,750", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 39, 116, 103))),
                    ],
                  ),
                ),
              ),
              ],),
            ),
            const SizedBox(height: 16),
            Container(
                  height: 85,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 226, 231, 252)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Groceries",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 73, 73, 73))),
                          SizedBox(height: 5),
                          Text("12 Dec 2025", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,color: Color.fromARGB(255, 175, 175, 175))),
                        ],
                      ),
                      Text("-৳850",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 199, 49, 38))),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                 Container(
                  height: 85,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 226, 231, 252)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Salary",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 80, 80, 80))),
                          SizedBox(height: 5),
                          Text("10 Dec 2025", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,color: Color.fromARGB(255, 175, 175, 175))),
                        ],
                      ),
                      Text("+৳45,000",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 55, 136, 58))),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
