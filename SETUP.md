# Hướng dẫn cài đặt môi trường lập trình Dart

Tài liệu dành cho người mới bắt đầu, kể cả người chưa từng cài đặt môi trường lập trình. Sau khi hoàn thành, bạn có thể viết, chạy và kiểm tra các chương trình Dart trên máy tính bằng Visual Studio Code (VS Code).

> [!NOTE]
> Hướng dẫn này dành cho **Dart thuần chạy trên Terminal (CLI)**, không phải ứng dụng Flutter. Không cần cài Android Studio, Android SDK, JDK, máy ảo Android hay Flutter SDK. Các công cụ cần thiết đều miễn phí.

## Mục lục

- [1. Chuẩn bị](#1-chuẩn-bị)
- [2. Cài đặt Dart SDK](#2-cài-đặt-dart-sdk)
  - [Windows](#21-windows-1011)
  - [macOS](#22-macos)
  - [Linux](#23-linux-ubuntudebian)
- [3. Cài đặt Visual Studio Code](#3-cài-đặt-visual-studio-code)
- [4. Cài đặt extension Dart](#4-cài-đặt-extension-dart)
- [5. Viết và chạy chương trình đầu tiên](#5-viết-và-chạy-chương-trình-đầu-tiên)
- [6. Kiểm tra nhập dữ liệu từ bàn phím](#6-kiểm-tra-nhập-dữ-liệu-từ-bàn-phím)
- [7. Tải và chạy mã nguồn từ GitHub](#7-tải-và-chạy-mã-nguồn-từ-github)
- [8. Chạy và debug trong VS Code](#8-chạy-và-debug-trong-vs-code)
- [9. Xử lý lỗi thường gặp](#9-xử-lý-lỗi-thường-gặp)
- [10. Cập nhật Dart SDK](#10-cập-nhật-dart-sdk)
- [11. Checklist hoàn thành](#11-checklist-hoàn-thành)
- [12. Tài liệu tham khảo](#12-tài-liệu-tham-khảo)

## 1. Chuẩn bị

| Công cụ | Mục đích | Yêu cầu |
| --- | --- | --- |
| Dart SDK | Cung cấp trình chạy, trình phân tích và công cụ Dart | Bắt buộc |
| VS Code | Viết, chỉnh sửa và debug code | Khuyến nghị |
| Dart extension | Hỗ trợ cú pháp, gợi ý code và debug | Khuyến nghị |
| Git | Tải và quản lý mã nguồn từ GitHub | Tùy chọn |

- Máy tính Windows, macOS hoặc Linux tương thích với Dart SDK và VS Code.
- Kết nối Internet để tải bộ cài và thư viện nếu có.
- Một thư mục có quyền ghi để lưu bài tập (ví dụ `C:\HocDart` hoặc `~/HocDart`).
- Sử dụng Dart SDK kênh **Stable**. Nếu mã nguồn có `pubspec.yaml`, kiểm tra thêm yêu cầu phiên bản SDK ở mục `environment.sdk`.

**Terminal là gì?** Đây là nơi nhập lệnh để máy tính thực hiện. Trên Windows có thể dùng PowerShell; trên macOS và Linux dùng Terminal. Chỉ sao chép nội dung trong khối lệnh, không sao chép dấu nhắc như `PS C:\>` hoặc `$` nếu gặp chúng trên màn hình.

### Kiểm tra máy đã có Dart chưa

Mở Terminal và chạy:

```sh
dart --version
```

Nếu xuất hiện dòng `Dart SDK version: ...`, máy đã có Dart. Nếu phiên bản đáp ứng yêu cầu của mã nguồn, bỏ qua mục 2 và chuyển đến mục 3.

Nếu đã cài Flutter, Dart thường được cung cấp kèm theo Flutter SDK. Không cần cài thêm một Dart SDK khác nếu lệnh trên đã hoạt động và phiên bản phù hợp.

## 2. Cài đặt Dart SDK

Chỉ thực hiện phần dành cho hệ điều hành đang sử dụng. Không cần thực hiện tất cả các cách cài đặt.

### 2.1. Windows 10/11

#### Cách A — Cài bằng WinGet (khuyến nghị)

1. Nhấn phím `Windows`, tìm **PowerShell** hoặc **Terminal** rồi mở ứng dụng.
2. Kiểm tra WinGet có sẵn hay chưa:

   ```powershell
   winget --version
   ```

3. Nếu lệnh hiển thị phiên bản, cài Dart SDK:

   ```powershell
   winget install --id=Google.DartSDK -e
   ```

4. Nếu được hỏi chấp nhận điều khoản, đọc nội dung và nhập `Y` nếu đồng ý. Chấp nhận yêu cầu quyền quản trị nếu bộ cài yêu cầu.
5. Sau khi cài xong, đóng tất cả cửa sổ Terminal và VS Code đang mở, sau đó mở lại PowerShell.
6. Kiểm tra:

   ```powershell
   dart --version
   where.exe dart
   ```

Lệnh đầu hiển thị phiên bản; lệnh sau cho biết vị trí chương trình Dart mà Windows tìm thấy. Nếu cả hai hoạt động, chuyển đến mục 3.

Nếu `winget` không tồn tại, có thể cài hoặc cập nhật **App Installer** theo [hướng dẫn của Microsoft](https://learn.microsoft.com/windows/package-manager/winget/) hoặc dùng cách B ngay bên dưới.

#### Cách B — Tải SDK thủ công và cấu hình PATH

Cách này hữu ích khi WinGet không hoạt động hoặc bạn muốn tự chọn thư mục cài đặt.

**Bước 1: Tải Dart SDK**

1. Mở trang [Dart SDK Archive](https://dart.dev/get-dart/archive).
2. Chọn bản **Stable**, hệ điều hành **Windows** và kiến trúc phù hợp.
3. Để kiểm tra kiến trúc máy, vào `Settings > System > About > System type`. Phần lớn máy Intel/AMD 64-bit chọn **x64**; thiết bị ARM chọn **ARM64** nếu SDK có bản phù hợp.
4. Tải tệp ZIP của SDK.

**Bước 2: Giải nén SDK**

Tạo thư mục `C:\src` (hoặc một thư mục khác bạn có quyền ghi), sau đó giải nén tệp ZIP vào đó. Kết quả dự kiến:

```text
C:\src\
└── dart-sdk\
    ├── bin\
    │   └── dart.exe
    ├── lib\
    └── ...
```

Mở thư mục `bin` để xác nhận có `dart.exe`. Nếu trình giải nén tạo thêm một lớp thư mục, hãy dùng đường dẫn thực tế chứa `dart.exe`. Không chạy Dart trực tiếp từ bên trong tệp ZIP.

> [!TIP]
> Có thể dùng thư mục khác như `D:\dev\dart-sdk`. Các đường dẫn trong hướng dẫn chỉ là ví dụ; nên chọn đường dẫn đơn giản và tránh thay đổi vị trí SDK sau khi cấu hình PATH.

**Bước 3: Thêm Dart vào PATH**

PATH là danh sách thư mục hệ điều hành dùng để tìm chương trình khi bạn nhập lệnh. Thêm thư mục `bin` của Dart vào PATH giúp sử dụng lệnh `dart` từ mọi thư mục.

1. Nhấn `Windows + S`, tìm `environment variables`.
2. Mở **Edit the system environment variables** (Chỉnh sửa biến môi trường hệ thống).
3. Chọn **Environment Variables...**.
4. Trong phần **User variables** (biến của người dùng), chọn dòng **Path**, sau đó chọn **Edit**. Nếu chưa có biến Path, tạo biến người dùng có tên `Path`.
5. Chọn **New**, nhập đường dẫn thư mục `bin` của SDK:

   ```text
   C:\src\dart-sdk\bin
   ```

6. Nhấn **OK** ở tất cả các cửa sổ để lưu.
7. Đóng hẳn PowerShell và VS Code, rồi mở lại PowerShell.

> [!WARNING]
> Không xóa các mục PATH có sẵn, không thay thế toàn bộ PATH, không thêm trực tiếp đường dẫn đến `dart.exe`. Chỉ thêm thư mục chứa chương trình.

**Bước 4: Kiểm tra**

```powershell
dart --version
where.exe dart
```

Ví dụ kết quả (phiên bản thực tế có thể khác):

```text
Dart SDK version: 3.x.x (stable) ... on "windows_x64"
C:\src\dart-sdk\bin\dart.exe
```

Nếu chưa thành công, xem mục [9. Xử lý lỗi thường gặp](#9-xử-lý-lỗi-thường-gặp).

### 2.2. macOS

1. Mở ứng dụng **Terminal** (tìm bằng Spotlight).
2. Kiểm tra Homebrew:

   ```bash
   brew --version
   ```

3. Nếu chưa có, truy cập [brew.sh](https://brew.sh/), thực hiện lệnh cài đặt chính thức và các bước **Next steps** mà trình cài đặt hiển thị để thiết lập PATH.
4. Thêm nguồn Dart chính thức và cài SDK:

   ```bash
   brew tap dart-lang/dart
   brew trust dart-lang/dart
   brew install dart
   ```

   Nếu Homebrew cũ không hỗ trợ `brew trust`, hãy cập nhật Homebrew hoặc xem hướng dẫn Dart SDK chính thức ở cuối tài liệu.
5. Kiểm tra:

   ```bash
   dart --version
   command -v dart
   ```

Nếu `brew` không được tìm thấy sau khi cài, làm theo lệnh `brew shellenv` được Homebrew cung cấp, tương ứng với máy Apple Silicon hoặc Intel. Mở lại Terminal và VS Code sau khi thay đổi PATH.

### 2.3. Linux (Ubuntu/Debian)

Mở Terminal (`Ctrl + Alt + T` trên Ubuntu). Cách sau dùng APT và kho phần mềm Dart chính thức. Cần tài khoản có quyền `sudo`.

**Bước 1: Cài công cụ cần thiết**

```bash
sudo apt-get update
sudo apt-get install apt-transport-https gpg wget
```

Khi nhập mật khẩu `sudo`, Terminal có thể không hiển thị ký tự; đây là hành vi bình thường.

**Bước 2: Thêm khóa ký của kho phần mềm**

```bash
wget -qO- https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo gpg --dearmor -o /usr/share/keyrings/dart.gpg
```

**Bước 3: Thêm kho Dart Stable**

Kiểm tra kiến trúc máy:

```bash
dpkg --print-architecture
```

Sau đó chạy lệnh dưới đây (tự lấy kiến trúc từ hệ thống):

```bash
echo "deb [signed-by=/usr/share/keyrings/dart.gpg arch=$(dpkg --print-architecture)] https://storage.googleapis.com/download.dartlang.org/linux/debian stable main" | sudo tee /etc/apt/sources.list.d/dart_stable.list
```

**Bước 4: Cài Dart SDK và kiểm tra**

```bash
sudo apt-get update
sudo apt-get install dart
dart --version
command -v dart
```

Nếu hệ điều hành không dùng APT (Fedora, Arch Linux...) hoặc không có gói phù hợp với kiến trúc máy, tải SDK Stable dành cho Linux từ [Dart SDK Archive](https://dart.dev/get-dart/archive), giải nén vào thư mục người dùng và thêm thư mục `dart-sdk/bin` vào PATH theo shell đang dùng. Xem [hướng dẫn chính thức](https://dart.dev/get-dart).

## 3. Cài đặt Visual Studio Code

Tải tại [code.visualstudio.com/download](https://code.visualstudio.com/download). Chọn đúng hệ điều hành và kiến trúc máy.

### Windows

1. Chọn **User Installer** (thường là x64).
2. Mở tệp `.exe` vừa tải, đọc và chấp nhận điều khoản nếu đồng ý.
3. Tiếp tục với các tùy chọn mặc định.
4. Tại màn hình **Select Additional Tasks**, nên chọn:
   - **Add to PATH**: dùng lệnh `code` trong Terminal.
   - **Register Code as an editor for supported file types**: đăng ký VS Code làm trình chỉnh sửa các tệp được hỗ trợ.
   - **Add "Open with Code" action to Windows Explorer file/directory context menu**: mở tệp hoặc thư mục từ menu chuột phải (tùy chọn).
5. Chọn **Install**, sau đó **Finish**.

### macOS

Tải bản macOS tương thích, giải nén nếu cần, kéo `Visual Studio Code.app` vào `Applications` và mở ứng dụng. Để sử dụng lệnh `code`, mở Command Palette (`Cmd + Shift + P`) và chọn **Shell Command: Install 'code' command in PATH**.

### Linux (Ubuntu/Debian)

Tải gói `.deb` phù hợp từ trang VS Code, mở bằng trình cài đặt phần mềm của hệ thống. Hoặc mở Terminal tại thư mục chứa gói và chạy `sudo apt install ./ten-file.deb`, thay `ten-file.deb` bằng tên tệp đã tải.

Tham khảo [hướng dẫn VS Code theo hệ điều hành](https://code.visualstudio.com/docs/setup/setup-overview) nếu dùng bản phân phối khác.

## 4. Cài đặt extension Dart

1. Mở VS Code.
2. Mở **Extensions** ở thanh bên trái (`Ctrl + Shift + X` trên Windows/Linux, `Cmd + Shift + X` trên macOS).
3. Tìm `Dart`.
4. Chọn extension có nhà phát hành **Dart Code**, mã định danh `Dart-Code.dart-code`.
5. Chọn **Install**.

Link trực tiếp: [Dart — Visual Studio Marketplace](https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code).

Nếu lệnh `code` đã hoạt động, có thể cài bằng Terminal thay cho các thao tác trên:

```sh
code --install-extension Dart-Code.dart-code
```

Extension giúp tô màu cú pháp, tự động gợi ý, phát hiện lỗi và debug Dart. Extension **không thay thế Dart SDK**. Không cần cài Code Runner hoặc Flutter extension để chạy Dart thuần.

## 5. Viết và chạy chương trình đầu tiên

### Bước 1: Tạo thư mục

Tạo một thư mục tên `HocDart` bằng File Explorer (Windows), Finder (macOS) hoặc trình quản lý tệp (Linux). Đặt ở vị trí có quyền ghi.

### Bước 2: Mở thư mục trong VS Code

1. Chọn **File > Open Folder...**.
2. Chọn thư mục `HocDart` vừa tạo.
3. Nếu VS Code hỏi về Workspace Trust, chỉ chọn tin cậy nếu đây là thư mục của bạn hoặc mã nguồn bạn đã kiểm tra.

### Bước 3: Tạo tệp Dart

Ở mục **Explorer**, chọn biểu tượng **New File**, nhập tên `main.dart`. Cấu trúc lúc này:

```text
HocDart/
└── main.dart
```

Nhập đoạn code sau:

```dart
void main() {
  print('Hello, Dart!');
  print('Setup thanh cong!');
}
```

Lưu tệp bằng `Ctrl + S` (Windows/Linux) hoặc `Cmd + S` (macOS). Hàm `main()` là điểm bắt đầu của chương trình; `print()` in nội dung ra màn hình.

### Bước 4: Mở Terminal trong VS Code

Chọn **Terminal > New Terminal** trên thanh menu. Terminal thường mở ở thư mục đang làm việc.

Kiểm tra thư mục và danh sách tệp:

| Windows PowerShell | macOS/Linux |
| --- | --- |
| `Get-Location` | `pwd` |
| `Get-ChildItem` | `ls` |

Nếu không thấy `main.dart`, dùng `cd` để chuyển tới đúng thư mục. Ví dụ trên Windows: `cd "C:\HocDart"`. Thay đường dẫn bằng vị trí bạn thực sự lưu tệp.

### Bước 5: Chạy chương trình

```sh
dart run main.dart
```

Kết quả mong đợi:

```text
Hello, Dart!
Setup thanh cong!
```

Nếu xuất hiện hai dòng này, bạn đã chạy thành công chương trình Dart đầu tiên. Một tệp Dart đơn giản sử dụng thư viện có sẵn của SDK không cần tạo project hay tải thư viện ngoài.

## 6. Kiểm tra nhập dữ liệu từ bàn phím

Tạo tệp `input_test.dart` trong cùng thư mục và nhập:

```dart
import 'dart:io';

void main() {
  stdout.write('Nhap so a: ');
  final a = int.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Nhap so b: ');
  final b = int.tryParse(stdin.readLineSync() ?? '');

  if (a == null || b == null) {
    print('Vui long nhap hai so nguyen hop le.');
    return;
  }

  print('Tong = ${a + b}');
}
```

Lưu tệp rồi chạy:

```sh
dart run input_test.dart
```

Nhập `10`, nhấn Enter, nhập `20` và nhấn Enter. Kết quả:

```text
Nhap so a: 10
Nhap so b: 20
Tong = 30
```

> [!IMPORTANT]
> Khi chương trình sử dụng `stdin`, hãy nhập dữ liệu tại **Terminal**, không phải tab **Output** hoặc **Debug Console**. Nếu muốn dừng chương trình đang chạy trong Terminal, nhấn `Ctrl + C`.

## 7. Tải và chạy mã nguồn từ GitHub

### Cách A — Tải ZIP (không cần Git)

1. Mở trang repository trên GitHub.
2. Chọn nút **Code > Download ZIP**.
3. Giải nén tệp ZIP vừa tải.
4. Mở thư mục đã giải nén bằng **File > Open Folder...** trong VS Code.
5. Kiểm tra mã nguồn trước khi chạy, sau đó làm theo phần bên dưới.

### Cách B — Clone bằng Git (tùy chọn)

1. Cài Git từ [git-scm.com/downloads](https://git-scm.com/downloads), mở lại Terminal.
2. Kiểm tra `git --version`.
3. Trên GitHub, chọn **Code > HTTPS**, sao chép URL repository.
4. Mở Terminal tại thư mục muốn lưu mã nguồn và chạy `git clone` kèm URL vừa sao chép.

Ví dụ minh họa (thay URL bằng địa chỉ repository thực tế, không sao chép nguyên ví dụ):

```sh
git clone https://github.com/USERNAME/REPOSITORY.git
cd REPOSITORY
code .
```

Nếu không dùng được `code .`, mở VS Code bằng menu ứng dụng rồi chọn thư mục vừa clone.

### Chọn cách chạy phù hợp với cấu trúc mã nguồn

**Trường hợp 1 — Các bài tập Dart độc lập:** Mở tệp cần chạy, xác định đường dẫn tương đối từ Terminal rồi nhập lệnh tương ứng. Ví dụ nếu có `main.dart` ở thư mục hiện tại:

```sh
dart run main.dart
```

Nếu tệp nằm trong thư mục con, ví dụ `bai_tap/bai01.dart`:

```sh
dart run bai_tap/bai01.dart
```

Tên tệp ở trên chỉ là ví dụ. Dùng tên tệp thực tế của repository. Tệp muốn chạy trực tiếp cần có hàm `main()`.

**Trường hợp 2 — Project Dart có `pubspec.yaml`:** Mở Terminal tại thư mục chứa `pubspec.yaml`, đọc phần `environment.sdk` để đảm bảo SDK tương thích, sau đó chạy:

```sh
dart pub get
```

Lệnh này tải các thư viện project cần. Tiếp theo chạy tệp chứa hàm `main()` theo cấu trúc thực tế, chẳng hạn:

```sh
dart run bin/main.dart
```

Nếu project có entry point mặc định theo quy ước của Dart, cũng có thể dùng `dart run`. Không tự tạo thêm `pubspec.yaml` nếu repository chỉ chứa các bài tập Dart độc lập.

**Tùy chọn — Tự tạo một project console mới:** Nếu muốn thực hành quản lý package, chạy các lệnh sau tại thư mục cha, không chạy trong repository có sẵn:

```sh
dart create -t console hoc_dart
cd hoc_dart
dart run
```

## 8. Chạy và debug trong VS Code

| Thao tác | Windows/Linux | macOS |
| --- | --- | --- |
| Lưu tệp | `Ctrl + S` | `Cmd + S` |
| Bắt đầu debug | `F5` | `F5` |
| Chạy không debug | `Ctrl + F5` | `Ctrl + F5` |
| Dừng debug | `Shift + F5` | `Shift + F5` |
| Command Palette | `Ctrl + Shift + P` | `Cmd + Shift + P` |

Một số bàn phím cần giữ thêm phím `Fn` khi dùng phím chức năng. Có thể sử dụng menu **Run** thay cho phím tắt.

Để debug: mở tệp Dart có `main()`, đặt breakpoint bằng cách nhấp bên trái số dòng, nhấn `F5` (chọn môi trường Dart nếu được hỏi). Chương trình có thể tạm dừng ở breakpoint để bạn xem giá trị biến.

### Cho phép nhập từ bàn phím khi chạy bằng F5 (tùy chọn)

VS Code có thể dùng Debug Console theo mặc định. Để chuyển chương trình Dart CLI sang Terminal:

1. Mở **Settings** (`Ctrl + ,` hoặc `Cmd + ,`).
2. Tìm `dart.cliConsole`.
3. Đặt **Dart: Cli Console** thành `terminal`.

Hoặc mở Command Palette, chọn **Preferences: Open User Settings (JSON)**, thêm thuộc tính sau vào đối tượng JSON hiện có:

```json
{
  "dart.cliConsole": "terminal"
}
```

Nếu tệp đã có các thiết lập khác, chỉ thêm thuộc tính và dấu phẩy phù hợp, không xóa toàn bộ thiết lập cũ. Nếu project có cấu hình debug riêng với `console` khác, điều chỉnh cấu hình đó hoặc chạy bằng Terminal như mục 5–6.

## 9. Xử lý lỗi thường gặp

### 9.1. `dart` is not recognized / `command not found: dart`

Hệ điều hành chưa tìm được Dart SDK. Đóng và mở lại Terminal, kiểm tra `dart --version`.

Trên Windows, nếu cài thủ công theo ví dụ mục 2.1, chạy:

```powershell
Test-Path 'C:\src\dart-sdk\bin\dart.exe'
& 'C:\src\dart-sdk\bin\dart.exe' --version
where.exe dart
```

Nếu `Test-Path` trả về `False`, kiểm tra lại vị trí giải nén. Nếu chạy bằng đường dẫn đầy đủ được nhưng `dart --version` không chạy, sửa PATH theo mục 2.1. Với SDK cài ở nơi khác, thay đường dẫn ví dụ bằng vị trí thực tế.

Trên macOS/Linux, dùng `command -v dart` và `echo "$PATH"` để kiểm tra. Nếu cài SDK thủ công, thêm đúng thư mục `bin` vào PATH của shell.

### 9.2. VS Code báo không tìm thấy Dart SDK

- Kiểm tra `dart --version` ở Terminal ngoài VS Code trước.
- Đóng hoàn toàn VS Code, mở lại và kiểm tra extension Dart đã được bật.
- Nếu cần, tìm `dart.sdkPath` trong Settings và đặt đường dẫn tới **thư mục gốc SDK**, ví dụ `C:\src\dart-sdk` (không phải thư mục `bin`). Nếu đổi máy, nhớ cập nhật đường dẫn tương ứng; không nên commit đường dẫn tuyệt đối của máy cá nhân vào repository.

### 9.3. Không tìm thấy `main.dart` / `Could not find file`

Kiểm tra tên tệp, vị trí thư mục và lệnh đang chạy. Sử dụng `Get-ChildItem` trên PowerShell hoặc `ls` trên macOS/Linux. Chuyển thư mục bằng `cd` hoặc chạy với đường dẫn tương đối đúng. Đặt đường dẫn trong dấu nháy nếu có khoảng trắng. Đảm bảo tên tệp không phải `main.dart.txt` (Windows có thể ẩn phần mở rộng).

### 9.4. Không nhập được dữ liệu từ bàn phím

Dùng `dart run input_test.dart` trong tab **Terminal**. Không nhập trong **Debug Console** hay **Output**. Nếu dùng F5, xem cấu hình ở mục 8.

### 9.5. Lệnh `dart pub get` thất bại

- Kiểm tra đang ở thư mục có `pubspec.yaml`.
- Kiểm tra kết nối mạng và thử truy cập [pub.dev](https://pub.dev/).
- Nếu có thông báo phiên bản SDK không tương thích, so sánh `dart --version` với `environment.sdk` và dùng phiên bản SDK phù hợp. Không tự ý sửa yêu cầu phiên bản của project để bỏ qua lỗi.
- Nếu thông báo thiếu package hoặc xung đột dependency, đọc thông báo chi tiết và xem hướng dẫn của repository.

### 9.6. Có nhiều phiên bản Dart trên máy

Windows: `where.exe dart`. macOS/Linux: `type -a dart`. So sánh kết quả với `dart --version` trong Terminal của VS Code. Nếu đang có cả Flutter và Dart độc lập, chọn SDK phù hợp với project, kiểm tra thứ tự PATH và cấu hình SDK trong VS Code; không cần xóa Flutter chỉ để chạy Dart.

### 9.7. Lệnh `code` không hoạt động

Lệnh `code` không bắt buộc để chạy Dart. Mở VS Code trực tiếp từ menu ứng dụng. Nếu muốn sử dụng lệnh này, kiểm tra cài đặt PATH của VS Code theo mục 3.

### 9.8. Chương trình có lỗi cú pháp hoặc thiếu hàm `main()`

Lưu tệp, xem tab **Problems** và các dòng báo lỗi trong Terminal. Kiểm tra dấu ngoặc, dấu chấm phẩy, và hàm `main()`; thử chạy lại ví dụ Hello Dart ở mục 5 để phân biệt lỗi môi trường với lỗi mã nguồn.

### 9.9. Không có quyền cài đặt phần mềm

Không tìm cách vượt qua chính sách của máy trường học/công ty. Hỏi quản trị viên hoặc sử dụng [DartPad](https://dartpad.dev/) để thử Dart trong trình duyệt. DartPad không hỗ trợ `dart:io` như Terminal cục bộ nên bài nhập từ bàn phím ở mục 6 cần chạy trên máy có Dart SDK.

## 10. Cập nhật Dart SDK

Chỉ cập nhật khi cần hoặc khi phiên bản đang dùng không đáp ứng yêu cầu của project. Dùng cùng phương thức đã cài đặt:

| Phương thức | Cách cập nhật |
| --- | --- |
| Windows WinGet | `winget upgrade --id=Google.DartSDK -e` |
| macOS Homebrew | `brew upgrade dart` |
| Ubuntu/Debian APT | `sudo apt-get update` rồi `sudo apt-get install dart` |
| Tải ZIP thủ công | Tải bản Stable phù hợp từ SDK Archive, giải nén vào thư mục mới và cập nhật PATH/cấu hình SDK; giữ bản cũ cho đến khi bản mới chạy ổn định |
| Dart đi kèm Flutter | Quản lý phiên bản Flutter theo yêu cầu project; Dart được cập nhật cùng Flutter SDK |

Sau khi cập nhật, mở lại Terminal và chạy `dart --version` để xác nhận. Không cần cài lại VS Code.

### Các lệnh cơ bản cần biết

| Lệnh | Công dụng |
| --- | --- |
| `dart --version` | Kiểm tra phiên bản Dart |
| `dart run main.dart` | Chạy tệp Dart có hàm `main()` |
| `dart format main.dart` | Định dạng một tệp |
| `dart analyze` | Phân tích mã nguồn trong thư mục/project |
| `dart pub get` | Tải dependency của project có `pubspec.yaml` |
| `dart --help` | Xem trợ giúp |

## 11. Checklist hoàn thành

- [ ] Đã cài Dart SDK hoặc có Dart SDK đi kèm Flutter tương thích.
- [ ] `dart --version` hoạt động trong Terminal.
- [ ] Đã cài VS Code và extension Dart.
- [ ] `dart --version` hoạt động trong Terminal tích hợp của VS Code.
- [ ] Đã tạo và chạy `main.dart`, nhận đúng hai dòng kết quả.
- [ ] Đã chạy `input_test.dart` và nhận kết quả `Tong = 30` khi nhập 10 và 20.
- [ ] Có thể mở repository và chạy một tệp Dart thực tế (và tải dependency nếu project yêu cầu).

**Hoàn thành:** Khi các mục trên đều đạt, bạn đã sẵn sàng học và thực hành Dart trên máy tính. Không cần cài thêm Flutter để làm các bài tập Dart cơ bản.

## 12. Tài liệu tham khảo

- [Dart — Cài đặt SDK chính thức](https://dart.dev/get-dart)
- [Dart — Kho tải SDK](https://dart.dev/get-dart/archive)
- [Dart — Sử dụng VS Code](https://dart.dev/tools/vs-code)
- [Dart — Lệnh dart run](https://dart.dev/tools/dart-run)
- [Dart — Lệnh dart pub get](https://dart.dev/tools/pub/cmd/pub-get)
- [Dart Code — Thiết lập Terminal khi chạy Dart](https://dartcode.org/docs/running-in-terminal/)
- [Dart Code — Cấu hình extension](https://dartcode.org/docs/settings/)
- [VS Code — Tải bộ cài](https://code.visualstudio.com/download)
- [DartPad — Thử Dart trực tuyến](https://dartpad.dev/)

---

*Phạm vi: Dart CLI trên máy tính; ưu tiên Windows, có hướng dẫn macOS và Ubuntu/Debian. Các phiên bản, giao diện và đường dẫn minh họa có thể khác tùy máy. Hướng dẫn được đối chiếu với tài liệu chính thức; chưa được chạy thử trên tất cả hệ điều hành. Nếu gặp lỗi chưa được đề cập, hãy mở Issue tại repository, đính kèm hệ điều hành, kết quả `dart --version`, lệnh đã chạy và thông báo lỗi (ẩn thông tin cá nhân nếu có).*
