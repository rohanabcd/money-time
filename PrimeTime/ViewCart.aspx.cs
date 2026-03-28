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
    public partial class ViewCart : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        public void BindGrid()
        {
            // Join Cart and Product to get image and name
            string s = "select t1.*, t2.Pro_name, t2.Pro_image, t2.Pro_price from Cart t1 join Product t2 on t1.Pro_id=t2.Pro_id where t1.User_id=" + Session["uid"];
            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();

            if (ds.Tables[0].Rows.Count > 0)
            {
                string sumQ = "select sum(Sub_total) from Cart where User_id=" + Session["uid"];
                string total = ob.fn_scalar(sumQ);
                lblTotal.Text = total;
                btnConfirm.Visible = true;
            }
            else
            {
                lblTotal.Text = "0";
                btnConfirm.Visible = false;
            }
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int cartId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
                TextBox txtQty = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtQty");
                int newQty = Convert.ToInt32(txtQty.Text);

                if (newQty < 1) newQty = 1;

                // Recalculate Subtotal based on Product Price
                string getPrice = "select t2.Pro_price from Cart t1 join Product t2 on t1.Pro_id=t2.Pro_id where t1.Cart_id=" + cartId;
                double price = Convert.ToDouble(ob.fn_scalar(getPrice));
                double newTotal = price * newQty;

                string update = "update Cart set Quantity=" + newQty + ", Sub_total=" + newTotal + " where Cart_id=" + cartId;
                ob.fn_nonquery(update);

                GridView1.EditIndex = -1;
                BindGrid();
            }
            catch (Exception ex)
            {
                // Handle error
            }
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int cartId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string del = "delete from Cart where Cart_id=" + cartId;
            ob.fn_nonquery(del);
            BindGrid();
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            string uid = Session["uid"].ToString();
            string date = DateTime.Now.ToString("yyyy-MM-dd");

            // 1. Delete old pending orders to avoid duplicates (Clean Slate)
            string cleanOld = "delete from [Order] where User_id=" + uid + " and Order_status='Ordered'";
            ob.fn_nonquery(cleanOld);

            // 2. Copy items from Cart to Order table with status 'Ordered'
            string s = "insert into [Order] (Pro_id, User_id, Quantity, Sub_total, Order_date, Order_status) " +
                       "select Pro_id, User_id, Quantity, Sub_total, '" + date + "', 'Ordered' from Cart where User_id=" + uid;
            int i = ob.fn_nonquery(s);

            if (i > 0)
            {
                // 3. Redirect to ViewBill. 
                // NOTE: We do NOT delete from Cart here. Cart is cleared after successful payment in Payment.aspx.
                Response.Redirect("ViewBill.aspx");
            }
        }
    }
}