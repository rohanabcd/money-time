using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class MyOrders : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is logged in
                if (Session["uid"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return; // Stop execution
                }

                BindGrid();
            }
        }

        public void BindGrid()
        {
            string uid = Session["uid"].ToString();

            // SQL: Fetch only orders where status is 'Paid'
            // NOTE: [Order] is used because 'Order' is a reserved keyword in SQL
            string s = @"select t1.*, t2.Pro_name, t2.Pro_image 
                         from [Order] t1 
                         join Product t2 on t1.Pro_id = t2.Pro_id 
                         where t1.User_id=" + uid + " and t1.Order_status='Paid' order by t1.Order_date desc";

            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }
}