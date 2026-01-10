import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../models/car.dart';
import '../widgets/car_detail_modal.dart';
import '../widgets/map_settings_drawer.dart';
import '../widgets/listing_form_sheet.dart';
import 'nearby_listings_screen.dart';
import '../widgets/user_menu.dart';
import 'bookings_list_screen.dart';
import '../services/auth_service.dart';
import '../services/location_service.dart';

class CarRentalMapScreen extends StatefulWidget {
  const CarRentalMapScreen({super.key});

  @override
  State<CarRentalMapScreen> createState() => _CarRentalMapScreenState();
}

class _CarRentalMapScreenState extends State<CarRentalMapScreen> {
  final MapController _mapController = MapController();
  MapSettings _mapSettings = MapSettings.defaults();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  static const LatLng _initialPosition = LatLng(46.7712, 23.6236);

  final List<Car> _availableCars = [
    Car(
      id: '1',
      name: 'Fortuner GR',
      imageUrl:
          'https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?w=400',
      pricePerDay: 45.00,
      currency: 'RON',
      position: const LatLng(46.7702, 23.5886),
      distance: 2.80,
      fuelType: 'Diesel',
      fuelCapacity: '50L',
      acceleration: '0-100km/s: 8s',
      coolSystem: 'Cool Climate',
      returnAddress: 'Piata Unirii 12, Cluj-Napoca',
    ),
    Car(
      id: '2',
      name: 'BMW X5',
      imageUrl:
          'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=400',
      pricePerDay: 65.00,
      currency: 'RON',
      position: const LatLng(46.7770, 23.6010),
      distance: 1.50,
      fuelType: 'Petrol',
      fuelCapacity: '60L',
      acceleration: '0-100km/s: 6s',
      coolSystem: 'Cool Climate',
      returnAddress: 'Strada Memorandumului 5, Cluj-Napoca',
    ),
    Car(
      id: '3',
      name: 'Mercedes GLC',
      imageUrl:
          'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=400',
      pricePerDay: 55.00,
      currency: 'RON',
      position: const LatLng(46.7650, 23.6100),
      distance: 3.20,
      fuelType: 'Diesel',
      fuelCapacity: '55L',
      acceleration: '0-100km/s: 7s',
      coolSystem: 'Cool Climate',
      returnAddress: 'Calea Dorobantilor 102, Cluj-Napoca',
    ),
    Car(
      id: '4',
      name: 'Audi Q7',
      imageUrl:
          'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=400',
      pricePerDay: 70.00,
      currency: 'RON',
      position: const LatLng(46.7780, 23.6400),
      distance: 1.80,
      fuelType: 'Diesel',
      fuelCapacity: '70L',
      acceleration: '0-100km/s: 5.5s',
      coolSystem: 'Cool Climate',
      returnAddress: 'Strada Alexandru Vaida Voevod 53, Cluj-Napoca',
    ),
  ];

  final List<Car> _userListings = [];
  final LocationService _locationService = LocationService();

  LatLng _userLocation = _initialPosition;
  bool _hasUserLocation = false;
  bool _isLocatingUser = false;

  @override
  void initState() {
    super.initState();
    _loadUserLocation(animateToLocation: true);
  }

  List<Car> _getAllListings() => [..._availableCars, ..._userListings];

  List<Car> _getFilteredCars() {
    final allCars = _getAllListings();
    if (_mapSettings.showMyListingsOnly) {
      return allCars.where((car) => car.isUserOwned).toList();
    }
    return allCars.where((car) {
      if (car.isUserOwned) {
        return true;
      }
      if (car.pricePerDay < _mapSettings.minPrice ||
          car.pricePerDay > _mapSettings.maxPrice) {
        return false;
      }

      if (car.fuelType.toLowerCase() == 'diesel' &&
          !_mapSettings.showDieselCars) {
        return false;
      }
      if (car.fuelType.toLowerCase() == 'petrol' &&
          !_mapSettings.showPetrolCars) {
        return false;
      }
      if (car.fuelType.toLowerCase() == 'electric' &&
          !_mapSettings.showElectricCars) {
        return false;
      }

      return true;
    }).toList();
  }

