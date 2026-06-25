<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DistributorDashboard.aspx.cs" Inherits="GadgetHubClientAPP.DistributorDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Distributor Dashboard - GadgetHub</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet" />
    <style>
        :root{
            --bg:#0b0b0b;
            --panel:#111418;
            --panel-2:#0e1014;
            --ring:rgba(255,255,255,.10);
            --ring-soft:rgba(255,255,255,.06);
            --blue:#1e90ff;
            --blue-2:#4aa3ff;
            --text:#eaf1ff;
            --muted:#9aa3b2;
            --good:#22c55e;
            --warn:#f59e0b;
            --bad:#ef4444;
            --radius:14px;
            --shadow-md:0 16px 36px rgba(0,0,0,.35);
            --shadow-lg:0 28px 80px rgba(0,0,0,.45);
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0;
            font-family:'Poppins',system-ui,Segoe UI,Roboto,Arial;
            color:var(--text);
            background:
                radial-gradient(1000px 600px at 10% -10%, rgba(30,144,255,.12), transparent 60%),
                radial-gradient(900px 600px at 110% 0%, rgba(74,163,255,.10), transparent 60%),
                var(--bg);
        }

        /* ===== Layout ===== */
        .app{
            display:grid;
            grid-template-columns:260px 1fr;
            grid-template-rows:70px 1fr;
            min-height:100vh;
        }
        .sidebar{
            grid-row:1 / span 2;
            background:linear-gradient(to bottom, var(--panel), var(--panel-2));
            border-right:1px solid var(--ring-soft);
            padding:18px 14px;
        }
        .brand{
            display:flex; align-items:center; gap:12px;
            padding:8px 8px 16px; border-bottom:1px dashed var(--ring-soft); margin-bottom:12px;
        }
        .brand .logo{
            width:40px;height:40px;border-radius:12px;
            display:grid;place-items:center;color:#fff;font-weight:800;
            background:linear-gradient(135deg, var(--blue), var(--blue-2));
            box-shadow:0 10px 26px rgba(30,144,255,.35);
        }
        .brand .title{font-weight:800;letter-spacing:.2px;color:#e7f1ff}

        .nav a{
            display:flex; align-items:center; gap:10px;
            padding:10px 12px; margin:6px 0;
            color:#d7deea; text-decoration:none; border-radius:10px;
            border:1px solid transparent;
        }
        .nav a:hover{background:rgba(255,255,255,.04); border-color:var(--ring-soft)}
        .nav .dot{width:22px;text-align:center;color:var(--blue-2)}

        .topbar{
            display:flex; align-items:center; justify-content:space-between;
            padding:12px 18px; background:rgba(17,20,24,.6);
            backdrop-filter: blur(8px);
            border-bottom:1px solid var(--ring-soft);
            position:sticky; top:0; z-index:5;
        }
        .welcome{font-size:.95rem; color:var(--muted); margin-top:2px}
        .top-actions{display:flex; gap:10px; align-items:center}

        .btn{
            border:none; cursor:pointer; font-weight:700; border-radius:10px;
            padding:10px 14px; transition:transform .02s, opacity .15s, background .2s, border-color .2s;
        }
        .btn:active{transform:translateY(1px)}
        .btn-primary{background:var(--blue); color:#fff}
        .btn-primary:hover{opacity:.93}
        .btn-ghost{background:transparent; color:#e7f1ff; border:1px solid var(--ring-soft)}
        .btn-ghost:hover{background:rgba(255,255,255,.04)}

        .main{padding:22px 22px 40px}

        /* ===== Cards & Inputs ===== */
        .card{
            background:linear-gradient(to bottom, rgba(255,255,255,.02), rgba(255,255,255,.00));
            border:1px solid var(--ring-soft); border-radius:var(--radius);
            box-shadow:var(--shadow-md); padding:16px;
        }

        .section-head{display:flex; align-items:end; justify-content:space-between; margin-bottom:12px}
        .section-head h2{margin:0; font-size:1.28rem}
        .hint{color:var(--muted); font-size:.92rem}

        .grid{
            display:grid; gap:16px;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        }
        .order-card{
            background:rgba(0,0,0,.25); border:1px solid var(--ring-soft); border-radius:12px; padding:14px; box-shadow:var(--shadow-md);
            display:flex; flex-direction:column; gap:10px;
        }
        .order-card h3{margin:0; font-size:1.05rem}
        .meta{color:var(--muted); font-size:.92rem}
        .line{display:flex; flex-wrap:wrap; gap:10px; align-items:center; margin-top:4px}
        .input{
            width:160px; padding:10px; border:1px solid var(--ring); border-radius:10px; font:inherit;
            background:#0f1216; color:var(--text);
            transition:border-color .2s, box-shadow .2s, background .2s;
        }
        .input:focus{
            outline:none; border-color:var(--blue-2);
            box-shadow:0 0 0 3px rgba(30,144,255,.35);
            background:#101419;
        }
        .submit{
            background:var(--blue); color:#fff; border:none; border-radius:10px; padding:10px 14px; font-weight:700; cursor:pointer;
        }
        .submit:hover{opacity:.93}

        /* ===== Tables ===== */
        .table{
            width:100%; border-collapse:separate; border-spacing:0;
            background:rgba(0,0,0,.25);
            border:1px solid var(--ring-soft); border-radius:12px; overflow:hidden; box-shadow:var(--shadow-md);
        }
        .table th, .table td{padding:12px 14px; border-bottom:1px solid var(--ring-soft); text-align:left}
        .table th{
            background:linear-gradient(to right, rgba(30,144,255,.16), rgba(74,163,255,.10));
            color:#e8f2ff; font-weight:700;
        }
        .table tr:last-child td{border-bottom:none}
        .table tr:hover td{background:rgba(255,255,255,.03)}

        .message{font-weight:700; margin-bottom:10px}
        .success{color:var(--good)}
        .error{color:#ff7b7b}

        /* ===== Drawer ===== */
        .drawer{
            position:fixed; right:0; top:0; height:100%; width:min(520px, 95vw);
            background:linear-gradient(to bottom, rgba(255,255,255,.02), rgba(255,255,255,.00));
            border-left:1px solid var(--ring-soft); box-shadow:var(--shadow-lg);
            transform:translateX(100%); transition:transform .25s ease; display:flex; flex-direction:column;
            backdrop-filter: blur(8px);
        }
        .drawer.open{transform:translateX(0)}
        .drawer-head{
            display:flex; align-items:center; justify-content:space-between;
            padding:16px 18px; border-bottom:1px solid var(--ring-soft);
        }
        .drawer-body{padding:18px; overflow:auto}

        /* Responsive */
        @media (max-width:1060px){
            .app{grid-template-columns:1fr; grid-template-rows:70px 1fr}
            .sidebar{display:none}
            .main{padding:16px}
        }
    </style>
    <script>
        function toggleConfirmed() {
            var d = document.getElementById('confirmedDrawer');
            d.classList.toggle('open');
        }
    </script>
</head>
<body>
<form id="form1" runat="server">
    <div class="app">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="brand">
                <div class="logo">GH</div>
                <div class="title">Distributor</div>
            </div>
            <nav class="nav">
                <a href="#"><span class="dot">📋</span> <span>Awaiting Quotes</span></a>
                <a href="#" onclick="toggleConfirmed();return false;"><span class="dot">✅</span> <span>Confirmed Orders</span></a>
            </nav>
        </aside>

        <!-- Topbar -->
        <header class="topbar">
            <div>
                <strong>Gadget Hub • Distributor Dashboard</strong>
                <div class="welcome">Welcome, <asp:Label ID="lblDistributorName" runat="server" Font-Bold="true" /></div>
            </div>
            <div class="top-actions">
                <button type="button" class="btn btn-ghost" onclick="location.href='DistributorLogin.aspx'">Log out</button>
                <button type="button" class="btn btn-primary" onclick="location.reload()">Refresh</button>
            </div>
        </header>

        <!-- Main -->
        <main class="main">
            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

            <!-- Orders needing quotations -->
            <div class="section-head">
                <h2>Orders Awaiting Your Quotation</h2>
                <span class="hint">Submit your best price and delivery time</span>
            </div>

            <div class="grid">
                <asp:Repeater ID="rptOrders" runat="server">
                    <ItemTemplate>
                        <div class="order-card">
                            <h3><%# Eval("ProductName") %></h3>
                            <div class="meta">
                                Qty: <%# Eval("Quantity") %> • Status: <%# Eval("Status") %> • Quotes: <%# Eval("QuotationCount") %>
                            </div>

                            <div class="line">
                                <asp:TextBox ID="txtPrice" runat="server" CssClass="input" placeholder="Price (Rs.)" />
                                <asp:TextBox ID="txtDays" runat="server" CssClass="input" placeholder="Delivery Days" />
                                <asp:Button ID="btnSubmitQuotation" runat="server" Text="Submit"
                                    CommandArgument='<%# Eval("OrderId") %>' CssClass="submit"
                                    OnClick="btnSubmitQuotation_Click" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Confirmed orders table (also available in drawer) -->
            <div class="section-head" style="margin-top:28px">
                <h2>Your Confirmed Orders</h2>
                <span class="hint"><a href="#" onclick="toggleConfirmed();return false;">Open as drawer ↗</a></span>
            </div>

            <asp:Repeater ID="rptPlacedOrders" runat="server">
                <HeaderTemplate>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Product</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>Delivery Days</th>
                                <th>Date Ordered</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("OrderId") %></td>
                        <td><%# Eval("ProductName") %></td>
                        <td><%# Eval("Quantity") %></td>
                        <td>Rs. <%# Eval("ConfirmedPrice", "{0:N2}") %></td>
                        <td><%# Eval("ConfirmedDeliveryDays") %></td>
                        <td><%# Eval("CreatedAt", "{0:yyyy-MM-dd}") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </main>
    </div>

    <!-- Slide-in Drawer for Confirmed Orders -->
    <aside id="confirmedDrawer" class="drawer" aria-label="Confirmed orders drawer">
        <div class="drawer-head">
            <strong>✅ Your Confirmed Orders</strong>
            <button type="button" class="btn btn-ghost" onclick="toggleConfirmed()">Close</button>
        </div>
        <div class="drawer-body">
            <asp:Repeater ID="Repeater1" runat="server">
                <HeaderTemplate>
                    <table class="table" style="box-shadow:none">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Product</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>Delivery Days</th>
                                <th>Date Ordered</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Eval("OrderId") %></td>
                        <td><%# Eval("ProductName") %></td>
                        <td><%# Eval("Quantity") %></td>
                        <td>Rs. <%# Eval("ConfirmedPrice", "{0:N2}") %></td>
                        <td><%# Eval("ConfirmedDeliveryDays") %></td>
                        <td><%# Eval("CreatedAt", "{0:yyyy-MM-dd}") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </aside>
</form>
</body>
</html>
