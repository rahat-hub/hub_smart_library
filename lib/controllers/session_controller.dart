import 'package:get/get.dart';
import '../data/user_accounts.dart';
import '../models/profile_model.dart';

class SessionController extends GetxController {
  static SessionController get to => Get.isRegistered<SessionController>()
      ? Get.find<SessionController>()
      : Get.put(SessionController(), permanent: true);

  final Rx<StudentAccount> currentStudent = UserAccounts.students.first.obs;
  final Rx<AdminAccount> currentAdmin = UserAccounts.admins.first.obs;
  final RxBool isAdminLoggedIn = false.obs;

  void loginStudent(StudentAccount student) {
    currentStudent.value = student;
    isAdminLoggedIn.value = false;
  }

  void loginAdmin(AdminAccount admin) {
    currentAdmin.value = admin;
    isAdminLoggedIn.value = true;
  }

  ProfileModel buildCurrentProfile({required bool isEnglish}) {
    if (isAdminLoggedIn.value) {
      final admin = currentAdmin.value;
      return ProfileModel(
        name: isEnglish ? admin.nameEn : admin.nameBn,
        department: isEnglish ? admin.departmentEn : admin.departmentBn,
        studentId: admin.adminId,
        session: isEnglish ? 'Staff Panel' : 'স্টাফ প্যানেল',
        academicYearSemester: isEnglish ? admin.roleEn : admin.roleBn,
        cardValidity: isEnglish ? '31 December, 2028' : '৩১ ডিসেম্বর, ২০২৮',
        rfidBarcode: admin.rfidBarcode,
        institutionalEmail: admin.email,
        isEmailVerified: true,
        mobileNumber: isEnglish ? admin.mobileEn : admin.mobileBn,
        isSmsAlertActive: true,
        activeIssuedBooks: 0,
        totalBorrowedBooks: 42,
        onTimeReturnRate: 100,
        currentFineAmount: 0.0,
        priorityBookTitle: 'Designing Data-Intensive Applications',
        priorityBookAuthor: 'Martin Kleppmann',
        priorityBookRack: 'CS-04',
        priorityBookRemainingDays: 10,
        priorityBookProgress: 0.45,
        wishlistCount: 4,
      );
    }

    final student = currentStudent.value;
    return ProfileModel(
      name: isEnglish ? student.nameEn : student.nameBn,
      department: isEnglish ? student.departmentEn : student.departmentBn,
      studentId: student.studentId,
      session: isEnglish ? student.sessionEn : student.sessionBn,
      academicYearSemester:
          isEnglish ? student.yearSemesterEn : student.yearSemesterBn,
      cardValidity: isEnglish ? student.cardValidityEn : student.cardValidityBn,
      rfidBarcode: student.rfidBarcode,
      institutionalEmail: student.email,
      isEmailVerified: true,
      mobileNumber: isEnglish ? student.mobileEn : student.mobileBn,
      isSmsAlertActive: true,
      activeIssuedBooks: student.activeIssuedBooks,
      totalBorrowedBooks: student.totalBorrowedBooks,
      onTimeReturnRate: student.onTimeReturnRate,
      currentFineAmount: student.currentFineAmount,
      priorityBookTitle: student.priorityBookTitle,
      priorityBookAuthor: student.priorityBookAuthor,
      priorityBookRack: student.priorityBookRack,
      priorityBookRemainingDays: student.priorityBookRemainingDays,
      priorityBookProgress: student.priorityBookProgress,
      wishlistCount: student.wishlistCount,
    );
  }
}
