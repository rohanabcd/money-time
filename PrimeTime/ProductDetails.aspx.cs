using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["proid"] != null)
                {
                    LoadProduct();
                }
                else
                {
                    Response.Redirect("UserHome.aspx");
                }
            }
        }

        public void LoadProduct()
        {
            try
            {
                string s = "select * from Product where Pro_id=" + Session["proid"];
                SqlDataReader dr = ob.fn_reader(s);
                if (dr.Read())
                {
                    lblName.Text = dr["Pro_name"].ToString();
                    lblDesc.Text = dr["Pro_des"].ToString();
                    lblPrice.Text = dr["Pro_price"].ToString();
                    Image1.ImageUrl = dr["Pro_image"].ToString();
                    lblTotal.Text = dr["Pro_price"].ToString();

                    // --- CHECK STOCK LOGIC ---
                    int stock = Convert.ToInt32(dr["Pro_stock"]);
                    string status = dr["Pro_status"].ToString();

                    if (stock <= 0 || status == "Out of Stock")
                    {
                        // ITEM IS OUT OF STOCK
                        lblStockStatus.Text = "OUT OF STOCK";
                        lblStockStatus.ForeColor = System.Drawing.Color.Red;

                        btnAddCart.Visible = false; // Hide Buy Button
                        txtQty.Enabled = false;     // Disable Quantity
                    }
                    else
                    {
                        // ITEM IS AVAILABLE
                        lblStockStatus.Text = "In Stock";
                        lblStockStatus.ForeColor = System.Drawing.Color.Green;

                        btnAddCart.Visible = true;
                        txtQty.Enabled = true;
                    }
                }
                dr.Close();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }

        protected void txtQty_TextChanged(object sender, EventArgs e)
        {
            CalculateTotal();
        }

        public void CalculateTotal()
        {
            try
            {
                double price = Convert.ToDouble(lblPrice.Text);
                int qty = Convert.ToInt32(txtQty.Text);
                if (qty < 1) qty = 1;

                double total = price * qty;
                lblTotal.Text = total.ToString();
            }
            catch
            {
                lblTotal.Text = "0";
            }
        }

        protected void btnAddCart_Click(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            try
            {
                string uid = Session["uid"].ToString();
                string pid = Session["proid"].ToString();

                double price = Convert.ToDouble(lblPrice.Text);
                int qty = Convert.ToInt32(txtQty.Text);
                double total = price * qty;

                // 1. Double check stock before adding (Security)
                string checkStock = "select Pro_stock from Product where Pro_id=" + pid;
                int currentStock = Convert.ToInt32(ob.fn_scalar(checkStock));

                if (currentStock < qty)
                {
                    lblMsg.Text = "Stock Unavailable! Only " + currentStock + " left.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                // 2. CHECK IF PRODUCT IS ALREADY IN CART
                string check = "select count(*) from Cart where Pro_id=" + pid + " and User_id=" + uid;
                string count = ob.fn_scalar(check);

                if (count != "0")
                {
                    string update = "update Cart set Quantity = Quantity + " + qty + ", Sub_total = Sub_total + " + total + " where Pro_id=" + pid + " and User_id=" + uid;
                    ob.fn_nonquery(update);
                }
                else
                {
                    string insert = "insert into Cart (Pro_id, User_id, Quantity, Sub_total, Status) values("
                                    + pid + "," + uid + "," + qty + "," + total + ",'Added')";
                    ob.fn_nonquery(insert);
                }

                Response.Redirect("ViewCart.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error adding to cart: " + ex.Message;
            }
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserHome.aspx");
        }

        protected void btnCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewCart.aspx");
        }
    }
}