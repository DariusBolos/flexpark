import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class RouteResult {
  final List<LatLng> points;
  final double distanceKm;
  final double durationMinutes;

  RouteResult({required this.points, required this.distanceKm, required this.durationMinutes});
}

class RouteService {
  static final RouteService _instance = RouteService._internal();
  factory RouteService() => _instance;
  RouteService._internal();

  Future<RouteResult?> fetchRoute({required LatLng from, required LatLng to}) async {
    final url = Uri.parse('https://router.project-osrm.org/route/v1/driving/${from.longitude},${from.latitude};${to.longitude},${to.latitude}?overview=full&geometries=geojson');
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        final response = await http.get(url).timeout(const Duration(seconds: 8));
        if (response.statusCode != 200) {
          continue;
        }
        final data = jsonDecode(response.body);
        if (data['routes'] == null || data['routes'].isEmpty) {
          return null;
        }
        final route = data['routes'][0];
        final coordinates = route['geometry']['coordinates'] as List;
        final points = coordinates
            .map((pair) => LatLng((pair[1] as num).toDouble(), (pair[0] as num).toDouble()))
            .toList();
        final distanceKm = (route['distance'] as num).toDouble() / 1000;
        final durationMinutes = (route['duration'] as num).toDouble() / 60;
        return RouteResult(points: points, distanceKm: distanceKm, durationMinutes: durationMinutes);
      } catch (_) {
        await Future.delayed(const Duration(milliseconds: 300));
      }
    }
    return null;
  }
}
