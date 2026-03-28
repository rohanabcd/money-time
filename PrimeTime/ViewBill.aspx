<%@ Page Title="Order Summary" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="ViewBill.aspx.cs" Inherits="PrimeTime.ViewBill" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY INVOICE --- */
        .invoice-box { 
            max-width: 800px; 
            margin: 60px auto; 
            background: white; 
            padding: 50px; 
            border-radius: 4px; 
            box-shadow: 0 10px 40px rgba(0,0,0,0.1); 
            border-top: 5px solid #0A192F; /* Navy Accent */
        }

        /* --- HEADER --- */
        .invoice-header { 
            display: flex; 
            justify-content: space-between; 
            border-bottom: 2px solid #eee; 
            padding-bottom: 20px; 
            margin-bottom: 30px; 
        }

        h2 {
            color: #0A192F; 
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 28px;
        }

        .invoice-details {
            text-align: right;
            font-size: 14px;
            color: #555;
            line-height: 1.6;
        }

        /* --- BILL TO SECTION --- */
        .bill-to-section { 
            margin-bottom: 40px; 
            padding: 20px; 
            background-color: #f9f9f9; 
            border-left: 4px solid #0A192F;
            border-radius: 2px;
        }

        h4 {
            margin-bottom: 15px; 
            color: #0A192F; 
            text-transform: uppercase; 
            font-size: 14px; 
            letter-spacing: 1px;
            font-weight: 700;
        }

        .bill-row { margin-bottom: 8px; font-size: 14px; color: #555; }
        .bill-label { font-weight: 600; color: #333; width: 140px; display: inline-block; text-transform: uppercase; font-size: 12px; }
        .bill-value { color: #000; font-weight: 600; }

        /* --- GRIDVIEW STYLING --- */
        .grid-view { width: 100%; border-collapse: collapse; margin-bottom: 30px; font-family: 'Segoe UI', sans-serif; }
        
        .grid-view th { 
            background-color: #0A192F; /* Navy */
            color: white; 
            padding: 15px; 
            border-bottom: 1px solid #ddd; 
            text-transform: uppercase; 
            font-size: 12px; 
            letter-spacing: 1px;
            text-align: center;
        }
        
        .grid-view td { 
            padding: 15px; 
            border-bottom: 1px solid #eee; 
            color: #555; 
            font-size: 14px;
            text-align: center;
        }

        /* --- TOTAL & BUTTONS --- */
        .grand-total { 
            font-size: 22px; 
            font-weight: 700; 
            color: #0A192F; 
            text-align: right; 
            margin-top: 20px; 
            padding-top: 20px;
            border-top: 2px solid #eee;
        }

        .action-buttons { 
            display: flex; 
            justify-content: flex-end; 
            gap: 15px; 
            margin-top: 40px; 
        }

        .btn-pay { 
            background: #0A192F; 
            color: white; 
            padding: 14px 40px; 
            border: none; 
            border-radius: 2px; 
            cursor: pointer; 
            font-size: 14px; 
            font-weight: 700; 
            text-transform: uppercase; 
            letter-spacing: 1px; 
            transition: 0.3s;
        }
        .btn-pay:hover { 
            background: #1C2D45; 
            box-shadow: 0 5px 15px rgba(10, 25, 47, 0.2);
        }

        .btn-cancel { 
            background: white; 
            color: #d9534f; 
            padding: 14px 40px; 
            border: 1px solid #d9534f; 
            border-radius: 2px; 
            cursor: pointer; 
            font-size: 14px; 
            font-weight: 700; 
            text-transform: uppercase; 
            letter-spacing: 1px; 
            transition: 0.3s;
        }
        .btn-cancel:hover { 
            background: #d9534f; 
            color: white; 
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="invoice-box">
        
        <div class="invoice-header">
            <h2>Invoice</h2>
            <div class="invoice-details">
                Date: <%= DateTime.Now.ToString("dd MMM yyyy") %><br />
                Status: <span style="color:#f0ad4e; font-weight:bold;">Pending Payment</span>
            </div>
        </div>

        <div class="bill-to-section">
            <h4>Billing Information</h4>
            <div class="bill-row"><span class="bill-label">Client Name</span> <asp:Label ID="lblName" runat="server" CssClass="bill-value"></asp:Label></div>
            <div class="bill-row"><span class="bill-label">Email Address</span> <asp:Label ID="lblEmail" runat="server" CssClass="bill-value"></asp:Label></div>
            <div class="bill-row"><span class="bill-label">Phone Number</span> <asp:Label ID="lblPhone" runat="server" CssClass="bill-value"></asp:Label></div>
            <div class="bill-row"><span class="bill-label">Delivery To</span> <asp:Label ID="lblAddress" runat="server" CssClass="bill-value"></asp:Label></div>
        </div>

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Width="100%" GridLines="None" CssClass="grid-view">
            <Columns>
                <%-- 1. ITEM NAME --%>
                <asp:BoundField DataField="Pro_name" HeaderText="Timepiece Model" 
                    HeaderStyle-HorizontalAlign="Left" ItemStyle-HorizontalAlign="Left" 
                    ItemStyle-Font-Bold="true" />

                <%-- 2. QUANTITY --%>
                <asp:BoundField DataField="Quantity" HeaderText="Qty" />

                <%-- 3. UNIT PRICE --%>
                <asp:BoundField DataField="Pro_price" HeaderText="Unit Price" />

                <%-- 4. TOTAL --%>
                <asp:TemplateField HeaderText="Total">
                    <ItemTemplate>
                        <span style="font-weight:bold; color:#0A192F;">₹<%# Eval("Sub_total") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            
            <HeaderStyle BackColor="#0A192F" ForeColor="White" Font-Bold="true" Height="45px" />
            <EmptyDataTemplate><div style="text-align:center; padding:30px; color:#777;">No pending orders found.</div></EmptyDataTemplate>
        </asp:GridView>

        <div class="grand-total">
            Grand Total: ₹<asp:Label ID="lblGrandTotal" runat="server" Text="0"></asp:Label>
        </div>

        <div class="action-buttons">
            <asp:Button ID="btnCancel" runat="server" Text="Cancel Order" OnClick="btnCancel_Click" CssClass="btn-cancel" OnClientClick="return confirm('Are you sure you want to cancel this order?');" />
            <asp:Button ID="btnPay" runat="server" Text="Proceed to Pay" OnClick="btnPay_Click" CssClass="btn-pay" />
        </div>
        
        <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:15px; text-align:center; font-weight:600; color:#d9534f;"></asp:Label>
    </div>
</asp:Content>