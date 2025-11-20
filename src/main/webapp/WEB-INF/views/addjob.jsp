<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="sidebar.jsp" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Add Job • Job Portal</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />

    <style>
        :root{
            --sidebar-w:250px;
            --accent1:#7c4dff;
            --accent2:#ff6ec7;
            --bg: #f8f8f8;
            --muted: #ffffff;
        }

        html,body{
            margin:0; padding:0;
            font-family:Inter, system-ui, Roboto, Arial;
            background:var(--bg);
            color:#0f172a;
        }

        .content{
            margin-left:var(--sidebar-w);
            padding:28px;
            box-sizing:border-box;
            opacity:0;
            animation: fadeInPage .6s ease-out forwards;
        }

        @media(max-width:600px){
            .content{ margin-left:70px; padding:18px; }
        }

        @keyframes fadeInPage {
            from { opacity:0; transform:translateY(-15px); }
            to { opacity:1; transform:translateY(0); }
        }

        /* Animated Card */
        .card{
            background: #8b6bf1;
            padding:20px;
            border-radius:14px;
            box-shadow:0 12px 30px rgba(15,23,42,0.06);
            border:1px solid rgba(124,77,255,0.06);
            max-width:900px;

            opacity:0;
            transform:translateY(20px);
            animation: fadeUp .7s ease-out forwards;
            animation-delay:.15s;
        }

        @keyframes fadeUp {
            from { opacity:0; transform:translateY(20px); }
            to { opacity:1; transform:translateY(0); }
        }

        /* Inputs */
        input, textarea{
            width:100%;
            padding:12px;
            border-radius:10px;
            border:1px solid rgba(15,23,42,0.10);
            margin-bottom:14px;
            font-size:15px;
            transition:border .2s, box-shadow .2s;
        }

        input:focus, textarea:focus{
            border-color:var(--accent1);
            outline:none;
            box-shadow:0 0 0 3px rgba(124,77,255,0.15);
        }

        /* Submit button animation */
        .submit{
            background: linear-gradient(90deg,var(--accent2),var(--accent1));
            color:white;
            padding:12px 18px;
            border-radius:10px;
            border:none;
            font-weight:800;
            cursor:pointer;
            font-size:16px;
            transition:transform .2s, box-shadow .2s;
        }

        .submit:hover{
            transform:translateY(-3px);
            box-shadow:0 12px 20px rgba(124,77,255,0.25);
        }
    </style>
</head>

<body>
<div class="content">
    <h1 style="margin-bottom:16px;">Add Job</h1>

    <div class="card">
        <form action="${pageContext.request.contextPath}/addjob" method="post">
            <input type="text" name="title" placeholder="Job title" required />

            <input type="text" name="company" placeholder="Company name" required />

            <input type="email" name="companyEmail"
                   placeholder="Company email (applications will be sent here)"
                   required />

            <textarea name="description" rows="6"
                      placeholder="Job description" required></textarea>

            <button class="submit" type="submit">Create Job</button>
        </form>
    </div>
</div>
</body>
</html>
