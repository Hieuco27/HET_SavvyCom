# Firebase OAuth Setup Guide

## Lỗi: "accessToken_token audience is not for this project"
## Lỗi: "Un autre projet contient un client OAuth 2.0 qui utilise la même combinaison d'empreinte SHA-1 et de nom de package"

### Nguyên nhân:
- File `google-services.json` có `"oauth_client": []` (rỗng)
- SHA1/SHA256 chưa được thêm vào Firebase Console
- OAuth client chưa được tạo tự động
- **Package name đã được sử dụng trong project Firebase khác** (lỗi "Un autre projet...")

### Cách fix:

#### Bước 1: Lấy SHA1 và SHA-256
```bash
cd android
.\gradlew.bat signingReport
```

Tìm trong output:
```
Variant: debug
...
SHA1: AA:BB:CC:DD:EE:...
SHA-256: 11:22:33:44:55:...
```

#### Bước 2: Cập nhật package name trong Firebase Console
**QUAN TRỌNG**: Package name đã được đổi từ `com.example.het_app` → `com.savvycom.het_app`

1. Vào [Firebase Console](https://console.firebase.google.com/)
2. Chọn project: **het-lite**
3. Vào **Project settings** (⚙️ icon)
4. Tab **General**
5. **Nếu app Android cũ có package `com.example.het_app`**:
   - Xóa app cũ (nếu không cần)
   - Hoặc tạo app Android mới với package name: `com.savvycom.het_app`
6. Scroll xuống phần **Your apps** → chọn app Android `com.savvycom.het_app`
7. Trong **SHA certificate fingerprints**:
   - Click **Add fingerprint**
   - Thêm **SHA1** (từ bước 1)
   - Click **Add fingerprint** lần nữa
   - Thêm **SHA-256** (từ bước 1)
8. Click **Save**

#### Bước 3: Tải lại google-services.json
1. Trong cùng màn hình Firebase Console
2. Click **Download google-services.json**
3. Thay thế file cũ tại: `android/app/google-services.json`
4. Đảm bảo file mới có `oauth_client` không rỗng

#### Bước 4: Clean và rebuild
```bash
flutter clean
flutter pub get
cd android
.\gradlew.bat clean
cd ..
flutter run
```

### Kiểm tra:
Sau khi tải lại `google-services.json`, mở file và kiểm tra:
- `oauth_client` phải có ít nhất 1 object
- Có field `client_id` và `client_type`

### Nếu vẫn lỗi:
Có thể cần cấu hình thêm trong Google Cloud Console:
1. Vào [Google Cloud Console](https://console.cloud.google.com/)
2. Chọn project: **het-lite**
3. Vào **APIs & Services** → **Credentials**
4. Kiểm tra OAuth 2.0 Client IDs đã được tạo cho Android
5. Nếu chưa có, Firebase sẽ tự tạo sau khi thêm SHA

