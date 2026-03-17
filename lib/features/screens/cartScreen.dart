import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:task3_flutter/core/widgets/custom_product_card.dart';

class cartScreen extends StatelessWidget {
  const cartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Color(0xffF3E7D9),

        appBar: AppBar(
          backgroundColor: Color(0xff544349),

          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                "طلباتى",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          centerTitle: true,
          bottom: const TabBar(
            unselectedLabelColor: Color.fromARGB(255, 248, 247, 247),
            labelColor: Colors.black,
            indicatorColor: Colors.black,
            tabs: [
              Tab(text: "قيد التنفيذ"),
              Tab(text: "مكتملة"),
              Tab(text: "ملغاة"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                ExpansionTile(
                  title: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    tileColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    title: const Text(
                      "Tab",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  children: [
                    ListTile(title: const Text("Option 1"), onTap: () {}),
                    ListTile(title: const Text("Option 2"), onTap: () {}),
                    ListTile(title: const Text("Option 3"), onTap: () {}),
                  ],
                ),
                const SizedBox(height: 15),
                const CustomProductCard(
                  title: 'اي حاجه ',
                  description:'اي حاجه بردو ',
                  price: '1000',
                  imagePath: 'assets/images/github.png',
                ),
                const CustomProductCard(
                  title: 'اي حاجه ',
                  description:'اي حاجه بردو ',
                  price: '1000',
                  imagePath: 'assets/images/github.png',
                ),const CustomProductCard(
                  title: 'اي حاجه ',
                  description:'اي حاجه بردو ',
                  price: '1000',
                  imagePath: 'assets/images/github.png',
                ),const CustomProductCard(
                  title: 'اي حاجه ',
                  description:'اي حاجه بردو ',
                  price: '1000',
                  imagePath: 'assets/images/github.png',
                ),
                
                
                
              ],
            ),
            const Center(child: Text("لا توجد طلبات مكتملة")),
            const Center(child: Text("لا توجد طلبات ملغاة")),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: 'السلة',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الحساب'),
            ],  
      ),
    ));
  }
}