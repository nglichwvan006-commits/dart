// Hàm chuẩn hóa chuỗi tìm kiếm: cắt khoảng trắng 2 đầu + đổi hết thành chữ thường
// Dùng trong app StudyBuddy để tìm nhóm theo tên / môn, gõ "  TOÁN  " vẫn tìm ra "Toán"
String chuanHoa(String s) {
  return s.trim().toLowerCase();
}

void main() {
  //---------------------------- String ----------------------------//
  // String là hộp đựng chữ, đã học ở phần biến dữ liệu
  // Nội suy chuỗi là nhét biến / phép tính vào trong câu

  // -------> {$ten}
  // Dùng "$ten" --> nhét 1 biến đơn giản vào trong câu, không cần { }
  String ten = "Lich";
  int tuoi = 20;
  print("Xin chào $ten"); // --> "Xin chào Lich"

  // -------> {${expr}}
  // Dùng "${...}" --> nhét cả phép tính vào trong câu, phải bọc bằng { }
  // Ví dụ phép tính, hoặc có dấu chấm như ten.length
  print("Năm sau tôi ${tuoi + 1} tuổi"); // --> "Năm sau tôi 21 tuổi"
  print("Tên tôi có ${ten.length} ký tự"); // --> "Tên tôi có 4 ký tự"

  // -------> {''' '''} chuỗi nhiều dòng
  // Dùng 3 dấu nháy đơn ''' ''' --> viết được nhiều dòng, giữ nguyên xuống dòng
  // Dùng để viết mô tả nhóm học, giới thiệu bản thân
  String moTa = '''
Nhóm ôn Toán Rời Rạc
Học tối thứ 4 và thứ 7
Mục tiêu qua môn 7+
''';
  print(moTa);

  // -------> {phương thức thường dùng}
  // Phương thức là công cụ gắn sau dấu chấm, để chơi với chữ trong hộp
  String tenNhom = "  Ôn Toán Rời Rạc  ";
  print(tenNhom.length); // --> 20, đếm có bao nhiêu ký tự, kể cả khoảng trắng
  print(tenNhom.trim()); // --> "Ôn Toán Rời Rạc", cắt khoảng trắng 2 đầu
  print(
    tenNhom.toLowerCase(),
  ); // --> "  ôn toán rời rạc  ", đổi hết thành chữ thường
  print(
    tenNhom.toUpperCase(),
  ); // --> "  ÔN TOÁN RỜI RẠC  ", đổi hết thành chữ hoa
  print(tenNhom.contains("Toán")); // --> true, có chứa chữ "Toán" không?
  print(tenNhom.isEmpty); // --> false, hộp có rỗng không?
  print(tenNhom.isNotEmpty); // --> true, hộp có chữ không?
  // Chú ý: .length và .isEmpty không có (), còn .trim() và .toLowerCase() có ()

  //-------------------------- Bài tập ------------------------------//
  // Bài 14: Nội suy có phép tính
  // In ra 1 câu: "Năm sau tôi 21 tuổi, còn 10 năm nữa mới 30 tuổi"
  print("Năm sau tôi ${tuoi + 1} tuổi, còn ${30 - tuoi} năm nữa mới 30 tuổi");

  // Bài 15: Chuỗi nhiều dòng
  // Tạo biến moTaNhom bằng ''' ''' để mô tả nhóm học, ít nhất 3 dòng
  String moTaNhom = '''
Nhóm học Flutter - StudyBuddy
Học tối thứ 3 và thứ 5
Mục tiêu làm xong app tìm bạn học
''';
  print(moTaNhom);

  // Bài 16: Chuẩn hóa tìm kiếm - bài quan trọng nhất
  // Người dùng gõ "  TOÁN  ", tên nhóm là "Ôn Toán Rời Rạc - Nhóm tối T4"
  // Phải chuẩn hóa cả 2 về chữ thường + cắt khoảng trắng thì mới so được
  String tuKhoa = "  TOÁN  ";
  String tenNhomTim = "Ôn Toán Rời Rạc - Nhóm tối T4";
  print(chuanHoa(tenNhomTim).contains(chuanHoa(tuKhoa))); // --> true
  // chuanHoa(tuKhoa) = "toán", chuanHoa(tenNhomTim) = "ôn toán rời rạc - nhóm tối t4"

  // Bài 17: Đếm chữ
  String moTaNgan = "Ôn thi";
  print(moTaNgan.length); // --> 6
  print(moTaNgan.isEmpty); // --> false
  // App yêu cầu mô tả nhóm ít nhất 30 ký tự, kiểm tra bằng .length
  print(moTaNgan.length >= 30); // --> false, chưa đủ, cần viết dài hơn
}
