import 'package:flutter/material.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/event_controller.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/event_details_screen.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/event_select_controller.dart';
import 'package:flutter_tablet_ui/widgets/event_card.dart';
import 'package:get/get.dart';

class AllEventsTabletSplitScreen extends StatelessWidget {
  AllEventsTabletSplitScreen({super.key});

  final eventController = Get.put(EventController());
  final splitController = Get.put(TabletEventSplitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Obx(() {
        if (eventController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final events = eventController.allevents;

        return Row(
          children: [
            Expanded(
              flex: 4,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final event = events[index];
                  return Obx(
                    () => EventListTile(
                      event: event,
                      isSelected: splitController.isSelected(event),
                      onTap: () => splitController.selectEvent(event),
                    ),
                  );
                },
              ),
            ),

            const VerticalDivider(width: 1),

            Expanded(
              flex: 6,
              child: Obx(() {
                final event = splitController.selectedEvent.value;

                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: event == null
                      ? const Center(
                          key: ValueKey('empty'),
                          child: Text(
                            'Select an event to view details',
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        )
                      : Eventdetails(
                          key: ValueKey(event.eventId),
                          event.description,
                          event.imageUrl,
                          event.eventName,
                          event.date,
                          event.location,
                          event.eventId,
                          event.price,
                          event.agendaList,
                        ),
                );
              }),
            ),
          ],
        );
      }),
    );
  }
}
