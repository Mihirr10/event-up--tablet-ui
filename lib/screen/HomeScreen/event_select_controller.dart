import 'package:flutter_tablet_ui/model/event.dart';
import 'package:get/get.dart';

class TabletEventSplitController extends GetxController {
  final selectedEvent = Rx<Event?>(null);

  void selectEvent(Event event) {
    selectedEvent.value = event;
  }

  bool isSelected(Event event) {
    return selectedEvent.value?.eventId == event.eventId;
  }
}
