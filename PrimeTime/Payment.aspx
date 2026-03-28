<%@ Page Title="Secure Checkout" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="PrimeTime.Payment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY PAYMENT CARD --- */
        .payment-card { 
            max-width: 600px; 
            margin: 60px auto; 
            background: white; 
            padding: 50px 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 40px rgba(0,0,0,0.1); 
            text-align: center; 
            border-top: 5px solid #0A192F; /* Navy Accent */
        }

        h2 {
            color: #0A192F;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* --- AMOUNT DISPLAY --- */
        .amount-box {
            background-color: #f9f9f9;
            padding: 20px;
            margin-bottom: 30px;
            border-radius: 4px;
            border: 1px solid #eee;
        }

        .amount-label {
            display: block;
            color: #777;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .amount-text { 
            font-size: 36px; 
            color: #0A192F; 
            font-weight: 700; 
            font-family: 'Playfair Display', serif;
        }

        /* --- FORM ELEMENTS --- */
        .form-label {
            display: block;
            text-align: left;
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
            font-size: 14px;
            text-transform: uppercase;
        }

        .form-control { 
            width: 100%; 
            padding: 12px; 
            margin-bottom: 20px; 
            border: 1px solid #ccc; 
            border-radius: 2px; 
            font-size: 15px; 
            font-family: 'Segoe UI', sans-serif;
        }

        /* --- ACCOUNT DETAILS BOX --- */
        .acc-details-box {
            background-color: #f0f2f5;
            border-left: 4px solid #0A192F;
            padding: 20px;
            margin: 20px 0 30px 0;
            text-align: left;
            border-radius: 2px;
        }

        .detail-row { 
            margin-bottom: 10px; 
            font-size: 14px; 
            color: #666; 
            display: flex;
            justify-content: space-between;
            border-bottom: 1px dashed #d0d0d0;
            padding-bottom: 5px;
        }
        
        .detail-value { 
            font-weight: 700; 
            color: #0A192F; 
        }

        /* --- BUTTONS --- */
        .btn-pay { 
            background: #0A192F; 
            color: white; 
            width: 100%; 
            padding: 15px; 
            border: none; 
            border-radius: 2px; 
            font-size: 16px; 
            font-weight: 700; 
            cursor: pointer; 
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
        }
        .btn-pay:hover { 
            background: #1C2D45; 
            box-shadow: 0 5px 15px rgba(10, 25, 47, 0.2);
        }

        .btn-status { 
            background: #ffffff; 
            color: #0A192F; 
            width: 100%; 
            padding: 15px; 
            border: 1px solid #0A192F; 
            border-radius: 2px; 
            font-size: 16px; 
            font-weight: 700; 
            cursor: pointer; 
            margin-top: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
        }
        .btn-status:hover {
            background: #0A192F;
            color: white;
        }

        /* --- MESSAGES --- */
        .status-msg {
            display: block;
            margin-top: 20px;
            font-size: 14px;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="payment-card">
        <h2>Secure Payment</h2>
        
        <div class="amount-box">
            <span class="amount-label">Total Payable Amount</span>
            <div class="amount-text">₹<asp:Label ID="lblTotalAmount" runat="server"></asp:Label></div>
        </div>

        <div class="form-label">Select Payment Account</div>
        <asp:DropDownList ID="ddlAccounts" runat="server" CssClass="form-control" 
            AutoPostBack="true" OnSelectedIndexChanged="ddlAccounts_SelectedIndexChanged">
        </asp:DropDownList>

        <div class="acc-details-box">
            <div class="detail-row">
                <span>Account Type</span>
                <asp:Label ID="lblAccType" runat="server" CssClass="detail-value" Text="--"></asp:Label>
            </div>
            <div class="detail-row" style="border-bottom: none;">
                <span>Available Balance</span>
                <asp:Label ID="lblCurrentBalance" runat="server" CssClass="detail-value" Text="0.00"></asp:Label>
            </div>
        </div>

        <asp:Button ID="btnPay" runat="server" Text="Confirm Transaction" OnClick="btnPay_Click" CssClass="btn-pay" />
        
        <asp:Label ID="lblMsg" runat="server" CssClass="status-msg"></asp:Label>
        
        <asp:Button ID="btnCheckStatus" runat="server" Text="View Order Receipt" OnClick="btnCheckStatus_Click" CssClass="btn-status" Visible="false" />
    </div>
</asp:Content>