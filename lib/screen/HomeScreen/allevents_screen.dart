import 'package:flutter/material.dart';
import 'package:flutter_tablet_ui/model/event.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/event_controller.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AlleventsScreen extends StatefulWidget {
  const AlleventsScreen({super.key});

  @override
  State<AlleventsScreen> createState() => _AlleventsScreenState();
}

class _AlleventsScreenState extends State<AlleventsScreen> {
  final controller = Get.put(EventController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardWidth = size.width / 3.2;
    final cardHeight = size.height * 0.55;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final filteredEvents = controller.filteredEvents;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildCategoryChips(),

            const SizedBox(height: 10),
            Expanded(
              child: _buildUpcomingEvents(
                filteredEvents,
                cardWidth,
                cardHeight,
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildUpcomingEvents(
    List<Event> filteredEvents,
    double width,
    double height,
  ) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: filteredEvents.isNotEmpty
          ? GridView.builder(
              key: ValueKey(controller.selectedCategory.value),
              padding: const EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: width / height,
              ),
              itemCount: filteredEvents.length,
              itemBuilder: (context, index) {
                return EventCard(
                  event: filteredEvents[index],
                  width: width,
                  height: height,
                );
              },
            )
          : Center(
              child: Text(
                'No events found in ${controller.selectedCategory.value}',
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
    );
  }

  SizedBox _buildCategoryChips() {
    return SizedBox(
      height: 60,
      child: Obx(() {
        final categories = controller.getAllCategories();
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () => controller.filterByCategory(categories[index]),
            child: CategoryChip(
              label: categories[index],
              isSelected:
                  controller.selectedCategory.value == categories[index],
            ),
          ),
        );
      }),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color.fromARGB(255, 124, 91, 216)
            : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.blue.shade100,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final Event event;
  final double width;
  final double height;

  const EventCard({
    super.key,
    required this.event,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: event.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),

              Container(
                height: 110,
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  color: Color.fromRGBO(255, 255, 255, 0.95),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.eventName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            event.location,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 233, 228, 245),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            '₹${event.price}',
                            style: const TextStyle(
                              color: Color.fromARGB(255, 124, 75, 214),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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
