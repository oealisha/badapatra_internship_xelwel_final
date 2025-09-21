// //DONE
// //API DATA FETCH IN A HOME PAGE TABLE

// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import './models/service.dart';

// class WaraBadapatraTable extends StatefulWidget {
//   @override
//   _WaraBadapatraTableState createState() => _WaraBadapatraTableState();
// }

// class _WaraBadapatraTableState extends State<WaraBadapatraTable> {
//   late Future<List<Service>> futureServices;
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     checkAndFetchLatestData();
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void checkAndFetchLatestData() async {
//     final prefs = await SharedPreferences.getInstance();
//     final lastFetchStr = prefs.getString('last_fetch_time');
//     final now = DateTime.now();

//     DateTime? lastFetchTime =
//         lastFetchStr != null ? DateTime.tryParse(lastFetchStr) : null;

//     if (lastFetchTime == null || now.difference(lastFetchTime).inMinutes >= 2) {
//       print('More than 2 minutes passed, fetching new data...');
//       await fetchFetchDataRecord(); // Call get_fetch_data_record
//       await prefs.setString('last_fetch_time', now.toIso8601String());
//       print(' NEW DATA IS FETCHED');
//     } else {
//       print(' Data is fresh, no need to fetch.');
//       print(' DATA IS NOT FETCHED');
//     }

//     setState(() {
//       futureServices = loadData();
//     });
//   }

//   Future<void> fetchFetchDataRecord() async {
//     final url = Uri.parse(
//       'http://digitalbadapatra.com/api/v1/get_fetch_data_record',
//     );
//     try {
//       await http.post(
//         url,
//         headers: {'Content-Type': 'application/x-www-form-urlencoded'},
//         body: {'userid': '7', 'orgid': '22', 'org_code': 'Bhanu8'},
//       );
//     } catch (e) {
//       print(' Failed to sync fetch data record: $e');
//     }
//   }

//   Future<List<Service>> loadData() async {
//     try {
//       final data = await fetchWaraBadapatra();
//       await saveDataLocally(data);
//       return data;
//     } catch (e) {
//       return loadDataFromLocal();
//     }
//   }

//   Future<void> saveDataLocally(List<Service> services) async {
//     final prefs = await SharedPreferences.getInstance();
//     final jsonString = jsonEncode(services.map((e) => e.toJson()).toList());
//     await prefs.setString('offline_data', jsonString);
//   }

//   Future<List<Service>> loadDataFromLocal() async {
//     final prefs = await SharedPreferences.getInstance();
//     final jsonString = prefs.getString('offline_data');
//     if (jsonString == null) return [];
//     final List decoded = jsonDecode(jsonString);
//     return decoded.map((e) => Service.fromJson(e)).toList();
//   }

//   Future<List<Service>> fetchWaraBadapatra() async {
//     final url = Uri.parse(
//       'http://digitalbadapatra.com/api/v1/get_wara_badapatra',
//     );

//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/x-www-form-urlencoded'},
//       body: {'userid': '7', 'orgid': '22', 'org_code': 'Bhanu8'},
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       if (data['data'] != null && data['data'] is List) {
//         return (data['data'] as List)
//             .map((jsonItem) => Service.fromJson(jsonItem))
//             .toList();
//       } else {
//         throw Exception('No data found');
//       }
//     } else {
//       throw Exception('Failed to load data: ${response.statusCode}');
//     }
//   }

//   DataCell buildWrappedCell(String text) {
//     return DataCell(
//       ConstrainedBox(
//         constraints: const BoxConstraints(minWidth: 150, maxWidth: 300),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: Text(
//             text,
//             style: const TextStyle(fontSize: 14),
//             softWrap: true,
//             overflow: TextOverflow.visible,
//             maxLines: null,
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('वडा सेवा तालिका')),
//       body: FutureBuilder<List<Service>>(
//         future: futureServices,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (snapshot.hasError) {
//             return Center(child: Text('त्रुटि: ${snapshot.error}'));
//           }

//           final services = snapshot.data ?? [];

//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             if (_scrollController.hasClients) {
//               _scrollController.animateTo(
//                 0,
//                 duration: const Duration(milliseconds: 300),
//                 curve: Curves.easeInOut,
//               );
//             }
//           });

//           return Scrollbar(
//             thumbVisibility: true,
//             controller: _scrollController,
//             child: SingleChildScrollView(
//               controller: _scrollController,
//               scrollDirection: Axis.vertical,
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: DataTable(
//                   columnSpacing: 20,
//                   dataRowMinHeight: 80,
//                   dataRowMaxHeight: double.infinity,
//                   columns: const [
//                     DataColumn(label: Text('कोड')),
//                     DataColumn(label: Text('सेवा प्रकार')),
//                     DataColumn(label: Text('आवश्यक कागजात')),
//                     DataColumn(label: Text('शुल्क')),
//                     DataColumn(label: Text('समय')),
//                     DataColumn(label: Text('सेवा प्रदायक')),
//                     DataColumn(label: Text('गुनासो सुनुवाई')),
//                   ],
//                   rows:
//                       services.map((service) {
//                         return DataRow(
//                           cells: [
//                             buildWrappedCell(service.code),
//                             buildWrappedCell(service.serviceTypeName),
//                             buildWrappedCell(service.serviceRecDetail),
//                             buildWrappedCell(service.fee),

//                             buildWrappedCell(service.time),
//                             buildWrappedCell(service.serviceProvider),
//                             buildWrappedCell(service.complainListen),
//                           ],
//                         );
//                       }).toList(),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

//TEST: Verticle Mode

//Import necessary Dart and Flutter packages
// import 'dart:async'; // For Timer and asynchronous operations
// import 'dart:convert'; // For encoding/decoding JSON
// import 'package:flutter/material.dart'; // Flutter UI components
// import 'package:http/http.dart' as http; // For HTTP requests
// import 'package:shared_preferences/shared_preferences.dart'; // For storing small data locally
// import './models/service.dart'; // Import the Service model

// // The main widget that displays the Wara Badapatra (Ward Services Table)
// class WaraBadapatraTable extends StatefulWidget {
//   @override
//   _WaraBadapatraTableState createState() => _WaraBadapatraTableState();
// }

// class _WaraBadapatraTableState extends State<WaraBadapatraTable> {
//   late Future<List<Service>> futureServices; // Future to hold services
//   final ScrollController _scrollController =
//       ScrollController(); // Controller for vertical scrolling
//   Timer? _autoScrollTimer; // Timer for automatic vertical scroll

//   @override
//   void initState() {
//     super.initState();
//     checkAndFetchLatestData(); // Load data and sync if needed
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose(); // Clean up scroll controller
//     _autoScrollTimer?.cancel(); // Cancel scroll timer
//     super.dispose();
//   }

//   // Checks if 2 minutes have passed since last fetch; if yes, sync and fetch data
//   void checkAndFetchLatestData() async {
//     final prefs = await SharedPreferences.getInstance();
//     final lastFetchStr = prefs.getString('last_fetch_time');
//     final now = DateTime.now();

//     DateTime? lastFetchTime =
//         lastFetchStr != null ? DateTime.tryParse(lastFetchStr) : null;

//     // If more than 2 minutes passed, fetch and store time
//     if (lastFetchTime == null || now.difference(lastFetchTime).inMinutes >= 2) {
//       await fetchFetchDataRecord(); // Call sync API
//       await prefs.setString('last_fetch_time', now.toIso8601String());
//     }

//     // Load data (online or fallback to offline)
//     setState(() {
//       futureServices = loadData();
//     });
//   }

//   // Hit a record API endpoint (to register fetch request)
//   Future<void> fetchFetchDataRecord() async {
//     final url = Uri.parse(
//       'http://digitalbadapatra.com/api/v1/get_fetch_data_record',
//     );
//     try {
//       await http.post(
//         url,
//         headers: {'Content-Type': 'application/x-www-form-urlencoded'},
//         body: {'userid': '7', 'orgid': '22', 'org_code': 'Bhanu8'},
//       );
//     } catch (e) {
//       print('Failed to sync fetch data record: $e');
//     }
//   }

//   // Load data either from network or fallback to local cache
//   Future<List<Service>> loadData() async {
//     try {
//       final data = await fetchWaraBadapatra(); // Try network
//       await saveDataLocally(data); // Cache it
//       return data;
//     } catch (e) {
//       return loadDataFromLocal(); // Fallback to local
//     }
//   }

//   // Save list of services locally as JSON
//   Future<void> saveDataLocally(List<Service> services) async {
//     final prefs = await SharedPreferences.getInstance();
//     final jsonString = jsonEncode(services.map((e) => e.toJson()).toList());
//     await prefs.setString('offline_data', jsonString);
//   }

//   // Load locally stored service list
//   Future<List<Service>> loadDataFromLocal() async {
//     final prefs = await SharedPreferences.getInstance();
//     final jsonString = prefs.getString('offline_data');
//     if (jsonString == null) return [];
//     final List decoded = jsonDecode(jsonString);
//     return decoded.map((e) => Service.fromJson(e)).toList();
//   }

//   // Fetch data from the main API
//   Future<List<Service>> fetchWaraBadapatra() async {
//     final url = Uri.parse(
//       'http://digitalbadapatra.com/api/v1/get_wara_badapatra',
//     );
//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/x-www-form-urlencoded'},
//       body: {'userid': '7', 'orgid': '22', 'org_code': 'Bhanu8'},
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       if (data['data'] != null && data['data'] is List) {
//         return (data['data'] as List)
//             .map((jsonItem) => Service.fromJson(jsonItem))
//             .toList(); // Convert JSON list to Service list
//       } else {
//         throw Exception('No data found');
//       }
//     } else {
//       throw Exception('Failed to load data: ${response.statusCode}');
//     }
//   }

//   // UI for the widget
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth =
//         MediaQuery.of(context).size.width; // Get screen width for layout

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('वडा सेवा तालिका'),
//       ), // App title in Nepali
//       body: FutureBuilder<List<Service>>(
//         future: futureServices,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             ); // Show loading
//           }

//           if (snapshot.hasError) {
//             return Center(
//               child: Text('त्रुटि: ${snapshot.error}'),
//             ); // Show error if any
//           }

//           final services = snapshot.data ?? [];

//           // Start auto-scroll once
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             _autoScrollTimer ??= Timer.periodic(
//               const Duration(milliseconds: 50), // Smooth auto-scroll
//               (_) {
//                 if (_scrollController.hasClients) {
//                   final max = _scrollController.position.maxScrollExtent;
//                   final current = _scrollController.offset;
//                   if (current >= max) {
//                     _scrollController.jumpTo(
//                       0,
//                     ); // Reset scroll when bottom is reached
//                   } else {
//                     _scrollController.jumpTo(
//                       current + 0.5,
//                     ); // Scroll down slowly
//                   }
//                 }
//               },
//             );
//           });

//           return Column(
//             children: [
//               // Sticky header with horizontal scroll support
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Container(
//                   width: screenWidth * 2, // Make header wide enough
//                   child: Row(children: _buildHeaderRow()), // Header row
//                 ),
//               ),
//               Expanded(
//                 child: Scrollbar(
//                   controller: _scrollController,
//                   thumbVisibility: true,
//                   child: SingleChildScrollView(
//                     controller: _scrollController,
//                     scrollDirection: Axis.vertical,
//                     child: SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Column(
//                         children:
//                             services.asMap().entries.map((entry) {
//                               int index = entry.key;
//                               final service = entry.value;

//                               // Alternate row coloring
//                               final bool isEven = index % 2 == 0;
//                               final bgColor =
//                                   isEven
//                                       ? Color(0xFFF9D7D7)
//                                       : Color(0xFF006699);
//                               final textColor =
//                                   isEven ? Color(0xFF006699) : Colors.white;

//                               return Container(
//                                 color: bgColor,
//                                 width: screenWidth * 2,
//                                 child: Row(
//                                   children: [
//                                     _buildDataCell(
//                                       service.code,
//                                       flex: 1,
//                                       textColor: textColor,
//                                     ),
//                                     _buildDataCell(
//                                       service.serviceTypeName,
//                                       flex: 2,
//                                       textColor: textColor,
//                                     ),
//                                     _buildDataCell(
//                                       service.serviceRecDetail,
//                                       flex: 3,
//                                       textColor: textColor,
//                                     ),
//                                     _buildDataCell(
//                                       service.fee,
//                                       flex: 1,
//                                       textColor: textColor,
//                                     ),
//                                     _buildDataCell(
//                                       service.time,
//                                       flex: 1,
//                                       textColor: textColor,
//                                     ),
//                                     _buildDataCell(
//                                       service.serviceProvider,
//                                       flex: 2,
//                                       textColor: textColor,
//                                     ),
//                                     _buildDataCell(
//                                       service.complainListen,
//                                       flex: 2,
//                                       textColor: textColor,
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }).toList(),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   // Builds the header row with column titles and custom widths/colors
//   List<Widget> _buildHeaderRow() {
//     final headers = [
//       'क्र.स',
//       'सेवाको किसिम',
//       'सेवा प्राप्त गर्न पेश गर्नुपर्ने बिबरण',
//       'लाग्‍ने शुल्क',
//       'लाग्‍ने समय',
//       'सेवा दिने शाखा',
//       'गुनासो सुन्‍ने अधिकारी',
//     ];

//     return headers.asMap().entries.map((entry) {
//       final index = entry.key;
//       final title = entry.value;

//       final bool isEven = index % 2 == 1;
//       final bgColor =
//           isEven
//               ? Color(0xFFC40000)
//               : Color(0xFFE45C53); // Alternate header color

//       // Adjust width per column content
//       final flex = index == 2 ? 3 : (index == 1 || index >= 5 ? 2 : 1);

//       return Expanded(
//         flex: flex,
//         child: Container(
//           padding: const EdgeInsets.all(12),
//           alignment: Alignment.center,
//           color: bgColor,
//           child: Text(
//             title,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ),
//       );
//     }).toList();
//   }

//   // Reusable method for creating a data cell with padding and color
//   Widget _buildDataCell(
//     String text, {
//     int flex = 1,
//     Color textColor = Colors.white,
//   }) {
//     return Expanded(
//       flex: flex,
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         alignment: Alignment.topLeft,
//         child: Text(
//           text,
//           style: TextStyle(fontSize: 16, color: textColor),
//           softWrap: true,
//         ),
//       ),
//     );
//   }
// }

//TESTING: LANDSCAPE MODE

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // for orientation and fullscreen
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import './models/service.dart';

class WaraBadapatraTable extends StatefulWidget {
  @override
  _WaraBadapatraTableState createState() => _WaraBadapatraTableState();
}

class _WaraBadapatraTableState extends State<WaraBadapatraTable> {
  late Future<List<Service>> futureServices;
  final ScrollController _scrollController = ScrollController();
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    // Initialize the future here
    futureServices = checkAndFetchLatestData();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _autoScrollTimer?.cancel();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    super.dispose();
  }

  Future<List<Service>> checkAndFetchLatestData() async {
    final prefs = await SharedPreferences.getInstance();
    final lastFetchStr = prefs.getString('last_fetch_time');
    final now = DateTime.now();

    DateTime? lastFetchTime =
        lastFetchStr != null ? DateTime.tryParse(lastFetchStr) : null;

    if (lastFetchTime == null || now.difference(lastFetchTime).inMinutes >= 2) {
      await fetchFetchDataRecord();
      await prefs.setString('last_fetch_time', now.toIso8601String());
    }

    return await loadData();
  }

  Future<void> fetchFetchDataRecord() async {
    final url = Uri.parse(
      'http://digitalbadapatra.com/api/v1/get_fetch_data_record',
    );
    try {
      await http.post(
        url,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'userid': '7', 'orgid': '22', 'org_code': 'Bhanu8'},
      );
    } catch (e) {
      print('Failed to sync fetch data record: $e');
    }
  }

  Future<List<Service>> loadData() async {
    try {
      final data = await fetchWaraBadapatra();
      await saveDataLocally(data);
      return data;
    } catch (e) {
      return loadDataFromLocal();
    }
  }

  Future<void> saveDataLocally(List<Service> services) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(services.map((e) => e.toJson()).toList());
    await prefs.setString('offline_data', jsonString);
  }

  Future<List<Service>> loadDataFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('offline_data');
    if (jsonString == null) return [];
    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => Service.fromJson(e)).toList();
  }

  Future<List<Service>> fetchWaraBadapatra() async {
    final url = Uri.parse(
      'http://digitalbadapatra.com/api/v1/get_wara_badapatra',
    );
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'userid': '7', 'orgid': '22', 'org_code': 'Bhanu8'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['data'] != null && data['data'] is List) {
        return (data['data'] as List)
            .map((jsonItem) => Service.fromJson(jsonItem))
            .toList();
      } else {
        throw Exception('No data found');
      }
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Adjust container width based on orientation
    final tableWidth = isLandscape ? screenWidth * 1.8 : screenWidth * 1.0;

    return Scaffold(
      appBar: AppBar(title: const Text('वडा सेवा तालिका')),
      body: FutureBuilder<List<Service>>(
        future: futureServices,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('त्रुटि: ${snapshot.error}'));
          }

          final services = snapshot.data ?? [];

          WidgetsBinding.instance.addPostFrameCallback((_) {
            _autoScrollTimer ??= Timer.periodic(
              const Duration(milliseconds: 50),
              (_) {
                if (_scrollController.hasClients) {
                  final max = _scrollController.position.maxScrollExtent;
                  final current = _scrollController.offset;
                  if (current >= max) {
                    _scrollController.jumpTo(0);
                  } else {
                    _scrollController.jumpTo(current + 0.5);
                  }
                }
              },
            );
          });

          return Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  width: tableWidth, // dynamic width here
                  child: Row(children: _buildHeaderRow(context)),
                ),
              ),
              Expanded(
                child: Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Column(
                        children:
                            services.asMap().entries.map((entry) {
                              int index = entry.key;
                              final service = entry.value;
                              final isEven = index % 2 == 0;
                              final bgColor =
                                  isEven
                                      ? Color(0xFFF9D7D7)
                                      : Color(0xFF006699);
                              final textColor =
                                  isEven ? Color(0xFF006699) : Colors.white;

                              return Container(
                                color: bgColor,
                                width: tableWidth, // dynamic width here
                                child: Row(
                                  children: [
                                    _buildDataCell(
                                      context,
                                      service.code,
                                      flex: 1,
                                      textColor: textColor,
                                    ),
                                    _buildDataCell(
                                      context,
                                      service.serviceTypeName,
                                      flex: 2,
                                      textColor: textColor,
                                    ),
                                    _buildDataCell(
                                      context,
                                      service.serviceRecDetail,
                                      flex: 3,
                                      textColor: textColor,
                                    ),
                                    _buildDataCell(
                                      context,
                                      service.fee,
                                      flex: 1,
                                      textColor: textColor,
                                    ),
                                    _buildDataCell(
                                      context,
                                      service.time,
                                      flex: 1,
                                      textColor: textColor,
                                    ),
                                    _buildDataCell(
                                      context,
                                      service.serviceProvider,
                                      flex: 2,
                                      textColor: textColor,
                                    ),
                                    _buildDataCell(
                                      context,
                                      service.complainListen,
                                      flex: 2,
                                      textColor: textColor,
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _buildHeaderRow(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final headers = [
      'क्र.स',
      'सेवाको किसिम',
      'सेवा प्राप्त गर्न पेश गर्नुपर्ने बिबरण',
      'लाग्‍ने शुल्क',
      'लाग्‍ने समय',
      'सेवा दिने शाखा',
      'गुनासो सुन्‍ने अधिकारी',
    ];

    return headers.asMap().entries.map((entry) {
      final index = entry.key;
      final title = entry.value;
      final isEven = index % 2 == 1;
      final bgColor = isEven ? Color(0xFFC40000) : Color(0xFFE45C53);
      final flex = index == 2 ? 3 : (index == 1 || index >= 5 ? 2 : 1);

      return Expanded(
        flex: flex,
        child: Container(
          padding: EdgeInsets.all(isLandscape ? 8 : 12),
          alignment: Alignment.center,
          color: bgColor,
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: isLandscape ? 14 : 16,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }).toList();
  }

  Widget _buildDataCell(
    BuildContext context,
    String text, {
    int flex = 1,
    Color textColor = Colors.white,
  }) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Expanded(
      flex: flex,
      child: Container(
        padding: EdgeInsets.all(isLandscape ? 8 : 12),
        alignment: Alignment.topLeft,
        child: Text(
          text,
          style: TextStyle(fontSize: isLandscape ? 14 : 16, color: textColor),
          softWrap: true,
        ),
      ),
    );
  }
}
