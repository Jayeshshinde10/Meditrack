import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

class FilterBox extends StatelessWidget {
  final List<String> filterOptions;
  final Function(int value) onChange;
  final int selectedFilter;
  final TextEditingController controller;
  final Function(String) onInputChange;

  const FilterBox({
    super.key,
    required this.filterOptions,
    required this.onChange,
    required this.selectedFilter,
    required this.controller,
    required this.onInputChange,
  });
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),

      child: Column(
        children: [
          TextFormField(
            controller: controller,
            onChanged: onInputChange,
            decoration: InputDecoration(
              prefixIcon: Container(child: Icon(Icons.search, size: 19.52)),
              focusedBorder: OutlineInputBorder(),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFE8F2E8)),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              hintText: "Search Medicines",
              hintStyle: TextStyle(fontSize: 16),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              for (var value in filterOptions)
                GestureDetector(
                  onTap: () {
                    onChange(
                      filterOptions.indexWhere((element) {
                        return element == value;
                      }),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.all(12),
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: filterOptions[selectedFilter] != value
                          ? Colors.blue.shade50
                          : Colors.blue.shade400,

                      borderRadius: BorderRadius.circular(10),
                      boxShadow: filterOptions[selectedFilter] != value
                          ? []
                          : [
                              BoxShadow(
                                color: Colors.black,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 2,
                              ),
                            ],
                    ),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: filterOptions[selectedFilter] != value
                            ? Colors.black
                            : Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
