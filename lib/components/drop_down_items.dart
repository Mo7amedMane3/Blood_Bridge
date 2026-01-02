import 'package:blood_bridge/config/data/api/hospital.dart';
import 'package:dropdown_search/dropdown_search.dart';

class DropdownItems {
  DropdownItems._();

  // Create a singleton instance of HospitalList
  static final HospitalList _hospitalList = HospitalList();

  static final List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  // List of genders
  static final List<String> genders = [
    'Male',
    'Female',
  ];

  // Fallback hospitals list when API fails
  static final List<String> _fallbackHospitals = [
    'Hospital 1',
    'Hospital 2',
    'Hospital 3',
    'Hospital 4',
  ];

  // List of all Egyptian cities
  static final List<String> egyptCities = [
    'Cairo',
    'Alexandria',
    'Giza',
    'Luxor',
    'Aswan',
    'Port Said',
    'Suez',
    'Ismailia',
    'Tanta',
    'Mansoura',
    'Zagazig',
    'Damietta',
    'Asyut',
    'Minya',
    'Beni Suef',
    'Faiyum',
    'Sohag',
    'Qena',
    'Hurghada',
    'Sharm El Sheikh',
    'Damanhur',
    'El Mahalla El Kubra',
    'Kafr El Sheikh',
    'Banha',
    'Arish',
    'Marsa Matruh',
    'Safaga',
    'Qalyubia',
    '10th of Ramadan City',
    '6th of October City',
  ];

  static Future<List<String>> getCities(
      String filter, LoadProps? loadProps) async {
    if (filter.isEmpty) {
      return egyptCities;
    }

    return egyptCities
        .where((city) => city.toLowerCase().contains(filter.toLowerCase()))
        .toList();
  }

  static Future<List<String>> getBloodTypes(
      String filter, LoadProps? loadProps) async {
    if (filter.isEmpty) {
      return bloodTypes;
    }

    return bloodTypes
        .where((type) => type.toLowerCase().contains(filter.toLowerCase()))
        .toList();
  }

  static Future<List<String>> getGenders(
      String filter, LoadProps? loadProps) async {
    if (filter.isEmpty) {
      return genders;
    }

    return genders
        .where((gender) => gender.toLowerCase().contains(filter.toLowerCase()))
        .toList();
  }

  static Future<List<String>> getHospitals(
      String filter, LoadProps? loadProps) async {
    try {
      // Fetch hospitals from API
      final List<String> hospitalsList = await _hospitalList.getHospitals();

      if (filter.isEmpty) {
        return hospitalsList;
      }

      return hospitalsList
          .where((hospital) =>
              hospital.toLowerCase().contains(filter.toLowerCase()))
          .toList();
    } catch (e) {
      // Fallback to static list if API fails
      print('Error fetching hospitals: $e');

      if (filter.isEmpty) {
        return _fallbackHospitals;
      }

      return _fallbackHospitals
          .where((hospital) =>
              hospital.toLowerCase().contains(filter.toLowerCase()))
          .toList();
    }
  }

  static DropdownSearchOnFind<String> get citiesOnFind {
    return (String filter, LoadProps? loadProps) =>
        getCities(filter, loadProps);
  }

  static DropdownSearchOnFind<String> get bloodTypesOnFind {
    return (String filter, LoadProps? loadProps) =>
        getBloodTypes(filter, loadProps);
  }

  static DropdownSearchOnFind<String> get gendersOnFind {
    return (String filter, LoadProps? loadProps) =>
        getGenders(filter, loadProps);
  }

  static DropdownSearchOnFind<String> get hospitalsOnFind {
    return (String filter, LoadProps? loadProps) =>
        getHospitals(filter, loadProps);
  }
}
