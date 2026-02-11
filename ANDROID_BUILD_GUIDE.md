# 🎓 Student Management System - Android APK

A complete Android application for managing student records with local database and REST API integration.

## 📋 Project Structure

```
studentmanagementsystem/
├── app/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/studentmanagementsystem/
│   │       │   ├── StudentManagementApp.kt          (App entry point)
│   │       │   ├── data/
│   │       │   │   ├── models/
│   │       │   │   │   └── Student.kt              (Data model)
│   │       │   │   ├── api/
│   │       │   │   │   ├── StudentService.kt       (Retrofit API interface)
│   │       │   │   │   └── RetrofitClient.kt       (API client)
│   │       │   │   ├── db/
│   │       │   │   │   └── StudentDao.kt           (Room DAO)
│   │       │   │   ├── repository/
│   │       │   │   │   └── StudentRepository.kt    (Data repository)
│   │       │   │   └── AppDatabase.kt              (Room database)
│   │       │   └── ui/
│   │       │       ├── MainActivity.kt             (Main activity)
│   │       │       ├── adapter/
│   │       │       │   └── StudentAdapter.kt       (RecyclerView adapter)
│   │       │       ├── fragments/
│   │       │       │   └── StudentListFragment.kt  (Student list UI)
│   │       │       └── viewmodel/
│   │       │           └── StudentViewModel.kt     (ViewModel for UI logic)
│   │       ├── res/
│   │       │   ├── layout/
│   │       │   │   ├── activity_main.xml
│   │       │   │   ├── fragment_student_list.xml
│   │       │   │   └── item_student.xml
│   │       │   ├── values/
│   │       │   │   ├── colors.xml
│   │       │   │   ├── strings.xml
│   │       │   │   └── styles.xml
│   │       │   ├── menu/
│   │       │   │   └── bottom_nav_menu.xml
│   │       │   └── drawable/
│   │       └── AndroidManifest.xml
│   └── build.gradle
├── gradle/
│   └── wrapper/
├── build.gradle
├── settings.gradle
├── gradlew
├── gradlew.bat
└── README.md
```

## 🛠️ Prerequisites

### Required Software
1. **Android Studio** (Arctic Fox 2020.3.1 or later)
   - Download: https://developer.android.com/studio
   
2. **Java Development Kit (JDK) 11+**
   - Usually comes with Android Studio
   - Verify: `java -version`

3. **Android SDK**
   - API Level 24+ (Android 7.0 Nougat)
   - Installed automatically with Android Studio

4. **Gradle 8.0+**
   - Bundled with the project

## ⚙️ Setup Instructions

### Step 1: Clone/Open Project in Android Studio

1. Open Android Studio
2. Click **"Open"** or **"File → Open"**
3. Navigate to: `C:\Users\Tanu Raj\Documents\GitHub\studentmanagementsystem`
4. Click **Open**

Android Studio will automatically:
- Download Gradle
- Install required SDK components
- Build the project

### Step 2: Configure API Base URL

Edit `app/src/main/java/com/studentmanagementsystem/data/api/RetrofitClient.kt`:

```kotlin
private const val BASE_URL = "http://192.168.1.100:5000/api/"
```

Replace `192.168.1.100` with your computer's IP address (where the backend runs).

**To find your IP:**
- **Windows**: Open Command Prompt and type `ipconfig`
- **Mac/Linux**: Open Terminal and type `ifconfig`

### Step 3: Sync Project

1. Click **File → Sync Now**
2. Wait for Gradle to finish syncing
3. Check the build console for any errors

## 🔨 Building the APK

### Option 1: Build via Android Studio (Recommended)

1. Go to **Build → Build Bundle(s)/APK(s) → Build APK(s)**
2. Android Studio will compile the project
3. Once complete, you'll see a notification with "Locate" button
4. Click "Locate" to open the folder containing the APK

The APK will be at:
```
app/build/outputs/apk/debug/app-debug.apk
```

