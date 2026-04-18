<%
if(session.getAttribute("admin") != null){
response.sendRedirect("adminDashboard.jsp");
}
%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Admin Login - Heera Academy</title>

    <link rel="stylesheet" href="../css/style.css" />

    <style>
      body {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        background: linear-gradient(135deg, #1d2671, #c33764);
      }

      .login-card {
        width: 350px;
        padding: 40px;

        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(15px);

        border-radius: 15px;

        color: white;

        text-align: center;

        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
      }

      .login-card h2 {
        margin-bottom: 25px;
      }

      .input-box {
        margin-bottom: 20px;
      }

      .input-box input {
        width: 100%;
        padding: 10px;

        border: none;

        border-radius: 5px;

        outline: none;
      }

      button {
        width: 100%;
        padding: 10px;

        border: none;

        border-radius: 25px;

        background: white;

        font-weight: bold;

        cursor: pointer;
      }

      button:hover {
        background: #ffd369;
      }
    </style>
  </head>

  <body>
    <div class="login-card">
      <h2>Admin Login</h2>

      <form action="/heera-academy-erp/AdminLoginServlet" method="post">
        <div class="input-box">
          <input
            type="text"
            name="username"
            placeholder="Enter Username"
            required
          />
        </div>

        <div class="input-box">
          <input
            type="password"
            name="password"
            placeholder="Enter Password"
            required
          />
        </div>

        <button type="submit">Login</button>
      </form>
    </div>
  </body>
</html>
