using System;
using System.Data;
using System.Web.UI.WebControls;

namespace PrimeTime
{
    public partial class MyWallet : System.Web.UI.Page
    {
        Concls ob = new Concls();

        // UNCOMMENTED: Connects to the WCF Banking Service
        ServiceReference1.Service1Client bankService = new ServiceReference1.Service1Client();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["uid"] == null) Response.Redirect("Login.aspx");
                BindMyAccounts();
            }
        }

        // --- PART 1: LINK ACCOUNT VIA WCF ---
        protected void btnAddAccount_Click(object sender, EventArgs e)
        {
            try
            {
                int uid = Convert.ToInt32(Session["uid"]);
                string type = ddlAccType.SelectedItem.Text;
                string accNo = txtNewAccNo.Text.Trim();
                decimal bal = Convert.ToDecimal(txtInitBalance.Text);

                // Call WCF Service to Add Account
                string result = bankService.AddAccount(uid, type, accNo, bal);

                if (result == "Success")
                {
                    lblMsg1.Text = "Account Linked Successfully!";
                    lblMsg1.ForeColor = System.Drawing.Color.Green;
                    txtNewAccNo.Text = "";
                    txtInitBalance.Text = "";
                    BindMyAccounts();
                }
                else if (result == "Duplicate")
                {
                    lblMsg1.Text = "Account Number already exists.";
                    lblMsg1.ForeColor = System.Drawing.Color.Red;
                }
                else
                {
                    lblMsg1.Text = "Failed to link account.";
                    lblMsg1.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblMsg1.Text = "Error: " + ex.Message;
            }
        }

        public void BindMyAccounts()
        {
            // Dropdown binding stays direct (it's just reading a list)
            string s = "select Acc_no from Account where User_id=" + Session["uid"];
            DataSet ds = ob.fn_adapter(s);
            ddlMyAccounts.DataSource = ds;
            ddlMyAccounts.DataTextField = "Acc_no";
            ddlMyAccounts.DataValueField = "Acc_no";
            ddlMyAccounts.DataBind();
            ddlMyAccounts.Items.Insert(0, new ListItem("-- Select --", "0"));
        }

        protected void ddlMyAccounts_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlMyAccounts.SelectedValue != "0")
            {
                // Call WCF Service to Get Balance
                decimal bal = bankService.GetBalance(ddlMyAccounts.SelectedValue);
                lblCurBal.Text = bal.ToString();
            }
            else
            {
                lblCurBal.Text = "0.00";
            }
        }

        // --- PART 2: DEPOSIT VIA WCF ---
        protected void btnDeposit_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlMyAccounts.SelectedValue == "0") return;

                string accNo = ddlMyAccounts.SelectedValue;
                decimal amount = Convert.ToDecimal(txtDepositAmount.Text);

                // Call WCF Service to Deposit Money
                bool success = bankService.DepositMoney(accNo, amount);

                if (success)
                {
                    lblMsg2.Text = "Money Added Successfully!";
                    lblMsg2.ForeColor = System.Drawing.Color.Green;

                    // Refresh Balance via WCF immediately
                    decimal newBal = bankService.GetBalance(accNo);
                    lblCurBal.Text = newBal.ToString();
                    txtDepositAmount.Text = "";
                }
                else
                {
                    lblMsg2.Text = "Transaction Failed.";
                    lblMsg2.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblMsg2.Text = "Error: " + ex.Message;
            }
        }
    }
}