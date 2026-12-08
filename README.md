# TWRP CI cho Vsmart Live (V620A)

Repo dùng GitHub Actions để build TWRP từ device tree của `Vsmart-Developer/android_device_vsmart_V620A` (nhánh `lineage-16.0`, nền Android 9).

## Cấu trúc
- `device/vsmart/V620A/` – device tree đã bổ sung cấu hình TWRP:
  - `omni_V620A.mk` – product makefile để `lunch omni_V620A-eng`
  - `twrp.mk` – cờ TWRP (theme, brightness, crypto/FBE, fstab...)
  - `recovery/root/etc/twrp.fstab` – fstab lấy trực tiếp từ bản Fox/TWRP đang chạy trên máy
  - `BoardConfig.mk` – bổ sung arch arm64, platform sm6150, recovery fstab
- `.github/workflows/build-twrp.yml` – workflow build trên Ubuntu 22.04.

## Cách dùng
1. Tạo repo mới trên GitHub rồi push thư mục này lên:
   ```powershell
   git init
   git add -A
   git commit -m "TWRP CI for V620A"
   git branch -M main
   git remote add origin https://github.com/<user>/<repo>.git
   git push -u origin main
   ```
2. Vào tab **Actions** → **Build TWRP for V620A** → **Run workflow**.
3. Artifact `twrp-V620A` (file `recovery.img`) sẽ nằm ở cuối trang chạy.

## Giới hạn quan trọng
- Device tree là **Android 9 (Pie)** nên bản TWRP build ra cũng nền Pie (SDK 28) và **không giải mã được /data của Android 10** (FBE + Keymaster 4). Muốn TWRP giải mã A10 cần port device tree lên Q/Lineage 17.1 – đây là dự án lớn.
- Build TWRP 9.0 cần **python2**, openjdk8, nhiều package cũ. Workflow có bước cài python2 dự phòng (ưu tiên apt, nếu không có thì build từ source). Lần chạy đầu có thể phát sinh lỗi cần chỉnh thêm.
- Không cần vendor blobs cho bước này; `device.mk` đã đổi sang `inherit-product-if-exists`.
- Chưa test build thực tế: pipeline được dựng để chạy trên runner Ubuntu, không chạy được trên Windows.

## Rủi ro
`recovery.img` build ra chưa chắc boot được. Luôn giữ bản backup recovery trong `E:\V620A-backup-2026-12-08\recovery-twrp-pie.img` để khôi phục bằng fastboot.
