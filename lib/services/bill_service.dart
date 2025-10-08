import 'package:taqreerpro/Models/bill_model.dart';
import 'package:taqreerpro/database/database_helper.dart';

class BillService {
  static final BillService _instance = BillService._internal();
  factory BillService() => _instance;
  BillService._internal();

  final DatabaseHelper _databaseHelper = DatabaseHelper();

  Future<int> saveBill(Bill bill) async {
    try {
      return await _databaseHelper.saveBill(bill);
    } catch (e) {
      throw Exception('Failed to save bill: $e');
    }
  }

  Future<List<Bill>> getBills() async {
    try {
      return await _databaseHelper.getBills();
    } catch (e) {
      throw Exception('Failed to get bills: $e');
    }
  }

  // _getBillItems removed — callers should use DatabaseHelper.getBillItems when needed
}