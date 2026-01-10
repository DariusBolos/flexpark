import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import '../models/car.dart';
import 'listing_location_picker.dart';
import '../utils/responsive.dart';

class ListingFormSheet extends StatefulWidget {
  final LatLng initialPosition;

  const ListingFormSheet({super.key, required this.initialPosition});

  @override
  State<ListingFormSheet> createState() => _ListingFormSheetState();
}

class _ListingFormSheetState extends State<ListingFormSheet> {
  static const String _defaultFuelCapacity = '50L';
  static const String _defaultAcceleration = '0-100km/s: 8s';
  static const String _defaultCoolSystem = 'Cool Climate';

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _dimensionsController = TextEditingController();
  final TextEditingController _fitNotesController = TextEditingController();
  final TextEditingController _fuelCapacityController = TextEditingController(
    text: _defaultFuelCapacity,
  );
  final TextEditingController _accelerationController = TextEditingController(
    text: _defaultAcceleration,
  );
  final TextEditingController _coolSystemController = TextEditingController(
    text: _defaultCoolSystem,
  );
  final TextEditingController _returnAddressController =
      TextEditingController();

  bool _isParkingSpot = false;
  bool _isUnderground = false;
  bool _hasWeatherProtection = false;
  String _selectedFuelType = 'Petrol';
  XFile? _pickedImage;
  LatLng? _selectedPosition;

  @override
  void initState() {
    super.initState();
    _selectedPosition = widget.initialPosition;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    _notesController.dispose();
    _dimensionsController.dispose();
    _fitNotesController.dispose();
    _fuelCapacityController.dispose();
    _accelerationController.dispose();
    _coolSystemController.dispose();
    _returnAddressController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        _pickedImage = file;
        _imageUrlController.text = file.path;
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final double price = double.tryParse(_priceController.text) ?? 0;
    final listing = Car(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text,
      imageUrl: _pickedImage != null
          ? _pickedImage!.path
          : _imageUrlController.text.isNotEmpty
          ? _imageUrlController.text
          : 'https://images.unsplash.com/photo-1489515217757-5fd1be406fef?w=400',
      pricePerDay: price,
      currency: 'RON',
      position: _selectedPosition ?? widget.initialPosition,
      distance: 0.2,
      fuelType: _isParkingSpot ? 'N/A' : _selectedFuelType,
      fuelCapacity: _isParkingSpot ? 'N/A' : _fuelCapacityController.text,
      acceleration: _isParkingSpot ? 'N/A' : _accelerationController.text,
      coolSystem: _isParkingSpot ? 'N/A' : _coolSystemController.text,
      listingType: _isParkingSpot ? ListingType.parking : ListingType.car,
      isUserOwned: true,
      parkingSpotDetails: _isParkingSpot
          ? ParkingSpotDetails(
              dimensions: _dimensionsController.text,
              isUnderground: _isUnderground,
              hasWeatherProtection: _hasWeatherProtection,
              vehicleFitNotes: _fitNotesController.text,
            )
          : null,
      notes: _notesController.text,
      returnAddress: _isParkingSpot
          ? null
          : _returnAddressController.text.trim().isEmpty
          ? null
          : _returnAddressController.text.trim(),
    );

    Navigator.of(context).pop(listing);
  }

