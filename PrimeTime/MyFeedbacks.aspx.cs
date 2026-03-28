using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

namespace PrimeTime
{
    public partial class MyFeedbacks : System.Web.UI.Page
    {
        Concls ob = new Concls();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        public void BindGrid()
        {
            // CHECK SESSION: Ensure user is logged in
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string uid = Session["uid"].ToString();

            // SQL: Fetch Feedback, Join with Product table to get Name
            // Added Replay_msg and Reply_Date to select list
            string s = @"SELECT 
                            F.Fb_id, 
                            P.Pro_name, 
                            F.User_review, 
                            F.Feedback_Date, 
                            F.Replay_msg, 
                            F.Reply_Date,  
                            F.Fb_status 
                         FROM Feedback F 
                         JOIN Product P ON F.Pro_id = P.Pro_id 
                         WHERE F.User_id = " + uid + " ORDER BY F.Feedback_Date DESC";

            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }
}