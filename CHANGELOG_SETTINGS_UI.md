# Changelog: Settings UI

## สรุปการเปลี่ยนแปลง

เพิ่มระบบ Settings UI สำหรับตั้งค่าแอป โดยเก็บค่าถาวรผ่าน SharedPreferences

---

## ไฟล์ที่สร้างใหม่

### 1. `lib/widgets/settings/settings_menu_button.dart`
- **Settings Menu Button** — ปุ่มเมนูตั้งค่าแบบ PopupMenu
- วางที่มุมขวาบนของหน้า Display (opacity animation — จางๆ ตอนปกติ, ชัดเมื่อ hover)
- มี **Login Dialog** ก่อนเข้าเมนู (username: `dls`, password: `dls@1234`)
- Login dialog มี auto-close 60 วินาที
- เมนู:
  - **App Setting** → เปิดหน้าตั้งค่า
  - **Restart App** → ปิดแอป (เปิดใหม่เอง)
  - **Exit** → ออกจากแอป
  - **Version** → แสดงเวอร์ชัน (ใช้ `package_info_plus`)

### 2. `lib/widgets/settings/app_setting_page.dart`
- **หน้า App Setting** — ตั้งค่าแอปผ่าน UI
- รายการตั้งค่า:
  - **WebSocket URL** (TextField) — ค่าเริ่มต้น `ws://192.168.1.127:8000/ws`
  - **Gate Filter** (Dropdown) — ตัวเลือก `IN`, `OUT`, `ALL` — ค่าเริ่มต้น `IN`
  - **Logo URL/Path** (TextField) — ค่าเริ่มต้น `https://dvms.oss-ap-southeast-7.aliyuncs.com/logo/mahidol_logo2.png`
- ปุ่ม **Save** — บันทึกค่าลง SharedPreferences
- ปุ่ม **Reconnect WS** — disconnect แล้ว connect WebSocket ใหม่ด้วย URL ที่ตั้งไว้
- มี Logo preview แสดงตัวอย่างภาพ

---

## ไฟล์ที่แก้ไข

### 3. `lib/app_state.dart`
- เพิ่ม field **`apsGateFilter`** (String, default `"IN"`, persisted)
- เพิ่ม field **`apsLogoUrl`** (String, default `"https://dvms.oss-ap-southeast-7.aliyuncs.com/logo/mahidol_logo2.png"`, persisted)
- ทั้งสอง field มี getter/setter + auto-save ลง SharedPreferences

### 4. `lib/pages/mahidol_display_l_p_r/mahidol_display_l_p_r_widget.dart`
- ครอบ body ด้วย `Stack` เพื่อวาง `SettingsMenuButton` overlay ที่มุมขวาบน
- Logo header เปลี่ยนจาก hardcode `mahidol_logo2.png` → ใช้ค่าจาก `FFAppState().apsLogoUrl` แบบ dynamic
  - ถ้า path เริ่มด้วย `http://` หรือ `https://` → ใช้ `NetworkImage`
  - ถ้าเป็น asset path → ใช้ `AssetImage`
- **Layout เดิมไม่เปลี่ยน**

### 5. `lib/custom_code/actions/connect_w_s.dart`
- Uncomment block Gate OUT (เดิม comment ไว้)
- เพิ่ม **Gate Filter logic** ตาม `FFAppState().apsGateFilter`:
  - `IN` → แสดงเฉพาะข้อมูล Gate IN
  - `OUT` → แสดงเฉพาะข้อมูล Gate OUT
  - `ALL` → แสดงทั้ง IN และ OUT

### 6. `lib/custom_code/actions/index.dart`
- เพิ่ม export `stopWebSocket` เพื่อให้หน้า Settings เรียกใช้ reconnect ได้

### 7. `pubspec.yaml`
- เพิ่ม dependency **`package_info_plus: ^8.0.0`** สำหรับแสดง version ในเมนู

---

## วิธีใช้งาน

1. **Hover** มุมขวาบนของหน้า Display → จะเห็น icon Settings
2. **กด icon** → เลือกเมนู
3. **Login** → username: `dls`, password: `dls@1234`
4. **App Setting** → แก้ค่า WebSocket URL, Gate Filter, Logo URL/Path → กด **Save**
5. **Reconnect WS** → WebSocket เชื่อมต่อใหม่ด้วย URL ที่ตั้งไว้
6. **Restart App** → ปิดแอป (ต้องเปิดใหม่เอง)
7. **Exit** → ออกจากแอป
8. ปิด app เปิดใหม่ → ค่าทั้งหมดยังอยู่

---

## การเก็บข้อมูล

| Field | SharedPreferences Key | Default |
|-------|----------------------|---------|
| apsConnectWsUrl | `ff_apsConnectWsUrl` | `ws://192.168.1.127:8000/ws` |
| apsGateFilter | `ff_apsGateFilter` | `IN` |
| apsLogoUrl | `ff_apsLogoUrl` | `https://dvms.oss-ap-southeast-7.aliyuncs.com/logo/mahidol_logo2.png` |
