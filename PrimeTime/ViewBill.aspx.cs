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
    public partial class ViewBill : System.Web.UI.Page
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
                LoadUserDetails();
            }
        }

        public void LoadUserDetails()
        {
            try
            {
                string uid = Session["uid"].ToString();

                // Select Del_addr specifically for Delivery Address
                string s = "select User_name, Phone, Del_addr, Email from User_Reg where User_id=" + uid;

                SqlDataReader dr = ob.fn_reader(s);

                if (dr.Read())
                {
                    lblName.Text = dr["User_name"].ToString();
                    lblEmail.Text = dr["Email"].ToString();
                    lblPhone.Text = dr["Phone"].ToString();
                    // Display the Delivery Address here
                    lblAddress.Text = dr["Del_addr"].ToString();
                }
                dr.Close();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error loading user details.";
            }
        }

        public void BindGrid()
        {
            // Join [Order] and Product tables
            string s = "select t1.*, t2.Pro_name, t2.Pro_price from [Order] t1 join Product t2 on t1.Pro_id=t2.Pro_id where t1.User_id=" + Session["uid"] + " and t1.Order_status='Ordered'";
            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();

            if (ds.Tables[0].Rows.Count > 0)
            {
                string sumQuery = "select sum(Sub_total) from [Order] where User_id=" + Session["uid"] + " and Order_status='Ordered'";
                string total = ob.fn_scalar(sumQuery);

                if (!string.IsNullOrEmpty(total))
                {
                    lblGrandTotal.Text = total;
                    Session["grandtotal"] = total;
                    btnPay.Visible = true;
                    btnCancel.Visible = true;
                }
            }
            else
            {
                lblGrandTotal.Text = "0";
                btnPay.Visible = false;
                btnCancel.Visible = false;
                lblMsg.Text = "No pending orders.";
            }
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            string total = lblGrandTotal.Text;
            string date = DateTime.Now.ToString("yyyy-MM-dd");

            // Insert into Bill table
            string s = "insert into Bill (User_id, Grand_total, Bill_date) values(" + Session["uid"] + "," + total + ",'" + date + "')";
            ob.fn_nonquery(s);

            Response.Redirect("Payment.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Cancel means deleting the pending orders
            string del = "delete from [Order] where User_id=" + Session["uid"] + " and Order_status='Ordered'";
            ob.fn_nonquery(del);

            Response.Redirect("UserHome.aspx");
        }
    }
}