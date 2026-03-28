<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="PrimeTime.AdminHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY DASHBOARD --- */
        .dashboard-container {
            padding: 60px 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            text-align: center;
        }

        /* --- HEADER --- */
        .dashboard-header {
            margin-bottom: 60px;
        }

        .dashboard-header h1 {
            color: #0A192F; /* Deep Navy */
            font-size: 38px;
            margin-bottom: 10px;
            font-weight: 700;
            font-family: 'Playfair Display', serif; /* Luxury Font */
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .dashboard-header p {
            color: #777;
            font-size: 18px;
            font-weight: 300;
        }

        /* --- GRID LAYOUT --- */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); /* Responsive */
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* --- CARD STYLING --- */
        .dashboard-card {
            background-color: white;
            border: 1px solid #e0e0e0;
            border-top: 4px solid #0A192F; /* Navy Accent */
            border-radius: 4px;
            padding: 40px 30px;
            box-shadow: 0px 5px 20px rgba(0,0,0,0.05);
            transition: all 0.3s ease-in-out;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 15px 30px rgba(10, 25, 47, 0.15);
            border-top-color: #C0C0C0; /* Silver on Hover */
        }

        .card-icon {
            font-size: 40px;
            color: #0A192F;
            margin-bottom: 20px;
        }

        .dashboard-card h3 {
            color: #333;
            font-size: 20px;
            margin-bottom: 10px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .dashboard-card p {
            color: #666;
            font-size: 14px;
            margin-bottom: 25px;
            line-height: 1.6;
            min-height: 45px;
        }

        /* --- BUTTON STYLING --- */
        .card-btn {
            background-color: #0A192F; /* Navy */
            color: white;
            padding: 12px 35px;
            border-radius: 2px; /* Sharp corners */
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
            border: 1px solid #0A192F;
        }

        .card-btn:hover {
            background-color: white;
            color: #0A192F;
            border: 1px solid #0A192F;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="dashboard-container">
        
        <div class="dashboard-header">
            <h1>Admin Dashboard</h1>
            <p>Manage the PrimeTime Inventory & Clientele</p>
        </div>

        <div class="dashboard-grid">
            
            <div class="dashboard-card">
                <i class="fas fa-layer-group card-icon"></i>
                <h3>Add Collection</h3>
                <p>Create new watch collections (e.g., Chronograph, Diver).</p>
                <a href="AddCategory.aspx" class="card-btn">Add Category</a>
            </div>

            <div class="dashboard-card">
                <i class="fas fa-plus-circle card-icon"></i>
                <h3>Add Timepiece</h3>
                <p>Add new luxury watches to the store inventory.</p>
                <a href="AddProduct.aspx" class="card-btn">Add Product</a>
            </div>

            <div class="dashboard-card">
                <i class="fas fa-users card-icon"></i>
                <h3>Client Management</h3>
                <p>View registered clients and manage their access.</p>
                <a href="ViewUsers.aspx" class="card-btn">Manage Users</a>
            </div>

            <div class="dashboard-card">
                <i class="fas fa-edit card-icon"></i>
                <h3>Manage Collections</h3>
                <p>Update or remove existing watch categories.</p>
                <a href="EditCategory.aspx" class="card-btn">Edit Category</a>
            </div>

            <div class="dashboard-card">
                <i class="fas fa-box-open card-icon"></i>
                <h3>Manage Inventory</h3>
                <p>Update prices, stock, and details of timepieces.</p>
                <a href="EditProduct.aspx" class="card-btn">Edit Product</a>
            </div>

            <div class="dashboard-card">
                <i class="fas fa-comments card-icon"></i>
                <h3>Client Feedback</h3>
                <p>Read and respond to inquiries from customers.</p>
                <a href="ViewFeedback.aspx" class="card-btn">View Feedback</a>
            </div>

        </div>

    </div>
</asp:Content>