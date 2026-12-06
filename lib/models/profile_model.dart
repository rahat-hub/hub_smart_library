import '../controllers/session_controller.dart';

class ProfileModel {
  final String name;
  final String department;
  final String studentId;
  final String session;
  final String academicYearSemester;
  final String cardValidity;
  final String rfidBarcode;
  final String institutionalEmail;
  final bool isEmailVerified;
  final String mobileNumber;
  final bool isSmsAlertActive;
  final int activeIssuedBooks;
  final int totalBorrowedBooks;
  final int onTimeReturnRate;
  final double currentFineAmount;
  final String priorityBookTitle;
  final String priorityBookAuthor;
  final String priorityBookRack;
  final int priorityBookRemainingDays;
  final double priorityBookProgress;
  final int wishlistCount;

  ProfileModel({
    required this.name,
    required this.department,
    required this.studentId,
    required this.session,
    required this.academicYearSemester,
    required this.cardValidity,
    required this.rfidBarcode,
    required this.institutionalEmail,
    required this.isEmailVerified,
    required this.mobileNumber,
    required this.isSmsAlertActive,
    required this.activeIssuedBooks,
    required this.totalBorrowedBooks,
    required this.onTimeReturnRate,
    required this.currentFineAmount,
    required this.priorityBookTitle,
    required this.priorityBookAuthor,
    required this.priorityBookRack,
    required this.priorityBookRemainingDays,
    required this.priorityBookProgress,
    required this.wishlistCount,
  });

  factory ProfileModel.getSampleProfile({bool isEnglish = false}) {
    return SessionController.to.buildCurrentProfile(isEnglish: isEnglish);
  }
}
