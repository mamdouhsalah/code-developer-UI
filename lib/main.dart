import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> menuItems = [
    {'title': 'إدارة المتاجر', 'color': Colors.blue, 'icon': Icons.storefront},
    {
      'title': 'التقارير التفصيلية',
      'color': Colors.green,
      'icon': Icons.bar_chart,
    },
    {
      'title': 'إضافة آدمن جديد',
      'color': Colors.purple,
      'icon': Icons.person_add,
    },
    {
      'title': 'إدارة السائقين',
      'color': Colors.orange,
      'icon': Icons.directions_bike,
    },
    {
      'title': 'طلبات فتح حساب',
      'color': Colors.lightBlue,
      'icon': Icons.assignment,
    },
    {'title': 'البروفايل', 'color': Colors.red, 'icon': Icons.person},
    {
      'title': 'تأكيد تسليم الطلبات',
      'color': Colors.teal,
      'icon': Icons.check_box_sharp,
    },
    {
      'title': 'حسابات المستخدمين',
      'color': Colors.amber,
      'icon': Icons.manage_accounts,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final reversedList = List.from(menuItems);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),

            child: Icon(Icons.notifications_active, color: Colors.white),
          ),

          backgroundColor: Colors.blue,
          title: Text(
            'Coding Developer',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GridView.builder(
            shrinkWrap: true,
            itemCount: reversedList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: reversedList[index]['color'],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      reversedList[index]['icon'],
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 6),
                    Text(
                      reversedList[index]['title'],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
