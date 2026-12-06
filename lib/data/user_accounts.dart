class StudentAccount {
  final String username;
  final String studentId;
  final String password;
  final String batch;
  final String nameEn;
  final String nameBn;
  final String departmentEn;
  final String departmentBn;
  final String sessionEn;
  final String sessionBn;
  final String yearSemesterEn;
  final String yearSemesterBn;
  final String cardValidityEn;
  final String cardValidityBn;
  final String rfidBarcode;
  final String email;
  final String mobileEn;
  final String mobileBn;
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

  const StudentAccount({
    required this.username,
    required this.studentId,
    required this.password,
    required this.batch,
    required this.nameEn,
    required this.nameBn,
    required this.departmentEn,
    required this.departmentBn,
    required this.sessionEn,
    required this.sessionBn,
    required this.yearSemesterEn,
    required this.yearSemesterBn,
    required this.cardValidityEn,
    required this.cardValidityBn,
    required this.rfidBarcode,
    required this.email,
    required this.mobileEn,
    required this.mobileBn,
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
}

class AdminAccount {
  final String username;
  final String adminId;
  final String password;
  final String nameEn;
  final String nameBn;
  final String roleEn;
  final String roleBn;
  final String departmentEn;
  final String departmentBn;
  final String email;
  final String mobileEn;
  final String mobileBn;
  final String rfidBarcode;

  const AdminAccount({
    required this.username,
    required this.adminId,
    required this.password,
    required this.nameEn,
    required this.nameBn,
    required this.roleEn,
    required this.roleBn,
    required this.departmentEn,
    required this.departmentBn,
    required this.email,
    required this.mobileEn,
    required this.mobileBn,
    required this.rfidBarcode,
  });
}

class UserAccounts {
  static const List<StudentAccount> students = [
    StudentAccount(
      username: 'tajul',
      studentId: 'CSE-11-001',
      password: 'tajul123',
      batch: 'CSE 11',
      nameEn: 'Tajul Islam',
      nameBn: 'তাজুল ইসলাম',
      departmentEn: 'Computer Science & Engineering (CSE 11)',
      departmentBn: 'কম্পিউটার সায়েন্স অ্যান্ড ইঞ্জিনিয়ারিং (CSE 11)',
      sessionEn: '2023-24',
      sessionBn: '২০২৩-২৪',
      yearSemesterEn: '3rd Year, 6th Semester',
      yearSemesterBn: '৩য় বর্ষ, ৬ষ্ঠ সেমিস্টার',
      cardValidityEn: '31 December, 2027',
      cardValidityBn: '৩১ ডিসেম্বর, ২০২৭',
      rfidBarcode: '8841-1101-0001',
      email: 'tajul.cse11@univ.edu',
      mobileEn: '+880 1711-110001',
      mobileBn: '+৮৮০ ১৭১১-১১০০০১',
      activeIssuedBooks: 3,
      totalBorrowedBooks: 18,
      onTimeReturnRate: 96,
      currentFineAmount: 0.0,
      priorityBookTitle: 'Introduction to Algorithms (4th...)',
      priorityBookAuthor: 'Thomas H. Cormen',
      priorityBookRack: 'CS-01',
      priorityBookRemainingDays: 4,
      priorityBookProgress: 0.72,
      wishlistCount: 5,
    ),
    StudentAccount(
      username: 'rahat',
      studentId: 'CSE-11-002',
      password: 'rahat123',
      batch: 'CSE 11',
      nameEn: 'Rahat',
      nameBn: 'রাহাত',
      departmentEn: 'Computer Science & Engineering (CSE 11)',
      departmentBn: 'কম্পিউটার সায়েন্স অ্যান্ড ইঞ্জিনিয়ারিং (CSE 11)',
      sessionEn: '2023-24',
      sessionBn: '২০২৩-২৪',
      yearSemesterEn: '3rd Year, 6th Semester',
      yearSemesterBn: '৩য় বর্ষ, ৬ষ্ঠ সেমিস্টার',
      cardValidityEn: '31 December, 2027',
      cardValidityBn: '৩১ ডিসেম্বর, ২০২৭',
      rfidBarcode: '8841-1102-0002',
      email: 'rahat.cse11@univ.edu',
      mobileEn: '+880 1711-110002',
      mobileBn: '+৮৮০ ১৭১১-১১০০০২',
      activeIssuedBooks: 2,
      totalBorrowedBooks: 14,
      onTimeReturnRate: 94,
      currentFineAmount: 0.0,
      priorityBookTitle: 'Clean Code',
      priorityBookAuthor: 'Robert C. Martin',
      priorityBookRack: 'CS-02',
      priorityBookRemainingDays: 6,
      priorityBookProgress: 0.58,
      wishlistCount: 4,
    ),
    StudentAccount(
      username: 'emu',
      studentId: 'BBA-11-003',
      password: 'emu123',
      batch: 'BBA 11',
      nameEn: 'EMU',
      nameBn: 'ইমু',
      departmentEn: 'Business Administration (BBA 11)',
      departmentBn: 'ব্যবসায় প্রশাসন বিভাগ (BBA 11)',
      sessionEn: '2023-24',
      sessionBn: '২০২৩-২৪',
      yearSemesterEn: '3rd Year, 6th Semester',
      yearSemesterBn: '৩য় বর্ষ, ৬ষ্ঠ সেমিস্টার',
      cardValidityEn: '31 December, 2027',
      cardValidityBn: '৩১ ডিসেম্বর, ২০২৭',
      rfidBarcode: '8841-1103-0003',
      email: 'emu.bba11@univ.edu',
      mobileEn: '+880 1711-110003',
      mobileBn: '+৮৮০ ১৭১১-১১০০০৩',
      activeIssuedBooks: 3,
      totalBorrowedBooks: 16,
      onTimeReturnRate: 98,
      currentFineAmount: 0.0,
      priorityBookTitle: 'Principles of Marketing',
      priorityBookAuthor: 'Philip Kotler',
      priorityBookRack: 'BB-03',
      priorityBookRemainingDays: 5,
      priorityBookProgress: 0.65,
      wishlistCount: 6,
    ),
    StudentAccount(
      username: 'tania',
      studentId: 'ENG-11-004',
      password: 'tania123',
      batch: 'ENG 11',
      nameEn: 'Tania',
      nameBn: 'তানিয়া',
      departmentEn: 'Department of English (ENG 11)',
      departmentBn: 'ইংরেজি বিভাগ (ENG 11)',
      sessionEn: '2023-24',
      sessionBn: '২০২৩-২৪',
      yearSemesterEn: '3rd Year, 6th Semester',
      yearSemesterBn: '৩য় বর্ষ, ৬ষ্ঠ সেমিস্টার',
      cardValidityEn: '31 December, 2027',
      cardValidityBn: '৩১ ডিসেম্বর, ২০২৭',
      rfidBarcode: '8841-1104-0004',
      email: 'tania.eng11@univ.edu',
      mobileEn: '+880 1711-110004',
      mobileBn: '+৮৮০ ১৭১১-১১০০০৪',
      activeIssuedBooks: 2,
      totalBorrowedBooks: 21,
      onTimeReturnRate: 97,
      currentFineAmount: 0.0,
      priorityBookTitle: 'Principles of Economics',
      priorityBookAuthor: 'N. Gregory Mankiw',
      priorityBookRack: 'BB-05',
      priorityBookRemainingDays: 7,
      priorityBookProgress: 0.45,
      wishlistCount: 5,
    ),
    StudentAccount(
      username: 'rabbi',
      studentId: 'EEE-11-005',
      password: 'rabbi123',
      batch: 'EEE 11',
      nameEn: 'Rabbi',
      nameBn: 'রাব্বি',
      departmentEn: 'Electrical & Electronic Engineering (EEE 11)',
      departmentBn: 'ইলেকট্রিক্যাল অ্যান্ড ইলেকট্রনিক ইঞ্জিনিয়ারিং (EEE 11)',
      sessionEn: '2023-24',
      sessionBn: '২০২৩-২৪',
      yearSemesterEn: '3rd Year, 6th Semester',
      yearSemesterBn: '৩য় বর্ষ, ৬ষ্ঠ সেমিস্টার',
      cardValidityEn: '31 December, 2027',
      cardValidityBn: '৩১ ডিসেম্বর, ২০২৭',
      rfidBarcode: '8841-1105-0005',
      email: 'rabbi.eee11@univ.edu',
      mobileEn: '+880 1711-110005',
      mobileBn: '+৮৮০ ১৭১১-১১০০০৫',
      activeIssuedBooks: 3,
      totalBorrowedBooks: 15,
      onTimeReturnRate: 92,
      currentFineAmount: 15.0,
      priorityBookTitle: 'Fundamentals of Electric Circuits',
      priorityBookAuthor: 'Alexander & Sadiku',
      priorityBookRack: 'EE-01',
      priorityBookRemainingDays: 2,
      priorityBookProgress: 0.85,
      wishlistCount: 3,
    ),
  ];

  static const List<AdminAccount> admins = [
    AdminAccount(
      username: 'sohidul',
      adminId: 'ADM-101',
      password: 'sohidul123',
      nameEn: 'Md Sohidul Islam Sir',
      nameBn: 'মোঃ শহীদুল ইসলাম স্যার',
      roleEn: 'Chief Library Advisor • Central Library Administration',
      roleBn: 'প্রধান লাইব্রেরি অ্যাডভাইজর • কেন্দ্রীয় লাইব্রেরি প্রশাসন',
      departmentEn: 'Central Library Administration',
      departmentBn: 'কেন্দ্রীয় লাইব্রেরি প্রশাসন',
      email: 'sohidul.sir@univ.edu',
      mobileEn: '+880 1811-220101',
      mobileBn: '+৮৮০ ১৮১১-২২০১০১',
      rfidBarcode: 'ADM-9901-0101',
    ),
    AdminAccount(
      username: 'monowar',
      adminId: 'ADM-102',
      password: 'monowar123',
      nameEn: 'Monowar Sir',
      nameBn: 'মনোয়ার স্যার',
      roleEn: 'Senior Library Administrator • Academic Archive',
      roleBn: 'সিনিয়র লাইব্রেরি অ্যাডমিনিস্ট্রেটর • একাডেমিক আর্কাইভ',
      departmentEn: 'Academic Archive & Circulation',
      departmentBn: 'একাডেমিক আর্কাইভ ও সার্কুলেশন',
      email: 'monowar.sir@univ.edu',
      mobileEn: '+880 1811-220102',
      mobileBn: '+৮৮০ ১৮১১-২২০১০২',
      rfidBarcode: 'ADM-9902-0102',
    ),
    AdminAccount(
      username: 'hasnat',
      adminId: 'ADM-103',
      password: 'hasnat123',
      nameEn: 'Hasnat Sir',
      nameBn: 'হাসনাত স্যার',
      roleEn: 'Digital Systems Librarian • Smart Kiosk Desk',
      roleBn: 'ডিজিটাল সিস্টেমস লাইব্রেরিয়ান • স্মার্ট কিওস্ক ডেস্ক',
      departmentEn: 'Digital Catalog & Automation',
      departmentBn: 'ডিজিটাল ক্যাটালগ ও অটোমেশন',
      email: 'hasnat.sir@univ.edu',
      mobileEn: '+880 1811-220103',
      mobileBn: '+৮৮০ ১৮১১-২২০১০৩',
      rfidBarcode: 'ADM-9903-0103',
    ),
  ];

  static StudentAccount? authenticateStudent(String identifier, String password) {
    final normalized = identifier.trim().toLowerCase();
    for (final student in students) {
      if ((student.username.toLowerCase() == normalized ||
              student.studentId.toLowerCase() == normalized) &&
          student.password == password) {
        return student;
      }
    }
    return null;
  }

  static AdminAccount? authenticateAdmin(String identifier, String password) {
    final normalized = identifier.trim().toLowerCase();
    for (final admin in admins) {
      if ((admin.username.toLowerCase() == normalized ||
              admin.adminId.toLowerCase() == normalized) &&
          admin.password == password) {
        return admin;
      }
    }
    return null;
  }
}
