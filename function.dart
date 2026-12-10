// -------> {Hàm arrow =>}
// Dùng "=>" --> hàm chỉ có 1 dòng trả về, viết gọn thay cho { return ...; }
String chaoNhanh(String ten) => 'Xin chào $ten';

// -------> {Hàm named parameter}
// Dùng "{ }" --> tham số gọi bằng tên, không cần nhớ thứ tự
// required: bắt buộc phải truyền, không có là lỗi
// = 'Chung': giá trị mặc định, không truyền thì lấy giá trị này
String taoNhomHoc({
  required String tenNhom,
  String mon = 'Chung',
  int soThanhVienToiDa = 5,
}) {
  return 'Nhóm $tenNhom - Môn $mon - Tối đa $soThanhVienToiDa bạn';
}

// -------> {Hàm tham số vị trí}
// Dùng tham số vị trí --> gọi đúng thứ tự, không cần ghi tên
int cong(int a, int b) => a + b;

void main() {
  //-------------------------- Hàm ----------------------------//
  // Hàm là 1 đoạn code đặt tên, gọi tên là chạy, không cần viết lại

  // -------> {tham số vị trí}
  // Dùng tham số vị trí --> gọi đúng thứ tự, không cần ghi tên
  print(cong(2, 3)); // --> 5, a = 2, b = 3

  // -------> {named parameter { }, required, giá trị mặc định}
  // Dùng "{ }" --> gọi bằng tên, không cần nhớ thứ tự
  // required: bắt buộc phải truyền, thiếu là lỗi
  // = 'Chung' / = 5: giá trị mặc định, không truyền thì lấy giá trị này
  print(
    taoNhomHoc(tenNhom: 'Ôn Toán'),
  ); // --> chỉ truyền required, mon = 'Chung', tối đa = 5
  print(taoNhomHoc(tenNhom: 'Ôn Lý', mon: 'Vật lý')); // --> truyền thêm mon
  print(
    taoNhomHoc(tenNhom: 'Ôn Hóa', mon: 'Hóa', soThanhVienToiDa: 10),
  ); // --> truyền đủ cả 3

  // -------> {arrow =>}
  // Dùng "=>" --> hàm chỉ có 1 dòng trả về, viết gọn
  print(chaoNhanh('Lịch')); // --> "Xin chào Lịch"

  //-------------------------- Bài tập Hàm ------------------------------//
  // Bài 21: Tự viết hàm có cả required, optional và default, gọi đúng cả 3 cách
  // Đã làm ở hàm taoNhomHoc() ở trên, 3 cách gọi là:
  // Cách 1: chỉ truyền required
  print(taoNhomHoc(tenNhom: 'Ôn Toán'));
  // Cách 2: truyền required + 1 optional
  print(taoNhomHoc(tenNhom: 'Ôn Lý', mon: 'Vật lý'));
  // Cách 3: truyền đủ cả 3
  print(taoNhomHoc(tenNhom: 'Ôn Hóa', mon: 'Hóa', soThanhVienToiDa: 10));
}
