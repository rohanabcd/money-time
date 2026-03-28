using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class SendFeedback : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["uid"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                if (Request.QueryString["pid"] != null)
                {
                    string pid = Request.QueryString["pid"];
                    Session["pid"] = pid;

                    // Fetch Product Name
                    string s = "select Pro_name from Product where Pro_id=" + pid;
                    string proName = ob.fn_scalar(s);

                    if (!string.IsNullOrEmpty(proName))
                    {
                        lblProductName.Text = proName;
                    }
                    else
                    {
                        lblProductName.Text = "Unknown Item";
                    }
                }
                else
                {
                    // If no product selected, go back to orders
                    Response.Redirect("MyOrders.aspx");
                }
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtMsg.Text))
                {
                    lblMsg.Text = "Please write a message before submitting.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                string uid = Session["uid"].ToString();
                string pid = Session["pid"].ToString();
                string msg = txtMsg.Text.Replace("'", "''"); // Basic SQL injection protection

                // Insert into Feedback table
                // Default Replay_msg is empty or a placeholder
                string ins = "insert into Feedback (Pro_id, User_id, Replay_msg, User_review, Fb_status, Feedback_Date) values("
                             + pid + "," + uid + ",'Waiting for response','" + msg + "',0,GETDATE())";

                int i = ob.fn_nonquery(ins);

                if (i == 1)
                {
                    lblMsg.Text = "Thank you! Your feedback has been sent.";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    txtMsg.Text = "";

                    // Optional: Redirect after success
                    // Response.AddHeader("REFRESH", "2;URL=MyFeedbacks.aspx");
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}