

void main() {
  //Tạo biến tên, tuổi, và có phải sinh viên không, rồi in ra một câu giới thiệu.
  String name = "Lich";
  int age = 20;
  bool is_Student = true;
  print("Tôi tên là : ${name}, ${age} tuổi, là sinh viên : ${is_Student}");
  
  //Tạo biến diem bằng 7.5, in ra. Sau đó đổi diem thành 9.0, in lại lần nữa. Xem 2 lần in có khác nhau không.
  double score = 7.5;
  print(score);
  score = 9.0;
  print(score);

  //---------------------------- var, final -------------------------//
  // Dart tự phát hiện kiểu dữ liệu đưa vào, nhưng gán xong thì không thay đổi được loại nữa
  // Ví dụ gán lại giá trị cho {ten} là một giá trị string thì được còn gán int vào lỗi
  var ten = "Lich";


  //final thì sau khi gán giá trị xong sẽ khoá và không thay đổi được nữa
  final String truong = "STU";  
  //--------------------------- const ------------------------------//

  // tương tự như final nhưng đối với const phải gán giá trị có sẵn ngay từ đầu
  // ví dụ :
  // --> Đúng :
  const int tuoi = 15;
  // --> sai :
  // const int year = DateTime.now().year; --> do phải đợi DateTime.. chạy xong mới gán giá trị

  //-------------------------- Bài tập ------------------------------//
  // Tạo const double pi = 3.14;, tạo biến bán kính r = 5
  // tính chu vi bằng công thức 2 * pi * r rồi in ra. Sau đó thử đổi pi thành 3.14159 xem máy báo lỗi gì.
  const double pi = 3.14;
  var r = 5.0;
  var chuvi = (2*pi*r);
  print(chuvi);
  // pi = 3.14159; --> lỗi không thể gán lại giá trị cho const



  //--------------------------Null Safety----------------------------//
  // Dart mặc định biến khởi tạo phải có giá trị
  // -------> {?}
  // Dùng "?" sau kiểu dữ liệu để biến đó có thể null
  String? name_car;

  // ------> {?.}
  // Dùng "?." --> nếu biến rỗng thì không làm gì, trả về null
  print(name_car?.length);

  // ------> {??}
  // Dùng "??" --> nếu null thì sử dụng giá trị dự phòng
  print(name_car ?? "Giá trị dự phòng"); //--> nếu name_car null sẽ in ra chuỗi bên phải

  // ------> {??=}
  // Dùng "??=" --> nếu rỗng thì sẽ gán giá trị dự phòng vào biến
  name_car ??= "Hello";
  print(name_car); // --> "Hello"
}