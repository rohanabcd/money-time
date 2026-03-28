<%@ Page Title="Create Account" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="PrimeTime.UserRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY REGISTER CARD --- */
        .register-container {
            background-color: white;
            max-width: 650px;
            margin: 60px auto; 
            padding: 50px 40px;
            border-radius: 4px;
            box-shadow: 0px 10px 30px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            border-top: 4px solid #0A192F; /* Navy Accent */
        }

        .register-header {
            text-align: center;
            color: #0A192F; /* Deep Navy */
            margin-bottom: 40px;
            font-size: 32px;
            font-weight: 700;
            font-family: 'Playfair Display', serif; /* Luxury Font */
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            color: #555;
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
            box-sizing: border-box;
            background-color: #f9f9f9;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: #0A192F; /* Navy Focus */
            background-color: #fff;
            outline: none;
            box-shadow: 0 0 8px rgba(10, 25, 47, 0.1);
        }

        /* --- LUXURY BUTTON --- */
        .btn-register {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #0A192F, #1C2D45); /* Navy Gradient */
            color: white;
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

        .btn-register:hover {
            background: linear-gradient(135deg, #1C2D45, #304a6e);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .error-msg {
            color: #d9534f;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="register-container">
        <div class="register-header">Join PrimeTime</div>

        <div class="form-group">
            <span class="form-label">Full Name</span>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="* Name is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Age</span>
            <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 25"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAge" runat="server" ControlToValidate="txtAge" ErrorMessage="* Age is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RangeValidator ID="rvAge" runat="server" ControlToValidate="txtAge" ErrorMessage="* Age must be between 18 and 70" MaximumValue="70" MinimumValue="18" Type="Integer" CssClass="error-msg" Display="Dynamic"></asp:RangeValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Email Address</span>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="example@mail.com"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="* Email is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="* Invalid Email Format" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Phone Number</span>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="10 digit mobile number"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="* Phone is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="* Invalid Phone Number (Start with 6-9, 10 digits)" ValidationExpression="^[6-9]\d{9}$" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Permanent Address</span>
            <asp:TextBox ID="txtPerAddr" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddr" runat="server" ControlToValidate="txtPerAddr" ErrorMessage="* Address is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">State</span>
            <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlState_SelectedIndexChanged"></asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="ddlState" InitialValue="-Select-" ErrorMessage="* Please select a state" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">District</span>
            <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control"></asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvDistrict" runat="server" ControlToValidate="ddlDistrict" InitialValue="-Select-" ErrorMessage="* Please select a district" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Delivery Address</span>
            <asp:TextBox ID="txtDelAddr" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDelAddr" runat="server" ControlToValidate="txtDelAddr" ErrorMessage="* Delivery Address is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Pincode</span>
            <asp:TextBox ID="txtPin" runat="server" CssClass="form-control" MaxLength="6"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPin" runat="server" ControlToValidate="txtPin" ErrorMessage="* Pincode is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revPin" runat="server" ControlToValidate="txtPin" ErrorMessage="* Invalid Pincode (6 digits)" ValidationExpression="^[1-9][0-9]{5}$" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Username</span>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUsername" ErrorMessage="* Username is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Password</span>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword" ErrorMessage="* Password is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Confirm Password</span>
            <asp:TextBox ID="txtConfirmPass" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPass" ErrorMessage="* Confirm Password is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPass" ControlToCompare="txtPassword" ErrorMessage="* Passwords do not match" CssClass="error-msg" Display="Dynamic"></asp:CompareValidator>
        </div>

        <div class="form-group" style="margin-top: 20px;">
            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-register" OnClick="btnRegister_Click" />
        </div>

        <div style="text-align:center; margin-top:15px;">
            <asp:Label ID="lblMsg" runat="server" Text="" Font-Bold="true"></asp:Label>
        </div>
    </div>
</asp:Content>