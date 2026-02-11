# 📋 Installation Quick Start

## 🎯 TL;DR (Too Long; Didn't Read)

**3 Simple Steps:**

### 1️⃣ Open Project
```
Open Android Studio
File → Open → Studio→ Select studentmanagementsystem folder
Wait for sync (1-2 minutes)
```

### 2️⃣ Build APK
```
Build → Build Bundle(s)/APK(s) → Build APK(s)
Wait for completion
```

### 3️⃣ Install & Run
```
Run → Run 'app'
Select device from list
Click OK
```

**Done! App is installed and running.** ✅

---

## 📱 Next: Configure Backend

### Find Your Computer's IP

**Windows:**
- Open Command Prompt
- Type: `ipconfig`
- Note the "IPv4 Address" (e.g., `192.168.1.100`)

**Mac/Linux:**
- Open Terminal
- Type: `ifconfig`
- Note the "inet" address

### Update API URL

File: `app/src/main/java/com/studentmanagementsystem/data/api/RetrofitClient.kt`

Change line:
```kotlin
private const val BASE_URL = "http://192.168.1.100:5000/api/"
```

To your IP (example):
```kotlin
private const val BASE_URL = "http://192.168.0.105:5000/api/"
```

### Start Backend Server

```bash
cd backend
pip install -r requirements.txt
python app.py
```

Should show: `Running on http://127.0.0.1:5000`

---

## ✅ Verification

Open the app and check:
- [ ] App opens without crashing
- [ ] Can see student list
- [ ] Search function works
- [ ] Can edit/delete students

---

## 🆘 Troubleshooting

| Issue | Fix |
|-------|-----|
| "Device not found" | Enable USB Debugging in Settings |
| "Installation failed" | Run `adb uninstall com.studentmanagementsystem` |
| "Can't connect to API" | Update API URL to your IP |
| "App crashes" | Start backend server with `python app.py` |
| "Build error" | Click File → Invalidate Caches → Restart |

---

## 📚 Full Documentation

- **Detailed Build Guide**: `ANDROID_BUILD_GUIDE.md`
- **Full Installation Guide**: `INSTALLATION_GUIDE.md`
- **Quick Reference**: `QUICK_REFERENCE.md`
- **App Details**: `ANDROID_README.md`

---

## 🚀 You're All Set!

Your Android Student Management System APK is ready to install and use!

**Questions?** Check the full guides above.
