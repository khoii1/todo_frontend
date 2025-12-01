class AppConfig {
  // Cấu hình API Base URL
  //
  // HƯỚNG DẪN:
  // 1. Nếu chạy trên Android Emulator: sử dụng 'http://10.0.2.2:3000/api'
  // 2. Nếu chạy trên iOS Simulator: sử dụng 'http://localhost:3000/api'
  // 3. Nếu chạy trên điện thoại thật: sử dụng IP của máy tính (đã tự động detect)
  //
  // Để lấy IP mới: Mở CMD/PowerShell và chạy: ipconfig
  // Tìm "IPv4 Address" trong phần "Wireless LAN adapter Wi-Fi" hoặc "Ethernet adapter"

  // IP hiện tại của máy tính (tự động detect): 192.168.1.5
  // Nếu không kết nối được, hãy kiểm tra:
  // - Điện thoại và máy tính phải cùng mạng WiFi
  // - Firewall không chặn port 3000
  // - Backend server đang chạy trên port 3000

  static const String baseUrl = 'http://192.168.1.8:3000/api';
}
