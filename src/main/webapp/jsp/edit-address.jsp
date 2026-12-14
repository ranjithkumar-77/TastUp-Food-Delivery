
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/jsp/signup.jsp");
        return;
    }

    String address = user.getAddress() == null ? "" : user.getAddress();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Address - TastUp</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/style.css">
<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/profile.css">
<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/site-shell.css">

</head>

<body>

<%@ include file="/jsp/includes/site-header.jspf" %>

<div class="address-container">

    <span class="eyebrow">DELIVERY DETAILS</span>
    <h1>Where should we deliver?</h1>
    <p>Enter the address where you would like to receive your orders.</p>

    <form action="<%=request.getContextPath()%>/update-address"
          method="post">

        <label for="address">Street address and delivery details</label>

        <textarea id="address" name="address"
                  placeholder="House number, street, area, and helpful directions"
                  required><%=address%></textarea>

        <div class="address-actions">
            <button type="submit" class="save-address">
                Save address
            </button>

            <a href="<%=request.getContextPath()%>/jsp/profile.jsp"
               class="cancel-address">
                Back to profile
            </a>
        </div>

    </form>

</div>

<%@ include file="/jsp/includes/site-footer.jspf" %>

</body>
</html>