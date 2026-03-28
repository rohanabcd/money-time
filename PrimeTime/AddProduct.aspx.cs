using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class AddProduct : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load Categories (Collections) into Dropdown
                string s = "select * from Category";
                DataSet ds = ob.fn_adapter(s);
                ddlCategory.DataSource = ds;
                ddlCategory.DataTextField = "Cat_name";
                ddlCategory.DataValueField = "Cat_id";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, "-Select-");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (fuImage.HasFile)
            {
                try
                {
                    // 1. Create Folder if missing
                    string folderPath = Server.MapPath("~/Images/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    // 2. Save Image
                    string fileName = Path.GetFileName(fuImage.FileName);
                    string savePath = "~/Images/" + fileName;
                    fuImage.SaveAs(Server.MapPath(savePath));

                    // 3. Insert Product into Database
                    string s = "insert into Product values(" + ddlCategory.SelectedValue + ",'" + txtName.Text + "','" + savePath + "','" + txtDesc.Text + "'," + txtPrice.Text + ",'" + txtStock.Text + "','Available')";
                    int i = ob.fn_nonquery(s);

                    if (i == 1)
                    {
                        lblMsg.Text = "Timepiece Added Successfully.";
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        // Optional: Clear fields
                        txtName.Text = "";
                        txtPrice.Text = "";
                        txtStock.Text = "";
                        txtDesc.Text = "";
                        ddlCategory.SelectedIndex = 0;
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                lblMsg.Text = "Please select an image.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}