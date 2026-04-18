<%@ page contentType="text/html;charset=UTF-8" %>

<html>
  <head>
    <title>Teacher Login</title>

    <style>
      body {
        font-family: Arial;
        background: #f4f6f9;
      }

      .login-box {
        width: 350px;
        margin: auto;
        margin-top: 120px;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0px 0px 10px #ccc;
      }

      input {
        width: 100%;
        padding: 10px;
        margin-top: 10px;
      }

      button {
        margin-top: 15px;
        width: 100%;
        padding: 10px;
        background: #2c3e50;
        color: white;
        border: none;
      }
    </style>
  </head>

  <body>
    <div class="login-box">
      <h2>Teacher Login</h2>

      <form action="teacher/teacherLoginProcess.jsp" method="post">
        <input type="text" name="username" placeholder="Username" required />

        <input
          type="password"
          name="password"
          placeholder="Password"
          required
        />
        <button type="submit">Login</button>
      </form>
    </div>
  </body>
</html>
