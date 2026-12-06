import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../models/book_model.dart';
import '../routes/app_routes.dart';
import 'session_controller.dart';

class DashboardController extends GetxController {
  final RxInt currentNavIndex = 0.obs;
  final RxString selectedCategory = AppStrings.catAllBooks.obs;
  final RxString searchQuery = ''.obs;
  TextEditingController searchController = TextEditingController();

  // Student details (synced from active SessionController)
  final RxString studentName = ''.obs;
  final RxString studentId = ''.obs;
  final RxString studentDepartment = ''.obs;
  final RxString sessionYear = ''.obs;
  final RxInt borrowedCount = 3.obs;
  final RxString pendingFine = '৳০.০০'.obs;

  void syncFromSession() {
    final student = SessionController.to.currentStudent.value;
    final isEn = AppStrings.isEnglish;
    studentName.value = isEn ? student.nameEn : student.nameBn;
    studentId.value = student.studentId;
    studentDepartment.value = isEn ? student.departmentEn : student.departmentBn;
    sessionYear.value = isEn ? student.sessionEn : student.sessionBn;
    borrowedCount.value = student.activeIssuedBooks;
    pendingFine.value = AppStrings.formatCurrency(student.currentFineAmount);
  }

  // Categories list (All Books + 3 active departments)
  List<String> get categories => [
        AppStrings.catAllBooks,
        AppStrings.catComputerScience,
        AppStrings.catElectrical,
        AppStrings.catBbaFinance,
      ];

  // Popular Books
  late RxList<BookModel> popularBooks;

  // Catalog Books (15 books across 3 categories: 5 per category)
  late RxList<BookModel> catalogBooks;

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();
    syncFromSession();

    popularBooks = <BookModel>[
      BookModel(
        id: 'pop_1',
        title: 'Designing Data-Intensive Applications',
        author: 'Martin Kleppmann',
        rating: 4.9,
        reviewCount: 128,
        availableCopies: 4,
        rack: 'Rack CS-04',
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.dataIntensive,
        primaryColor: const Color(0xFF0F325E),
        badgeText: 'CS Core',
        publisher: "O'REILLY MEDIA",
        edition: '1st Edition',
        publicationYear: '২০১৭ (৬১২ পৃঃ)',
        isbn: '978-1449373320',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-04, শেলফ: ২',
        indexNumber: '005.74',
        description:
            'স্কেলেবল, নির্ভরযোগ্য ও মেইনটেইনেবল ডিস্ট্রিবিউটেড সিস্টেম ডিজাইনের মৌলিক নীতিমালা ও আধুনিক আর্কিটেকচার নিয়ে রচিত প্রামাণ্য বই।',
      ),
      BookModel(
        id: 'pop_2',
        title: 'Deep Learning with Python',
        author: 'François Chollet',
        rating: 4.8,
        reviewCount: 95,
        availableCopies: 2,
        rack: 'Rack CS-03',
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.deepLearning,
        primaryColor: const Color(0xFFFAF7F2),
        badgeText: 'AI & ML',
        publisher: 'MANNING PUBLICATIONS',
        edition: '2nd Edition',
        publicationYear: '২০২১ (৫০৪ পৃঃ)',
        isbn: '978-1617296864',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-03, শেলফ: ১',
        indexNumber: '006.31',
        description:
            'পাইথন এবং কেরাস (Keras) ব্যবহার করে নিউরাল নেটওয়ার্ক ও ডিপ লার্নিং মডেল তৈরির হাতে-কলমে ব্যবহারিক নির্দেশিকা।',
      ),
      BookModel(
        id: 'pop_3',
        title: 'Microservices Patterns',
        author: 'Chris Richardson',
        rating: 4.7,
        reviewCount: 82,
        availableCopies: 6,
        rack: 'Rack CS-01',
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.microservices,
        primaryColor: const Color(0xFF1E293B),
        badgeText: 'Architecture',
        publisher: 'MANNING PUBLICATIONS',
        edition: '1st Edition',
        publicationYear: '২০১৮ (৫২০ পৃঃ)',
        isbn: '978-1617294549',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-01, শেলফ: ৪',
        indexNumber: '005.1',
        description:
            'মাইক্রোসার্ভিস আর্কিটেকচারের ডিকম্পোজিশন, সাগা প্যাটার্ন, CQRS এবং ইভেন্ট-ড্রিভেন ডিজাইনের পূর্ণাঙ্গ আলোচনা।',
      ),
      BookModel(
        id: 'pop_4',
        title: 'Fundamentals of Electric Circuits',
        author: 'Charles K. Alexander, Matthew N. O. Sadiku',
        rating: 4.9,
        reviewCount: 164,
        availableCopies: 5,
        rack: 'Rack EE-01',
        category: AppStrings.catElectrical,
        coverStyle: BookCoverStyle.electricCircuits,
        primaryColor: const Color(0xFF0F3D3E),
        badgeText: 'EEE Core',
        publisher: 'MCGRAW-HILL EDUCATION',
        edition: '7th Edition',
        publicationYear: '২০২০ (৯৯২ পৃঃ)',
        isbn: '978-1260226409',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৩য় তলা, র‍্যাক: EE-01, শেলফ: ১',
        indexNumber: '621.319',
        description:
            'ডিসি ও এসি সার্কিট বিশ্লেষণ, থেভেনিন-নর্টন থিওরেম, অপ-অ্যাম্প এবং থ্রি-ফেজ সার্কিটের মৌলিক ও আধুনিক পাঠ্যবই।',
      ),
      BookModel(
        id: 'pop_5',
        title: 'Principles of Corporate Finance',
        author: 'Richard A. Brealey, Stewart C. Myers',
        rating: 4.8,
        reviewCount: 112,
        availableCopies: 4,
        rack: 'Rack BB-02',
        category: AppStrings.catBbaFinance,
        coverStyle: BookCoverStyle.corporateFinance,
        primaryColor: const Color(0xFF14532D),
        badgeText: 'Finance',
        publisher: 'MCGRAW-HILL IRWIN',
        edition: '13th Edition',
        publicationYear: '২০২০ (৯৬০ পৃঃ)',
        isbn: '978-1260013900',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৪র্থ তলা, র‍্যাক: BB-02, শেলফ: ২',
        indexNumber: '658.15',
        description:
            'কর্পোরেট অর্থায়ন, ক্যাপিটাল বাজেটিং, ঝুঁকি ও রিটার্ন এবং ভ্যালুয়েশন মডেল সম্পর্কিত বিশ্বখ্যাত প্রামাণ্য পাঠ্যবই।',
      ),
    ].obs;

