using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Net;
using System.Net.Mail;

namespace PrimeTime
{
    public partial class Reply : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // 1. Fetch User Email using Feedback ID (fid) from URL
                if (Request.QueryString["fid"] != null)
                {
                    string fid = Request.QueryString["fid"];
                    ViewState["fid"] = fid; // Store unique ID for the button click

                    try
                    {
                        // JOIN Query: Get User Email connected to THIS specific feedback
                        string s = "select U.Email from User_Reg U join Feedback F on U.User_id=F.User_id where F.Fb_id=" + fid;
                        string userEmail = ob.fn_scalar(s);

                        if (!string.IsNullOrEmpty(userEmail))
                        {
                            txtTo.Text = userEmail;
                        }
                        else
                        {
                            lblMsg.Text = "Warning: User email not found.";
                            lblMsg.ForeColor = System.Drawing.Color.Orange;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMsg.Text = "Error fetching data: " + ex.Message;
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                    }
                }

                // 2. Set Admin Email (Sender)
                // We use your provided Gmail directly to ensure authentication works
                txtFrom.Text = "csudheesh062@gmail.com";
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            try
            {
                // CREDENTIALS - UPDATED AS REQUESTED
                string senderEmail = "csudheesh062@gmail.com";
                string appPassword = "iydu wzjt nmmk obah"; // Your provided App Password

                string toEmail = txtTo.Text;
                string subject = txtSubject.Text;
                string body = txtMessage.Text;

                // --- SEND EMAIL LOGIC ---
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(senderEmail);
                mail.To.Add(toEmail);
                mail.Subject = subject;
                mail.Body = body;
                mail.IsBodyHtml = false;

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
                smtp.EnableSsl = true;
                smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                smtp.UseDefaultCredentials = false;

                // Authenticate with your specific credentials
                smtp.Credentials = new NetworkCredential(senderEmail, appPassword);

                smtp.Send(mail);

                // --- UPDATE DATABASE ---
                if (ViewState["fid"] != null)
                {
                    string fid = ViewState["fid"].ToString();

                    // Get Today's Date
                    string currentDate = DateTime.Now.ToString("yyyy-MM-dd");

                    // Update 'Replay_msg', 'Reply_Date', and set 'Fb_status=1' (Replied)
                    string update = "update Feedback set Replay_msg='" + body + "', Reply_Date='" + currentDate + "', Fb_status=1 where Fb_id=" + fid;
                    ob.fn_nonquery(update);
                }

                lblMsg.Text = "Reply Sent & Database Updated Successfully!";
                lblMsg.ForeColor = System.Drawing.Color.Green;

                // Disable button to prevent double sending
                btnSend.Enabled = false;
                btnSend.Text = "Sent";
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}