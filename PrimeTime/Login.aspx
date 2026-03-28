<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PrimeTime.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY LOGIN CARD --- */
        .login-container {
            background-color: white;
            max-width: 420px; 
            margin: 80px auto; 
            padding: 50px 40px;
            border-radius: 4px; /* Sharp corners for luxury feel */
            box-shadow: 0px 10px 30px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            border-top: 4px solid #0A192F; /* Navy Accent Line */
        }

        .login-header {
            text-align: center;
            color: #0A192F; /* Deep Navy */
            margin-bottom: 40px;
            font-size: 32px;
            font-weight: 700;
            font-family: 'Playfair Display', serif; /* Elegant Font */
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            margin-bottom: 10px;
            color: #555;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-control {
            width: 100%;
            padding: 14px;
            border: 1px solid #ddd;
            border-radius: 2px;
            font-size: 15px;
            box-sizing: border-box;
            background-color: #f9f9f9;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: #0A192F; /* Navy Focus Border */
            background-color: #fff;
            outline: none;
            box-shadow: 0 0 8px rgba(10, 25, 47, 0.1);
        }

        /* --- LUXURY BUTTON (Silver Gradient) --- */
        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #E0E0E0, #999999); /* Silver Gradient */
            color: #0A192F; /* Navy Text */
            border: none;
            border-radius: 2px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-login:hover {
            background: #fff;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            transform: translateY(-2px);
        }

        .error-msg {
            color: #d9534f;
            font-size: 13px;
            margin-top: 6px;
            display: block;
        }

        /* --- LINKS --- */
        .register-link {
            text-align: center; 
            margin-top: 20px; 
            font-size: 14px;
        }
        
        .register-link a {
            color: #0A192F; 
            text-decoration: none; 
            font-weight: 600; 
            border-bottom: 1px solid transparent;
            transition: 0.3s;
        }

        .register-link a:hover {
            border-bottom: 1px solid #0A192F;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-container">
        <div class="login-header">Sign In</div>

        <div class="form-group">
            <span class="form-label">Username</span>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUsername" ErrorMessage="* Username is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Password</span>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Password is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" CssClass="btn-login" />
        </div>

        <div class="register-link">
            <a href="UserRegister.aspx">New to PrimeTime? Create an Account</a>
        </div>

        <div style="text-align:center; margin-top: 15px;">
            <asp:Label ID="lblMsg" runat="server" Text="" Font-Bold="true"></asp:Label>
        </div>

    </div>
</asp:Content>