using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class UserRegister : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "select * from State";
                DataSet ds = ob.fn_adapter(s);
                ddlState.DataSource = ds;
                ddlState.DataTextField = "State_name";
                ddlState.DataValueField = "State_id";
                ddlState.DataBind();
                ddlState.Items.Insert(0, "-Select-");
                ddlDistrict.Items.Insert(0, "-Select-");
            }
        }

        protected void ddlState_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlState.SelectedIndex > 0)
            {
                string s = "select * from District where State_id=" + ddlState.SelectedValue;
                DataSet ds = ob.fn_adapter(s);
                ddlDistrict.DataSource = ds;
                ddlDistrict.DataTextField = "District_name";
                ddlDistrict.DataValueField = "District_id";
                ddlDistrict.DataBind();
                ddlDistrict.Items.Insert(0, "-Select-");
            }
            else
            {
                ddlDistrict.Items.Clear();
                ddlDistrict.Items.Insert(0, "-Select-");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtPassword.Text != txtConfirmPass.Text)
                {
                    lblMsg.Text = "Passwords do not match!";
                    return;
                }

                string checkUser = "select count(*) from Login where User_name='" + txtUsername.Text + "'";
                string userCount = ob.fn_scalar(checkUser);

                if (userCount == "1")
                {
                    lblMsg.Text = "Username already exists!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
                else
                {
                    string getMaxId = "select max(User_id) from User_reg";
                    string maxResult = ob.fn_scalar(getMaxId);
                    int newId = 0;

                    if (string.IsNullOrEmpty(maxResult))
                    {
                        newId = 1;
                    }
                    else
                    {
                        newId = Convert.ToInt32(maxResult) + 1;
                    }

                    string ins = "insert into User_reg (User_id, User_name, Age, Email, Phone, Per_addr, Del_addr, State, District, Pincode, User_status) values("
                                 + newId + ",'"
                                 + txtName.Text + "',"
                                 + txtAge.Text + ",'"
                                 + txtEmail.Text + "','"
                                 + txtPhone.Text + "','"
                                 + txtPerAddr.Text + "','"
                                 + txtDelAddr.Text + "','"
                                 + ddlState.SelectedItem.Text + "','"
                                 + ddlDistrict.SelectedItem.Text + "',"
                                 + txtPin.Text + ",'Active')";

                    int i = ob.fn_nonquery(ins);

                    if (i == 1)
                    {
                        string insLog = "insert into Login (Reg_id, User_name, Password, User_type) values("
                                        + newId + ",'"
                                        + txtUsername.Text + "','"
                                        + txtPassword.Text + "','user')";

                        int j = ob.fn_nonquery(insLog);

                        if (j == 1)
                        {
                            lblMsg.Text = "Registration Successful! Welcome to PrimeTime.";
                            lblMsg.ForeColor = System.Drawing.Color.Green;
                            ClearForm();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        public void ClearForm()
        {
            txtName.Text = ""; txtAge.Text = ""; txtEmail.Text = "";
            txtPhone.Text = ""; txtPerAddr.Text = ""; txtDelAddr.Text = "";
            txtPin.Text = ""; txtUsername.Text = ""; txtPassword.Text = "";
            txtConfirmPass.Text = "";
            ddlState.SelectedIndex = 0;
            ddlDistrict.Items.Clear();
            ddlDistrict.Items.Insert(0, "-Select-");
        }
    }
}