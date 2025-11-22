import 'package:flutter/material.dart';

class SymptomsChoices extends StatefulWidget {
  const SymptomsChoices({super.key});

  @override
  State<SymptomsChoices> createState() => _SymptomsChoicesState();
}

const List<String> items = ['Temperature', 'Snuffle', 'Headache', 'Dizzy'];

class _SymptomsChoicesState extends State<SymptomsChoices> {
  Set<String> selectedSymptoms = <String>{};
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 16, left: 16),
              child: Text(
                'What are your symptoms?',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final isSelected = selectedSymptoms.contains(item);
                  return GestureDetector(
                    onTap: () => {
                      setState(() {
                        if (isSelected) {
                          selectedSymptoms.remove(item);
                        } else {
                          selectedSymptoms.add(item);
                        }
                      }),
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 8),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.blue
                            : const Color.fromARGB(255, 208, 203, 203),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        spacing: 8,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.health_and_safety,
                            size: 20,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                          Text(
                            item.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
