<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="sidebar.jsp" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Home • Job Portal</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />

    <style>
        :root{
            --sidebar-w: 250px;
            --muted: #131212;
            --accent1: #100a23;
            --accent2: #4224af;
            --bg: #f7f9fc;
        }

        html,body{
            height:100%; margin:0;
            font-family:Inter, system-ui, Roboto, Arial;
            background:var(--bg); color:#0f172a;
        }


        .content {
            margin-left: var(--sidebar-w);
            padding: 32px;
        }
        @media(max-width:600px){
            .content { margin-left: 70px; padding:18px; }
        }


        .hero{
            display:flex; justify-content:space-between; gap:18px; align-items:center;
            background: linear-gradient(135deg,var(--accent2),var(--accent1));
            color: #d8cfed; padding:28px; border-radius:14px;
            box-shadow:0 12px 40px rgba(16,24,40,0.06);

            opacity:0;
            transform:translateY(-20px);
            animation: heroFade 0.8s ease-out forwards;
        }
        @keyframes heroFade {
            from { opacity:0; transform:translateY(-20px); }
            to { opacity:1; transform:translateY(0); }
        }

        .hero h1{ font-size:26px; font-weight:800; margin:0; }
        .hero p{ margin-top:6px; opacity:0.95; max-width:640px; font-weight:600 }

        .controls{ display:flex; gap:12px; margin-top:14px; align-items:center; }
        .search{ padding:10px 12px; border-radius:10px; border:1px solid rgba(15,23,42,0.12); min-width:220px; }

        .btn-primary{
            background:white; color:#512da8; padding:10px 14px;
            border-radius:12px; font-weight:800; text-decoration:none;
            box-shadow: 0 8px 24px rgba(255, 255, 255, 0.18);
            transition: all .25s ease;
        }
        .btn-primary:hover{ transform:translateY(-3px); box-shadow:0 10px 30px rgb(255, 255, 255); }


        .recent-grid{
            margin-top:22px;
            display:grid;
            grid-template-columns: repeat(3,1fr);
            gap:18px;
        }
        @media(max-width:1100px){ .recent-grid{ grid-template-columns:repeat(2,1fr);} }
        @media(max-width:700px){ .recent-grid{ grid-template-columns:1fr;} }


        .card{
            background: #6d6dd1;
            border-radius:12px;
            padding:16px;
            min-height:210px;
            display:flex;
            flex-direction:column;
            gap:10px;
            box-shadow:0 10px 30px rgba(15,23,42,0.06);
            border:1px solid rgba(15,23,42,0.04);
            cursor:pointer;

            opacity:0;
            transform:translateY(22px);
            animation: fadeUp .7s ease-out forwards;
        }

        /* Stagger animation */
        .card:nth-child(1){ animation-delay:0.10s; }
        .card:nth-child(2){ animation-delay:0.18s; }
        .card:nth-child(3){ animation-delay:0.26s; }
        .card:nth-child(4){ animation-delay:0.34s; }
        .card:nth-child(5){ animation-delay:0.42s; }
        .card:nth-child(6){ animation-delay:0.50s; }

        @keyframes fadeUp {
            from { opacity:0; transform:translateY(22px); }
            to { opacity:1; transform:translateY(0); }
        }


        .card:hover{
            transform:translateY(-6px);
            box-shadow:0 18px 40px rgba(0,0,0,0.12);
            transition:all .25s ease;
        }

        .card h3{ margin:0; font-size:18px; color: black }
        .company{font-size:15px; color: #0a0125
        }


        .desc{
            color: #ffffff;
            line-height:1.45;
            overflow:hidden;
            max-height:68px;
            transition:max-height .45s ease-out;
        }

        .card-footer{
            margin-top:auto;
            display:flex;
            justify-content:space-between;
            align-items:center;
        }

        .see-more{
            background:none; border:none;
            color:var(--accent1); font-weight:800;
            cursor:pointer; padding:6px;
            transition:color .2s ease;
        }
        .see-more:hover{ color: #d6ccf3; }

        .tag{
            background:linear-gradient(90deg,var(--accent2),var(--accent1));
            color: #ffffff; padding:6px 10px;
            border-radius:20px; font-weight:800; font-size:12px;
            transition:transform .2s;
            text-decoration: none
        }
        .tag:hover{ transform:scale(1.08); }
    </style>
</head>
<body>

<div class="content">

    <!-- HERO -->
    <section class="hero">
        <div>
            <h1>Find your next role</h1>
            <p>Latest job posts, quick apply and a clean animated UI for an amazing experience.</p>

            <div class="controls">
                <a class="btn-primary" href="${pageContext.request.contextPath}/alljobs">Browse Jobs</a>
                <input id="homeSearch" class="search" type="search" placeholder="Search title or company..." />
                <button class="btn-primary" onclick="filterRecent()">Filter</button>
            </div>
        </div>
    </section>

    <h2 style="margin-top:22px; font-size:18px; font-weight:800;">Recently Added Jobs</h2>

    <div id="recentGrid" class="recent-grid">

        <c:if test="${empty recentJobs}">
            <div style="grid-column:1/-1;padding:24px;text-align:center;color:#ebecf1">No recent jobs found.</div>
        </c:if>

        <c:forEach var="job" items="${recentJobs}" varStatus="s">
            <c:if test="${s.index lt 6}">
                <article class="card" data-title="${job.title}" data-company="${job.company}">
                    <div>
                        <h3>${job.title}</h3>
                        <div class="company">${job.company}</div>
                    </div>

                    <div class="desc" id="desc-${job.id}">${job.description}</div>

                    <div class="card-footer">
                        <button class="see-more" onclick="toggleDesc('desc-${job.id}', this)">See more</button>
                        <a class="tag" href="${pageContext.request.contextPath}/alljobs#job-${job.id}">View</a>
                    </div>
                </article>
            </c:if>
        </c:forEach>

    </div>
</div>

<script>


    function filterRecent() {
        const q = document.getElementById('homeSearch').value.trim().toLowerCase();

        document.querySelectorAll('#recentGrid .card').forEach(card => {
            const t = card.dataset.title.toLowerCase();
            const c = card.dataset.company.toLowerCase();

            const match = (!q || t.includes(q) || c.includes(q));

            if (match) {
                // fade-in
                card.style.display = "flex";
                setTimeout(() => {
                    card.style.opacity = "1";
                    card.style.transform = "translateY(0) scale(1)";
                }, 10);
            } else {
                // fade-out then hide
                card.style.opacity = "0";
                card.style.transform = "translateY(10px) scale(0.92)";
                setTimeout(() => { card.style.display = "none"; }, 250);
            }
        });
    }

    /* Smooth Expand Description */
    function toggleDesc(id, btn){
        const el = document.getElementById(id);
        if(!el) return;

        if(el.style.maxHeight === "68px" || !el.style.maxHeight){
            el.style.maxHeight = "500px";
            btn.textContent = "See less";
        } else {
            el.style.maxHeight = "68px";
            btn.textContent = "See more";
        }
    }

</script>


</body>
</html>
