using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class DropTBL : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string strTBL = Request.QueryString["TBL"].ToString();

        string ConStr = ConfigurationSettings.AppSettings["ConStr"].ToString();

        SqlConnection Conn;

        Conn = new SqlConnection(ConStr);

        Conn.Open();

        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Drop table [" + Session["strTBLName"].ToString() + "]";
        Cmd.Connection = Conn;
        int numRows = Cmd.ExecuteNonQuery();

        //txtSQL1.Text = numRows + " Rows Affected";

        Cmd.Dispose();

        Conn.Dispose();
    }
}