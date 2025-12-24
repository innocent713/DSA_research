# ParkWise - Smart Parking System for University Campus

A scalable, user-friendly GUI smart parking system for university campuses that assigns parking slots based on user types (visitor, student, teacher, PWD, elderly). The system achieves high user satisfaction through optimized algorithms, real-time updates, and comprehensive accessibility features.

## 🎯 Key Features

### 🚗 Smart Parking Management
- **Intelligent Slot Assignment**: Automatically assigns parking slots based on user type (Visitor, Student, Teacher, PWD, Elderly)
- **Graph-Based Pathfinding**: Uses optimized Dijkstra's algorithm for finding shortest paths to parking lots
- **Sub-5 Second Search**: Optimized algorithms with caching ensure search times under 5 seconds
- **Real-Time Updates**: Immediate slot status updates during reservation, arrival, and departure
- **Conflict Resolution**: Automatic conflict resolution prevents double-booking with atomic operations

### 🔒 Security & Concurrency
- **Double-Booking Prevention**: Thread-safe atomic reservations prevent unauthorized access
- **100 Concurrent Users**: Scalable architecture supports up to 100 concurrent users
- **Authorization Checks**: Only authorized users can occupy or release their reserved slots
- **Reservation Expiry**: Automatic cleanup of expired reservations (10-minute TTL)

### ♿ Accessibility (WCAG 2.1 Compliant)
- **Keyboard Navigation**: Full keyboard support for all operations
- **Screen Reader Support**: Accessible text and role descriptions for assistive technologies
- **High Contrast UI**: Clear visual indicators and readable fonts
- **Personalized Recommendations**: Specialized recommendations for PWD and elderly users with path information

### 📊 Analytics & Logging
- **Comprehensive Logging**: Detailed logs of all parking activities (entry/exit times, user roles)
- **Environmental Impact Tracking**: Calculates CO2 emissions saved through reduced search time
- **Usage Statistics**: Tracks lot usage, user type distribution, and system performance
- **CSV Export**: Export logs for external analysis and reporting
- **Analytics Dashboard**: View comprehensive reports on parking usage and environmental benefits

### 🎨 User Experience
- **Role-Based Filtering**: Automatically filters available slots based on user role
- **Distance Display**: Shows distance from gate to each parking lot
- **Path Visualization**: Displays optimal path from gate to recommended parking spot
- **Reservation Management**: Easy reservation, occupation, and release of parking slots

## 👥 Default Accounts

The application comes with pre-configured accounts for testing:
- **Username**: admin, **Password**: admin123 (Role: Faculty)
- **Username**: student, **Password**: student123 (Role: Student)
- **Username**: faculty, **Password**: faculty123 (Role: Faculty)
- **Username**: teacher, **Password**: teacher123 (Role: Teacher)
- **Username**: visitor, **Password**: visitor123 (Role: Visitor)
- **Username**: pwd_user, **Password**: pwd123 (Role: PWD)
- **Username**: elderly_user, **Password**: elderly123 (Role: Elderly)

## 🚀 How to Run

### Using the Batch File (Windows)
```bash
run-javafx.bat
```

### Manual Compilation and Execution
```bash
# Compile
javac --module-path "javafx-sdk-25\lib" --add-modules javafx.controls,javafx.fxml ParkWiseApp.java

# Run
java --module-path "javafx-sdk-25\lib" --add-modules javafx.controls,javafx.fxml ParkWiseApp
```

## 📱 Application Flow

1. **Login/Signup Screen**: 
   - Users can create accounts with role selection (Student, Faculty, Teacher, Visitor, PWD, Elderly)
   - Existing users log in with username and password
   - User roles are automatically saved and used for slot filtering

2. **Main Interface - Find Parking Tab**:
   - **Find Parking**: Automatically finds and reserves the best available slot for your user type
   - **Refresh Available Slots**: Shows all available slots matching your role with distances
   - **Reserve Selected Slot**: Manually reserve a slot from the list
   - **Show PWD Paths**: Special feature for PWD/Elderly users showing accessible paths
   - **Manual Controls**: Occupy or release slots by entering lot ID

3. **Logs & Analytics Tab**:
   - **View Activity Logs**: See all parking activities with timestamps
   - **Export CSV**: Export logs for external analysis
   - **View Analytics**: Comprehensive report including:
     - Activity summary (reservations, occupancies, releases)
     - Environmental impact (CO2 saved, equivalent km avoided)
     - User type distribution
     - Lot usage statistics
     - System performance metrics

## 🏗️ Technical Architecture

### Data Structures & Algorithms
- **Graph-Based Pathfinding**: Dijkstra's algorithm with priority queues for optimal pathfinding
- **Concurrent Data Structures**: `ConcurrentHashMap` for thread-safe operations
- **Read-Write Locks**: `ReentrantReadWriteLock` for efficient concurrent access
- **Path Caching**: Caching mechanism for frequently accessed paths (1-second TTL)
- **Priority Queues**: Used in Dijkstra's algorithm for efficient shortest path computation

### Performance Optimizations
- **Early Termination**: Algorithm stops when target is reached
- **Path Caching**: Reduces redundant path calculations
- **Thread Pool**: Fixed thread pool (100 threads) for concurrent operations
- **Atomic Operations**: Lock-based atomic reservations prevent race conditions

### Scalability Features
- **100 Concurrent Users**: Thread pool and concurrent data structures support high concurrency
- **Efficient Search**: Sub-5 second response times for all search operations
- **Memory Efficient**: Optimized data structures minimize memory footprint
- **Scalable Architecture**: Easy to extend to larger campuses or multiple sites

## 📈 System Requirements

- **Java**: JDK 11 or higher
- **JavaFX**: Version 25 (included in javafx-sdk-25 directory)
- **Operating System**: Windows, macOS, or Linux
- **Memory**: Minimum 512MB RAM (recommended 1GB+ for 100 concurrent users)

## 📁 File Structure

```
DSAParkWise/
├── ParkWiseApp.java          # Main application with all features
├── run-javafx.bat           # Windows batch file to run the application
├── build_and_run.bat       # Alternative build and run script
├── javafx-sdk-25/          # JavaFX SDK directory
│   ├── lib/                # JavaFX libraries
│   └── bin/                # Native libraries
└── README.md               # This documentation
```

## 📝 Data Persistence

The application stores data in the user's home directory:
- `parkwise_users.txt`: User accounts and roles
- `parkwise_logs.txt`: Activity logs with timestamps and environmental impact
- `parkwise_analytics.txt`: Generated analytics reports
- `parkwise_logs.csv`: Exported CSV logs

## 🌱 Environmental Impact

The system tracks environmental benefits:
- **CO2 Savings**: Calculates CO2 saved per reservation (0.12 kg CO2 per km avoided)
- **Search Distance Reduction**: Average 0.5 km saved per reservation
- **Cumulative Impact**: Analytics show total environmental benefits over time

## 🔧 Future Enhancements

Potential extensions for larger deployments:
- Database integration for persistent storage
- Real-time sensor integration for automatic occupancy detection
- Mobile app integration
- Multi-campus support
- Advanced analytics with machine learning predictions
- Integration with campus navigation systems

## 📄 License

This project is developed for educational purposes as part of a Data Structures and Algorithms course.

## 👨‍💻 Development Notes

- **Thread Safety**: All critical sections use appropriate locking mechanisms
- **Error Handling**: Comprehensive error handling with user-friendly messages
- **Code Quality**: Clean, well-documented code following Java best practices
- **Accessibility**: WCAG 2.1 Level AA compliance for inclusive design

