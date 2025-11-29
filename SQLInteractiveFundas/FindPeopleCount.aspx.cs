using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_FindPeopleCount : System.Web.UI.Page
{
    clsSQLInteractive objSQLInteractive;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            Response.Redirect("LoginTutorial.aspx");
        }

        //if (Session["LearnerID"].ToString().ToLower() == "jayaprakash.jayaraman@yahoo.com")
        //{
            //Connect to DB
            objSQLInteractive = new clsSQLInteractive();
            objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        //}
        //else
        //    Response.Redirect("LoginTutorial.aspx");

        if (!Page.IsPostBack)
        {
            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }

        lblDateTime.Text = DateTime.Now.ToString("dd-MMM-yyyy HH:MM tt");
    }


    protected void btnGetPeopleCount_Click(object sender, EventArgs e)
    {

        //Select CONVERT(VARCHAR(15), DateOfVisit, 106) DateOfVisit, 
        //ClientIP, COUNT(ClientIP) as IPCOUNT
        //from BrowserStatistics
        //where DateOfVisit >= '20-May-2013' and DateOfVisit <= '23-May-2013'
        //GROUP BY DateOfVisit, ClientIP
        //ORDER BY DateOfVisit DESC, ClientIP

        string strSQL = "Select CONVERT(VARCHAR(15), DateOfVisit, 106) DateOfVisit, ClientIP, COUNT(ClientIP) as LoggedInCount " +
                        "From BrowserStatistics " +
                        "Where DateOfVisit  >=  '" + txtStartDate.Text.ToString().Trim() + "' and " +
                        "DateOfVisit  <=  '" + txtEndDate.Text.ToString().Trim() + "' " +
                        "GROUP BY DateOfVisit, ClientIP " +
                        "ORDER BY DateOfVisit DESC, ClientIP";
                           

        DataSet DS = objSQLInteractive.GetDataSet(strSQL);

        string strHTMLResult1 = objSQLInteractive.GenerateResultInHTML(DS);

        divPeopleCount.InnerHtml = strHTMLResult1;

        strSQL = "Select  ClientIP, COUNT(ClientIP) as LoggedInCount " +
                        "From BrowserStatistics " +
                        "Where DateOfVisit  >=  '" + txtStartDate.Text.ToString().Trim() + "' and " +
                        "DateOfVisit  <=  '" + txtEndDate.Text.ToString().Trim() + "' " +
                        "GROUP BY ClientIP ";


        DS = objSQLInteractive.GetDataSet(strSQL);

        string strHTMLResult2 = objSQLInteractive.GenerateResultInHTML(DS);

        divIndividualPeopleCount.InnerHtml = strHTMLResult2;

        string strSQL2 = "Select CONVERT(VARCHAR(15), DateOfVisit, 106) DateOfVisit, ClientIP, COUNT(ClientIP) as PeopleCOUNT " +
                        "From BrowserStatistics " +
                        "Where DateOfVisit  >=  '" + txtStartDate.Text.ToString().Trim() + "' and " +
                        "DateOfVisit  <=  '" + txtEndDate.Text.ToString().Trim() + "' " +
                        "GROUP BY DateOfVisit, ClientIP " ;
                        //"ORDER BY DateOfVisit DESC, ClientIP";

        strSQL = "Select COUNT(DISTINCT tbl.ClientIP) IndividualCount from (" + strSQL2 + ") tbl";

        int intViewCount = GetDataForColumn(strSQL);

        lblTotalCount.Text = intViewCount.ToString();

        strSQL = "Select SUM(tbl.PeopleCOUNT) IndividualCount from (" + strSQL2 + ") tbl";

        intViewCount = GetDataForColumn(strSQL);

        lblIndividualHitCount.Text = intViewCount.ToString(); 

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }

    public int GetDataForColumn(string strSQL)
    {
        string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

        SqlConnection Conn = new SqlConnection(ConStr);

        Conn.Open();

        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = strSQL;

        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (strData != null)
        {

            Cmd.Dispose();
            Conn.Close();
            return (int)strData;
        }
        else
        {

            Cmd.Dispose();
            Conn.Close();
            return 0;
        }
    }

}