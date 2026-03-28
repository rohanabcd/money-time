using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace PrimeTime  
{
    public partial class Login : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Check if user exists
                string str = "select count(Reg_id) from Login where User_name='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                string res = ob.fn_scalar(str);
                int i = Convert.ToInt32(res);

                if (i == 1)
                {
                    // 2. Get User Type
                    string str2 = "select User_type from Login where User_name='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                    string logtype = ob.fn_scalar(str2).Trim();

                    // 3. Get Registration ID
                    string str1 = "select Reg_id from Login where User_name='" + txtUsername.Text + "' and Password='" + txtPassword.Text + "'";
                    string regid = ob.fn_scalar(str1);

                    // 4. Redirect based on Role
                    if (logtype == "admin")
                    {
                        Session["admin"] = "admin";
                        Session["uid"] = regid;
                        Response.Redirect("AdminHome.aspx");
                    }
                    else if (logtype == "user" || logtype == "active")
                    {
                        Session["uid"] = regid;
                        Response.Redirect("UserHome.aspx");
                    }
                    else if (logtype == "blocked")
                    {
                        lblMsg.Text = "Your account has been blocked by Admin.";
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                    }
                }
                else
                {
                    lblMsg.Text = "Invalid Username or Password";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}