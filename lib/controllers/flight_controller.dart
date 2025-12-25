import 'dart:math';
import 'package:get/state_manager.dart';
import 'package:getxclautable/models/flight_model.dart';

class FlightController extends GetxController {
  // Observable list of flights
  var flights = <FlightModel>[].obs;
  var isLoading = false.obs;

  // Pagination variables
  var currentPage = 1.obs;
  var itemsPerPage = 8.obs;

  // Paginated computed properties
  int get totalEntries => flights.length;

  int get totalPages =>
      totalEntries == 0 ? 1 : (totalEntries / itemsPerPage.value).ceil();

  int get startEntry =>
      totalEntries == 0 ? 0 : (currentPage.value - 1) * itemsPerPage.value + 1;

  int get endEntry {
    final end = currentPage.value * itemsPerPage.value;
    return end > totalEntries ? totalEntries : end;
  }

  // Paginated flights for current page
  List<FlightModel> get paginatedFlights {
    final startIndex = (currentPage.value - 1) * itemsPerPage.value;
    final endIndex = startIndex + itemsPerPage.value;

    if (startIndex >= flights.length) return [];
    if (endIndex >= flights.length) return flights.sublist(startIndex);

    return flights.sublist(startIndex, endIndex);
  }

  @override
  void onInit() {
    super.onInit();
    loadFlights();
  }

  void loadFlights() {
    isLoading.value = true;

    final ledgerNames = [
      'XYZ Travels',
      'XYZ Tours',
      'ABC Tours',
      'Eagle Tours',
    ];
    final purposes = ['tkt', 'refund', 'release', 'credit'];
    final destinations = ['DOH', 'IND', 'USA', 'CHI', 'AUS', 'HQK', 'SIN'];
    final airlines = [
      'Thai Airlines',
      'Qatar Airways',
      'Etihad Airways',
      'Singapore Airways',
      'Emirates',
    ];
    final passengerNames = [
      'Maya Tamang',
      'Maiya Maharjan',
      'Merin Raj',
      'Roshan Yakpal',
      'Amit Thapa',
      'Kristi Blon',
      'Sita Sharma',
      'Rita Gurung',
    ];
    final agents = ['ONTA', 'OATA', 'ONTAA', 'ONTA'];
    final statuses = [
      'Cancelled',
      'Processing',
      'Confirmed',
      'Credit',
      'Pending',
    ];

    flights.value = List.generate(200, (index) {
      final random = Random();
      final sn = index + 1;
      final entryDate = DateTime(2025, 1, 1).add(Duration(days: index % 30));
      final travelDate = entryDate.add(Duration(days: random.nextInt(30) + 1));
      final days = random.nextInt(25) + 5;
      final returnDate = travelDate.add(Duration(days: days));

      return FlightModel(
        sn: sn,
        bookingCode: '20/21/2025',
        entryDate: entryDate.toString().split(' ')[0],
        ledgerName: ledgerNames[random.nextInt(ledgerNames.length)],
        purpose: purposes[random.nextInt(purposes.length)],
        travelDate: travelDate.toString().split(' ')[0],
        returnDate: returnDate.toString().split(' ')[0],
        from: 'KTM',
        to: destinations[random.nextInt(destinations.length)],
        noOfPax: random.nextInt(6) + 1,
        days: days,
        airlines: airlines[random.nextInt(airlines.length)],
        paxName: passengerNames[random.nextInt(passengerNames.length)],
        agent: agents[random.nextInt(agents.length)],
        tNumber:
            'KTM-${destinations[random.nextInt(destinations.length)]}${random.nextInt(900) + 100}',
        tStatus: statuses[random.nextInt(statuses.length)],
        remarks: 'OK',
      );
    });

    isLoading.value = false;
  }

  // Navigate to specific page
  void goToPage(int page) {
    if (page >= 1 && page <= totalPages) {
      currentPage.value = page;
    }
  }

  // Generate page numbers with ellipses for pagination UI
  List<dynamic> getPageNumbers() {
    List<dynamic> pages = [];
    const maxVisible = 7;

    if (totalPages <= maxVisible) {
      for (int i = 1; i <= totalPages; i++) {
        pages.add(i);
      }
    } else {
      if (currentPage.value <= 4) {
        for (int i = 1; i <= 5; i++) {
          pages.add(i);
        }
        pages.add('...');
        pages.add(totalPages);
      } else if (currentPage.value >= totalPages - 3) {
        pages.add(1);
        pages.add('...');
        for (int i = totalPages - 4; i <= totalPages; i++) {
          pages.add(i);
        }
      } else {
        pages.add(1);
        pages.add('...');
        for (int i = currentPage.value - 1; i <= currentPage.value + 1; i++) {
          pages.add(i);
        }
        pages.add('...');
        pages.add(totalPages);
      }
    }
    return pages;
  }

  // Filter flights by status
  List<FlightModel> getFlightByStatus(String status) {
    return flights.where((flight) => flight.tStatus == status).toList();
  }
}