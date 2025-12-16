import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Sử dụng màn hình Đăng nhập API, giả định class trong logn_profile.dart là LoginProfile
import 'package:flutter_nhom2/logn_profile.dart';

void main() {
  // Đổi tên test case cho rõ ràng
  testWidgets('Kiểm tra render màn hình Đăng nhập API (LoginProfile)', (
    WidgetTester tester,
  ) async {
    // Xây dựng ứng dụng với màn hình LoginProfile làm màn hình chính
    await tester.pumpWidget(const MaterialApp(home: ApiLoginAndProfile()));

    // Chờ cho tất cả widget được render (ví dụ: Icon, Text)
    await tester.pumpAndSettle();

    // ✅ 1. Kiểm tra xem màn hình LoginProfile có được hiển thị không
    expect(
      find.byType(ApiLoginAndProfile),
      findsOneWidget,
      reason: 'Màn hình LoginProfile phải được render',
    );

    // ✅ 2. Kiểm tra tiêu đề (nội dung text phải khớp với text trong logn_profile.dart)
    expect(
      find.text('Đăng nhập'),
      findsOneWidget,
      reason: 'Phải có tiêu đề "Đăng nhập"',
    );

    // ✅ 3. Kiểm tra các trường nhập liệu
    expect(
      find.byType(TextFormField),
      findsNWidgets(2),
      reason: 'Phải có 2 trường nhập liệu (Tên người dùng, Mật khẩu)',
    );

    // ✅ 4. Kiểm tra nút Đăng nhập
    expect(
      find.widgetWithText(ElevatedButton, 'Đăng nhập'),
      findsOneWidget,
      reason: 'Phải có nút "Đăng nhập"',
    );

    // Nếu bạn muốn test cụ thể hơn, ví dụ: test form validation
    /*
    await tester.tap(find.widgetWithText(ElevatedButton, 'Đăng nhập'));
    await tester.pump();
    expect(find.text('Vui lòng nhập tên người dùng'), findsOneWidget); // Giả định validation error
    */
  });
}