    catalogBooks = <BookModel>[
      // Category 1: Computer Science (5 books)
      BookModel(
        id: 'cat_1',
        title: 'Introduction to Algorithms (CLRS)',
        author: 'Cormen, Leiserson, Rivest, Stein',
        rating: 4.9,
        reviewCount: 310,
        availableCopies: 5,
        rack: 'Rack CS-01',
        isAvailable: true,
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.algorithms,
        primaryColor: const Color(0xFF173D7A),
        badgeText: 'CS Core',
        publisher: 'MIT PRESS',
        edition: '4th Edition',
        publicationYear: '২০২২ (১৩১২ পৃঃ)',
        isbn: '978-0262046305',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-01, শেলফ: ১',
        indexNumber: '005.1',
        description:
            'অ্যালগরিদম ডিজাইন ও অ্যানালাইসিসের সর্বাধিক সমাদৃত পাঠ্যবই—সর্টিং, গ্রাফ থিওরি, ডায়নামিক প্রোগ্রামিং ও এনপি-কমপ্লিটনেসের গভীর আলোচনা।',
      ),
      BookModel(
        id: 'cat_2',
        title: 'Clean Code',
        author: 'Robert C. Martin',
        rating: 4.8,
        reviewCount: 240,
        availableCopies: 2,
        rack: 'Rack CS-02',
        isAvailable: true,
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.cleanCode,
        primaryColor: Colors.white,
        badgeText: 'Software Eng',
        publisher: 'PRENTICE HALL',
        edition: '1st Edition',
        publicationYear: '২০০৮ (৪৬৪ পৃঃ)',
        isbn: '978-0132350884',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-02, শেলফ: ২',
        indexNumber: '005.1',
        description:
            'পঠনযোগ্য, মেইনটেইনেবল ও পেশাদার মানের সফটওয়্যার কোড লেখার অ্যাজাইল পদ্ধতি ও বাস্তব উদাহরণসমৃদ্ধ বই।',
      ),
      BookModel(
        id: 'cat_3',
        title: 'Artificial Intelligence: A Modern Approach',
        author: 'Stuart Russell, Peter Norvig',
        rating: 4.8,
        reviewCount: 190,
        availableCopies: 0,
        rack: 'Rack CS-03',
        isAvailable: false,
        isIssuedWaitlist: true,
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.artificialIntelligence,
        primaryColor: const Color(0xFF0C1F3F),
        badgeText: 'AI & ML',
        publisher: 'PEARSON',
        edition: '4th Edition',
        publicationYear: '২০২০ (১১৬৬ পৃঃ)',
        isbn: '978-0134610993',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-03, শেলফ: ৩',
        indexNumber: '006.3',
        description:
            'কৃত্রিম বুদ্ধিমত্তার সার্চ অ্যালগরিদম, নলেজ রিপ্রেজেন্টেশন, মেশিন লার্নিং এবং ন্যাচারাল ল্যাঙ্গুয়েজ প্রসেসিংয়ের প্রামাণ্য গ্রন্থ।',
      ),
      BookModel(
        id: 'cat_4',
        title: 'Principles of Database Systems',
        author: 'Abraham Silberschatz, Henry F. Korth',
        rating: 4.7,
        reviewCount: 115,
        availableCopies: 3,
        rack: 'Rack CS-04',
        isAvailable: true,
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.databaseSystems,
        primaryColor: const Color(0xFFF8FAFC),
        badgeText: 'Database',
        publisher: 'MCGRAW-HILL',
        edition: '7th Edition',
        publicationYear: '২০১৯ (১৩৭৬ পৃঃ)',
        isbn: '978-0078022159',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-04, শেলফ: ১',
        indexNumber: '005.74',
        description:
            'রিলেশনাল ডেটাবেজ ডিজাইন, SQL, নরমালাইজেশন, ট্রানজ্যাকশন ম্যানেজমেন্ট ও ইনডেক্সিংয়ের মৌলিক ধারণা।',
      ),
      BookModel(
        id: 'cat_5',
        title: 'Computer Networking: A Top-Down Approach',
        author: 'James F. Kurose, Keith W. Ross',
        rating: 4.8,
        reviewCount: 175,
        availableCopies: 4,
        rack: 'Rack CS-05',
        isAvailable: true,
        category: AppStrings.catComputerScience,
        coverStyle: BookCoverStyle.networkingKurose,
        primaryColor: const Color(0xFF1B3B6F),
        badgeText: 'Networking',
        publisher: 'PEARSON',
        edition: '8th Edition',
        publicationYear: '২০২১ (৮০০ পৃঃ)',
        isbn: '978-0136681557',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ২য় তলা, র‍্যাক: CS-05, শেলফ: ২',
        indexNumber: '004.6',
        description:
            'অ্যাপ্লিকেশন লেয়ার থেকে শুরু করে ট্রান্সপোর্ট, নেটওয়ার্ক ও ডেটা লিংক লেয়ারের প্রোটোকলসমূহের সহজবোধ্য ব্যাখ্যা।',
      ),

      // Category 2: Electrical (5 books)
      BookModel(
        id: 'cat_6',
        title: 'Fundamentals of Electric Circuits',
        author: 'Charles K. Alexander, Matthew N. O. Sadiku',
        rating: 4.9,
        reviewCount: 164,
        availableCopies: 5,
        rack: 'Rack EE-01',
        isAvailable: true,
        category: AppStrings.catElectrical,
        coverStyle: BookCoverStyle.electricCircuits,
        primaryColor: const Color(0xFF0F3D3E),
        badgeText: 'EEE Core',
        publisher: 'MCGRAW-HILL',
        edition: '7th Edition',
        publicationYear: '২০২০ (৯৯২ পৃঃ)',
        isbn: '978-1260226409',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৩য় তলা, র‍্যাক: EE-01, শেলফ: ১',
        indexNumber: '621.319',
        description:
            'ইলেকট্রিক সার্কিট বিশ্লেষণ, নোডাল ও মেশ অ্যানালাইসিস, এসি পাওয়ার ও ফ্রিকোয়েন্সি রেসপন্স নিয়ে বিস্তৃত আলোচনা।',
      ),
      BookModel(
        id: 'cat_7',
        title: 'Microelectronic Circuits',
        author: 'Adel S. Sedra, Kenneth C. Smith',
        rating: 4.8,
        reviewCount: 142,
        availableCopies: 3,
        rack: 'Rack EE-02',
        isAvailable: true,
        category: AppStrings.catElectrical,
        coverStyle: BookCoverStyle.microelectronicCircuits,
        primaryColor: const Color(0xFF1E3A8A),
        badgeText: 'Electronics',
        publisher: 'OXFORD UNIVERSITY PRESS',
        edition: '8th Edition',
        publicationYear: '২০২০ (১২৯৬ পৃঃ)',
        isbn: '978-0190853464',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৩য় তলা, র‍্যাক: EE-02, শেলফ: ২',
        indexNumber: '621.381',
        description:
            'ডায়োড, MOSFET, BJT অ্যামপ্লিফায়ার, অপারেশনাল অ্যামপ্লিফায়ার ও ডিজিটাল ইন্টিগ্রেটেড সার্কিটের আধুনিক পাঠ্যবই।',
      ),
      BookModel(
        id: 'cat_8',
        title: 'Power System Analysis',
        author: 'John J. Grainger, William D. Stevenson',
        rating: 4.7,
        reviewCount: 88,
        availableCopies: 2,
        rack: 'Rack EE-03',
        isAvailable: true,
        category: AppStrings.catElectrical,
        coverStyle: BookCoverStyle.powerSystemAnalysis,
        primaryColor: const Color(0xFF312E81),
        badgeText: 'Power',
        publisher: 'MCGRAW-HILL',
        edition: '1st Edition',
        publicationYear: '১৯৯৪ (৭৮৭ পৃঃ)',
        isbn: '978-0070612938',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৩য় তলা, র‍্যাক: EE-03, শেলফ: ১',
        indexNumber: '621.319',
        description:
            'পাওয়ার গ্রিড, ট্রান্সমিশন লাইন মডেলিং, লোড ফ্লো স্টাডি এবং ফল্ট অ্যানালাইসিসের মৌলিক ও উচ্চতর ধারণা।',
      ),
      BookModel(
        id: 'cat_9',
        title: 'Electric Machinery Fundamentals',
        author: 'Stephen J. Chapman',
        rating: 4.8,
        reviewCount: 105,
        availableCopies: 0,
        rack: 'Rack EE-04',
        isAvailable: false,
        isIssuedWaitlist: true,
        category: AppStrings.catElectrical,
        coverStyle: BookCoverStyle.electricMachinery,
        primaryColor: const Color(0xFF134E4A),
        badgeText: 'Machines',
        publisher: 'MCGRAW-HILL',
        edition: '5th Edition',
        publicationYear: '২০১২ (৬৯৬ পৃঃ)',
        isbn: '978-0073529547',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৩য় তলা, র‍্যাক: EE-04, শেলফ: ৩',
        indexNumber: '621.310',
        description:
            'ট্রান্সফরমার, এসি/ডিসি মোটর, সিনক্রোনাস জেনারেটর এবং ইন্ডাকশন মেশিনের কার্যপ্রণালী ও ডিজাইন নীতি।',
      ),
      BookModel(
        id: 'cat_10',
        title: 'Signals and Systems',
        author: 'Alan V. Oppenheim, Alan S. Willsky',
        rating: 4.9,
        reviewCount: 154,
        availableCopies: 4,
        rack: 'Rack EE-05',
        isAvailable: true,
        category: AppStrings.catElectrical,
        coverStyle: BookCoverStyle.signalsAndSystems,
        primaryColor: const Color(0xFF0C4A6E),
        badgeText: 'Signals',
        publisher: 'PEARSON',
        edition: '2nd Edition',
        publicationYear: '১৯৯৬ (৯৫৭ পৃঃ)',
        isbn: '978-0138147570',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৩য় তলা, র‍্যাক: EE-05, শেলফ: ২',
        indexNumber: '621.382',
        description:
            'কন্টিনিউয়াস ও ডিসক্রিট-টাইম সিগন্যাল, লিনিয়ার টাইম-ইনভ্যারিয়েন্ট সিস্টেম, ফুরিয়ার ও ল্যাপ্লাস ট্রান্সফর্মের বিস্তারিত আলোচনা।',
      ),

      // Category 3: BBA & Finance (5 books)
      BookModel(
        id: 'cat_11',
        title: 'Principles of Financial Accounting',
        author: 'Jerry J. Weygandt, Paul D. Kimmel',
        rating: 4.7,
        reviewCount: 96,
        availableCopies: 6,
        rack: 'Rack BB-01',
        isAvailable: true,
        category: AppStrings.catBbaFinance,
        coverStyle: BookCoverStyle.financialAccounting,
        primaryColor: const Color(0xFF3F2E18),
        badgeText: 'Accounting',
        publisher: 'WILEY',
        edition: '13th Edition',
        publicationYear: '২০১৮ (১১২০ পৃঃ)',
        isbn: '978-1119491637',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৪র্থ তলা, র‍্যাক: BB-01, শেলফ: ১',
        indexNumber: '657.044',
        description:
            'আর্থিক হিসাববিজ্ঞানের মূলনীতি, জার্নাল, লেজার, ফাইন্যান্সিয়াল স্টেটমেন্ট ও অ্যানালাইসিসের সুস্পষ্ট গাইডলাইন।',
      ),
      BookModel(
        id: 'cat_12',
        title: 'Principles of Corporate Finance',
        author: 'Richard A. Brealey, Stewart C. Myers',
        rating: 4.8,
        reviewCount: 112,
        availableCopies: 4,
        rack: 'Rack BB-02',
        isAvailable: true,
        category: AppStrings.catBbaFinance,
        coverStyle: BookCoverStyle.corporateFinance,
        primaryColor: const Color(0xFF14532D),
        badgeText: 'Finance',
        publisher: 'MCGRAW-HILL',
        edition: '13th Edition',
        publicationYear: '২০২০ (৯৬০ পৃঃ)',
        isbn: '978-1260013900',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৪র্থ তলা, র‍্যাক: BB-02, শেলফ: ২',
        indexNumber: '658.15',
        description:
            'কর্পোরেট বিনিয়োগ সিদ্ধান্ত, পোর্টফোলিও থিওরি, মূলধন কাঠামো ও রিস্ক ম্যানেজমেন্টের প্রামাণ্য পাঠ্যবই।',
      ),
      BookModel(
        id: 'cat_13',
        title: 'Principles of Marketing',
        author: 'Philip Kotler, Gary Armstrong',
        rating: 4.9,
        reviewCount: 205,
        availableCopies: 5,
        rack: 'Rack BB-03',
        isAvailable: true,
        category: AppStrings.catBbaFinance,
        coverStyle: BookCoverStyle.principlesOfMarketing,
        primaryColor: const Color(0xFF7C2D12),
        badgeText: 'Marketing',
        publisher: 'PEARSON',
        edition: '18th Edition',
        publicationYear: '২০২০ (৭৩৬ পৃঃ)',
        isbn: '978-0135766590',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৪র্থ তলা, র‍্যাক: BB-03, শেলফ: ১',
        indexNumber: '658.8',
        description:
            'আধুনিক মার্কেটিং কৌশল, কনজ্যুমার বিহেভিয়ার, ডিজিটাল ব্র্যান্ডিং ও ভ্যালু ক্রিয়েশনের বিশ্বসেরা বই।',
      ),
      BookModel(
        id: 'cat_14',
        title: 'Management',
        author: 'Stephen P. Robbins, Mary Coulter',
        rating: 4.7,
        reviewCount: 134,
        availableCopies: 3,
        rack: 'Rack BB-04',
        isAvailable: true,
        category: AppStrings.catBbaFinance,
        coverStyle: BookCoverStyle.managementRobbins,
        primaryColor: const Color(0xFF4C1D95),
        badgeText: 'Management',
        publisher: 'PEARSON',
        edition: '15th Edition',
        publicationYear: '২০২১ (৭২০ পৃঃ)',
        isbn: '978-0135581858',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৪র্থ তলা, র‍্যাক: BB-04, শেলফ: ৩',
        indexNumber: '658',
        description:
            'ব্যবস্থাপনার পরিকল্পনা, সংগঠন, নেতৃত্ব ও কৌশলগত সিদ্ধান্ত গ্রহণের আধুনিক তত্ত্ব এবং কেস স্টাডি।',
      ),
      BookModel(
        id: 'cat_15',
        title: 'Principles of Economics',
        author: 'N. Gregory Mankiw',
        rating: 4.8,
        reviewCount: 186,
        availableCopies: 0,
        rack: 'Rack BB-05',
        isAvailable: false,
        isIssuedWaitlist: true,
        category: AppStrings.catBbaFinance,
        coverStyle: BookCoverStyle.principlesOfEconomics,
        primaryColor: const Color(0xFF1E293B),
        badgeText: 'Economics',
        publisher: 'CENGAGE LEARNING',
        edition: '9th Edition',
        publicationYear: '২০২০ (৮৬৪ পৃঃ)',
        isbn: '978-0357038314',
        shelfLocation: 'সেন্ট্রাল লাইব্রেরি ৪র্থ তলা, র‍্যাক: BB-05, শেলফ: ২',
        indexNumber: '330',
        description:
            'ব্যষ্টিক ও সামষ্টিক অর্থনীতির মৌলিক দশটি নীতি, বাজার ভারসাম্য, মুদ্রানীতি ও প্রবৃদ্ধির সহজবোধ্য বিশ্লেষণ।',
      ),
    ].obs;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void selectNavIndex(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      if (Get.currentRoute != AppRoutes.dashboard) {
        Get.offNamed(AppRoutes.dashboard);
      }
    } else if (index == 1) {
      if (Get.currentRoute != AppRoutes.borrowedBooks) {
        Get.toNamed(AppRoutes.borrowedBooks);
      }
    } else if (index == 2) {
      if (Get.currentRoute != AppRoutes.notifications) {
        Get.toNamed(AppRoutes.notifications);
      }
    } else if (index == 3) {
      if (Get.currentRoute != AppRoutes.profile) {
        Get.toNamed(AppRoutes.profile);
      }
    }
  }

  void navigateToProfile() {
    if (Get.currentRoute != AppRoutes.profile) {
      Get.toNamed(AppRoutes.profile);
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void onSearchChanged(String query) {
    searchQuery.value = query.trim().toLowerCase();
  }

  List<BookModel> get filteredPopularBooks {
    final query = searchQuery.value;
    final cat = selectedCategory.value;

    return popularBooks.where((book) {
      final matchesCategory = cat == AppStrings.catAllBooks || book.category == cat;
      final matchesQuery = query.isEmpty ||
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<BookModel> get filteredCatalogBooks {
    final query = searchQuery.value;
    final cat = selectedCategory.value;

    return catalogBooks.where((book) {
      final matchesCategory = cat == AppStrings.catAllBooks || book.category == cat;
      final matchesQuery = query.isEmpty ||
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void toggleBookmark(String bookId) {
    // Check in popular
    for (var i = 0; i < popularBooks.length; i++) {
      if (popularBooks[i].id == bookId) {
        final b = popularBooks[i];
        b.isBookmarked = !b.isBookmarked;
        popularBooks[i] = b;
        popularBooks.refresh();
        _showBookmarkFeedback(b.isBookmarked, b.title);
        return;
      }
    }
    // Check in catalog
    for (var i = 0; i < catalogBooks.length; i++) {
      if (catalogBooks[i].id == bookId) {
        final b = catalogBooks[i];
        b.isBookmarked = !b.isBookmarked;
        catalogBooks[i] = b;
        catalogBooks.refresh();
        _showBookmarkFeedback(b.isBookmarked, b.title);
        return;
      }
    }
  }

  void _showBookmarkFeedback(bool isSaved, String bookTitle) {
    Get.snackbar(
      isSaved ? 'বুকমার্কে যুক্ত হয়েছে' : 'বুকমার্ক থেকে সরানো হয়েছে',
      bookTitle,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isSaved ? AppColors.navyPrimary : const Color(0xFF475569),
      colorText: Colors.white,
      icon: Icon(
        isSaved ? Icons.bookmark_added_rounded : Icons.bookmark_border_rounded,
        color: AppColors.mintAccent,
      ),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  void borrowBook(BookModel book) {
    if (!book.isAvailable) {
      Get.snackbar(
        'বইটি বর্তমানে অনুপলব্ধ',
        'সকল কপি ধার নেওয়া হয়েছে। আপনি ওয়েটলিস্টে যুক্ত হতে পারেন।',
        backgroundColor: AppColors.waitlistBadgeText,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(22.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.availableGreenBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      color: AppColors.availableGreenText,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'বই ধার নেওয়ার আবেদন',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.slateHeading,
                          ),
                        ),
                        Text(
                          'লাইব্রেরি ডেস্কে বই সংগ্রহ করুন',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.slateSubtitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.dashboardBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.slateBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.slateHeading,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'লেখক: ${book.author}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.slateSubtitle,
                      ),
                    ),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'র‍্যাক লোকেশন:',
                          style: TextStyle(fontSize: 12.5, color: AppColors.slateSubtitle),
                        ),
                        Text(
                          book.rack,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navyPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'ধার নেওয়ার মেয়াদ:',
                          style: TextStyle(fontSize: 12.5, color: AppColors.slateSubtitle),
                        ),
                        Text(
                          '১৪ দিন (নবায়নযোগ্য)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColors.availableGreenText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('বাতিল'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        borrowedCount.value += 1;
                        Get.snackbar(
                          'ধার নেওয়া সফল হয়েছে!',
                          '${book.title} আপনার ইস্যু তালিকায় যুক্ত করা হয়েছে।',
                          backgroundColor: AppColors.navyPrimary,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.navyPrimary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'নিশ্চিত করুন',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showDigitalPassDialog() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.heroGradientStart.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.badge_rounded,
                    color: AppColors.navyPrimary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'স্মার্ট লাইব্রেরি ডিজিটাল পাস',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.slateHeading,
                      ),
                    ),
                    Text(
                      'লাইব্রেরি ডেস্কে এই পাসটি প্রদর্শন করুন',
                      style: TextStyle(fontSize: 12, color: AppColors.slateSubtitle),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Digital Pass Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0C2B59),
                    Color(0xFF13366C),
                    Color(0xFF0C5668),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0C2B59).withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'UNIVERSITY SMART LIBRARY',
                        style: TextStyle(
                          color: Color(0xFF7DD3FC),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${AppStrings.isEnglish ? "Session" : "সেশন"} ${sessionYear.value}',
                          style: const TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              studentName.value,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'ID: ${studentId.value}',
                              style: const TextStyle(
                                color: Color(0xFFBAE6FD),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'Dept: ${studentDepartment.value}',
                              style: const TextStyle(
                                color: Color(0xFFD1E6FF),
                                fontSize: 11,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  // Barcode & QR representation
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.qr_code_2_rounded,
                          size: 72,
                          color: Color(0xFF0F172A),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          studentId.value,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.0,
                            color: Color(0xFF334155),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.navyPrimary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('ঠিক আছে', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void showLibraryRulesDialog() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.tealLightBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      color: AppColors.tealBrand,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'ডিজিটাল আইডি ও লাইব্রেরি নিয়মাবলী',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.slateHeading,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildRuleItem('১.', 'একবারে সর্বোচ্চ ৩টি বই ধার নেওয়া যাবে।'),
              _buildRuleItem('২.', 'ধার নেওয়া বইয়ের মেয়াদ ১৪ দিন, মেয়াদ উত্তীর্ণের আগে অনলাইন রিনিউ করা যাবে।'),
              _buildRuleItem('৩.', 'দেরিতে বই জমা দিলে প্রতিদিন বই প্রতি ২ টাকা বিলম্ব ফি প্রযোজ্য হবে।'),
              _buildRuleItem('৪.', 'ডিজিটাল আইডি কার্ড বা আরএফআইডি ব্যতীত বই ইস্যু করা যাবে না।'),
              _buildRuleItem('৫.', 'বইয়ের কোনো পৃষ্ঠা ছিঁড়লে বা ক্ষতিগ্রস্থ হলে নির্ধারিত জরিমানা ধার্য হবে।'),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navyPrimary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('বুঝেছি', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildRuleItem(String index, String rule) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            index,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.tealBrand,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              rule,
              style: const TextStyle(
                color: AppColors.slateSubtitle,
                fontSize: 13.5,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showNotifications() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'নোটিফিকেশন',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.slateHeading,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close_rounded, size: 20),
                  ),
                ],
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.promoBannerBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.book_rounded, color: AppColors.navyPrimary, size: 20),
                ),
                title: const Text('বই ফেরতের স্মরণিকা', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                subtitle: const Text('Clean Code বইটির মেয়াদ আর ৩ দিন বাকি আছে।', style: TextStyle(fontSize: 12)),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.availableGreenBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_circle_outline_rounded, color: AppColors.availableGreenText, size: 20),
                ),
                title: const Text('ওয়েটলিস্ট আপডেট', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
                subtitle: const Text('আপনার অনুরোধকৃত বই লাইব্রেরিতে জমা হয়েছে।', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
