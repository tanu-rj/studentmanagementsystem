# Android Student Management System - Quick Reference

## 🎬 Getting Started in 3 Steps

### Step 1️⃣: Configure Backend URL
```
File: app/src/main/java/.../data/api/RetrofitClient.kt

Change THIS:
private const val BASE_URL = "http://192.168.1.100:5000/api/"

To YOUR IP:
private const val BASE_URL = "http://YOUR_COMPUTER_IP:5000/api/"
```

**Find your IP:**
- Windows: `ipconfig` in Command Prompt
- Mac/Linux: `ifconfig` in Terminal

### Step 2️⃣: Start Backend Server
```bash
cd backend
pip install -r requirements.txt
python app.py
# Should show: Running on http://127.0.0.1:5000
```

### Step 3️⃣: Build & Run
```
File → Open → Select project folder
Build → Build APK
Run → Run 'app'
```

---

## 📱 App Navigation

```
┌─────────────────────────────────┐
│ Student Management System       │
├─────────────────────────────────┤
│                                 │
│ [RecyclerView of Students]      │
│ ┌─────────────┐                 │
│ │ John Doe    │ [Edit] [Delete] │
│ │ STU001      │                 │
│ │ john@ex.com │                 │
│ └─────────────┘                 │
│                                 │
├─────────────────────────────────┤
│ [Students] [Add] [Dashboard]    │
└─────────────────────────────────┘
```

---

## 🎯 Key Functions

### View Students
1. Open app
2. Go to "Students" tab
3. See all student records
4. Pull down to refresh

### Search Students
1. Tap search box
2. Type name/email/roll number
3. Click "Search"
4. Click "Clear" to reset

### Edit Student
1. Find student in list
2. Click "Edit" button
3. Modify fields
4. Click "Update" (coming soon)

### Delete Student
1. Find student in list
2. Click "Delete" button
3. Confirm deletion
4. Student removed

### Add Student (Coming Soon)
1. Go to "Add Student" tab
2. Fill form with details
3. Click "Add"
4. New student created

### View Dashboard (Coming Soon)
1. Go to "Dashboard" tab
2. See statistics:
   - Total students
   - Active/Inactive count
   - Average CGPA
   - Students by major

---

## 🔧 Troubleshooting Quick Fixes

### App won't open
**Solution:**
```
Settings → Apps → Student Management → Force Stop
Then reopen app
```

### Can't see students / Says "Network error"
**Solution:**
1. Check backend server is running: `python app.py` in backend folder
2. Fix API URL in RetrofitClient.kt to match your computer IP
3. Ensure phone/emulator is on same network

### Build fails with "SDK not found"
**Solution:**
```
File → Project Structure
Select Android SDK Location
Click "Apply" → "OK"
```

### APK won't install
**Solution:**
```bash
adb uninstall com.studentmanagementsystem
adb install app-debug.apk
```

---

## 📊 API Endpoints Cheat Sheet

| Operation | Method | Endpoint |
|-----------|--------|----------|
| List all | GET | `/students` |
| Get one | GET | `/students/{id}` |
| Create | POST | `/students` |
| Update | PUT | `/students/{id}` |
| Delete | DELETE | `/students/{id}` |
| Stats | GET | `/statistics` |

---

## 📦 Project Files Important Locations

| What | Where |
|-----|-------|
| Main Activity | `ui/MainActivity.kt` |
| Student Model | `data/models/Student.kt` |
| API Client | `data/api/RetrofitClient.kt` |
| Database | `data/AppDatabase.kt` |
| UI Layouts | `res/layout/` |
| Colors | `res/values/colors.xml` |
| Strings | `res/values/strings.xml` |

---

## 🛠️ Build Commands Cheat Sheet

```bash
# Navigate to project
cd C:\Users\Tanu Raj\Documents\GitHub\studentmanagementsystem

# Build debug APK
./gradlew assembleDebug

# Clean build
./gradlew clean build

# Run on device/emulator
./gradlew installDebug

# Build release APK
./gradlew assembleRelease

# View dependencies
./gradlew dependencies
```

---

## 💾 Database Schema Quick Reference

