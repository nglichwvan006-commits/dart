void main() {
  //-------------------------- Toán tử ??, ?., !, .., ?: ----------------------------//
  // Đã học ??, ?., ! ở phần Null Safety, giờ ôn lại + học thêm .. và ?:

  // -------> {??}
  // Dùng "??" --> nếu null thì sử dụng giá trị dự phòng
  String? nickname = null;
  print(nickname ?? 'Ẩn danh'); // --> "Ẩn danh", vì nickname đang null

  // -------> {?.}
  // Dùng "?." --> nếu biến rỗng thì không làm gì, trả về null, không chết app
  print(nickname?.length); // --> null
  // Khác nhau: ?? là "lấy cái khác thay thế", ?. là "hỏi nhẹ, rỗng thì thôi"

  // -------> {!}
  // Dùng "!" --> ép buộc "tao chắc chắn hộp này có đồ", nếu rỗng thì app chết ngay
  // print(nickname!.length); // --> SAI, chết app, tuyệt đối tránh khi chưa chắc chắn có đồ
  // Chỉ dùng ! sau khi đã kiểm tra: if (nickname != null) { print(nickname!.length); }

  // -------> {cascade ..}
  // Dùng ".." --> gọi nhiều hành động liên tiếp trên CÙNG 1 đồ, không cần viết lại tên
  // Ví dụ không dùng .. thì phải viết: ds.add('Toán'); ds.add('Lý');
  var dsMon = <String>[]
    ..add('Toán')
    ..add('Lý');
  print(dsMon); // --> [Toán, Lý]

  // -------> {ternary ?:}
  // Dùng "điều kiện ? giá trị nếu đúng : giá trị nếu sai" --> viết gọn if-else 1 dòng
  bool isStudent = true;
  print(
    isStudent ? 'Là sinh viên' : 'Không phải sinh viên',
  ); // --> "Là sinh viên"
  // Tương đương với if-else dài, nhưng chỉ dùng khi 2 nhánh đều ngắn

  //-------------------------- Bài tập Toán tử ------------------------------//
  // Bài 19: ?? và ?. khác nhau thế nào?
  // nickname đang null, in ra nickname ?? 'Ẩn danh' và nickname?.length, xem kết quả khác nhau ra sao
  print(nickname ?? 'Ẩn danh'); // --> "Ẩn danh"
  print(nickname?.length); // --> null
}
