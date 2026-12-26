# College Event Management System
Java Swing + JDBC + MySQL micro-project

## 1. Requirements
| Software | Version |
|---|---|
| JDK | 8 or newer (17 recommended) |
| MySQL Server | 8.0.16 or newer |
| MySQL Connector/J | 8.x or 9.x (`.jar` file) |
| IDE | Eclipse or IntelliJ IDEA |

Connector/J download: https://dev.mysql.com/downloads/connector/j/ (choose **Platform Independent**, unzip, keep the `.jar`).

## 2. Set up MySQL
1. Install MySQL Server and MySQL Workbench. Remember the `root` password you choose.
2. Make sure the MySQL service is running (Windows: `Win+R` > `services.msc` > MySQL80 > Start).
3. In Workbench, open `database/college_event_management.sql` and run the whole script (lightning icon).
   Command line alternative: `mysql -u root -p < database/college_event_management.sql`
4. Open `db.properties` and set your password:
```
db.user=root
db.password=your_password
```
Running the script again **erases all data** and reloads the sample data.

## 3. Run the project
**IntelliJ IDEA**
1. File > Open > select the `CollegeEventManagement` folder.
2. Right-click `src` > Mark Directory as > Sources Root.
3. File > Project Structure > Project > choose a JDK.
4. Project Structure > Libraries > `+` > Java > select the Connector/J jar in `lib`.
5. Open `Main.java` and click Run.

**Eclipse**
1. File > New > Java Project. Untick "Use default location" and select the `CollegeEventManagement` folder.
   If asked to create `module-info.java`, choose **Don't Create**.
2. Right-click project > Build Path > Configure Build Path > Libraries > Classpath > Add JARs > select the jar in `lib`.
3. Right-click `Main.java` > Run As > Java Application.

**Without an IDE:** put the jar in `lib`, then run `run.bat` (Windows) or `./run.sh` (Linux/macOS).

The working directory must be the project folder, because `db.properties` is read from there (both IDEs do this by default).

## 4. Demo logins
| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Coordinator (academic events) | `coord1` | `coord123` |
| Coordinator (sports and culture) | `coord2` | `coord123` |
| Students | `aarav`, `diya`, `rohan`, `sneha`, `kabir`, `meera`, `arjun`, `priya`, `vikram`, `ananya` | `student123` |

## 5. Folder structure
```
CollegeEventManagement/
├── database/college_event_management.sql   tables + sample data
├── db.properties                           database URL, user, password
├── lib/                                    put Connector/J jar here
├── run.bat, run.sh
├── docs/PRESENTATION.md                    explanation and demo script
└── src/com/college/events/
    ├── Main.java
    ├── db/        DBConnection
    ├── model/     User (abstract) -> Admin, Student, Coordinator; Event; Registration
    ├── dao/       all SQL: User, Student, Event, Registration, Attendance, Report
    ├── service/   AuthService (login, sign-up)
    ├── util/      Validator, PasswordUtil, AppException, CsvExporter
    └── ui/        LoginFrame, RegistrationFrame, BaseDashboard -> Admin/Student/Coordinator
        ├── chart/    ChartPanel -> BarChartPanel, PieChartPanel
        └── panels/   one class per screen
```

## 6. Where each module is
| Module | Main classes |
|---|---|
| Login and authentication | `LoginFrame`, `AuthService`, `UserDAO`, `PasswordUtil` |
| Admin dashboard | `AdminDashboard`, `HomePanel` |
| Student management | `StudentManagementPanel`, `StudentForm`, `StudentDAO` |
| Event management | `EventManagementPanel`, `EventFormDialog`, `EventDAO` |
| Event registration | `AvailableEventsPanel`, `MyRegistrationsPanel`, `RegistrationDAO` |
| Attendance | `AttendancePanel`, `AttendanceDAO` |
| Participation records | `ParticipationPanel`, `StudentHistoryPanel` |
| Reports and analytics | `ReportsPanel`, `ReportDAO`, `ui/chart` |

## 7. Rules built into the system
- One registration per student per event (checked in Java and by a `UNIQUE` key).
- No registration when the event is full or over. The event row is locked while seats are counted.
- Cancellation is allowed only up to the event date and before attendance is marked.
- **Attendance can be marked only on or after the event date.** To demo it, use a past sample event.
- Capacity cannot be reduced below the number already registered.
- Deactivated students cannot log in.

## 8. Troubleshooting
| Problem | Fix |
|---|---|
| `No suitable driver found` | The Connector/J jar is not on the classpath. Repeat the library step in section 3. |
| `Access denied for user 'root'` | Wrong password in `db.properties`. |
| `Unknown database 'college_event_management'` | Run the SQL script. |
| `Communications link failure` | MySQL is not running, or uses a port other than 3306 (change `db.url`). |
| `Public Key Retrieval is not allowed` | Keep `allowPublicKeyRetrieval=true` in `db.url`. |
| Error near `CHECK` or wrong constraints | Use MySQL 8.0.16 or newer. |
| `db.properties not found` in console | Set the run configuration's working directory to the project folder. |
| `javac is not recognized` | Install a JDK (not only a JRE) and add its `bin` folder to `PATH`. |
| Classes show "cannot be resolved" | `src` must be marked as the source folder. |

## 9. Limitations
Passwords use plain SHA-256, which is fine for a demo; a real system should use a salted slow hash such as BCrypt.
Coordinator accounts are created by the SQL script (there is no screen for adding them).
