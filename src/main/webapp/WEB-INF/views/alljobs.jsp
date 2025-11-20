<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="sidebar.jsp" %>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>All Jobs • Job Portal</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />

    <style>
        :root{
            --sidebar-w:250px;
            --muted: #010e25;
            --accent1:#7c4dff;
            --accent2:#ff6ec7;
            --bg:#f3f6fb;
            --card-bg:#ffffff;
            --radius:12px;
        }

        html,body{
            margin:0;
            font-family:Inter,system-ui,Roboto,Arial;
            background:var(--bg);
            color:#0f172a;
        }

        .content{
            margin-left:var(--sidebar-w);
            padding:28px;
        }
        @media(max-width:900px){
            .content{ margin-left:70px; padding:18px; }
        }

        /* Topbar */
        .topbar{
            display:flex; justify-content:space-between; align-items:center;
            margin-bottom:18px; gap:12px;
            opacity:0; transform:translateY(-10px);
            animation: slideInTop .55s ease-out forwards;
        }
        @keyframes slideInTop{ from{opacity:0;transform:translateY(-10px);} to{opacity:1;transform:none;} }

        .select,.input{
            padding:10px 12px;
            border-radius:10px;
            border:1px solid rgba(15,23,42,0.06);
            background:#fff;
        }

        .btn-primary{
            background:linear-gradient(90deg,var(--accent2),var(--accent1));
            color:#fff; padding:10px 14px;
            border:none; border-radius:10px;
            font-weight:800; cursor:pointer;
        }

        .grid{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(300px,1fr));
            gap:18px;
        }

        .job-card{
            background:var(--card-bg);
            padding:18px;
            border-radius:var(--radius);
            box-shadow:0 12px 30px rgba(15,23,42,0.06);
            border:1px solid rgba(15,23,42,0.04);
            animation:fadeUp .6s ease-out forwards;
            opacity:0; transform:translateY(20px);
        }
        @keyframes fadeUp{ to{opacity:1;transform:none;} }

        .job-card h3{
            margin:0; font-size:18px;
        }
        .company{ color:var(--muted); margin-bottom:10px; font-weight: bold}

        .desc{
            color:#334155; line-height:1.45;
            overflow:hidden;
            display:-webkit-box;
            -webkit-line-clamp:4;
            -webkit-box-orient:vertical;
            margin-bottom:10px;
        }

        .card-footer{
            display:flex; justify-content:space-between;
            align-items:center; gap:10px;
        }

        .apply-btn{
            background:linear-gradient(90deg,var(--accent2),var(--accent1));
            color:#fff; padding:8px 14px;
            border:none; border-radius:10px;
            font-weight:800; cursor:pointer;
        }

        .see-btn{
            background:#fff;
            color:var(--accent1);
            border:1px solid rgba(124,77,255,0.15);
            padding:8px 12px;
            border-radius:10px;
            cursor:pointer; font-weight:800;
        }


        /*  MODAL POPUP */

        .modal-overlay{
            position:fixed; inset:0;
            background:rgba(0,0,0,0.55);
            display:none;
            align-items:center;
            justify-content:center;
            z-index:2000;
            animation:fadeIn .3s ease-out;
        }
        @keyframes fadeIn{ from{opacity:0;} to{opacity:1;} }

        .modal-box{
            width:95%; max-width:460px;
            background:#fff;
            padding:24px;
            border-radius:14px;
            box-shadow:0 20px 40px rgba(0,0,0,0.25);
            animation:popIn .3s ease-out;
            position:relative;
        }
        @keyframes popIn{ from{transform:scale(.85);opacity:0;} to{transform:scale(1);opacity:1;} }

        .modal-close{
            position:absolute;
            right:14px; top:12px;
            background:none; border:none;
            font-size:22px; font-weight:900;
            cursor:pointer; color:#333;
        }

        .modal-box label{
            font-weight:700; font-size:13px;
            margin-bottom:6px; display:block; color:#111827;
        }

        .modal-box input,
        .modal-box textarea{
            width:100%; padding:12px;
            border-radius:10px;
            border:1px solid #d1d5db;
            margin-bottom:14px;
            font-size:14px;
        }

        .modal-box textarea{
            min-height:110px;
            resize:vertical;
        }

        .modal-box input:focus,
        .modal-box textarea:focus{
            border-color:var(--accent1);
            box-shadow:0 0 0 3px rgba(124,77,255,0.20);
            outline:none;
        }

        .send-btn{
            width:100%;
            background:linear-gradient(90deg,var(--accent2),var(--accent1));
            color:#fff; padding:12px;
            border:none; border-radius:10px;
            cursor:pointer; font-weight:800;
        }
    </style>
