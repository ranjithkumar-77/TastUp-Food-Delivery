
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.User" %>
<%@ page import="com.dao.imp.UserDAOImp" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%@ include file="/jsp/includes/admin-auth.jspf" %>

<%
    User sessionAdmin = (User) session.getAttribute("user");

    UserDAOImp userDAO = new UserDAOImp();
    User admin = userDAO.getUser(sessionAdmin.getId());

    if (admin == null || !"Admin".equalsIgnoreCase(admin.getRole())) {
        response.sendRedirect(request.getContextPath() + "/jsp/signin.jsp");
        return;
    }

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd-MM-yyyy hh:mm a");

    String success = request.getParameter("success");
    String error = request.getParameter("error");

    String passwordSuccess = request.getParameter("passwordSuccess");
    String passwordError = request.getParameter("passwordError");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Profile | TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/admin.css">

<style>

.profile-form {
    background: white;
    padding: 30px;
    border-radius: 12px;
    max-width: 750px;
    margin-top: 25px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 7px;
    font-family: inherit;
    font-size: 14px;
    box-sizing: border-box;
}

.form-group textarea {
    resize: vertical;
    min-height: 90px;
}

.form-group input[readonly] {
    background: #f5f5f5;
    cursor: not-allowed;
}

.profile-info {
    background: white;
    padding: 25px 30px;
    border-radius: 12px;
    max-width: 750px;
    margin-top: 20px;
}

.profile-info p {
    margin: 12px 0;
    color: #555;
}

.profile-info strong {
    color: #29231F;
}

.btn-update {
    background: #C94B0B;
    color: white;
    border: none;
    padding: 12px 22px;
    border-radius: 7px;
    cursor: pointer;
}

.message {
    max-width: 750px;
    padding: 12px 15px;
    margin-top: 15px;
    border-radius: 7px;
    font-weight: 600;
}

.success-message {
    background: #e8f7ec;
    color: #207a36;
}

.error-message {
    background: #fdeaea;
    color: #b42318;
}

</style>

</head>

<body>

<div class="admin-layout">

    <%@ include file="/jsp/includes/admin-sidebar.jspf" %>

    <main class="admin-main">

        <%@ include file="/jsp/includes/admin-navbar.jspf" %>

        <section class="admin-content">

            <h1>Admin Profile</h1>

            <p>View and update your account information.</p>


            <!-- Account Information -->

            <div class="profile-info">

                <h3>Account Information</h3>

                <p>
                    <strong>Admin ID:</strong>
                    <%=admin.getId()%>
                </p>

                <p>
                    <strong>Role:</strong>
                    <%=admin.getRole()%>
                </p>

                <p>
                    <strong>Registered Date:</strong>
                    <%=admin.getCreateddate() != null
                        ? dateFormat.format(admin.getCreateddate())
                        : "Not available"%>
                </p>

                <p>
                    <strong>Last Login:</strong>
                    <%=admin.getLastlogindate() != null
                        ? dateFormat.format(admin.getLastlogindate())
                        : "Not available"%>
                </p>

            </div>


            <!-- Profile Update Messages -->

            <% if ("updated".equals(success)) { %>

                <div class="message success-message">
                    Profile updated successfully!
                </div>

            <% } %>

            <% if ("empty".equals(error)) { %>

                <div class="message error-message">
                    Name and email are required.
                </div>

            <% } else if ("email".equals(error)) { %>

                <div class="message error-message">
                    This email address is already registered.
                </div>

            <% } else if ("failed".equals(error)) { %>

                <div class="message error-message">
                    Profile update failed. Please try again.
                </div>

            <% } %>


            <!-- Personal Details Form -->

            <form class="profile-form"
                action="<%=request.getContextPath()%>/updateAdminProfile"
                method="post">

                <h3>Personal Details</h3>

                <div class="form-group">

                    <label>Admin Name</label>

                    <input type="text"
                        name="name"
                        value="<%=admin.getName()%>"
                        required>

                </div>

                <div class="form-group">

                    <label>Email Address</label>

                    <input type="email"
                        name="email"
                        value="<%=admin.getEmail()%>"
                        required>

                </div>

                <div class="form-group">

                    <label>Phone Number</label>

                    <input type="tel"
                        name="phone"
                        value="<%=admin.getPhone() != null
                            ? admin.getPhone() : ""%>">

                </div>

                <div class="form-group">

                    <label>Address</label>

                    <textarea name="address"><%=admin.getAddress() != null
                        ? admin.getAddress() : ""%></textarea>

                </div>

                <button type="submit" class="btn-update">
                    Update Profile
                </button>

            </form>


            <!-- Password Change Messages -->

            <% if ("changed".equals(passwordSuccess)) { %>

                <div class="message success-message">
                    Password changed successfully!
                </div>

            <% } %>

            <% if ("current".equals(passwordError)) { %>

                <div class="message error-message">
                    Current password is incorrect.
                </div>

            <% } else if ("mismatch".equals(passwordError)) { %>

                <div class="message error-message">
                    New passwords do not match.
                </div>

            <% } else if ("length".equals(passwordError)) { %>

                <div class="message error-message">
                    New password must contain at least 8 characters.
                </div>

            <% } else if ("failed".equals(passwordError)) { %>

                <div class="message error-message">
                    Password update failed. Please try again.
                </div>

            <% } else if ("empty".equals(passwordError)) { %>

                <div class="message error-message">
                    Please fill in all password fields.
                </div>

            <% } %>


            <!-- Change Password Form -->

            <form class="profile-form"
                action="<%=request.getContextPath()%>/changeAdminPassword"
                method="post">

                <h3>Change Password</h3>

                <div class="form-group">

                    <label>Current Password</label>

                    <input type="password"
                        name="currentPassword"
                        placeholder="Enter current password"
                        required>

                </div>

                <div class="form-group">

                    <label>New Password</label>

                    <input type="password"
                        name="newPassword"
                        placeholder="Enter new password"
                        required>

                </div>

                <div class="form-group">

                    <label>Confirm New Password</label>

                    <input type="password"
                        name="confirmPassword"
                        placeholder="Confirm new password"
                        required>

                </div>

                <button type="submit" class="btn-update">
                    Change Password
                </button>

            </form>

        </section>

    </main>

</div>

</body>
</html>
