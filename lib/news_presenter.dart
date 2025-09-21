//DONE*
// THIS IS NEWS TABLE PAGE WHICH RENDERS AFTER CLICKING GRID BUTTON PAGE

import 'package:flutter/material.dart';

class NewsPresenterPage extends StatelessWidget {
  final int serialNumber;

  const NewsPresenterPage({super.key, required this.serialNumber});

  @override
  Widget build(BuildContext context) {
    final headers = [
      'क्र.सं',
      'सेवाको किसिम',
      'सेवा प्राप्त गर्न पेश गर्नुपर्ने विवरण',
      'लाग्ने शुल्क',
      'लाग्ने समय',
      'सेवा दिने शाखा',
      'गुनासो सुन्ने अधिकारी',
    ];

    final data = [
      [
        '१',
        'योजना कार्यान्वयन पश्चात भुक्तानी प्रक्रिया',
        '''१) प्राविधिकबाट कार्य सम्पन्न प्रतिवेदन, अनुगमन, मूल्यांकन ।
२) उ.स.को सार्वजनिक परीक्षण प्रतिवेदन ।
३) अनुगमन समितिको सिफारिश, कार्य सम्पन्न फोटो
४) सडकको ढल, भराइ, आवश्यक कागजात सहित वडाबाट भुक्तानीका लागि सिफारिश पश्चात नियमअनुसार गा.पा./टा.बाट भुक्तानी,
बोलपत्र आह्वान गरी संचालन हुने आयोजना नियमअनुसार कार्यान्वयन हुने ।''',
        'निःशुल्क',
        'प्रक्रिया तथा प्रमाण पुगेपछि तत्काल',
        'प्रमुख प्रशासनिक अधिकृत,\nयोजना शाखा, पूर्वाधार विकास शाखा',
        '-',
      ],
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF002D72),
        title: Text(
          'योजना कार्यान्वयन पश्चात भुक्तानी प्रक्रिया (S.N. $serialNumber)',
          style: const TextStyle(color: Colors.white),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFF3ECF3), // Page background
        child: Scrollbar(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 1600, // Adjusted total width to eliminate gap
              child: SingleChildScrollView(
                child: Table(
                  border: TableBorder.all(color: Colors.white, width: 1),
                  columnWidths: const {
                    0: FixedColumnWidth(80),
                    1: FixedColumnWidth(160),
                    2: FixedColumnWidth(480), // Increased width here
                    3: FixedColumnWidth(120),
                    4: FixedColumnWidth(200),
                    5: FixedColumnWidth(240),
                    6: FixedColumnWidth(320), // Slightly extended
                  },
                  children: [
                    // Table Header
                    TableRow(
                      children: List.generate(headers.length, (index) {
                        final bgColor =
                            index.isEven
                                ? const Color(0xFFEF5350) // Light red
                                : const Color(0xFFD32F2F); // Dark red
                        return Container(
                          padding: const EdgeInsets.all(12),
                          color: bgColor,
                          height: 60,
                          alignment: Alignment.center,
                          child: Text(
                            headers[index],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        );
                      }),
                    ),
                    // Table Body
                    ...data.map((row) {
                      return TableRow(
                        children: List.generate(row.length, (index) {
                          final bgColor =
                              index.isEven
                                  ? const Color(0xFFF8D9D6) // Light pink
                                  : const Color(0xFFF2BEBE); // Dark pink
                          return Container(
                            padding: const EdgeInsets.all(12),
                            height: MediaQuery.of(context).size.height - 120,
                            color: bgColor,
                            alignment: Alignment.topLeft,
                            child: Text(
                              row[index],
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF002D72), // Blue font
                              ),
                            ),
                          );
                        }),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
