<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="sidebar.jsp" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>About • Job Portal</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />

    <style>
        :root{
            --sidebar-w:250px;
            --accent1: #191959;
            --accent2:#ff6ec7;
            --bg: #d4d4ea;
            --text:#0f172a;
            --muted: #ffffff;
        }

        html,body{
            margin:0;
            font-family:Inter, system-ui, Roboto, Arial;
            background:var(--bg);
            color:var(--text);
        }

        /* PAGE ANIMATION */
        .content{
            margin-left:var(--sidebar-w);
            padding:28px;
            opacity:0;
            animation: fadeInPage .55s ease-out forwards;
        }

        @media(max-width:600px){
            .content{ margin-left:70px; padding:18px; }
        }

        @keyframes fadeInPage{
            from{ opacity:0; transform:translateY(-15px); }
            to{ opacity:1; transform:translateY(0); }
        }

        /* HERO SECTION */
        .hero{
            background: linear-gradient(135deg,var(--accent2),var(--accent1));
            padding:40px;
            border-radius:16px;
            color:white;
            box-shadow:0 18px 40px rgba(124,77,255,0.18);
            margin-bottom:32px;

            opacity:0;
            transform:translateY(20px);
            animation: heroUp .7s ease-out forwards;
            animation-delay: .12s;
        }

        @keyframes heroUp{
            from{ opacity:0; transform:translateY(35px); }
            to{ opacity:1; transform:translateY(0); }
        }

        .hero h1{
            margin:0;
            font-size:32px;
            font-weight:900;
        }

        .hero p{
            margin-top:10px;
            font-size:17px;
            opacity:.95;
            max-width:700px;
        }

        /* CARD SECTIONS */
        .section{
            background: #bc9df4;
            padding:24px;
            border-radius:14px;
            max-width:980px;
            margin-bottom:28px;
            box-shadow:0 12px 30px rgba(15,23,42,0.07);
            border:1px solid rgba(15,23,42,0.05);

            opacity:0;
            transform:translateY(25px);
            animation: fadeSection .6s ease-out forwards;
        }

        @keyframes fadeSection{
            to{ opacity:1; transform:translateY(0); }
        }

        .section h2{
            margin:0 0 12px;
            font-size:22px;
            font-weight:800;
        }

        .section p{
            color:var(--muted);
            line-height:1.6;
        }

        /* TEAM GRID */
        .team-grid{
            display:grid;
            gap:16px;
            grid-template-columns: repeat(auto-fit, minmax(220px,1fr));
            margin-top:18px;
        }

        .member{
            background:#fafafa;
            padding:16px;
            border-radius:12px;
            text-align:center;
            box-shadow:0 8px 20px rgba(15,23,42,0.05);
            border:1px solid rgba(15,23,42,0.05);

            transition: transform .25s;
        }

        .member:hover{
            transform:translateY(-6px);
        }

        .member img{
            width:80px;
            height:80px;
            border-radius:50%;
            object-fit:cover;
            margin-bottom:10px;
            box-shadow:0 6px 15px rgb(18, 6, 53);
        }

        .member h3{ margin:8px 0 4px; font-size:16px; font-weight:800; }
        .member span{ font-size:13px; color:var(--muted); }

    </style>
</head>

<body>
<div class="content">

    <!-- HERO -->
    <div class="hero">
        <h1>About Our Job Portal</h1>
        <p>
            We are committed to helping job seekers discover opportunities and enabling companies to find top talent.
            Built with modern technologies, our platform delivers speed, clarity, and an elegant browsing experience.
        </p>
    </div>

    <!-- OUR STORY -->
    <div class="section" style="animation-delay:.15s;">
        <h2>Our Story</h2>
        <p>
            The Job Portal began as a simple project aimed at solving one problem:
            making job hunting easier, faster, and more transparent. Today, it has evolved
            into a modern recruitment platform built using **Java, Spring Boot, JSP, and a responsive UI**.
        </p>
        <p>
            We focus on:
            <br>• Clean and smooth UI/UX
            <br>• Fast job postings
            <br>• Easy job applications
            <br>• Real-time job updates
        </p>
    </div>

    <!-- MISSION & VISION -->
    <div class="section" style="animation-delay:.18s;">
        <h2>Mission & Vision</h2>
        <p>
            <strong>Our Mission:</strong> Create a smart and accessible job portal where talent meets opportunity.
        </p>
        <p>
            <strong>Our Vision:</strong> Build a seamless hiring ecosystem powered by speed, design, and powerful tools
            for both job seekers and employers.
        </p>
    </div>

    <!-- TEAM -->
    <div class="section" style="animation-delay:.21s;">
        <h2>Meet Our Team</h2>

        <div class="team-grid">
            <div class="member">
                <img src="https://i.pravatar.cc/150?img=32" />
                <h3>Jawahar</h3>
                <span>Founder & Lead Developer</span>
            </div>

            <div class="member">
                <img src="https://i.pravatar.cc/150?img=15" />
                <h3>Tharindu</h3>
                <span>UI/UX Designer</span>
            </div>

            <div class="member">
                <img src="https://i.pravatar.cc/150?img=48" />
                <h3>Supun</h3>
                <span>Backend Engineer</span>
            </div>

            <div class="member">
                <img src="https://i.pravatar.cc/150?img=67" />
                <h3>Kavindu</h3>
                <span>QA Engineer</span>
            </div>
        </div>

    </div>

</div>
</body>
</html>
