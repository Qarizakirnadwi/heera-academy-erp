<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
  <head>
    <title>Teacher Registration</title>

    <link
      href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap"
      rel="stylesheet"
    />

    <style>
      body {
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #dfe9f3, #ffffff);
        margin: 0;
        padding: 30px;
      }

      /* MAIN CARD */

      .container {
        width: 1000px;
        margin: auto;
        background: white;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
      }

      /* HEADER */

      .header {
        text-align: center;
        margin-bottom: 30px;
      }

      .header h2 {
        margin: 0;
        color: #2d89ef;
        font-weight: 600;
      }

      .header p {
        color: gray;
        margin-top: 5px;
      }

      /* FORM GRID */

      .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 25px;
      }

      /* FULL WIDTH */

      .full {
        grid-column: span 2;
      }

      /* LABEL */

      label {
        font-weight: 500;
        margin-bottom: 6px;
        display: block;
        color: #333;
      }

      /* INPUT */

      input,
      select {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        transition: 0.3s;
      }

      input:focus,
      select:focus {
        border-color: #2d89ef;
        outline: none;
        box-shadow: 0 0 6px rgba(45, 137, 239, 0.3);
      }

      /* ADDRESS */

      textarea {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: 1px solid #ccc;
        resize: none;
        height: 70px;
      }

      /* PHOTO PREVIEW */

      #preview {
        margin-top: 10px;
        width: 120px;
        border-radius: 10px;
        display: none;
        border: 3px solid #eee;
      }

      /* SALARY FORMAT */

      .salary-preview {
        font-size: 13px;
        color: #888;
        margin-top: 5px;
      }

      /* BUTTON */

      .btn-row {
        text-align: center;
        margin-top: 30px;
      }

      button {
        padding: 14px 50px;
        background: linear-gradient(135deg, #2d89ef, #1b5fbf);
        color: white;
        border: none;
        border-radius: 30px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
      }

      button:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
      }

      /* RESPONSIVE */

      @media (max-width: 900px) {
        .container {
          width: 95%;
          padding: 25px;
        }

        .form-grid {
          grid-template-columns: 1fr;
        }

        .full {
          grid-column: span 1;
        }
      }
    </style>
  </head>

  <body>
    <div class="container">
      <div class="header">
        <h2>Teacher Registration</h2>
        <p>Heera Academy ERP System</p>
      </div>

      <form
        action="<%=request.getContextPath()%>/TeacherRegisterServlet"
        method="post"
        enctype="multipart/form-data"
      >
        <div class="form-grid">
          <!-- NAME -->

          <div>
            <label>Full Name</label>
            <input type="text" name="full_name" required />
          </div>

          <!-- GENDER -->

          <div>
            <label>Gender</label>
            <select name="gender">
              <option>Male</option>
              <option>Female</option>
            </select>
          </div>

          <!-- DOB -->

          <div>
            <label>Date of Birth</label>
            <input
              type="text"
              name="dob"
              placeholder="DD-MM-YYYY"
              oninput="formatDOB(this)"
            />
          </div>

          <!-- PHONE -->

          <div>
            <label>Phone Number</label>
            <input type="text" name="phone" />
          </div>

          <!-- EMAIL -->

          <div>
            <label>Email</label>
            <input type="email" name="email" />
          </div>

          <!-- QUALIFICATION -->

          <div>
            <label>Qualification</label>
            <input type="text" name="qualification" />
          </div>

          <!-- SUBJECT -->

          <div>
            <label>Subject Specialization</label>
            <input
              type="text"
              name="subject_specialization"
              placeholder="Example: Mathematics"
            />
          </div>

          <!-- EXPERIENCE -->

          <div>
            <label>Experience (Years)</label>
            <input type="number" name="experience" />
          </div>

          <!-- JOINING DATE -->

          <div>
            <label>Joining Date</label>
            <input type="date" name="hire_date" />
          </div>

          <!-- SALARY -->

          <div>
            <label>Salary Package (₹)</label>
            <input
              type="number"
              name="salary"
              id="salary"
              onkeyup="formatSalary()"
            />

            <div class="salary-preview" id="salaryPreview"></div>
          </div>

          <!-- BANK -->

          <div>
            <label>Bank Account Number</label>
            <input type="text" name="bank_account" />
          </div>

          <!-- IFSC -->

          <div>
            <label>IFSC Code</label>
            <input type="text" name="ifsc_code" />
          </div>

          <!-- EMERGENCY CONTACT -->

          <div>
            <label>Emergency Contact</label>
            <input type="text" name="emergency_contact" />
          </div>

          <!-- ADDRESS -->

          <div class="full">
            <label>Address</label>
            <textarea name="address"></textarea>
          </div>

          <!-- PHOTO -->

          <div class="full">
            <label>Upload Photo</label>

            <input
              type="file"
              name="photo"
              accept="image/*"
              onchange="previewImage(event)"
            />

            <img id="preview" />
          </div>
        </div>

        <div class="btn-row">
          <button type="submit">Register Teacher</button>
        </div>
      </form>
    </div>

    <script>
      /* PHOTO PREVIEW */

      function previewImage(event) {
        var reader = new FileReader();

        reader.onload = function () {
          var output = document.getElementById("preview");
          output.src = reader.result;
          output.style.display = "block";
        };

        reader.readAsDataURL(event.target.files[0]);
      }

      /* SALARY FORMAT */

      function formatSalary() {
        var salary = document.getElementById("salary").value;

        if (salary != "") {
          var formatted = new Intl.NumberFormat("en-IN").format(salary);

          document.getElementById("salaryPreview").innerHTML = "₹ " + formatted;
        } else {
          document.getElementById("salaryPreview").innerHTML = "";
        }
      }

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
