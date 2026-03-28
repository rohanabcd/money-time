<%@ Page Title="Respond to Inquiry" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Reply.aspx.cs" Inherits="PrimeTime.Reply" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY EMAIL CARD --- */
        .reply-container { 
            max-width: 650px; 
            margin: 60px auto; 
            background: white; 
            padding: 50px 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.1); 
            border-top: 5px solid #0A192F; /* Navy Accent */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h2 {
            text-align: center; 
            color: #0A192F; 
            margin-bottom: 30px;
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group { margin-bottom: 25px; }

        .form-label { 
            font-weight: 600; 
            color: #555; 
            display: block; 
            margin-bottom: 8px; 
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-control { 
            width: 100%; 
            padding: 12px; 
            border: 1px solid #ddd; 
            border-radius: 2px; 
            font-size: 15px; 
            font-family: inherit;
            background-color: #f9f9f9;
        }

        .form-control:focus {
            border-color: #0A192F;
            background-color: #fff;
            outline: none;
        }

        /* --- BUTTON --- */
        .btn-send { 
            background-color: #0A192F; 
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
            margin-top: 10px;
        }

        .btn-send:hover { 
            background-color: #1C2D45; 
            box-shadow: 0 5px 15px rgba(10, 25, 47, 0.2);
        }

        /* --- MESSAGES --- */
        .status-msg {
            display: block;
            margin-top: 20px;
            text-align: center;
            font-weight: 600;
            font-size: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="reply-container">
        <h2>Respond to Client</h2>

        <div class="form-group">
            <label class="form-label">From (Support Team)</label>
            <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="form-group">
            <label class="form-label">To (Client Email)</label>
            <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="form-group">
            <label class="form-label">Subject</label>
            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" Text="Response to your PrimeTime Inquiry"></asp:TextBox>
        </div>

        <div class="form-group">
            <label class="form-label">Message</label>
            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" placeholder="Type your detailed response here..."></asp:TextBox>
        </div>

        <asp:Button ID="btnSend" runat="server" Text="Send Response" OnClick="btnSend_Click" CssClass="btn-send" />
        
        <asp:Label ID="lblMsg" runat="server" CssClass="status-msg"></asp:Label>
    </div>
</asp:Content>