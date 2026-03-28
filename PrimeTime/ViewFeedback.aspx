<%@ Page Title="Client Inquiries" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="PrimeTime.ViewFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY CONTAINER --- */
        .feedback-container {
            max-width: 1400px; 
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 4px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border-top: 5px solid #0A192F; /* Navy Accent */
        }

        .section-title {
            text-align: center;
            color: #0A192F;
            font-family: 'Playfair Display', serif;
            font-weight: 700;
            margin-bottom: 30px;
            font-size: 32px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* --- GRIDVIEW STYLING --- */
        .custom-grid { 
            width: 100%; 
            border-collapse: collapse; 
            font-family: 'Segoe UI', sans-serif; 
            /* FIXED: Prevents table from expanding past 1400px */
            table-layout: fixed; 
        }
        
        .custom-grid th {
            background-color: #0A192F; 
            color: #ffffff;
            padding: 15px;
            text-align: left;
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 0.5px;
            font-weight: 600;
        }
        
        .custom-grid td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            color: #555;
            vertical-align: middle;
            font-size: 13px;
            /* FIXED: Forces 'qqqqq' strings to break and wrap to a new line */
            word-wrap: break-word;
            overflow-wrap: break-word;
            word-break: break-all;
        }

        .custom-grid tr:hover {
            background-color: #f9f9f9;
        }

        /* --- TRUNCATION (The "..." Fix) --- */
        .truncate-text {
            white-space: nowrap; 
            overflow: hidden; 
            text-overflow: ellipsis; 
            display: block;
            width: 100%;
            cursor: help; 
        }

        /* --- STATUS BADGES --- */
        .status-badge {
            padding: 5px 10px;
            border-radius: 2px;
            font-weight: 700;
            font-size: 10px;
            display: inline-block;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            min-width: 70px;
            text-align: center;
        }
        
        .status-resolved { background-color: #e8f5e9; color: #2e7d32; border: 1px solid #c8e6c9; }
        .status-pending { background-color: #fff3e0; color: #ef6c00; border: 1px solid #ffe0b2; }

        /* --- ACTION BUTTON --- */
        .btn-reply {
            background-color: #0A192F;
            color: white;
            text-decoration: none;
            padding: 6px 15px;
            border-radius: 2px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            display: inline-block;
            transition: 0.3s;
        }
        .btn-reply:hover { background-color: #1C2D45; box-shadow: 0 4px 10px rgba(0,0,0,0.15); }

        .sent-icon { color: #2e7d32; font-weight: bold; font-size: 12px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="feedback-container">
        <h2 class="section-title">Inquiry Management</h2>

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None">
            <Columns>
                <%-- 1. Client Name --%>
                <asp:BoundField DataField="User_name" HeaderText="Client Name" ItemStyle-Font-Bold="true" ItemStyle-Width="12%" />

                <%-- 2. Timepiece --%>
                <asp:BoundField DataField="Pro_name" HeaderText="Timepiece" ItemStyle-Width="15%" />

                <%-- 3. Date --%>
                <asp:BoundField DataField="Feedback_Date" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="10%" ItemStyle-Font-Italic="true" ItemStyle-ForeColor="#888" />

                <%-- 4. Client Message (Truncated with Tooltip) --%>
                <asp:TemplateField HeaderText="Client Message" ItemStyle-Width="20%">
                    <ItemTemplate>
                        <div class="truncate-text" title='<%# Eval("User_review") %>'>
                            <%# Eval("User_review") %>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- 5. Our Response (Truncated with Tooltip) --%>
                <asp:TemplateField HeaderText="Our Response" ItemStyle-Width="20%">
                    <ItemTemplate>
                        <div class="truncate-text" title='<%# Eval("Replay_msg") %>' style="font-style:italic; color:#555;">
                             <%# string.IsNullOrEmpty(Eval("Replay_msg").ToString()) ? "<span style='color:#ccc;'>Waiting for response</span>" : Eval("Replay_msg") %>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- 6. Response Date --%>
                <asp:BoundField DataField="Reply_Date" HeaderText="Replied On" DataFormatString="{0:dd MMM yyyy}" ItemStyle-Width="10%" ItemStyle-Font-Size="11px" ItemStyle-ForeColor="#888" NullDisplayText="-" />

                <%-- 7. Status --%>
                <asp:TemplateField HeaderText="Status" ItemStyle-Width="8%" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <span class='status-badge <%# Eval("Fb_status").ToString()=="1" ? "status-resolved" : "status-pending" %>'>
                            <%# Eval("Fb_status").ToString()=="1" ? "RESOLVED" : "PENDING" %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

                <%-- 8. Action --%>
                <asp:TemplateField HeaderText="Action" ItemStyle-Width="5%" ItemStyle-HorizontalAlign="Center">
                    <ItemTemplate>
                        <asp:Panel ID="pnlReply" runat="server" Visible='<%# Eval("Fb_status").ToString() == "0" %>'>
                            <a href='Reply.aspx?fid=<%# Eval("Fb_id") %>' class="btn-reply">Reply</a>
                        </asp:Panel>
                        
                        <asp:Panel ID="pnlSent" runat="server" Visible='<%# Eval("Fb_status").ToString() == "1" %>'>
                            <span class="sent-icon">✓ Sent</span>
                        </asp:Panel>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
            <EmptyDataTemplate>
                <div style="text-align:center; padding:30px; color:#777;">
                    No inquiries found.
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>
</asp:Content>