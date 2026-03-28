using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PrimeTime
{
    public partial class Payment : System.Web.UI.Page
    {
        Concls ob = new Concls();

        // UNCOMMENTED: Connects to the WCF Banking Service
        ServiceReference1.Service1Client bankService = new ServiceReference1.Service1Client();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["uid"] == null) Response.Redirect("Login.aspx");
                if (Session["grandtotal"] != null) lblTotalAmount.Text = Session["grandtotal"].ToString();
                BindAccounts();
            }
        }

        public void BindAccounts()
        {
            string s = "select Acc_no from Account where User_id=" + Session["uid"];
            DataSet ds = ob.fn_adapter(s);
            if (ds.Tables[0].Rows.Count > 0)
            {
                ddlAccounts.DataSource = ds;
                ddlAccounts.DataTextField = "Acc_no";
                ddlAccounts.DataValueField = "Acc_no";
                ddlAccounts.DataBind();
                ddlAccounts.Items.Insert(0, new ListItem("-- Select Account --", "0"));
            }
        }

        protected void ddlAccounts_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlAccounts.SelectedValue != "0")
            {
                // 1. Call WCF to Get Balance
                decimal bal = bankService.GetBalance(ddlAccounts.SelectedValue);
                lblCurrentBalance.Text = bal.ToString();

                // 2. Get Account Type (SQL is fine for non-money info)
                string typeQuery = "select Acc_type from Account where Acc_no='" + ddlAccounts.SelectedValue + "'";
                lblAccType.Text = ob.fn_scalar(typeQuery);
            }
            else
            {
                lblCurrentBalance.Text = "0.00";
                lblAccType.Text = "--";
            }
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            try
            {
                string accNo = ddlAccounts.SelectedValue;
                if (accNo == "0")
                {
                    lblMsg.Text = "Please select an account.";
                    return;
                }

                decimal payAmount = Convert.ToDecimal(lblTotalAmount.Text);
                int uid = Convert.ToInt32(Session["uid"]);

                // --- STEP 1: VERIFY STOCK (Internal Shop Logic) ---
                // We check if items are available before taking money
                string checkStock = "select t1.Pro_id, t1.Quantity, t2.Pro_stock, t2.Pro_name from [Order] t1 join Product t2 on t1.Pro_id=t2.Pro_id where t1.User_id=" + uid + " and t1.Order_status='Ordered'";
                SqlDataReader dr = ob.fn_reader(checkStock);

                while (dr.Read())
                {
                    int orderQty = Convert.ToInt32(dr["Quantity"]);
                    int currentStock = Convert.ToInt32(dr["Pro_stock"]);
                    string proName = dr["Pro_name"].ToString();

                    if (orderQty > currentStock)
                    {
                        dr.Close();
                        lblMsg.Text = "Stock Error: " + proName + " is out of stock.";
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        return;
                    }
                }
                dr.Close();

                // --- STEP 2: PROCESS PAYMENT VIA WCF ("The Bank") ---
                bool paymentSuccess = bankService.ProcessPayment(accNo, payAmount, uid);

                if (paymentSuccess)
                {
                    // --- STEP 3: PAYMENT SUCCESSFUL -> UPDATE INVENTORY & ORDERS ---

                    // A. Reduce Stock
                    SqlDataReader drUpdate = ob.fn_reader(checkStock);
                    List<string> updates = new List<string>();

                    while (drUpdate.Read())
                    {
                        string pid = drUpdate["Pro_id"].ToString();
                        int qty = Convert.ToInt32(drUpdate["Quantity"]);
                        int oldStock = Convert.ToInt32(drUpdate["Pro_stock"]);
                        int newStock = oldStock - qty;

                        string statusUpdate = "";
                        if (newStock <= 0)
                        {
                            newStock = 0;
                            statusUpdate = ", Pro_status='Out of Stock'";
                        }
                        updates.Add("update Product set Pro_stock=" + newStock + statusUpdate + " where Pro_id=" + pid);
                    }
                    drUpdate.Close();

                    foreach (string q in updates) ob.fn_nonquery(q);

                    // B. Update Order Status to 'Paid'
                    string updOrder = "update [Order] set Order_status='Paid' where User_id=" + uid + " and Order_status='Ordered'";
                    ob.fn_nonquery(updOrder);

                    // C. Clear Cart (Items are now in Order history)
                    string clearCart = "delete from Cart where User_id=" + uid;
                    ob.fn_nonquery(clearCart);

                    // D. Update UI
                    decimal newBal = bankService.GetBalance(accNo);
                    lblCurrentBalance.Text = newBal.ToString();

                    lblMsg.Text = "Payment Successful! Order Placed.";
                    lblMsg.ForeColor = System.Drawing.Color.Green;

                    btnPay.Visible = false;
                    btnCheckStatus.Visible = true;
                    ddlAccounts.Enabled = false;
                }
                else
                {
                    lblMsg.Text = "Transaction Declined: Insufficient Balance.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
            }
        }

        protected void btnCheckStatus_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyOrders.aspx");
        }
    }
}