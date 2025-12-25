class FlightModel {
  final int sn;
  final String bookingCode;
  final String entryDate;
  final String ledgerName;
  final String purpose;
  final String travelDate;
  final String returnDate;
  final String from;
  final String to;
  final int noOfPax;
  final int days;
  final String airlines;
  final String paxName;
  final String agent;
  final String tNumber;
  final String tStatus;
  final String remarks;

  FlightModel({
    required this.sn,
    required this.bookingCode,
    required this.entryDate,
    required this.ledgerName,
    required this.purpose,
    required this.travelDate,
    required this.returnDate,
    required this.from,
    required this.to,
    required this.noOfPax,
    required this.days,
    required this.airlines,
    required this.paxName,
    required this.agent,
    required this.tNumber,
    required this.tStatus,
    required this.remarks,
  });

  //convert to json
  Map<String, dynamic> toJson() {
    return {
      'sn': sn,
      'bookingCode': bookingCode,
      'entryDate': entryDate,
      'ledgerName': ledgerName,
      'purpose': purpose,
      'travelDate': travelDate,
      'returnDate': returnDate,
      'from': from,
      'to': to,
      'noOfPax': noOfPax,
      'days': days,
      'airlines': airlines,
      'paxName': paxName,
      'agent': agent,
      'tNumber': tNumber,
      'tStatus': tStatus,
      'remarks': remarks,
    };
  }

  // create from json
  factory FlightModel.formJson(Map<String, dynamic> json) {
    return FlightModel(
      sn: json['sn'],
       bookingCode: json['bookingCode'],
      entryDate: json['entryDate'],
      ledgerName: json['ledgerName'],
      purpose: json['purpose'],
      travelDate: json['travelDate'],
      returnDate: json['returnDate'],
      from: json['from'],
      to: json['to'],
      noOfPax: json['noOfPax'],
      days: json['days'],
      airlines: json['airlines'],
      paxName: json['paxName'],
      agent: json['agent'],
      tNumber: json['tNumber'],
      tStatus: json['tStatus'],
      remarks: json['remarks'],
    );
  }
}
