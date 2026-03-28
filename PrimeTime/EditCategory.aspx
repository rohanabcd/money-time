<%@ Page Title="Manage Collections" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="EditCategory.aspx.cs" Inherits="PrimeTime.EditCategory" MaintainScrollPositionOnPostback="true" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- LUXURY PAGE CONTAINER --- */
        .page-container {
            padding: 40px 20px;
            background-color: white;
            border-radius: 4px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            max-width: 1200px;
            margin: 40px auto;
            border-top: 4px solid #0A192F; /* Navy Accent */
        }

        h2 {
            text-align: center;
            color: #0A192F;
            font-family: 'Playfair Display', serif;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 30px;
            font-weight: 700;
        }

        /* --- GRID STYLING --- */
        /* IMPORTANT: 'fixed' layout keeps columns stable */
        .grid-view { width: 100%; border-collapse: collapse; margin-top: 20px; font-family: 'Segoe UI', sans-serif; table-layout: fixed; }
        
        /* Headers */
        .grid-view th { 
            background-color: #0A192F; 
            color: #ffffff; 
            padding: 15px; 
            text-align: center; 
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        /* Cells */
        .grid-view td { 
            padding: 12px; 
            border-bottom: 1px solid #eee; 
            text-align: center; 
            vertical-align: middle; 
            color: #555;
            font-size: 14px;
        }

        .grid-view tr:hover { background-color: #f9f9f9; }

        .grid-img { 
            width: 80px; 
            height: 80px; 
            object-fit: contain; 
            border-radius: 2px; 
            border: 1px solid #ddd;
            background-color: #fff;
        }
        
        /* --- BUTTONS --- */
        .btn-action { 
            padding: 6px 12px; 
            color: white; 
            border: none; 
            cursor: pointer; 
            border-radius: 2px; 
            margin: 2px; 
            font-size: 12px;
            font-weight: 600;
            transition: 0.3s;
            text-transform: uppercase;
            min-width: 70px;
        }

        .btn-edit { background-color: #C0C0C0; color: #0A192F; }
        .btn-edit:hover { background-color: #a0a0a0; }

        .btn-delete { background-color: #d9534f; }
        .btn-delete:hover { background-color: #c9302c; }

        .btn-update { background-color: #0A192F; }
        .btn-update:hover { background-color: #1C2D45; }

        .btn-cancel { background-color: #777; }
        .btn-cancel:hover { background-color: #555; }

        /* --- FILE UPLOAD --- */
        .upload-box { display: flex; align-items: center; gap: 5px; justify-content: center; flex-direction: column; }
        .real-file-input { display: none; }
        
        .custom-upload-btn {
            background-color: #f0f0f0; 
            border: 1px solid #ccc;
            color: #333; 
            padding: 4px 8px; 
            cursor: pointer;
            border-radius: 2px; 
            font-size: 11px;
            width: 100%;
        }
        .custom-upload-btn:hover { background-color: #e0e0e0; }
        .file-name-span { font-size: 10px; color: #888; font-style: italic; max-width: 80px; overflow: hidden; white-space: nowrap; text-overflow: ellipsis; }

        /* --- NOTIFICATION BAR --- */
        #notification-bar {
            display: none;
            position: fixed;
            top: 90px;
            left: 50%;
            transform: translateX(-50%);
            background-color: #0A192F; /* Navy Background */
            color: #E0E0E0; /* Silver Text */
            padding: 15px 40px;
            border-radius: 4px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
            z-index: 9999;
            font-weight: 600;
            font-size: 15px;
            animation: slideDown 0.5s ease-out;
            border-bottom: 2px solid #C0C0C0;
        }

        @keyframes slideDown {
            from { top: -50px; opacity: 0; }
            to { top: 90px; opacity: 1; }
        }

        /* Inputs in Grid */
        .grid-view input[type="text"] {
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 2px;
            font-family: inherit;
            text-align: center;
        }

        /* Description Textarea Fix */
        .grid-view textarea {
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 2px;
            font-family: inherit;
            text-align: left !important;
            resize: vertical;
        }

        /* --- FIXED: Description Column Limiter --- */
        .desc-limit {
            max-width: 350px; /* Slightly wider for Categories */
            white-space: nowrap; 
            overflow: hidden; 
            text-overflow: ellipsis;
            text-align: left;
            margin: 0 auto;
        }
    </style>

    <script type="text/javascript">
        function triggerUpload(btn) {
            var hiddenInput = btn.parentNode.querySelector('.real-file-input');
            hiddenInput.click();
        }
        function showFileName(input) {
            var span = input.parentNode.querySelector('.file-name-span');
            if (input.files && input.files.length > 0) {
                span.innerText = input.files[0].name;
            } else {
                span.innerText = "No file chosen";
            }
        }
        function showNotification(msg) {
            var bar = document.getElementById("notification-bar");
            bar.innerText = msg;
            bar.style.display = "block";
            setTimeout(function () {
                bar.style.display = "none";
            }, 3000);
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div id="notification-bar"></div>

    <div class="page-container">
        <h2>Manage Collections</h2>
        
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Cat_id" 
            CssClass="grid-view" GridLines="None"
            OnRowEditing="GridView1_RowEditing" 
            OnRowCancelingEdit="GridView1_RowCancelingEdit" 
            OnRowUpdating="GridView1_RowUpdating" 
            OnRowDeleting="GridView1_RowDeleting"
            OnRowDataBound="GridView1_RowDataBound">
            
            <Columns>
                <asp:TemplateField HeaderText="Collection Name">
                    <ItemStyle Width="20%" /> <%-- Fixed Width --%>
                    <ItemTemplate><asp:Label ID="lblName" runat="server" Text='<%# Eval("Cat_name") %>' Font-Bold="true"></asp:Label></ItemTemplate>
                    <EditItemTemplate><asp:TextBox ID="txtName" runat="server" Text='<%# Eval("Cat_name") %>' Width="90%"></asp:TextBox></EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Visual">
                    <ItemStyle Width="15%" /> <%-- Fixed Width --%>
                    <ItemTemplate>
                        <asp:Image ID="imgCat" runat="server" ImageUrl='<%# Eval("Cat_image") + "?t=" + DateTime.Now.Ticks %>' CssClass="grid-img" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:Image ID="imgCurrent" runat="server" ImageUrl='<%# Eval("Cat_image") + "?t=" + DateTime.Now.Ticks %>' CssClass="grid-img" style="margin-bottom:5px;" /><br />
                        
                        <div class="upload-box">
                            <asp:FileUpload ID="fuImage" runat="server" CssClass="real-file-input" onchange="showFileName(this)" />
                            <button type="button" class="custom-upload-btn" onclick="triggerUpload(this)">Change Image</button>
                            <span class="file-name-span">No file chosen</span>
                        </div>
                    </EditItemTemplate>
                </asp:TemplateField>

                <%-- FIXED DESCRIPTION COLUMN --%>
                <asp:TemplateField HeaderText="Description">
                    <ItemStyle Width="35%" /> <%-- Controls column width --%>
                    <ItemTemplate>
                        <div class="desc-limit" title='<%# Eval("Cat_des") %>'>
                            <%# Eval("Cat_des") %>
                        </div>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtDesc" runat="server" Text='<%# Eval("Cat_des") %>' TextMode="MultiLine" Rows="3" Width="95%"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Status">
                    <ItemStyle Width="15%" />
                    <ItemTemplate><%# Eval("Cat_status") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="custom-upload-btn">
                            <asp:ListItem>Available</asp:ListItem>
                            <asp:ListItem>Unavailable</asp:ListItem>
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemStyle Width="15%" />
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn-action btn-edit" />
                        <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Remove" CssClass="btn-action btn-delete" OnClientClick="return confirm('Delete this collection? This cannot be undone.');" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Save" CssClass="btn-action btn-update" />
                        <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn-action btn-cancel" />
                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

    </div>
</asp:Content>