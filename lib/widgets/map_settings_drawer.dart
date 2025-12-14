import 'package:flutter/material.dart';

class MapSettingsDrawer extends StatefulWidget {
  final Function(MapSettings) onSettingsChanged;
  final MapSettings currentSettings;

  const MapSettingsDrawer({
    super.key,
    required this.onSettingsChanged,
    required this.currentSettings,
  });

  @override
  State<MapSettingsDrawer> createState() => _MapSettingsDrawerState();
}

class _MapSettingsDrawerState extends State<MapSettingsDrawer> {
  late MapSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.currentSettings.copy();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF121212),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  border: Border(
                    bottom: BorderSide(color: Color(0xFF2E2E2E)),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.settings, size: 28, color: Colors.white),
                    const SizedBox(width: 12),
                    const Text(
                      'Map Settings',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Text(
                      'Display Options',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),

                    SwitchListTile(
                      value: _settings.showTraffic,
                      onChanged: (value) {
                        setState(() {
                          _settings.showTraffic = value;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Show Traffic'),
                      subtitle: const Text('Display traffic conditions on map'),
                      secondary: const Icon(Icons.traffic),
                    ),

                    SwitchListTile(
                      value: _settings.showMyLocation,
                      onChanged: (value) {
                        setState(() {
                          _settings.showMyLocation = value;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Show My Location'),
                      subtitle: const Text('Display your current location'),
                      secondary: const Icon(Icons.my_location),
                    ),

                    SwitchListTile(
                      value: _settings.rotateGesturesEnabled,
                      onChanged: (value) {
                        setState(() {
                          _settings.rotateGesturesEnabled = value;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Rotate Gestures'),
                      subtitle: const Text('Allow map rotation with two fingers'),
                      secondary: const Icon(Icons.rotate_90_degrees_ccw),
                    ),

                    const SizedBox(height: 24),
                    const Text(
                      'Map Style',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),

                    RadioListTile<MapStyleType>(
                      value: MapStyleType.standard,
                      groupValue: _settings.mapStyle,
                      onChanged: (value) {
                        setState(() {
                          _settings.mapStyle = value!;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Standard'),
                      secondary: const Icon(Icons.map),
                    ),

                    RadioListTile<MapStyleType>(
                      value: MapStyleType.satellite,
                      groupValue: _settings.mapStyle,
                      onChanged: (value) {
                        setState(() {
                          _settings.mapStyle = value!;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Satellite'),
                      secondary: const Icon(Icons.satellite_alt),
                    ),

                    RadioListTile<MapStyleType>(
                      value: MapStyleType.terrain,
                      groupValue: _settings.mapStyle,
                      onChanged: (value) {
                        setState(() {
                          _settings.mapStyle = value!;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Terrain'),
                      secondary: const Icon(Icons.terrain),
                    ),

                    const SizedBox(height: 24),
                    const Text(
                      'Search Radius',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Search within:'),
                              Text(
                                '${_settings.searchRadius.toInt()} km',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          Slider(
                            value: _settings.searchRadius,
                            min: 1,
                            max: 50,
                            divisions: 49,
                            label: '${_settings.searchRadius.toInt()} km',
                            onChanged: (value) {
                              setState(() {
                                _settings.searchRadius = value;
                              });
                              widget.onSettingsChanged(_settings);
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    const Text(
                      'Filters',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    CheckboxListTile(
                      value: _settings.showDieselCars,
                      onChanged: (value) {
                        setState(() {
                          _settings.showDieselCars = value!;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Diesel Cars'),
                      secondary: const Icon(Icons.local_gas_station),
                    ),

                    CheckboxListTile(
                      value: _settings.showPetrolCars,
                      onChanged: (value) {
                        setState(() {
                          _settings.showPetrolCars = value!;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Petrol Cars'),
                      secondary: const Icon(Icons.local_gas_station),
                    ),

                    CheckboxListTile(
                      value: _settings.showElectricCars,
                      onChanged: (value) {
                        setState(() {
                          _settings.showElectricCars = value!;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Electric Cars'),
                      secondary: const Icon(Icons.electric_car),
                    ),

                    const SizedBox(height: 24),
                    const Text(
                      'Price Range',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${_settings.minPrice.toInt()} RON'),
                              Text('${_settings.maxPrice.toInt()} RON'),
                            ],
                          ),
                          RangeSlider(
                            values: RangeValues(_settings.minPrice, _settings.maxPrice),
                            min: 0,
                            max: 200,
                            divisions: 40,
                            labels: RangeLabels(
                              '${_settings.minPrice.toInt()} RON',
                              '${_settings.maxPrice.toInt()} RON',
                            ),
                            onChanged: (values) {
                              setState(() {
                                _settings.minPrice = values.start;
                                _settings.maxPrice = values.end;
                              });
                              widget.onSettingsChanged(_settings);
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    const Text(
                      'My Listings',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    SwitchListTile(
                      value: _settings.showMyListingsOnly,
                      onChanged: (value) {
                        setState(() {
                          _settings.showMyListingsOnly = value;
                        });
                        widget.onSettingsChanged(_settings);
                      },
                      title: const Text('Show My Listings Only'),
                      subtitle: const Text('Display only my saved listings'),
                      secondary: const Icon(Icons.list),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _settings = MapSettings.defaults();
                          });
                          widget.onSettingsChanged(_settings);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E2E2E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Reset to Defaults',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum MapStyleType {
  standard,
  satellite,
  terrain,
}

class MapSettings {
  bool showTraffic;
  bool showMyLocation;
  bool rotateGesturesEnabled;
  MapStyleType mapStyle;
  double searchRadius;
  bool showDieselCars;
  bool showPetrolCars;
  bool showElectricCars;
  bool showMyListingsOnly;
  double minPrice;
  double maxPrice;

  MapSettings({
    this.showTraffic = false,
    this.showMyLocation = true,
    this.rotateGesturesEnabled = true,
    this.mapStyle = MapStyleType.standard,
    this.searchRadius = 10.0,
    this.showDieselCars = true,
    this.showPetrolCars = true,
    this.showElectricCars = true,
    this.showMyListingsOnly = false,
    this.minPrice = 0,
    this.maxPrice = 200,
  });

  factory MapSettings.defaults() {
    return MapSettings();
  }

  MapSettings copy() {
    return MapSettings(
      showTraffic: showTraffic,
      showMyLocation: showMyLocation,
      rotateGesturesEnabled: rotateGesturesEnabled,
      mapStyle: mapStyle,
      searchRadius: searchRadius,
      showDieselCars: showDieselCars,
      showPetrolCars: showPetrolCars,
      showElectricCars: showElectricCars,
      showMyListingsOnly: showMyListingsOnly,
      minPrice: minPrice,
      maxPrice: maxPrice,
    );
  }
}
