import 'package:flutter/material.dart';

// Mapbox token - replace with your actual token
const String MAPBOX_TOKEN =
    'pk.eyJ1IjoicmFqZW5kcmE5OTUwIiwiYSI6ImNtajhsajg0MDAxYnYzcHF0c3Z1bjM0OGIifQ.VQCWQADfuUyVO_6Qch8jUQ';

class MapboxMapWidget extends StatefulWidget {
  final double height;
  final bool showCurrentLocation;
  final VoidCallback? onMapCreated;
  final double latitude;
  final double longitude;
  final int zoomLevel;

  const MapboxMapWidget({
    Key? key,
    this.height = 200,
    this.showCurrentLocation = true,
    this.onMapCreated,
    this.latitude = 17.3850,
    this.longitude = 78.4867,
    this.zoomLevel = 14,
  }) : super(key: key);

  @override
  State<MapboxMapWidget> createState() => _MapboxMapWidgetState();
}

class _MapboxMapWidgetState extends State<MapboxMapWidget> {
  late double _currentLatitude;
  late double _currentLongitude;
  late int _zoomLevel;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _currentLatitude = widget.latitude;
    _currentLongitude = widget.longitude;
    _zoomLevel = widget.zoomLevel;
    if (widget.showCurrentLocation) {
      _initializeMap();
    }
  }

  Future<void> _initializeMap() async {
    // Simulate loading the map
    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _isLoading = false;
    });

    widget.onMapCreated?.call();
  }

  String _getMapboxStaticMapUrl() {
    // Generate Mapbox Static Maps API URL
    // Format: https://api.mapbox.com/styles/v1/{id}/static/{lon},{lat},{zoom},{bearing},{pitch}/{width}x{height}{@2x}{?access_token}
    final mapUrl =
        'https://api.mapbox.com/styles/v1/mapbox/streets-v12/static/'
        '${_currentLongitude},${_currentLatitude},${_zoomLevel},0,0/'
        '600x400@2x?access_token=$MAPBOX_TOKEN';
    return mapUrl;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      color: Colors.grey[300],
      child: Stack(
        children: [
          // Map Image
          if (!_isLoading)
            Image.network(
              _getMapboxStaticMapUrl(),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.map, size: 50, color: Colors.grey[600]),
                        const SizedBox(height: 8),
                        Text(
                          'Map View',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          // Loading Indicator
          if (_isLoading)
            Container(
              color: Colors.grey[300],
              child: const Center(child: CircularProgressIndicator()),
            ),
          // Current Location Label
          if (widget.showCurrentLocation)
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Current Location',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          // Center Pin Marker
          Positioned(
            top: widget.height / 2 - 6,
            left: widget.height / 2 - 6,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: const Color(0xFF0052CC),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(51), blurRadius: 4),
                ],
              ),
            ),
          ),
          // Locate Button
          if (widget.showCurrentLocation)
            Positioned(
              bottom: 16,
              right: 16,
              child: GestureDetector(
                onTap: _initializeMap,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0052CC),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withAlpha(76), blurRadius: 6),
                    ],
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ),
          // Mapbox Attribution
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.white70,
              child: const Text(
                '© Mapbox',
                style: TextStyle(fontSize: 8, color: Colors.black54),
              ),
            ),
          ),
          // Coordinates Display (optional)
          if (widget.showCurrentLocation && !_isLoading)
            Positioned(
              bottom: 50,
              left: 16,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Lat: ${_currentLatitude.toStringAsFixed(4)}\nLng: ${_currentLongitude.toStringAsFixed(4)}',
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
