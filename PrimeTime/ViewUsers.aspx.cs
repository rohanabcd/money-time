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
    public partial class ViewUsers : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        public void BindGrid()
        {
            string s = "select * from User_reg";
            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ToggleStatus")
            {
                int userId = Convert.ToInt32(e.CommandArgument);

                // 1. Check Current Status
                string q = "select User_status from User_reg where User_id=" + userId;
                string currentStatus = ob.fn_scalar(q);

                string newStatus = "";
                string loginStatus = "";

                if (currentStatus == "Active")
                {
                    newStatus = "Blocked";
                    loginStatus = "blocked"; // Prevents login
                }
                else
                {
                    newStatus = "Active";
                    loginStatus = "user"; // Restores login access
                }

                // 2. Update User_reg Table
                string updateReg = "update User_reg set User_status='" + newStatus + "' where User_id=" + userId;
                ob.fn_nonquery(updateReg);

                // 3. Update Login Table (Protected against accidental Admin lockout)
                string updateLog = "update Login set User_type='" + loginStatus + "' where Reg_id=" + userId + " and User_name != 'admin'";
                ob.fn_nonquery(updateLog);

                BindGrid();
            }
        }
    }
}