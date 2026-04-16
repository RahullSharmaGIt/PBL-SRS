<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.example.demo2.entities.Ticket" %>
<%@ page import="com.example.demo2.services.TicketService" %>
<%@ page import="com.example.demo2.services.UserService" %>
<%@ page import="com.example.demo2.services.AdminService" %>
<%@ page import="com.example.demo2.services.CourseService" %>
<%@ page import="com.example.demo2.entities.RegistrationRecord" %>
<%@ page import="com.example.demo2.entities.Course" %>
<%@ page import="com.example.demo2.entities.Admin" %>
<%@ page import="com.example.demo2.utils.RegistrationSorter" %>
<%@ page import="com.example.demo2.utils.CourseRequestQueue" %>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>

<%
    HttpSession mySession = request.getSession(false);
    if (mySession == null || mySession.getAttribute("adminUsername") == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String activeTab = request.getParameter("tab");
    if (activeTab == null || activeTab.isEmpty()) {
        activeTab = "users";
    }

    List<String> registeredUsers = new ArrayList<>();
    List<String> pendingUsers = new ArrayList<>();
    File statusFile = new File("/Users/sishanhewapathirana/status.txt");
    if (statusFile.exists()) {
        try (BufferedReader br = new BufferedReader(new FileReader(statusFile))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 2) {
                    String uname = parts[0].trim();
                    String stat = parts[1].trim().toLowerCase();
                    if (stat.equals("registered")) {
                        registeredUsers.add(uname);
                    } else if (stat.equals("pending")) {
                        pendingUsers.add(uname);
                    }
                }
            }
        }
    }

    List<RegistrationRecord> pendingRecords = new ArrayList<>();
    File regTimeFile = new File("/Users/sishanhewapathirana/registeredtime.txt");
    if (regTimeFile.exists()) {
        try (BufferedReader br = new BufferedReader(new FileReader(regTimeFile))) {
            String line;
            java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
            while ((line = br.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 2) {
                    String uname = parts[0].trim();
                    if (pendingUsers.contains(uname)) {
                        java.time.LocalDateTime regTime = java.time.LocalDateTime.parse(parts[1].trim(), formatter);
                        pendingRecords.add(new RegistrationRecord(uname, regTime));
                    }
                }
            }
        }
    }

    String sortOrder = request.getParameter("sortOrder");
    if (sortOrder == null || sortOrder.isEmpty()) {
        sortOrder = "old";
    }

    RegistrationRecord[] recordArray = pendingRecords.toArray(new RegistrationRecord[0]);
    RegistrationSorter.sortByTime(recordArray, true); // assumes static method
    pendingRecords = Arrays.asList(recordArray);
    if ("new".equals(sortOrder)) {
        Collections.reverse(pendingRecords);
    }

    AdminService adminService = new AdminService();
    List<Admin> adminRecords = adminService.getAllAdmins();
    String currentAdmin = (String) mySession.getAttribute("adminUsername");
    Admin currentAdminRecord = null;
    List<Admin> otherAdmins = new ArrayList<>();
    for (Admin admin : adminRecords) {
        if (admin.getUsername().equalsIgnoreCase(currentAdmin)) {
            currentAdminRecord = admin;
        } else {
            otherAdmins.add(admin);
        }
    }

    CourseService courseService = new CourseService();
    List<Course> courseList = courseService.getAllCourses();

    TicketService ticketService = new TicketService();
    List<Ticket> allTickets = ticketService.getAllTickets();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/adminDashboard.css">
