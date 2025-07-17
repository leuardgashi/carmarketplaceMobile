import 'package:flutter/material.dart';
import '../models/car_listing.dart';
import '../models/car_image.dart';
import '../core/services/car_image_service.dart';

const String kServerBaseUrl = 'http://192.168.200.250:8888';

class CarDetailsScreen extends StatefulWidget {
  final CarListing car;
  const CarDetailsScreen({super.key, required this.car});

  @override
  State<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends State<CarDetailsScreen> {
  late Future<List<CarImage>> _futureImages;

  @override
  void initState() {
    super.initState();
    _futureImages = CarImageService().fetchImagesForCar(widget.car.id);
  }

  String getFullImageUrl(String? url) {
    if (url == null || url.isEmpty) return '';
    if (url.startsWith('http://') || url.startsWith('https://')) return url;
    return kServerBaseUrl + url;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.car.title ?? 'Car Details')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FutureBuilder<List<CarImage>>(
              future: _futureImages,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Container(
                    height: 220,
                    alignment: Alignment.center,
                    child: const CircularProgressIndicator(),
                  );
                }
                final images = snapshot.data ?? [];
                if (images.isEmpty) {
                  return Container(
                    height: 220,
                    color: Colors.grey[200],
                    child: const Icon(
                      Icons.directions_car,
                      size: 100,
                      color: Colors.grey,
                    ),
                  );
                }
                return SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    itemCount: images.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, idx) {
                      final imgUrl = getFullImageUrl(images[idx].imageUrl);
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: imgUrl.isNotEmpty
                            ? Image.network(
                                imgUrl,
                                width: 320,
                                height: 220,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 320,
                                height: 220,
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.directions_car,
                                  size: 100,
                                  color: Colors.grey,
                                ),
                              ),
                      );
                    },
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.car.title ?? 'No Title',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.car.price != null
                        ? '\$${widget.car.price!.toStringAsFixed(0)} ${widget.car.currency ?? ''}'
                        : 'Price on request',
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (widget.car.description != null &&
                      widget.car.description!.isNotEmpty)
                    Text(
                      widget.car.description!,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  const SizedBox(height: 16),
                  Divider(),
                  _infoRow(
                    'Mileage',
                    widget.car.mileageKm != null
                        ? '${widget.car.mileageKm} km'
                        : '-',
                  ),
                  _infoRow(
                    'Year',
                    widget.car.manufactureYear?.toString() ?? '-',
                  ),
                  _infoRow('Color', widget.car.color ?? '-'),
                  _infoRow(
                    'Power',
                    widget.car.powerHp != null
                        ? '${widget.car.powerHp} HP'
                        : '-',
                  ),
                  _infoRow(
                    'Engine Size',
                    widget.car.engineSize != null
                        ? '${widget.car.engineSize} L'
                        : '-',
                  ),
                  _infoRow('Doors', widget.car.doors?.toString() ?? '-'),
                  _infoRow('Seats', widget.car.seats?.toString() ?? '-'),
                  _infoRow('VIN', widget.car.vin ?? '-'),
                  _infoRow(
                    'Active',
                    widget.car.isActive == true ? 'Yes' : 'No',
                  ),
                  _infoRow(
                    'Created',
                    widget.car.createdAt?.toLocal().toString().split(' ')[0] ??
                        '-',
                  ),
                  _infoRow(
                    'Updated',
                    widget.car.updatedAt?.toLocal().toString().split(' ')[0] ??
                        '-',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
