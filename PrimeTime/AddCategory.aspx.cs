using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class AddCategory : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (fuImage.HasFile)
            {
                try
                {
                    // 1. Check if "Images" folder exists, if not create it
                    string folderPath = Server.MapPath("~/Images/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    // 2. Save file to "Images" folder
                    string fileName = Path.GetFileName(fuImage.FileName);
                    string savePath = "~/Images/" + fileName;
                    fuImage.SaveAs(Server.MapPath(savePath));

                    // 3. Insert into Database
                    string s = "insert into Category values('" + txtName.Text + "','" + savePath + "','Available','" + txtDesc.Text + "')";
                    int i = ob.fn_nonquery(s);

                    if (i == 1)
                    {
                        lblMsg.Text = "Category Added Successfully.";
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        // Clear fields after success
                        txtName.Text = "";
                        txtDesc.Text = "";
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