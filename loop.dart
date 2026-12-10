// -------> {Hàm switch biểu thức}
// Dùng switch biểu thức --> trả về giá trị, không cần break, phải có _ là trường hợp còn lại
String nhanTrangThai(String trangThai) {
  return switch (trangThai) {
    'cho' => 'Đang chờ duyệt',
    'duyet' => 'Đã duyệt',
    'tu' => 'Đã từ chối',
    _ => 'Không rõ',
  };
}

void main() {
  //-------------------------- Điều kiện & vòng lặp ----------------------------//
  // Điều kiện là rẽ nhánh, vòng lặp là làm lại nhiều lần

  // -------> {if / else}
  // Dùng if --> nếu điều kiện đúng thì làm nhánh này, sai thì làm nhánh kia
  int diem = 8;
  if (diem >= 8) {
    print('Giỏi');
  } else if (diem >= 5) {
    print('Khá');
  } else {
    print('Cần cố gắng');
  }

  // -------> {switch biểu thức}
  // Dùng switch --> phân nhánh theo trạng thái yêu cầu: chờ / duyệt / từ chối
  // Viết ở dạng biểu thức thì trả về giá trị, dùng trong app để hiện nhãn tiếng Việt
  String trangThai = 'cho';
  print(nhanTrangThai(trangThai)); // --> "Đang chờ duyệt"
  print(nhanTrangThai('duyet')); // --> "Đã duyệt"
  print(nhanTrangThai('tu')); // --> "Đã từ chối"

  // -------> {for}
  // Dùng for --> lặp lại đúng số lần mình biết trước, i chạy từ 0 đến 2
  for (int i = 0; i < 3; i++) {
    print('Lần $i');
  }

  // -------> {for-in}
  // Dùng for-in --> lặp qua từng đồ trong danh sách, không cần đếm số
  List<String> baiDang = ['Ôn Toán', 'Ôn Lý', 'Ôn Hóa'];
  for (var bai in baiDang) {
    print('Bài đăng: $bai');
  }

  // -------> {while}
  // Dùng while --> lặp khi nào điều kiện còn đúng, không biết trước lặp bao nhiêu lần
  int dem = 0;
  while (dem < 3) {
    print('Đếm: $dem');
    dem++; // --> nhớ +1, không là lặp vô hạn
  }

  //-------------------------- Bài tập Điều kiện & vòng lặp ------------------------------//
  // Bài 20: Viết switch trả về nhãn tiếng Việt cho từng trạng thái
  // 'cho' -> 'Đang chờ duyệt', 'duyet' -> 'Đã duyệt', 'tu' -> 'Đã từ chối'
  // Đã làm ở hàm nhanTrangThai() ở trên, gọi thử với 3 trạng thái
  print(nhanTrangThai('cho'));
  print(nhanTrangThai('duyet'));
  print(nhanTrangThai('tu'));
}