```
TABLE: students

├── id (INTEGER, PRIMARY KEY)
├── roll_number (STRING, UNIQUE)
├── first_name (STRING)
├── last_name (STRING)
├── email (STRING, UNIQUE)
├── phone (STRING)
├── date_of_birth (STRING)
├── gender (STRING)
├── address (STRING)
├── city (STRING)
├── state (STRING)
├── pincode (STRING)
├── major (STRING)
├── cgpa (FLOAT)
├── enrollment_date (STRING)
└── is_active (BOOLEAN)
```

---

## 🎨 UI Components Used

- **Activities**: MainActivity (main container)
- **Fragments**: StudentListFragment (tabs)
- **Layouts**: LinearLayout, CardView, RecyclerView
- **Components**: EditText, Button, TextView, RecyclerView
- **Navigation**: BottomNavigationView
- **Dialogs**: AlertDialog (for delete confirmation)

---

## 📱 Android Requirements

| Requirement | Value |
|------------|-------|
| Min API Level | 24 (Android 7.0) |
| Target API | 34 (Android 14) |
| Compile SDK | 34 |
| Gradle | 8.0+ |
| Java | 11+ |
| Kotlin | 1.9.10+ |

---

## 🔗 Important URLs

| Resource | URL |
|----------|-----|
| Android Docs | https://developer.android.com |
| Kotlin Docs | https://kotlinlang.org/docs |
| Android Studio | https://developer.android.com/studio |
| Room Database | https://developer.android.com/training/data-storage/room |
| Retrofit | https://square.github.io/retrofit |

---

## 📝 Entity Data Class Reference

```kotlin
// Student Model
data class Student(
    val id: Int,
    val rollNumber: String,      // Unique identifier
    val firstName: String,
    val lastName: String,
    val email: String,           // Unique contact
    val phone: String?,
    val dateOfBirth: String?,
    val gender: String?,
    val address: String?,
    val city: String?,
    val state: String?,
    val pincode: String?,
    val major: String?,          // Field of study
    val cgpa: Float,             // Grade average
    val enrollmentDate: String?,
    val isActive: Boolean        // Active/Inactive status
)
```

---

## ⚡ Performance Tips

1. **Close unused tabs** - Saves memory
2. **Clear cache** - Settings → Apps → Storage → Clear Cache
3. **Use WiFi** - Faster API calls than mobile data
4. **Keep backend nearby** - Same network for best performance
5. **Update regularly** - Latest Android updates improve performance

---

## 🎯 Common Tasks

### Task: Change App Colors
**File**: `res/values/colors.xml`
```xml
<color name="primary">#667eea</color>          <!-- Change primary color -->
<color name="secondary">#f39c12</color>        <!-- Change secondary -->
```

### Task: Change App Name
**File**: `res/values/strings.xml`
```xml
<string name="app_name">My App Name</string>
```

### Task: Change API Timeout
**File**: `data/api/RetrofitClient.kt`
```kotlin
.connectTimeout(30, TimeUnit.SECONDS)     // Change 30
.readTimeout(30, TimeUnit.SECONDS)        // Change 30
```

---

## ✅ Pre-Deployment Checklist

- [ ] Backend server running on correct port (5000)
- [ ] API base URL updated with correct IP
- [ ] Internet permissions in AndroidManifest.xml
- [ ] All dependencies in build.gradle up to date
- [ ] App tested on emulator/device
- [ ] No errors in Logcat
- [ ] Database initialized properly
- [ ] UI responsive on different screen sizes
- [ ] Search functionality working
- [ ] Edit/Delete operations working

---

## 🚀 You're Ready!

Your Android Student Management System is now ready to:
- ✅ Build APK
- ✅ Run on device/emulator
- ✅ Manage student records
- ✅ Sync with backend
- ✅ Cache data locally
- ✅ Handle offline scenarios

**Happy coding! 🎉**

---

**Quick Links:**
- 📖 Full Build Guide: `ANDROID_BUILD_GUIDE.md`
- 📱 App Details: `ANDROID_README.md`
- 🔄 Backend Setup: `backend/README.md` (if restored)
