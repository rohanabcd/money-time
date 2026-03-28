<%@ Page Title="Add Category" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="PrimeTime.AddCategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY ADMIN FORM --- */
        .admin-form-container {
            background-color: white;
            max-width: 550px;
            margin: 60px auto; 
            padding: 50px 40px;
            border-radius: 4px;
            box-shadow: 0px 10px 30px rgba(0,0,0,0.1);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            border-top: 4px solid #0A192F; /* Navy Accent */
        }

        .form-header {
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
            margin-bottom: 10px;
            color: #555;
            font-size: 14px;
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

        /* --- FILE UPLOAD --- */
        .file-upload {
            padding: 10px;
            background: #fdfdfd;
            border: 1px dashed #aaa;
            width: 100%;
            box-sizing: border-box;
            border-radius: 2px;
        }

        /* --- LUXURY BUTTON --- */
        .btn-save {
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

        .btn-save:hover {
            background: linear-gradient(135deg, #1C2D45, #304a6e);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .error-msg {
            color: #d9534f;
            font-size: 13px;
            margin-top: 6px;
            display: block;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-form-container">
        
        <div class="form-header">Add Collection</div>

        <div class="form-group">
            <span class="form-label">Category Name</span>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Chronograph, Diver, Automatic"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="* Category Name is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Category Image</span>
            <asp:FileUpload ID="fuImage" runat="server" CssClass="file-upload" />
            <asp:RequiredFieldValidator ID="rfvImage" runat="server" ControlToValidate="fuImage" ErrorMessage="* Please select an image" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Description</span>
            <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Enter a brief description of this collection..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDesc" runat="server" ControlToValidate="txtDesc" ErrorMessage="* Description is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <asp:Button ID="btnSave" runat="server" Text="Save Category" OnClick="btnSave_Click" CssClass="btn-save" />
        </div>

        <div style="text-align:center; margin-top: 15px;">
            <asp:Label ID="lblMsg" runat="server" Text="" Font-Bold="true"></asp:Label>
        </div>

    </div>
</asp:Content>