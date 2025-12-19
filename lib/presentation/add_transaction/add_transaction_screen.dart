
import 'package:expense_tracker/widgets/common_mycard.dart';
import 'package:flutter/material.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
   final List<String> categories = [
    "Category 1",
    "Category 2",
    "Category 3",
    "Category 4",
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CommonMyCard(
              title: "➕ Transaction",
              subTitle: "Screen 2",
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   SizedBox(height: 10),
                  const Text("Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.grey)),
                  Container(
                    height: 105,
                    width: double.infinity,
                    child: Row(
                      children: [
                      Expanded(
                        flex: 1,
                        child: Container(
                        height: 75,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(255, 231, 14, 14)),
                        child: Center(child: Text("Expense",style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 255, 255, 255)))),
                      ),
                      ),
                    SizedBox(width: 15),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 75,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(255, 235, 231, 231)),
                        child: Center(child: Text("Income",style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 92, 92, 92)))),
                      ),
                    ),
                    ],),
                  ),
                  const SizedBox(height: 16),
                  const Text("Amount", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.grey)),
                  const SizedBox(height: 16),
                  Container(
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color.fromARGB(255, 158, 188, 202),width: 1)
                      ),
                  child: TextFormField(
                    controller: amountController,
                    decoration: InputDecoration(
                      hintText: "0",
                      hintStyle: TextStyle(color: const Color.fromARGB(255, 148, 146, 146),fontSize: 20,fontWeight: FontWeight.w600),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 8,
                      ),
                      border: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: const Color.fromARGB(255, 158, 188, 202), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: const Color.fromARGB(255, 158, 188, 202), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: const Color.fromARGB(255, 158, 188, 202),width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),),
                  const SizedBox(height: 12),
                  const Text("Category", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.grey)),
                  const SizedBox(height: 16),
                  Container(
                  height: 65,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 161, 161, 161),
                    border: Border.all(
                      color: const Color.fromARGB(255, 158, 188, 202),
                      width: 1,
                    ),
                  ),
                  child: TextFormField(
                    controller: categoryController,
                    readOnly: true, // 👈 dropdown এর জন্য readOnly
                    decoration: InputDecoration(
                      hintText: "Select Category",
                      hintStyle: const TextStyle(
                        color: Color.fromARGB(255, 59, 59, 59),
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 8,
                      ),
                      suffixIcon: PopupMenuButton<String>(
                        icon: const Icon(Icons.arrow_drop_down, size: 32),
                        onSelected: (value) {
                          setState(() {
                            categoryController.text = value;
                          });
                        },
                        itemBuilder: (context) {
                          return categories
                              .map(
                                (item) => PopupMenuItem<String>(
                                  value: item,
                                  child: Text(item),
                                ),
                              )
                              .toList();
                        },
                      ),

                      border: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 158, 188, 202),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 158, 188, 202),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 158, 188, 202),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),),
                  const SizedBox(height: 12),
                  const Text("Note", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.grey)),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color.fromARGB(255, 158, 188, 202),width: 1)
                      ),
                  child: TextFormField(
                    controller: amountController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: "Add a note. . .",
                      hintStyle: TextStyle(color: const Color.fromARGB(255, 107, 106, 106),fontSize: 16,fontWeight: FontWeight.w400),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 8,
                      ),
                      border: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: const Color.fromARGB(255, 158, 188, 202), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: const Color.fromARGB(255, 158, 188, 202), width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: const Color.fromARGB(255, 158, 188, 202),width: 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Transaction Saved")),
                      );
                    },
                    child: Card(
                      color: const Color.fromARGB(255, 144, 89, 216),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        child: Center(child: Text("Save Transaction",style: TextStyle(color:Colors.white,fontWeight: FontWeight.w600,fontSize: 18))),
                      )),
                  ),
          
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
