void main() {
  //---------------------------- Collections ----------------------------//
  // Collections là hộp đựng NHIỀU đồ, không phải 1 đồ như String / int

  // -------> {List}
  // Dùng List --> danh sách có thứ tự, được trùng, lấy đồ bằng số thứ tự [0], [1]...
  // Dùng trong app để chứa List bài đăng
  List<String> baiDang = ['Ôn Toán', 'Ôn Lý', 'Ôn Hóa'];
  print(baiDang[0]); // --> "Ôn Toán", đồ đầu tiên là số 0, không phải số 1
  print(baiDang.length); // --> 3
  baiDang.add('Ôn Văn'); // --> thêm 1 đồ vào cuối danh sách

  // -------> {Set}
  // Dùng Set --> danh sách KHÔNG được trùng, dùng { } thay cho [ ]
  // Dùng trong app để chứa Set môn học, tránh trùng môn
  Set<String> monHoc = {'Toán', 'Lý', 'Toán'};
  print(monHoc.length); // --> 2, vì 'Toán' trùng nên chỉ tính 1 lần
  print(monHoc); // --> {Toán, Lý}

  // -------> {Map}
  // Dùng Map --> hộp đựng theo cặp khóa : giá trị, giống dữ liệu Firestore
  // Ví dụ 1 bài đăng trong Firestore là 1 Map
  Map<String, dynamic> motBaiDang = {
    'tenNhom': 'Ôn Toán',
    'mon': 'Toán',
    'soThanhVien': 5,
  };
  print(
    motBaiDang['tenNhom'],
  ); // --> "Ôn Toán", lấy đồ bằng khóa, không phải bằng số
  print(motBaiDang['soThanhVien']); // --> 5

  // -------> {spread ...}
  // Dùng "..." --> đổ hết đồ của danh sách cũ sang danh sách mới
  List<String> list1 = ['Toán', 'Lý'];
  List<String> list2 = [...list1, 'Hóa'];
  print(list2); // --> [Toán, Lý, Hóa]

  // -------> {collection if / for}
  // Dùng if / for NGAY TRONG [ ] --> tạo danh sách có điều kiện, không cần viết if ở ngoài
  bool coMonPhu = true;
  List<String> danhSach = [
    'Toán',
    if (coMonPhu) 'Hóa', // --> chỉ thêm 'Hóa' khi coMonPhu là true
    for (var m in monHoc) '$m (ôn thi)', // --> lặp qua từng môn rồi thêm vào
  ];
  print(danhSach);

  // -------> {map(), where(), sort()}
  // Dùng .map() --> biến đổi từng đồ trong danh sách thành đồ mới
  // Dùng .where() --> lọc, chỉ giữ đồ nào đúng điều kiện
  // Dùng .sort() --> sắp xếp danh sách
  List<String> tatCaMon = ['Toán', 'Lý', 'Hóa', 'Văn'];
  var monToan = tatCaMon.where((m) => m.contains('Toán')).toList();
  print(monToan); // --> [Toán], chỉ giữ môn có chữ "Toán"
  var monVietHoa = tatCaMon.map((m) => m.toUpperCase()).toList();
  print(monVietHoa); // --> [TOÁN, LÝ, HÓA, VĂN]
  tatCaMon.sort();
  print(tatCaMon); // --> [Hóa, Lý, Toán, Văn], đã sắp xếp theo bảng chữ cái

  //-------------------------- Bài tập Collections ------------------------------//
  // Bài 18: Lọc danh sách bài theo môn
  // Tạo List tên nhóm, dùng .where() lọc ra nhóm nào có chữ "Toán", rồi in ra
  List<String> tenNhomList = ['Ôn Toán T4', 'Ôn Lý T5', 'Ôn Toán T7'];
  var nhomToan = tenNhomList.where((ten) => ten.contains('Toán')).toList();
  print(nhomToan); // --> [Ôn Toán T4, Ôn Toán T7]
}
