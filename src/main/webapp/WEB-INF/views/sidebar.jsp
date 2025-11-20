<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<aside class="app-sidebar animated-sidebar">
    <div class="brand fade-in">
        <div class="logo pop-in">JP</div>
        <div class="brand-text">Job Portal</div>
    </div>

    <nav class="menu fade-in">
        <a href="${pageContext.request.contextPath}/home"><span class="ico">🏠</span><span class="label">Home</span></a>
        <a href="${pageContext.request.contextPath}/alljobs"><span class="ico">💼</span><span class="label">All Jobs</span></a>
        <a href="${pageContext.request.contextPath}/addjob"><span class="ico">➕</span><span class="label">Add Job</span></a>
        <a href="${pageContext.request.contextPath}/contact"><span class="ico">✉️</span><span class="label">Contact</span></a>
        <a href="${pageContext.request.contextPath}/about"><span class="ico">ℹ️</span><span class="label">About</span></a>
    </nav>

    <div class="sidebar-footer fade-in">© <%= java.time.Year.now() %> Job Portal</div>
</aside>

<style>
    :root{
        --sidebar-w: 250px;
        --sidebar-w-collapsed: 70px;
        --accent-1: #120635;
        --accent-2: #6f30d8;
        --white: #ffffff;
    }


    .app-sidebar{
        position: fixed;
        left: 0; top: 0; bottom: 0;
        width: var(--sidebar-w);
        padding: 20px 14px;
        background: linear-gradient(180deg,var(--accent-1), #512da8);
        color: var(--white);
        display: flex;
        flex-direction: column;
        border-top-right-radius: 20px;
        border-bottom-right-radius: 20px;
        gap: 45px;
        box-sizing: border-box;
        z-index: 2000;


        animation: slideIn 0.55s cubic-bezier(.16,.84,.44,1);
    }


    @keyframes slideIn {
        0% { transform: translateX(-120%); opacity: 0; }
        100% { transform: translateX(0); opacity: 1; }
    }

    .fade-in {
        animation: fadeIn 0.8s ease forwards;
        opacity: 0;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(12px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .pop-in {
        animation: popIn 0.6s ease-out forwards;
        opacity: 0; transform: scale(0.6);
    }
    @keyframes popIn {
        0% { transform: scale(0.6); opacity:0; }
        100% { transform: scale(1); opacity:1; }
    }


    .brand{ display:flex; align-items:center; gap:20px; }
    .logo{
        width:44px; height:44px; border-radius:10px;
        background: linear-gradient(90deg,var(--accent-2),var(--accent-1));
        display:flex; align-items:center; justify-content:center;
        font-weight:900; font-size:24px;
        color:white;
        box-shadow: 0 8px 22px rgba(0,0,0,0.14);
    }
    .brand-text{ font-weight:900; font-size:20px; }


    .menu{
        display:flex; flex-direction:column; gap:8px;
        animation-delay: 0.25s;
    }
    .menu a{
        display:flex; gap:18px; align-items:center;
        color:var(--white);
        text-decoration:none;
        padding:10px;
        border-radius:10px;
        font-weight:700;
        transition: transform .12s, background .12s;
    }
    .menu a:hover{
        transform: translateX(6px);
        background: rgba(255,255,255,0.07);
    }
    .menu a .ico{ width:26px; text-align:center; font-size:18px; }


    .sidebar-footer{
        margin-top:auto;
        font-size:13px;
        opacity:0.9;
        animation-delay: 0.4s;
    }


    @media(max-width:600px){
        .app-sidebar{
            width: var(--sidebar-w-collapsed);
            padding: 14px;
        }
        .brand-text, .menu a .label, .sidebar-footer{
            display:none;
        }
        .logo{ width:40px; height:40px; font-size:16px; }
    }
</style>
