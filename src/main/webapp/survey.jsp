<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Survey Results</title>
    <link rel="stylesheet" href="survey.css" type="text/css"/>
    <style>
        .result-box {
            max-width: 600px;
            margin: 20px auto;
            background: #fff;
            padding: 20px 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }
        .result-box h2 {
            color: #005f5f;
            margin-bottom: 15px;
        }
        .result-box ul {
            list-style: none;
            padding: 0;
        }
        .result-box ul li {
            margin: 8px 0;
        }
        .btn-container {
            text-align: center;
            margin-top: 20px;
        }
        input[type="submit"] {
            background-color: #007070;
            color: #fff;
            border: none;
            padding: 8px 18px;
            border-radius: 8px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #005a5a;
        }
    </style>
</head>
<body>

<header>
    <h1>🎉 Survey Results</h1>
    <p>Thank you for filling out the form!</p>
</header>

<main>
    <div class="result-box">
        <h2>Here is the information you entered:</h2>
        <ul>
            <li><b>First Name:</b> ${user.firstName}</li>
            <li><b>Last Name:</b> ${user.lastName}</li>
            <li><b>Email:</b> ${user.email}</li>
            <li><b>Gender:</b> ${user.gender}</li>
            <li><b>Date of Birth:</b> ${user.dateOfBirth}</li>
            <li><b>Heard From:</b> ${user.heardFrom}</li>
            <li><b>Wants Updates:</b> ${user.getWantsUpdatesText()}</li>
            <li><b>Email OK:</b> ${user.getEmailOKText()}</li>
            <li><b>Comments:</b> ${user.comments}</li>

            <%
                murach.model.UserForm u = (murach.model.UserForm) request.getAttribute("user");
                if (u != null && u.getContactVia() != null && !u.getContactVia().trim().isEmpty()) {
            %>
                <li><b>Preferred Contact Via:</b> <%= u.getContactVia() %></li>
            <%
                }
            %>
        </ul>

        <div class="btn-container">
            <form action="index.html" method="get">
                <input type="submit" value="Return">
            </form>
        </div>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>

</body>
</html>
