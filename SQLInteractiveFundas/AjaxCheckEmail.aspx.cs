using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class AjaxCheckEmail : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["mail"] != "")
        {
            string strEmail = Request.QueryString["mail"];

            string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

            SqlConnection Conn = new SqlConnection(ConStr);

            Conn.Open();

            SqlCommand Cmd = new SqlCommand();

            Cmd.CommandText = "Select EmailID from LearnerDetails where EmailID = '" + strEmail + "'";
            Cmd.Connection = Conn;
            SqlDataReader rd = Cmd.ExecuteReader();

            if (rd.Read())
            {
                Response.Write("EmailID Already Registered");
            }

            //Closing DB Connection
            Conn.Close();
        }
    }
}