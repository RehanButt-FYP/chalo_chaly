import 'package:get/get.dart';
import 'package:ride_share/services/storage_service.dart';
import 'package:ride_share/utils/constants/api_endpoints.dart';
import '../models/ride.dart';


class RideService extends GetConnect  {
  final String apiUrl = ApiConstants.baseURL;

  @override
  void onInit() {
    httpClient.baseUrl = apiUrl;
    httpClient.timeout = const Duration(minutes: 3);
    super.onInit();
  }

  // Fetches available rides for a given destination
  Future<List<Ride>> getAvailableRides(String destination) async {
    // final token = await StorageService.getUserInfo();     // Fetch saved token
    // final response = await get('${ApiConstants.getRides}?destination=$destination', headers: {
    //   'Authorization': 'Bearer ${token["access_token"]}',
    // });

    // if (response.status.hasError) {
    //   return Future.error(response.statusText ?? "Error fetching rides");
    // } else {
      return ([
        {
          "id": "ride_001",
          "driver_name": "Ahmed Khan",
          "driver_profile_image": "https://example.com/images/drivers/ahmed.jpg",
          "vehicle_type": "Sedan",
          "vehicle_model": "Toyota Corolla",
          "vehicle_plate": "LEB-1234",
          "available_seats": 2,
          "departure_location": "DHA Phase 6, Lahore",
          "destination": "Gulberg, Lahore",
          "departure_time": "2026-01-02T09:30:00",
          "price_per_seat": 500,
          "passengers": [
            {
              "name": "Ali Raza",
              "profile_image": "https://example.com/images/passengers/ali.jpg",
              "departure_location": "Defence Mor, Lahore"
            },
            {
              "name": "Usman Tariq",
              "profile_image": "https://example.com/images/passengers/usman.jpg",
              "departure_location": "Khayaban-e-Ittehad, Lahore"
            }
          ]
        },
        {
          "id": "ride_002",
          "driver_name": "Bilal Ahmed",
          "driver_profile_image": "https://example.com/images/drivers/bilal.jpg",
          "vehicle_type": "Hatchback",
          "vehicle_model": "Suzuki Swift",
          "vehicle_plate": "ISB-5678",
          "available_seats": 3,
          "departure_location": "F-10 Markaz, Islamabad",
          "destination": "Blue Area, Islamabad",
          "departure_time": "2026-01-02T18:00:00",
          "price_per_seat": 350,
          "passengers": [
            {
              "name": "Hassan Ali",
              "profile_image": "https://example.com/images/passengers/hassan.jpg",
              "departure_location": "G-9, Islamabad"
            }
          ]
        }
      ] as List).map((ride) => Ride.fromJson(ride)).toList();
    // }
  }
  
  // Fetches all rides booked by the current user
  Future<List<Ride>> getUserBookedRides() async {
    // final token = await StorageService.getUserInfo();
    // final response =
    // await get(ApiConstants.bookedRides, headers: {
    //   'Authorization': 'Bearer ${token["access_token"]}',
    // });

    // if (response.status.hasError) {
    //   return Future.error(response.statusText ?? "Error fetching booked rides");
    // } else {
      return ([
        {
          "id": "ride_001",
          "driver_name": "Ahmed Khan",
          "driver_profile_image": "https://example.com/images/drivers/ahmed.jpg",
          "vehicle_type": "Sedan",
          "vehicle_model": "Toyota Corolla",
          "vehicle_plate": "LEB-1234",
          "available_seats": 2,
          "departure_location": "DHA Phase 6, Lahore",
          "destination": "Gulberg, Lahore",
          "departure_time": "2026-01-02T09:30:00",
          "price_per_seat": 500,
          "passengers": [
            {
              "name": "Ali Raza",
              "profile_image": "https://example.com/images/passengers/ali.jpg",
              "departure_location": "Defence Mor, Lahore"
            },
            {
              "name": "Usman Tariq",
              "profile_image": "https://example.com/images/passengers/usman.jpg",
              "departure_location": "Khayaban-e-Ittehad, Lahore"
            }
          ]
        },
        {
          "id": "ride_002",
          "driver_name": "Bilal Ahmed",
          "driver_profile_image": "https://example.com/images/drivers/bilal.jpg",
          "vehicle_type": "Hatchback",
          "vehicle_model": "Suzuki Swift",
          "vehicle_plate": "ISB-5678",
          "available_seats": 3,
          "departure_location": "F-10 Markaz, Islamabad",
          "destination": "Blue Area, Islamabad",
          "departure_time": "2026-01-02T18:00:00",
          "price_per_seat": 350,
          "passengers": [
            {
              "name": "Hassan Ali",
              "profile_image": "https://example.com/images/passengers/hassan.jpg",
              "departure_location": "G-9, Islamabad"
            }
          ]
        }
      ]
      as List).map((ride) => Ride.fromJson(ride)).toList();
    // }
  }

  // Books a ride by sending a POST request
  Future<bool> bookRide(String rideId) async {
    final token = await StorageService.getUserInfo();
    final response = await post('${ApiConstants.bookRide}/$rideId/book', {}, headers: {
      'Authorization': 'Bearer ${token["access_token"]}',
    });

    return !response.status.hasError;
  }
}
