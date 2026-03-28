<%@ Page Title="Client Management" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ViewUsers.aspx.cs" Inherits="PrimeTime.ViewUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY ADMIN TABLE --- */
        .admin-table-container { 
            margin: 60px auto; 
            width: 95%; 
            background: white; 
            padding: 40px; 
            border-radius: 4px; 
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            border-top: 5px solid #0A192F; /* Navy Accent */
        }

        h2 {
            text-align: center; 
            color: #0A192F; 
            margin-bottom: 40px; 
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* --- GRID STYLING --- */
        .grid-view { width: 100%; border-collapse: collapse; font-family: 'Segoe UI', sans-serif; }
        
        .grid-header th { 
            background-color: #0A192F !important; /* Navy */
            color: white !important; 
            padding: 15px; 
            text-align: center; 
            vertical-align: middle; 
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
            font-weight: 600;
        }
        
        .grid-row td { 
            padding: 15px; 
            border-bottom: 1px solid #eee; 
            vertical-align: middle; 
            text-align: center; 
            color: #555;
            font-size: 14px;
        }

        .grid-row:hover { background-color: #f9f9f9; }

        /* --- ACTION BUTTONS --- */
        .btn-action { 
            padding: 6px 15px; 
            border-radius: 2px; 
            text-decoration: none; 
            font-size: 11px; 
            font-weight: 700; 
            text-transform: uppercase; 
            display: inline-block;
            transition: 0.3s;
        }

        .btn-block { 
            background-color: #d9534f; /* Red */
            color: white; 
            border: 1px solid #d9534f;
        }
        .btn-block:hover { background-color: #c9302c; }

        .btn-activate { 
            background-color: #28a745; /* Green */
            color: white; 
            border: 1px solid #28a745;
        }
        .btn-activate:hover { background-color: #218838; }

        /* --- STATUS TEXT --- */
        .status-active { color: #28a745; font-weight: 700; }
        .status-blocked { color: #d9534f; font-weight: 700; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-table-container">
        <h2>Registered Clients</h2>
        
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Width="100%" 
            GridLines="None" HeaderStyle-CssClass="grid-header" RowStyle-CssClass="grid-row" 
            OnRowCommand="GridView1_RowCommand">
            <Columns>
                <asp:BoundField DataField="User_name" HeaderText="Client Name" ItemStyle-Font-Bold="true" />
                <asp:BoundField DataField="Email" HeaderText="Email Address" />
                <asp:BoundField DataField="Phone" HeaderText="Contact No." />
                <asp:BoundField DataField="State" HeaderText="Location" />
                
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='<%# Eval("User_status").ToString() == "Active" ? "status-active" : "status-blocked" %>'>
                            <%# Eval("User_status") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnAction" runat="server" CommandArgument='<%# Eval("User_id") %>' CommandName="ToggleStatus" 
                            Text='<%# Eval("User_status").ToString() == "Active" ? "Block Access" : "Restore Access" %>'
                            CssClass='btn-action <%# Eval("User_status").ToString() == "Active" ? "btn-block" : "btn-activate" %>'
                            OnClientClick="return confirm('Are you sure you want to change this user\'s status?');">
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div style="text-align:center; padding:30px; color:#777;">No registered clients found.</div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>