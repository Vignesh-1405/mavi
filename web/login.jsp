<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-[#050B14] text-white flex justify-center items-center h-screen">

<div class="bg-[#0d1b2a] p-10 rounded-xl w-80">

    <h2 class="text-2xl mb-6 text-center">Login</h2>

    <form method="post">
        <input type="text" name="username" placeholder="Username"
            class="text-black p-2 rounded mb-3 w-full" required>

        <input type="password" name="password" placeholder="Password"
            class="text-black p-2 rounded mb-4 w-full" required>

        <button type="submit" class="bg-green-500 px-6 py-2 rounded w-full">
            Login
        </button>
    </form>

    <!-- ? REGISTER LINK -->
    <p class="text-center text-gray-400 mt-4">
        New user?
        <a href="register.jsp" class="text-green-400">Create Account</a>
    </p>

<%
String u = request.getParameter("username");
String p = request.getParameter("password");

if(u != null && p != null){
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/mavi","root","Vicky345@");

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM users WHERE username=? AND password=?");

        ps.setString(1,u);
        ps.setString(2,p);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
    session.setAttribute("user", u);
    response.sendRedirect("dashboard.jsp");
}else{
    out.println("<p style='color:red;text-align:center;'>Invalid Credentials</p>");
}
    }catch(Exception e){
        out.println(e);
    }
}
%>

</div>
</body>
</html>