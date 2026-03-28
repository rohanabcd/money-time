<%@ Page Title="" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="PrimeTime.UserHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dashboard-container {
            padding: 40px 20px; /* Reduced padding */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            text-align: center;
        }

        .section-title {
            color: #0A192F;
            font-size: 32px; /* Slightly smaller */
            margin-bottom: 10px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-family: 'Playfair Display', serif;
        }

        .section-subtitle {
            color: #777;
            font-size: 16px;
            margin-bottom: 40px;
            font-style: italic;
        }

        /* --- GRID LAYOUT (Reduced Size) --- */
        .dashboard-grid {
            display: grid;
            /* Reduced min-width from 300px to 270px (10% smaller) */
            grid-template-columns: repeat(auto-fill, minmax(270px, 1fr)); 
            gap: 25px;
            max-width: 1100px; /* Reduced total width */
            margin: 0 auto;
        }

        .dashboard-card {
            background-color: white;
            border: 1px solid #e0e0e0;
            border-radius: 4px;
            padding: 30px 15px; /* Reduced padding inside card */
            box-shadow: 0px 4px 15px rgba(0,0,0,0.05);
            transition: all 0.3s ease-in-out;
            display: flex;
            flex-direction: column;
            align-items: center;
            height: 100%; 
        }

        .dashboard-card:hover {
            border-color: #C0C0C0;
            transform: translateY(-5px);
            box-shadow: 0px 10px 25px rgba(10, 25, 47, 0.15);
        }

        .card-img {
            width: 100%;
            height: 180px; /* Slightly shorter image */
            object-fit: cover;
            border-radius: 2px;
            margin-bottom: 15px;
            cursor: pointer;
            border: 1px solid #f0f0f0;
        }

        .dashboard-card h3 {
            color: #0A192F;
            font-size: 20px;
            margin-bottom: 10px;
            font-weight: 600;
        }

        /* --- FIXED DESCRIPTION (3 Lines + Break Word) --- */
        .collection-desc {
            color: #666;
            font-size: 14px;
            margin-bottom: 20px;
            line-height: 1.5;
            flex-grow: 1;
            width: 100%;
            
            /* Logic to cut off after 3 lines */
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
            text-overflow: ellipsis;

            /* Logic to break long strings like jjjjjj */
            word-break: break-word;
            overflow-wrap: break-word;
        }

        .card-btn {
            background: linear-gradient(135deg, #E0E0E0, #999999);
            color: #0A192F;
            padding: 10px 25px; /* Slightly smaller button */
            border-radius: 2px;
            text-decoration: none;
            font-weight: bold;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            transition: all 0.3s;
            display: inline-block;
            border: none;
            cursor: pointer;
            margin-top: auto; 
        }

        .card-btn:hover {
            background: #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            transform: translateY(-1px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="dashboard-container">
        
        <h1 class="section-title">Curated Collections</h1>
        <p class="section-subtitle">Discover the perfect timepiece for every occasion.</p>
        
        <div class="dashboard-grid">
            <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
                <ItemTemplate>
                    
                    <div class="dashboard-card">
                        
                        <asp:ImageButton ID="ImgBtn" runat="server" 
                            ImageUrl='<%# Eval("Cat_image") + "?t=" + DateTime.Now.Ticks %>' 
                            CommandArgument='<%# Eval("Cat_id") %>' 
                            CommandName="view" 
                            CssClass="card-img" />
                        
                        <h3><%# Eval("Cat_name") %></h3>
                        
                        <p class="collection-desc" title='<%# Eval("Cat_des") %>'><%# Eval("Cat_des") %></p>
                        
                        <asp:LinkButton ID="LinkBtn" runat="server" 
                            Text="View Collection" 
                            CommandArgument='<%# Eval("Cat_id") %>' 
                            CommandName="view" 
                            CssClass="card-btn"></asp:LinkButton>
                    </div>

                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>

</asp:Content>