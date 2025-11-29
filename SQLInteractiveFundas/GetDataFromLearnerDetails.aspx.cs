using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_GetDataFromLearnerDetails : System.Web.UI.Page
{
   
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            Response.Redirect("LoginTutorial.aspx");
        }

        if (Session["LearnerID"].ToString().ToLower() != "jayaprakash.jayaraman@yahoo.com")
        {
            Response.Redirect("LoginTutorial.aspx");
        }        
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        string strSQL = "";

        if (txtStartingID.Text.ToString().Trim() != "" && (txtEndingID.Text.ToString().Trim() != ""))
        {
            strSQL = "Select [LearnerID],[FirstName],[LastName],[EmailID],[Password],[Age],[Sex],[City],[Country]," +
                        "[ActivationCode],[Activated],[LoggedIn],[CreationDate],[ModifiedDate] " +
                        "From LearnerDetails ";

            strSQL += "Where LearnerID >= " + txtStartingID.Text.ToString().Trim();

            strSQL += " and LearnerID <= " + txtEndingID.Text.ToString().Trim();
        }

        if (strSQL != "")
        {
            string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();
            SqlConnection Conn = new SqlConnection(ConStr);
            Conn.Open();

            SqlCommand Cmd = new SqlCommand();

            Cmd.CommandText = strSQL;
            Cmd.Connection = Conn;

            SqlDataReader RD = Cmd.ExecuteReader();

            while (RD.Read())
            {
                string strInsertSQL = "Insert into LearnerDetails (LearnerID, FirstName, LastName, EmailID, Password, Age, Sex, City, Country," +
                        "ActivationCode, Activated, LoggedIn, CreationDate, ModifiedDate) " +
                        "Values(" + RD["LearnerID"] + ",'" + RD["FirstName"] + "','" + RD["LastName"] + "','" + RD["EmailID"] + "','" + RD["Password"] +
                                "'," + RD["Age"] + ",'" + RD["Sex"] + "','" + RD["City"] + "'," + RD["Country"] + ",'" + RD["ActivationCode"] +
                                "','" + RD["Activated"] + "','" + RD["LoggedIn"] + "','" + RD["CreationDate"] + "','" + RD["ModifiedDate"] + "');";

                Response.Write(strInsertSQL + "<br>");

                //Response.Write(DateTime.Now.ToString("dd-MMM-yyyy") + "<br>");
            }

            RD.Close();
            Cmd.Dispose();

            //Close DB Connection
            Conn.Close();
        }
    }
}