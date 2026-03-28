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
    public partial class ViewFeedback : System.Web.UI.Page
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
            // SQL: Fetch Feedback + Product Name + User Name
            string s = @"SELECT 
                            F.Fb_id, 
                            F.User_id,  
                            F.User_review, 
                            F.Replay_msg, 
                            F.Fb_status, 
                            F.Feedback_Date, 
                            F.Reply_Date,  
                            P.Pro_name, 
                            U.User_name 
                         FROM Feedback F
                         JOIN Product P ON F.Pro_id = P.Pro_id
                         JOIN User_Reg U ON F.User_id = U.User_id
                         ORDER BY F.Feedback_Date DESC";

            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }
}