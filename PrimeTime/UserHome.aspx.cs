using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace PrimeTime
{
    public partial class UserHome : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "select * from Category";
                DataSet ds = ob.fn_adapter(s);
                Repeater1.DataSource = ds;
                Repeater1.DataBind();
            }
        }

        // Updated for Repeater
        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "view")
            {
                Session["catid"] = e.CommandArgument.ToString();
                Response.Redirect("ProductView.aspx");
            }
        }
    }
}