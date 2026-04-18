<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Student Login - Heera Academy</title>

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
    <%
String error = request.getParameter("error");
if(error != null){
%>
<div style="
    color:white;
    background:red;
    padding:10px;
    border-radius:8px;
    margin-bottom:15px;
    text-align:center;
    font-weight:bold;
">
    <%= error %>
</div>
<%
}
%>
    <div class="login-card">
      <h2>Student Login</h2>

      <form action="../StudentLoginServlet" method="post">
        <div class="input-box">
          <input
            type="text"
            name="admission_number"
            placeholder="Admission Number"
            required
          />
        </div>
       <div class="input-box">
  <label>Date of Birth</label>

  <!-- Visible input (DD-MM-YYYY) -->
  <input
    type="text"
    id="dob_display"
    placeholder="DD-MM-YYYY"
    maxlength="10"
    onkeyup="formatDOB(this)"
    required
  />

  <!-- Hidden input (YYYY-MM-DD for backend) -->
  <input type="hidden" name="dob" id="dob" />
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
            value.slice(0, 2) + "-" +
            value.slice(2, 4) + "-" +
            value.slice(4, 8);
    }

    input.value = value;

    // convert to YYYY-MM-DD
    let parts = value.split("-");
    if(parts.length === 3){
        let formatted = parts[2] + "-" + parts[1] + "-" + parts[0];
        document.getElementById("dob").value = formatted;
    }
}
</script>
  </body>
</html>
