// import 'package:flutter/material.dart';

// class SidebarWidget extends StatelessWidget {
//   const SidebarWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           _buildMayorCard(),
//           const SizedBox(height: 16),
//           _buildDeputyMayorCard(),
//           const SizedBox(height: 16),
//           _buildQRBox(),
//         ],
//       ),
//     );
//   }

//   Widget _buildMayorCard() {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.red[50],
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(10),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Image.asset('assets/logonepal.jpg', height: 60),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'भानु नगरपालिका',
//                         style: TextStyle(
//                           fontSize: 18,
//                           color: Colors.red[800],
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'नगर कार्यपालिकाको कार्यालय',
//                         style: TextStyle(fontSize: 14, color: Colors.red[800]),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 const CircleAvatar(
//                   radius: 50,
//                   backgroundImage: AssetImage('assets/mayor.jpg'),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'श्री धीरज सुवेदी',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 24,
//                     vertical: 6,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.red,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: const Text(
//                     'मेयर',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 _buildContactRow(Icons.phone, '९८७६५४३२१०'),
//                 const SizedBox(height: 8),
//                 _buildContactRow(Icons.email, 'mayor@bhanu.gov.np'),
//                 const SizedBox(height: 8),
//                 _buildContactRow(Icons.location_on, 'तनहुँ, नेपाल'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDeputyMayorCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         children: [
//           const CircleAvatar(
//             radius: 40,
//             backgroundImage: AssetImage('assets/deputy_mayor.jpg'),
//           ),
//           const SizedBox(height: 16),
//           const Text(
//             'उप-मेयर',
//             style: TextStyle(
//               fontSize: 18,
//               color: Colors.red,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             'श्रीमती सुनिता खड्का',
//             style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Colors.blue, Colors.lightBlueAccent],
//               ),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text(
//               'सम्पर्क: ९८५६०२०३०४',
//               style: TextStyle(color: Colors.white, fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQRBox() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         children: [
//           const Text(
//             'नागरिक बडापत्र कोड',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.blue,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Container(
//             height: 120,
//             width: 120,
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.blue, width: 2),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             alignment: Alignment.center,
//             child: const Text(
//               'QR',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'स्क्यान गर्नुहोस्',
//             style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildContactRow(IconData icon, String text) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Icon(icon, size: 20, color: Colors.blue),
//         const SizedBox(width: 8),
//         Text(text),
//       ],
//     );
//   }
// }

//sidebar_widget.dart
import 'package:flutter/material.dart';

class SidebarWidget extends StatelessWidget {
  const SidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildMayorCard(),
          const SizedBox(height: 16),
          _buildDeputyMayorCard(),
          const SizedBox(height: 16),
          _buildQRBox(),
        ],
      ),
    );
  }

  Widget _buildMayorCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red[50],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
            ),
            child: Row(
              children: [
                Image.asset('assets/images/logonepal.jpg', height: 60),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'भानु नगरपालिका',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.red[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'नगर कार्यपालिकाको कार्यालय',
                        style: TextStyle(fontSize: 14, color: Colors.red[800]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/alisha.jpg'),
                ),
                const SizedBox(height: 16),
                const Text(
                  'श्री धीरज सुवेदी',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'मेयर',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildContactRow(Icons.phone, '९८७६५४३२१०'),
                const SizedBox(height: 8),
                _buildContactRow(Icons.email, 'mayor@bhanu.gov.np'),
                const SizedBox(height: 8),
                _buildContactRow(Icons.location_on, 'तनहुँ, नेपाल'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeputyMayorCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage('assets/images/alisha.jpg'),
          ),
          const SizedBox(height: 16),
          const Text(
            'उप-मेयर',
            style: TextStyle(
              fontSize: 18,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'श्रीमती सुनिता खड्का',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.lightBlueAccent],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'सम्पर्क: ९८५६०२०३०४',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQRBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const Text(
            'नागरिक बडापत्र कोड',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Image.asset(
              'assets/images/qr_code.png', //qr code img
              height: 100,
              width: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'स्क्यान गर्नुहोस्',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }
}