  @override
  Widget build(BuildContext context) {
    final rs = context.rs;
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF151515),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: rs.spacing(24),
            right: rs.spacing(24),
            top: rs.vSpacing(16),
            bottom: MediaQuery.of(context).viewInsets.bottom + rs.vSpacing(24),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'List for Rent',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: rs.font(20),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: Colors.white70),
                      ),
                    ],
                  ),
                  SizedBox(height: rs.spacing(12)),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Car'),
                          selected: !_isParkingSpot,
                          onSelected: (_) {
                            setState(() {
                              _isParkingSpot = false;
                            });
                          },
                        ),
                      ),
                      SizedBox(width: rs.spacing(12)),
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Parking Spot'),
                          selected: _isParkingSpot,
                          onSelected: (_) {
                            setState(() {
                              _isParkingSpot = true;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: rs.spacing(16)),
                  _buildTextField(
                    controller: _nameController,
                    label: _isParkingSpot ? 'Spot nickname' : 'Car model',
                    rs: rs,
                    validator: (value) => value == null || value.isEmpty
                        ? 'This field is required'
                        : null,
                  ),
                  SizedBox(height: rs.spacing(12)),
                  _buildTextField(
                    controller: _priceController,
                    label: 'Price per day (RON)',
                    rs: rs,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'Enter a price';
                      if (double.tryParse(value) == null)
                        return 'Enter a valid number';
                      return null;
                    },
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                  ),
                  SizedBox(height: rs.spacing(12)),
                  _buildTextField(
                    controller: _imageUrlController,
                    label: 'Image URL (optional)',
                    rs: rs,
                  ),
                  SizedBox(height: rs.spacing(12)),
                  _buildTextField(
                    controller: _notesController,
                    label: 'Notes (optional)',
                    rs: rs,
                    maxLines: 2,
                  ),
                  SizedBox(height: rs.spacing(12)),
                  _buildLocationPicker(rs),
                  SizedBox(height: rs.spacing(12)),
                  if (!_isParkingSpot) ...[
                    _buildDropdownField(rs),
                    SizedBox(height: rs.spacing(12)),
                    _buildTextField(
                      controller: _fuelCapacityController,
                      label: 'Fuel capacity',
                      rs: rs,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter fuel capacity'
                          : null,
                    ),
                    SizedBox(height: rs.spacing(12)),
                    _buildTextField(
                      controller: _accelerationController,
                      label: 'Acceleration',
                      rs: rs,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter acceleration'
                          : null,
                    ),
                    SizedBox(height: rs.spacing(12)),
                    _buildTextField(
                      controller: _coolSystemController,
                      label: 'Cooling system',
                      rs: rs,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter cooling system'
                          : null,
                    ),
                  ] else ...[
                    _buildTextField(
                      controller: _dimensionsController,
                      label: 'Supported car dimensions',
                      rs: rs,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Provide dimensions'
                          : null,
                    ),
                    SizedBox(height: rs.spacing(12)),
                    _buildTextField(
                      controller: _fitNotesController,
                      label: 'Fits (vehicle types, max height, etc.)',
                      rs: rs,
                      validator: (value) => value == null || value.isEmpty
                          ? 'Provide fit details'
                          : null,
                    ),
                    SizedBox(height: rs.spacing(12)),
                    SwitchListTile(
                      value: _isUnderground,
                      onChanged: (value) =>
                          setState(() => _isUnderground = value),
                      title: const Text(
                        'Underground spot',
                        style: TextStyle(color: Colors.white70),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                    SwitchListTile(
                      value: _hasWeatherProtection,
                      onChanged: (value) =>
                          setState(() => _hasWeatherProtection = value),
                      title: const Text(
                        'Weather protected (covered)',
                        style: TextStyle(color: Colors.white70),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                  SizedBox(height: rs.spacing(12)),
                  if (!_isParkingSpot)
                    _buildTextField(
                      controller: _returnAddressController,
                      label: 'Return address (e.g., "123 Main St, Cluj")',
                      rs: rs,
                    ),
                  if (!_isParkingSpot) SizedBox(height: rs.spacing(12)),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(
                          vertical: rs.vSpacing(16),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(rs.radius(12)),
                        ),
                      ),
                      child: const Text(
                        'Publish Listing',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  SizedBox(height: rs.spacing(12)),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _pickImage,
                      icon: const Icon(
                        Icons.photo_library,
                        color: Colors.white70,
                      ),
                      label: Text(
                        _pickedImage != null
                            ? 'Change selected photo'
                            : 'Choose photo from device',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white24),
                        padding: EdgeInsets.symmetric(
                          vertical: rs.vSpacing(16),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(rs.radius(12)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required ResponsiveScale rs,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
    bool readOnly = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
      readOnly: readOnly,
      inputFormatters: inputFormatters,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rs.radius(12)),
          borderSide: const BorderSide(color: Colors.white24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rs.radius(12)),
          borderSide: const BorderSide(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildDropdownField(ResponsiveScale rs) {
    const fuelOptions = ['Petrol', 'Diesel', 'Gas', 'Electric'];
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Fuel type',
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rs.radius(12)),
          borderSide: const BorderSide(color: Colors.white24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rs.radius(12)),
          borderSide: const BorderSide(color: Colors.white),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedFuelType,
          dropdownColor: const Color(0xFF2A2A2A),
          iconEnabledColor: Colors.white,
          items: fuelOptions
              .map((fuel) => DropdownMenuItem(value: fuel, child: Text(fuel)))
              .toList(),
          onChanged: (value) {
            if (value == null) return;
            setState(() {
              _selectedFuelType = value;
            });
          },
        ),
      ),
    );
  }

  Future<void> _openLocationPicker() async {
    final LatLng? selection = await showModalBottomSheet<LatLng>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListingLocationPicker(
        initialPosition: _selectedPosition ?? widget.initialPosition,
      ),
    );
    if (selection != null) {
      setState(() => _selectedPosition = selection);
    }
  }

  Widget _buildLocationPicker(ResponsiveScale rs) {
    final coords = _selectedPosition;
    final labelText = coords != null
        ? '${coords.latitude.toStringAsFixed(4)}, ${coords.longitude.toStringAsFixed(4)}'
        : 'Tap to set location';
    return InkWell(
      onTap: _openLocationPicker,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Listing location',
          labelStyle: const TextStyle(color: Colors.white70),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(rs.radius(12)),
            borderSide: const BorderSide(color: Colors.white24),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(rs.radius(12)),
            borderSide: const BorderSide(color: Colors.white),
          ),
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.white70),
            SizedBox(width: rs.spacing(12)),
            Expanded(
              child: Text(
                labelText,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.map, color: Colors.white54),
          ],
        ),
      ),
    );
  }
}
