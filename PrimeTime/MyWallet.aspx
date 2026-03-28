<%@ Page Title="My Wallet" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="MyWallet.aspx.cs" Inherits="PrimeTime.MyWallet" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY WALLET CONTAINER --- */
        .wallet-container { 
            max-width: 1000px; 
            margin: 60px auto; 
            display: flex; 
            gap: 40px; 
            justify-content: center; 
            flex-wrap: wrap; 
        }

        .wallet-card { 
            background: white; 
            padding: 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            width: 420px; 
            border-top: 5px solid #0A192F; /* Navy Accent */
            transition: transform 0.3s;
        }

        .wallet-card:hover {
            transform: translateY(-5px);
        }

        h3 { 
            text-align: center; 
            color: #0A192F; 
            margin-bottom: 30px; 
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .icon-header {
            display: block;
            text-align: center;
            font-size: 40px;
            color: #C0C0C0; /* Silver Icon */
            margin-bottom: 15px;
        }

        .form-label { 
            font-weight: 600; 
            display: block; 
            margin-top: 20px; 
            color: #555; 
            font-size: 13px;
            text-transform: uppercase;
        }

        .form-input { 
            width: 100%; 
            padding: 12px; 
            margin-top: 8px; 
            border: 1px solid #ddd; 
            border-radius: 2px; 
            font-family: 'Segoe UI', sans-serif;
            font-size: 14px;
        }

        .form-input:focus {
            border-color: #0A192F;
            outline: none;
        }
        
        /* --- BUTTONS --- */
        .btn-action { 
            width: 100%; 
            padding: 14px; 
            border: none; 
            border-radius: 2px; 
            font-size: 14px; 
            font-weight: 700; 
            cursor: pointer; 
            margin-top: 30px; 
            color: white;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
        }

        .btn-add { background-color: #0A192F; } /* Navy */
        .btn-add:hover { background-color: #1C2D45; }

        .btn-deposit { background-color: #555; } /* Grey */
        .btn-deposit:hover { background-color: #333; }

        /* --- BALANCE BOX --- */
        .balance-box {
            background-color: #f4f4f4;
            padding: 15px;
            margin-top: 15px;
            border-left: 4px solid #0A192F;
            color: #333;
            font-size: 14px;
        }

        .balance-amount {
            color: #0A192F;
            font-weight: 700;
            font-size: 18px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <h2 style="text-align:center; color:#0A192F; margin-top:40px; font-family:'Playfair Display', serif; font-weight:700;">Financial Dashboard</h2>

    <div class="wallet-container">
        
        <div class="wallet-card">
            <i class="fas fa-university icon-header"></i>
            <h3>Link Payment Method</h3>
            
            <span class="form-label">Account Number</span>
            <asp:TextBox ID="txtNewAccNo" runat="server" CssClass="form-input" placeholder="Enter Account No"></asp:TextBox>
            
            <span class="form-label">Account Type</span>
            <asp:DropDownList ID="ddlAccType" runat="server" CssClass="form-input">
                <asp:ListItem>Savings</asp:ListItem>
                <asp:ListItem>Current</asp:ListItem>
                <asp:ListItem>Credit</asp:ListItem>
            </asp:DropDownList>
            
            <span class="form-label">Initial Balance (₹)</span>
            <asp:TextBox ID="txtInitBalance" runat="server" CssClass="form-input" TextMode="Number" placeholder="e.g. 50000"></asp:TextBox>
            
            <asp:Button ID="btnAddAccount" runat="server" Text="Link Account" OnClick="btnAddAccount_Click" CssClass="btn-action btn-add" />
            <asp:Label ID="lblMsg1" runat="server" style="display:block; margin-top:10px; text-align:center; font-weight:bold; font-size:13px;"></asp:Label>
        </div>

        <div class="wallet-card">
            <i class="fas fa-wallet icon-header"></i>
            <h3>Top-up Wallet</h3>
            
            <span class="form-label">Select Source Account</span>
            <asp:DropDownList ID="ddlMyAccounts" runat="server" CssClass="form-input" AutoPostBack="true" OnSelectedIndexChanged="ddlMyAccounts_SelectedIndexChanged"></asp:DropDownList>
            
            <div class="balance-box">
                Current Balance: <span class="balance-amount">₹<asp:Label ID="lblCurBal" runat="server" Text="0.00"></asp:Label></span>
            </div>

            <span class="form-label">Amount to Add (₹)</span>
            <asp:TextBox ID="txtDepositAmount" runat="server" CssClass="form-input" TextMode="Number" placeholder="e.g. 10000"></asp:TextBox>
            
            <asp:Button ID="btnDeposit" runat="server" Text="Deposit Funds" OnClick="btnDeposit_Click" CssClass="btn-action btn-deposit" />
            <asp:Label ID="lblMsg2" runat="server" style="display:block; margin-top:10px; text-align:center; font-weight:bold; font-size:13px;"></asp:Label>
        </div>

    </div>
</asp:Content>