</head>
<body>
<div class="dashboard-wrapper">
    <div class="dashboard-container">
        <div class="dashboard-header">
            <h2>Admin Dashboard</h2>
            <div class="admin-info">
                <span>Welcome, <%= currentAdmin %></span>
                <a href="AdminLogoutServlet" class="logout-btn">Logout</a>
            </div>
        </div>

        <!-- Tabs -->
        <ul class="nav nav-tabs custom-tabs" id="adminTabs">
            <li class="nav-item"><a class="nav-link <%= ("users".equals(activeTab) ? "active" : "") %>" href="#users" data-bs-toggle="tab">Registered Users</a></li>
            <li class="nav-item"><a class="nav-link <%= ("pending".equals(activeTab) ? "active" : "") %>" href="#pending" data-bs-toggle="tab">Pending Students</a></li>
            <li class="nav-item"><a class="nav-link <%= ("admins".equals(activeTab) ? "active" : "") %>" href="#admins" data-bs-toggle="tab">Admin List</a></li>
            <li class="nav-item"><a class="nav-link <%= ("courses".equals(activeTab) ? "active" : "") %>" href="#courses" data-bs-toggle="tab">Course List</a></li>
            <li class="nav-item"><a class="nav-link <%= ("requests".equals(activeTab) ? "active" : "") %>" href="#requests" data-bs-toggle="tab">Course Requests</a></li>
            <li class="nav-item"><a class="nav-link <%= ("tickets".equals(activeTab) ? "active" : "") %>" href="#tickets" data-bs-toggle="tab">🎟️ Tickets</a></li>
        </ul>

        <div class="tab-content mt-4" id="adminTabContent">
            <!-- Users Tab -->
            <div class="tab-pane fade <%= ("users".equals(activeTab) ? "show active" : "") %>" id="users">
                <div class="card content-card">
                    <div class="card-header"><h3>Registered Users</h3></div>
                    <div class="card-body">
                        <ul class="list-group custom-list">
                            <% if (registeredUsers.isEmpty()) { %>
                            <p class="empty-message">No registered users found.</p>
                            <% } else {
                                for (String user : registeredUsers) { %>
                            <li class="list-group-item"><a href="adminUserDetails.jsp?username=<%= user %>"><%= user %></a></li>
                            <% }} %>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Pending Students -->
            <div class="tab-pane fade <%= ("pending".equals(activeTab) ? "show active" : "") %>" id="pending">
                <div class="card content-card">
                    <div class="card-header">
                        <h3>Pending Students</h3>
                        <form method="get" action="adminDashboard.jsp" class="sort-form">
                            <input type="hidden" name="tab" value="pending">
                            <label for="sortOrder">Sort by:</label>
                            <select name="sortOrder" class="form-select" onchange="this.form.submit()">
                                <option value="old" <%= "old".equals(sortOrder) ? "selected" : "" %>>Oldest to Newest</option>
                                <option value="new" <%= "new".equals(sortOrder) ? "selected" : "" %>>Newest to Oldest</option>
                            </select>
                        </form>
                    </div>
                    <div class="card-body">
                        <ul class="list-group custom-list">
                            <% if (pendingRecords.isEmpty()) { %>
                            <p class="empty-message">No pending students found.</p>
                            <% } else {
                                for (RegistrationRecord rec : pendingRecords) { %>
                            <li class="list-group-item">
                                <a href="adminUserDetails.jsp?username=<%= rec.getUsername() %>">
                                    <span class="user-name"><%= rec.getUsername() %></span>
                                    <span class="registration-time">Registered: <%= rec.getRegistrationTime() %></span>
                                </a>
                            </li>
                            <% }} %>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Admins Tab -->
            <div class="tab-pane fade <%= ("admins".equals(activeTab) ? "show active" : "") %>" id="admins">
                <div class="card content-card">
                    <div class="card-header"><h3>Admin List</h3></div>
                    <div class="card-body">
                        <ul class="list-group custom-list">
                            <% if (currentAdminRecord != null) { %>
                            <li class="list-group-item current-admin">
                                <strong><%= currentAdminRecord.getUsername() %></strong>
                                <span class="badge role-badge"><%= currentAdminRecord.getRole() %></span>
                                <span class="logged-in-indicator">currently logged in</span>
                            </li>
                            <% }
                                for (Admin adminRec : otherAdmins) { %>
                            <li class="list-group-item">
                                <strong><%= adminRec.getUsername() %></strong>
                                <span class="badge role-badge"><%= adminRec.getRole() %></span>
                                <a href="removeAdmin.jsp?usernameToRemove=<%= adminRec.getUsername() %>" class="btn btn-danger btn-sm">Remove</a>
                            </li>
                            <% } %>
                        </ul>
                        <a href="addNewAdmin.jsp" class="btn custom-btn mt-3">Add New Admin</a>
                    </div>
                </div>
            </div>

            <!-- Courses Tab -->
            <div class="tab-pane fade <%= ("courses".equals(activeTab) ? "show active" : "") %>" id="courses">
                <div class="card content-card">
                    <div class="card-header">
                        <h3>Course List</h3>
                        <a href="addNewCourse.jsp" class="btn custom-btn">Add New Course</a>
                    </div>
                    <div class="card-body">
                        <ul class="list-group custom-list">
                            <% if (courseList.isEmpty()) { %>
                            <p class="empty-message">No courses found.</p>
                            <% } else {
                                for (Course course : courseList) { %>
                            <li class="list-group-item">
                                <a href="CourseDetailsServlet?courseId=<%= course.getCourseId() %>">
                                    <%= course.getCourseName() %> (ID: <%= course.getCourseId() %>)
                                </a>
                            </li>
                            <% }} %>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Course Requests -->
            <div class="tab-pane fade <%= ("requests".equals(activeTab) ? "show active" : "") %>" id="requests">
                <div class="card content-card">
                    <div class="card-header"><h3>Course Registration Requests</h3></div>
                    <div class="card-body">
                        <%
                            CourseRequestQueue queue = new CourseRequestQueue();
                            String[] req = queue.peek();
                            if (req == null) {
                        %>
                        <p class="empty-message">No pending requests found.</p>
                        <% } else { %>
                        <div class="request-card">
                            <p><strong>Course ID:</strong> <%= req[0] %></p>
                            <p><strong>Username:</strong> <%= req[1] %></p>
                            <p><strong>Payment Method:</strong> <%= req[2] %></p>
                            <p><strong>Amount:</strong> LKR <%= req[3] %></p>
                            <p><strong>Reference ID:</strong> <%= req[4] %></p>
                            <form method="post" action="HandleCourseRequestServlet" class="d-inline-block">
                                <input type="hidden" name="courseId" value="<%= req[0] %>"/>
                                <input type="hidden" name="username" value="<%= req[1] %>"/>
                                <input type="hidden" name="action" value="accept"/>
                                <button class="btn btn-success">Accept</button>
                            </form>
                            <form method="post" action="HandleCourseRequestServlet" class="d-inline-block">
                                <input type="hidden" name="courseId" value="<%= req[0] %>"/>
                                <input type="hidden" name="username" value="<%= req[1] %>"/>
                                <input type="hidden" name="action" value="reject"/>
                                <button class="btn btn-danger">Reject</button>
                            </form>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <!-- Tickets -->
            <div class="tab-pane fade <%= ("tickets".equals(activeTab) ? "show active" : "") %>" id="tickets">
                <div class="card content-card">
                    <div class="card-header"><h3>Ticket Management</h3></div>
                    <div class="card-body">
                        <% if (allTickets.isEmpty()) { %>
                        <p class="empty-message">No tickets found.</p>
                        <% } else { %>
                        <ul class="list-group custom-list">
                            <% for (Ticket t : allTickets) { %>
                            <li class="list-group-item">
                                <form method="post" action="UpdateTicketServlet">
                                    <input type="hidden" name="ticketId" value="<%= t.getTicketId() %>"/>
                                    <p><strong>User:</strong> <%= t.getUsername() %></p>
                                    <p><strong>Category:</strong> <%= t.getCategory() %></p>
                                    <p><strong>Message:</strong> <%= t.getMessage() %></p>
                                    <div class="mb-2">
                                        <label>Status</label>
                                        <select name="status" class="form-control">
                                            <option value="pending" <%= "pending".equals(t.getStatus()) ? "selected" : "" %>>Pending</option>
                                            <option value="solved" <%= "solved".equals(t.getStatus()) ? "selected" : "" %>>Solved</option>
                                        </select>
                                    </div>
                                    <div class="mb-2">
                                        <label>Admin Comment</label>
                                        <textarea name="adminComment" class="form-control"><%= t.getAdminComment() %></textarea>
                                    </div>
                                    <button class="btn btn-success btn-sm">Update</button>
                                </form>
                            </li>
                            <% } %>
                        </ul>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