  Future<void> _loadUserLocation({bool animateToLocation = false}) async {
    if (_isLocatingUser) return;
    setState(() => _isLocatingUser = true);
    try {
      final position = await _locationService.getCurrentLatLng();
      if (!mounted) return;
      setState(() {
        _userLocation = position;
        _hasUserLocation = true;
        _isLocatingUser = false;
      });
      if (animateToLocation) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final currentZoom = _mapController.camera.zoom;
          final targetZoom = currentZoom < 14 ? 14.0 : currentZoom;
          _mapController.move(position, targetZoom);
        });
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _isLocatingUser = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to get location: $error')));
    }
  }

  void _onLocateMePressed() {
    _loadUserLocation(animateToLocation: true);
  }

  void _onMarkerTapped(Car car) {
    _showCarDetailModal(car);
  }

  void _showCarDetailModal(Car car) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CarDetailModal(
        car: car,
        onDelete: car.isUserOwned ? () => _deleteUserListing(car.id) : null,
      ),
    );
  }

  void _onSettingsChanged(MapSettings settings) {
    setState(() {
      _mapSettings = settings;
    });
  }

  String _getTileLayerUrl() {
    switch (_mapSettings.mapStyle) {
      case MapStyleType.satellite:
        return 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}';
      case MapStyleType.terrain:
        return 'https://tile.opentopomap.org/{z}/{x}/{y}.png';
      case MapStyleType.standard:
        return 'https://{s}.basemaps.cartocdn.com/dark_nolabels/{z}/{x}/{y}{r}.png';
    }
  }

  bool _hasActiveFilters() {
    final defaults = MapSettings.defaults();
    return _mapSettings.minPrice != defaults.minPrice ||
        _mapSettings.maxPrice != defaults.maxPrice ||
        _mapSettings.showDieselCars != defaults.showDieselCars ||
        _mapSettings.showPetrolCars != defaults.showPetrolCars ||
        _mapSettings.showElectricCars != defaults.showElectricCars ||
        _mapSettings.mapStyle != defaults.mapStyle;
  }

  List<Marker> _buildMarkers() {
    final filteredCars = _getFilteredCars();
    return filteredCars.map((car) {
      final gradientColors = car.isUserOwned
          ? const [Color(0xFF2ECC71), Color(0xFF27AE60)]
          : const [Color(0xFF5B9BD5), Color(0xFF4472C4)];
      final iconData = car.listingType == ListingType.parking
          ? Icons.local_parking
          : Icons.directions_car;
      return Marker(
        point: car.position,
        width: 42,
        height: 42,
        child: GestureDetector(
          onTap: () => _onMarkerTapped(car),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradientColors,
              ),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: gradientColors.first.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(iconData, color: Colors.white, size: 20),
          ),
        ),
      );
    }).toList();
  }

  Future<void> _openListingForm() async {
    final center = _mapController.camera.center;
    final Car? listing = await showModalBottomSheet<Car>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ListingFormSheet(initialPosition: center),
    );
    if (listing != null) {
      setState(() {
        _userListings.add(listing);
      });
      _mapController.move(listing.position, _mapController.camera.zoom);
    }
  }

  void _openNearbyListings() {
    final listings = _getAllListings();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NearbyListingsScreen(
          listings: listings,
          userLocation: _mapController.camera.center,
          radiusKm: _mapSettings.searchRadius,
        ),
      ),
    );
  }

  void _deleteUserListing(String id) {
    setState(() {
      _userListings.removeWhere((car) => car.id == id);
    });
    Navigator.of(context).maybePop();
  }

  void _showProfileSheet() {
    final auth = context.read<AuthService>();
    final user = auth.currentUser;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white12,
                    child: Icon(
                      Icons.person_outline,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  title: Text(
                    user?.username ?? 'FlexPark User',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(user?.email ?? ''),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Email',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.email ?? '',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Member since',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'March 2024',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white24),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openUserMenu() {
    final auth = context.read<AuthService>();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => UserMenu(
        onViewProfile: () {
          Navigator.of(sheetContext).pop();
          _showProfileSheet();
        },
        onViewBookings: () {
          Navigator.of(sheetContext).pop();
          if (!mounted) return;
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const BookingsListScreen()));
        },
        onOpenSettings: () {
          Navigator.of(sheetContext).pop();
          _scaffoldKey.currentState?.openEndDrawer();
        },
        onLogout: () async {
          Navigator.of(sheetContext).pop();
          await auth.logout();
          if (!mounted) return;
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/login', (route) => false);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: MapSettingsDrawer(
        currentSettings: _mapSettings,
        onSettingsChanged: _onSettingsChanged,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _initialPosition,
              initialZoom: 14.0,
              minZoom: 3.0,
              maxZoom: 18.0,
              interactionOptions: InteractionOptions(
                flags: _mapSettings.rotateGesturesEnabled
                    ? InteractiveFlag.all
                    : InteractiveFlag.all & ~InteractiveFlag.rotate,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: _getTileLayerUrl(),
                userAgentPackageName: 'com.example.flexpark',
                maxZoom: 19,
                subdomains: const ['a', 'b', 'c', 'd'],
              ),
              if (_mapSettings.mapStyle == MapStyleType.standard)
                TileLayer(
                  urlTemplate:
                      'https://{s}.basemaps.cartocdn.com/dark_only_labels/{z}/{x}/{y}{r}.png',
                  userAgentPackageName: 'com.example.flexpark',
                  maxZoom: 19,
                  subdomains: const ['a', 'b', 'c', 'd'],
                ),
              if (_mapSettings.showMyLocation && _hasUserLocation)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _userLocation,
                      width: 50,
                      height: 50,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF5B9BD5).withOpacity(0.25),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF5B9BD5),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF5B9BD5).withOpacity(0.3),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: CircleAvatar(
                            radius: 6,
                            backgroundColor: Color(0xFF5B9BD5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              MarkerLayer(markers: _buildMarkers()),
            ],
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: _openNearbyListings,
                      ),
                    ),

                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.account_circle,
                                  color: Colors.black,
                                ),
                                onPressed: _openUserMenu,
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.tune,
                                  color: Colors.black,
                                ),
                                onPressed: () {
                                  _scaffoldKey.currentState?.openEndDrawer();
                                },
                              ),
                            ],
                          ),
                        ),
                        if (_hasActiveFilters())
                          Positioned(
                            right: 8,
                            top: 8,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 120,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: _isLocatingUser ? null : _onLocateMePressed,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _isLocatingUser ? 0.7 : 1,
                    child: Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF5B9BD5).withOpacity(0.25),
                            blurRadius: 14,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: _isLocatingUser
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF5B9BD5),
                                  ),
                                ),
                              )
                            : const Icon(
                                Icons.my_location,
                                color: Color(0xFF5B9BD5),
                                size: 24,
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: _openListingForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    elevation: 6,
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text(
                    'List for Rent',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
