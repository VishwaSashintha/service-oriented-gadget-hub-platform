<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClientLogin.aspx.cs" Inherits="GadgetHubClientAPP.ClientLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Client Login - GadgetHub</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --bg-black: #0d0d0d;
            --blue: #1e90ff;
            --blue-light: #4aa3ff;
            --text-light: #fefefe;
            --radius: 14px;
            --shadow: 0 20px 60px rgba(0,0,0,.5);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }

        html, body {
            height: 100%;
            font-family: 'Poppins', sans-serif;
            background: var(--bg-black);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .auth-card {
            width: 100%;
            max-width: 420px;
            background: #111;
            border-radius: var(--radius);
            padding: 30px 28px;
            box-shadow: var(--shadow);
        }

        .brand {
            text-align: center;
            margin-bottom: 20px;
        }
        .brand h1 {
            color: var(--blue-light);
            font-size: 2rem;
            font-weight: 700;
        }

        .subtitle {
            text-align: center;
            color: #bbb;
            font-size: 0.95rem;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin: 12px 0 6px;
            font-weight: 600;
            color: var(--text-light);
        }

        .textbox {
            width: 100%;
            padding: 12px;
            border: 1px solid #333;
            border-radius: var(--radius);
            background: #1a1a1a;
            font-size: 1rem;
            color: var(--text-light);
            outline: none;
            transition: border-color .2s, box-shadow .2s;
        }
        .textbox:focus {
            border-color: var(--blue-light);
            box-shadow: 0 0 0 3px rgba(30,144,255,.4);
        }

        .login-button {
            width: 100%;
            margin-top: 16px;
            padding: 12px;
            border: none;
            border-radius: var(--radius);
            background: var(--blue);
            color: white;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: background .2s;
        }
        .login-button:hover {
            background: var(--blue-light);
        }

        #lblMessage {
            display: block;
            margin: 8px 0;
            color: #ff4d4d;
            font-weight: 600;
            text-align: center;
        }

        .footer {
            text-align: center;
            margin-top: 18px;
            font-size: .95rem;
            color: #bbb;
        }
        .footer a {
            color: var(--blue-light);
            font-weight: 700;
            text-decoration: none;
        }
        .footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-card" role="main" aria-label="Login form">
            <div class="brand">
                <h1>Gadget Hub</h1>
            </div>
            <p class="subtitle">Login to access your dashboard</p>

            <asp:Label ID="lblMessage" runat="server" />

            <label for="txtUsername">Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox" placeholder="Enter your username" />

            <label for="txtPassword">Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="textbox" placeholder="Enter your password" />

            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="login-button" OnClick="btnLogin_Click" />

            <div class="footer">
                Don’t have an account? <a href="ClientRegister.aspx">Create one</a>
            </div>
        </div>
    </form>
</body>
</html>
