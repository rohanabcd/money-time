<%@ Page Title="Add Timepiece" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="PrimeTime.AddProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY ADMIN FORM --- */
        .admin-form-container {
            background-color: white;
            max-width: 650px; /* Wider for product details */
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
            font-family: 'Playfair Display', serif;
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
        
        <div class="form-header">Add New Timepiece</div>

        <div class="form-group">
            <span class="form-label">Collection (Category)</span>
            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"></asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory" InitialValue="-Select-" ErrorMessage="* Please select a collection" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Watch Model Name</span>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Royal Oak, Submariner, Speedmaster"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="* Model Name is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Product Image</span>
            <asp:FileUpload ID="fuImage" runat="server" CssClass="file-upload" />
            <asp:RequiredFieldValidator ID="rfvImage" runat="server" ControlToValidate="fuImage" ErrorMessage="* Please upload an image" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Description & Features</span>
            <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter details (Movement, Case Size, Material)..."></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDesc" runat="server" ControlToValidate="txtDesc" ErrorMessage="* Description is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Price (USD / INR)</span>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="e.g. 15000"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="* Price is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revPrice" runat="server" ControlToValidate="txtPrice" ErrorMessage="* Invalid Price (Numbers only)" ValidationExpression="^\d+(\.\d{1,2})?$" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <span class="form-label">Stock Quantity</span>
            <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" placeholder="e.g. 5"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvStock" runat="server" ControlToValidate="txtStock" ErrorMessage="* Stock is required" CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revStock" runat="server" ControlToValidate="txtStock" ErrorMessage="* Invalid Stock (Whole numbers only)" ValidationExpression="^\d+$" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <asp:Button ID="btnSave" runat="server" Text="Add to Inventory" OnClick="btnSave_Click" CssClass="btn-save" />
        </div>

        <div style="text-align:center; margin-top: 15px;">
            <asp:Label ID="lblMsg" runat="server" Text="" Font-Bold="true"></asp:Label>
        </div>

    </div>
</asp:Content>