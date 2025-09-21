// //DONE*
// //THIS IS NEWS GRID BUTTON PAGE
// //AFTER THIS NEWS PRESENTER PAGE WILL OPEN
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:marquee/marquee.dart';
import './news_presenter.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: GridButton()));

class GridButton extends StatefulWidget {
  @override
  _GridButtonState createState() => _GridButtonState();
}

class _GridButtonState extends State<GridButton> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final ScrollController _scrollController = ScrollController();
  Timer? _autoScrollTimer;
  final double _scrollSpeed = 0.5;
  int _focusedIndex = -1;

  final List<Map<String, dynamic>> baseItems = [
    {'icon': Icons.business, 'title': 'व्यवसाय दर्ता', 'color': Colors.red},
    {'icon': Icons.school, 'title': 'शैक्षिक सिफारिस', 'color': Colors.orange},
    {
      'icon': Icons.family_restroom,
      'title': 'नाता प्रमाणित',
      'color': Colors.purple,
    },
    {'icon': Icons.home, 'title': 'घर प्रमाणित', 'color': Colors.blue},
    {'icon': Icons.route, 'title': 'बाटो सिफारिस', 'color': Colors.green},
    {'icon': Icons.medical_services, 'title': 'औषधि', 'color': Colors.teal},
    {'icon': Icons.info, 'title': 'व्यक्तिगत विवरण', 'color': Colors.amber},
    {'icon': Icons.handshake, 'title': 'सम्झौता सिफारिस', 'color': Colors.pink},
    {'icon': Icons.flag, 'title': 'राष्ट्रियता', 'color': Colors.cyan},
    {
      'icon': Icons.child_care,
      'title': 'सन्तान प्रमाणित',
      'color': Colors.deepOrange,
    },
    {'icon': Icons.volunteer_activism, 'title': 'अंगदान', 'color': Colors.lime},
    {'icon': Icons.gavel, 'title': 'कोर्ट सिफारिस', 'color': Colors.indigo},
    {
      'icon': Icons.location_city,
      'title': 'संस्थागत सिफारिस',
      'color': Colors.brown,
    },
    {
      'icon': Icons.traffic,
      'title': 'यातायात सिफारिस',
      'color': Colors.lightGreen,
    },
    {
      'icon': Icons.favorite,
      'title': 'विवाह प्रमाणित',
      'color': Colors.redAccent,
    },
    {
      'icon': Icons.directions_bus,
      'title': 'बस सेवा',
      'color': Colors.deepPurple,
    },
    {'icon': Icons.map, 'title': 'नक्शा सिफारिस', 'color': Colors.lightBlue},
    {'icon': Icons.factory, 'title': 'उद्योग सिफारिस', 'color': Colors.grey},
    {'icon': Icons.park, 'title': 'वन सेवा', 'color': Colors.greenAccent},
    {
      'icon': Icons.school_outlined,
      'title': 'विद्यालय सिफारिस',
      'color': Colors.blueAccent,
    },
    {
      'icon': Icons.holiday_village,
      'title': 'छुट सिफारिस',
      'color': Colors.orangeAccent,
    },
    {'icon': Icons.email, 'title': 'पत्राचार', 'color': Colors.purpleAccent},
    {
      'icon': Icons.health_and_safety,
      'title': 'स्वास्थ्य सिफारिस',
      'color': Colors.tealAccent,
    },
    {
      'icon': Icons.language,
      'title': 'भाषा सिफारिस',
      'color': Colors.cyanAccent,
    },
    {
      'icon': Icons.money,
      'title': 'आर्थिक सिफारिस',
      'color': Colors.amberAccent,
    },
  ];

  List<Map<String, dynamic>> get items => baseItems;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(Duration(milliseconds: 30), (_) {
      if (_scrollController.hasClients) {
        final max = _scrollController.position.maxScrollExtent;
        final curr = _scrollController.offset;
        _scrollController.jumpTo(curr < max ? curr + _scrollSpeed : 0);
      }
    });
  }

  Future<void> _playAudio() async {
    try {
      await _audioPlayer.play(AssetSource('audio/nepali.mp3'));
    } catch (e) {
      print('Audio error: $e');
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _scrollController.dispose();
    _autoScrollTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount =
        screenWidth > 1000
            ? 8
            : screenWidth > 600
            ? 4
            : 3;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/logonepal.jpg', height: 60),
                      SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'भानु नगरपालिका',
                              style: TextStyle(
                                color: Color(0xFFcd0711),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'नगर कार्यपालिकाको कार्यालय',
                              style: TextStyle(
                                color: Color(0xFFcd0711),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'तनहुँ',
                              style: TextStyle(
                                color: Color(0xFF2056ae),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Container(
                                height: 90,
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Color(0xFFF1EEEE),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Color(0xFFDBD8D8),
                                    width: 1,
                                  ),
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildInfoRow(
                                        Icons.phone,
                                        '०६५-४२६६३०',
                                        Colors.red,
                                        12,
                                      ),
                                      _buildInfoRow(
                                        Icons.language,
                                        'bhanu.gov.np',
                                        Colors.blue,
                                        12,
                                      ),
                                      _buildInfoRow(
                                        Icons.email,
                                        'bhanu@gmail.com',
                                        Colors.green,
                                        12,
                                      ),
                                      _buildInfoRow(
                                        Icons.phone,
                                        '०६५-४२६०३८',
                                        Colors.amber,
                                        12,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Opacity(
                              opacity:
                                  0.5, // Change this value (0.0 to 1.0) to adjust transparency
                              child: Image.asset(
                                'assets/images/flag1.gif',
                                height: 60,
                                width: 40,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // News Marquee
            Container(
              width: double.infinity,
              height: 26,
              color: Color(0xFF2E64C7),
              child: Row(
                children: [
                  Material(
                    color: Color(0xFF233072),
                    child: Container(
                      height: 16,
                      width: 130,
                      alignment: Alignment.center,
                      child: Text(
                        '📢 सूचनाहरु:',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.yellow,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Marquee(
                      text:
                          '🔴 Latest Updates: Flutter 4.0 released! | Nepal ranks top in tourism | AI advancements reshape industries',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      velocity: 38.0,
                      blankSpace: 20,
                    ),
                  ),
                  Material(
                    color: Color(0xFFDC688F),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      height: 14,
                      width: 80,
                      alignment: Alignment.center,
                      child: Text(
                        TimeOfDay.now().format(context),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.builder(
                  controller: _scrollController,
                  itemCount: 64,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index % items.length];
                    final bool isFocused = _focusedIndex == index;

                    return FocusableActionDetector(
                      autofocus: index == 0,
                      onShowFocusHighlight:
                          (focused) => setState(
                            () => _focusedIndex = focused ? index : -1,
                          ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () async {
                          await _playAudio();
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => NewsPresenterPage(
                                    serialNumber: index + 1,
                                  ),
                            ),
                          );
                          await _audioPlayer.stop();
                        },
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 150),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Color(0xFFDBD8D8),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(4),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  item['icon'],
                                  size: 30,
                                  color: item['color'],
                                ),
                                SizedBox(height: 6),
                                Text(
                                  item['title'],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String text,
    Color bgColor,
    double fontSize,
  ) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: bgColor,
          radius: 10,
          child: Icon(icon, size: 12, color: Colors.white),
        ),
        SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: fontSize, color: Colors.black)),
      ],
    );
  }
}

//API DATA BRING WITH JSON: TEST
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';
// import 'package:marquee/marquee.dart';
// import './news_presenter.dart';
// import './database/database_helper.dart';

// void main() =>
//     runApp(MaterialApp(debugShowCheckedModeBanner: false, home: GridButton()));

// class GridButton extends StatefulWidget {
//   @override
//   _GridButtonState createState() => _GridButtonState();
// }

// class _GridButtonState extends State<GridButton> {
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   final ScrollController _scrollController = ScrollController();
//   Timer? _autoScrollTimer;
//   final double _scrollSpeed = 0.5;
//   int _focusedIndex = -1;

//   // Fallback list if DB data not loaded yet
//   final List<Map<String, dynamic>> baseItems = [
//     {'icon': Icons.business, 'title': 'व्यवसाय दर्ता', 'color': Colors.red},
//     {'icon': Icons.school, 'title': 'शैक्षिक सिफारिस', 'color': Colors.orange},
//     {
//       'icon': Icons.family_restroom,
//       'title': 'नाता प्रमाणित',
//       'color': Colors.purple,
//     },
//     {'icon': Icons.home, 'title': 'घर प्रमाणित', 'color': Colors.blue},
//     {'icon': Icons.route, 'title': 'बाटो सिफारिस', 'color': Colors.green},
//     {'icon': Icons.medical_services, 'title': 'औषधि', 'color': Colors.teal},
//     {'icon': Icons.info, 'title': 'व्यक्तिगत विवरण', 'color': Colors.amber},
//     {'icon': Icons.handshake, 'title': 'सम्झौता सिफारिस', 'color': Colors.pink},
//     {'icon': Icons.flag, 'title': 'राष्ट्रियता', 'color': Colors.cyan},
//     {
//       'icon': Icons.child_care,
//       'title': 'सन्तान प्रमाणित',
//       'color': Colors.deepOrange,
//     },
//     {'icon': Icons.volunteer_activism, 'title': 'अंगदान', 'color': Colors.lime},
//     {'icon': Icons.gavel, 'title': 'कोर्ट सिफारिस', 'color': Colors.indigo},
//     {
//       'icon': Icons.location_city,
//       'title': 'संस्थागत सिफारिस',
//       'color': Colors.brown,
//     },
//     {
//       'icon': Icons.traffic,
//       'title': 'यातायात सिफारिस',
//       'color': Colors.lightGreen,
//     },
//     {
//       'icon': Icons.favorite,
//       'title': 'विवाह प्रमाणित',
//       'color': Colors.redAccent,
//     },
//     {
//       'icon': Icons.directions_bus,
//       'title': 'बस सेवा',
//       'color': Colors.deepPurple,
//     },
//     {'icon': Icons.map, 'title': 'नक्शा सिफारिस', 'color': Colors.lightBlue},
//     {'icon': Icons.factory, 'title': 'उद्योग सिफारिस', 'color': Colors.grey},
//     {'icon': Icons.park, 'title': 'वन सेवा', 'color': Colors.greenAccent},
//     {
//       'icon': Icons.school_outlined,
//       'title': 'विद्यालय सिफारिस',
//       'color': Colors.blueAccent,
//     },
//     {
//       'icon': Icons.holiday_village,
//       'title': 'छुट सिफारिस',
//       'color': Colors.orangeAccent,
//     },
//     {'icon': Icons.email, 'title': 'पत्राचार', 'color': Colors.purpleAccent},
//     {
//       'icon': Icons.health_and_safety,
//       'title': 'स्वास्थ्य सिफारिस',
//       'color': Colors.tealAccent,
//     },
//     {
//       'icon': Icons.language,
//       'title': 'भाषा सिफारिस',
//       'color': Colors.cyanAccent,
//     },
//     {
//       'icon': Icons.money,
//       'title': 'आर्थिक सिफारिस',
//       'color': Colors.amberAccent,
//     },
//   ];

//   // Loaded services from DB will go here
//   List<Map<String, dynamic>> dbServices = [];

//   // Use DB data if available, else fallback to baseItems
//   List<Map<String, dynamic>> get items =>
//       dbServices.isNotEmpty ? dbServices : baseItems;

//   @override
//   void initState() {
//     super.initState();
//     _startAutoScroll();
//     _loadServicesFromDB();
//   }

//   void _startAutoScroll() {
//     _autoScrollTimer = Timer.periodic(Duration(milliseconds: 30), (_) {
//       if (_scrollController.hasClients) {
//         final max = _scrollController.position.maxScrollExtent;
//         final curr = _scrollController.offset;
//         _scrollController.jumpTo(curr < max ? curr + _scrollSpeed : 0);
//       }
//     });
//   }

//   // Load services from the database asynchronously
//   Future<void> _loadServicesFromDB() async {
//     final services = await DatabaseHelper.instance.getAllServices();

//     // Map DB data to fit your UI structure: icon, title, color
//     // For demo, we'll assign a default icon and color as you don't store those in DB
//     List<Map<String, dynamic>> loadedServices =
//         services.map((service) {
//           return {
//             'icon': Icons.article, // default icon; customize if you want
//             'title': service['service_ne'] ?? 'सेवा',
//             'color': Colors.blueGrey, // default color; customize if you want
//           };
//         }).toList();

//     setState(() {
//       dbServices = loadedServices;
//     });
//   }

//   Future<void> _playAudio() async {
//     try {
//       await _audioPlayer.play(AssetSource('audio/nepali.mp3'));
//     } catch (e) {
//       print('Audio error: $e');
//     }
//   }

//   @override
//   void dispose() {
//     _audioPlayer.dispose();
//     _scrollController.dispose();
//     _autoScrollTimer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final crossAxisCount =
//         screenWidth > 1000
//             ? 8
//             : screenWidth > 600
//             ? 4
//             : 3;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Header Section
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Image.asset('assets/images/logonepal.jpg', height: 60),
//                       SizedBox(width: 8),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Text(
//                               'भानु नगरपालिका',
//                               style: TextStyle(
//                                 color: Color(0xFFcd0711),
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Text(
//                               'नगर कार्यपालिकाको कार्यालय',
//                               style: TextStyle(
//                                 color: Color(0xFFcd0711),
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Text(
//                               'तनहुँ',
//                               style: TextStyle(
//                                 color: Color(0xFF2056ae),
//                                 fontSize: 12,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(width: 8),
//                       Flexible(
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 height: 90,
//                                 padding: EdgeInsets.all(4),
//                                 decoration: BoxDecoration(
//                                   color: Color(0xFFF1EEEE),
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(
//                                     color: Color(0xFFDBD8D8),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: FittedBox(
//                                   fit: BoxFit.scaleDown,
//                                   alignment: Alignment.centerLeft,
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       _buildInfoRow(
//                                         Icons.phone,
//                                         '०६५-४२६६३०',
//                                         Colors.red,
//                                         12,
//                                       ),
//                                       _buildInfoRow(
//                                         Icons.language,
//                                         'bhanu.gov.np',
//                                         Colors.blue,
//                                         12,
//                                       ),
//                                       _buildInfoRow(
//                                         Icons.email,
//                                         'bhanu@gmail.com',
//                                         Colors.green,
//                                         12,
//                                       ),
//                                       _buildInfoRow(
//                                         Icons.phone,
//                                         '०६५-४२६०३८',
//                                         Colors.amber,
//                                         12,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 6),
//                             Opacity(
//                               opacity: 0.5,
//                               child: Image.asset(
//                                 'assets/images/flag1.gif',
//                                 height: 60,
//                                 width: 40,
//                                 fit: BoxFit.contain,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),

//             // News Marquee
//             Container(
//               width: double.infinity,
//               height: 26,
//               color: Color(0xFF2E64C7),
//               child: Row(
//                 children: [
//                   Material(
//                     color: Color(0xFF233072),
//                     child: Container(
//                       height: 16,
//                       width: 130,
//                       alignment: Alignment.center,
//                       child: Text(
//                         '📢 सूचनाहरु:',
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.yellow,
//                         ),
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: Marquee(
//                       text:
//                           '🔴 Latest Updates: Flutter 4.0 released! | Nepal ranks top in tourism | AI advancements reshape industries',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                       velocity: 38.0,
//                       blankSpace: 20,
//                     ),
//                   ),
//                   Material(
//                     color: Color(0xFFDC688F),
//                     borderRadius: BorderRadius.circular(8),
//                     child: Container(
//                       height: 14,
//                       width: 80,
//                       alignment: Alignment.center,
//                       child: Text(
//                         TimeOfDay.now().format(context),
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 8,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 8),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: GridView.builder(
//                   controller: _scrollController,
//                   itemCount: items.length,
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: crossAxisCount,
//                     crossAxisSpacing: 16,
//                     mainAxisSpacing: 16,
//                     childAspectRatio: 0.9,
//                   ),
//                   itemBuilder: (context, index) {
//                     final item = items[index];
//                     final bool isFocused = _focusedIndex == index;

//                     return FocusableActionDetector(
//                       autofocus: index == 0,
//                       onShowFocusHighlight:
//                           (focused) => setState(
//                             () => _focusedIndex = focused ? index : -1,
//                           ),
//                       child: InkWell(
//                         borderRadius: BorderRadius.circular(8),
//                         onTap: () async {
//                           await _playAudio();
//                           await Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder:
//                                   (context) => NewsPresenterPage(
//                                     serialNumber: index + 1,
//                                   ),
//                             ),
//                           );
//                           await _audioPlayer.stop();
//                         },
//                         child: AnimatedContainer(
//                           duration: Duration(milliseconds: 150),
//                           decoration: BoxDecoration(
//                             color: Colors.grey[300],
//                             borderRadius: BorderRadius.circular(8),
//                             border: Border.all(
//                               color: Color(0xFFDBD8D8),
//                               width: 1,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black12,
//                                 blurRadius: 4,
//                                 offset: Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           padding: const EdgeInsets.all(4),
//                           child: Center(
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(
//                                   item['icon'],
//                                   size: 30,
//                                   color: item['color'],
//                                 ),
//                                 SizedBox(height: 6),
//                                 Text(
//                                   item['title'],
//                                   textAlign: TextAlign.center,
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(
//     IconData icon,
//     String text,
//     Color bgColor,
//     double fontSize,
//   ) {
//     return Row(
//       children: [
//         CircleAvatar(
//           backgroundColor: bgColor,
//           radius: 10,
//           child: Icon(icon, size: 12, color: Colors.white),
//         ),
//         SizedBox(width: 4),
//         Text(text, style: TextStyle(fontSize: fontSize, color: Colors.black)),
//       ],
//     );
//   }
// }
