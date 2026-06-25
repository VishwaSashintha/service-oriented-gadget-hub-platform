<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DistributorLogin.aspx.cs" Inherits="GadgetHubClientAPP.DistributorLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Distributor Login - GadgetHub</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet" />
    <style>
        :root{
            --bg:#0d0d0d;
            --panel:#111418;
            --ring:rgba(255,255,255,.10);
            --blue:#1e90ff;
            --blue-2:#4aa3ff;
            --text:#f5f7fb;
            --muted:#9aa3b2;
            --radius:14px;
            --shadow:0 24px 60px rgba(0,0,0,.45);
        }
        *{box-sizing:border-box; margin:0; padding:0}
        html,body{height:100%}
        body{
            font-family:'Poppins',system-ui,Segoe UI,Roboto,Arial;
            color:var(--text);
            background:
                radial-gradient(900px 600px at -10% -10%, rgba(30,144,255,.14), transparent 60%),
                radial-gradient(900px 600px at 110% 0%, rgba(74,163,255,.10), transparent 60%),
                var(--bg);
            display:flex; align-items:center; justify-content:center;
            padding:24px;
        }

        .card{
            width:100%; max-width:460px;
            background:linear-gradient(to bottom, rgba(255,255,255,.04), rgba(255,255,255,.02));
            border:1px solid var(--ring);
            border-radius:var(--radius);
            box-shadow:var(--shadow);
            padding:28px 26px 30px;
            backdrop-filter: blur(6px);
        }

        .brand{
            display:flex; flex-direction:column; align-items:center; gap:10px; margin-bottom:12px;
        }
        .logo{
            width:92px; height:92px; border-radius:18px;
            background:linear-gradient(135deg, var(--blue), var(--blue-2));
            display:grid; place-items:center; font-weight:800; font-size:1.6rem; color:#fff;
            box-shadow:0 14px 36px rgba(30,144,255,.35);
        }
        .brand h1{ margin:0; font-size:1.9rem; font-weight:800; letter-spacing:.3px; }

        .subtitle{
            text-align:center; margin:4px 0 18px; font-size:.96rem; color:var(--muted);
        }

        label{ display:block; margin:12px 0 6px; font-weight:600; }
        .textbox{
            width:100%; padding:12px;
            border:1px solid var(--ring); border-radius:12px;
            background:#0f1216; color:var(--text); font-size:1rem; outline:none;
            transition:border-color .2s, box-shadow .2s, background .2s;
        }
        .textbox:focus{
            border-color:var(--blue-2);
            box-shadow:0 0 0 3px rgba(30,144,255,.35);
            background:#101419;
        }

        .login-button{
            width:100%; margin-top:16px; padding:12px 16px;
            border:none; border-radius:12px;
            background:var(--blue); color:#fff;
            font-weight:700; font-size:1rem; cursor:pointer; transition:opacity .2s, transform .02s;
        }
        .login-button:hover{ opacity:.94; }
        .login-button:active{ transform:translateY(1px); }

        #lblMessage{
            display:block; margin:8px 0 2px; color:#ff7b7b; font-weight:700; text-align:center;
        }

        .footer{
            margin-top:14px; text-align:center; font-size:.95rem; color:var(--muted);
        }
        .footer a{ color:var(--blue-2); font-weight:700; text-decoration:none; }
        .footer a:hover{ text-decoration:underline; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card" role="main" aria-label="Distributor login form">
            <div class="brand">
                <div class="logo">GH</div>
                <h1>Distributor Portal</h1>
            </div>
            <p class="subtitle">Sign in to manage quotations and fulfill orders</p>

            <asp:Label ID="lblMessage" runat="server" />

            <label for="txtDistributorName">Distributor Name</label>
            <asp:TextBox ID="txtDistributorName" runat="server" CssClass="textbox" placeholder="Enter your distributor name" />

            <label for="txtPassword">Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="textbox" placeholder="Enter your password" />

            <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="login-button" OnClick="btnLogin_Click" />

            <div class="footer">
                Need help? <a href="mailto:support@gadgethub.lk">Contact support</a>
            </div>
        </div>
    </form>
</body>
</html>
