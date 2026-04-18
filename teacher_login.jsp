<!DOCTYPE html>
<html>
  <head>
    <title>Teacher Login</title>
    <link rel="stylesheet" href="css/style.css" />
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
      <h2>Teacher Login</h2>

      <form
        action="<%=request.getContextPath()%>/TeacherLoginServlet"
        method="post"
      >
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
            type="text"
            name="password"
            placeholder="DD-MM-YYYY"
            oninput="formatDOB(this)"
            required
          />
        </div>
        <button type="submit">Login</button>
      </form>
    </div>
    <script>
      function formatDOB(input) {
        let value = input.value.replace(/\D/g, "");

        if (value.length > 2 && value.length <= 4) {
          value = value.slice(0, 2) + "-" + value.slice(2);
        } else if (value.length > 4) {
          value =
            value.slice(0, 2) +
            "-" +
            value.slice(2, 4) +
            "-" +
            value.slice(4, 8);
        }

        input.value = value;
      }
    </script>
  </body>
</html>
