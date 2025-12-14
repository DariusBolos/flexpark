import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/car.dart';
import 'bookings_list_screen.dart';
import '../widgets/car_detail_modal.dart';

class NearbyListingsScreen extends StatefulWidget {
  final List<Car> listings;
  final LatLng userLocation;
  final double radiusKm;

  const NearbyListingsScreen({
    super.key,
    required this.listings,
    required this.userLocation,
    required this.radiusKm,
  });

  @override
  State<NearbyListingsScreen> createState() => _NearbyListingsScreenState();
}

class _NearbyListingsScreenState extends State<NearbyListingsScreen> {
  ListingType? _filterType;
  late double _radiusKm;
  List<Car> _filtered = [];

  @override
  void initState() {
    super.initState();
    _radiusKm = widget.radiusKm;
    _applyFilter(shouldSetState: false);
  }

  void _applyFilter({bool shouldSetState = true}) {
    final Distance haversine = const Distance();
    final double radiusMeters = _radiusKm * 1000;
    final filtered = widget.listings.where((car) {
      final distanceMeters = haversine(widget.userLocation, car.position);
      if (distanceMeters > radiusMeters) return false;
      if (_filterType == null) return true;
      return car.listingType == _filterType;
    }).toList();

    if (shouldSetState) {
      setState(() {
        _filtered = filtered;
      });
    } else {
      _filtered = filtered;
    }
  }

  void _onFilterChanged(ListingType? type) {
    setState(() {
      _filterType = type;
    });
    _applyFilter();
  }

  void _onRadiusChanged(double value) {
    setState(() {
      _radiusKm = value;
    });
    _applyFilter();
  }

  void _openDetails(Car car) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CarDetailModal(car: car),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Nearby Listings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookingsListScreen()),
            ),
            child: const Text(
              'My Bookings',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          _buildFilterChips(),
          const SizedBox(height: 12),
          _buildRadiusSelector(),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No listings nearby.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final car = _filtered[index];
                      return _ListingCard(
                        car: car,
                        onTap: () => _openDetails(car),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        children: [
          ChoiceChip(
            label: const Text('All'),
            selected: _filterType == null,
            onSelected: (_) => _onFilterChanged(null),
          ),
          ChoiceChip(
            label: const Text('Cars'),
            selected: _filterType == ListingType.car,
            onSelected: (_) => _onFilterChanged(ListingType.car),
          ),
          ChoiceChip(
            label: const Text('Parking Spots'),
            selected: _filterType == ListingType.parking,
            onSelected: (_) => _onFilterChanged(ListingType.parking),
          ),
        ],
      ),
    );
  }

  Widget _buildRadiusSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Search radius',
                style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
              ),
              Text(
                '${_radiusKm.toStringAsFixed(0)} km',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Slider(
          value: _radiusKm.clamp(1, 100),
          min: 1,
          max: 100,
          divisions: 99,
          label: '${_radiusKm.toStringAsFixed(0)} km',
          onChanged: _onRadiusChanged,
        ),
      ],
    );
  }
}

class _ListingCard extends StatelessWidget {
  final Car car;
  final VoidCallback onTap;

  const _ListingCard({required this.car, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isParking = car.listingType == ListingType.parking;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: car.isUserOwned ? Colors.green : Colors.blue,
          child: Icon(isParking ? Icons.local_parking : Icons.directions_car, color: Colors.white),
        ),
        title: Text(
          car.name,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${car.pricePerDay.toStringAsFixed(0)} ${car.currency}/day · ${isParking ? 'Parking' : car.fuelType}',
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