### Option 2: Build via Command Line (Gradle)

Open Command Prompt and navigate to the project root:

```bash
cd C:\Users\Tanu Raj\Documents\GitHub\studentmanagementsystem
```

Then run:

```bash
# For debug APK
gradlew build

# Or directly build APK
gradlew assembleDebug
```

The APK will be created at:
```
app/build/outputs/apk/debug/app-debug.apk
```

### Option 3: Build Release APK

For production release:

```bash
gradlew assembleRelease
```

**Note**: Release builds require signing configuration (see documentation).

## 📱 Installation on Device/Emulator

### Using Android Emulator

1. Click **Device Manager** in Android Studio right sidebar
2. Click **Create Device** and select a device profile
3. Click **Play** to start the emulator
4. Once emulator is running, click **Run → Run 'app'**
5. Select the running emulator
6. Click **OK** to install and run

### Using Physical Device

1. **Enable Developer Mode on Android Phone**
   - Settings → About Phone
   - Tap "Build Number" 7 times
   - Back to Settings → Developer Options
   - Enable "USB Debugging"

2. **Connect via USB**
   - Connect phone to computer via USB
   - Allow USB Debugging on phone

3. **Install APK**
   - Click **Run → Run 'app'** in Android Studio
   - Select your device
   - Click **OK**

