import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(220), // same height as before
      child: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Column(
          children: [
            // 🔵 News Marquee
            Container(
              width: double.infinity,
              height: 26,
              color: const Color(0xFF2E64C7),
              child: Row(
                children: [
                  Material(
                    color: const Color(0xFF233072),
                    child: Container(
                      height: 16,
                      width: 130,
                      alignment: Alignment.center,
                      child: const Text(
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
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      velocity: 38.0,
                      blankSpace: 20,
                    ),
                  ),
                ],
              ),
            ),

            // ✅ Header Section (Original Height)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logo
                      Image.asset('assets/images/logonepal.jpg', height: 60),
                      const SizedBox(width: 8),

                      // Municipality Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: const [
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
                      const SizedBox(width: 8),

                      // Contact Box + Flag
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Container(
                                height: 90,
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1EEEE),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFFDBD8D8),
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
                                      _contactRow(
                                        Icons.phone,
                                        '०६५-४२६६३०',
                                        bg: Colors.red,
                                      ),
                                      _contactRow(
                                        Icons.language,
                                        'bhanu.gov.np',
                                        bg: Colors.blue,
                                      ),
                                      _contactRow(
                                        Icons.email,
                                        'bhanu@gmail.com',
                                        bg: Colors.green,
                                      ),
                                      _contactRow(
                                        Icons.phone,
                                        '०६५-४२६०३८',
                                        bg: Colors.amber,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Opacity(
                              opacity: 0.5,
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
          ],
        ),
      ),
    );
  }

  // ✅ Contact Row Widget (kept private here)
  static Widget _contactRow(
    IconData icon,
    String text, {
    Color bg = Colors.grey,
    Color color = Colors.black,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: bg,
            child: Icon(icon, color: Colors.white, size: 20),
            radius: 18,
          ),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(color: color, fontSize: 16)),
        ],
      ),
    );
  }
}
