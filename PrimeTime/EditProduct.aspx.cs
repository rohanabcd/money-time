using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace PrimeTime
{
    public partial class EditProduct : System.Web.UI.Page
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
            string s = "select * from Product";
            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        private void ShowNotification(string message)
        {
            string script = $"showNotification('{message}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowStatus", script, true);
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            // Trigger PostBack for the Save button to handle file uploads
            if (e.Row.RowType == DataControlRowType.DataRow && (e.Row.RowState & DataControlRowState.Edit) > 0)
            {
                Button btnUpdate = (Button)e.Row.FindControl("btnUpdate");
                if (btnUpdate != null)
                {
                    ScriptManager.GetCurrent(this)?.RegisterPostBackControl(btnUpdate);
                }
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
                int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

                // Fetch new values
                TextBox txtName = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtName");
                TextBox txtDesc = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtDesc"); // Added Description
                TextBox txtPrice = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtPrice");
                TextBox txtStock = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtStock");
                DropDownList ddlStatus = (DropDownList)GridView1.Rows[e.RowIndex].FindControl("ddlStatus");
                FileUpload fuImage = (FileUpload)GridView1.Rows[e.RowIndex].FindControl("fuImage");

                string updateQuery;

                if (fuImage.HasFile)
                {
                    // Update WITH Image
                    string filename = Path.GetFileName(fuImage.FileName);
                    string folderPath = Server.MapPath("~/Images/");
                    if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                    string path = "~/Images/" + filename;
                    fuImage.SaveAs(folderPath + filename);

                    updateQuery = "update Product set Pro_name='" + txtName.Text + "', Pro_des='" + txtDesc.Text + "', Pro_price=" + txtPrice.Text + ", Pro_stock=" + txtStock.Text + ", Pro_status='" + ddlStatus.SelectedValue + "', Pro_image='" + path + "' where Pro_id=" + id;
                }
                else
                {
                    // Update WITHOUT Image
                    updateQuery = "update Product set Pro_name='" + txtName.Text + "', Pro_des='" + txtDesc.Text + "', Pro_price=" + txtPrice.Text + ", Pro_stock=" + txtStock.Text + ", Pro_status='" + ddlStatus.SelectedValue + "' where Pro_id=" + id;
                }

                int i = ob.fn_nonquery(updateQuery);

                if (i == 1)
                {
                    GridView1.EditIndex = -1;
                    BindGrid();
                    ShowNotification("Inventory Updated Successfully!");
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Error: " + ex.Message);
            }
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
                string del = "delete from Product where Pro_id=" + id;
                ob.fn_nonquery(del);
                BindGrid();
                ShowNotification("Timepiece Removed from Inventory.");
            }
            catch (Exception ex)
            {
                ShowNotification("Error: " + ex.Message);
            }
        }
    }
}