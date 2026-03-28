<%@ Page Title="Shopping Bag" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="ViewCart.aspx.cs" Inherits="PrimeTime.ViewCart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY CART CONTAINER --- */
        .cart-container { 
            max-width: 1100px; 
            margin: 60px auto; 
            background: white; 
            padding: 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            border-top: 5px solid #0A192F; /* Navy Accent */
        }

        h2 {
            color: #0A192F; 
            border-bottom: 2px solid #eee; 
            padding-bottom: 20px; 
            margin-bottom: 30px;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .cart-img { 
            border-radius: 2px; 
            object-fit: contain; 
            border: 1px solid #eee; 
            padding: 5px;
            background-color: #fff;
        }
        
        /* --- GRID TABLE --- */
        .grid-view { width: 100%; border-collapse: collapse; font-family: 'Segoe UI', sans-serif; }
        
        .grid-view th { 
            text-align: center !important; 
            padding: 15px; 
            background-color: #0A192F; /* Navy */
            color: white; 
            font-weight: 600; 
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }
        
        .grid-view td { 
            text-align: center !important; 
            vertical-align: middle !important; 
            padding: 15px; 
            border-bottom: 1px solid #eee; 
            color: #555;
            font-size: 14px;
        }

        /* --- BUTTONS --- */
        .grid-btn { 
            padding: 6px 15px; 
            border: none; 
            border-radius: 2px; 
            color: white; 
            cursor: pointer; 
            font-weight: 600; 
            font-size: 12px;
            text-transform: uppercase;
            margin: 0 2px;
            transition: 0.3s;
        }

        .btn-edit { background-color: #C0C0C0; color: #0A192F; } /* Silver */
        .btn-edit:hover { background-color: #a0a0a0; }

        .btn-save { background-color: #0A192F; } /* Navy */
        .btn-save:hover { background-color: #1C2D45; }

        .btn-cancel { background-color: #777; }
        .btn-delete { background-color: #d9534f; }
        .btn-delete:hover { background-color: #c9302c; }
        
        /* --- CONFIRM SECTION --- */
        .total-section {
            margin-top: 40px;
            display: flex;
            flex-direction: column; 
            align-items: flex-end;      
            gap: 20px;                
            padding-right: 10px;
            border-top: 2px solid #eee;
            padding-top: 20px;
        }

        .grand-total {
            font-size: 24px;
            color: #0A192F;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
        }

        .btn-confirm { 
            background-color: #0A192F; 
            color: white; 
            padding: 15px 40px; 
            border: none; 
            border-radius: 2px; 
            font-size: 15px; 
            font-weight: 700; 
            cursor: pointer; 
            transition: background 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .btn-confirm:hover { 
            background-color: #1C2D45; 
            box-shadow: 0 5px 15px rgba(10, 25, 47, 0.2);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cart-container">
        <h2>Shopping Bag</h2>

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Cart_id" 
            OnRowCancelingEdit="GridView1_RowCancelingEdit" 
            OnRowDeleting="GridView1_RowDeleting" 
            OnRowEditing="GridView1_RowEditing" 
            OnRowUpdating="GridView1_RowUpdating" 
            CssClass="grid-view" GridLines="None">
            
            <Columns>
                <%-- Product Name --%>
                <asp:TemplateField HeaderText="Timepiece Model" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="25%">
                    <ItemTemplate>
                        <asp:Label ID="lblProName" runat="server" Text='<%# Eval("Pro_name") %>' Font-Bold="true" ForeColor="#0A192F"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <%-- Price --%>
                <asp:BoundField DataField="Pro_price" HeaderText="Price (₹)" ReadOnly="true" 
                    HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10%" />

                <%-- Image --%>
                <asp:TemplateField HeaderText="Visual" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="15%">
                    <ItemTemplate>
                        <asp:Image ID="imgPro" runat="server" ImageUrl='<%# Eval("Pro_image") %>' Width="70px" Height="70px" CssClass="cart-img" />
                    </ItemTemplate>
                </asp:TemplateField>
                
                <%-- Quantity --%>
                <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10%">
                    <ItemTemplate>
                        <%# Eval("Quantity") %> 
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtQty" runat="server" Text='<%# Eval("Quantity") %>' TextMode="Number" min="1" Max="10" Width="50px" style="padding:5px; text-align:center; border:1px solid #ddd;"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>
                
                <%-- Subtotal --%>
                <asp:BoundField DataField="Sub_total" HeaderText="Subtotal (₹)" ReadOnly="true" 
                    ItemStyle-ForeColor="#0A192F" ItemStyle-Font-Bold="true" 
                    HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="15%" />
                
                <%-- Action Buttons --%>
                <asp:TemplateField HeaderText="Actions" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="15%">
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="grid-btn btn-edit" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <div style="display:flex; justify-content:center; gap:5px;">
                            <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Save" CssClass="grid-btn btn-save" />
                            <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="grid-btn btn-cancel" />
                        </div>
                    </EditItemTemplate>
                </asp:TemplateField>

                <%-- Remove Button --%>
                <asp:TemplateField HeaderText="Remove" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10%">
                    <ItemTemplate>
                        <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="X" CssClass="grid-btn btn-delete" OnClientClick="return confirm('Remove this timepiece from your bag?');" ToolTip="Remove Item" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            
            <HeaderStyle BackColor="#0A192F" Font-Bold="True" ForeColor="White" Height="50px" />
            <RowStyle Height="80px" />
            <EmptyDataTemplate><div style="text-align:center; padding:40px; font-size:18px; color:#777;">Your shopping bag is empty.</div></EmptyDataTemplate>
        </asp:GridView>

        <div class="total-section">
            <h3 class="grand-total">Total: ₹<asp:Label ID="lblTotal" runat="server"></asp:Label></h3>
            <asp:Button ID="btnConfirm" runat="server" Text="Proceed to Checkout" OnClick="btnConfirm_Click" CssClass="btn-confirm" />
        </div>
    </div>
</asp:Content>