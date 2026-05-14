<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-[#050B14] text-white flex justify-center items-center h-screen">

<div class="bg-[#0d1b2a] p-10 rounded-xl w-80">

    <h2 class="text-2xl mb-6 text-center">Register</h2>

    <form method="post">
        <input type="text" name="username" placeholder="Username"
            class="text-black p-2 rounded mb-3 w-full" required>

        <input type="password" name="password" placeholder="Password"
            class="text-black p-2 rounded mb-4 w-full" required>

        <button type="submit" class="bg-blue-500 px-6 py-2 rounded w-full">
            Register
        </button>
    </form>

    <p class="text-center text-gray-400 mt-4">
        Already have account?
        <a href="login.jsp" class="text-green-400">Login</a>
    </p>

<%
String u = request.getParameter("username");
String p = request.getParameter("password");

if(u != null && p != null && !u.equals("") && !p.equals("")){
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/mavi","root","Vicky345@");

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO users(username,password) VALUES(?,?)");

        ps.setString(1,u);
        ps.setString(2,p);

        int x = ps.executeUpdate();

        if(x > 0){
            // ? SUCCESS ? REDIRECT
            response.sendRedirect("login.jsp");
        }else{
            out.println("<p style='color:red;text-align:center;'>Register Failed</p>");
        }

    }catch(Exception e){
        out.println(e);
    }
}
%>

</div>
</body>
</html>