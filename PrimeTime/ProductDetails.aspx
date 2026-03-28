<%@ Page Title="Timepiece Details" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="PrimeTime.ProductDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY PRODUCT CARD --- */
        .product-container {
            max-width: 1000px; /* Reduced from 1100px (approx 10%) */
            margin: 50px auto;
            background: white;
            padding: 40px; /* Reduced padding */
            border-radius: 4px;
            display: flex;
            gap: 40px; /* Reduced gap */
            box-shadow: 0 15px 40px rgba(0,0,0,0.08);
            border-top: 5px solid #0A192F;
        }

        /* --- LEFT SIDE: IMAGE --- */
        .image-section {
            flex: 1;
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .product-img {
            width: 100%;
            border-radius: 4px;
            max-height: 450px;
            object-fit: contain;
            border: 1px solid #eee;
            padding: 20px;
            background-color: #fff;
        }

        .stock-status {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* --- RIGHT SIDE: DETAILS --- */
        .details-section {
            flex: 1;
            padding-top: 10px;
            /* Ensures this section doesn't expand past 50% of the flex container */
            min-width: 0; 
        }

        .product-name {
            color: #0A192F;
            margin-bottom: 15px;
            font-family: 'Playfair Display', serif;
            font-size: 32px; /* Slightly smaller */
            font-weight: 700;
            line-height: 1.2;
        }

        /* --- FIXED DESCRIPTION --- */
        .product-desc {
            color: #666;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 30px;
            font-style: italic;
            
            /* PREVENT OVERFLOW */
            word-wrap: break-word;
            overflow-wrap: break-word;
            word-break: break-word;
        }

        .product-price {
            color: #0A192F;
            margin-bottom: 25px;
            font-size: 26px; /* Slightly smaller */
            font-weight: 700;
            border-bottom: 1px solid #eee;
            padding-bottom: 20px;
            display: block;
        }

        /* --- QUANTITY INPUT --- */
        .qty-label {
            font-weight: 600;
            color: #333;
            text-transform: uppercase;
            font-size: 13px;
            margin-right: 10px;
        }

        .qty-input {
            width: 60px;
            padding: 8px;
            text-align: center;
            border: 1px solid #ccc;
            border-radius: 2px;
            font-size: 16px;
            font-weight: 600;
        }

        .total-price {
            margin-top: 20px;
            margin-bottom: 30px;
            font-size: 18px;
            color: #555;
            font-weight: 600;
        }

        /* --- BUTTONS --- */
        .btn-add-cart {
            background: #0A192F;
            color: white;
            border: none;
            padding: 12px 30px; /* Slightly smaller */
            border-radius: 2px;
            font-size: 15px;
            cursor: pointer;
            text-transform: uppercase;
            font-weight: 700;
            letter-spacing: 1px;
            transition: 0.3s;
            display: block;
            width: 100%;
        }

        .btn-add-cart:hover {
            background: #1C2D45;
            box-shadow: 0 5px 15px rgba(10, 25, 47, 0.2);
        }

        .btn-secondary {
            background: white;
            color: #0A192F;
            border: 1px solid #0A192F;
            padding: 10px 20px;
            border-radius: 2px;
            cursor: pointer;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            margin-top: 15px;
            transition: 0.3s;
            display: inline-block;
            text-align: center;
            text-decoration: none;
        }

        .btn-secondary:hover {
            background: #f0f2f5;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .product-container { flex-direction: column; gap: 30px; padding: 25px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="product-container">
        
        <div class="image-section">
            <asp:Image ID="Image1" runat="server" CssClass="product-img" />
            <asp:Label ID="lblStockStatus" runat="server" CssClass="stock-status"></asp:Label>
        </div>

        <div class="details-section">
            <h2 class="product-name"><asp:Label ID="lblName" runat="server"></asp:Label></h2>
            
            <p class="product-desc"><asp:Label ID="lblDesc" runat="server"></asp:Label></p>
            
            <span class="product-price">₹<asp:Label ID="lblPrice" runat="server"></asp:Label></span>

            <div style="margin-bottom:20px;">
                <label class="qty-label">Quantity</label>
                <asp:TextBox ID="txtQty" runat="server" Text="1" TextMode="Number" min="1" AutoPostBack="true" OnTextChanged="txtQty_TextChanged" CssClass="qty-input"></asp:TextBox>
            </div>

            <div class="total-price">
                Total: <span style="color:#0A192F; font-weight:700;">₹<asp:Label ID="lblTotal" runat="server"></asp:Label></span>
            </div>

            <asp:Button ID="btnAddCart" runat="server" Text="Add to Cart" OnClick="btnAddCart_Click" CssClass="btn-add-cart" />
            
            <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:15px; font-weight:bold; color:#d9534f; text-align:center;"></asp:Label>

            <div style="margin-top: 20px; display: flex; gap: 10px;">
                <asp:Button ID="btnContinue" runat="server" Text="Continue Shopping" OnClick="btnContinue_Click" Visible="false" CssClass="btn-secondary" style="flex:1;" />
                <asp:Button ID="btnCart" runat="server" Text="View Cart" OnClick="btnCart_Click" Visible="false" CssClass="btn-secondary" style="background:#0A192F; color:white; flex:1;" />
            </div>

        </div>
    </div>

</asp:Content>