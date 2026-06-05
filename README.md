# Robot Framework - SauceDemo Login Tests

Automation test สำหรับเว็บ [SauceDemo](https://www.saucedemo.com/)
เขียนด้วย Robot Framework + SeleniumLibrary

## โครงสร้างโปรเจค

robot_test/
├── config/env/ # Environment config และ credentials
├── resources/ # Keywords, Variables, Locators
└── tests/ # Test cases

## การติดตั้ง

### 1. ติดตั้ง dependencies

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
```

### 2. ติดตั้ง ChromeDriver

```bash
pip install webdriver-manager
```

### 3. ตั้งค่า Credentials

ไฟล์ credentials ไม่ได้อยู่ใน Git ต้องสร้างเองก่อนรัน

```bash
# คัดลอก template
cp config/env/uat.credentials.yaml.example config/env/uat.credentials.yaml

# แก้ไขใส่ข้อมูลจริง
# config/env/uat.credentials.yaml
```

## คำสั่งรัน

robot -d results tests/login_tests.robot

## Test Cases

| Test Case                                 | จุดประสงค์                         |
| ----------------------------------------- | ---------------------------------- |
| TC001 - Login Success                     | Login สำเร็จและ logout ได้         |
| TC002 - Login Failed - Password Incorrect | password ผิดต้องแสดง error         |
| TC003 - Login Failed - Username Not Found | username ไม่มีในระบบต้องแสดง error |
| TC004 - Login Failed - Locked Out User    | user ถูกล็อคต้องแสดง error         |
| TC005 - Login Failed - Empty Credentials  | ไม่กรอกข้อมูลต้องแสดง error        |

## หมายเหตุ

- ไฟล์ `*.credentials.yaml` ถูก ignore ไม่ขึ้น Git เพราะมี username/password
- ดู template ได้ที่ `config/env/uat.credentials.yaml.example`
