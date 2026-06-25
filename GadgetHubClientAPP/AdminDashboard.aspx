<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="GadgetHubClientAPP.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - GadgetHub</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet" />
    <style>
        :root{
            --bg:#0b0b0b;
            --panel:#111418;
            --panel-2:#0e1014;
            --ring:rgba(255,255,255,.08);
            --blue:#1e90ff;
            --blue-2:#4aa3ff;
            --text:#f5f7fb;
            --muted:#9aa3b2;
            --success:#22c55e;
            --danger:#ef4444;
            --warning:#f59e0b;
            --radius:14px;
            --shadow-md:0 14px 28px rgba(0,0,0,.35);
            --shadow-lg:0 30px 80px rgba(0,0,0,.45);
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0;
            font-family:'Poppins', system-ui, Segoe UI, Roboto, Arial;
            color:var(--text);
            background:
                radial-gradient(1000px 600px at 10% -10%, rgba(30,144,255,.12), transparent 60%),
                radial-gradient(900px 600px at 110% 0%, rgba(74,163,255,.10), transparent 60%),
                var(--bg);
        }

        /* ===== Layout ===== */
        .app{
            min-height:100vh;
            display:grid;
            grid-template-columns: 260px 1fr;
            grid-template-rows: 70px 1fr;
        }
        .sidebar{
            grid-row:1 / span 2;
            background:linear-gradient(to bottom, var(--panel), var(--panel-2));
            border-right:1px solid var(--ring);
            padding:18px 14px;
        }
        .brand{
            display:flex; align-items:center; gap:10px;
            padding:6px 8px 16px; border-bottom:1px dashed var(--ring); margin-bottom:14px;
        }
        .brand .logo{
            width:38px;height:38px;border-radius:12px;
            background:linear-gradient(135deg, var(--blue), var(--blue-2));
            display:grid;place-items:center;font-weight:800;color:#fff;
            box-shadow:0 8px 22px rgba(30,144,255,.35);
        }
        .brand .title{font-weight:800;letter-spacing:.2px;color:#e7f1ff}

        .nav a{
            display:flex; align-items:center; gap:10px;
            padding:10px 12px; margin:6px 0;
            color:#d7deea; text-decoration:none; border-radius:10px;
            border:1px solid transparent;
        }
        .nav a:hover{background:rgba(255,255,255,.03); border-color:var(--ring)}
        .nav .dot{font-size:1.1rem; width:22px; text-align:center; color:var(--blue-2)}

        .topbar{
            display:flex; align-items:center; justify-content:space-between;
            padding:12px 18px; background:rgba(17,20,24,.6);
            backdrop-filter: blur(8px);
            border-bottom:1px solid var(--ring);
            position:sticky; top:0; z-index:5;
        }
        .topbar .title{font-weight:800; letter-spacing:.3px}
        .top-actions{display:flex; gap:10px; align-items:center}

        .btn{
            border:none; cursor:pointer; font-weight:700; border-radius:10px;
            padding:10px 14px; transition:transform .02s, opacity .15s, background .2s, border-color .2s;
        }
        .btn:active{transform:translateY(1px)}
        .btn-primary{background:var(--blue); color:#fff}
        .btn-primary:hover{opacity:.92}
        .btn-ghost{background:transparent; color:#e7f1ff; border:1px solid var(--ring)}
        .btn-ghost:hover{background:rgba(255,255,255,.04)}

        .main{padding:22px 22px 40px}

        /* ===== Cards / Tables ===== */
        .card{
            background:linear-gradient(to bottom, rgba(255,255,255,.02), rgba(255,255,255,.00));
            border:1px solid var(--ring); border-radius:var(--radius);
            box-shadow:var(--shadow-md); padding:16px;
        }

        .section-head{display:flex; align-items:end; justify-content:space-between; margin-bottom:14px}
        .section-head h2{margin:0; font-size:1.28rem}
        .hint{color:var(--muted); font-size:.92rem}

        .table{
            width:100%; border-collapse:separate; border-spacing:0;
            background:rgba(0,0,0,.25);
            border:1px solid var(--ring); border-radius:12px; overflow:hidden; box-shadow:var(--shadow-md);
        }
        .table th, .table td{padding:12px 14px; border-bottom:1px solid var(--ring); text-align:left}
        .table th{
            background:linear-gradient(to right, rgba(30,144,255,.16), rgba(74,163,255,.10));
            color:#e8f2ff; font-weight:700;
        }
        .table tr:last-child td{border-bottom:none}
        .table tr:hover td{background:rgba(255,255,255,.03)}

        .message{font-weight:700; color:#ff7b7b; margin-bottom:10px}

        .btn-mini{
            padding:7px 12px; border-radius:8px; border:none; font-weight:700; cursor:pointer;
        }
        .btn-view{background:var(--blue); color:#fff}
        .btn-view:hover{opacity:.92}
        .btn-delete{background:var(--danger); color:#fff}
        .btn-delete:hover{opacity:.92}
        .btn-close{background:#2a2f39; color:#fff; border:1px solid var(--ring)}
        .btn-close:hover{opacity:.95}

        .panel{
            margin-top:20px;
            background:rgba(0,0,0,.25);
            border:1px solid var(--ring); border-radius:12px; box-shadow:var(--shadow-md);
            padding:16px;
        }

        /* Status pill helper (optional if you switch to a TemplateField later) */
        .pill{
            display:inline-block; padding:6px 10px; border-radius:999px; font-weight:700; font-size:.85rem;
            border:1px solid var(--ring); background:rgba(255,255,255,.04);
        }

        /* Responsive */
        @media (max-width:1060px){
            .app{grid-template-columns: 1fr; grid-template-rows: 70px 1fr}
            .sidebar{display:none}
            .main{padding:16px}
        }
    </style>
</head>
<body>
<form id="form1" runat="server">
    <div class="app">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="brand">
                <div class="logo">G</div>
                <div class="title">GadgetHub • Admin</div>
            </div>
            <nav class="nav">
                <a href="#"><span class="dot">📊</span> <span>Overview</span></a>
                <a href="#"><span class="dot">📦</span> <span>Orders</span></a>
                <a href="#"><span class="dot">🏷️</span> <span>Quotations</span></a>
                <a href="#"><span class="dot">🧩</span> <span>Products</span></a>
            </nav>
        </aside>

        <!-- Topbar -->
        <header class="topbar">
            <div class="title">Admin Dashboard</div>
            <div class="top-actions">
                <button type="button" class="btn btn-ghost" onclick="location.href='ClientLogin.aspx'">Log out</button>
                <button type="button" class="btn btn-primary" onclick="location.reload()">Refresh</button>
            </div>
        </header>

        <!-- Main -->
        <main class="main">
            <asp:Label ID="lblMessage" runat="server" CssClass="message" />

            <div class="section-head">
                <h2>All Orders</h2>
                <span class="hint">Manage orders and view distributor quotations</span>
            </div>

            <div class="card" style="padding:0">
                <!-- Keep IDs & events intact -->
                <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False"
                    OnRowCommand="gvOrders_RowCommand" GridLines="None" ShowHeader="true" CssClass="table">
                    <Columns>
                        <asp:BoundField DataField="OrderId" HeaderText="Order ID" />
                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                        <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                        <asp:BoundField DataField="DistributorName" HeaderText="Distributor" />
                        <asp:BoundField DataField="ConfirmedPrice" HeaderText="Price (LKR)" DataFormatString="LKR {0:N2}" />
                        <asp:BoundField DataField="ConfirmedDeliveryDays" HeaderText="Days" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                        <asp:BoundField DataField="CreatedAt" HeaderText="Ordered" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnViewQuotes" runat="server" Text="View" CssClass="btn-mini btn-view"
                                    CommandName="ViewQuotes" CommandArgument='<%# Eval("OrderId") %>' />
                                <asp:Button ID="btnDelete" runat="server" Text="Cancel" CssClass="btn-mini btn-delete"
                                    CommandName="DeleteOrder" CommandArgument='<%# Eval("OrderId") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <!-- Quotes Panel -->
            <asp:Panel ID="pnlQuotes" runat="server" Visible="false" CssClass="panel">
                <div class="section-head" style="margin-bottom:10px">
                    <h2>Quotations</h2>
                    <span class="hint">Order ID: <asp:Label ID="lblQuotesTitle" runat="server" /></span>
                </div>

                <asp:GridView ID="gvQuotes" runat="server" AutoGenerateColumns="False" GridLines="None" CssClass="table" ShowHeader="true">
                    <Columns>
                        <asp:BoundField DataField="DistributorName" HeaderText="Distributor" />
                        <asp:BoundField DataField="PricePerUnit" HeaderText="Price/Unit (LKR)" DataFormatString="LKR {0:N2}" />
                        <asp:BoundField DataField="DeliveryDays" HeaderText="Delivery Days" />
                    </Columns>
                </asp:GridView>

                <div style="margin-top:12px; display:flex; justify-content:flex-end; gap:8px">
                    <asp:Button ID="btnCloseQuotes" runat="server" Text="Close" CssClass="btn btn-close" OnClick="btnCloseQuotes_Click" />
                </div>
            </asp:Panel>
        </main>
    </div>
</form>
</body>
</html>
