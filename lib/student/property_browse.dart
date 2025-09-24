import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PropertyBrowsePage extends StatelessWidget {
  const PropertyBrowsePage({super.key});

  final List<Map<String, dynamic>> properties = const [
    {
      'id': 'property1',
      'title': 'Nairobi Apartment',
      'lat': -1.28333,
      'lng': 36.81667,
      'price': 25000,
      'type': 'Apartment',
    },
    {
      'id': 'property2',
      'title': 'Westlands Studio',
      'lat': -1.27000,
      'lng': 36.80000,
      'price': 18000,
      'type': 'Studio',
    },
    {
      'id': 'property3',
      'title': 'Kilimani Bedsitter',
      'lat': -1.29900,
      'lng': 36.78000,
      'price': 12000,
      'type': 'Bedsitter',
    },
  ];

  @override
  Widget build(BuildContext context) {
    String selectedType = 'All';
    List<Map<String, dynamic>> filteredProperties = properties;

    return StatefulBuilder(
      builder: (context, setState) {
        filteredProperties = selectedType == 'All'
            ? properties
            : properties.where((p) => p['type'] == selectedType).toList();
        return Scaffold(
          appBar: AppBar(title: const Text('Browse Housing')),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Text('Filter:'),
                    const SizedBox(width: 8),
                    DropdownButton<String>(
                      value: selectedType,
                      items: const [
                        DropdownMenuItem(value: 'All', child: Text('All')),
                        DropdownMenuItem(
                          value: 'Apartment',
                          child: Text('Apartment'),
                        ),
                        DropdownMenuItem(
                          value: 'Studio',
                          child: Text('Studio'),
                        ),
                        DropdownMenuItem(
                          value: 'Bedsitter',
                          child: Text('Bedsitter'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedType = value ?? 'All';
                        });
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: LatLng(-1.286389, 36.817223), // Nairobi CBD
                    zoom: 12,
                  ),
                  markers: {
                    for (var p in filteredProperties)
                      Marker(
                        markerId: MarkerId(p['id']),
                        position: LatLng(p['lat'], p['lng']),
                        infoWindow: InfoWindow(
                          title: p['title'],
                          snippet: 'Ksh ${p['price']} - ${p['type']}',
                        ),
                      ),
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Properties:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...filteredProperties.map(
                      (p) => ListTile(
                        title: Text(p['title']),
                        subtitle: Text('Ksh ${p['price']} - ${p['type']}'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
