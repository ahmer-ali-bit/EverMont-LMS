class Certificate {
  final String id;
  final String courseTitle;
  final String certificateId;
  final CertificateStatus status;
  final String? studentName;
  final String? duration;
  final DateTime? issueDate;

  Certificate({
    required this.id,
    required this.courseTitle,
    required this.certificateId,
    required this.status,
    this.studentName,
    this.duration,
    this.issueDate,
  });
}

enum CertificateStatus { completed, inProgress }
