import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:meditrack/datasource/modals/medicine_data.dart';
import 'package:meditrack/routes/routes.dart';
import 'package:meditrack/widgets/FilterBox.dart';
import 'package:meditrack/widgets/app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box<MedicineData> box;
  int selectedIndex = 0;
  int selectedFilter = 0;
  late TextEditingController _searchController;
  List<String> filterOptions = ['All', "Expiring Soon", "Expired"];

  @override
  void initState() {
    super.initState();
    box = Hive.box<MedicineData>("Medicines");
    _searchController = TextEditingController();
  }

  void onTabTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Container(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            FilterBox(
              filterOptions: filterOptions,
              controller: _searchController,
              onChange: (value) {
                setState(() {
                  selectedFilter = value;
                });
              },
              selectedFilter: selectedFilter,
              onInputChange: (p0) {
                setState(() {});
              },
            ),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: box.listenable(),
                builder: (context, value, child) {
                  final items = box.values.where((element) {
                    return element.name.contains(_searchController.text.trim());
                  }).toList();

                  return items.isNotEmpty
                      ? GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              ),
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              onTap: () {
                                context.push("${Routes.medicine}/$index");
                              },
                              leading: CircleAvatar(child: Icon(Icons.person)),
                              title: Text(items[index].name),
                              trailing: InkWell(
                                onTap: () {
                                  box.deleteAt(index);
                                },
                                child: Icon(Icons.delete),
                              ),
                            );
                          },
                        )
                      : Center(child: Text("No Values are there"));
                },
              ),
            ),
          ],
        ));

  }
}
