# 📱 How to Install Student Management System APK

Complete step-by-step installation guide for Android devices.

---

## ⚡ Installation Methods (Choose One)

### Method 1: Android Studio (Easiest - Recommended)
### Method 2: ADB Command Line
### Method 3: Physical APK File Transfer
### Method 4: Emulator Installation

---

## 🔧 METHOD 1: Using Android Studio (Recommended)

### Prerequisites
- Android Studio installed
- USB cable (for physical device) or emulator running
- Developer mode enabled on phone (if using physical device)

### Step-by-Step

#### A. Enable Developer Mode (Physical Device Only)

1. Open **Settings** on your phone
2. Go to **About Phone**
3. Find **Build Number** (look for it)
4. **Tap "Build Number" 7 times** rapidly
5. You'll see: "You are now a developer!"
6. Go back to Settings
7. Find **Developer Options**
8. Turn **ON: USB Debugging**
9. Connect phone to computer via USB

#### B. Build and Install in Android Studio

1. **Open Android Studio**
   - File → Open → Select project folder
   - Wait for Gradle sync

2. **Select Device**
   - Click **Device Manager** (right sidebar)
   - Start an emulator OR connect physical device
   - You should see device listed

3. **Build APK**
   ```
   Build → Build Bundle(s)/APK(s) → Build APK(s)
   ```
   - Wait for build to complete
   - See notification: "APK Built Successfully"

4. **Run on Device**
   ```
   Run → Run 'app'
   ```
   - Select device from list
   - Click OK
   - App will install and launch automatically

5. **Done!** 🎉
   - App opens on your device
   - See splash screen → Student Management System

---

## 🖥️ METHOD 2: Using ADB Command Line

### Prerequisites
- Android Studio or standalone Android SDK
- ADB installed and in PATH
- Device connected via USB with USB Debugging ON

### Installation Steps

#### A. Find ADB Location

**Windows:**
```
C:\Users\YourUsername\AppData\Local\Android\Sdk\platform-tools\adb.exe
```

**Mac:**
```
~/Library/Android/sdk/platform-tools/adb
```

**Linux:**
```
~/Android/Sdk/platform-tools/adb
```

#### B. Navigate to APK Location

**Windows Command Prompt:**
```bash
cd C:\Users\Tanu Raj\Documents\GitHub\studentmanagementsystem\app\build\outputs\apk\debug
```

**Mac/Linux Terminal:**
```bash
cd ~/Documents/GitHub/studentmanagementsystem/app/build/outputs/apk/debug
```

#### C. Install APK

```bash
adb install app-debug.apk
```

**Output should show:**
```
Success
```

#### D. Launch App

```bash
adb shell am start -n com.studentmanagementsystem/.ui.MainActivity
```

---

## 📁 METHOD 3: Direct File Transfer (APK File)

### Step-by-Step

#### 1. Generate APK File

**In Android Studio:**
```
Build → Build Bundle(s)/APK(s) → Build APK(s)
```

APK Location:
```
app/build/outputs/apk/debug/app-debug.apk
```

#### 2. Transfer APK to Phone

**Option A: USB Transfer**
- Connect phone to PC via USB
- Select: **Transfer files** mode
- Open device storage
- Create folder: `/Download/` (if not exists)
- Copy `app-debug.apk` to `/Download/`

**Option B: Email/Cloud**
- Email APK to yourself
- Download on phone
- File will be in Downloads folder

**Option C: Bluetooth**
- Send via Bluetooth to phone
- Receive file on phone

#### 3. Install APK

1. Open **File Manager** on phone
2. Navigate to **Downloads** folder
3. Find **app-debug.apk**
4. **Tap** to install
5. Phone shows: **"Allow installation from this source?"**
6. Tap **"Install"**
7. Wait for installation to complete
8. Tap **"Done"** or **"Open"**

---

## 🎮 METHOD 4: Emulator Installation

### Prerequisites
- Android Studio with emulator configured
- 2+ GB RAM available
- 2+ GB disk space

### Step-by-Step

#### A. Create or Start Emulator

1. Open Android Studio
2. Click **Device Manager** (right sidebar)
3. **Create Virtual Device** (if needed)
   - Select device profile (e.g., Pixel 6)
   - Select Android version (API 31+)
   - Finish
4. Click **Play** to start emulator
5. Wait 2-3 minutes for emulator to boot

#### B. Build and Run

1. **Build APK**
   ```
   Build → Build Bundle(s)/APK(s) → Build APK(s)
   ```

2. **Run on Emulator**
   ```
   Run → Run 'app'
   ```
   - Select emulator from device list
   - Click OK

3. App launches in emulator automatically

---

## ✅ Verification Steps

### Confirm Installation

1. **Search for app:**
   - Open phone Settings
   - Apps or Application Manager
   - Search: "Student Management"
   - Should be listed

2. **Open app:**
   - Long press home button
   - Or swipe up to see all apps
   - Find "Student Management System"
   - Tap to open

3. **Check functionality:**
   - App opens without crashing
   - See list of students (if backend running)
   - Try search function
   - Try edit/delete buttons

---

## 🆘 Troubleshooting

### Problem: "Installation failed"

**Solution 1: Uninstall existing version**
```bash
adb uninstall com.studentmanagementsystem
```

**Solution 2: Clear app data**
```
Settings → Apps → Student Management → Storage → Clear Data
```

**Solution 3: Rebuild APK**
```
Build → Clean Project
Build → Rebuild Project
Build → Build APK
```

### Problem: Device not recognized

**Check:**
- USB cable is working
- USB Debugging is ON in Settings
- Install USB drivers (for Windows)

**Fix:**
```bash
adb devices
```

