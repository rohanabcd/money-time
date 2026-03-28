using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class AdminHome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check: Redirect to Login if session is missing
            if (Session["admin"] == null)
            {
                Response.Redirect("Login.aspx");
            }
        }
    }
}