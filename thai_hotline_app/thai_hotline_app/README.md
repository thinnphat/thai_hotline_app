# 🇹🇭 Thai Hotline App

แอปพลิเคชันรวมสายด่วนประเทศไทย พัฒนาด้วย Flutter

---

## 📱 คุณสมบัติของแอป

- รวมสายด่วนสำคัญของไทยในแอปเดียว
- กดปุ่มโทรออกได้เลยทันที
- แบ่งหมวดหมู่ชัดเจน 4 หมวด
- มีหน้า Splash Screen สวยงาม
- มีหน้าข้อมูลผู้พัฒนา (About)

---

## 📂 โครงสร้างไฟล์

```
thai_hotline_app/
├── assets/
│   ├── icon/          ← ใส่ไอคอนแอปที่นี่
│   └── images/        ← ใส่รูปภาพที่นี่
├── lib/
│   ├── main.dart              ← จุดเริ่มต้นของแอป
│   ├── splash_screen_ui.dart  ← หน้าโหลด (SplashScreenUI)
│   ├── home_ui.dart           ← หน้าหลัก (HomeUI)
│   ├── sub_a_home_ui.dart     ← สายด่วนการเดินทาง (SubAHomeUI)
│   ├── sub_b_home_ui.dart     ← อุบัติเหตุ/เหตุฉุกเฉิน (SubBHomeUI)
│   ├── sub_c_home_ui.dart     ← ธนาคาร (SubCHomeUI)
│   ├── sub_d_home_ui.dart     ← โทรคมนาคม/สาธารณูปโภค (SubDHomeUI)
│   └── about_ui.dart          ← เกี่ยวกับผู้พัฒนา (AboutUI)
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml  ← Permission โทรออก
├── pubspec.yaml               ← กำหนด package ที่ใช้
└── README.md                  ← ไฟล์นี้
```

---

## 🔢 หมวดหมู่สายด่วน

| หมวด | ตัวอย่าง |
|------|---------|
| 🚗 การเดินทาง | กรมทางหลวง 1146, รถไฟ 1690, BTS 1543 |
| 🏥 อุบัติเหตุ/เหตุฉุกเฉิน | ตำรวจ 191, ดับเพลิง 199, กู้ชีพ 1669 |
| 🏦 ธนาคาร | กสิกร 02-888-8888, SCB 02-777-7777 |
| 📱 อื่นๆ | AIS 1175, ไฟฟ้า 1130, ประปา 1125 |

---

## ⚙️ วิธีติดตั้งและรัน

### ขั้นตอนที่ 1: ติดตั้ง Flutter
ดาวน์โหลดจาก https://flutter.dev แล้วเพิ่ม `C:\flutter\bin` ใน PATH

### ขั้นตอนที่ 2: ติดตั้ง Android Studio
ดาวน์โหลดจาก https://developer.android.com/studio (ต้องการสำหรับ Android SDK)

### ขั้นตอนที่ 3: เปิดโปรเจกต์ใน VS Code
```bash
cd thai_hotline_app
code .
```

### ขั้นตอนที่ 4: ติดตั้ง Package
```bash
flutter pub get
```

### ขั้นตอนที่ 5: รันแอป
```bash
flutter run
```

> ถ้ายังไม่มี emulator ให้เปิด Android Studio → Device Manager → สร้าง Virtual Device

---

## 🛠️ เทคโนโลยีที่ใช้

- **Flutter** 3.x
- **Dart** 3.x
- **url_launcher** ^6.2.5 — สำหรับโทรออก

---

## ✏️ การปรับแต่ง

### แก้ข้อมูลผู้พัฒนา
เปิดไฟล์ `lib/about_ui.dart` แล้วแก้ข้อมูลในส่วนนี้:
```dart
_infoRow(Icons.badge, 'ชื่อ-นามสกุล', 'ชื่อของคุณ'),
_infoRow(Icons.numbers, 'รหัสนักศึกษา', 'รหัสของคุณ'),
```

### เพิ่มสายด่วน
เปิดไฟล์ที่ต้องการ เช่น `lib/sub_a_home_ui.dart` แล้วเพิ่มใน List:
```dart
{'name': 'ชื่อหน่วยงาน', 'number': '1234', 'icon': 'road'},
```

---

## 📸 หน้าจอของแอป

| Splash Screen | หน้าหลัก | สายด่วนฉุกเฉิน | เกี่ยวกับ |
|:---:|:---:|:---:|:---:|
| หน้าโหลดสีเหลือง | 4 tab หมวดหมู่ | การ์ดสีแดง | ข้อมูลผู้พัฒนา |

---

*พัฒนาเพื่อการศึกษา — Thai Hotline App v1.0.0*
