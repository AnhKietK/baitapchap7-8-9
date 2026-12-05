<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/styles/email.css">
</head>
<body>
    <img src="${pageContext.request.contextPath}/images/logo.jpg" alt="logo murach">
    <h1>Survey</h1>
    <p>If you have a moment, we'd appreciate if you would fill out this survey.</p>
    <form action="${pageContext.request.contextPath}/survey" method="post">
        <input type="hidden" name="action" value="add">
        <h2>Your information:</h2>
        <label>First Name</label>
        <input type="text" name="firstName" value="${user.firstName}" required><br>
        <label>Last Name</label>
        <input type="text" name="lastName" value="${user.lastName}" required><br>
        <label>Email</label>
        <input type="email" name="email" value="${user.email}" required><br>
        <label>Date of Birth</label>
        <input type="date" name="dob" value="${user.dateOfBirth}" required><br>

        <h2>How did you hear about us?</h2>
        <input type="radio" name="heardFrom" value="search" ${empty survey or survey.source == 'search' ? 'checked' : ''}>Search engine
        <input type="radio" name="heardFrom" value="word" ${survey.source == 'word' ? 'checked' : ''}>Word of mouth
        <input type="radio" name="heardFrom" value="social" ${survey.source == 'social' ? 'checked' : ''}>Social Media
        <input type="radio" name="heardFrom" value="other" ${survey.source == 'other' ? 'checked' : ''}>Other

        <h2>Would you like to receive announcements<br>about new CDs and special offers?</h2>
        <input type="checkbox" name="wantsAnnouncements" value="yes" ${survey.receiveAnnouncements ? 'checked' : ''}>YES, I'd like that.<br><br>
        <input type="checkbox" name="wantsEmail" value="yes" ${survey.receiveOffers ? 'checked' : ''}>YES, please send me email announcements.<br><br>

        Please contact me by:
        <select name="contactBy">
            <option value="emailOrPost" ${survey.contactMethod == 'emailOrPost' ? 'selected' : ''}>Email or postal mail</option>
            <option value="email" ${survey.contactMethod == 'email' ? 'selected' : ''}>Email only</option>
            <option value="post" ${survey.contactMethod == 'post' ? 'selected' : ''}>Postal mail only</option>
        </select>
        <br><br>
        <input type="submit" value="Submit">
    </form>
    <p><a href="${pageContext.request.contextPath}/">Home</a></p>
</body>
</html>