Should show your device. If not:
- Unplug USB
- Plug back in
- Accept "Allow USB Debugging" prompt on phone

### Problem: "App keeps crashing"

**Check Logcat:**
- View → Tool Windows → Logcat
- Look for red ERROR messages
- Common issues:
  - Backend server not running
  - Wrong API base URL
  - Android version incompatible

**Fix:**
- Start backend: `python app.py`
- Update API URL in code
- Update Android SDK

### Problem: "Can't download dependencies"

**Fix:**
```bash
# Navigate to project
cd C:\Users\Tanu Raj\Documents\GitHub\studentmanagementsystem

# Clear gradle cache
./gradlew clean

# Rebuild
./gradlew build
```

### Problem: Storage Space Error

**Solution:**
- Free up 500+ MB on device
- Uninstall unused apps
- Clear app cache: Settings → Apps → Storage → Clear Cache

---

## 📊 Installation Methods Comparison

| Method | Easiest | Fastest | Requirements |
|--------|---------|---------|--------------|
| Android Studio | ✅ | ⭐⭐⭐ | Android Studio |
| ADB Command | ⭐⭐ | ⭐⭐ | ADB + Terminal |
| File Transfer | ⭐⭐⭐ | ⭐⭐ | USB/Email/Cloud |
| Emulator | ⭐⭐ | ⭐ | Android Studio |

**Recommendation:** Use Android Studio for first time, then use ADB or File Transfer later.

---

## 🎯 Post-Installation Setup

### Step 1: Configure Backend Server

Before using the app:

1. **Find your computer's IP address**

**Windows:**
```
Open Command Prompt (cmd)
Type: ipconfig
Look for "IPv4 Address" (e.g., 192.168.1.100)
```

**Mac/Linux:**
```
Open Terminal
Type: ifconfig
Look for "inet" address
```

2. **Update API URL in code**

If backend is NOT running on localhost:

Go to: `app/src/main/java/com/studentmanagementsystem/data/api/RetrofitClient.kt`

```kotlin
// Change this:
private const val BASE_URL = "http://192.168.1.100:5000/api/"

// To your IP:
private const val BASE_URL = "http://YOUR_IP:5000/api/"
```

3. **Rebuild and reinstall APK**

### Step 2: Start Backend Server

```bash
# Navigate to backend
cd backend

# Install dependencies
pip install -r requirements.txt

# Start server
python app.py

# Should show:
# Running on http://127.0.0.1:5000
```

### Step 3: Use the App

1. **Open Student Management app**
2. **Go to Students tab**
3. **Should see list of students (if backend has data)**
4. **Try search, edit, delete features**

---

## 🔄 Update/Reinstall Process

### If You Made Code Changes

1. **Make code changes**
2. **Rebuild APK**
   ```
   Build → Rebuild Project
   Build → Build APK
   ```
3. **Uninstall old version**
   ```bash
   adb uninstall com.studentmanagementsystem
   ```
4. **Install new APK**
   ```bash
   adb install app-debug.apk
   ```

### Quick Update (Android Studio)

```
Run → Run 'app'
```

Android Studio automatically:
- Rebuilds APK
- Uninstalls old version
- Installs new version
- Launches app

---

## 📦 APK Details

| Detail | Value |
|--------|-------|
| Package Name | com.studentmanagementsystem |
| Min SDK | 24 (Android 7.0) |
| Target SDK | 34 (Android 14) |
| Size | ~10-15 MB |
| Location | `app/build/outputs/apk/debug/app-debug.apk` |

---

## 🎓 First Time Setup Checklist

- [ ] Android Studio or ADB installed
- [ ] Device connected or emulator running
- [ ] APK built successfully
- [ ] Installation method chosen
- [ ] APK installed on device
- [ ] Backend server running
- [ ] API URL configured correctly
- [ ] App opens without crashing
- [ ] Can see student list
- [ ] Search function works
- [ ] Edit/Delete buttons visible

---

## 🚀 You're Ready!

Once installed:
1. ✅ App is on your device
2. ✅ Ready to manage students
3. ✅ Can sync with backend
4. ✅ Can search and filter
5. ✅ Ready for production use

---

## 💡 Pro Tips

**Tip 1: Keep APK file**
- Save `app-debug.apk` to install easily later
- Share APK with others (email, USB, etc.)

**Tip 2: Use emulator for testing**
- Faster than building for physical device
- Better for development
- No need to enable USB Debugging

**Tip 3: Check Logcat for errors**
- View → Tool Windows → Logcat
- Helps debug issues quickly
- Shows all app messages

**Tip 4: Use ADB for quick reinstalls**
- Faster than Android Studio
- Good for testing changes
- One command installation

**Tip 5: Debug on device**
- Real world testing
- Check network connectivity
- Test with actual backend

---

## 📞 Support

**Still having issues?**

1. Check **Logcat** for error messages
2. Verify **backend server is running**
3. Check **API URL configuration**
4. Ensure **USB Debugging is ON**
5. Try **clearing app cache and data**
6. **Reinstall the app**

---

## ✨ Summary

**Installation takes 2-3 minutes:**
1. Build APK (1 min)
2. Install on device (1 min)
3. Configure and launch (1 min)

**Choose your method above and follow steps!**

**Happy installing! 🎉📱**

---

## 🔗 Quick Links

- **Android Studio Download**: https://developer.android.com/studio
- **Java JDK Download**: https://www.oracle.com/java/technologies/javase-downloads.html
- **ADB Setup Guide**: https://developer.android.com/studio/command-line/adb
- **Android Docs**: https://developer.android.com/docs

---

**Next Step:** After installation, check `QUICK_REFERENCE.md` for how to use the app!