</head>

<body>
<div class="content">

    <!-- TOPBAR -->
    <div class="topbar">
        <h2>All Jobs</h2>

        <form action="${pageContext.request.contextPath}/alljobs" method="get" class="filter-form">
            <select name="company" class="select">
                <option value="">All companies</option>
                <c:forEach var="c" items="${companies}">
                    <option value="${c}">${c}</option>
                </c:forEach>
            </select>

            <input type="text" name="title" class="input" placeholder="Role or title" />
            <button type="submit" class="btn-primary">Search</button>
        </form>
    </div>


    <!-- ALL JOBS GRID -->
    <div id="jobsGrid" class="grid">

        <c:if test="${empty jobs}">
            <div class="empty">No jobs found.</div>
        </c:if>

        <c:forEach var="job" items="${jobs}">
            <div class="job-card"
                 data-title="${fn:toLowerCase(job.title)}"
                 data-company="${fn:toLowerCase(job.company)}">

                <h3>${job.title}</h3>
                <div class="company">${job.company}</div>

                <div class="desc" id="desc-${job.id}">
                        ${job.description}
                </div>

                <div class="card-footer">
                    <button class="apply-btn"
                            onclick="openModal('${job.id}')">
                        Apply
                    </button>

                    <button class="see-btn"
                            onclick="toggleDesc('desc-${job.id}', this)">
                        See more
                    </button>
                </div>
            </div>
        </c:forEach>

    </div>
</div>



<div id="applyModal" class="modal-overlay">
    <div class="modal-box">

        <button class="modal-close" onclick="closeModal()">✕</button>

        <h3 style="margin-top:0; font-size:20px; font-weight:800;">Apply for Job</h3>

        <form id="applyForm"
              action="${pageContext.request.contextPath}/apply"
              method="post" enctype="multipart/form-data">

            <input type="hidden" name="jobId" id="modalJobId" />

            <label>Your name</label>
            <input type="text" name="name" placeholder="Full name" required />

            <label>Your email</label>
            <input type="email" name="email" placeholder="email@example.com" required />

            <label>Cover letter</label>
            <textarea name="coverLetter" placeholder="Write something..."></textarea>

            <label>Upload CV (pdf/doc)</label>
            <input type="file" name="cv" accept=".pdf,.doc,.docx" />

            <button class="send-btn" type="submit">Send Application</button>
        </form>
    </div>
</div>


<script>
    function openModal(jobId){
        document.getElementById("modalJobId").value = jobId;
        document.getElementById("applyModal").style.display = "flex";
        document.body.style.overflow = "hidden";
    }

    function closeModal(){
        document.getElementById("applyModal").style.display = "none";
        document.body.style.overflow = "auto";
    }

    // close modal when clicking outside
    document.getElementById("applyModal").addEventListener("click", function(e){
        if(e.target === this){ closeModal(); }
    });

    function toggleDesc(id, btn){
        const el = document.getElementById(id);
        if(el.style.webkitLineClamp === "unset"){
            el.style.webkitLineClamp = "4";
            el.style.maxHeight = "90px";
            btn.textContent = "See more";
        } else {
            el.style.webkitLineClamp = "unset";
            el.style.maxHeight = "1000px";
            btn.textContent = "See less";
        }
    }
</script>

</body>
</html>
