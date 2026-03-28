<%@ Page Title="Share Your Experience" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="SendFeedback.aspx.cs" Inherits="PrimeTime.SendFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY FEEDBACK FORM --- */
        .feedback-form { 
            max-width: 700px; 
            margin: 60px auto; 
            background: white; 
            padding: 50px 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            border-top: 5px solid #0A192F; /* Navy Accent */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h2 {
            color: #0A192F; 
            margin-bottom: 30px;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            text-align: center;
        }

        .info-label {
            color: #777;
            font-size: 13px;
            text-transform: uppercase;
            font-weight: 600;
            display: block;
            margin-bottom: 5px;
        }

        .product-label { 
            font-size: 20px; 
            font-weight: 700; 
            color: #0A192F; 
            margin-bottom: 25px; 
            display: block;
            border-bottom: 1px solid #eee;
            padding-bottom: 15px;
        }

        .form-input { 
            width: 100%; 
            padding: 15px; 
            margin: 10px 0 20px 0; 
            border: 1px solid #ddd; 
            border-radius: 2px; 
            font-family: inherit;
            font-size: 15px;
            background-color: #f9f9f9;
            resize: vertical;
        }

        .form-input:focus {
            border-color: #0A192F;
            background-color: #fff;
            outline: none;
        }

        .btn-submit { 
            background: #0A192F; 
            color: white; 
            border: none; 
            padding: 14px 40px; 
            border-radius: 2px; 
            font-size: 15px; 
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer; 
            float: right; 
            transition: 0.3s;
        }

        .btn-submit:hover { 
            background-color: #1C2D45; 
            box-shadow: 0 5px 15px rgba(10, 25, 47, 0.2);
        }

        .status-msg {
            display: block; 
            margin-top: 15px; 
            font-weight: 600;
            clear: both;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-form">
        <h2>Client Feedback</h2>
        
        <span class="info-label">Timepiece Model</span>
        <asp:Label ID="lblProductName" runat="server" CssClass="product-label" Text="Loading..."></asp:Label>
        
        <span class="info-label">Your Review & Inquiries</span>
        <asp:TextBox ID="txtMsg" runat="server" TextMode="MultiLine" Rows="6" CssClass="form-input" placeholder="Share your experience or ask a question regarding this timepiece..."></asp:TextBox>
        
        <div style="overflow: hidden; margin-top: 10px;">
            <asp:Button ID="btnSend" runat="server" Text="Submit Review" OnClick="btnSend_Click" CssClass="btn-submit" />
        </div>
        
        <asp:Label ID="lblMsg" runat="server" CssClass="status-msg"></asp:Label>
    </div>
</asp:Content>