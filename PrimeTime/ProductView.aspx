<%@ Page Title="The Collection" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="ProductView.aspx.cs" Inherits="PrimeTime.ProductView" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY PAGE CONTAINER --- */
        .dashboard-container {
            padding: 40px 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            text-align: center;
        }

        .section-title {
            color: #0A192F; /* Deep Navy */
            font-size: 34px; /* Slightly smaller font */
            margin-bottom: 10px;
            font-weight: 700;
            font-family: 'Playfair Display', serif;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .section-subtitle {
            color: #777;
            font-size: 16px;
            margin-bottom: 40px;
            font-style: italic;
        }

        /* --- GRID LAYOUT (Smaller Cards) --- */
        .dashboard-grid {
            display: grid;
            /* Reduced from 260px to 240px to make them smaller than categories */
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); 
            gap: 25px; /* Slightly tighter gap */
            max-width: 1100px;
            margin: 0 auto;
        }

        /* --- PRODUCT CARD --- */
        .dashboard-card {
            background-color: white;
            border: 1px solid #eaeaea;
            border-radius: 4px;
            padding: 20px; /* Reduced padding from 25px */
            box-shadow: 0px 5px 15px rgba(0,0,0,0.03);
            transition: all 0.3s ease-in-out;
            display: flex;
            flex-direction: column;
            align-items: center;
            height: 100%;
            position: relative;
            border-top: 3px solid transparent;
        }

        .dashboard-card:hover {
            border-top-color: #0A192F; /* Navy Top Border on Hover */
            transform: translateY(-5px);
            box-shadow: 0px 15px 30px rgba(10, 25, 47, 0.1);
        }

        .card-img {
            width: 100%;
            height: 180px; /* Reduced height from 200px */
            object-fit: contain; /* Keeps watch proportions */
            margin-bottom: 15px;
            cursor: pointer;
            transition: transform 0.3s;
        }
        
        .card-img:hover { transform: scale(1.05); }

        .pro-name { 
            color: #0A192F; 
            font-size: 16px; /* Reduced font size */
            font-weight: 700; 
            margin-bottom: 5px; 
            font-family: 'Playfair Display', serif;
            letter-spacing: 0.5px;
        }
        
        .pro-price { 
            color: #555; 
            font-size: 15px; /* Reduced price font */
            font-weight: 600; 
            margin-bottom: 15px; 
        }

        /* --- LABELS & BUTTONS --- */
        .out-stock {
            color: #721c24;
            background-color: #f8d7da;
            font-size: 11px; 
            font-weight: 600; 
            padding: 5px 10px; 
            border-radius: 2px; 
            display: inline-block;
            text-transform: uppercase;
            letter-spacing: 1px;
            width: 100%;
        }

        .btn-view {
            margin-top: auto;
            background-color: #0A192F; /* Navy */
            color: white;
            padding: 10px 20px; /* Slightly smaller button padding */
            border-radius: 2px;
            text-decoration: none;
            font-size: 12px;
            border: none;
            cursor: pointer;
            width: 100%;
            text-transform: uppercase;
            font-weight: 600;
            letter-spacing: 1px;
            transition: 0.3s;
            display: inline-block;
        }
        
        .btn-view:hover { 
            background-color: #1C2D45; 
            box-shadow: 0 4px 10px rgba(10, 25, 47, 0.2);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="dashboard-container">
        <h2 class="section-title">Exquisite Timepieces</h2>
        <p class="section-subtitle">Discover precision engineering and timeless design.</p>

        <div class="dashboard-grid">
            
            <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
                <ItemTemplate>
                    
                    <div class="dashboard-card">
                        <%-- Clickable Image --%>
                        <asp:ImageButton ID="imgBtn" runat="server" ImageUrl='<%# Eval("Pro_image") + "?t=" + DateTime.Now.Ticks %>' 
                            CommandName="view" CommandArgument='<%# Eval("Pro_id") %>' 
                            CssClass="card-img" />
                        
                        <div class="pro-name"><%# Eval("Pro_name") %></div>
                        <div class="pro-price">₹<%# Eval("Pro_price") %></div>

                        <div style="width:100%; margin-top:auto;">
                            
                            <%-- Out of Stock Label --%>
                            <asp:Panel ID="pnlStock" runat="server" Visible='<%# Convert.ToInt32(Eval("Pro_stock")) <= 0 %>'>
                                <span class="out-stock">Temporarily Unavailable</span>
                            </asp:Panel>
                            
                            <%-- View Details Button --%>
                            <asp:Panel ID="pnlView" runat="server" Visible='<%# Convert.ToInt32(Eval("Pro_stock")) > 0 %>'>
                                <asp:LinkButton ID="btnView" runat="server" CommandName="view" CommandArgument='<%# Eval("Pro_id") %>' CssClass="btn-view">
                                    View Details
                                </asp:LinkButton>
                            </asp:Panel>

                        </div>
                    </div>

                </ItemTemplate>
            </asp:Repeater>

        </div>
    </div>
</asp:Content>