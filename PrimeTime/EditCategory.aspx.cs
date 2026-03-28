using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;

namespace PrimeTime // <--- UPDATED NAMESPACE
{
    public partial class EditCategory : System.Web.UI.Page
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
            string s = "select * from Category";
            DataSet ds = ob.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        // Notification Helper
        private void ShowNotification(string message)
        {
            string script = $"showNotification('{message}');";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowStatus", script, true);
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && (e.Row.RowState & DataControlRowState.Edit) > 0)
            {
                Button btnUpdate = (Button)e.Row.FindControl("btnUpdate");
                if (btnUpdate != null)
                {
                    // This is required for FileUpload to work inside UpdatePanel
                    ScriptManager.GetCurrent(this).RegisterPostBackControl(btnUpdate);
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

                TextBox txtName = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtName");
                TextBox txtDesc = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtDesc");
                DropDownList ddlStatus = (DropDownList)GridView1.Rows[e.RowIndex].FindControl("ddlStatus");
                FileUpload fuImage = (FileUpload)GridView1.Rows[e.RowIndex].FindControl("fuImage");

                string path = "";
                if (fuImage.HasFile)
                {
                    string filename = Path.GetFileName(fuImage.FileName);

                    // NOTE: Changed to ~/Images/ to match AddCategory.aspx
                    string folderPath = Server.MapPath("~/Images/");
                    if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                    path = "~/Images/" + filename;
                    fuImage.SaveAs(folderPath + filename);

                    string update = "update Category set Cat_name='" + txtName.Text + "', Cat_des='" + txtDesc.Text + "', Cat_status='" + ddlStatus.SelectedValue + "', Cat_image='" + path + "' where Cat_id=" + id;
                    ob.fn_nonquery(update);
                }
                else
                {
                    string update = "update Category set Cat_name='" + txtName.Text + "', Cat_des='" + txtDesc.Text + "', Cat_status='" + ddlStatus.SelectedValue + "' where Cat_id=" + id;
                    ob.fn_nonquery(update);
                }

                GridView1.EditIndex = -1;
                BindGrid();

                ShowNotification("Collection Updated Successfully!");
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
                string del = "delete from Category where Cat_id=" + id;
                ob.fn_nonquery(del);
                BindGrid();

                ShowNotification("Collection Removed From Inventory.");
            }
            catch (Exception ex)
            {
                ShowNotification("Error: " + ex.Message);
            }
        }
    }
}