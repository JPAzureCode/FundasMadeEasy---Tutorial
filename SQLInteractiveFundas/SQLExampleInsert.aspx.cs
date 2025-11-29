using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLExampleInsert : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;

    protected void Page_Load(object sender, EventArgs e)
    {

        string ConStr = ConfigurationSettings.AppSettings["ConStrSample"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();

        //Update Hit Count
        //----------------------------------------------
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundasMadeEasy");

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLExampleInsert.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;

        //objSQLInteractive.OpenDBConnection("FundasMadeEasy");
        //-----------------------------------------------------------

        if (Request.QueryString["Msg"] != null)
        {
            lblMessage.Text = "Add Data to the Employee Table.";
        }
        else
            tbl1.Visible = false;

        //Make the Label "Current status of Table:" Invisible on load.
        h2.Visible = false;

        if (Session["strTBLName"] == null)
        {
            Random rnd = new Random();

            int intRndNum = rnd.Next(099, 999);

            //string strDate = DateTime.Now.ToString("dd-MMM-yyyy HH:MM:ss");

            string strDate = DateTime.Now.ToString("ddMMMyyyyHHMMss");

            string strTableName = "Employee" + intRndNum.ToString() + strDate.ToString();
            
            CreateTBL(strTableName);
            
            //Add to Session
            Session.Add("strTBLName", strTableName);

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

    void CreateTBL(string strTBLName)
    {
        string strSQL = "CREATE TABLE [dbo].[" + strTBLName + "]( " +
                        " [EmployeeID] [varchar](50) primary key NOT NULL, " +
                        " [FirstName] [varchar](50) NOT NULL, " +
                        " [LastName] [varchar](50) NOT NULL, " +
                        " [DateOfBirth] [datetime] NULL, " +
                        " [Qualification] [varchar](50) NULL, " +
                        " [Country] [varchar](50) NULL) ";

        try
        {

            SqlCommand Cmd = new SqlCommand();

            Cmd.CommandText = strSQL;
            Cmd.Connection = Conn;
            int numRows = Cmd.ExecuteNonQuery();

            //txtSQL1.Text = numRows + " Rows Affected";

            Cmd.Dispose();


        }
        catch (Exception Ex)
        {
            lblMessage.Text = Ex.Message;
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Insert Statement
            if (txtSQLInsert.Text.ToString().Trim() != "")
            {
                if (objSQLInteractive.CheckForKeyWords(7, txtSQLInsert.Text) == true)
                {
                    SqlCommand Cmd = new SqlCommand();

                    Cmd.CommandText = txtSQLInsert.Text.ToString().Trim();
                    Cmd.Connection = Conn;
                    int numRows = Cmd.ExecuteNonQuery();

                    txtSQLInsert.Text = numRows + " Rows Affected";

                    Cmd.Dispose(); Conn.Close();
                }
                else
                {
                    txtSQLInsert.Text = "SQL Statement is not valid, only insert Statement allowed";

                    h2.Visible = false;
                }
            }
            else
            {
                txtSQLInsert.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

                h2.Visible = false;

            }

        }
        catch (Exception Ex)
        {
            txtSQLInsert.Text = Ex.Message;

            //string strError = Ex.Message;
            //int intCheckForString = strError.IndexOf("ExecuteReader: CommandText property has not been initialized");

            //if (intCheckForString != -1)
            //    txtSQLInsert.Text = "Copy and Paste the SQL Shown above, to Execute SQL";
        }
        finally
        {
            string strSQL = "Select EmployeeID, FirstName, LastName, DateOfBirth, " +
                " Qualification, Country from " + Session["strTBLName"].ToString();

            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            divEmpData.InnerHtml = divGridViewResult.InnerHtml;

            DS.Dispose();

            h2.Visible = true;             
       }

        //Close DB Connection
        Conn.Close();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }
}