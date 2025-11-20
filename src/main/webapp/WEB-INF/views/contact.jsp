<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="sidebar.jsp" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Contact • Job Portal</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />

    <style>
        :root{
            --sidebar-w:250px;
            --accent: #492eea;
            --bg: #d6e4f1;
            --muted: #fdfdfd;
        }

        html,body{
            margin:0;
            font-family:Inter, system-ui, Roboto, Arial;
            background:var(--bg);
            color:#0f172a;
        }


        .content{
            margin-left:var(--sidebar-w);
            padding:28px;
            box-sizing:border-box;
            opacity:0;
            animation: fadePage .55s ease-out forwards;
        }

        @media(max-width:600px){
            .content{ margin-left:70px; padding:18px; }
        }

        @keyframes fadePage{
            from{ opacity:0; transform:translateY(-12px); }
            to{ opacity:1; transform:translateY(0); }
        }


        .card{
            background: #7e5be8;
            padding:22px;
            border-radius:14px;
            max-width:760px;
            box-shadow:0 12px 30px rgba(15,23,42,0.06);
            border:1px solid rgba(15,23,42,0.05);

            opacity:0;
            transform:translateY(22px);
            animation: fadeUp .65s ease-out forwards;
            animation-delay:.12s;
        }

        @keyframes fadeUp{
            from{ opacity:0; transform:translateY(25px); }
            to{ opacity:1; transform:translateY(0); }
        }


        input, textarea{
            width:100%;
            padding:12px;
            border-radius:10px;
            border:1px solid rgba(15,23,42,0.12);
            margin-bottom:14px;
            font-size:15px;
            transition:border .2s, box-shadow .2s;
        }

        input:focus, textarea:focus{
            border-color:var(--accent);
            box-shadow:0 0 0 3px rgb(114, 69, 243);
            outline:none;
        }


        .send{
            background:var(--accent);
            color:white;
            padding:12px 16px;
            border-radius:10px;
            border:none;
            font-weight:800;
            cursor:pointer;
            font-size:15px;
            transition: transform .2s, box-shadow .2s;
        }

        .send:hover{
            transform:translateY(-3px);
            box-shadow:0 14px 24px rgb(18, 6, 53);
        }


        .success-message{
            margin-top:12px;
            color: #00a81f;
            font-weight:800;
            opacity:0;
            animation: fadeSuccess .4s ease-out forwards;
        }

        @keyframes fadeSuccess{
            from{ opacity:0; transform:translateY(6px); }
            to{ opacity:1; transform:translateY(0); }
        }
    </style>
</head>

<body>
<div class="content">
    <h1>Contact Us</h1>

    <div class="card">
        <form action="${pageContext.request.contextPath}/contact" method="post">

            <input type="text" name="name" placeholder="Your name" required />
            <input type="email" name="email" placeholder="Your email" required />
            <textarea name="message" rows="6" placeholder="Message" required></textarea>

            <button class="send" type="submit">Send</button>

            <c:if test="${not empty success}">
                <div class="success-message">${success}</div>
            </c:if>

        </form>
    </div>
</div>
</body>
</html>
