<%@ page import="java.util.List,com.student.model.Student" %>
<%
  List<Student> students = (List<Student>) request.getAttribute("students");
%>
<html>
<head><title>View Students</title></head>
<body>
  <h2>Student List</h2>
  <table border="1">
    <tr><th>ID</th><th>Name</th><th>Email</th><th>Course</th><th>Action</th></tr>
    <%
      for(Student s : students) {
    %>
      <tr>
        <td><%= s.getId() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getEmail() %></td>
        <td><%= s.getCourse() %></td>
        <td><a href="deleteStudent?id=<%= s.getId() %>">Delete</a></td>
      </tr>
    <%
      }
    %>
  </table>
  <br/>
  <a href="index.jsp">Back to Home</a>
</body>
</html>