using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


public partial class SQLInteractiveFundas_SQLDBFundas : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLDBFundas.aspx", "SQL");


        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject();
        objSQLFundasCommon = null;
        //-----------------------------------------------------------
        // Show all customers 
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet CDS = objSQLInteractive.GetDataSet("Select * from Employees");
        divCustTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;

    }
}