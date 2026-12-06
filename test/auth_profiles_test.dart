import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hub_smart_library/controllers/admin_dashboard_controller.dart';
import 'package:hub_smart_library/controllers/dashboard_controller.dart';
import 'package:hub_smart_library/controllers/profile_controller.dart';
import 'package:hub_smart_library/controllers/session_controller.dart';
import 'package:hub_smart_library/data/user_accounts.dart';
import 'package:hub_smart_library/views/admin_dashboard/widgets/admin_greeting_card.dart';

void main() {
  setUp(() {
    Get.reset();
    Get.testMode = true;
    Get.put(SessionController(), permanent: true);
  });

  tearDown(() {
    Get.reset();
  });

  test('All 5 students authenticate by username/ID and load own profiles', () {
    final expectedStudents = [
      ('tajul', 'CSE-11-001', 'tajul123', 'Tajul Islam', 'CSE 11'),
      ('rahat', 'CSE-11-002', 'rahat123', 'Rahat', 'CSE 11'),
      ('emu', 'BBA-11-003', 'emu123', 'EMU', 'BBA 11'),
      ('tania', 'ENG-11-004', 'tania123', 'Tania', 'ENG 11'),
      ('rabbi', 'EEE-11-005', 'rabbi123', 'Rabbi', 'EEE 11'),
    ];

    expect(UserAccounts.students.length, 5);

    for (final (username, id, password, nameEn, batch) in expectedStudents) {
      final byUsername = UserAccounts.authenticateStudent(username, password);
      final byId = UserAccounts.authenticateStudent(id.toLowerCase(), password);
      expect(byUsername, isNotNull);
      expect(byId, isNotNull);
      expect(byUsername!.nameEn, nameEn);
      expect(byUsername.batch, batch);
      expect(UserAccounts.authenticateStudent(username, 'wrongpass'), isNull);

      SessionController.to.loginStudent(byUsername);
      final enProfile = SessionController.to.buildCurrentProfile(isEnglish: true);
      final bnProfile = SessionController.to.buildCurrentProfile(isEnglish: false);
      expect(enProfile.name, nameEn);
      expect(enProfile.studentId, id);
      expect(enProfile.institutionalEmail, byUsername.email);
      expect(bnProfile.name, byUsername.nameBn);

      final dash = DashboardController()..onInit();
      expect(dash.studentId.value, id);
      expect(dash.borrowedCount.value, byUsername.activeIssuedBooks);
      dash.onClose();
    }
  });

  test('All 3 admins authenticate by username/ID and load own profiles', () {
    final expectedAdmins = [
      ('sohidul', 'ADM-101', 'sohidul123', 'Md Sohidul Islam Sir'),
      ('monowar', 'ADM-102', 'monowar123', 'Monowar Sir'),
      ('hasnat', 'ADM-103', 'hasnat123', 'Hasnat Sir'),
    ];

    expect(UserAccounts.admins.length, 3);

    for (final (username, id, password, nameEn) in expectedAdmins) {
      final byUsername = UserAccounts.authenticateAdmin(username, password);
      final byId = UserAccounts.authenticateAdmin(id, password);
      expect(byUsername, isNotNull);
      expect(byId, isNotNull);
      expect(byUsername!.nameEn, nameEn);
      expect(UserAccounts.authenticateAdmin(username, 'badpass'), isNull);

      SessionController.to.loginAdmin(byUsername);
      expect(SessionController.to.isAdminLoggedIn.value, isTrue);

      final adminProfile =
          SessionController.to.buildCurrentProfile(isEnglish: true);
      expect(adminProfile.name, nameEn);
      expect(adminProfile.studentId, id);
      expect(adminProfile.institutionalEmail, byUsername.email);
    }
  });

  testWidgets('Language switch preserves active student profile',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(768, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final rahat = UserAccounts.authenticateStudent('rahat', 'rahat123')!;
    SessionController.to.loginStudent(rahat);

    await tester.pumpWidget(
      const GetMaterialApp(
        locale: Locale('bn', 'BD'),
        home: Scaffold(body: Center(child: Text('Host'))),
      ),
    );
    await tester.pump();

    final profileCtrl = Get.put(ProfileController());
    expect(profileCtrl.profile.value.name, 'রাহাত');

    profileCtrl.toggleLanguage('English');
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));

    expect(profileCtrl.profile.value.name, 'Rahat');
    expect(profileCtrl.profile.value.studentId, 'CSE-11-002');
  });

  testWidgets('AdminGreetingCard shows logged-in admin name',
      (WidgetTester tester) async {
    final monowar = UserAccounts.authenticateAdmin('monowar', 'monowar123')!;
    SessionController.to.loginAdmin(monowar);
    final adminCtrl = Get.put(AdminDashboardController());

    await tester.pumpWidget(
      GetMaterialApp(
        locale: const Locale('en', 'US'),
        home: Scaffold(
          body: AdminGreetingCard(controller: adminCtrl),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Good Morning, Monowar Sir'), findsOneWidget);
    expect(find.textContaining('ADM-102'), findsOneWidget);
  });
}
