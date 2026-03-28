<%@ Page Title="My Feedback History" Language="C#" MasterPageFile="~/UserMaster.Master" AutoEventWireup="true" CodeBehind="MyFeedbacks.aspx.cs" Inherits="PrimeTime.MyFeedbacks" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY CONTAINER --- */
        .feedback-container {
            max-width: 1200px;
            margin: 60px auto;
            background: white;
            padding: 40px;
            border-radius: 4px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border-top: 4px solid #0A192F; 
        }
        
        .section-title {
            text-align: center;
            color: #0A192F;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            margin-bottom: 40px;
            font-size: 32px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        /* --- GRIDVIEW STYLING --- */
        .custom-grid { 
            width: 100%; 
            border-collapse: collapse; 
            font-family: 'Segoe UI', sans-serif; 
            /* FIXED: Forces columns to respect Width percentages */
            table-layout: fixed; 
        }
        
        .custom-grid th {
            background-color: #0A192F;
            color: #ffffff;
            padding: 16px;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
            font-weight: 600;
        }
        
        .custom-grid td {
            padding: 16px;
            border-bottom: 1px solid #eee;
            color: #555;
            vertical-align: middle;
            font-size: 14px;
            /* FIXED: Forces long strings to break and wrap to a new line */
            word-wrap: break-word;
            overflow-wrap: break-word;
            word-break: break-all;
        }

        /* --- ALIGNMENT CLASSES --- */
        .model-col { text-align: left !important; }
        .status-col { text-align: center !important; }

        .custom-grid tr:hover { background-color: #f9f9f9; }

        /* Truncation for clean look with tooltip */
        .truncate-text {
            white-space: nowrap; 
            overflow: hidden; 
            text-overflow: ellipsis; 
            display: block;
            width: 100%;
        }

        /* --- STATUS BADGES --- */
        .status-badge {
            padding: 6px 12px;
            border-radius: 2px;
            font-weight: 600;
            font-size: 11px;
            display: inline-block;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .status-replied { background-color: #e8f5e9; color: #2e7d32; border: 1px solid #c8e6c9; }
        .status-pending { background-color: #fff3e0; color: #ef6c00; border: 1px solid #ffe0b2; }
        
        .date-text { color: #999; font-size: 11px; font-style: italic; display: block; margin-top: 4px; }
        .admin-reply-box { background-color: #f5f5f5; padding: 10px; border-left: 3px solid #0A192F; border-radius: 0 4px 4px 0; font-size: 13px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">
        <h2 class="section-title">My Inquiries & Reviews</h2>

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None">
            <Columns>
                <%-- 1. Model Name (Left Aligned) --%>
                <asp:BoundField DataField="Pro_name" HeaderText="Model" 
                    ItemStyle-Font-Bold="true" 
                    ItemStyle-Width="15%" 
                    HeaderStyle-CssClass="model-col" 
                    ItemStyle-CssClass="model-col" />

                <%-- 2. My Inquiry (Truncated with Tooltip) --%>
                <asp:TemplateField HeaderText="My Inquiry" ItemStyle-Width="25%">
                    <ItemTemplate>
                        <div class="truncate-text" title='<%# Eval("User_review") %>'>
                            <%# Eval("User_review") %>
                        </div>
                        <span class="date-text">Sent: <%# Eval("Feedback_Date", "{0:dd MMM yyyy}") %></span>
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- 3. PrimeTime Response (Truncated with Date) --%>
                <asp:TemplateField HeaderText="Response" ItemStyle-Width="40%">
                    <ItemTemplate>
                        <asp:Panel ID="pnlReply" runat="server" Visible='<%# !string.IsNullOrEmpty(Eval("Replay_msg").ToString()) %>' CssClass="admin-reply-box">
                            <div class="truncate-text" title='<%# Eval("Replay_msg") %>' style="color:#333;">
                                <%# Eval("Replay_msg") %>
                            </div>
                            <span class="date-text" style="color:#0A192F;">
                                Replied: <%# Eval("Reply_Date", "{0:dd MMM yyyy}") %>
                            </span>
                        </asp:Panel>
                        <asp:Panel ID="pnlWaiting" runat="server" Visible='<%# string.IsNullOrEmpty(Eval("Replay_msg").ToString()) %>'>
                             <span style='color:#999; font-style:italic;'>Awaiting response...</span>
                        </asp:Panel>
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- 4. Status (Center Aligned) --%>
                <asp:TemplateField HeaderText="Status" 
                    ItemStyle-Width="10%" 
                    HeaderStyle-CssClass="status-col" 
                    ItemStyle-CssClass="status-col">
                    <ItemTemplate>
                        <span class='status-badge <%# Eval("Fb_status").ToString()=="1" ? "status-replied" : "status-pending" %>'>
                            <%# Eval("Fb_status").ToString()=="1" ? "Replied" : "Pending" %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>