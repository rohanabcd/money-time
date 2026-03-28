<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="PrimeTime.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LANDING PAGE STYLES --- */
        .hero-section {
            text-align: center;
            padding: 100px 20px;
            background: linear-gradient(rgba(255,255,255,0.9), rgba(255,255,255,0.9)), url('Images/watch-bg.jpg'); /* Optional bg image */
            background-size: cover;
            background-position: center;
        }

        .hero-title {
            font-family: 'Playfair Display', serif; /* Elegant Font */
            color: #0A192F; /* Deep Navy */
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 20px;
            letter-spacing: 1px;
        }

        .hero-subtitle {
            font-size: 20px;
            color: #555;
            margin-bottom: 40px;
            font-weight: 300;
        }

        .product-list {
            font-size: 16px;
            color: #777;
            margin-bottom: 50px;
            font-style: italic;
        }

        /* --- LUXURY CTA BUTTON --- */
        .btn-shop-now {
            background: linear-gradient(135deg, #0A192F, #1C2D45); /* Navy Gradient */
            color: #fff !important; /* White Text */
            padding: 15px 40px;
            text-decoration: none;
            border-radius: 2px; /* Sharp corners */
            font-size: 16px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 15px rgba(10, 25, 47, 0.3);
            transition: all 0.3s ease;
            display: inline-block;
        }

        .btn-shop-now:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(10, 25, 47, 0.4);
            background: #0A192F;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="hero-section">
        <h1 class="hero-title">Welcome to PrimeTime</h1>
        
        <p class="hero-subtitle">Experience the art of precision and timeless elegance.</p>
        
        <p class="product-list">
            Explore our curated collection of <strong>Chronographs</strong>, <strong>Automatics</strong>, and <strong>Limited Editions</strong>.
        </p>
        
        <a href="Login.aspx" class="btn-shop-now">Discover the Collection</a>
    </div>

</asp:Content>