**Or manually install APK:**
```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

## 🎯 Using the Application

### Main Features

#### 1. **Students Tab**
   - View all student records in a list
   - Display: Name, Roll Number, Email, Major, CGPA, Status
   - Swipe down to refresh the list
   - Search for students by any field

#### 2. **Search Functionality**
   - Type in search box to filter students
   - Click "Search" to apply filter
   - Click "Clear" to reset and show all students
   - Real-time searching in local database

#### 3. **Student Actions**
   - **Edit**: Click edit button to modify student details
   - **Delete**: Click delete button (with confirmation dialog)
   - Confirm deletion to remove from database

#### 4. **Add Student Tab** (To be implemented)
   - Fill in student form with required fields:
     - Roll Number (unique)
     - First Name
     - Last Name
     - Email (unique)
   - Optional fields: Phone, DOB, Gender, Major, CGPA, etc.
   - Click "Add" to save student

#### 5. **Dashboard Tab** (To be implemented)
   - View statistics:
     - Total number of students
     - Active vs Inactive count
     - Average CGPA
     - Students by major (chart)

## 🔄 API Integration

The app connects to a REST API backend. Ensure your backend server is running:

```bash
# Backend setup (Python Flask)
cd backend
pip install -r requirements.txt
python app.py
# Server runs at: http://localhost:5000
```

### Available API Endpoints

- `GET /api/students` - Fetch all students
- `GET /api/students/<id>` - Get specific student
- `POST /api/students` - Create new student
- `PUT /api/students/<id>` - Update student
- `DELETE /api/students/<id>` - Delete student
- `GET /api/statistics` - Get dashboard stats

## 💾 Local Database

The app uses Room (SQLite) for local caching:
- Automatically caches API responses
- Works offline with cached data
- Syncs with server when online

Database location on device:
```
/data/data/com.studentmanagementsystem/databases/student_management.db
```

## 🐛 Troubleshooting

### Build Errors

**Error: "SDK location not found"**
- Solutions:
  1. Click **File → Project Structure**
  2. Set Android SDK Location
  3. Click **Apply → OK**

**Error: "Gradle build failed"**
- Solutions:
  1. Click **File → Invalidate Caches**
  2. Click **Invalidate and Restart**
  3. Wait for re-indexing
  4. Click **Build → Rebuild Project**

**Error: "Dependency resolution failed"**
- Solutions:
  1. Check internet connection
  2. Delete `.gradle` and `build` folders
  3. Click **Build → Sync Now**

### Runtime Errors

**App crashes on startup**
- Check Logcat (View → Tool Windows → Logcat)
- Look for red error messages
- Common issues:
  - Backend API not running
  - Wrong API base URL
  - Android version compatibility

**Can't connect to API**
- Verify backend server is running
- Check API base URL in RetrofitClient.kt
- Ensure device/emulator is on same network
- Use correct IP address (not localhost)

**Database errors**
- Clear app data: Settings → Apps → Student Management → Storage → Clear Data
- Reinstall the app

## 📊 Project Statistics

- **Language**: Kotlin + XML
- **Minimum SDK**: Android 7.0 (API 24)
- **Target SDK**: Android 14 (API 34)
- **Architecture**: MVVM with Repository Pattern
- **Database**: Room (SQLite)
- **Networking**: Retrofit + OkHttp
- **Async**: Kotlin Coroutines
- **UI Framework**: AndroidX + Material Design 3

## 🚀 Key Technologies

| Component | Technology |
|-----------|-----------|
| Language | Kotlin |
| Database | Room + SQLite |
| API Client | Retrofit + OkHttp |
| Async | Coroutines |
| UI Framework | AndroidX |
| Design | Material Design 3 |
| Architecture | MVVM |
| Build System | Gradle |

## 📝 Configuration Files

### AndroidManifest.xml
- App permissions: INTERNET, ACCESS_NETWORK_STATE
- Main activity declaration
- App theme and icons

### build.gradle (app)
- Dependencies for UI, Database, Networking
- SDK versions (min: 24, target: 34)
- Kotlin configuration

### colors.xml
- Primary color: #667eea (Purple)
- Secondary color: #f39c12 (Orange)
- Status colors: Success, Danger, Warning

## 🎨 UI/UX Design

- **Color Scheme**: Material Design with custom palette
- **Navigation**: Bottom Navigation with 3 tabs
- **Layout**: Responsive design for various screen sizes
- **Components**: Cards, RecyclerView, Dialogs, Forms
- **Icons**: Material Design Icons

## 📚 Additional Resources

- [Android Documentation](https://developer.android.com/docs)
- [Kotlin Documentation](https://kotlinlang.org/docs/home.html)
- [Room Database Guide](https://developer.android.com/training/data-storage/room)
- [Retrofit Documentation](https://square.github.io/retrofit/)
- [Coroutines Guide](https://kotlinlang.org/docs/coroutines-overview.html)

## 🔒 Security Considerations

Current implementation:
- API calls over HTTP (development only)
- No authentication/authorization
- No data encryption

For production:
- Use HTTPS for API calls
- Implement user authentication
- Add proper error handling
- Encrypt sensitive data
- Implement ProGuard/R8 optimization

## 📦 APK File Details

- **Size**: ~10-15 MB (depending on SDK)
- **Format**: APK (Android Package)
- **Architecture**: ARM64, ARMv7, x86, x86_64
- **Installation**: Via ADB or direct transfer

## ✅ Features Implemented

- ✅ Kotlin + MVVM Architecture
- ✅ Room Database with DAO
- ✅ Retrofit API Integration
- ✅ Student List with RecyclerView
- ✅ Search Functionality
- ✅ Edit/Delete Operations
- ✅ Error Handling
- ✅ Material Design UI
- ✅ Coroutines for async operations
- ✅ Bottom Navigation

## ⭐ Features To Implement

- ⭐ Add Student Form Fragment
- ⭐ Edit Student Dialog
- ⭐ Dashboard with Statistics
- ⭐ Charts for statistics
- ⭐ Offline support improvements
- ⭐ User authentication
- ⭐ Data sync service
- ⭐ Settings screen
- ⭐ Unit tests
- ⭐ Instrumented tests

## 📞 Support

For issues or questions:
1. Check the Logcat for error messages
2. Verify backend server is running
3. Check API base URL configuration
4. Review Android Studio console
5. Check device compatibility

---

**Happy building! 🚀**

For the Flask backend setup, see the backend README in the project root.
