<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GadgetHubClientAPP._Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Gadget Hub | Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;800&display=swap" rel="stylesheet" />
    <style>
        :root{
            --bg:#0a0b0f;
            --panel:#0f1117;
            --panel-2:#0b0d12;
            --glass:rgba(255,255,255,.06);
            --ring:rgba(30,144,255,.35);
            --text:#eef2ff;
            --muted:#93a4c3;
            --blue:#1e90ff;
            --blue-2:#4aa3ff;
            --green:#22c55e;
            --radius:16px;
            --shadow-lg:0 24px 60px rgba(0,0,0,.5);
            --shadow-md:0 12px 30px rgba(0,0,0,.4);
        }
        *{box-sizing:border-box}
        html,body{height:100%}
        body{
            margin:0; font-family:'Poppins',system-ui,Segoe UI,Roboto,Arial;
            color:var(--text);
            background:
              radial-gradient(1000px 500px at 15% -10%, rgba(30,144,255,.18), transparent 60%),
              radial-gradient(900px 500px at 110% 110%, rgba(74,163,255,.12), transparent 60%),
              linear-gradient(180deg,#06070a,#0a0b0f 20%,#0a0b0f);
        }

        /* ===== App grid ===== */
        .wrap{
            min-height:100vh;
            display:grid;
            grid-template-columns:96px 1fr;
            grid-template-rows:80px 1fr;
        }

        /* ===== Slim Sidebar ===== */
        .side{
            grid-row:1 / span 2;
            background:linear-gradient(180deg,var(--panel),var(--panel-2));
            border-right:1px solid rgba(255,255,255,.06);
            position:sticky; top:0; height:100vh;
            display:flex; flex-direction:column; align-items:center; gap:14px; padding:14px 10px;
        }
        .logo{
            width:56px; height:56px; border-radius:14px;
            display:grid; place-items:center; background:linear-gradient(135deg,var(--blue),var(--blue-2));
            box-shadow:0 12px 30px rgba(30,144,255,.35); font-weight:900; color:#001220;
        }
        .nav{ display:flex; flex-direction:column; gap:10px; margin-top:8px; width:100% }
        .nav a{
            text-decoration:none; color:var(--text);
            display:grid; place-items:center; gap:6px; padding:12px 8px;
            border-radius:12px; border:1px solid transparent;
        }
        .nav a:hover{ background:rgba(30,144,255,.08); border-color:var(--ring) }
        .nav .lbl{ font-size:.72rem; color:var(--muted) }

        /* ===== Top Header ===== */
        .top{
            display:flex; align-items:center; justify-content:space-between;
            padding:14px 18px; position:sticky; top:0; z-index:10;
            background:linear-gradient(180deg, rgba(10,12,18,.85), rgba(10,12,18,.6));
            backdrop-filter: blur(8px);
            border-bottom:1px solid rgba(255,255,255,.06);
        }
        .brandline{ display:flex; align-items:center; gap:12px }
        .title{ font-weight:800; letter-spacing:.3px; color:#e6f1ff } /* solid text, no vendor hacks */
        .search{
            flex:1; display:flex; align-items:center; gap:10px; margin:0 18px;
            background:var(--glass); border:1px solid rgba(255,255,255,.08);
            border-radius:12px; padding:10px 12px;
        }
        .search input{
            width:100%; background:transparent; border:none; outline:none; color:var(--text); font:inherit;
        }
        .actions{display:flex; gap:10px}
        .btn{
            border:1px solid rgba(255,255,255,.08); background:var(--panel-2); color:var(--text);
            padding:10px 14px; border-radius:12px; font-weight:700; cursor:pointer; transition:.15s;
        }
        .btn:hover{ border-color:var(--ring) }
        .btn-primary{
            background:linear-gradient(45deg,var(--blue),var(--blue-2)); color:#001220; border:none;
            box-shadow:0 12px 30px rgba(30,144,255,.35);
        }

        /* ===== Main ===== */
        .main{ padding:20px 22px 120px }
        .hero{
            padding:14px; border:1px solid rgba(255,255,255,.08); border-radius:var(--radius);
            background:linear-gradient(180deg, rgba(255,255,255,.05), rgba(255,255,255,.02));
            box-shadow:var(--shadow-md); margin-bottom:18px;
            display:flex; align-items:center; justify-content:space-between; gap:12px; flex-wrap:wrap;
        }

        /* ===== Product grid (cards) ===== */
        .grid{
            display:grid; gap:18px;
            grid-template-columns:repeat(auto-fill, minmax(250px,1fr));
        }
        .card{
            position:relative;
            background:linear-gradient(180deg, rgba(255,255,255,.04), rgba(255,255,255,.02));
            border:1px solid rgba(255,255,255,.08);
            border-radius:14px; padding:14px; display:flex; flex-direction:column; gap:12px;
            box-shadow:var(--shadow-md); transition:transform .18s ease, box-shadow .18s ease;
        }
        .card:hover{ transform:translateY(-3px); box-shadow:var(--shadow-lg) }
        .imgbox{
            height: clamp(170px, 22vw, 240px);
            border-radius:12px; overflow:hidden; background:#0a0c12;
            border:1px dashed rgba(255,255,255,.08);
            display:grid; place-items:center; padding:8px;
        }
        .imgbox img{
            max-width:100%; max-height:100%;
            width:auto; height:auto;
            object-fit:contain; object-position:center; display:block;
        }
        .name{ font-weight:800; line-height:1.2 }
        .desc{ color:var(--muted); font-size:.92rem; min-height:42px }
        .line{ display:flex; gap:10px; align-items:center; margin-top:auto }
        .qty{
            width:70px; text-align:center; padding:10px 8px; background:#0e1118; color:var(--text);
            border:1px solid rgba(255,255,255,.1); border-radius:10px; font:inherit;
        }
        .add{
            border:none; padding:10px 14px; border-radius:10px; font-weight:800; cursor:pointer;
            background:linear-gradient(45deg,var(--blue),var(--blue-2)); color:#001220;
            box-shadow:0 10px 24px rgba(30,144,255,.28);
        }
        .add:hover{ filter:brightness(1.06) }

        /* ===== Tables (no horizontal scroll; wrap text) ===== */
        .table{
            width:100%;
            border-collapse:separate; border-spacing:0;
            border:1px solid rgba(255,255,255,.08); border-radius:14px; overflow:hidden;
            background:rgba(255,255,255,.03); box-shadow:var(--shadow-md);
            table-layout:fixed;
        }
        .table th, .table td{
            padding:12px 14px; border-bottom:1px solid rgba(255,255,255,.08);
            text-align:left; white-space:normal; word-wrap:break-word; overflow-wrap:anywhere;
        }
        .table th{
            background:linear-gradient(180deg, rgba(30,144,255,.18), rgba(30,144,255,.12)); color:#e9f3ff
        }
        .table tr:last-child td{ border-bottom:none }
        .badge{
            display:inline-block; padding:3px 9px; border-radius:999px; font-size:.82rem;
            background:rgba(30,144,255,.22); color:#e6f3ff; font-weight:800;
        }

        /* ===== FULLSCREEN POPUPS (Cart & Orders) ===== */
        .drawer{
            position:fixed; inset:0; z-index:50;
            transform:scale(.98); opacity:0; pointer-events:none;
            transition:transform .18s ease, opacity .18s ease;
        }
        .drawer::before{
            content:""; position:absolute; inset:0; background:rgba(0,0,0,.55);
        }
        .drawer > .panel{
            position:absolute; inset:0; margin:auto;
            width:min(1100px, 96vw);
            height:min(90vh, 96vh);
            background:linear-gradient(180deg, rgba(12,14,20,.98), rgba(8,10,16,.98));
            border:1px solid rgba(255,255,255,.08);
            border-radius:18px; box-shadow:var(--shadow-lg);
            display:flex; flex-direction:column;
        }
        .drawer.open{ transform:scale(1); opacity:1; pointer-events:auto }
        .drawer .head{
            display:flex; align-items:center; justify-content:space-between;
            padding:16px 18px; border-bottom:1px solid rgba(255,255,255,.08);
        }
        .drawer .body{
            padding:16px 18px; flex:1; overflow:visible; /* no scrollbars */
        }
        .checkout{
            margin:14px 18px 18px; padding:12px 16px; border:none; border-radius:12px;
            background:linear-gradient(45deg,#10b981,#22c55e); color:#00120e; font-weight:900; cursor:pointer;
        }
        .checkout:hover{ filter:brightness(1.05) }
        .success{ color:var(--green); font-weight:800; margin:0 18px 18px }

        /* ===== Floating Cart Button ===== */
        .fab{
            position:fixed; right:22px; bottom:22px; z-index:21;
            width:58px; height:58px; border-radius:16px; border:1px solid rgba(255,255,255,.08);
            display:grid; place-items:center; cursor:pointer;
            background:linear-gradient(135deg,var(--blue),var(--blue-2)); color:#001220; font-size:22px;
            box-shadow:0 16px 36px rgba(30,144,255,.36);
        }

        /* ===== Responsive ===== */
        @media (max-width:1100px){
            .wrap{ grid-template-columns:1fr; grid-template-rows:80px 1fr }
            .side{ display:none }
            .main{ padding:16px 14px 120px }
        }
    </style>
    <script>
        function closeDrawers(exceptId) {
            const ids = ['cartPanel', 'ordersPanel'];
            ids.forEach(id => {
                if (id !== exceptId) document.getElementById(id).classList.remove('open');
            });
        }
        function toggleCart() {
            const p = document.getElementById('cartPanel');
            const willOpen = !p.classList.contains('open');
            closeDrawers('cartPanel');
            p.classList.toggle('open', willOpen);
            if (willOpen) setTimeout(() => p.querySelector('button, input, a')?.focus(), 120);
        }
        function toggleOrders() {
            const p = document.getElementById('ordersPanel');
            const willOpen = !p.classList.contains('open');
            closeDrawers('ordersPanel');
            p.classList.toggle('open', willOpen);
            if (willOpen) setTimeout(() => p.querySelector('button, input, a')?.focus(), 120);
        }
    </script>
</head>
<body>
<form id="form1" runat="server">
    <div class="wrap">
        <!-- Slim Sidebar -->
        <aside class="side" aria-label="Sidebar">
            <div class="logo">GH</div>
            <nav class="nav">
                <a href="#" title="Dashboard">🏠<span class="lbl">Home</span></a>
                <a href="#" title="Products">🛍️<span class="lbl">Products</span></a>
                <a href="#" title="Cart" onclick="toggleCart();return false;">🛒<span class="lbl">Cart</span></a>
                <a href="#" title="Orders" onclick="toggleOrders();return false;">📦<span class="lbl">Orders</span></a>
            </nav>
        </aside>

        <!-- Top Header -->
        <header class="top">
            <div class="brandline">
                <div class="title">Gadget Hub</div>
            </div>
            <div class="search">
                <span>🔎</span>
                <input type="text" placeholder="Search products…" aria-label="Search products" />
            </div>
            <div class="actions">
                <button type="button" class="btn" onclick="location.href='ClientLogin.aspx'">Log out</button>
                <button type="button" class="btn btn-primary" onclick="toggleCart()">Open Cart</button>
            </div>
        </header>

        <!-- Main -->
        <main class="main">
            <section class="hero" aria-label="Overview">
                <div><h2 style="margin:0;font-size:1.25rem">Products</h2></div>
                <div style="display:flex; gap:10px">
                    <button type="button" class="btn btn-primary" onclick="toggleCart()">🛒 View Cart</button>
                    <button type="button" class="btn" onclick="toggleOrders()">📦 View Orders</button>
                </div>
            </section>

            <!-- Product Grid -->
            <div class="grid">
                <asp:Repeater ID="rptProducts" runat="server">
                    <ItemTemplate>
                        <div class="card">
                            <div class="imgbox">
                                <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("Name") %>' loading="lazy" />
                            </div>
                            <div class="name">
                                <%# Eval("Name") %>
                                <asp:Literal ID="litProductName" runat="server" Visible="false" Text='<%# Eval("Name") %>' />
                            </div>
                            <div class="desc"><%# Eval("Description") %></div>
                            <div class="line">
                                <asp:TextBox ID="txtQty" runat="server" CssClass="qty" Text="1" />
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="add"
                                    CommandArgument='<%# Eval("ProductId") %>' OnClick="btnAddToCart_Click" />
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </main>
    </div>

    <!-- Floating Cart Button -->
    <button type="button" class="fab" onclick="toggleCart()" aria-label="Open cart">🛒</button>

    <!-- CART POPUP -->
    <aside id="cartPanel" class="drawer" aria-label="Cart panel">
        <div class="panel">
            <div class="head">
                <strong>🛒 Your Cart</strong>
                <button type="button" class="btn" onclick="toggleCart()">Close</button>
            </div>
            <div class="body">
                <asp:Repeater ID="rptCart" runat="server">
                    <HeaderTemplate>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th style="width:65%">Product</th>
                                    <th>Qty</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("ProductName") %></td>
                            <td><%# Eval("Quantity") %></td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </div>
            <asp:Button ID="btnCheckout" runat="server" Text="Checkout All" CssClass="checkout" OnClick="btnCheckout_Click" />
            <asp:Label ID="lblResult" runat="server" CssClass="success" />
        </div>
    </aside>

    <!-- ORDERS POPUP -->
    <aside id="ordersPanel" class="drawer" aria-label="Orders panel">
        <div class="panel">
            <div class="head">
                <strong>📦 Your Orders</strong>
                <button type="button" class="btn" onclick="toggleOrders()">Close</button>
            </div>
            <div class="body">
                <asp:Repeater ID="rptPlacedOrders" runat="server">
                    <HeaderTemplate>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Order ID</th>
                                    <th>Product</th>
                                    <th>Qty</th>
                                    <th>Distributor</th>
                                    <th>Price</th>
                                    <th>Delivery</th>
                                    <th>Ordered</th>
                                    <th>Est. Delivery</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("OrderId") %></td>
                            <td><%# Eval("ProductName") %></td>
                            <td><span class="badge"><%# Eval("Quantity") %></span></td>
                            <td><%# Eval("DistributorName") %></td>
                            <td>Rs. <%# Eval("ConfirmedPrice") %></td>
                            <td><%# Eval("ConfirmedDeliveryDays") %> days</td>
                            <td><%# Eval("CreatedAt", "{0:yyyy-MM-dd}") %></td>
                            <td>
                                <%# Eval("EstimatedDeliveryDate") != null 
                                    ? string.Format("{0:yyyy-MM-dd}", Eval("EstimatedDeliveryDate")) 
                                    : "Pending" %>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </div>
        </div>
    </aside>
</form>
</body>
</html>
