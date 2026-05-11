<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Salary Report</title>
</head>

<body>

<%

String empno = request.getParameter("empno");
String empname = request.getParameter("empname");
String salary = request.getParameter("salary");

Connection con = null;

try {

    Class.forName("com.mysql.cj.jdbc.Driver");

    con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/Employee",
            "root",
            "musab@123sql"
            );

    // insert query

    String query =
        "INSERT INTO Emp(Emp_NO, Emp_Name, Basicsalary) VALUES(?,?,?)";

    PreparedStatement pstmt =
            con.prepareStatement(query);

    pstmt.setInt(1, Integer.parseInt(empno));
    pstmt.setString(2, empname);
    pstmt.setInt(3, Integer.parseInt(salary));

    pstmt.executeUpdate();

    // display report

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM Emp");

    int total = 0;

%>

<h2 align="center">Salary Report</h2>

<hr>

<%

while(rs.next()) {

    int sal = rs.getInt("Basicsalary");

    total += sal;

%>

Emp_No : <%= rs.getInt("Emp_NO") %> <br><br>

Emp_Name : <%= rs.getString("Emp_Name") %> <br><br>

Basic : <%= rs.getInt("Basicsalary") %>

<hr>

<%

}

%>

<h3>Grand Salary : <%= total %></h3>

<%

con.close();

} catch(Exception e) {

    out.println(e);

}

%>

</body>
</html>