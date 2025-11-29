using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class GenerateScript : System.Web.UI.Page
{
    SqlConnection Conn;

    protected void Page_Load(object sender, EventArgs e)
    {

        string ConStr = "";

        //FundMadeEasyData Database
        ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();

        SqlCommand cmd = new SqlCommand();
        cmd.Connection = Conn;
        cmd.CommandText = "Select * from ImpressionTBL";

        SqlDataReader DR = cmd.ExecuteReader();

        while (DR.Read())
        {
            string strInsertSQl = "Insert into ImpressionTBL values('" + DR["WebpageName"] + "','" + DR["HitDate"] + "','" + DR["ClientIP"] + "','" + DR["Tutorial"] + "','" 
                + DR["ViewCount"]  + "' )";

            Response.Write(strInsertSQl + "<br>");
        }

        cmd.Dispose();

        Conn.Close();

        Conn.Dispose();
    }
}