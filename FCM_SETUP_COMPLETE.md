# ✅ FCM Setup - Đã hoàn thành

## Các bước đã thực hiện:

### 1. ✅ Android Configuration
- [x] File `google-services.json` đã được đặt tại `android/app/google-services.json`
- [x] Đã thêm Google Services plugin vào `settings.gradle.kts`
- [x] Đã apply Google Services plugin vào `app/build.gradle.kts`
- [x] Đã thêm Firebase dependencies vào `app/build.gradle.kts`
- [x] Đã thêm permissions vào `AndroidManifest.xml`:
  - INTERNET
  - VIBRATE
  - RECEIVE_BOOT_COMPLETED
  - POST_NOTIFICATIONS

### 2. ✅ Backend Configuration
- [x] Đã thêm Firebase Admin SDK dependencies
- [x] Đã tạo FCM service
- [x] Đã tạo API endpoints cho FCM token management
- [x] Đã tạo scheduled job để gửi notifications
- [x] File `.env` đã được cấu hình với Firebase credentials

### 3. ✅ Frontend Configuration
- [x] Đã thêm Firebase dependencies vào `pubspec.yaml`
- [x] Đã tạo FCM service
- [x] Đã khởi tạo Firebase trong `main.dart`
- [x] Đã cấu hình background message handler

## Bước tiếp theo:

### 1. Cài đặt dependencies:

**Backend:**
```bash
cd todo_backend
npm install
```

**Frontend:**
```bash
cd todo_frontend
flutter pub get
```

### 2. Kiểm tra Firebase credentials trong `.env`:

Đảm bảo file `todo_backend/.env` có các biến sau:
```env
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@your-project.iam.gserviceaccount.com
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYour-Private-Key-Here\n-----END PRIVATE KEY-----\n"
```

### 3. Khởi động ứng dụng:

**Backend:**
```bash
cd todo_backend
npm run dev
```

**Frontend:**
```bash
cd todo_frontend
flutter run
```

### 4. Kiểm tra:

1. Đăng nhập vào app
2. Kiểm tra console logs để xem FCM token đã được lấy chưa
3. Kiểm tra backend logs để xem FCM token đã được lưu chưa
4. Tạo một event với thời gian trong vòng 1-2 phút tới
5. Chờ đến thời gian event → Bạn sẽ nhận được notification

## Troubleshooting:

### Nếu không nhận được notification:
1. Kiểm tra Firebase credentials trong `.env` đã đúng chưa
2. Kiểm tra `google-services.json` đã đặt đúng vị trí chưa
3. Kiểm tra permissions đã được cấp chưa (Android 13+)
4. Kiểm tra logs trong console để xem lỗi cụ thể

### Nếu FCM token không được lưu:
1. Kiểm tra backend đang chạy chưa
2. Kiểm tra API endpoint `/api/users/fcm-token` có hoạt động không
3. Kiểm tra authentication token có hợp lệ không

## Lưu ý:

- Notification sẽ được gửi khi event đến thời gian (trong vòng 1 phút)
- Job chạy mỗi phút, nên có thể có độ trễ tối đa 1 phút
- FCM token tự động được refresh và cập nhật lên backend
- Invalid tokens sẽ tự động bị xóa khỏi database

