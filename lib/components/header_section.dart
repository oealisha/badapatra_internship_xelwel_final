import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side - Logo
          Image.asset('assets/images/logonepal.jpg', height: 120),

          // Middle - Title Section
          Column(
            children: [
              Text(
                'भानु नगरपालिका',
                style: TextStyle(
                  color: Color(0xFFcd0711),
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'नगर कार्यपालिकाको कार्यालय',
                style: TextStyle(
                  color: Color(0xFFcd0711),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'तनहुँ',
                style: TextStyle(color: Color(0xFF2056ae), fontSize: 18),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 28, vertical: 5),
                decoration: BoxDecoration(
                  color: Color(0xFFcc0000),
                  borderRadius: BorderRadius.circular(24),
                ),
                margin: EdgeInsets.only(top: 5),
                child: Text(
                  'नागरिक बडापत्र',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),

          // Right side - Contact details
          Row(
            children: [
              Container(
                height: 180,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 241, 238, 238),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Color.fromARGB(255, 219, 216, 216),
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildContactRow(
                      icon: Icons.phone,
                      color: Color.fromARGB(255, 169, 6, 22),
                      text: '०६५-४२६६३०',
                    ),
                    SizedBox(height: 4),
                    _buildContactRow(
                      icon: Icons.language,
                      color: Color.fromARGB(255, 6, 104, 184),
                      text: 'bhanu.gov.np',
                    ),
                    SizedBox(height: 4),
                    _buildContactRow(
                      icon: Icons.email,
                      color: Color.fromARGB(255, 7, 179, 13),
                      text: 'bhanu@gmail.com',
                    ),
                    SizedBox(height: 4),
                    _buildContactRow(
                      icon: Icons.phone,
                      color: Color.fromARGB(255, 192, 145, 7),
                      text: '०६५-४२६०३८',
                    ),
                  ],
                ),
              ),
              // Flag image
              AnimatedOpacity(
                opacity: 0.3,
                duration: Duration(minutes: 30),
                child: Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Image.asset('assets/images/flag1.gif', height: 110),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow({
    required IconData icon,
    required Color color,
    required String text,
  }) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white, size: 18),
          radius: 18,
        ),
        SizedBox(width: 6),
        Text(text, style: TextStyle(color: Colors.black, fontSize: 14)),
      ],
    );
  }
}
