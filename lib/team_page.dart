// DONE*
// THIS IS TEAM PAGE HIERARCHY
import 'package:flutter/material.dart'; // Flutter UI ko lagi import gareko

void main() => runApp(
  MaterialApp(home: TeamPage()),
); // App start huney thau, TeamPage load garxa

class TeamPage extends StatelessWidget {
  // Team members ko list define gareko
  final List<TeamMember> teamMembers = [
    TeamMember(
      name: 'Jane Smith',
      position: 'Chairperson',
      imageUrl: 'assets/images/profile.jpeg',
      bio: 'Leads municipal policy.', // K kaam garxa bhanera chhoto intro
      contact: '9841234567',
      address: 'Bhaktapur, Nepal',
    ),
    TeamMember(
      name: 'Emily Davis',
      position: 'Secretary',
      imageUrl: 'assets/images/profile.jpeg',
      bio: 'Handles records and communications.',
      contact: '9812345678',
      address: 'Pokhara, Nepal',
    ),
    TeamMember(
      name: 'Michael Wilson',
      position: 'Treasurer',
      imageUrl: 'assets/images/profile.jpeg',
      bio: 'Manages budget.',
      contact: '9823456789',
      address: 'Chitwan, Nepal',
    ),
    TeamMember(
      name: 'Robert Johnson',
      position: 'Vice-Chairperson',
      imageUrl: 'assets/images/profile.jpeg',
      bio: 'Assists the chairperson.',
      contact: '9807654321',
      address: 'Lalitpur, Nepal',
    ),
    TeamMember(
      name: 'Alice Brown',
      position: 'Member',
      imageUrl: 'assets/images/profile.jpeg',
      bio: 'Ward representative.',
      contact: '9856741234',
      address: 'Biratnagar, Nepal',
    ),
    TeamMember(
      name: 'John Carter',
      position: 'Member',
      imageUrl: 'assets/images/profile.jpeg',
      bio: 'Ward representative.',
      contact: '9801234567',
      address: 'Dharan, Nepal',
    ),
  ];

  // Mayor ko data alag define gareko
  final TeamMember mayor = TeamMember(
    name: 'Shree Dhiraj Subedi',
    position: 'Mayor',
    imageUrl: 'assets/images/profile.jpeg',
    bio: 'Responsible for overall administration of the municipality.',
    contact: '9876543210',
    address: 'Kathmandu, Nepal',
  );

  @override
  Widget build(BuildContext context) {
    // Device ko screen width anusar card ko size define garincha
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth < 600 ? screenWidth * 0.9 : 400;

    return Scaffold(
      appBar: AppBar(
        title: Text('Team Hierarchy'), // App bar ma title dekhauxa
        backgroundColor: Colors.redAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: SizedBox(
              width: cardWidth,
              height: 480,
              child: TeamMemberCard(
                member: mayor,
                isMayor: true,
              ), // Mayor ko card
            ),
          ),
          SizedBox(height: 24), // Space dincha
          buildGrid(
            context,
            teamMembers,
          ), // Aru team members ko grid build huncha
        ],
      ),
    );
  }

  // Team member haru horizontal wrap ma show garna wrap widget use gareko
  Widget buildGrid(BuildContext context, List<TeamMember> members) {
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth < 600 ? screenWidth * 0.9 : 400;

    return Wrap(
      spacing: 16, // Horizontal space between cards
      runSpacing: 16, // Vertical space
      alignment: WrapAlignment.center, // Center aligned
      children:
          members.map((member) {
            return SizedBox(
              width: cardWidth,
              height: 480,
              child: TeamMemberCard(member: member), // Member ko card banaune
            );
          }).toList(),
    );
  }
}

// TeamMember class le ek jana ko sabai info hold garxa
class TeamMember {
  final String name, position, imageUrl, bio, contact, address;

  TeamMember({
    required this.name,
    required this.position,
    required this.imageUrl,
    required this.bio,
    required this.contact,
    required this.address,
  });
}

// Yo widget le ek jana team member ko info card ma display garxa
class TeamMemberCard extends StatelessWidget {
  final TeamMember member;
  final bool isMayor;

  const TeamMemberCard({required this.member, this.isMayor = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: isMayor ? 6 : 4, // Mayor ho vane ali ucha elevation
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color:
                  isMayor
                      ? Colors.red[50]
                      : Colors.white, // Mayor ho vane background halka red
              border: Border(bottom: BorderSide(color: Colors.red, width: 2)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  'assets/images/logonepal.jpg',
                  height: 60,
                ), // Left ma logo
                Column(
                  children: [
                    Text(
                      'भानु नगरपालिका', // Organization ko naam
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.red[800],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'नगर कार्यपालिकाको कार्यालय',
                      style: TextStyle(fontSize: 14, color: Colors.red[800]),
                    ),
                    Text(
                      'तनहुँ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                Image.asset(
                  'assets/images/flag.png',
                  height: 60,
                ), // Right ma flag
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: isMayor ? 60 : 50, // Mayor ho vane photo thulo
                    backgroundImage: AssetImage(member.imageUrl), // Photo
                  ),
                  SizedBox(height: 14),
                  Text(
                    member.name, // Naam
                    style: TextStyle(
                      fontSize: isMayor ? 20 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color:
                          isMayor
                              ? Colors.red
                              : Colors.blue, // Post ko background color
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      member.position, // Post
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMayor ? 15 : 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    member.bio, // Short intro
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12),
                  Text(
                    '📞 ${member.contact}', // Phone number
                    style: TextStyle(fontSize: 14, color: Colors.green[800]),
                  ),
                  Text(
                    '📍 ${member.address}', // Address
                    style: TextStyle(fontSize: 14, color: Colors.deepPurple),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
