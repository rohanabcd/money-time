using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class ProductView : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        public void BindProducts()
        {
            if (Session["catid"] != null)
            {
                // Fetch products based on the selected Category ID
                string s = "select * from Product where Cat_id=" + Session["catid"];
                DataSet ds = ob.fn_adapter(s);

                Repeater1.DataSource = ds;
                Repeater1.DataBind();
            }
            else
            {
                // If no category selected, go back to home
                Response.Redirect("UserHome.aspx");
            }
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "view")
            {
                // 1. Get Product ID from the clicked item
                Session["proid"] = e.CommandArgument.ToString();

                // 2. Redirect to Details Page
                Response.Redirect("ProductDetails.aspx");
            }
        }
    }
}