class ApiConstants {
  static const String apiKey = 'AIzaSyBPk2i5hxX6QognnJw8kmEFNUUTFXS-NEw';
  static const String baseUrl =
      'https://console.cloud.google.com/google/maps-apis/api-list?project=synthetic-grail-386410';

  // Endpoint for Places Search
  static String searchNearby(String location, String radius, String keyword) {
    return '$baseUrl/nearbysearch/json?location=$location&radius=$radius&keyword=$keyword&key=$apiKey';
  }

  // Endpoint for Place Details
  static String placeDetails(String placeId) {
    return '$baseUrl/details/json?place_id=$placeId&key=$apiKey';
  }
}
