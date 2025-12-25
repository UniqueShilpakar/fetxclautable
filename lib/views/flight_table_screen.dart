import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxclautable/controllers/flight_controller.dart';

class FlightTableScreen extends StatelessWidget {
  const FlightTableScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final FlightController controller = Get.put(FlightController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Onta - Query Table example'),
        backgroundColor: Color(0xFF113C7C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Table section
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: DataTable(
                      headingRowColor: MaterialStateProperty.all(
                        Color(0xFF113C7C),
                      ),
                      border: TableBorder.all(color: Colors.grey),
                      columnSpacing: 20,
                      headingTextStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.white,
                      ),
                      dataTextStyle: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                      columns: const [
                        DataColumn(label: Text('SN')),
                        DataColumn(label: Text('Q_ID')),
                        DataColumn(label: Text('ENTRY DATE')),
                        DataColumn(label: Text('LEDGER NAME')),
                        DataColumn(label: Text('PURPOSE')),
                        DataColumn(label: Text('TRAVEL DATE')),
                        DataColumn(label: Text('RETURN DATE')),
                        DataColumn(label: Text('FROM')),
                        DataColumn(label: Text('TO')),
                        DataColumn(label: Text('NO OF PAX')),
                        DataColumn(label: Text('DAYS')),
                        DataColumn(label: Text('AIRLINES')),
                        DataColumn(label: Text('PAX NAME')),
                        DataColumn(label: Text('AGENT')),
                        DataColumn(label: Text('T_NUMBER')),
                        DataColumn(label: Text('T_STATUS')),
                        DataColumn(label: Text('REMARKS')),
                      ],
                      rows: controller.paginatedFlights.map((flight) {
                        return DataRow(
                          cells: [
                            DataCell(Text(flight.sn.toString())),
                            DataCell(Text(flight.bookingCode)),
                            DataCell(Text(flight.entryDate)),
                            DataCell(Text(flight.ledgerName)),
                            DataCell(Text(flight.purpose)),
                            DataCell(Text(flight.travelDate)),
                            DataCell(Text(flight.returnDate)),
                            DataCell(Text(flight.from)),
                            DataCell(Text(flight.to)),
                            DataCell(Text(flight.noOfPax.toString())),
                            DataCell(Text(flight.days.toString())),
                            DataCell(Text(flight.airlines)),
                            DataCell(Text(flight.paxName)),
                            DataCell(Text(flight.agent)),
                            DataCell(Text(flight.tNumber)),
                            DataCell(Text(flight.tStatus)),
                            DataCell(Text(flight.remarks)),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              );
            }),
          ),

          // Pagination controls
          Obx(
            () => Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade300, width: 1),
                ),
              ),
              child: Row(
                children: [
                  // Show entries text
                  Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Text(
                      'Showing ${controller.startEntry} to ${controller.endEntry} of ${controller.totalEntries} entries',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Right side pagination buttons
                  Row(
                    children: [
                      // Previous button
                      _PaginationButton(
                        onPressed: controller.currentPage.value > 1
                            ? () => controller.goToPage(
                                controller.currentPage.value - 1,
                              )
                            : null,
                        child: Icon(
                          Icons.arrow_back,
                          size: 18,
                          color: controller.currentPage.value > 1
                              ? Colors.grey.shade700
                              : Colors.grey.shade400,
                        ),
                      ),
                      // Page numbers
                      ...controller.getPageNumbers().map((page) {
                        if (page == '...') {
                          return Container(
                            width: 40,
                            height: 40,
                            alignment: Alignment.center,
                            child: Text(
                              '...',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }
                        final pageNum = page as int;
                        final isCurrentPage =
                            controller.currentPage.value == pageNum;

                        return _PaginationButton(
                          onPressed: () => controller.goToPage(pageNum),
                          isActive: isCurrentPage,
                          child: Text(
                            pageNum.toString(),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: isCurrentPage
                                  ? Colors.white
                                  : Colors.grey.shade700,
                            ),
                          ),
                        );
                      }).toList(),
                      // Next button
                      _PaginationButton(
                        onPressed: controller.currentPage.value <
                                controller.totalPages
                            ? () => controller
                                .goToPage(controller.currentPage.value + 1)
                            : null,
                        child: Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: controller.currentPage.value <
                                  controller.totalPages
                              ? Colors.grey.shade700
                              : Colors.grey.shade400,
                        ),
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaginationButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final bool isActive;

  const _PaginationButton({
    required this.child,
    this.onPressed,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        color: isActive ? const Color(0xFF1565C0) : Colors.white,
        borderRadius: BorderRadius.circular(4),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(4),
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(
                color: isActive
                    ? const Color(0xFF1565C0)
                    : Colors.grey.shade300,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}