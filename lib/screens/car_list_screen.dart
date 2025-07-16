import 'package:flutter/material.dart';
import '../core/services/car_listing_service.dart';
import '../models/car_listing.dart';

class CarListScreen extends StatefulWidget {
  const CarListScreen({super.key});

  @override
  State<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  late Future<List<CarListing>> _futureCars;

  @override
  void initState() {
    super.initState();
    _futureCars = CarListingService().fetchCarListings(page: 1, pageSize: 50);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Car Marketplace')),
      body: Container(
        color: const Color(0xFFF5F5F5),
        child: FutureBuilder<List<CarListing>>(
          future: _futureCars,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: \\${snapshot.error}'));
            }
            final cars = snapshot.data ?? [];
            if (cars.isEmpty) {
              return const Center(child: Text('No cars found.'));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cars.length,
              itemBuilder: (context, index) {
                final car = cars[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      // TODO: Navigate to car details
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 120,
                          height: 90,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                            ),
                            image:
                                car.primaryImageUrl != null &&
                                    car.primaryImageUrl!.isNotEmpty
                                ? DecorationImage(
                                    image: NetworkImage(car.primaryImageUrl!),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                            color: Colors.grey[200],
                          ),
                          child:
                              (car.primaryImageUrl == null ||
                                  car.primaryImageUrl!.isEmpty)
                              ? const Icon(
                                  Icons.directions_car,
                                  size: 48,
                                  color: Colors.grey,
                                )
                              : null,
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  car.title ?? 'No Title',
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  car.description ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.speed,
                                      size: 18,
                                      color: Colors.deepPurple[300],
                                    ),
                                    const SizedBox(width: 4),
                                    Text('\\${car.mileageKm ?? '-'} km'),
                                    const SizedBox(width: 16),
                                    Icon(
                                      Icons.calendar_today,
                                      size: 18,
                                      color: Colors.deepPurple[300],
                                    ),
                                    const SizedBox(width: 4),
                                    Text('\\${car.manufactureYear ?? '-'}'),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  car.price != null
                                      ? '\\${car.price!.toStringAsFixed(0)} \\${car.currency ?? ''}'
                                      : 'Price on request',
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
