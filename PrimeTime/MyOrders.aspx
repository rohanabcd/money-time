<%@ Page Title="Purchase History" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="PrimeTime.MyOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY CONTAINER --- */
        .order-container { 
            max-width: 1100px; 
            margin: 60px auto; 
            background: white; 
            padding: 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border-top: 4px solid #0A192F; /* Navy Accent */
        }
        
        h2 {
            text-align: center;
            color: #0A192F;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            margin-bottom: 40px;
            font-size: 32px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* --- GRIDVIEW STYLING --- */
        .custom-grid { 
            width: 100%; 
            border-collapse: collapse; 
            font-family: 'Segoe UI', sans-serif; 
        }

        .custom-grid th {
            background-color: #0A192F; /* Deep Navy */
            color: white;
            padding: 15px;
            text-align: center; /* Centered Headers */
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
            font-weight: 600;
        }

        .custom-grid td {
            padding: 15px;
            border-bottom: 1px solid #eee;
            color: #555;
            vertical-align: middle;
            text-align: center; /* Centered Content */
        }
        
        .custom-grid tr:hover { background-color: #f9f9f9; }

        /* --- IMAGES --- */
        .order-img {
            width: 60px;
            height: 60px;
            object-fit: contain;
            border-radius: 2px;
            border: 1px solid #ddd;
            background-color: #fff;
        }

        /* --- BUTTONS --- */
        .btn-feedback { 
            background-color: white; 
            color: #0A192F; 
            border: 1px solid #0A192F; 
            padding: 6px 15px; 
            border-radius: 2px; 
            font-weight: 600; 
            cursor: pointer; 
            text-decoration: none; 
            font-size: 12px;
            display: inline-block;
            transition: 0.3s;
            text-transform: uppercase;
        }
        .btn-feedback:hover { 
            background-color: #0A192F; 
            color: white; 
        }

        /* --- STATUS BADGE --- */
        .status-badge {
            color: #155724; 
            background: #d4edda; 
            padding: 6px 12px; 
            border-radius: 2px; 
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            border: 1px solid #c3e6cb;
        }

        /* --- PRICE --- */
        .price-text {
            color: #0A192F;
            font-weight: 700;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="order-container">
        <h2>My Purchase History</h2>
        
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
            CssClass="custom-grid" GridLines="None">
            
            <Columns>
                <%-- 1. Product Name --%>
                <asp:BoundField DataField="Pro_name" HeaderText="Timepiece Model" 
                    ItemStyle-Font-Bold="true" ItemStyle-HorizontalAlign="Left" HeaderStyle-HorizontalAlign="Left" />
                
                <%-- 2. Image --%>
                <asp:TemplateField HeaderText="Visual">
                    <ItemTemplate>
                        <asp:Image ID="imgPro" runat="server" ImageUrl='<%# Eval("Pro_image") %>' CssClass="order-img" />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <%-- 3. Quantity --%>
                <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                
                <%-- 4. Total Price --%>
                <asp:TemplateField HeaderText="Total">
                    <ItemTemplate>
                        <span class="price-text">₹<%# Eval("Sub_total") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <%-- 5. Date --%>
                <asp:BoundField DataField="Order_date" HeaderText="Order Date" DataFormatString="{0:dd MMM yyyy}" />
                
                <%-- 6. Status --%>
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class="status-badge">
                            <%# Eval("Order_status") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- 7. Feedback Button --%>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <a href="SendFeedback.aspx?pid=<%# Eval("Pro_id") %>" class="btn-feedback">Review</a>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
            <EmptyDataTemplate>
                <div style="text-align:center; padding:40px; color:#777;">
                    <i class="fas fa-shopping-bag" style="font-size:40px; margin-bottom:15px; color:#ccc;"></i><br />
                    You haven't purchased any timepieces yet.
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>