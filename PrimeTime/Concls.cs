using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient; // Required for SQL Connection

namespace PrimeTime
{
    public class Concls
    {
        SqlConnection con;
        SqlCommand cmd;

        public Concls()
        {
            // IMPORTANT: Change 'YOUR_SERVER_NAME' to your actual SQL Server Name (e.g., LAPTOP-XYZ\SQLEXPRESS)
            con = new SqlConnection(@"server=SANTHOSH\SQLEXPRESS; database=PrimeTimeDB; Integrated Security=true");
        }

        // Method for Insert, Update, Delete
        public int fn_nonquery(string query)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            cmd = new SqlCommand(query, con);
            con.Open();
            int i = cmd.ExecuteNonQuery();
            con.Close();
            return i;
        }
        // Updated fn_scalar to prevent NullReferenceException
        public string fn_scalar(string query)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            cmd = new SqlCommand(query, con);
            con.Open();
            object result = cmd.ExecuteScalar(); // Get result as object first
            con.Close();

            if (result != null)
            {
                return result.ToString();
            }
            else
            {
                return "0"; // Return "0" or "" if no result found
            }
        }
        // Method to get data for GridView or DataList
        public DataSet fn_adapter(string query)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataSet ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        // Method to read data line by line
        public SqlDataReader fn_reader(string query)
        {
            if (con.State == ConnectionState.Open)
            {
                con.Close();
            }
            cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            return dr;
        }
    }
}