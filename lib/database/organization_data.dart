import 'organization_model.dart';

class OrganizationData {
  // Default organization data for Bhanu Municipality
  static final Organization bhanuMunicipality = Organization(
    name: 'भानु नगरपालिका',
    logo: 'assets/images/bhanu_logo.png',
    phone: '०६५-४२६६३०, ०६५-४२६०३८',
    email: 'info@bhanumunicipality.gov.np',
    website: 'www.bhanumunicipality.gov.np',
  );

  // Sample municipalities data (could be used for dropdowns or references)
  static final List<Organization> sampleMunicipalities = [
    bhanuMunicipality,
    Organization(
      name: 'काठमाडौं महानगरपालिका',
      logo: 'assets/images/kathmandu_logo.png',
      phone: '०१-४२६६३०',
      email: 'info@kathmandu.gov.np',
      website: 'www.kathmandu.gov.np',
    ),
    Organization(
      name: 'पोखरा महानगरपालिका',
      logo: 'assets/images/pokhara_logo.png',
      phone: '०६१-४२६६३०',
      email: 'info@pokharamunicipality.gov.np',
      website: 'www.pokharamunicipality.gov.np',
    ),
  ];

  // Common contact methods for municipalities
  static final List<Map<String, String>> commonContacts = [
    {'type': 'Phone', 'value': '०६५-४२६६३०', 'icon': 'assets/icons/phone.png'},
    {
      'type': 'Email',
      'value': 'info@bhanumunicipality.gov.np',
      'icon': 'assets/icons/email.png',
    },
    {
      'type': 'Website',
      'value': 'www.bhanumunicipality.gov.np',
      'icon': 'assets/icons/website.png',
    },
    {
      'type': 'Emergency',
      'value': '०६५-४२६६६६',
      'icon': 'assets/icons/emergency.png',
    },
  ];

  // Department contacts within the organization
  static final List<Map<String, String>> departmentContacts = [
    {
      'department_en': 'Administration',
      'department_ne': 'प्रशासन',
      'phone': '०६५-४२६६३१',
      'email': 'admin@bhanumunicipality.gov.np',
    },
    {
      'department_en': 'Revenue',
      'department_ne': 'राजस्व',
      'phone': '०६५-४२६६३२',
      'email': 'revenue@bhanumunicipality.gov.np',
    },
    {
      'department_en': 'Planning',
      'department_ne': 'योजना',
      'phone': '०६५-४२६६३३',
      'email': 'planning@bhanumunicipality.gov.np',
    },
  ];

  // Social media links
  static final List<Map<String, String>> socialMediaLinks = [
    {
      'platform': 'Facebook',
      'handle': 'bhanumunicipality',
      'url': 'https://facebook.com/bhanumunicipality',
      'icon': 'assets/icons/facebook.png',
    },
    {
      'platform': 'Twitter',
      'handle': 'bhanu_municipality',
      'url': 'https://twitter.com/bhanu_municipality',
      'icon': 'assets/icons/twitter.png',
    },
    {
      'platform': 'YouTube',
      'handle': 'BhanuMunicipalityOfficial',
      'url': 'https://youtube.com/BhanuMunicipalityOfficial',
      'icon': 'assets/icons/youtube.png',
    },
  ];

  // Utility methods
  static Organization getDefaultOrganization() {
    return bhanuMunicipality;
  }

  static List<Organization> getAllMunicipalities() {
    return sampleMunicipalities;
  }

  static List<Map<String, String>> getCommonContacts() {
    return commonContacts;
  }

  static List<Map<String, String>> getDepartmentContacts() {
    return departmentContacts;
  }

  static List<Map<String, String>> getSocialMediaLinks() {
    return socialMediaLinks;
  }

  // Convert to map for database operations
  static Map<String, dynamic> getDefaultOrganizationMap() {
    return bhanuMunicipality.toMap();
  }
}
