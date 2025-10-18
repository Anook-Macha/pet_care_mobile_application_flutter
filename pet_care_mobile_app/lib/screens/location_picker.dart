import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/location_provider.dart';
 
class LocationPicker extends StatelessWidget {
  const LocationPicker({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Select Location', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.location_city),
            title: const Text('Hyderabad'),
            onTap: () {
              Provider.of<LocationProvider>(context, listen: false).setLocation('Hyderabad');
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.location_city),
            title: const Text('Bengaluru'),
            onTap: () {
              Provider.of<LocationProvider>(context, listen: false).setLocation('Bengaluru');
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.location_city),
            title: const Text('Pune'),
            onTap: () {
              Provider.of<LocationProvider>(context, listen: false).setLocation('Pune');
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.my_location),
            title: const Text('Use Current Location'),
            onTap: () {
              // Mock
              Provider.of<LocationProvider>(context, listen: false).setLocation('Hyderabad');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}