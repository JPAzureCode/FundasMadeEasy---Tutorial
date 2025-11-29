using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_ADSQL_CountryBasedPercentage : System.Web.UI.Page
{
    //SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            //Response.Redirect("LoginTutorial.aspx");
        }

        //Update Hit Count
        //----------------------------------------------
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("ADSQL_CountryBasedPercentage.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        //Welcome Message after Login
        //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        //divWelcomeMessage.InnerHtml = objSQLLeftMenu.SQLInteractiveWelcome(Session["LearnerID"].ToString());

        //Make the Label "Data in the Table" Invisible on load.
        h2.Visible = false;
        
        DataSet DS = objSQLInteractive.GetDataSet("Select * from Customers");
        divCustomersTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS); 

        string strSQL = "Select Cust.Country, COUNT(Cust.City) CountOfUsers, " + 
                        " ROUND(CONVERT(decimal, COUNT(Cust.Country))/ (Select count(Country) TotalCount From Customers), 4) * 100  Percentage " +
                        " from Customers as Cust " +
                        " GROUP BY Cust.Country " +
                        " ORDER BY Percentage DESC";

        DS = objSQLInteractive.GetDataSet(strSQL);
        divIntermediateOutput.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS.Dispose();

        if (txtSQLSelect.Text.ToString().Trim() == "")
        txtSQLSelect.Text = " Select tbl.Country, tbl.CountOfUsers, CONVERT(Varchar(10), " +
            "\n CONVERT(tinyint, tbl.Percentage)) + '%' Percentage " +
            "\n From " +
            "\n ( " +
            "\n Select Cust.Country, COUNT(Cust.City) CountOfUsers, " +
            "\n ROUND(CONVERT(decimal, COUNT(Cust.Country))/ (Select count(Country) TotalCount From Customers), 4) * 100 Percentage " +
            "\n from Customers as Cust " +
            "\n GROUP BY Cust.Country " +
            "\n ) as tbl " +
            "\n ORDER BY tbl.Percentage DESC; ";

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

            h2.Visible = false;
            divGridViewResult.InnerHtml = "";

        }

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }

}