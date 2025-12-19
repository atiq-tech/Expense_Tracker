
import 'package:expense_tracker/widgets/common_mycard.dart';
import 'package:flutter/material.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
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
              title: "💱 Currency Converter",
              subTitle: "Screen 4",
            ),
            const SizedBox(height: 16),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 Container(
                  height: 145,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color.fromARGB(255, 174, 69, 243), 
                        Color.fromARGB(255, 230, 139, 241), 
                      ],
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Text("Your Total Balance",style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,color: Color.fromARGB(255, 247, 248, 248))),
                      SizedBox(height: 18),
                      Text("৳45,250", style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold,color: Colors.white)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: const Text("Convert To", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.grey)),
                ),
                const SizedBox(height: 16),
                Container(
                height: 65,
                margin: EdgeInsets.symmetric(horizontal: 20),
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
                  readOnly: true, 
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
                const SizedBox(height: 20),
                Container(
                  height: 245,
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color.fromARGB(255, 189, 188, 190),width: 2)
                      ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: "Exchange ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 166, 167, 167), 
                              ),
                            ),
                            TextSpan(
                              text: "1BDT = ",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black, 
                              ),
                            ),
                          ],
                        ),
                      ),
                        RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: "Rate    ",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 166, 167, 167), 
                              ),
                            ),
                            TextSpan(
                              text: "     0.0091USD ",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black, 
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18),
                      Container(height: 1,width: double.infinity,color: const Color.fromARGB(255, 189, 188, 190)),
                      const SizedBox(height: 16),
                      Column(
                        children: [
                          Text("Converted Amount", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.blueGrey)),
                          const SizedBox(height: 16),
                          Text("\$411.78", style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold,color: Colors.indigo)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 65,
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    padding: EdgeInsets.only(left: 4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.orange),
                  child: Container(
                    height: 65,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color.fromARGB(255, 255, 236, 174)
                        ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Last Updated:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,color: Colors.brown)),
                        Text("2 mins ago", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.red.shade900)),
                      ],
                    ),
                  ),
                ),
          

              ],),
              ),
           
          ],
        ),
      ),
    );
  }
}
