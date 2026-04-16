# Student Course Registration System

A comprehensive web-based course registration system built with Java Servlets, JSP, and file-based data storage. This system allows students to register for courses, manage their profiles, and submit support tickets, while administrators can manage courses, users, and handle course requests.

## 🚀 Features

### Student Features
- **User Registration & Authentication**: Secure signup and login system
- **Course Browsing**: View available courses with detailed information
- **Course Enrollment**: Enroll in courses with payment processing simulation
- **Profile Management**: Update personal and academic information
- **Dashboard**: View enrolled and pending courses
- **Support Tickets**: Submit and track support requests
- **Course Status Tracking**: Monitor enrollment status (enrolled/pending)

### Admin Features
- **Admin Authentication**: Secure admin login system
- **User Management**: View registered users and pending student approvals
- **Course Management**: Add, view, and manage courses
- **Enrollment Processing**: Handle course registration requests
- **Admin Management**: Add and remove admin users
- **Ticket Management**: Process and respond to support tickets
- **Registration Queue**: Manage course request queue with sorting options

## 🛠️ Technology Stack

- **Backend**: Java Servlets, JSP (JavaServer Pages)
- **Frontend**: HTML5, CSS3, Bootstrap 5, JavaScript
- **Data Storage**: File-based storage system
- **Build Tool**: Apache Maven
- **Java Version**: Java 22
- **Web Server**: Jakarta EE 5.0 compatible servlet container

## 📁 Project Structure

```
Student-Course-Registration-System/
├── src/main/java/com/example/demo2/
│   ├── Controllers/           # Servlet controllers
│   │   ├── LoginServlet.java
│   │   ├── SignupServlet.java
│   │   ├── EnrollmentServlet.java
│   │   ├── AdminLoginServlet.java
│   │   └── ... (16 servlet files)
│   ├── entities/             # Data models
│   │   ├── User.java
│   │   ├── Course.java
│   │   ├── Enrollment.java
│   │   ├── Ticket.java
│   │   └── ... (8 entity files)
│   ├── services/             # Business logic
│   │   ├── UserService.java
│   │   ├── CourseService.java
│   │   ├── EnrollmentService.java
│   │   └── ... (6 service files)
│   └── utils/                # Utility classes
│       ├── FileManager.java
│       ├── CourseRequestQueue.java
│       └── RegistrationSorter.java
├── src/main/webapp/
│   ├── *.jsp                 # JSP pages
│   ├── css/                  # Stylesheets
│   └── WEB-INF/
│       └── web.xml           # Web configuration
├── data/                     # Data storage files
│   ├── users.txt
│   ├── coursedetails.txt
│   ├── tickets.txt
│   └── ... (11 data files)
└── pom.xml                   # Maven configuration
```

## 🚀 Getting Started

### Prerequisites
- Java 22 or higher
- Apache Maven 3.6+
- A servlet container (Tomcat 10+, Jetty, etc.)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd Student-Course-Registration-System
   ```

2. **Build the project**
   ```bash
   mvn clean package
   ```

3. **Deploy the WAR file**
   - Copy `target/StudentCourse-1.0-SNAPSHOT.war` to your servlet container's webapps directory
   - Start your servlet container

4. **Access the application**
   - Navigate to `http://localhost:8080/StudentCourse-1.0-SNAPSHOT/`

### Initial Setup

1. **Create data directory** (if not exists)
   ```bash
   mkdir -p /Users/sishanhewapathirana/
   ```

2. **Initialize admin credentials**
   - The system will create necessary data files on first run
   - Default admin credentials can be set in `data/admin_credentials.txt`

## 📋 Usage

### For Students

1. **Registration**: Visit the homepage and click "Sign up here"
2. **Login**: Use your credentials to access the student dashboard
3. **Browse Courses**: View available courses and their details
4. **Enroll**: Click "Enroll to Course" to register for a course
5. **Track Status**: Monitor your enrollment status in the dashboard
6. **Submit Tickets**: Use the support ticket system for assistance

### For Administrators

1. **Admin Login**: Access admin login page
2. **Dashboard**: Manage users, courses, and requests
3. **User Management**: View and approve pending student registrations
4. **Course Management**: Add new courses and manage existing ones
5. **Process Requests**: Handle course enrollment requests from the queue
6. **Ticket Management**: Respond to student support tickets

## 🔧 Configuration

### File Paths
Update the file paths in service classes to match your system:
- `CourseService.java`: Update `COURSE_DETAILS_PATH`, `ENROLLED_COURSE_PATH`, `COURSE_STATUS_PATH`
- `UserService.java`: Update user data file paths
- `TicketService.java`: Update ticket data file paths

### Database Alternative
The current system uses file-based storage. To migrate to a database:
1. Replace `FileManager` calls with database operations
2. Update service classes to use JDBC or JPA
3. Add database connection configuration

## 📊 Data Storage

The system uses text files for data persistence:
- `users.txt`: User account information
- `coursedetails.txt`: Course information
- `coursestatus.txt`: Enrollment status tracking
- `tickets.txt`: Support ticket data
- `admin_credentials.txt`: Admin authentication
- `registeredtime.txt`: Registration timestamps

## 🎨 UI Features

- **Responsive Design**: Bootstrap 5 for mobile-friendly interface
- **Modern UI**: Clean, professional design with custom CSS
- **Interactive Elements**: Dynamic forms and real-time updates
- **Tabbed Interface**: Organized content with Bootstrap tabs
- **Status Indicators**: Visual feedback for different states

## 🔒 Security Features

- Session-based authentication
- Input validation and sanitization
- Secure password handling
- Admin role separation
- CSRF protection through form tokens

## 🧪 Testing

Run the test suite:
```bash
mvn test
```

## 📝 API Endpoints

### Student Endpoints
- `POST /LoginServlet` - User authentication
- `POST /SignupServlet` - User registration
- `POST /EnrollmentServlet` - Course enrollment
- `GET /ProfileServlet` - User profile management
- `POST /SubmitTicketServlet` - Support ticket submission

### Admin Endpoints
- `POST /AdminLoginServlet` - Admin authentication
- `POST /AddCourseServlet` - Add new course
- `POST /HandleCourseRequestServlet` - Process enrollment requests
- `POST /UpdateTicketServlet` - Update ticket status

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request
