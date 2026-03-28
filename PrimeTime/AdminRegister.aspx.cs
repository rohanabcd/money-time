using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class AdminRegister : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Get the next Admin ID
                string maxIdQuery = "select max(Admin_id) from Admin";
                string maxIdResult = ob.fn_scalar(maxIdQuery);
                int admin_id = 0;

                if (string.IsNullOrEmpty(maxIdResult) || maxIdResult == "0")
                {
                    admin_id = 1;
                }
                else
                {
                    admin_id = Convert.ToInt32(maxIdResult) + 1;
                }

                // 2. Insert into Admin Table
                string insAdmin = "insert into Admin values(" + admin_id + ",'" + txtName.Text + "','" + txtEmail.Text + "','" + txtPhone.Text + "')";
                int i = ob.fn_nonquery(insAdmin);

                if (i == 1)
                {
                    // 3. Insert into Login Table
                    string insLogin = "insert into Login (Reg_id, User_name, Password, User_type) values(" + admin_id + ",'" + txtUsername.Text + "','" + txtPassword.Text + "','admin')";
                    int j = ob.fn_nonquery(insLogin);

                    if (j == 1)
                    {
                        lblMsg.Text = "Admin Registered Successfully!";
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        // Clear fields
                        txtName.Text = "";
                        txtEmail.Text = "";
                        txtPhone.Text = "";
                        txtUsername.Text = "";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}