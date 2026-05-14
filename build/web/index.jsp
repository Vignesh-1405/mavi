<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>MaVi Solution</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <!-- ICONS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body { font-family: 'Inter', sans-serif; }

        .gradient-text {
            background: linear-gradient(90deg, #2E7CF6, #00C6FF, #42E695);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .glow-btn {
            background: linear-gradient(90deg, #42E695, #2E7CF6);
            padding: 12px 28px;
            border-radius: 10px;
        }

        .card {
            background: rgba(255,255,255,0.03);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 20px;
            padding: 25px;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 0 20px rgba(46,124,246,0.2);
        }

        .pillar-box {
            background: rgba(255,255,255,0.03);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 25px;
            padding: 40px;
        }

        .pillar-item {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
        }

        .icon-box {
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
        }

        .blue { background: rgba(46,124,246,0.2); }
        .cyan { background: rgba(0,198,255,0.2); }
        .green { background: rgba(66,230,149,0.2); }
    </style>
</head>

<body class="bg-[#050B14] text-white">

<!-- NAVBAR -->
<div class="flex justify-between px-16 py-6">
    <h1 class="text-green-400 text-2xl font-bold">MaVi</h1>
    <div class="space-x-8">
        <a href="#">Home</a>
        <a href="#">About</a>
        <a href="#">Services</a>
        <a href="login.jsp">Login</a>
    </div>
</div>

<!-- HERO -->
<div class="px-16 py-24 max-w-6xl">
    <h1 class="text-6xl font-bold">
        We help startups achieve <span class="gradient-text">99.99%</span><br>
        <span class="gradient-text">uptime</span>
    </h1>

    <p class="text-gray-400 mt-6">
        Ultra-fast, secure and scalable platforms.
    </p>
</div>

<!-- SRE PILLARS -->
<div class="px-16 py-16">
    <div class="pillar-box">

        <h2 class="text-2xl mb-10">SRE PILLARS</h2>

        <div class="pillar-item">
            <div class="icon-box blue"><i class="fas fa-robot"></i></div>
            <div>
                <h3>AUTOMATED OPERATIONS</h3>
                <p class="text-gray-400 text-sm">Automation driven systems</p>
            </div>
        </div>

        <div class="pillar-item">
            <div class="icon-box cyan"><i class="fas fa-network-wired"></i></div>
            <div>
                <h3>SCALABLE ARCHITECTURE</h3>
                <p class="text-gray-400 text-sm">Scale without limits</p>
            </div>
        </div>

        <div class="pillar-item">
            <div class="icon-box green"><i class="fas fa-clock"></i></div>
            <div>
                <h3>MAXIMUM UPTIME</h3>
                <p class="text-gray-400 text-sm">Always available</p>
            </div>
        </div>

    </div>
</div>

<!-- MISSION -->
<div class="px-16 py-24 flex justify-center">
    <div class="max-w-4xl">

        <h2 class="text-5xl mb-8">MISSION OVERVIEW</h2>

        <p class="text-gray-300 italic border-l-4 border-blue-500 pl-6">
            Building high performance systems for startups and enterprises.
        </p>

    </div>
</div>

<!-- OUR GOALS -->
<div class="px-16 py-24">

    <h2 class="text-5xl mb-10">OUR GOALS</h2>

    <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">

        <div class="card">
            <i class="fas fa-eye mb-3"></i>
            <h3>Monitoring</h3>
            <p class="text-gray-400 text-sm">Real-time insights</p>
        </div>

        <div class="card">
            <i class="fas fa-bell-slash mb-3"></i>
            <h3>Incident Management</h3>
            <p class="text-gray-400 text-sm">24/7 alerts</p>
        </div>

        <div class="card">
            <i class="fas fa-code-branch mb-3"></i>
            <h3>Infrastructure</h3>
            <p class="text-gray-400 text-sm">IaC systems</p>
        </div>

        <div class="card">
            <i class="fas fa-bolt mb-3"></i>
            <h3>Performance</h3>
            <p class="text-gray-400 text-sm">Speed optimized</p>
        </div>

        <div class="card">
            <i class="fas fa-cloud mb-3"></i>
            <h3>Scaling</h3>
            <p class="text-gray-400 text-sm">Auto scaling</p>
        </div>

        <div class="card text-center">
            <i class="fas fa-microchip mb-3"></i>
            <p class="text-gray-500">Future Engineering</p>
        </div>

    </div>
</div>

<!-- LOGIN CTA -->
<div class="text-center py-20">
    <h2 class="text-3xl mb-4">Get Started</h2>
    <a href="login.jsp">
        <button class="glow-btn">Login</button>
    </a>
</div>

</body>
</html>