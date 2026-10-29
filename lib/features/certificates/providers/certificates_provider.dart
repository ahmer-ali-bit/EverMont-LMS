import 'package:flutter/material.dart';
import '../models/certificate_models.dart';

class CertificatesProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Certificate> _certificates = [];
  List<Certificate> get certificates => _certificates;

  Certificate? _selectedCertificate;
  Certificate? get selectedCertificate => _selectedCertificate;

  Future<void> loadCertificates() async {
    _isLoading = true;
    notifyListeners();

    // TODO(API): Replace with actual API call
    await Future.delayed(const Duration(milliseconds: 800));

    _certificates = [
      Certificate(
        id: '1',
        courseTitle: 'Flutter App Development',
        certificateId: 'EVT-FAD-2026-001',
        status: CertificateStatus.completed,
        studentName: 'Areej Khan',
        duration: '3 Months',
        issueDate: DateTime(2026, 10, 1),
      ),
      Certificate(
        id: '2',
        courseTitle: 'Web Development',
        certificateId: 'EVT-WD-2026-002',
        status: CertificateStatus.completed,
        studentName: 'Areej Khan',
        duration: '4 Months',
        issueDate: DateTime(2026, 9, 15),
      ),
      Certificate(
        id: '3',
        courseTitle: 'Digital Marketing',
        certificateId: 'Certificate ID: ...',
        status: CertificateStatus.inProgress,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void selectCertificate(String id) {
    _selectedCertificate = _certificates.firstWhere((c) => c.id == id);
    notifyListeners();
  }
}
