<%@ page import="com.newadvancedproject.util.DBUtil, java.sql.Connection" %>
<%
    try (Connection conn = DBUtil.getConnection()) {
        out.println("<h2 style='color:green;'>DB Connection successful!</h2>");
    } catch (Exception e) {
        out.println("<h2 style='color:red;'>DB Connection failed:</h2>");
        out.println(e.toString());
        for (StackTraceElement ste : e.getStackTrace()) {
            out.println("<br/>&nbsp;&nbsp;&nbsp;" + ste.toString());
        }
    }
%>