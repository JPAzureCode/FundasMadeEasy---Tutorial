using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLExampleUpdate : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;

    protected void Page_Load(object sender, EventArgs e)
    {

        string ConStr = ConfigurationSettings.AppSettings["ConStrSample"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();

        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundasMadeEasy");

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLExampleUpdate.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        //Make the Label "Current status of Table" Invisible on load.
        h2.Visible = false;

        if (Session["strTBLName"] == null)
        {
            Response.Redirect("SQLExampleInsert.aspx?Msg='Data Not Found'");
        }

        string strSQL = "Select EmployeeID, FirstName, LastName, DateOfBirth, " +
                " Qualification, Country from " + Session["strTBLName"].ToString();

        DataSet DS = objSQLInteractive.GetDataSet(strSQL);
        //divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);
        divEmpData.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);
        
        DS.Dispose();

        if (!Page.IsPostBack)
        {
            Conn.Close();
            objSQLInteractive.DisposeObjects(); objSQLInteractive = null; 
        }
    }
    

    protected void btnSubmitData_Click(object sender, EventArgs e)
    {
        int numRows = 0;
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Update Statement
            if (txtSQLUpdate.Text.ToString().Trim() != "")
            {
                if (objSQLInteractive.CheckForKeyWords(8, txtSQLUpdate.Text) == true)
                {
                    if (CheckIfData())
                    {
                        SqlCommand Cmd = new SqlCommand();

                        Cmd.CommandText = txtSQLUpdate.Text.ToString().Trim();
                        Cmd.Connection = Conn;
                        numRows = Cmd.ExecuteNonQuery();

                        txtSQLUpdate.Text = numRows + " Rows Affected";

                        Cmd.Dispose(); Conn.Close();

                        //h2.Visible = true;
                    }
                    else
                    {
                        Conn.Close();
                        Response.Redirect("SQLExampleInsert.aspx?Msg='Data Not Found'");

                        h2.Visible = false;
                    }
                }
                else
                {
                    txtSQLUpdate.Text = "SQL Statement is not valid, only Update Statement allowed";

                    h2.Visible = false;
                }
            }
            else
            {
                txtSQLUpdate.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

                h2.Visible = false;

            }

            //if (numRows == 0)
            //    Response.Redirect("SQLExampleInsert.aspx?Msg='Data Not Found'");

            string strSQL = "Select EmployeeID, FirstName, LastName, DateOfBirth, " +
                " Qualification, Country from " + Session["strTBLName"].ToString();

            DataSet DS = objSQLInteractive.GetDataSet(strSQL);
            divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            divEmpData.InnerHtml = divGridViewResult.InnerHtml;

            DS.Dispose();             

            h2.Visible = true;

        }
        catch (Exception Ex)
        {
            txtSQLUpdate.Text = Ex.Message;

            h2.Visible = false;

            //string strError = Ex.Message;
            //int intCheckForString = strError.IndexOf("ExecuteReader: CommandText property has not been initialized");

            //if (intCheckForString != -1)
            //    txtSQLUpdate.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

        }

        //Close DB Connection
        Conn.Close();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }

    Boolean CheckIfData()
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select Count(EmployeeID) from " + Session["strTBLName"].ToString();
        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();
        Cmd.Dispose();

        //txtSQLUpdate.Text = numRows + " Rows Affected";
        if (strData != null)
            if ((int)strData != 0)
                return true;

        return false;

    }

}