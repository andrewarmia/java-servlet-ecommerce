<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Servlet JSP Test</title>
    </head>
    <body>
        <h1>Dynamic Content Test</h1>

        <p>Message from Servlet: <c:out value="${greetingMessage}" /></p>
    </body>
</html>