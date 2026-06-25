<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClientRegister.aspx.cs" Inherits="GadgetHubClientAPP.ClientRegister" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register - GadgetHub</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --bg-black: #0b0b0b;
            --blue: #1e90ff;
            --blue-light: #4aa3ff;
            --text-light: #f8f8f8;
            --muted: #a0a0a0;
            --radius: 14px;
            --shadow: 0 20px 60px rgba(0,0,0,.5);
        }

        * { box-sizing: border-box; }

        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Poppins', system-ui, sans-serif;
            background: var(--bg-black);
            color: var(--text-light);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .auth-card {
            background: #121212;
            padding: 32px;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            width: 100%;
            max-width: 450px;
            border: 1px solid rgba(30, 144, 255, 0.4);
            animation: fadeIn 0.6s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .brand {
            text-align: center;
            margin-bottom: 20px;
        }
        .brand img {
            width: 90px;
            height: 90px;
            object-fit: contain;
            border-radius: 50%;
            border: 2px solid var(--blue);
            padding: 4px;
        }
        .brand h1 {
            margin: 10px 0 0;
            font-size: 1.8rem;
            color: var(--blue);
        }

        .subtitle {
            text-align: center;
            font-size: 0.95rem;
            color: var(--muted);
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            color: var(--blue);
            display: block;
            margin: 12px 0 6px;
        }

        .textbox {
            width: 100%;
            padding: 12px;
            border-radius: var(--radius);
            border: 1px solid #333;
            background: #0e0e0e;
            color: var(--text-light);
            font-size: 1rem;
            outline: none;
            transition: border-color .2s, box-shadow .2s;
        }
        .textbox:focus {
            border-color: var(--blue);
            box-shadow: 0 0 0 3px rgba(30, 144, 255, 0.3);
        }

        .register-button {
            width: 100%;
            padding: 12px;
            border-radius: var(--radius);
            border: none;
            background: linear-gradient(45deg, var(--blue), var(--blue-light));
            color: #fff;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            margin-top: 18px;
            transition: transform .1s, filter .2s;
        }
        .register-button:hover {
            filter: brightness(1.1);
        }
        .register-button:active {
            transform: scale(0.98);
        }

        #lblMessage {
            display: block;
            margin: 8px 0;
            font-weight: 600;
            text-align: center;
            color: #ff4d4d;
        }

        .footer {
            text-align: center;
            margin-top: 14px;
            font-size: 0.9rem;
        }
        .footer a {
            color: var(--blue);
            text-decoration: none;
            font-weight: 600;
        }
        .footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auth-card">
            <div class="brand">
                
                <h1>Gadget Hub</h1>
            </div>
            <p class="subtitle">Sign up to explore and order the latest gadgets</p>

            <asp:Label ID="lblMessage" runat="server" />

            <label for="txtUsername">Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox" placeholder="Enter your username" />

            <label for="txtPassword">Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="textbox" placeholder="Enter your password" />

            <label for="txtConfirmPassword">Confirm Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="textbox" placeholder="Re-enter your password" />

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="register-button" OnClick="btnRegister_Click" />

            <div class="footer">
                Already have an account? <a href="ClientLogin.aspx">Log in</a>
            </div>
        </div>
    </form>
</body>
</html>
