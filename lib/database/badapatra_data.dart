import 'badapatra_model.dart';

class BadapatraData {
  static final List<Badapatra> sampleServices = [
    Badapatra(
      serviceEn: 'Birth Certificate',
      serviceNe: 'जन्म दर्ता',
      descriptionEn: 'Application for new birth certificate',
      descriptionNe: 'नयाँ जन्म दर्ताको लागि आवेदन',
      fee: 500.0,
      timeDays: 7,
      departmentEn: 'Civil Registration',
      departmentNe: 'नागरिक दर्ता',
      feedback: 'Standard processing time is 7 days',
    ),
    Badapatra(
      serviceEn: 'Marriage Certificate',
      serviceNe: 'विवाह दर्ता',
      descriptionEn: 'Application for marriage registration',
      descriptionNe: 'विवाह दर्ताको लागि आवेदन',
      fee: 1000.0,
      timeDays: 14,
      departmentEn: 'Civil Registration',
      departmentNe: 'नागरिक दर्ता',
      feedback: 'Requires two witnesses',
    ),
    Badapatra(
      serviceEn: 'Death Certificate',
      serviceNe: 'मृत्यु दर्ता',
      descriptionEn: 'Application for death registration',
      descriptionNe: 'मृत्यु दर्ताको लागि आवेदन',
      fee: 300.0,
      timeDays: 5,
      departmentEn: 'Civil Registration',
      departmentNe: 'नागरिक दर्ता',
      feedback: 'Requires medical certificate',
    ),
    Badapatra(
      serviceEn: 'Citizenship Certificate',
      serviceNe: 'नागरिकता प्रमाणपत्र',
      descriptionEn: 'Application for new citizenship',
      descriptionNe: 'नयाँ नागरिकताको लागि आवेदन',
      fee: 2000.0,
      timeDays: 30,
      departmentEn: 'Home Ministry',
      departmentNe: 'गृह मन्त्रालय',
      feedback: 'Requires father/mother citizenship copy',
    ),
    Badapatra(
      serviceEn: 'Passport Application',
      serviceNe: 'राहदानी आवेदन',
      descriptionEn: 'Application for new passport',
      descriptionNe: 'नयाँ राहदानीको लागि आवेदन',
      fee: 5000.0,
      timeDays: 21,
      departmentEn: 'Immigration Department',
      departmentNe: 'प्रवासी विभाग',
      feedback: 'Biometric data required',
    ),
  ];

  // Get service by ID
  static Badapatra? getServiceById(int id) {
    try {
      return sampleServices.firstWhere((service) => service.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get services by department (English)
  static List<Badapatra> getServicesByDepartment(String departmentEn) {
    return sampleServices
        .where((service) => service.departmentEn == departmentEn)
        .toList();
  }

  // Get services by department (Nepali)
  static List<Badapatra> getServicesByDepartmentNe(String departmentNe) {
    return sampleServices
        .where((service) => service.departmentNe == departmentNe)
        .toList();
  }

  // Get all departments (English)
  static List<String> getAllDepartments() {
    return sampleServices
        .map((service) => service.departmentEn)
        .toSet()
        .toList();
  }

  // Get all departments (Nepali)
  static List<String> getAllDepartmentsNe() {
    return sampleServices
        .map((service) => service.departmentNe)
        .toSet()
        .toList();
  }

  // Search services (both English and Nepali)
  static List<Badapatra> searchServices(String query) {
    return sampleServices.where((service) {
      return service.serviceEn.toLowerCase().contains(query.toLowerCase()) ||
          service.serviceNe.toLowerCase().contains(query.toLowerCase()) ||
          service.descriptionEn?.toLowerCase().contains(query.toLowerCase()) ==
              true ||
          service.descriptionNe?.toLowerCase().contains(query.toLowerCase()) ==
              true;
    }).toList();
  }
}
