using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_SQLTopClause : System.Web.UI.Page
{
    //SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            //Response.Redirect("LoginTutorial.aspx");
        }
        
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLTopClause.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        //string strFirstName = objSQLInteractive.GetDataForColumn("FirstName", "LearnerDetails", "EmailID", Session["LearnerID"].ToString());
        //string strFirstName = objSQLInteractive.GetWelcomeName(Session["LearnerID"].ToString());

        //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        //divWelcomeMessage.InnerHtml = objSQLLeftMenu.SQLInteractiveWelcome(Session["LearnerID"].ToString());

        //Make the Label "Data in the Table" Invisible on load.
        h2.Visible = false;

        DataSet DS = objSQLInteractive.GetDataSet("Select * from Customers");
        divCustomerTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS.Dispose();

        if (txtSQLSelect.Text.ToString().Trim() == "")
        txtSQLSelect.Text = "Select Top 5 CustomerID, CustomerName, EmailID, Address, City, PostalCode, Country " +
            "\n from Customers; ";

        if (!Page.IsPostBack)
        {
            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }

    }


    protected void BtnSubmitForSelect_Click(object sender, EventArgs e)
    {
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Select Statement
            if (txtSQLSelect.Text.ToString().Trim() != "")
            {
                if (objSQLInteractive.CheckForKeyWords(9, txtSQLSelect.Text) == true)
                {

                    string strSQL = txtSQLSelect.Text.ToString().Trim();

                    DataSet DS = objSQLInteractive.GetDataSet(strSQL);
                    divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

                    DS.Dispose();                    

                    h2.Visible = true;

                }
                else
                {
                    txtSQLSelect.Text = "SQL Statement is not valid, only Select Statement allowed";

                    h2.Visible = false;
                    divGridViewResult.InnerHtml = "";
                }
            }
            else
            {
                txtSQLSelect.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

                h2.Visible = false;
                divGridViewResult.InnerHtml = "";
            }
        }
        catch (Exception Ex)
        {
            txtSQLSelect.Text = Ex.Message;

            //string strError = Ex.Message;
            //int intCheckForString = strError.IndexOf("ExecuteReader: CommandText property has not been initialized");

            //if (intCheckForString != -1)
            //    txtSQLSelect.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

            h2.Visible = false;
            divGridViewResult.InnerHtml = "";
        }

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null; 
    }

}